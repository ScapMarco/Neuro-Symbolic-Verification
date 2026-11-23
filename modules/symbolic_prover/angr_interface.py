import angr
import claripy
import json
import re
import capstone
from dataclasses import dataclass
from enum import Enum, auto
import traceback
import archinfo
from . import source_hooks
from .source_hooks import SOURCE_HOOK_REGISTRY, HookStackChkFail, SOURCE_SIZE_REGISTER, SOURCE_SIZE_REGISTER_PRODUCT, DST_BUF_REGISTER


############# For Address Resolution and Metadata Enrichment #############
class AddressKind(Enum):
    ABSOLUTE = auto()           # A direct address that can be used as-is
    BASE_OFFSET = auto()        # An offset that needs to be added to the binary's base address (for PIE)
    PLT = auto()                # An address resolved from the Procedure Linkage Table (common for external functions)
    SYMBOL = auto()             # An address resolved from a symbol name (function or variable)
    CFG_INFERRED = auto()       # An address inferred from CFG analysis (e.g., a function start that isn't in the symbol table)
    UNKNOWN = auto()            # Could not resolve the address for some reason 


@dataclass
class ResolvedAddress:
    kind: AddressKind           # The method by which the address was resolved
    value: int | None           # The actual resolved address (rebased if necessary), or None if unresolved
    base: int | None = None     # The base address used for rebasing (if applicable)
    offset: int | None = None   # The original offset (if applicable)
    provenance: str = ""        # A string describing how we arrived at this address
############# For Address Resolution and Metadata Enrichment #############


# Derived from SinkDef dstArgIndex — 1-based > 0-based > x86-64 SysV register
# arg1=rdi, arg2=rsi, arg3=rdx
# Used in _concretize_source_witness, 
# It resolves which register holds the destination buffer pointer for the witness report.
_SINK_BUF_REG = {
    "strcpy":  "rdi", 
    "strcat":  "rdi", 
    "fgets":   "rdi",
    "gets":    "rdi", 
    "scanf":   "rsi", 
    "sprintf": "rdi",
    "memcpy":  "rdi", 
    "strncpy": "rdi", 
    "strncat": "rdi",
    "read":    "rsi", 
    "recv":    "rsi",
}

# Derived from SinkDef sizeArgIndex — None means no size arg, default 256
# Used in 
# _concretize_source_witness: source-is-sink witness, gets the size register value for the report
# _handle_argv_case: bounded sink, reads the size register to query size_reg > buf_size
# _handle_symbolic_source_case: bounded sink (both FMT and non-FMT branches), same SAT query
_SINK_SIZE_REG = {
    "fgets":   "rsi",
    "memcpy":  "rdx", 
    "strncpy": "rdx", 
    "strncat": "rdx",
    "read":    "rdx", 
    "recv":    "rdx",
    "snprintf": "rsi",
    "vsnprintf":"rsi",
}


############# Main Interface for Symbolic Execution with angr
class AngrInterface:
    """
    Forward Symbolic Execution Engine for vulnerability verification.
    Guided by Joern blueprint JSON.
    First verifies sink reachability from main and extracts concrete witness inputs,
    then performs a second phase of symbolic execution from the entry point of the vulnerable function
    to trigger and test the buffer overflow vulnerability.
    """

    def __init__(self, binary_path, settings=None):
        """
        Initializes the Symbolic Engine with a Policy-Driven Registry.
        """
        self.binary_path = str(binary_path)
        self.settings = settings or {}

        # 1. Sink policy registry (metadata for libc functions)
        self.sink_registry = {}
        self._initialize_sink_registry()

        # 2. Load the binary — no external libs, we model them via SimProcedures
        self.project = angr.Project(
            self.binary_path,
            load_options={'auto_load_libs': False},
        )
        print(f" [*] Binary loaded.")
        print(f" [*] Loader base : {hex(self.project.loader.main_object.mapped_base)}")
        print(f" [*] Project loader PLT object: {self.project.loader.main_object.plt}")
        print(f" [*] Entry point : {hex(self.project.entry)}")

        # 3. Configure source hooks — must happen before _apply_source_hooks().
        source_hooks.configure(self.settings)

        # 4. CFG Analysis — controlled by RUN_CFG_FAST and RUN_CFG_EMULATED in config/angr.yaml.
        #    CFGFast    : fast static disassembly, required for waypoint resolution.
        #    CFGEmulated: slow symbolic traversal, more complete but expensive.
        #    angr default: neither runs automatically — caller's choice.
        run_cfg_fast     = self.settings.get("RUN_CFG_FAST")
        run_cfg_emulated = self.settings.get("RUN_CFG_EMULATED")

        if run_cfg_fast:
            print(f"  [cfg] Running CFGFast for function boundary analysis...")
            self.project.analyses.CFGFast(
                normalize              = self.settings.get("CFG_FAST_NORMALIZE"),
                resolve_indirect_jumps = self.settings.get("CFG_FAST_RESOLVE_INDIRECT_JUMPS"),
                force_complete_scan    = self.settings.get("CFG_FAST_FORCE_COMPLETE_SCAN"),
            )
            print(f"  [cfg] CFGFast complete — {len(self.project.kb.functions)} functions loaded")
        else:
            print(f"  [cfg] CFGFast skipped (RUN_CFG_FAST=false) — waypoint resolution may fail")

        if run_cfg_emulated:
            print(f"  [cfg] Running CFGEmulated — this may take several minutes...")
            self.project.analyses.CFGEmulated(
                context_sensitivity_level    = self.settings.get("CFG_EMULATED_CONTEXT_SENSITIVITY"),
                max_iterations               = self.settings.get("CFG_EMULATED_MAX_ITERATIONS"),
                enable_symbolic_backtracking = self.settings.get("CFG_EMULATED_ENABLE_SYMBOLIC_BACKTRACKING"),
            )
            print(f"  [cfg] CFGEmulated complete — {len(self.project.kb.functions)} functions loaded")
        else:
            print(f"  [cfg] CFGEmulated skipped (RUN_CFG_EMULATED=false)")

        # 5. Apply source hooks to model input functions symbolically and track taint.
        self._apply_source_hooks()


        # 6. Derived from SinkDef dstArgIndex — 1-based -> 0-based -> x86-64 SysV register
        # Variadic sinks: rsi is the format string (not src), tainted arg is dynamic
        self._VARIADIC_SINKS = {"printf", "fprintf", "sprintf", "snprintf", "vsnprintf"}

        # Candidate registers for variadic tainted argument (x86-64 SysV, after fmt)
        self._VARIADIC_CANDIDATE_REGS = ["rdx", "rcx", "r8", "r9"]

    # ------------------------------------------------------------------ #
    # INITIAL HOOKS AND SETTINGS                                         #
    # ------------------------------------------------------------------ #

    # Look at: https://github.com/angr/angr/tree/master/angr/procedures/libc
    def _initialize_sink_registry(self):
        """
        This function initializes the sink registry / policy with metadata for common libc functions.
        Defines contracts and security invariants for all the sinks we want to monitor.
        """

        # --- TRAIT DEFINITIONS for the SINKS UNDER MONITORING ---
        
        # Unsafe Strings: No length check, must be null-terminated.
        STR_U = {
            "type": "STRING",       # type of sink (used for policy decisions)
            "null_terminate": True, # enforce null-termination 
            "check_bounds": False,  
            "is_source": False, 
        }
        
        # Safe Strings: Has a length limit, must be null-terminated.
        STR_S = {
            "type": "STRING", 
            "null_terminate": True,  
            "check_bounds": True,  
            "is_source": False,
            "check_src_bounds": True,
        }
        
        # Binary/Raw: No null required, handles raw bytes.
        MEM   = {
            "type": "BINARY", 
            "null_terminate": False,
            "check_bounds": True,  
            "is_source": False,
            "check_src_bounds": True,
        }
        
        # Formatted I/O: Potential for Format String exploits.
        FMT   = {
            "type": "FMT_IO", 
            "null_terminate": True,  
            "check_bounds": True,  
            "is_printf": True,
        }
        
        # Input Sources: These functions introduce symbolic data into the program.
        SRC   = {
            "type": "SOURCE", 
            "null_terminate": True,  
            "check_bounds": True,  
            "is_source": True,
        }
        
        # Memory Management: Allocators and Deallocators.
        HP    = {
            "type": "HEAP",   
            "null_terminate": False, 
            "check_bounds": True,  
            "is_allocator": True,
        }
        
        # System/Utility: Opaque logic or process control.
        SYS   = {
            "type": "SYSTEM", 
            "null_terminate": False, 
            "check_bounds": True, 
        }
        
        # Conversion: String-to-type parsing.
        CNV   = {
            "type": "CONV",   
            "null_terminate": True,  
            "check_bounds": False,
        }

        self.sink_registry = {
            # --- STRING COMPARISON & SEARCH ---
            'strcmp': STR_S, 'strncmp': STR_S, 'strlen': STR_S, 'strnlen': STR_S, 
            'strchr': STR_S, 'strstr': STR_S, 'strcasecmp': STR_S,
            
            # --- STRING/MEMORY COPYING & CAT ---
            'strcpy': STR_U, 'stpcpy': STR_U, 'strcat': STR_U, 
            'strncpy': STR_S, 'strncat': STR_S, 
            'memcpy': MEM, 'memset': MEM, 'memmove': MEM, 'memcmp': MEM,
            
            # --- MEMORY MANAGEMENT ---
            'malloc': HP, 'calloc': HP, 'realloc': HP, 'free': HP,
            
            # --- FORMATTED I/O ---
            'printf': FMT, 'fprintf': FMT, 'sprintf': FMT, 'snprintf': FMT, 
            'vsnprintf': FMT,
            'scanf': SRC, 'fscanf': SRC, 'sscanf': SRC,
            
            # --- BASIC I/O (Sinks & Sources) ---
            'puts': STR_S, 'fputs': STR_S, 'gets': SRC, 'fgets': SRC,
            'getchar': SYS, 'fgetc': SYS, 'putchar': SYS, 'fputc': SYS,
            'fopen': STR_S, 'fclose': SYS, 'fread': MEM, 'fwrite': MEM, 
            'fseek': SYS, 'ftell': SYS, 'rewind': SYS, 'fflush': SYS, 'feof': SYS,
            
            # --- CONVERSION ---
            'atoi': CNV, 'atol': CNV, 'strtol': CNV, 'strtoul': CNV, 
            'tolower': CNV, 'toupper': CNV,
            
            # --- SYSTEM/PROCESS ---
            'rand': SYS, 'srand': SYS, 'time': SYS, 'system': STR_U, 
            'exit': SYS, 'abort': SYS, 'access': STR_S, 'perror': STR_S
        }

    def get_sink_policy(self, sink_name):
        """
        Returns the security contract for a given sink, or a robust default.
        """
        # --- DEFAULT POLICY ---
        # If we encounter a sink not in our registry, we assume a safe, 
        # generic binary function.
        default_policy = {
            "type": "UNKNOWN",
            "null_terminate": False,
            "check_bounds": False,
            "is_source": False,
            "is_printf": False,
            "max_len": self.settings.get("SINK_POLICY_DEFAULT_MAX_LEN")
        }

        if sink_name not in self.sink_registry:
            print(f"  [sink-policy] WARNING: '{sink_name}' not in registry — using default (check_bounds=False)")

        return self.sink_registry.get(sink_name, default_policy)

    def _apply_source_hooks(self):
        """
        Installs SimProcedure hooks for all known input source functions.
        Only hooks functions that are actually present in the binary's PLT —
        avoids wasting hooks on functions the binary doesn't use.
        """
        main_obj = self.project.loader.main_object

        hooked = []
        skipped = []

        for fn_name, hook_cls in SOURCE_HOOK_REGISTRY.items():
            plt_addr = main_obj.plt.get(fn_name)
            if plt_addr is not None:
                self.project.hook(plt_addr, hook_cls())
                hooked.append(f"{fn_name}@{hex(plt_addr)}")
            else:
                skipped.append(fn_name)

        if hooked:
            print(f"  [hooks] Source hooks installed: {hooked}")
        if skipped:
            print(f"  [hooks] Not in PLT (skipped): {skipped}")


        # Hook __stack_chk_fail to extract more info if we hit it during exploration. 
        # This is a common indicator of a stack-based buffer overflow.
        stack_chk_addr = main_obj.plt.get("__stack_chk_fail")
        if stack_chk_addr:
            self.project.hook(stack_chk_addr, HookStackChkFail())
            print(f"  [hooks] __stack_chk_fail hooked as no-op @ {hex(stack_chk_addr)}")


        # 
        # for fn_name in ['malloc', 'free', 'calloc', 'realloc']:
        #     plt_addr = self.project.loader.main_object.plt.get(fn_name)
        #     if plt_addr and not self.project.is_hooked(plt_addr):
        #         try:
        #             proc = angr.SIM_PROCEDURES['libc'][fn_name]()
        #             self.project.hook(plt_addr, proc)
        #             print(f"  [hooks] {fn_name} hooked (libc built-in) @ PLT {hex(plt_addr)}")
        #         except KeyError:
        #             print(f"  [hooks] {fn_name} not in SIM_PROCEDURES['libc'] — skipping")

    def read_plan(self, blueprint_path):
        """
        Reads a the symbolic blueprint from a JSON file.
        Returns the full data structure (including the 'plans' list).
        """
        with open(blueprint_path, 'r') as f:
            data = json.load(f)
            return data

    # Helper function to get the destination register for a given sink name.
    def get_dst_register(self, sink_name):
        return DST_BUF_REGISTER.get(sink_name, "rdi")

    # ------------------------------------------------------------------ #
    # ADDRESS RESOLUTION                                                 #
    # ------------------------------------------------------------------ #

    # Helper function to resolve a target address from various sources (symbol, PLT, hex literal) 
    def resolve_address(self, target, fallback_addr=None) -> ResolvedAddress:
        """
        This function return the address of a target inside the binary.
        Comprehensive Address Resolver:
        1. Resolves symbolic names (functions, PLT entries).
        2. Resolves fallback hex addresses from blueprints.
        3. Performs rebasing for PIE (Position Independent Executable) offsets.
        4. Validates consistency between symbols and blueprint addresses.
        """
        main_obj = self.project.loader.main_object
        base = main_obj.mapped_base
        
        # --- Helper: Internal Hex Parser with PIE Rebasing ---
        def _parse_hex_with_rebase(val):
            if val is None or val == "unknown" or val == "":
                return None
            try:
                t_str = str(val).strip()
                addr = int(t_str, 16) if t_str.startswith("0x") else int(t_str, 16)
                
                if addr == 0:
                    return None
                
                # If the address is smaller than the loaded base, it's a relative offset
                if addr < base:
                    return addr + base
                return addr
            except (ValueError, TypeError):
                return None

        # --- 1. Resolve Primary Target (Symbol/Name/Literal) ---
        primary_res = None
        
        if target is not None:
            # Handle Raw Integers
            if isinstance(target, int):
                primary_res = ResolvedAddress(kind=AddressKind.ABSOLUTE, value=target, provenance="integer_literal")
            else:
                t = str(target).strip()
                
                # A. Handle Symbols (Functions/Variables)
                sym = self.project.loader.find_symbol(t)
                if sym:
                    primary_res = ResolvedAddress(kind=AddressKind.SYMBOL, value=sym.rebased_addr, provenance=f"symbol:{t}")
                
                # B. Handle PLT (Procedure Linkage Table)
                if not primary_res:
                    plt_addr = main_obj.plt.get(t)
                    if plt_addr:
                        primary_res = ResolvedAddress(kind=AddressKind.PLT, value=plt_addr, provenance=f"plt_entry:{t}")
                
                # C. Handle Hex Strings as primary target
                if not primary_res:
                    addr = _parse_hex_with_rebase(t)
                    if addr:
                        primary_res = ResolvedAddress(kind=AddressKind.ABSOLUTE, value=addr, provenance="static_hex_literal")

        # --- 2. Resolve Fallback Address (Blueprint Hex) ---
        fallback_val = _parse_hex_with_rebase(fallback_addr)
        
        # --- 3. Comparison and Selection Logic ---
        final_val = None
        final_kind = AddressKind.UNKNOWN
        final_provenance = "failed"

        # Case A: Both resolved
        if primary_res and fallback_val:
            final_val = primary_res.value
            final_kind = primary_res.kind
            final_provenance = primary_res.provenance
            
            if int(primary_res.value) != int(fallback_val):
                # Only warn if the difference isn't explainable by base offset
                diff = abs(int(primary_res.value) - int(fallback_val))
                if diff != base:  # not a simple PIE rebase difference
                    print(f"[!] Warning: Address mismatch for '{target}': "
                        f"symbol={hex(int(primary_res.value))} blueprint={hex(int(fallback_val))}")
            else:
                final_provenance += "_verified_by_blueprint"

        # Case B: Only primary symbol resolved
        elif primary_res:
            final_val = primary_res.value
            final_kind = primary_res.kind
            final_provenance = primary_res.provenance

        # Case C: Only fallback resolved (Symbol resolution failed)
        elif fallback_val:
            print(f"[*] Symbol resolution failed for '{target}'. Falling back to blueprint address {hex(fallback_val)}.")
            final_val = fallback_val
            final_kind = AddressKind.ABSOLUTE
            final_provenance = "blueprint_fallback"

        # Return the final ResolvedAddress object
        return ResolvedAddress(
            kind=final_kind, 
            value=final_val, 
            provenance=final_provenance
        )

    # Helper function to resolve sink aliases (PLT entries, symbol variants) for a given sink name and fallback address.
    def _resolve_sink_plt_alias(self, sink_full_name, fallback_addr=None):
        """
        Returns the best callable address for a sink — the PLT entry or
        resolved symbol address that angr will actually jump to.
        Mirrors the alias resolution logic in _find_call_site_in_func (Step 1).
        """
        main_obj = self.project.loader.main_object

        # 1. Try PLT by exact / suffix match
        plt_map = getattr(main_obj, 'plt', {}) or getattr(self.project.loader, 'plt', {})
        for name, addr in plt_map.items():
            if (sink_full_name == name
                    or f"{sink_full_name}@" in name
                    or name.endswith(sink_full_name)):
                print(f"  [alias] '{sink_full_name}' → PLT match '{name}' @ {hex(addr)}")
                return addr

        # 2. Try loader symbol directly
        sym = self.project.loader.find_symbol(sink_full_name)
        if sym:
            print(f"  [alias] '{sink_full_name}' → symbol @ {hex(sym.rebased_addr)}")
            return sym.rebased_addr

        # 3. Fall back to the forensic-resolved call-site address from blueprint
        if fallback_addr:
            print(f"  [alias] '{sink_full_name}' → no PLT/symbol, using fallback {hex(fallback_addr)}")
            return fallback_addr

        return None

    # Helper function to find the call site of a sink within a function by linear disassembly sweep, 
    # using both name and address heuristics.
    def _find_call_site_in_func(self, func_addr, target_name, sink_ordinal=1, fallback_addr=None):
        """
        Locates call sites to a given sink within a target function by
        performing a linear disassembly sweep.

        The analysis identifies instructions (e.g., call/jmp) that reference the
        sink either directly (by name) or indirectly through resolved aliases
        (e.g., PLT entries or imported symbols).

        This is used to recover the instruction address where a
        sensitive function (sink) is invoked, enabling targeted symbolic execution.
        """
  
        # --- 0. NAME RECOVERY (Upstream Bug Protection) ---
        if not target_name and fallback_addr:
            sym = self.project.loader.find_symbol(fallback_addr)
            if sym:
                target_name = sym.name
                print(f"     [forensic] target_name was None. Recovered '{target_name}' from {hex(fallback_addr)}")

        # --- 1. ALIAS RESOLUTION ---
        sink_aliases = {fallback_addr} if fallback_addr else set()
        
        try:
            main_obj = self.project.loader.main_object
            plt_map = getattr(main_obj, 'plt', {})
            if not plt_map:
                plt_map = getattr(self.project.loader, 'plt', {})
            
            for name, addr in plt_map.items():
                # Flexible matching: matches 'strcpy', 'strcpy@plt', '__imp_strcpy'
                if target_name and (target_name == name or f"{target_name}@" in name or name.endswith(target_name)):
                    sink_aliases.add(addr)
                    # Also resolve what the PLT points to
                    sym = self.project.loader.find_symbol(name)
                    if sym:
                        sink_aliases.add(sym.rebased_addr)
        except Exception as e:
            print(f"     [forensic] Alias Scan Error: {e}")

        print(f"     [forensic] Sink Aliases for '{target_name}': {[hex(a) for a in sink_aliases]}")

        # --- 2. BOUNDARY DETERMINATION ---
        func = self.project.kb.functions.get(func_addr)
        if func:
            start_addr = func.addr
            end_addr = func.addr + func.size
            print(f"     [forensic] Function {target_name} found in KB: {hex(start_addr)}-{hex(end_addr)} (Size: {func.size})")
        else:
            start_addr = func_addr
            end_addr = func_addr + 0x1000 
            print(f"     [forensic] KB-MISS: Sweeping 4KB window from {hex(start_addr)}")

        # --- 3. LINEAR SWEEP ---
        found_calls = []
        try:
            # md should be initialized globally or passed in, assuming it's available as 'self.md' 
            # or initialized here as 'md'. Since imports are removed, ensure capstone was imported as 'capstone'
            md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
            code_bytes = self.project.loader.memory.load(start_addr, end_addr - start_addr)
            
            if not code_bytes:
                print(f"     [forensic] ERROR: No bytes loaded from {hex(start_addr)}")
                return fallback_addr

            for insn in md.disasm(code_bytes, start_addr):
                if insn.mnemonic in ['call', 'jmp']:
                    op_str = insn.op_str.lower()
                    is_match = False
                    
                    # Debug: Log every call seen to find the "miss"
                    # print(f"     [sweep] Checking {hex(insn.address)}: {insn.mnemonic} {op_str}")
                    
                    # Strategy A: Numeric Alias Match
                    if '0x' in op_str:
                        try:
                            parts = op_str.split()
                            hex_part = next(p for p in reversed(parts) if '0x' in p)
                            clean_op = hex_part.replace('[','').replace(']','')
                            raw_val = int(clean_op, 16)
                            # RIP-relative: compute actual target
                            if 'rip' in op_str:
                                target_val = insn.address + insn.size + raw_val
                            else:
                                target_val = raw_val
                            if target_val in sink_aliases:
                                is_match = True
                                print(f"       [+] Match! {hex(insn.address)} targets alias {hex(target_val)}")
                        except: pass
                    
                    # Strategy B: Symbolic Name Match
                    if not is_match and target_name:
                        if target_name.lower() in op_str:
                            is_match = True
                            print(f"       [+] Match! {hex(insn.address)} targets symbol name '{target_name}'")
                            
                    if is_match:
                        found_calls.append(insn.address)

            # --- 4. ORDINAL SELECTION ---
            if not found_calls:
                print(f"     [forensic] FAIL: Linear sweep found 0 calls to aliases.")
                return fallback_addr if fallback_addr else func_addr

            found_calls.sort()
            target_idx = max(0, sink_ordinal - 1)
            
            if target_idx < len(found_calls):
                resolved_addr = found_calls[target_idx]
                print(f"     [forensic] Success: Selected call #{sink_ordinal} at {hex(resolved_addr)} (Out of {len(found_calls)} options)")
                return resolved_addr
            else:
                print(f"     [forensic] Ordinal {sink_ordinal} OOB (Found {len(found_calls)}). Returning last found.")
                return found_calls[-1]

        except Exception as e:
            print(f"     [!] SINK-FINDER CRITICAL: {e}")
            traceback.print_exc()
            return fallback_addr if fallback_addr else func_addr

    # ------------------------------------------------------------------ #
    # FORWARD CONCOLIC EXECUTION — PUBLIC ENTRY POINT                    #
    # ------------------------------------------------------------------ #
    
    def forward_verify_finding(self, finding, plan_data, verify_all_chains=False):
        args = finding.get("args", [])
        tainted_src_args = [a for a in args if a.get("is_tainted") and a.get("role") != "dst"]
        if not tainted_src_args:
            tainted_src_args = [a for a in args if a.get("role") == "src"]

        num_chains = len(tainted_src_args[0].get("all_call_chains", [])) if tainted_src_args else 1
        num_chains = max(num_chains, 1)

        all_results = []

        for chain_index in range(num_chains):
            print(f"\n[FWD] ── CHAIN {chain_index + 1}/{num_chains} ──────────────────────────")

            ctx = self._build_forward_context(finding, plan_data, chain_index=chain_index)
            if ctx.get("error"):
                print(f"[FWD] chain {chain_index} context error: {ctx['error']}")
                all_results.append({"verdict": "ERROR", "message": ctx["error"], "call_chain": []})
                continue

            state  = self._build_entry_state(ctx)
            simgr  = self._run_forward_exploration(state, ctx)
            result = self._extract_forward_result(simgr, ctx)


            # Option B fallback: if single-function chain failed from entry_state,
            # retry from call_state at the entry function directly.
            if result.get("verdict") in ("UNREACHABLE", "TIMEOUT", "PRIOR_VULNERABILITY_DETECTED") and ctx.get("chain_without_entry") == []:
                entry_fn_addr = ctx.get("entry_fn_addr")
                if entry_fn_addr:
                    print(f"\n[FWD] FALLBACK: retrying from call_state at "
                        f"{ctx['joern_call_chain'][0]} ({hex(entry_fn_addr)})")
                    
                    # Set up a call_state directly at the entry function, with the same symbolic argv setup.
                    fallback_state = self.project.factory.call_state(
                        entry_fn_addr,
                        add_options={
                            angr.options.SYMBOL_FILL_UNCONSTRAINED_MEMORY,
                            angr.options.SYMBOL_FILL_UNCONSTRAINED_REGISTERS,
                            angr.options.LAZY_SOLVES,
                            #angr.options.REPLACEMENT_SOLVER,
                        },
                    )

                    # Recreate the same symbolic argv setup in the fallback state 
                    fallback_state.globals['OFFICIAL_INPUT_ARGV']    = state.globals.get('OFFICIAL_INPUT_ARGV')
                    fallback_state.globals['OFFICIAL_INPUT_ARGC']    = state.globals.get('OFFICIAL_INPUT_ARGC')
                    fallback_state.globals['OFFICIAL_INPUT_SOURCES'] = state.globals.get('OFFICIAL_INPUT_SOURCES', [])
                    fallback_state.globals['waypoints_visited']      = 0
                    fallback_state.globals['is_argv_binary']         = state.globals.get('is_argv_binary')
                    fallback_state.globals['external_entry']         = state.globals.get('external_entry')

                    fallback_simgr = self._run_forward_exploration(fallback_state, ctx)
                    result = self._extract_forward_result(
                        fallback_simgr, ctx,
                        verdict_override="REACHABLE_UNVERIFIED_ENTRY",
                    )

            if result.get("verdict") in ("REACHABLE", "REACHABLE_UNVERIFIED_ENTRY"):
                phase_a_found_state = result.pop("found_state", None)

                # Pass symbolic chain into ctx for Phase B caller recovery
                ctx["symbolic_execution_call_chain"] = result.get(
                    "symbolic_execution_call_chain", []
                )

                phase_b_result      = self._run_overflow_exploration(phase_a_found_state, ctx)
                result_b            = self._extract_overflow_result(phase_b_result, ctx)

                _fired = {k: v for k, v in result_b.get("approaches", {}).items() if v.get("fired")}

                for _name, _res in _fired.items():
                    if _name == "canary_check":
                        print(f"[PHASE_B] {_name}: verdict={_res.get('verdict')}")
                    elif _res.get('verdict') is None:
                        continue
                    else:
                        _bs = _res.get('buf_size') if _res.get('buf_size') is not None else _res.get('buf_size_estimate')
                        print(f"[PHASE_B] {_name}: verdict={_res.get('verdict')} buf_size={_bs}")

                result["overflow_result"] = result_b
                
            else:
                result.pop("found_state", None)


            all_results.append(result)
            if not verify_all_chains and result.get("verdict") in ("REACHABLE", "REACHABLE_UNVERIFIED_ENTRY"):
                print(f"[FWD] REACHABLE on chain {chain_index + 1} — stopping early")
                break

        return all_results

    # ------------------------------------------------------------------ #
    # CONTEXT BUILDER                                                    #
    # ------------------------------------------------------------------ #

    def _build_forward_context(self, finding, plan_data, chain_index=0):
        """
        Extracts all blueprint fields, resolves addresses, maps argv indices.
        Returns a flat context dict used by all subsequent phases.
        chain_index selects which of the all_call_chains to verify.
        """
        print(f"\n[FWD] PHASE 0: BUILDING FORWARD CONTEXT (chain_index={chain_index})")

        argc_min     = plan_data.get("argc_min_check", 1)
        fn_addresses = plan_data.get("assembly_function_addresses", {})
        binary_name = plan_data.get("binary", "target")

        sink_type        = finding.get("sink_type")
        sink_ordinal     = finding.get("sink_ordinal", 1)
        sink_group       = finding.get("sink_group", "A")
        in_function      = finding.get("in_function")
        sink_full_name   = finding.get("sink_method_full_name", sink_type)
        fn_addr_hex      = finding.get("assembly_function_address")
        ir_sink_addr_hex = finding.get("ir_sink_address")
        args             = finding.get("args", [])

        fn_addr_fallback   = int(fn_addr_hex,      16) if fn_addr_hex      else None
        sink_addr_fallback = int(ir_sink_addr_hex, 16) if ir_sink_addr_hex else None

        print(f"  sink          : {sink_full_name} (group={sink_group}, ordinal={sink_ordinal})")
        print(f"  in_function   : {in_function} @ {fn_addr_hex}")
        print(f"  ir_sink_addr  : {ir_sink_addr_hex}")
        print(f"  argc_min      : {argc_min}")

        # --- Tainted arg + call chain ---
        tainted_src_args = [
            a for a in args
            if a.get("is_tainted") and a.get("role") != "dst"
        ]

        if not tainted_src_args:
            print(f"  [!] No tainted src args — falling back to first src arg")
            tainted_src_args = [
                a for a in args
                if a.get("role") == "src"
            ]

        if not tainted_src_args:
            # Source-type sinks (scanf, fgets, gets, read, recv) have no src arg —
            # input comes from stdin/fd. Fall back to the dst arg for call chain resolution.
            dst_args = [a for a in args if a.get("role") == "dst"]
            if not dst_args:
                return {"error": "No src or dst args found in finding"}
            tainted_arg = dst_args[0]
            print(f"  [!] No src args — source-type sink, using dst arg for chain resolution")
        else:
            tainted_arg = tainted_src_args[0]

        external_entry = tainted_arg.get("external_entry")  # "argv" or None
        all_chains   = tainted_arg.get("all_call_chains", [])
        caller_paths = tainted_arg.get("caller_paths", [])

        if not all_chains:
            return {"error": "No call chain found for tainted arg"}

        if chain_index >= len(all_chains):
            return {"error": f"chain_index {chain_index} out of range ({len(all_chains)} chains)"}

        call_chain    = all_chains[chain_index]
        entry_fn_name = call_chain[0]

        print(f"  call chain    : {call_chain}")
        print(f"  entry fn      : {entry_fn_name}")

        # --- Find the caller_path that matches this chain ---
        # all_call_chains has .distinct applied in Joern so it can be shorter
        # than caller_paths — they are NOT reliably parallel by index.
        # Find the first caller_path whose function sequence matches call_chain.
        matching_path = self._find_matching_caller_path(caller_paths, call_chain)

        # --- argv index mapping ---
        payload_argv_index = self._resolve_payload_argv_index([matching_path], entry_fn_name)
        argc_concrete      = max(argc_min or 1, payload_argv_index + 1)
        print(f"  payload argv  : argv[{payload_argv_index}]")
        print(f"  argc_concrete : {argc_concrete}")

        # --- address resolution ---
        res_func      = self.resolve_address(in_function, fallback_addr=fn_addr_fallback)
        func_addr_int = res_func.value if res_func else fn_addr_fallback

        res_sink      = self.resolve_address(sink_full_name, fallback_addr=sink_addr_fallback)
        sink_addr_res = res_sink.value if res_sink else sink_addr_fallback
        sink_addr_int = self._find_call_site_in_func(
            func_addr_int,
            sink_full_name,
            sink_ordinal=sink_ordinal,
            fallback_addr=sink_addr_res,
        )

        sink_plt_addr = self._resolve_sink_plt_alias(
            sink_full_name,
            fallback_addr=sink_addr_res  # sink_addr_res is now only a last resort
        )
        if not sink_plt_addr:
            return {"error": f"Sink '{sink_full_name}' not found in PLT, symbols, or blueprint — cannot set find target"}
        print(f"  sink PLT addr  : {hex(sink_plt_addr) if sink_plt_addr else 'NOT FOUND'}")


        if self._is_implicit_entry(entry_fn_name):
            chain_without_entry = call_chain[1:]
            print(f"  entry fn 'main' dropped from waypoints (always visited)")
        elif len(call_chain) == 1:
            # Single-function non-main chain — entry fn is the only element.
            # Strip it so chain_without_entry is empty, enabling the fallback
            # call_state path which starts directly at this function.
            chain_without_entry = []
            print(f"  entry fn '{entry_fn_name}' is sole chain element — stripped for fallback")
        else:
            # Multi-function non-main chain — keep all elements as waypoints.
            # Entry fn stays as first waypoint to enforce correct call path.
            chain_without_entry = call_chain
            print(f"  entry fn '{entry_fn_name}' kept as first waypoint (not main)")

        waypoint_addrs = self._resolve_waypoint_addresses(chain_without_entry, fn_addresses)

        # Always resolve entry_fn_addr — needed for fallback call_state regardless
        # of whether chain_without_entry is empty or not.
        res_entry     = self.resolve_address(entry_fn_name, fallback_addr=fn_addr_fallback)
        entry_fn_addr = res_entry.value if res_entry else None
        print(f"  entry_fn_addr  : {hex(entry_fn_addr) if entry_fn_addr else 'FAILED'}")

        # --- Source-is-sink detection ---
        # If the sink function is also a registered input source (e.g. read, fgets,
        # recv), the find predicate fires at the PLT entry before the SimProcedure
        # runs — so OFFICIAL_INPUT_SOURCES will be empty on the found state and
        # registers rdi/rsi/rdx hold the exact call-site arguments.
        # We flag this so Phase 3 extracts the witness from registers instead of
        # trying to concretize a symbolic buffer that doesn't exist yet.
        source_is_sink = sink_full_name in SOURCE_HOOK_REGISTRY
        if source_is_sink:
            print(f"  [!] source-is-sink: '{sink_full_name}' is a registered source hook")
            print(f"      witness will be extracted from call-site registers in Phase 3")

        print(f"\n  waypoints:")
        for name, addr in zip(chain_without_entry, waypoint_addrs):
            print(f"    [{name}] : {hex(addr) if addr else 'FAILED'}")
        print(f"  sink call site : {hex(sink_addr_int) if sink_addr_int else 'FAILED'}")

        if not sink_addr_int:
            return {"error": "Could not resolve sink call site"}
        if any(a is None for a in waypoint_addrs):
            return {"error": "Could not resolve one or more waypoint addresses"}

        return {
            "sink_full_name":      sink_full_name,
            "sink_addr_int":       sink_addr_int,
            "sink_plt_addr":       sink_plt_addr,
            "sink_fn_addr":        func_addr_int,
            "joern_call_chain":    call_chain,
            "chain_without_entry": chain_without_entry,
            "waypoint_addrs":      waypoint_addrs,
            "payload_argv_index":  payload_argv_index,
            "argc_concrete":       argc_concrete,
            "argc_min":            argc_min,
            "finding_args":        args,
            "entry_fn_addr":       entry_fn_addr,
            "external_entry":      external_entry,
            "binary_name":         binary_name,
            "source_is_sink":      source_is_sink,
            "in_function": in_function,
        }

    # ------------------------------------------------------------------ #
    # HELPERS                                                            #
    # ------------------------------------------------------------------ #

    def _resolve_payload_argv_index(self, caller_paths, entry_fn_name):
        for path in caller_paths:
            for node in path:
                if node.get("label") == "PARAM" and node.get("function") == entry_fn_name:
                    param_order = node.get("param_order")
                    if param_order is not None:
                        print(f"  [argv-map] param_order={param_order} in {entry_fn_name} → argv[{param_order}]")
                        return param_order

        print(f"  [argv-map] Could not determine argv index — defaulting to argv[1]")
        return 1

    def _resolve_waypoint_addresses(self, call_chain, fn_addresses):
        """
        Resolves each function in the call chain to a concrete rebased address.
        Priority: angr symbol table → PLT → blueprint address + rebase offset.
        """
        addrs = []
        loader_base = self.project.loader.main_object.mapped_base

        for fn_name in call_chain:
            addr = None

            # 1. Try angr symbol table first (most reliable)
            sym = self.project.loader.find_symbol(fn_name)
            if sym:
                addr = sym.rebased_addr
                print(f"  [wp-resolve] {fn_name} via symbol: {hex(addr)}")

            # 2. Try PLT
            if not addr:
                plt_map = getattr(self.project.loader.main_object, 'plt', {})
                if fn_name in plt_map:
                    addr = plt_map[fn_name]
                    print(f"  [wp-resolve] {fn_name} via PLT: {hex(addr)}")

            # 3. Try blueprint address + rebase correction
            if not addr:
                fn_hex = fn_addresses.get(fn_name)
                if fn_hex:
                    blueprint_addr = int(fn_hex, 16)
                    addr = loader_base + blueprint_addr
                    print(f"  [wp-resolve] {fn_name} via blueprint rebase: {hex(addr)}")

            if not addr:
                print(f"  [wp-resolve] {fn_name}: FAILED")

            addrs.append(addr)

        return addrs

    def _find_matching_caller_path(self, caller_paths, call_chain):
        """
        Finds the first caller_path whose function sequence matches call_chain.
        Needed because all_call_chains has .distinct applied in Joern, making it
        shorter than caller_paths — they are not reliably parallel by index.
        Falls back to caller_paths[0] if no match is found.
        """
        for path in caller_paths:
            seen = []
            for node in path:
                fn = node.get("function")
                if fn and (not seen or seen[-1] != fn):
                    seen.append(fn)
            if seen == call_chain:
                return path

        print(f"  [!] _find_matching_caller_path: no exact match for {call_chain}, falling back to caller_paths[0]")
        return caller_paths[0] if caller_paths else []

    def _reconstruct_symbolic_call_chain(self, found_state):
        kb_funcs  = self.project.kb.functions
        chain     = []
        prev_name = None

        for addr in found_state.history.bbl_addrs.hardcopy:
            func = kb_funcs.floor_func(addr)
            if func is None:
                continue
            name = func.name
            if name != prev_name:
                chain.append(name)
                prev_name = name

        return chain

    # Used for metadata enrichment for future uses, see "_extract_forward_result"
    # purely enrichment for the output JSON, not used in any logic decisions
    def _analyze_sink_argument_flow(self, found_state, ctx):
        """
        At the moment the sink PLT is hit, inspect each sink argument register.
        For each register, determine which symbolic argv_i variables influence it
        (pure AST check, no SAT), and concretize its value.
        For variadic sinks (printf family), scans rdx > rcx > r8 > r9 for taint
        intersection with OFFICIAL_INPUT_SOURCES syms instead of assuming rsi=src.
        Returns a list of dicts, one per argument.
        """
        ARG_REGISTERS = {
            "strcpy":   [("rdi", "dst"), ("rsi", "src")],
            "strcat":   [("rdi", "dst"), ("rsi", "src")],
            "strncpy":  [("rdi", "dst"), ("rsi", "src"), ("rdx", "size")],
            "strncat":  [("rdi", "dst"), ("rsi", "src"), ("rdx", "size")],
            "memcpy":   [("rdi", "dst"), ("rsi", "src"), ("rdx", "size")],
            "memmove":  [("rdi", "dst"), ("rsi", "src"), ("rdx", "size")],
            "gets":     [("rdi", "dst")],
            "fgets":    [("rdi", "dst"), ("rsi", "size")],
            "scanf":    [("rsi", "dst")],
            "fscanf":   [("rdx", "dst")],
            "sscanf":   [("rdx", "dst")],
            "read":     [("rsi", "dst"), ("rdx", "size")],
            "recv":     [("rsi", "dst"), ("rdx", "size")],
            # variadic sinks: dst + fmt only — src resolved dynamically below
            "printf":   [("rdi", "fmt")],
            "fprintf":  [("rsi", "fmt")],
            "sprintf":  [("rdi", "dst"), ("rsi", "fmt")],
            "snprintf": [("rdi", "dst"), ("rsi", "size"), ("rdx", "fmt")],
            "vsnprintf":[("rdi", "dst"), ("rsi", "size"), ("rdx", "fmt")],
        }

        sink_name = ctx["sink_full_name"]
        arg_map   = ARG_REGISTERS.get(sink_name)

        if arg_map is None:
            print(f"  [flow] No register map for sink '{sink_name}' — skipping")
            return []

        print(f"  [flow] Analyzing sink argument flow for '{sink_name}'")

        # Build source variable name set for taint intersection (pure AST, no SAT)
        is_argv_binary = found_state.globals.get('is_argv_binary', True)
        sources        = found_state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        source_var_names = set()
        if not is_argv_binary and sources:
            for s in sources:
                sym = s.get("sym")
                if sym is not None:
                    source_var_names |= sym.variables

        results = []

        for reg_name, role in arg_map:
            reg_val = getattr(found_state.regs, reg_name)

            if role == "dst":
                dst_arg = next(
                    (a for a in ctx["finding_args"] if a.get("role") == "dst"),
                    None
                )
                joern_meta_dst = {}
                if dst_arg:
                    joern_meta_dst = {
                        "joern_is_tainted": dst_arg.get("is_tainted", False),
                        "external_entry":   dst_arg.get("external_entry", None),
                        "dst_kind":         dst_arg.get("dst_kind", None),
                        "is_inter_proc":    dst_arg.get("is_inter_proc", None),
                        "call_chains":      dst_arg.get("all_call_chains", []),
                    }
                entry = {
                    "role":           "dst",
                    "register":       reg_name,
                    "joern_metadata": joern_meta_dst,
                }
                print(f"    [dst] {reg_name} | joern_meta={joern_meta_dst}")

            elif role == "fmt":
                # Format string argument — label it, do not treat as src
                entry = {
                    "role":     "fmt",
                    "register": reg_name,
                }
                print(f"    [fmt] {reg_name} | format string argument (not taint source)")

            elif role == "src":
                src_arg = next(
                    (a for a in ctx["finding_args"] if a.get("role") == "src"),
                    None
                )
                if src_arg:
                    tainted        = src_arg.get("is_tainted", False)
                    chains         = src_arg.get("all_call_chains", [])
                    external_entry = src_arg.get("external_entry", None)

                    if is_argv_binary:
                        entry = {
                            "role":       "src",
                            "register":   reg_name,
                            "argv_index": ctx.get("payload_argv_index", None),
                            "joern_metadata": {
                                "joern_is_tainted": tainted,
                                "external_entry":   external_entry,
                                "call_chains":      chains,
                            },
                        }
                        print(f"    [src] {reg_name} | tainted={tainted} external={external_entry} argv_index={ctx.get('payload_argv_index')} chains={chains}")
                    else:
                        source_fns = [s.get("source_fn") for s in sources] if sources else None
                        if source_fns is None:
                            print(f"  [warn] no OFFICIAL_INPUT_SOURCES found for non-argv binary — source_fns unknown")
                        entry = {
                            "role":       "src",
                            "register":   reg_name,
                            "source_fns": source_fns,
                            "joern_metadata": {
                                "joern_is_tainted": tainted,
                                "external_entry":   None,
                                "call_chains":      chains,
                            },
                        }
                        print(f"    [src] {reg_name} | tainted={tainted} source_fns={source_fns} chains={chains}")
                else:
                    entry = {
                        "role":           "src",
                        "register":       reg_name,
                        "joern_metadata": {"joern_is_tainted": False},
                    }
                    print(f"    [src] {reg_name} | no src arg found in finding_args")

            elif role == "size":
                influenced_by = list(reg_val.variables)
                try:
                    concrete_int = found_state.solver.eval(reg_val)
                    concrete_hex = hex(concrete_int)
                except Exception as e:
                    concrete_int = None
                    concrete_hex = f"ERROR: {e}"
                size_arg = next(
                    (a for a in ctx["finding_args"] if a.get("role") == "size"),
                    None
                )
                joern_meta_size = {}
                if size_arg:
                    joern_meta_size = {
                        "joern_is_tainted": size_arg.get("is_tainted", False),
                        "external_entry":   size_arg.get("external_entry", None),
                        "call_chains":      size_arg.get("all_call_chains", []),
                    }
                entry = {
                    "role":           "size",
                    "register":       reg_name,
                    "influenced_by":  influenced_by,
                    "concrete_hex":   concrete_hex,
                    "joern_metadata": joern_meta_size,
                }
                print(f"    [size] {reg_name} = {concrete_hex} | influenced_by: {influenced_by} | joern_meta={joern_meta_size}")

            else:
                entry = {"role": role, "register": reg_name}

            results.append(entry)

        # --- Variadic taint scan (FMT sinks only) ---
        if sink_name in self._VARIADIC_SINKS:
            print(f"  [flow] variadic sink — scanning {self._VARIADIC_CANDIDATE_REGS} for taint intersection")
            src_arg = next(
                (a for a in ctx["finding_args"] if a.get("role") == "src"),
                None
            )
            tainted = src_arg.get("is_tainted", False) if src_arg else False
            chains  = src_arg.get("all_call_chains", []) if src_arg else []
            found_tainted_reg = None

            for candidate in self._VARIADIC_CANDIDATE_REGS:
                candidate_val  = getattr(found_state.regs, candidate)
                candidate_vars = candidate_val.variables
                intersection   = candidate_vars & source_var_names

                if intersection:
                    found_tainted_reg = candidate
                    source_fns = [s.get("source_fn") for s in sources] if sources else None
                    entry = {
                        "role":       "src",
                        "register":   candidate,
                        "source_fns": source_fns,
                        "joern_metadata": {
                            "joern_is_tainted": tainted,
                            "external_entry":   None,
                            "call_chains":      chains,
                        },
                    }
                    print(f"    [src] {candidate} | taint intersection HIT — tainted={tainted} source_fns={source_fns} chains={chains}")
                    results.append(entry)
                    break

            if found_tainted_reg is None:
                print(f"  [flow] variadic sink — no taint intersection found in any candidate register")
                # Emit a placeholder so the caller knows we looked
                results.append({
                    "role":     "src",
                    "register": None,
                    "note":     "variadic: no tainted register found via intersection scan",
                    "joern_metadata": {"joern_is_tainted": tainted},
                })

        return results

    def _is_implicit_entry(self, fn_name):
        """
        Returns True if this function is always implicitly visited by angr's
        entry_state — meaning it adds no value as an explicit waypoint.
        """
        return fn_name in {"main", "_main", "wmain"}

    # ------------------------------------------------------------------ #
    # ENTRY STATE BUILDER                                                #
    # ------------------------------------------------------------------ #

    def _build_entry_state(self, ctx):
        print(f"\n[FWD] PHASE 1: BUILDING ENTRY STATE")

        argc_min      = ctx.get("argc_min")        # None for non-argv binaries
        argc_concrete = ctx["argc_concrete"]

        is_argv_binary = ctx.get("external_entry") == "argv"    

        binary_name = ctx.get("binary_name", "target")
        argv_sym = [claripy.BVV((binary_name + "\x00").encode())]    # argv[0] always concrete

        if is_argv_binary:
            argv_sym_bits = self.settings.get("ARGV_SYMBOLIC_SIZE_BYTES") * 8
            for i in range(1, argc_concrete):
                sym = claripy.BVS(f"argv_{i}", argv_sym_bits)
                argv_sym.append(sym)
                print(f"  symbolic argv_{i} : {argv_sym_bits} bits")

        elif argc_min is not None:
            # satisfy main's argc guard without symbolic slots
            for i in range(1, argc_min + 1):
                argv_sym.append(claripy.BVV(f"dummy_{i}\x00".encode()))
                print(f"  concrete dummy argv_{i} (argc guard pad)")
        else:
            print(f"  non-argv binary — no symbolic argv slots created")

        state = self.project.factory.entry_state(
            args=argv_sym,
            add_options={
                angr.options.SYMBOL_FILL_UNCONSTRAINED_MEMORY,
                angr.options.SYMBOL_FILL_UNCONSTRAINED_REGISTERS,
                angr.options.LAZY_SOLVES,
                #angr.options.REPLACEMENT_SOLVER,
            },
        )


        # Null-terminate each symbolic argv slot to prevent solver confusion 
        # and spurious paths where argv strings run together in memory.
        if is_argv_binary:
            for i in range(1, argc_concrete):
                sym = argv_sym[i]
                last_byte = sym.get_byte(sym.size() // 8 - 1)
                state.add_constraints(last_byte == 0x00)
                print(f"  null-terminated  : argv_{i}[-1] == 0x00")

        # Record the concrete memory addresses where each argv BVS was written.
        # Used by Phase B to match rsi (src pointer at PLT entry) to the correct argv slot
        # without relying on Joern's param_order inference.
        if is_argv_binary:
            argv_addrs = []
            try:
                # angr lays argv out as: rsi → pointer array → [argv[0]*, argv[1]*, ...]
                # state.regs.rsi at entry_state is the argv pointer (char **)
                argv_ptr = state.solver.eval(state.regs.rsi)
                for i in range(argc_concrete):
                    # each slot is a 64-bit pointer
                    slot_addr = argv_ptr + i * 8
                    str_ptr   = state.solver.eval(state.memory.load(slot_addr, 8, endness=archinfo.Endness.LE))
                    argv_addrs.append(str_ptr)
                    print(f"  [argv-addr] argv[{i}] → 0x{str_ptr:x}")
            except Exception as e:
                print(f"  [argv-addr] failed to resolve argv addresses: {e}")
                argv_addrs = []
            state.globals['OFFICIAL_INPUT_ARGV_ADDRS'] = argv_addrs
        else:
            state.globals['OFFICIAL_INPUT_ARGV_ADDRS'] = []

        state.globals['OFFICIAL_INPUT_ARGV']    = argv_sym if is_argv_binary else None
        state.globals['OFFICIAL_INPUT_ARGC']    = argc_concrete if is_argv_binary else 0
        state.globals['OFFICIAL_INPUT_SOURCES'] = []   # populated by hooks at runtime
        state.globals['waypoints_visited']      = 0
        state.globals['is_argv_binary']         = is_argv_binary
        state.globals['external_entry']         = ctx.get("external_entry")

        print(f"  external_entry   : {ctx.get('external_entry')}")
        print(f"  entry_state addr : {hex(state.addr)}")
        print(f"  argv slots       : {len(argv_sym)}")

        return state

    # ------------------------------------------------------------------ #
    # FORWARD EXPLORATION - REACHABILITY (PHASE A)                       #
    # ------------------------------------------------------------------ #

    def _run_forward_exploration(self, state, ctx):
        print(f"\n[FWD] PHASE 2: FORWARD EXPLORATION")

        sink_addr_int      = ctx["sink_addr_int"]
        sink_plt_addr      = ctx["sink_plt_addr"]
        waypoint_addrs     = ctx["waypoint_addrs"]
        chain_without_entry = ctx["chain_without_entry"]
        max_steps          = self.settings.get("MAX_EXPLORATION_STEPS")

        # Map addr -> (index, name) for fast lookup in step callback
        waypoint_index = {
            addr: (idx, chain_without_entry[idx])
            for idx, addr in enumerate(waypoint_addrs)
        }

        print(f"  waypoints      : {[hex(a) for a in waypoint_addrs]}")
        print(f"  sink call site : {hex(sink_addr_int)}")
        print(f"  sink PLT       : {hex(sink_plt_addr) if sink_plt_addr else 'N/A'}")
        print(f"  max_steps      : {max_steps}")
        print(f"  starting exploration...\n")

        simgr = self.project.factory.simulation_manager(state)
        print(f"  [pre-explore] active={len(simgr.active)}")
                
        simgr.explore(
            find=lambda st: self._reached_sink(
                st, sink_plt_addr, waypoint_addrs,
                entry_fn_addr=ctx.get("entry_fn_addr"),
            ),
            step_func=lambda sm: self._waypoint_step(
                sm, waypoint_index
            ),
            num_find=1,
            # Step limit — disabled by default (angr has no built-in limit).
            # Uncomment to enforce MAX_EXPLORATION_STEPS from config/angr.yaml.
            # n=max_steps,
        )


        print(f"  unconstrained : {len(simgr.unconstrained)}")

        print(f"\n  found     : {len(simgr.found)}")
        print(f"  active    : {len(simgr.active)}")
        print(f"  deadended : {len(simgr.deadended)}")


        return simgr

    def _waypoint_step(self, simgr, waypoint_index):
        """
        Step callback: updates waypoint tracking for every active state.
        waypoint_index maps addr -> (idx, name).
        Enforces strict ordering — a waypoint is only marked visited
        if it is the next expected one in the chain.
        """ 

        # Cap runaway state explosion
        # if len(simgr.active) > 50:
        #     excess = simgr.active[50:]
        #     simgr.active = simgr.active[:50]
        #     simgr.stashes.setdefault('pruned', []).extend(excess)
        #     print(f"  [CAP] active states capped at 50 — {len(excess)} pruned")

            
        for st in simgr.active:
            visited = st.globals.get('waypoints_visited', 0)
            current = st.addr

            # [DEBUG] Uncomment to trace every step during exploration
            #print(f"  [STEP] state={id(st) & 0xFFFF:04x} addr={hex(current)} visited={bin(visited)}")

            if current in waypoint_index:
                idx, name     = waypoint_index[current]
                expected_next = bin(visited).count('1')

                if idx == expected_next:
                    visited |= (1 << idx)
                    st.globals['waypoints_visited'] = visited
                    print(f"  [WP] {name} @ {hex(current)} "
                          f"(state {id(st) & 0xFFFF:04x})")

        if len(simgr.active) % 100 == 0 or len(simgr.active) == 0:
            print(f"  [STEP] active={len(simgr.active)} dead={len(simgr.deadended)}") 


        return simgr

    def _reached_sink(self, state, sink_plt_addr, waypoint_addrs, entry_fn_addr=None):
        """
        Find predicate: true only if the state is at the sink PLT entry
        AND has visited all waypoints in order.
        For single-function chains (no waypoints), checks that the entry
        function appears anywhere in the state's basic-block history.
        """

        #print(f"  [find-probe] addr={hex(state.addr)}")

        if state.addr != sink_plt_addr:
            return False

        # Single-function chain: no waypoint bitmask, use history check instead
        if not waypoint_addrs and entry_fn_addr is not None:
            visited_addrs = state.history.bbl_addrs.hardcopy
            if entry_fn_addr not in visited_addrs:
                print(f"  [SINK] At PLT {hex(sink_plt_addr)} but entry fn "
                    f"{hex(entry_fn_addr)} not in history — skipping")
                return False
            print(f"  [SINK] HIT at PLT {hex(sink_plt_addr)} with entry fn "
                f"{hex(entry_fn_addr)} confirmed in history")
            return True

        # Normal case: waypoint bitmask enforcement
        visited  = state.globals.get('waypoints_visited', 0)
        expected = (1 << len(waypoint_addrs)) - 1

        if visited != expected:
            print(f"  [SINK] At PLT {hex(sink_plt_addr)} but waypoints incomplete "
                f"(visited={bin(visited)}, expected={bin(expected)}) — skipping")
            return False

        print(f"  [SINK] HIT at PLT {hex(sink_plt_addr)} with all waypoints satisfied")
        return True

    # ------------------------------------------------------------------ #
    # RESULT EXTRACTION                                                  #
    # ------------------------------------------------------------------ #

    def _extract_forward_result(self, simgr, ctx, verdict_override=None):
        print(f"\n[FWD] PHASE 3: RESULT EXTRACTION")

        joern_call_chain = ctx["joern_call_chain"]
        sink_addr_int = ctx["sink_addr_int"]

        if not simgr.found:

            prior_vuln = any(
                st.globals.get('stack_chk_fail_detected')
                for st in simgr.deadended
            )
            
            if prior_vuln:
                verdict = "PRIOR_VULNERABILITY_DETECTED"
                print(f"  verdict: {verdict} — __stack_chk_fail reached before target sink")

                # Collect all prior overflow locations across deadended states
                prior_locations = []
                seen_addrs = set()
                for st in simgr.deadended:
                    if not st.globals.get('stack_chk_fail_detected'):
                        continue
                    caller_addr = st.globals.get('stack_chk_fail_caller')
                    if caller_addr is None or caller_addr in seen_addrs:
                        continue
                    seen_addrs.add(caller_addr)

                    # Map address to function name via KB
                    fn_name = None
                    try:
                        kb_fn = self.project.kb.functions.floor_func(caller_addr)
                        if kb_fn:
                            fn_name = kb_fn.name
                    except Exception:
                        pass

                    entry = {
                        "caller_addr": hex(caller_addr),
                        "in_function": fn_name,
                    }
                    prior_locations.append(entry)
                    print(f"  [prior] __stack_chk_fail caller={hex(caller_addr)} function={fn_name}")

                return {
                    "verdict":            verdict,
                    "joern_call_chain":   joern_call_chain,
                    "sink_addr":          hex(sink_addr_int),
                    "message":            "A buffer overflow was detected before reaching the target sink. Fix this vulnerability first and re-run the pipeline.",
                    "prior_overflow_locations": prior_locations,
                }


            verdict = "TIMEOUT" if simgr.active else "UNREACHABLE"
            print(f"  verdict: {verdict}")
            return {
                "verdict":          verdict,
                "joern_call_chain": joern_call_chain,
                "sink_addr":        hex(sink_addr_int),
            }




        found_state = simgr.found[0]

        _dst_reg = self.get_dst_register(ctx.get("sink_full_name"))
        dst_ptr  = found_state.solver.eval(getattr(found_state.regs, _dst_reg))

        rbp     = found_state.solver.eval(found_state.regs.rbp)
        print(f"  [probe] dst_ptr=0x{dst_ptr:x} rbp=0x{rbp:x} buf_size={rbp - 8 - dst_ptr}")

        witness = self._concretize_forward_witness(found_state, ctx)
        verdict = verdict_override if verdict_override else "REACHABLE"


        sink_arg_flow = self._analyze_sink_argument_flow(found_state, ctx)
        src_entry  = next((e for e in sink_arg_flow if e.get("role") == "src"), None)
        src_joern  = next((a for a in ctx["finding_args"] if a.get("role") == "src"), None)
        
        
        if src_entry or src_joern:
            is_argv_binary = found_state.globals.get('is_argv_binary', True)
            if is_argv_binary:
                input_source = {
                    "kind":       "argv",
                    "argv_index": ctx.get("payload_argv_index", None),
                }
            else:
                sources    = found_state.globals.get('OFFICIAL_INPUT_SOURCES', [])
                source_fns = [s.get("source_fn") for s in sources] if sources else None
                if source_fns is None:
                    print(f"  [warn] no OFFICIAL_INPUT_SOURCES found for non-argv binary — source_fns unknown")
                input_source = {
                    "kind":       "syscall_read",
                    "source_fns": source_fns,
                }

            sink_tracked_arg = {
                "sink_arg_role":  "src",
                "sink_arg_index": src_joern.get("arg_index") if src_joern else None,
                "register":       src_entry["register"] if src_entry else None,
                "input_source":   input_source,
            }
        else:
            sink_tracked_arg = None

        prior_vuln = any(
            st.globals.get('stack_chk_fail_detected')
            for st in simgr.deadended
        )
        if prior_vuln:
            print(f"  [warn] __stack_chk_fail detected on a parallel path — prior overflow exists alongside sink reachability")

        print(f"\n[FWD] COMPLETE — verdict: {verdict}")
        return {
            "verdict":                       verdict,
            "joern_call_chain":              joern_call_chain,
            "symbolic_execution_call_chain": self._reconstruct_symbolic_call_chain(found_state),
            "sink_addr":                     hex(sink_addr_int),
            "witness":                       witness,
            "sink_tracked_arg":              sink_tracked_arg,
            "sink_arg_flow":                 sink_arg_flow,
            "prior_vulnerability_detected":  prior_vuln,
            "found_state":                   found_state
        }

    def _concretize_forward_witness(self, found_state, ctx):
        is_argv_binary = found_state.globals.get('is_argv_binary', True)

        if is_argv_binary:
            return self._concretize_argv_witness(found_state, ctx)
        else:
            return self._concretize_source_witness(found_state, ctx)

    def _concretize_sym(self, found_state, sym):
        """
        Concretizes a symbolic bitvector to bytes, hex, int, and printable ascii.
        Returns (raw_bytes, ascii_str, raw_int).
        Raises on solver failure — caller handles the exception.
        """
        byte_len = sym.size() // 8

        # Compute default solution and its effective string length
        default_val    = found_state.solver.eval(sym)
        default_bytes  = default_val.to_bytes(byte_len, byteorder="big")
        default_strlen = len(default_bytes.split(b'\x00')[0])

        raw_bytes = default_bytes
        try:
            n = min(default_strlen, 64)
            printable_constraints = (
                [sym[(sym.size()-1 - i*8):(sym.size()-8 - i*8)] >= 0x20 for i in range(n)] +
                [sym[(sym.size()-1 - i*8):(sym.size()-8 - i*8)] <= 0x7e for i in range(n)]
            )
            printable_val  = found_state.solver.eval(sym, extra_constraints=printable_constraints)
            raw_bytes      = printable_val.to_bytes(byte_len, byteorder="big")
        except Exception:
            pass  # solver cannot satisfy printable range — keep default_bytes

        raw_int = int.from_bytes(raw_bytes, byteorder="big")
        display = raw_bytes.split(b'\x00')[0]
        ascii_str = "".join(
            chr(b) if 32 <= b <= 126 else f"\\x{b:02x}"
            for b in display
        )
        return raw_bytes, ascii_str, raw_int

    def _concretize_argv_witness(self, found_state, ctx, detect_payload=False):
        argc_concrete = ctx["argc_concrete"]
        argv_sym      = found_state.globals.get('OFFICIAL_INPUT_ARGV', [])
        binary_name   = ctx.get("binary_name", "target")

        witness = {}
        witness["argc"]   = {"int": argc_concrete, "status": "SUCCESS"}
        witness["argv_0"] = {"ascii": binary_name, "status": "SUCCESS"}

        for i in range(1, argc_concrete):
            v_name = f"argv_{i}"
            if i >= len(argv_sym):
                witness[v_name] = {"status": "FAILED", "reason": "missing symbolic var"}
                continue

            sym = argv_sym[i]
            try:
                raw_bytes, ascii_str, raw_int = self._concretize_sym(found_state, sym)
                witness[v_name] = {
                    "ascii":  ascii_str,
                    "hex":    raw_bytes.hex(),
                    "int":    raw_int,
                    "status": "SUCCESS",
                }
                preview_len = self.settings.get("WITNESS_ASCII_PREVIEW_LEN")
                print(f"  {v_name} = '{ascii_str[:preview_len]}{'...' if len(ascii_str) > preview_len else ''}'")

            except Exception as e:
                witness[v_name] = {"status": "FAILED", "reason": str(e)}
                print(f"  {v_name} = FAILED ({e})")

        # --- Payload slot detection (Phase B only) ---
        # Only run after overflow constraint has been added to the solver.
        # At that point the payload slot is guaranteed non-zero by the constraint.
        # In Phase A the solver may not have constrained any slot — detection unreliable.
        if detect_payload:
            payload_index = None
            for i in range(1, argc_concrete):
                v_name = f"argv_{i}"
                entry  = witness.get(v_name, {})
                if entry.get("status") != "SUCCESS":
                    continue
                hex_val = entry.get("hex", "")
                if any(c != "0" for c in hex_val):
                    payload_index = i
                    break

            if payload_index is not None:
                witness["payload_argv_index"] = payload_index
                print(f"  [argv-map] detected payload slot: argv[{payload_index}]")
            else:
                fallback = ctx.get("payload_argv_index", 1)
                witness["payload_argv_index"] = fallback
                print(f"  [argv-map] all slots zero — fallback to Joern hint: argv[{fallback}]")

        return witness

    def _concretize_source_witness(self, found_state, ctx):
        sources     = found_state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        binary_name = ctx.get("binary_name", "target")
        sink_full_name = ctx.get("sink_full_name", "unknown")

        if not sources:
            # Source-is-sink case: the find predicate fires at the PLT entry before
            # the SimProcedure runs, so OFFICIAL_INPUT_SOURCES is empty on the found
            # state. The call-site registers (rdi/rsi/rdx) hold the exact arguments
            # the caller set up — these are concrete and meaningful as the witness.
            print(f"  [witness] no OFFICIAL_INPUT_SOURCES — extracting call-site registers")
            try:
                buf_reg  = _SINK_BUF_REG.get(sink_full_name, "rdi")
                size_reg = _SINK_SIZE_REG.get(sink_full_name)

                # buf register points to the destination buffer
                buf_ptr = found_state.solver.eval(getattr(found_state.regs, buf_reg))

                # size register holds how many bytes will be read — key overflow indicator
                size_val = None
                if size_reg:
                    size_raw = getattr(found_state.regs, size_reg)
                    if found_state.solver.symbolic(size_raw):
                        size_val = found_state.solver.min(size_raw)
                    else:
                        size_val = found_state.solver.eval(size_raw)

                # fd is rdi when buf is rsi (read/recv layout), otherwise not applicable
                fd_val = None
                if buf_reg == "rsi":
                    fd_raw = found_state.regs.rdi
                    if not found_state.solver.symbolic(fd_raw):
                        fd_val = found_state.solver.eval(fd_raw)

                key   = f"{sink_full_name}_call"
                entry = {
                    "fn":     sink_full_name,
                    "buf":    hex(buf_ptr),
                    "status": "SUCCESS (source-is-sink)",
                    "note":   (
                        f"'{sink_full_name}' is both the input source and the target sink. "
                        f"Witness is the call-site register state at the moment of the call. "
                        f"Verify buffer capacity at buf={hex(buf_ptr)}"
                        + (f" against size={size_val}" if size_val is not None else "")
                        + "."
                    ),
                }
                if size_val is not None:
                    entry["size"] = size_val
                if fd_val is not None:
                    entry["fd"] = fd_val

                log = f"  {key} — buf={hex(buf_ptr)}"
                if size_val is not None:
                    log += f" size={size_val}"
                if fd_val is not None:
                    log += f" fd={fd_val}"
                print(log)

                return {"binary": binary_name, key: entry}

            except Exception as e:
                print(f"  [witness] call-site register extraction failed: {e}")
                return {"binary": binary_name, "status": "NO_SOURCES"}

        witness = {"binary": binary_name}

        for idx, entry in enumerate(sources):
            fn_name = entry.get("source_fn", "unknown")
            k       = f"{fn_name}_{idx}"
            sym     = entry.get("sym")

            if sym is None:
                witness[k] = {"fn": fn_name, "status": "FAILED", "reason": "no sym"}
                continue

            try:
                raw_bytes, ascii_str, raw_int = self._concretize_sym(found_state, sym)
                witness[k] = {
                    "fn":     fn_name,
                    "ascii":  ascii_str,
                    "hex":    raw_bytes.hex(),
                    "int":    raw_int,
                    "status": "SUCCESS",
                }

                # Print a truncated ascii preview for quick inspection in logs
                preview_len = self.settings.get("WITNESS_ASCII_PREVIEW_LEN")
                print(f"  {k} ({fn_name}) = '{ascii_str[:preview_len]}{'...' if len(ascii_str) > preview_len else ''}'")
            
            except Exception as e:
                witness[k] = {"fn": fn_name, "status": "FAILED", "reason": str(e)}
                print(f"  {k} ({fn_name}) = FAILED ({e})")

        return witness

    # ------------------------------------------------------------------ #
    # BUFFER OVERFLOW DETECTION (PHASE B)                                      #
    # ------------------------------------------------------------------ #

    # Phase B: with a state that has reached the sink, analyze the overflow potential.
    # Main function: _run_overflow_exploration, which dispatches to case handlers for:
    # A) argv binary — symbolic source is argv slot, so we can directly check if the overflowed pointer matches any symbolic argv address.
    # B) symbolic source exists — check if the overflowed pointer can be influenced by any symbolic source, then try to concretize the source values to produce a witness.
    # C) no symbolic source — classify the destination region (stack/heap/global) and apply heuristics based on the classification, sink policy, and presence of canary.
    def _run_overflow_exploration(self, found_state, ctx):
        print(f"\n[FWD] PHASE B: OVERFLOW EXPLORATION")

        sink_full_name = ctx.get("sink_full_name")
        sink_policy    = self.get_sink_policy(sink_full_name)

        print(f"  [phase-b] sink        : {sink_full_name}")

        _dst_reg = self.get_dst_register(sink_full_name)  # or ctx.get("sink_full_name") in _extract_forward_result
        dst_ptr  = found_state.solver.eval(getattr(found_state.regs, _dst_reg))
        rbp     = found_state.solver.eval(found_state.regs.rbp)

        print(f"  [phase-b] dst_ptr     : {hex(dst_ptr)}")
        print(f"  [phase-b] rbp         : {hex(rbp)}")

        is_argv = found_state.globals.get('is_argv_binary')

        # ── CASE A: argv binary ───────────────────────────────────────────
        if is_argv:
            result = self._handle_argv_case(found_state, ctx, sink_full_name, sink_policy)
            return self._normalize_symbolic_result(result, case_label="A")

        sources = found_state.globals.get('OFFICIAL_INPUT_SOURCES', [])

        # ── CASE B: symbolic source exists ───────────────────────────────
        if sources:
            result = self._handle_symbolic_source_case(
                found_state, ctx, sink_full_name, sink_policy, sources, dst_ptr, rbp
            )
            return self._normalize_symbolic_result(result, case_label="B")

        # ── CASE C: no symbolic input ─────────────────────────────────────
        dst_region = self._classify_dst_region(dst_ptr, found_state)
        print(f"  [phase-b] dst_region  : {dst_region}")



        if dst_region == "global":
            # TODO future: global buffer overflow detection
            print(f"  [phase-b] global buffer — not yet implemented")
            return None

        if dst_region == "heap":
            # TODO future: heap buffer overflow detection
            print(f"  [phase-b] heap buffer — not yet implemented")
            return None

        # dst is stack — proceed to concrete path cases
        source_is_sink = ctx.get("source_is_sink", False)
        # print to delete
        print(f"  [DEBUG] source_is_sink={source_is_sink} sink={sink_full_name}")

        # ── CASE C2a: source_is_sink ──────────────────────────────────────
        if source_is_sink:
            return self._handle_source_is_sink_case(
                found_state, ctx, sink_full_name, sink_policy, dst_ptr, rbp
            )

        # ── CASE C2b: concrete path replay ───────────────────────────────
        if not self.project.loader.main_object.plt.get("__stack_chk_fail"):
            print(f"  [phase-b] __stack_chk_fail not in PLT — binary has no canary")

        is_fmt = sink_policy.get("is_printf", False) if sink_policy else False
        if is_fmt:
            print(f"  [phase-b] FMT sink with no symbolic input — skipping")
            return None

        check_bounds = sink_policy.get("check_bounds", False) if sink_policy else False

        if not check_bounds and not sink_policy.get("is_source", False):
            print(f"  [phase-b] unbounded sink — attempting concrete strlen path")

        return self._run_concrete_path_replay(found_state, ctx)
    
    # Helper for Case A (argv binaries) and Case B (symbolic source exists)
    # output dict normalization
    def _normalize_symbolic_result(self, result, case_label):
        """
        Normalize Case A / Case B {satisfiable, buf_size, mode, ...} into
        the approach-suite schema expected by _extract_overflow_result.
        """
        if result is None:
            return None

        satisfiable  = result.get("satisfiable", False)
        buf_size     = result.get("buf_size")
        mode         = result.get("mode")
        size_reg     = result.get("size_reg_name")
        sym_bv       = result.get("sym_bv")
        found_state  = result.get("found_state")
        source_fn    = result.get("source_fn")   # Case B only, None for Case A
        sym_kind     = result.get("sym_kind")    # Case B only, None for Case A

        sym_bytes = (sym_bv.size() // 8) if sym_bv is not None else None

        # operation_len: for bounded use rdx value, for unbounded use sym_bytes
        if mode == "bounded" and size_reg and found_state:
            operation_len          = found_state.solver.eval(getattr(found_state.regs, size_reg))
            operation_len_approach = f"{size_reg}_reg"
        elif sym_bytes is not None:
            operation_len          = sym_bytes
            operation_len_approach = "sym_bv_size"
        else:
            operation_len          = None
            operation_len_approach = "unknown"

        verdict = "OVERFLOW_TRIGGERED" if satisfiable else "OVERFLOW_NOT_TRIGGERED"

        approach_entry = {
            "fired":                  True,
            "case":                   case_label,
            "mode":                   mode,
            "buf_size":               buf_size,
            "sym_bytes":              sym_bytes,
            "size_reg":               size_reg,
            "source_fn":              source_fn,
            "sym_kind":               sym_kind,
            "operation_len":          operation_len,
            "operation_len_approach": operation_len_approach,
            "verdict":                verdict,
        }

        registers = {}
        if found_state:
            registers = {
                "rdi": found_state.solver.eval(found_state.regs.rdi),
                "rsi": found_state.solver.eval(found_state.regs.rsi),
                "rbp": found_state.solver.eval(found_state.regs.rbp),
                "rdx": found_state.solver.eval(found_state.regs.rdx),
            }

        print(f"  [normalize] case={case_label} mode={mode} buf_size={buf_size} "
            f"sym_bytes={sym_bytes} source_fn={source_fn} sym_kind={sym_kind} "
            f"operation_len={operation_len} verdict={verdict}")

        return {
            "approaches":             {"symbolic_satisfiability": approach_entry},
            "registers":              registers,
            "operation_len":          operation_len,
            "operation_len_approach": operation_len_approach,
            "found_state":            found_state,
        }

    # Helper function to classify the destination pointer's memory region
    # def _classify_dst_region(self, dst_ptr: int, found_state) -> str:
    #     """
    #     Classifies where dst_ptr points: 'stack', 'heap', or 'global'.
    #     Uses angr's loader and memory map to determine the region.
    #     """

    #     # Check if in any loaded object's mapped segments (global/static)
    #     for obj in self.project.loader.all_objects:
    #         if obj.min_addr <= dst_ptr < obj.max_addr:
    #             return "global"

    #     # Stack region: [current_rsp, initial_rsp].
    #     # initial_rsp is angr's entry_state rsp — the stack base for this binary.
    #     # current_rsp is the concrete rsp at the sink callsite from found_state.
    #     # This is grounded in the ABI (ELF x86-64 Linux) and requires no magic constant.
    #     _es          = self.project.factory.entry_state()
    #     initial_rsp  = _es.solver.eval(_es.regs.rsp)
    #     current_rsp  = found_state.solver.eval(found_state.regs.rsp)
    #     if current_rsp <= dst_ptr <= initial_rsp:
    #         return "stack"

    #     return "heap"
    def _classify_dst_region(self, dst_ptr: int, found_state) -> str:
        """
        Classifies where dst_ptr points: 'stack', 'heap', or 'global'.
        Uses angr's loader and memory map to determine the region.
        """

        # Check if in any loaded object's mapped segments (global/static)
        for obj in self.project.loader.all_objects:
            if obj.min_addr <= dst_ptr < obj.max_addr:
                return "global"

        # Stack region check, derived from found_state's own call stack —
        # avoids relying on a freshly constructed entry_state(), whose rsp
        # is not guaranteed to match the state that actually produced dst_ptr.
        current_rsp = found_state.solver.eval(found_state.regs.rsp)

        # initial stack pointer for THIS state's thread, from angr's own
        # tracked stack base rather than a new entry_state()
        stack_base = found_state.arch.initial_sp  # angr's configured stack top for this arch/state

        if current_rsp <= dst_ptr <= stack_base:
            return "stack"

        return "heap"

    # Case A: argv binary
    def _handle_argv_case(self, found_state, ctx, sink_full_name, sink_policy):
        """
        CASE A: binary receives attacker input via argv.
        Symbolic argv bitvector already injected in Phase A.
        """
        print(f"  [argv-case] entered _handle_argv_case")

        dst_ptr     = found_state.solver.eval(found_state.regs.rdi)
        rbp         = found_state.solver.eval(found_state.regs.rbp)

        has_canary  = bool(self.project.loader.main_object.plt.get("__stack_chk_fail"))
        canary_addr = rbp - 8
        buf_size    = (canary_addr if has_canary else rbp) - dst_ptr
        print(f"  [argv-case] has_canary  : {has_canary}")

        print(f"  [argv-case] dst_ptr     : {hex(dst_ptr)}")
        print(f"  [argv-case] rbp         : {hex(rbp)}")
        print(f"  [argv-case] canary_addr : {hex(canary_addr)}")
        print(f"  [argv-case] buf_size    : {buf_size}")

        if buf_size <= 0:
            print(f"  [argv-case] invalid buf_size — dst beyond canary, cannot reason")
            return None

        argv_syms  = found_state.globals.get('OFFICIAL_INPUT_ARGV', [])
        argv_addrs = found_state.globals.get('OFFICIAL_INPUT_ARGV_ADDRS', [])

        print(f"  [argv-case] argv_syms count  : {len(argv_syms)}")
        print(f"  [argv-case] argv_addrs count : {len(argv_addrs)}")

        if not argv_syms:
            print(f"  [argv-case] no symbolic argv available")
            return None

        src_ptr       = found_state.solver.eval(found_state.regs.rsi)
        payload_index = None

        print(f"  [argv-case] src_ptr (rsi) : {hex(src_ptr)}")

        if argv_addrs:
            for i, addr in enumerate(argv_addrs):
                if addr == src_ptr:
                    payload_index = i
                    print(f"  [argv-case] rsi matched argv_addrs[{i}] -> argv[{i}]")
                    break

        if payload_index is None:
            payload_index = ctx.get("payload_argv_index", 1)
            print(f"  [argv-case] rsi no addr match — fallback to Joern hint argv[{payload_index}]")

        if payload_index >= len(argv_syms):
            print(f"  [argv-case] symbolic argv not available at index {payload_index}")
            return None

        sym_bv    = argv_syms[payload_index]
        sym_bytes = sym_bv.size() // 8
        print(f"  [argv-case] sym argv[{payload_index}] : {sym_bytes} bytes")

        check_bounds = sink_policy.get("check_bounds", False) if sink_policy else False
        print(f"  [argv-case] check_bounds : {check_bounds}")

        if check_bounds:
            reg_name = _SINK_SIZE_REG.get(sink_full_name, "rdx")
            size_reg = getattr(found_state.regs, reg_name)
            overflow_satisfiable = found_state.solver.satisfiable(
                extra_constraints=[size_reg > buf_size]
            )
            print(f"  [argv-case] overflow ({reg_name} > buf_size={buf_size}) satisfiable: {overflow_satisfiable}")
            return {
                "satisfiable":   overflow_satisfiable,
                "found_state":   found_state,
                "sym_bv":        None,
                "buf_size":      buf_size,
                "mode":          "bounded",
                "size_reg_name": reg_name,
            }
        else:
            if buf_size > sym_bytes:
                print(f"  [argv-case] buf_size={buf_size} > sym_bytes={sym_bytes} — overflow impossible")
                return {"satisfiable": False, "found_state": found_state, "buf_size": buf_size, "mode": "unbounded"}

            sym_bv_bytes = sym_bv.chop(8)
            no_null_before = found_state.solver.And(
                *[b != 0 for b in sym_bv_bytes[:buf_size]]
            )
            overflow_satisfiable = found_state.solver.satisfiable(
                extra_constraints=[no_null_before]
            )
            print(f"  [argv-case] overflow (no null in first {buf_size} bytes) satisfiable: {overflow_satisfiable}")
            return {
                "satisfiable":        overflow_satisfiable,
                "found_state":        found_state,
                "sym_bv":             sym_bv,
                "buf_size":           buf_size,
                "mode":               "unbounded",
                "no_null_constraint": no_null_before,
            }

    # Case B: symbolic source exists
    def _handle_symbolic_source_case(self, found_state, ctx, sink_full_name,
                                    sink_policy, sources, dst_ptr, rbp):
        """
        CASE B: binary receives attacker input via syscall source (read, recv, etc).
        Symbolic source bitvector already injected in Phase A.
        """
        print(f"  [src-case] entered _handle_symbolic_source_case")

        has_canary  = bool(self.project.loader.main_object.plt.get("__stack_chk_fail"))
        canary_addr = rbp - 8
        buf_size    = (canary_addr if has_canary else rbp) - dst_ptr
        print(f"  [src-case] has_canary  : {has_canary}")

        print(f"  [src-case] dst_ptr     : {hex(dst_ptr)}")
        print(f"  [src-case] rbp         : {hex(rbp)}")
        print(f"  [src-case] canary_addr : {hex(canary_addr)}")
        print(f"  [src-case] buf_size    : {buf_size}")

        if buf_size <= 0:
            print(f"  [src-case] invalid buf_size — dst beyond canary, cannot reason")
            return None

        external_entry = ctx.get("external_entry")
        matched = next(
            (s for s in sources if s.get("source_fn") == external_entry),
            sources[0]
        )
        sym_bv    = matched.get("sym")
        sym_bytes = sym_bv.size() // 8 if sym_bv is not None else 0
        source_fn = matched.get("source_fn", "unknown")

        print(f"  [src-case] external_entry : {external_entry}")
        print(f"  [src-case] matched source : {source_fn}")
        print(f"  [src-case] sym_bv present : {sym_bv is not None}")
        print(f"  [src-case] sym_bytes      : {sym_bytes}")

        if sym_bv is None:
            print(f"  [src-case] symbolic source buffer not available")
            return None

        is_retval_hook = source_fn in ("ntohl", "ntohs")
        sym_kind = "return-value" if is_retval_hook else "buffer"
        print(f"  [src-case] sym_kind : {sym_kind}")

        check_bounds = sink_policy.get("check_bounds", False) if sink_policy else False
        is_fmt       = sink_policy.get("is_printf", False) if sink_policy else False
        print(f"  [src-case] check_bounds : {check_bounds}")
        print(f"  [src-case] is_fmt       : {is_fmt}")

        if check_bounds:
            if sink_full_name == "fread":
                print(f"  [src-case] fread size query requires rsi*rdx — not yet implemented, skipping")
                return None

            if is_fmt:
                reg_name = _SINK_SIZE_REG.get(sink_full_name)
                if reg_name is None:
                    print(f"  [src-case] FMT sink '{sink_full_name}' has no size arg — skipping")
                    return None
                print(f"  [src-case] FMT sink '{sink_full_name}' — using {reg_name} size query")
                size_reg = getattr(found_state.regs, reg_name)
                overflow_satisfiable = found_state.solver.satisfiable(
                    extra_constraints=[size_reg > buf_size]
                )
                print(f"  [src-case] overflow ({reg_name} > buf_size={buf_size}) satisfiable: {overflow_satisfiable}")
                return {
                    "satisfiable":   overflow_satisfiable,
                    "found_state":   found_state,
                    "sym_bv":        sym_bv,
                    "buf_size":      buf_size,
                    "mode":          "bounded",
                    "size_reg_name": reg_name,
                    "source_fn":     source_fn,
                    "sym_kind":      sym_kind,
                }

            reg_name = _SINK_SIZE_REG.get(sink_full_name, "rdx")
            size_reg = getattr(found_state.regs, reg_name)
            overflow_satisfiable = found_state.solver.satisfiable(
                extra_constraints=[size_reg > buf_size]
            )
            print(f"  [src-case] overflow ({reg_name} > buf_size={buf_size}) satisfiable: {overflow_satisfiable}")
            return {
                "satisfiable":   overflow_satisfiable,
                "found_state":   found_state,
                "sym_bv":        sym_bv,
                "buf_size":      buf_size,
                "mode":          "bounded",
                "size_reg_name": reg_name,
                "source_fn":     source_fn,
                "sym_kind":      sym_kind,
            }

        else:
            if buf_size > sym_bytes:
                print(f"  [src-case] buf_size={buf_size} > sym_bytes={sym_bytes} — overflow impossible")
                return {
                    "satisfiable": False,
                    "found_state": found_state,
                    "buf_size":    buf_size,
                    "mode":        "unbounded",
                    "source_fn":   source_fn,
                    "sym_kind":    sym_kind,
                }

            _r_rsi = found_state.solver.eval(found_state.regs.rsi)

            _mem_chunks = [found_state.memory.load(_r_rsi + i, 1) for i in range(buf_size)]
            no_null_before = found_state.solver.And(*[b != 0 for b in _mem_chunks])

            overflow_satisfiable = found_state.solver.satisfiable(
                extra_constraints=[no_null_before]
            )
            print(f"  [src-case] overflow satisfiable: {overflow_satisfiable}")

            return {
                "satisfiable":        overflow_satisfiable,
                "found_state":        found_state,
                "sym_bv":             sym_bv,
                "buf_size":           buf_size,
                "mode":               "unbounded",
                "no_null_constraint": no_null_before,
                "source_fn":          source_fn,
                "sym_kind":           sym_kind,
            }

    # Helper for dynamic stack tracker — runs on every register write, checks if it's rsp, and if so records the old and new values along with the instruction pointer in a global ledger.
    @staticmethod
    def _track_rsp_write(state):
        """
        BP_BEFORE breakpoint on reg_write. Records every rsp-decrementing write
        to the rsp_changes ledger in state.globals as (_ip, _old_rsp, _new_rsp).
        """
        try:
            offset = state.solver.eval(state.inspect.reg_write_offset)
            if offset == state.arch.registers['rsp'][0]:
                _ip      = state.solver.eval(state.scratch.ins_addr)
                _old_rsp = state.solver.eval(state.regs.rsp)
                _new_rsp = state.solver.eval(state.inspect.reg_write_expr)
                if _old_rsp != _new_rsp:
                    current_list = list(state.globals.get('rsp_changes', []))
                    current_list.append((_ip, _old_rsp, _new_rsp))
                    state.globals['rsp_changes'] = current_list
        except Exception as e:
            print(f"    [tracker-error] Exception in rsp hook: {e}")

    # Helper create a new "fresh" state from the found state, copying constraints but starting at the entry point. This is used for the source_is_sink case to replay the path to the sink without any potential pollution from the found state, ensuring a clean slate for overflow analysis while keeping the same path constraints.
    def _build_fresh_state(self, found_state, ctx):
        _binary_name = ctx.get("binary_name", "target")
        _fresh = self.project.factory.entry_state(
            args=[claripy.BVV((_binary_name + "\x00").encode())],
            add_options={angr.options.LAZY_SOLVES},
        )
        for _c in found_state.solver.constraints:
            _fresh.add_constraints(_c)

        _fresh.globals['phase_b']      = True
        _fresh.globals['rsp_changes']  = []
        _fresh.inspect.b('reg_write', when=angr.BP_BEFORE, action=AngrInterface._track_rsp_write)
        print(f"  [fresh-state] rsp={hex(_fresh.solver.eval(_fresh.regs.rsp))} constraints={len(_fresh.solver.constraints)} SYMBOL_FILL=absent tracker=injected")
        return _fresh

    # Helper to find the correct sink callsite in the found_state history, then explore to that callsite from a fresh entry state with the same constraints. 
    # This is used in the source_is_sink case to ensure that we reach the correct callsite for overflow analysis, as the find predicate may have fired at the PLT entry before the SimProcedure runs.
    # Checks if the fresh state reaches the sink via the same callsite as the found state, ensuring a clean replay of the path to the sink without any pollution from the found state.
    def _find_sink_callsite(self, found_state, fresh_state, sink_plt, label):
        _bbl_list      = list(found_state.history.bbl_addrs)
        _caller_anchor = None
        for _probe_i in range(1, min(10, len(_bbl_list)) + 1):
            _probe_addr = _bbl_list[-_probe_i]
            try:
                _probe_block = self.project.factory.block(_probe_addr)
                _probe_insns = _probe_block.capstone.insns
                _probe_last  = _probe_insns[-1] if _probe_insns else None
                _calls_plt   = (
                    _probe_last is not None
                    and _probe_last.mnemonic == "call"
                    and _probe_last.op_str == hex(sink_plt)
                )

                if _calls_plt and _caller_anchor is None:
                    _caller_anchor = _probe_addr
                    print(f"  [{label}-anchor] selected: {hex(_caller_anchor)}")
            except Exception as _e:
                print(f"  [{label}-anchor] [-{_probe_i}] ERROR: {_e}")

        if _caller_anchor is None:
            _caller_anchor = _bbl_list[-4]
            print(f"  [{label}-anchor] fallback to -4: {hex(_caller_anchor)}")

        def _find_fn(s):
            if s.addr != sink_plt:
                return False
            _rbbl = list(s.history.bbl_addrs)
            if len(_rbbl) < 2:
                return False
            try:
                _block = self.project.factory.block(_rbbl[-1])
                _insns = _block.capstone.insns
                _last  = _insns[-1] if _insns else None
                _calls = (
                    _last is not None
                    and _last.mnemonic == "call"
                    and _last.op_str == hex(sink_plt)
                )
            except Exception as _fe:
                print(f"  [{label}-find] ERROR: {_fe}")
            return _rbbl[-1] == _caller_anchor

        _simgr = self.project.factory.simgr(fresh_state)
        _simgr.explore(find=_find_fn)
        print(f"  [{label}] found={len(_simgr.found)} active={len(_simgr.active)} dead={len(_simgr.deadended)}")

        if not _simgr.found:
            print(f"  [{label}] replay did not reach correct call site — cannot verify")
            return None

        return _simgr.found[0]

        # Helper to compute the operation length for unbounded sinks without a symbolic
    
    # size argument, using either the sink policy bound or a dynamic strlen replay.
    def _compute_operation_len(self, rs, r_rsi, r_rdi, sink_name, sink_policy):

        def _strlen_walk(addr):
            _max_walk = self.settings.get("MAX_STRLEN_WALK")
            _len = 0
            _b = None
            for _si in range(_max_walk):
                _b = rs.solver.eval(rs.memory.load(addr + _si, 1, endness='Iend_BE'))
                if _b == 0:
                    break
                _len += 1
            _capped = (_si == _max_walk - 1 and _b != 0)
            return _len, _capped

        # --- append-bounded sinks: strncat (and strlcat if ever added) ---
        _APPEND_BOUNDED_SINKS = {"strncat"}  
        if sink_name in _APPEND_BOUNDED_SINKS:
            _n = rs.solver.eval(rs.regs.rdx)
            _dst_len, _dst_capped = _strlen_walk(r_rdi)
            _src_len, _src_capped = _strlen_walk(r_rsi)
            _copy_len = min(_n, _src_len)
            _operation_len = _dst_len + _copy_len + 1
            print(f"  [op-len] operation_len={_operation_len} source=strncat_append_semantics "
                f"(dst_len={_dst_len}, n={_n}, src_len={_src_len}, copy_len={_copy_len})")
            return {
                "operation_len":          _operation_len,
                "operation_len_approach": "strncat_append_semantics",
                "operation_len_capped":   _dst_capped or _src_capped,
                "null_isolated":          None,
            }

        _is_bounded = sink_policy.get("check_bounds") if sink_policy else False
        if _is_bounded:
            _rdx = rs.solver.eval(rs.regs.rdx)
            print(f"  [op-len] operation_len={_rdx} source=rdx_register")
            return {
                "operation_len":          _rdx,
                "operation_len_approach": "rdx_register",
                "operation_len_capped":   False,
                "null_isolated":          None,
            }

        _max_walk      = self.settings.get("MAX_STRLEN_WALK")
        _operation_len = 0
        for _si in range(_max_walk):
            _sb = rs.solver.eval(rs.memory.load(r_rsi + _si, 1, endness='Iend_BE'))
            if _sb == 0:
                break
            _operation_len += 1
        _operation_len_capped = (_si == _max_walk - 1 and _sb != 0)

        _null_byte  = rs.solver.eval(rs.memory.load(r_rsi + _si,     1, endness='Iend_BE'))
        _prev_byte  = rs.solver.eval(rs.memory.load(r_rsi + _si - 1, 1, endness='Iend_BE')) if _si > 0 else None
        _next_byte  = rs.solver.eval(rs.memory.load(r_rsi + _si + 1, 1, endness='Iend_BE'))
        _null_isolated = (
            not _operation_len_capped
            and _null_byte == 0x00
            and (_prev_byte is None or _prev_byte != 0x00)
            and _next_byte != 0x00
        )

        if not _operation_len_capped:
            _operation_len += 1  # null terminator

        print(f"  [op-len] operation_len={_operation_len} source=strlen_replay capped={_operation_len_capped} null_isolated={_null_isolated}")
        return {
            "operation_len":          _operation_len,
            "operation_len_approach": "strlen_replay",
            "operation_len_capped":   _operation_len_capped,
            "null_isolated":          _null_isolated,
        }

    # Helper to run all the different approaches for detecting the overflow
    # And Cross check them against each other
    def _run_approach_suite(self, rs, ledger, r_rdi, r_rbp, r_rsi,
                        operation_len, operation_len_approach, ctx):
        # --- Step 4: find last ledger interval containing rdi ---
        _last_matched_interval = None
        for _ip, _old, _new in ledger:
            if _old > _new and _new <= r_rdi < _old:
                _last_matched_interval = (_ip, _old, _new)

        if _last_matched_interval:
            _alloc_ip, _old_rsp, _new_rsp = _last_matched_interval
            print(f"  [suite-s4] matched: {hex(_old_rsp)} -> {hex(_new_rsp)} alloc_ip={hex(_alloc_ip)}")
        else:
            _alloc_ip = _old_rsp = _new_rsp = None
            print(f"  [suite-s4] rdi not contained in any ledger interval")


        # --- Step 5: run all approaches ---
        _approaches = {}

        _approaches["sub_rsp_imm_vs_reg"] = (
            self._approach_sub_rsp_imm_vs_reg(_alloc_ip, rs)
            if _alloc_ip is not None
            else {"fired": False, "reason": "no matched ledger interval"}
        )

        # if there's no matched ledger interval containing rdi, we can't apply the sub rsp classification approach, 
        # which is a key signal for several other approaches, so we preemptively mark all approaches that rely on it as "demotion_skipped" to 
        # indicate that they were not demoted but their results should be treated with caution due to the lack of this key signal.
        if _alloc_ip is None:
            _approaches["sub_rsp_imm_vs_reg"]["demotion_skipped"] = True

        _approaches["rdi_rsp_derivation"] = self._approach_rdi_rsp_derivation(
            rs, ledger, r_rdi, rs.solver.eval(rs.regs.rsp), r_rbp
        )

        #_approaches["lea_rdi_encoding"]       = self._approach_lea_rdi_encoding(rs, r_rdi, r_rbp)
        _approaches["lea_rdi_encoding"]       = self._approach_lea_rdi_encoding(rs, r_rdi, r_rbp, ctx.get("entry_fn_addr"))

        _fsa_leas = _approaches["lea_rdi_encoding"].get("leas_found", [])



        if not _approaches["lea_rdi_encoding"].get("fired", False) and _fsa_leas:
            _approaches["frame_slot_adjacency"] = self._approach_frame_slot_adjacency(r_rdi, r_rbp, operation_len, _fsa_leas)
        else:
            _approaches["frame_slot_adjacency"] = {"fired": False, "reason": "lea_rdi_encoding_fired_or_no_leas"}

        # Src-bounds check (OOB read): reuses frame_slot_adjacency's offset logic against
        # rsi instead of rdi. Kept separate from "frame_slot_adjacency" and excluded from
        # the generic dst-verdict loop and canary cross-check below, since it answers a
        # different question (read past src) and must not be conflated with write-overflow
        # verdicts on dst.
        _sink_policy_src = self.get_sink_policy(ctx.get("sink_full_name"))
        if _sink_policy_src.get("check_src_bounds") and _fsa_leas:
            _src_res = self._approach_frame_slot_adjacency(r_rsi, r_rbp, operation_len, _fsa_leas, stack_floor=_new_rsp)
            if _src_res.get("fired"):
                _src_buf_size = _src_res.get("buf_size")
                _src_res["verdict"] = (
                    "OVERFLOW_READ_TRIGGERED"
                    if operation_len > _src_buf_size
                    else "OVERFLOW_READ_NOT_TRIGGERED"
                )
                _src_res["overflow_margin"] = operation_len - _src_buf_size
                _src_res["operation_len"] = operation_len
                _src_res["operation_len_approach"] = operation_len_approach
                print(f"  [frame_slot_adjacency_src] buf_size={_src_buf_size} op_len={operation_len} verdict={_src_res['verdict']} margin={_src_res['overflow_margin']}")
            _approaches["frame_slot_adjacency_src"] = _src_res
        else:
            _approaches["frame_slot_adjacency_src"] = {"fired": False, "reason": "check_src_bounds_disabled_or_no_leas"}


        _approaches["retaddr_frame_boundary"] = self._approach_retaddr_frame_boundary(rs, r_rdi, r_rbp)
        _approaches["frame_prologue_sub"]     = self._approach_frame_prologue_sub(ctx)

        _rdi_res = _approaches.get("rdi_rsp_derivation", {})
        _sub_res = _approaches.get("sub_rsp_imm_vs_reg", {})

        print(f"  [xcheck] rdi_rsp_derivation: fired={_rdi_res.get('fired')} via_ledger_fallback={_rdi_res.get('via_ledger_fallback')}")
        print(f"  [xcheck] sub_rsp_imm_vs_reg: fired={_sub_res.get('fired')} classification={_sub_res.get('classification')}")

        # Block 1: ledger fallback + declare -> demote rdi_rsp_derivation
        if (
            _rdi_res.get("fired")
            and _rdi_res.get("via_ledger_fallback")
            and _sub_res.get("fired")
            and _sub_res.get("classification") == "declare"
        ):
            print(f"  [rdi_rsp_derivation] demoted: ledger fallback + declare interval")
            _approaches["rdi_rsp_derivation"] = {
                "fired":  False,
                "reason": "ledger_fallback demoted: matched interval has immediate sub rsp operand"
            }

        # Block 2: alloca -> demote retaddr_frame_boundary + frame_prologue_sub
        if _sub_res.get("fired") and _sub_res.get("classification") == "alloca":
            for _k in ("retaddr_frame_boundary", "frame_prologue_sub"):
                if _approaches.get(_k, {}).get("fired"):
                    print(f"  [{_k}] demoted: alloca interval")
                    _approaches[_k] = {"fired": False, "reason": f"demoted: alloca — {_k} not valid for buf_size"}

        # Block 2b: alloca + lea_rdi_encoding fired -> contradiction, demote lea_rdi_encoding
        _lea_res = _approaches.get("lea_rdi_encoding", {})
        if (
            _sub_res.get("fired")
            and _sub_res.get("classification") == "alloca"
            and _lea_res.get("fired")
        ):
            print(f"  [lea_rdi_encoding] demoted: contradiction — sub_rsp_imm_vs_reg=alloca but lea_rdi_encoding fired")
            _approaches["lea_rdi_encoding"] = {
                "fired": False,
                "reason": "demoted: alloca classification contradicts lea rdi,[rbp-N] encoding"
            }

        # Block 3: rdi > rbp -> demote frame_prologue_sub
        if r_rdi > r_rbp and _approaches.get("frame_prologue_sub", {}).get("fired"):
            print(f"  [frame_prologue_sub] demoted: rdi > rbp — buffer in caller frame")
            _approaches["frame_prologue_sub"] = {
                "fired":  False,
                "reason": "demoted: rdi > rbp — buffer declared in caller frame"
            }

        # padding_threshold
        _approaches["padding_threshold"] = (
            self._approach_padding_threshold(_alloc_ip, _old_rsp, _new_rsp, r_rdi)
            if _alloc_ip is not None
            else {"fired": False, "reason": "no matched ledger interval"}
        )
        if r_rdi > r_rbp and _approaches.get("padding_threshold", {}).get("fired"):
            print(f"  [padding_threshold] demoted: rdi > rbp — buffer in caller frame")
            _approaches["padding_threshold"] = {
                "fired":  False,
                "reason": "demoted: rdi > rbp — buffer in caller frame"
            }
        _pad_res = _approaches.get("padding_threshold", {})
        if (
            _pad_res.get("fired")
            and _pad_res.get("classification") == "alloca"
            and _sub_res.get("fired")
            and _sub_res.get("classification") == "declare"
        ):
            _approaches["padding_threshold"]["contradicted_by_sub_rsp"] = True
            print(f"  [padding_threshold] contradicted by sub_rsp_imm_vs_reg")

        # canary_check
        _approaches["canary_check"] = self._approach_canary_check(
            rs, r_rbp, ctx, r_rdi=r_rdi, operation_len=operation_len
        )

        # caller_frame_scan — cross-function declare only
        if r_rdi > r_rbp:
            _cfs = self._approach_caller_frame_scan(rs, r_rdi, r_rbp, operation_len, ctx)
            _approaches["caller_frame_scan"] = _cfs

        # --- Step 6: attach operation_len and verdict ---
        for _name, _res in _approaches.items():
            if not _res.get("fired") or _name in ("canary_check", "frame_slot_adjacency_src"):
                continue

            _buf_size = _res.get("buf_size") if _res.get("buf_size") is not None else _res.get("buf_size_estimate")
            if _buf_size is not None:
                _res["operation_len"]          = operation_len
                _res["operation_len_approach"] = operation_len_approach

                _res["verdict"] = (
                    "OVERFLOW_TRIGGERED"
                    if operation_len > _buf_size
                    else "OVERFLOW_NOT_TRIGGERED"
                )
                # For triggered cases, also attach the overflow margin (by how many bytes does the operation exceed the buffer size)
                _res["overflow_margin"] = operation_len - _buf_size

        # Cross-check: canary verdict vs other approaches
        _canary_res = _approaches.get("canary_check", {})
        if _canary_res.get("fired"):

            _other_verdicts = [
                _res.get("verdict")
                for _name, _res in _approaches.items()
                if _name not in ("canary_check", "frame_slot_adjacency_src")
                and _res.get("fired")
                and _res.get("verdict") is not None
            ]

            if not _other_verdicts:
                _canary_res["canary_verdict_consistent"] = None
                print(f"  [canary_check] consistency=None — no other fired approaches to compare")
            elif len(set(_other_verdicts)) > 1:
                _canary_res["canary_verdict_consistent"] = None
                print(f"  [canary_check] consistency=None — other approaches disagree among themselves: {set(_other_verdicts)}") 
            else:
                _other_verdict = _other_verdicts[0]
                _canary_verdict = _canary_res.get("verdict")
                _other_triggered     = any(v == "OVERFLOW_TRIGGERED"     for v in _other_verdicts)
                _other_not_triggered = any(v == "OVERFLOW_NOT_TRIGGERED" for v in _other_verdicts)
                if _canary_verdict == "OVERFLOW_TRIGGERED" and _other_not_triggered:
                    _canary_res["canary_verdict_consistent"] = False
                    _canary_res["canary_verdict_conflict"]   = "canary=TRIGGERED but others=NOT_TRIGGERED"
                    print(f"  [canary_check] CONFLICT: canary=TRIGGERED others=NOT_TRIGGERED")
                elif _canary_verdict == "OVERFLOW_UNDETECTED" and _other_triggered:
                    _canary_res["canary_verdict_consistent"] = False
                    _canary_res["canary_verdict_conflict"]   = "canary=UNDETECTED but others=TRIGGERED — canary not reachable"
                    print(f"  [canary_check] CONFLICT: canary=UNDETECTED others=TRIGGERED (canary_reachable={_canary_res.get('canary_reachable')})")
                else:
                    _canary_res["canary_verdict_consistent"] = True
                    _canary_res["canary_verdict_conflict"]   = None
                    print(f"  [canary_check] consistent: canary={_canary_verdict} others={_other_verdict}")

        # Diagnostics summary
        _heuristic_spread_vals = {}
        for _sname in ("retaddr_frame_boundary", "frame_prologue_sub", "padding_threshold"):
            _sres = _approaches.get(_sname, {})
            if _sres.get("fired"):
                _sv = _sres.get("buf_size") if _sres.get("buf_size") is not None else _sres.get("buf_size_estimate")
                if _sv is not None:
                    _heuristic_spread_vals[_sname] = _sv

        _spread_values = list(_heuristic_spread_vals.values())
        _heuristic_buf_size_spread = (max(_spread_values) - min(_spread_values)) if len(_spread_values) >= 2 else None

        _ledger_interval_width = (_old_rsp - _new_rsp) if _old_rsp is not None else None

        _canary_addr = r_rbp - 8
        _write_end = r_rdi + operation_len
        _canary_distance = _canary_addr - _write_end

        _diagnostics = {
            "heuristic_buf_size_spread":  _heuristic_buf_size_spread,
            "heuristic_spread_detail":    _heuristic_spread_vals,
            "ledger_interval_width":      _ledger_interval_width,
            "canary_distance":            _canary_distance,
        }
        print(f"  [diagnostics] spread={_heuristic_buf_size_spread} interval_width={_ledger_interval_width} canary_distance={_canary_distance}")

        return _approaches, _diagnostics

    # Case: C for full concreate where we have a path to the sink
    def _run_concrete_path_replay(self, found_state, ctx):
        print(f"\n  [replay] ── CONCRETE PATH REPLAY ──────────────────────────")

        _sink_name = ctx.get("sink_full_name", "strncat")
        _dst_reg   = self.get_dst_register(_sink_name)
        _dst_ptr   = found_state.solver.eval(getattr(found_state.regs, _dst_reg))
        _sink_plt  = self._resolve_sink_plt_alias(_sink_name)

        print(f"  [replay] sink={_sink_name} plt={hex(_sink_plt) if _sink_plt else 'NOT FOUND'}")
        if not _sink_plt:
            return None

        _fresh = self._build_fresh_state(found_state, ctx)
        _rs    = self._find_sink_callsite(found_state, _fresh, _sink_plt, "replay")
        if _rs is None:
            return None

        _r_rdi  = _rs.solver.eval(_rs.regs.rdi)
        _r_rsi  = _rs.solver.eval(_rs.regs.rsi)
        _r_rdx  = _rs.solver.eval(_rs.regs.rdx)
        _r_rbp  = _rs.solver.eval(_rs.regs.rbp)
        _ledger = list(_rs.globals.get('rsp_changes', []))
        print(f"  [replay] rdi={hex(_r_rdi)} rsi={hex(_r_rsi)} rdx={_r_rdx} rbp={hex(_r_rbp)} rdi_matches={_r_rdi == _dst_ptr} ledger={len(_ledger)}")

        _sink_policy = self.get_sink_policy(_sink_name)
        _op = self._compute_operation_len(_rs, _r_rsi, _r_rdi, _sink_name, _sink_policy)

        # Run all the approaches and diagnostics
        _approaches, _diagnostics = self._run_approach_suite(
            _rs, _ledger, _r_rdi, _r_rbp, _r_rsi,
            _op["operation_len"], _op["operation_len_approach"], ctx
        )

        return {
            "approaches":             _approaches,
            "diagnostics":            _diagnostics,
            "found_state":            found_state,
            "registers":              {"rdi": _r_rdi, "rsi": _r_rsi, "rdx": _r_rdx, "rbp": _r_rbp},
            "ledger":                 _ledger,
            "operation_len":          _op["operation_len"],
            "operation_len_approach": _op["operation_len_approach"],
            "operation_len_capped":   _op["operation_len_capped"],
            "null_isolated":          _op["null_isolated"],
        }

    # Case: C for full concrete where source is sink (e.g. fgets, read)
    def _handle_source_is_sink_case(self, found_state, ctx, sink_full_name,
                                 sink_policy, dst_ptr, rbp):

        print(f"  [DEBUG] ENTERED _handle_source_is_sink_case for sink={sink_full_name}")

        print(f"\n  [source_is_sink] ── SOURCE IS SINK CASE ──────────────────")

        _dst_reg  = self.get_dst_register(sink_full_name)
        _dst_ptr  = found_state.solver.eval(getattr(found_state.regs, _dst_reg))
        _sink_plt = self._resolve_sink_plt_alias(sink_full_name)
        print(f"  [source_is_sink] sink={sink_full_name} plt={hex(_sink_plt) if _sink_plt else 'NOT FOUND'}")
        if not _sink_plt:
            return None

        _fresh = self._build_fresh_state(found_state, ctx)
        _rs    = self._find_sink_callsite(found_state, _fresh, _sink_plt, "source_is_sink")
        if _rs is None:
            return None

        _r_rdi  = _rs.solver.eval(_rs.regs.rdi)
        _r_rsi  = _rs.solver.eval(_rs.regs.rsi)
        _r_rdx  = _rs.solver.eval(_rs.regs.rdx)
        _r_rbp  = _rs.solver.eval(_rs.regs.rbp)
        _ledger = list(_rs.globals.get('rsp_changes', []))
        print(f"  [source_is_sink] rdi={hex(_r_rdi)} rdx={_r_rdx} rbp={hex(_r_rbp)} rdi_matches={_r_rdi == _dst_ptr} rdx_matches={_r_rdx == found_state.solver.eval(found_state.regs.rdx)} ledger={len(_ledger)}")

        # source_is_sink: compute operation_len from the sink's actual size argument(s)
        if sink_full_name in SOURCE_SIZE_REGISTER:
            _size_reg = SOURCE_SIZE_REGISTER[sink_full_name]
            _operation_len = _rs.solver.eval(getattr(_rs.regs, _size_reg))
            _op_approach = f"{_size_reg}_register"

        elif sink_full_name in SOURCE_SIZE_REGISTER_PRODUCT:
            _reg_a, _reg_b = SOURCE_SIZE_REGISTER_PRODUCT[sink_full_name]
            _val_a = _rs.solver.eval(getattr(_rs.regs, _reg_a))
            _val_b = _rs.solver.eval(getattr(_rs.regs, _reg_b))
            _operation_len = _val_a * _val_b
            _op_approach = f"{_reg_a}_x_{_reg_b}_product"

        else:            
            print(f"  [source_is_sink] no size computation defined for '{sink_full_name}' — cannot compute operation_len")
            return None

        print(f"  [source_is_sink] operation_len={_operation_len} source={_op_approach}")
    
        # Run all the approaches and diagnostics
        _approaches, _diagnostics = self._run_approach_suite(
            _rs, _ledger, _r_rdi, _r_rbp, _r_rsi,
            _operation_len, _op_approach, ctx
        )

        return {
            "approaches":             _approaches,
            "diagnostics":            _diagnostics,
            "found_state":            found_state,
            "registers":              {"rdi": _r_rdi, "rsi": _r_rsi, "rdx": _r_rdx, "rbp": _r_rbp},
            "ledger":                 _ledger,
            "operation_len":          _operation_len,
            "operation_len_approach": _op_approach,
            "operation_len_capped":   False,
            "null_isolated":          None,
        }

    # Extract and summarize the results
    def _extract_overflow_result(self, phase_b_result, ctx):
        print(f"\n[FWD] PHASE B: OVERFLOW RESULT EXTRACTION")

        if phase_b_result is None:
            print(f"  phase-b returned no result — analysis incomplete")
            return {
                "verdict":    "OVERFLOW_UNDETECTED",
                "call_chain": ctx.get("joern_call_chain", []),
            }

        _approaches = phase_b_result.get("approaches", {})
        _registers  = phase_b_result.get("registers", {})
        _op_len     = phase_b_result.get("operation_len")
        _op_approach = phase_b_result.get("operation_len_approach")

        # --- print summary table ---
        print(f"\n  {'approach':<30} {'fired':<8} {'classification':<16} {'buf_size':<12} {'margin':<8} {'verdict'}")
        print(f"  {'-'*85}")

        for _name, _res in _approaches.items():
            _fired          = _res.get("fired", False)
            _classification = _res.get("classification", "-")
            _buf_size       = _res.get("buf_size") if _res.get("buf_size") is not None else (_res.get("buf_size_estimate") if _res.get("buf_size_estimate") is not None else "-")
            _verdict        = _res.get("verdict") or _res.get("result") or "-"
            _margin = _res.get("overflow_margin")
            _margin_str = str(_margin) if _margin is not None else "-"

            _extra = ""
            
            if _name == "canary_check":
                _parts = []
                if _res.get("canary_reachable") is not None:
                    _parts.append(f"canary_reachable={_res['canary_reachable']}")
                if _res.get("canary_verdict_consistent") is not None:
                    _parts.append(f"consistent={_res['canary_verdict_consistent']}")
                if _parts:
                    _extra = "  [" + " ".join(_parts) + "]"

            print(f"  {_name:<30} {str(_fired):<8} {str(_classification):<16} {str(_buf_size):<12} {str(_margin_str):<8} {_verdict}{_extra}")



        print(f"  {'-'*85}")
        _op_capped   = phase_b_result.get("operation_len_capped")
        _null_iso    = phase_b_result.get("null_isolated")
        print(f"  operation_len={_op_len} via {_op_approach} capped={_op_capped} null_isolated={_null_iso}")

        _diagnostics = phase_b_result.get("diagnostics", {})
        if _diagnostics:
            print(f"  diagnostics: spread={_diagnostics.get('heuristic_buf_size_spread')} "
                f"interval_width={_diagnostics.get('ledger_interval_width')} "
                f"canary_distance={_diagnostics.get('canary_distance')}")

        print(f"  registers: rdi={hex(_registers.get('rdi',0))} rsi={hex(_registers.get('rsi',0))} rdx={_registers.get('rdx',0)} rbp={hex(_registers.get('rbp',0))}")

        # --- build witness from found_state ---
        _found_state = phase_b_result.get("found_state")
        _witness     = None
        if _found_state is not None:
            _overflow_state = _found_state.copy()
            _is_argv = _overflow_state.globals.get('is_argv_binary')
            if _is_argv:
                _witness = self._concretize_argv_witness(_overflow_state, ctx, detect_payload=True)
            else:
                _witness = self._concretize_source_witness(_overflow_state, ctx)

        # aggregate verdict across all approaches using sound-first hierarchy
        _aggregated = self._aggregate_verdict(phase_b_result)

        return {
            "approaches":            _approaches,
            "diagnostics":            _diagnostics,
            "operation_len":         _op_len,
            "operation_len_approach": _op_approach,
            "registers":             _registers,
            "overflow_witness":      _witness,
            "call_chain":            ctx.get("joern_call_chain", []),
            "aggregated_verdict":    _aggregated,
        }

    # ------------------------------------------------------------------ #
    # BUFFER OVERFLOW DIFFERENT TECHNIQUES AND APPROACHES                #
    # ------------------------------------------------------------------ #

    # Helper to classify the allocation instruction as either a fixed-size declare (sub rsp, imm) or a dynamic alloca (sub rsp, reg). 
    # This is used to inform other approaches about the nature of the stack allocation, 
    # which can affect their validity and results.
    #
    # Approach: sub_rsp_imm_vs_reg — alloca vs declare classifier.
    # Disassembles the rsp-decrement instruction at the matched ledger IP.
    # Immediate operand -> declare (fixed-size local). Register operand -> alloca (dynamic).
    #
    # Downstream effect on other approaches:
    #   DECLARE: lea_rdi_encoding -> Tier 2; rdi_rsp_derivation fallback -> DEMOTED (Block 1);
    #            retaddr_frame_boundary, frame_prologue_sub -> heuristic upper bounds.
    #   ALLOCA:  rdi_rsp_derivation -> Tier 2 (non-fallback or fallback+alloca confirmed);
    #            retaddr_frame_boundary, frame_prologue_sub -> DEMOTED (Block 2);
    #            lea_rdi_encoding -> DEMOTED (Block 2b, offset not fixed at compile time).
    def _approach_sub_rsp_imm_vs_reg(self, alloc_ip, rs):
        """
        Disassemble the rsp-decrement instruction at the matched ledger IP.
        Immediate operand > declare (fixed-size local, size known at compile time).
        Register operand  > alloca (dynamic size, computed at runtime).

        DECLARE (sub rsp, imm): lea_rdi_encoding; retaddr_frame_boundary and
        frame_prologue_sub are heuristic upper bounds; rdi_rsp_derivation can fire.

        ALLOCA (sub rsp, reg): rdi_rsp_derivation when non-fallback;
        padding_threshold heuristic; retaddr_frame_boundary and frame_prologue_sub
        DEMOTED (frame >> buffer); lea_rdi_encoding DEMOTED (offset not fixed).
        """
        try:
            block  = self.project.factory.block(alloc_ip)
            insns  = block.capstone.insns

            if not insns:
                return {"fired": False, "reason": "no instructions at alloc_ip"}

            # The allocation instruction is always the first in the block
            # when angr splits at every rsp write — but we search all insns
            # defensively in case the block boundary shifts.
            target_insn = None
            for insn in insns:
                if insn.insn.address == alloc_ip:
                    target_insn = insn
                    break

            _insns0_fallback = False
            if target_insn is None:
                # alloc_ip may be mid-block — take the first insn as best effort
                print(f"  [sub_rsp_imm_vs_reg] alloc_ip not found in block, falling back to insns[0] @ {hex(insns[0].insn.address)}")
                target_insn = insns[0]
                _insns0_fallback = True

            mnemonic = target_insn.insn.mnemonic.lower()
            op_str   = target_insn.insn.op_str.lower()

            print(f"  [sub_rsp_imm_vs_reg] IP={hex(alloc_ip)} insn='{mnemonic} {op_str}'")


            # We expect either:
            #   sub rsp, 0xN    (immediate -> declare frame alloc)
            #   sub rsp, rax    (register  -> alloca dynamic alloc)
            # Also handle: and rsp, -0xN (alignment), add rsp, -0xN (rare gcc)
            if "rsp" not in op_str and "esp" not in op_str:
                return {
                    "fired":  False,
                    "reason": f"instruction does not touch rsp: '{mnemonic} {op_str}'"
                }

            ops = [o.strip() for o in op_str.split(",")]
            if len(ops) < 2:
                return {"fired": False, "reason": f"cannot parse operands: '{op_str}'"}

            src_op = ops[1]

            # Check if src operand is a hex/decimal immediate
            is_immediate = False
            try:
                # capstone renders immediates as 0xN or decimal
                int(src_op, 0)
                is_immediate = True
            except ValueError:
                is_immediate = False

            if is_immediate:
                classification = "declare"
            else:
                # src_op is a register name (rax, rcx, etc.) -> alloca
                classification = "alloca"

            return {
                "fired":          True,
                "classification": classification,
                "insn":           f"{mnemonic} {op_str}",
                "alloc_ip":       hex(alloc_ip),
                "evidence_quality": "SOUND",
                "insns0_fallback":  _insns0_fallback, 
            }

        except Exception as e:
            print(f"  [sub_rsp_imm_vs_reg] exception: {e}")
            return {"fired": False, "reason": str(e)}

    def _buf_size_from_ledger(self, r_rdi, ledger):
        """
        Return old_rsp - r_rdi for the last ledger interval containing r_rdi.
        Returns None if r_rdi is not contained in any interval.
        """
        _matched = None
        for (_ip, _old, _new) in ledger:
            if _old > _new and _new <= r_rdi < _old:
                _matched = (_old, _new)
        if _matched is None:
            return None
        _old, _new = _matched
        return _old - r_rdi

    # Helper to parse the rbp-relative offset from a source operand string, 
    # with fallback to register value difference if parsing fails but values are consistent. 
    def _parse_rbp_offset(self, src_op, r_rbp, r_rdi):
        """
        Parse the offset N from a capstone operand string like '[rbp - 0x40]' or '[rbp + 0x40]'.
        Returns the absolute buf_size as a positive integer, or None on parse failure.
        Falls back to r_rbp - r_rdi if parsing fails but values are consistent.
        """
        try:
            # Match patterns: [rbp - 0x40], [rbp-0x40], [rbp + 0x40], [rbp - 64]
            _match = re.search(r'rbp\s*([\+\-])\s*(0x[0-9a-f]+|[0-9]+)', src_op)
            if _match:
                _sign  = 1 if _match.group(1) == '+' else -1
                _val   = int(_match.group(2), 0)
                _offset = _sign * _val
                # buf_size is the distance from buffer start to rbp
                # For [rbp - N]: buffer is at rbp-N, size = N (distance to rbp, upper bound)
                _buf_size = abs(_offset)
                return _buf_size
            return None
        except Exception:
            return None

    # Tier 2
    # Approach 2: rdi rsp derivation
    # Tries to derive the buffer size from the relationship between rdi and rsp.
    #
    # rdi (Register Destination Index) = 
    #           passing the first argument to a function (the standard calling convention on Linux/macOS) or acting as a destination pointer for memory operations (strcpy(dst, src) -> dst in rdi). 
    #
    # rsp (Register Stack Pointer) and rbp (Register Base Pointer) = 
    #   are the primary stack pointers. rsp points to the top of the stack, while rbp is often used as a stable frame pointer for referencing local variables and function parameters.
    #
    # If rdi derives directly from rsp without memory loads, it's likely an alloca buffer. 
    # If rdi derives from rbp with a fixed negative offset, it's likely a declare buffer. 
    # This approach is sound where it fires but may fail to classify buffers that derive from rsp/rbp through complex instruction chains or memory loads.
    def _approach_rdi_rsp_derivation(self, rs, ledger, r_rdi, r_rsp, r_rbp):
        """
        Walk backward through the replay bbl history to find the last instruction
        that wrote rdi. 
        If rdi derives from rsp with no memory load -> alloca, buf_size = old_rsp - rdi.
        If rdi derives from rbp with fixed negative offset -> declare, buf_size = offset.
        Sound where it fires. Fails cleanly on indirect load chains.
        """
        try:
            _bbl_addrs = list(rs.history.bbl_addrs)

            # Search the last MAX_BBLS basic blocks — enough to cover any prologue
            MAX_BBLS = self.settings.get("RDI_DERIVATION_MAX_BBLS")
            _search_bbls = _bbl_addrs[-(MAX_BBLS):][::-1]  # reverse: most recent first

            _rdi_registers = {"rdi", "edi", "di", "dil"}
            _rsp_registers = {"rsp", "esp"}
            _rbp_registers = {"rbp", "ebp"}

            for _bbl_addr in _search_bbls:
                try:
                    _block = self.project.factory.block(_bbl_addr)
                    _insns  = list(_block.capstone.insns)[::-1]  # reverse within block too
                except Exception:
                    continue

                for _insn in _insns:
                    _mnem   = _insn.insn.mnemonic.lower()
                    _op_str = _insn.insn.op_str.lower()
                    _ops    = [o.strip() for o in _op_str.split(",")]

                    if len(_ops) < 2:
                        continue

                    _dst_op = _ops[0]
                    _src_op = _ops[1]

                    # Only care about instructions whose destination is rdi
                    if _dst_op not in _rdi_registers:
                        continue

                    print(f"  [rdi_rsp_derivation] found rdi write: '{_mnem} {_op_str}' @ {hex(_insn.insn.address)}")

                    # Case 1: mov rdi, rsp  or  mov rdi, rbp
                    if _mnem == "mov":
                        if _src_op in _rsp_registers:
                            # rdi = rsp -> alloca, buf_size = old_rsp_at_alloc - rdi
                            # Find the last ledger interval containing rdi
                            _buf_size = self._buf_size_from_ledger(r_rdi, ledger)
                            if _buf_size is None:
                                return {
                                    "fired":  False,
                                    "reason": "mov rdi,rsp found but rdi not in any ledger interval"
                                }
                            return {
                                "fired":          True,
                                "classification": "alloca",
                                "buf_size":       _buf_size,
                                "insn":           f"{_mnem} {_op_str}",
                                "insn_addr":      hex(_insn.insn.address),
                                "evidence_quality": "SOUND_UNDER_ASSUMPTION",
                            }
                        
                                                
                        if _src_op in _rbp_registers:
                            return {
                                "fired":  False,
                                "reason": "mov rdi,rbp — cannot verify rdi unmodified after mov, r_rbp - r_rdi unsound"
                            }
                                                                
                        # mov rdi, <register> — try ledger fallback
                        _buf_size = self._buf_size_from_ledger(r_rdi, ledger)
                        if _buf_size is not None:
                            print(f"  [rdi_rsp_derivation] ledger_fallback: r_rdi={hex(r_rdi)} buf_size={_buf_size} src_op='{_src_op}'")
                            return {
                                "fired":               True,
                                "classification":      "alloca",
                                "buf_size":            _buf_size,
                                "insn":                f"{_mnem} {_op_str}",
                                "insn_addr":           hex(_insn.insn.address),
                                "via_ledger_fallback": True,
                                "evidence_quality":    "HEURISTIC",
                            }
                        return {
                            "fired":  False,
                            "reason": f"mov rdi from non-rsp/rbp source '{_src_op}' and rdi not in ledger"
                        }

                    # Case 2: lea rdi, [rsp+N] or lea rdi, [rsp]
                    if _mnem == "lea":
                        if "rsp" in _src_op or "esp" in _src_op:
                            _buf_size = self._buf_size_from_ledger(r_rdi, ledger)
                            if _buf_size is None:
                                return {
                                    "fired":  False,
                                    "reason": "lea rdi,[rsp+N] found but rdi not in any ledger interval"
                                }
                            return {
                                "fired":          True,
                                "classification": "alloca",
                                "buf_size":       _buf_size,
                                "insn":           f"{_mnem} {_op_str}",
                                "insn_addr":      hex(_insn.insn.address),
                                "evidence_quality": "SOUND_UNDER_ASSUMPTION",
                            }
                        # lea rdi, [rbp-N] -> declare, N is buf_size directly
                        if "rbp" in _src_op or "ebp" in _src_op:
                            # Parse the offset from [rbp - 0xN] or [rbp + 0xN]
                            _buf_size = self._parse_rbp_offset(_src_op, r_rbp, r_rdi)
                            if _buf_size is None:
                                return {
                                    "fired":  False,
                                    "reason": f"lea rdi,[rbp+/-N] — could not parse offset from '{_src_op}'"
                                }
                            return {
                                "fired":          True,
                                "classification": "declare",
                                "buf_size":       _buf_size,
                                "insn":           f"{_mnem} {_op_str}",
                                "insn_addr":      hex(_insn.insn.address),
                                "evidence_quality": "SOUND_UNDER_ASSUMPTION",
                            }

                        # lea rdi, [something else] — cannot trace
                        return {
                            "fired":  False,
                            "reason": f"lea rdi from non-rsp/rbp base: '{_src_op}'"
                        }

                    # Any other mnemonic writing rdi (e.g. pop rdi, xor rdi,rdi)
                    # — cannot determine provenance
                    return {
                        "fired":  False,
                        "reason": f"rdi written by unhandled mnemonic '{_mnem}'"
                    }

            return {"fired": False, "reason": f"no rdi write found in last {MAX_BBLS} basic blocks"}

        except Exception as e:
            print(f"  [rdi_rsp_derivation] exception: {e}")
            return {"fired": False, "reason": str(e)}

    # Tier 2
    # Approach 3: lea rdi encoding  
    # Reads the buffer size directly from the instruction encoding of a "lea" instruction if it exists in the replay history.
    # "lea rdi, [rbp-N]" = declare buffer with size N (distance from rbp).  
    def _approach_lea_rdi_encoding(self, rs, r_rdi, r_rbp, entry_fn_addr=None):
        """
        Scan backward through the replay bbl history for the last lea instruction
        that loaded rdi from an rbp-relative address.
        If found: classification=declare, buf_size=N directly from instruction encoding.
        Sound where it fires. Complement to rdi_rsp_derivation for the declare case.
        """
        try:
            _bbl_addrs  = list(rs.history.bbl_addrs)
            if entry_fn_addr is not None:
                _bbl_addrs = [a for a in _bbl_addrs if a >= entry_fn_addr]
            MAX_BBLS    = self.settings.get("LEA_RDI_MAX_BBLS")
            leas_found = []
            #_search_bbls = _bbl_addrs[-(MAX_BBLS):][::-1]
            _search_bbls = list(dict.fromkeys(_bbl_addrs[-(MAX_BBLS):][::-1]))

            _rdi_registers = {"rdi", "edi"}

            for _bbl_addr in _search_bbls:
                try:
                    _block = self.project.factory.block(_bbl_addr)
                    _insns  = list(_block.capstone.insns)[::-1]
                except Exception:
                    continue

                for _insn in _insns:
                    _mnem   = _insn.insn.mnemonic.lower()
                    _op_str = _insn.insn.op_str.lower()

                    if _mnem != "lea":
                        continue

                    _ops = [o.strip() for o in _op_str.split(",", 1)]
                    if len(_ops) < 2:
                        continue

                    _dst_op = _ops[0]
                    _src_op = _ops[1]

                    # Accumulate ALL rbp-relative leas for _approach_frame_slot_adjacency
                    # Must happen before the rdi-only filter below
                    if "rbp" in _src_op or "ebp" in _src_op:
                        _acc_size = self._parse_rbp_offset(_src_op, r_rbp, r_rdi)
                        if _acc_size is not None:
                            leas_found.append({
                                "rbp_offset": _acc_size,
                                "address":    hex(_insn.insn.address),
                                "insn":       f"{_mnem} {_op_str}",
                            })

                    # Only care about lea into rdi
                    if _dst_op not in _rdi_registers:
                        continue

                    print(f"  [lea_rdi_encoding] candidate: '{_mnem} {_op_str}' @ {hex(_insn.insn.address)}")

                    # Must be rbp-relative
                    if "rbp" not in _src_op and "ebp" not in _src_op:
                        # lea rdi from rsp or other base — not this approach's domain
                        print(f"  [lea_rdi_encoding] non-rbp base — skipping")
                        continue

                    # Parse the offset
                    _buf_size = self._parse_rbp_offset(_src_op, r_rbp, r_rdi)
                    if _buf_size is None:
                        print(f"  [lea_rdi_encoding] could not parse offset from '{_src_op}'")
                        leas_found = list({d["address"]: d for d in leas_found}.values())
                        return {
                        "fired":      False,
                        "reason":     f"lea rdi,[rbp+/-N] found but offset unparseable: '{_src_op}'",
                        "leas_found": leas_found,
                        }

                    # Sanity check: encoded offset should match concrete rdi value
                    # r_rdi should equal r_rbp - parsed_offset (within 1 for alignment)
                    _expected_rdi = r_rbp - _buf_size
                    _delta        = abs(_expected_rdi - r_rdi)
                    print(f"  [lea_rdi_encoding] buf_size={_buf_size} expected_rdi={hex(_expected_rdi)} actual_rdi={hex(r_rdi)} delta={_delta}")

                    if _delta > self.settings.get("LEA_RDI_SANITY_DELTA"):
                        # Encoding does not match concrete register — something
                        # between the lea and the sink modified rdi (e.g. pointer
                        # arithmetic). Cannot trust the encoding as buf_size.
                        leas_found = list({d["address"]: d for d in leas_found}.values())
                        return {
                        "fired":      False,
                        "reason":     f"lea encoding delta={_delta} exceeds threshold — rdi modified after lea",
                        "leas_found": leas_found,
                        }
                
                    return {
                        "fired":            True,
                        "classification":   "declare",
                        "buf_size":         _buf_size,
                        "insn":             f"{_mnem} {_op_str}",
                        "insn_addr":        hex(_insn.insn.address),
                        "encoding_delta":   _delta,
                        "evidence_quality": "SOUND_UNDER_ASSUMPTION",
                        "leas_found":       leas_found,
                    }

            leas_found = list({d["address"]: d for d in leas_found}.values())

            return {
                "fired":      False,
                "reason":     "no lea rdi,[rbp-N] found in search window",
                "leas_found": leas_found,
            }

        except Exception as e:
            print(f"  [lea_rdi_encoding] exception: {e}")
            return {"fired": False, "reason": str(e)}

    # Tier 3
    # Approach 4: retaddr frame boundary 
    # heuristic upper bound for declare buffers, leverages x86-64 ABI
    # estimate the buffer size as "rbp+8 - rdi", 
    # the distance from rdi (that points to the buffer start) to the return address on the stack.
    def _approach_retaddr_frame_boundary(self, rs, r_rdi, r_rbp):
        """
        Heuristic upper bound on buf_size for declare buffers.
        On x86-64 ABI: return address is at rbp+8.
        Distance from rdi to return address = rbp + 8 - rdi.
        This is tighter than the full frame size (frame_prologue_sub) because
        it excludes locals and saved registers above rdi in the frame.
        Still a heuristic — does not distinguish individual buffers within
        the region [rdi, rbp+8). Reports as buf_size_estimate, not buf_size.
        """
        try:
            # x86-64 ABI: saved rbp at [rbp], return address at [rbp+8]
            _retaddr_location = r_rbp + 8

            if r_rdi >= _retaddr_location:
                return {
                    "fired":  False,
                    "reason": f"rdi={hex(r_rdi)} is above or at retaddr location={hex(_retaddr_location)} — not a stack buffer below rbp"
                }

            _buf_size_estimate = _retaddr_location - r_rdi

            # Sanity bound: if estimate exceeds MAX_FRAME_SIZE something is wrong
            MAX_FRAME = self.settings.get("RETADDR_BOUNDARY_MAX_FRAME")
            if _buf_size_estimate > MAX_FRAME:
                return {
                    "fired":  False,
                    "reason": f"buf_size_estimate={_buf_size_estimate} exceeds MAX_FRAME={MAX_FRAME} — rbp likely corrupt or not frame pointer"
                }

            # Read the actual return address from concrete replay memory as a
            # sanity check that rbp is valid and points to a real frame.
            _retaddr_val = rs.solver.eval(
                rs.memory.load(
                    _retaddr_location,
                    8,
                    endness=rs.arch.memory_endness
                )
            )
            print(f"  [retaddr_frame_boundary] rbp={hex(r_rbp)} retaddr_loc={hex(_retaddr_location)} retaddr_val={hex(_retaddr_val)}")
            print(f"  [retaddr_frame_boundary] rdi={hex(r_rdi)} buf_size_estimate={_buf_size_estimate}")
            print(f"  [retaddr_frame_boundary] arithmetic check: rbp+8={hex(r_rbp+8)} minus rdi={hex(r_rdi)} = {_buf_size_estimate}")

            # Check retaddr looks like a plausible code address
            _main_obj   = self.project.loader.main_object
            _text_start = _main_obj.min_addr
            _text_end   = _main_obj.max_addr
            _retaddr_plausible = _text_start <= _retaddr_val <= _text_end

            if not _retaddr_plausible:
                print(f"  [retaddr_frame_boundary] retaddr={hex(_retaddr_val)} outside text range [{hex(_text_start)},{hex(_text_end)}] — rbp may not be frame pointer")
                return {
                    "fired":  False,
                    "reason": f"retaddr={hex(_retaddr_val)} not in text segment — rbp not reliable as frame pointer"
                }

            return {
                "fired":             True,
                "buf_size_estimate": _buf_size_estimate,
                "retaddr_val":       hex(_retaddr_val),
                "rbp":               hex(r_rbp),
                "rdi":               hex(r_rdi),
                "evidence_quality":  "HEURISTIC",
            }

        except Exception as e:
            print(f"  [retaddr_frame_boundary] exception: {e}")
            return {"fired": False, "reason": str(e)}

    # Tier 3
    # Approach 5: frame prologue sub 
    # heuristic upper bound for declare buffers, leverages function prologue patterns
    # Look for the 'sub rsp, N' instruction in the function prologue to estimate the full frame size allocated for the function,
    # This instruction 'sub rsp, N' typically indicates the total size of the stack frame required by the function, 
    # including all local variables and buffers; so this means that the buffer in 
    # question must be allocated within that frame, and thus N serves as an upper bound on the buffer size.
    def _approach_frame_prologue_sub(self, ctx):
        """
        Heuristic upper bound on buf_size for declare buffers.
        Disassemble the prologue of the function containing the sink callsite.
        Find the 'sub rsp, N' instruction — N is the full frame size.
        This is an upper bound only: the frame contains all locals, not just
        the target buffer. Reports as buf_size_estimate, not buf_size.
        Independent of register values — useful cross-check for declare cases.
        """
        try:
            _sink_fn_addr = ctx.get("sink_fn_addr")
            if not _sink_fn_addr:
                return {
                    "fired":  False,
                    "reason": "sink_fn_addr not available in ctx"
                }

            print(f"  [frame_prologue_sub] disassembling prologue at {hex(_sink_fn_addr)}")

            # Scan the first N instructions of the function for the frame setup.
            # GCC always emits push rbp / mov rbp,rsp / sub rsp,N in the first
            # few instructions. We scan up to MAX_PROLOGUE_INSNS defensively.
            MAX_INSNS = self.settings.get("FRAME_PROLOGUE_MAX_INSNS")

            _block  = self.project.factory.block(_sink_fn_addr, max_size=MAX_INSNS * 15)
            _insns  = list(_block.capstone.insns)

            _sub_rsp_imm = None

            for _insn in _insns[:MAX_INSNS]:
                _mnem   = _insn.insn.mnemonic.lower()
                _op_str = _insn.insn.op_str.lower()
                _ops    = [o.strip() for o in _op_str.split(",")]

                if len(_ops) < 2:
                    continue

                _dst_op = _ops[0]
                _src_op = _ops[1]

                # sub rsp, 0xN  — main frame allocation
                if _mnem == "sub" and ("rsp" in _dst_op or "esp" in _dst_op):
                    try:
                        _val = int(_src_op, 0)
                        _sub_rsp_imm = _val
                        print(f"  [frame_prologue_sub] found '{_mnem} {_op_str}' @ {hex(_insn.insn.address)} -> frame_size={_val}")
                        break  # first sub rsp is the frame allocation
                    except ValueError:
                        # src is a register — dynamic alloca, not a fixed frame size
                        print(f"  [frame_prologue_sub] sub rsp,reg found — dynamic frame, not a fixed size")
                        return {
                            "fired":  False,
                            "reason": "sub rsp,reg — dynamic frame size, not extractable from prologue"
                        }

                # and rsp, -0xN — alignment-only, not a buffer allocation
                if _mnem == "and" and ("rsp" in _dst_op or "esp" in _dst_op):
                    print(f"  [frame_prologue_sub] found alignment '{_mnem} {_op_str}' @ {hex(_insn.insn.address)}")

            if _sub_rsp_imm is None:
                return {
                    "fired":  False,
                    "reason": "no 'sub rsp, imm' found in prologue — leaf function or non-standard prologue"
                }

            # Sanity bound
            MAX_FRAME = self.settings.get("FRAME_PROLOGUE_MAX_FRAME")
            if _sub_rsp_imm > MAX_FRAME:
                return {
                    "fired":  False,
                    "reason": f"frame_size={_sub_rsp_imm} exceeds MAX_FRAME={MAX_FRAME} — likely disassembly error"
                }

            return {
                "fired":             True,
                "buf_size_estimate": _sub_rsp_imm,
                "fn_addr":           hex(_sink_fn_addr),
                "evidence_quality":  "HEURISTIC",
            }

        except Exception as e:
            print(f"  [frame_prologue_sub] exception: {e}")
            return {"fired": False, "reason": str(e)}

    # Tier 3
    # Approach 6: _approach_padding_threshold
    # Heuristic classifier based on the x86-64 System V ABI stack alignment guarantee.
    #
    # On x86-64 System V ABI, GCC always aligns alloca results to 16 bytes via
    # 'and rsp, -16' after 'sub rsp, <reg>'. This means the padding between the
    # alloca pointer (rdi) and the bottom of the alloca interval (new_rsp) is
    # always 0 or a multiple of 16 — and in practice always 0 for simple buffers.
    # Declare buffers sit at compiler-chosen offsets inside the static frame and
    # can have arbitrary padding values.
    def _approach_padding_threshold(self, alloc_ip, old_rsp, new_rsp, r_rdi):
        """
        Heuristic classifier using fixed ABI alignment threshold.

        Classifies the matched ledger interval as alloca or declare based on
        the padding between rdi and the bottom of the interval (new_rsp).
        Padding <= ABI_ALIGNMENT_DEFAULT → alloca.
        Padding >  ABI_ALIGNMENT_DEFAULT → declare.

        Uses fixed ABI threshold — not bootstrapped from observed cases.
        Reports buf_size (alloca) or buf_size_estimate (declare) accordingly.
        """
        try:
            _padding   = r_rdi - new_rsp
            _threshold = self.settings.get("ABI_ALIGNMENT_DEFAULT")
            print(f"  [padding_threshold] rdi={hex(r_rdi)} new_rsp={hex(new_rsp)} padding={_padding} threshold={_threshold}")

            if _padding <= _threshold:
                _buf_size = old_rsp - r_rdi
                print(f"  [padding_threshold] padding={_padding} <= threshold={_threshold} -> alloca buf_size={_buf_size}")
                return {
                    "fired":          True,
                    "classification": "alloca",
                    "buf_size":       _buf_size,
                    "padding":        _padding,
                    "threshold":      _threshold,
                    "evidence_quality": "HEURISTIC",
                }
            else:
                _buf_size_estimate = old_rsp - new_rsp
                print(f"  [padding_threshold] padding={_padding} > threshold={_threshold} -> declare buf_size_estimate={_buf_size_estimate}")
                return {
                    "fired":             True,
                    "classification":    "declare",
                    "buf_size_estimate": _buf_size_estimate,
                    "padding":           _padding,
                    "threshold":         _threshold,
                    "evidence_quality":  "HEURISTIC",
                }
        except Exception as e:
            print(f"  [padding_threshold] exception: {e}")
            return {"fired": False, "reason": str(e)}

    # Tier 1
    # Approach 7: canary check 
    # heuristic check for overflow reachability, leverages canary overwrite patterns
    # Checks whether the operation would touch the stack canary location at "rbp-8" by executing the 
    # sink in a cloned state and observing whether the canary value changes by the time we reach the return address.
    # "rbp-8" is the standard location for the stack canary on x86-64 Linux with typical compiler settings.
    def _approach_canary_check(self, rs, r_rbp, ctx, r_rdi=None, operation_len=None):
        """
        Execute the sink in a cloned state and check whether the canary
        at rbp-8 was overwritten. Heuristic — misses overflows that do
        not reach the canary.
        """
        try:
            # Standard x86-64 Linux stack canary location is at [rbp-8]
            _canary_addr = r_rbp - 8
            _rs_test     = rs.copy()
            # Set a breakpoint on the return address to check the canary value at function exit
            _r_rdi = _rs_test.solver.eval(_rs_test.regs.rdi)
            _r_rsi = _rs_test.solver.eval(_rs_test.regs.rsi)
            _r_rdx = _rs_test.solver.eval(_rs_test.regs.rdx)
            print(f"  [canary_check] rdi={hex(_r_rdi)} rsi={hex(_r_rsi)} rdx={_r_rdx}")
            _dst_before = _rs_test.solver.eval(
                _rs_test.memory.load(_r_rdi, 16, endness='Iend_BE')
            )
            print(f"  [canary_check] dst first 16 bytes BEFORE: {hex(_dst_before)}")
            # If we have rdi and operation_len, we can check whether the operation would even reach the canary
            _canary_reachable = None
            if r_rdi is not None and operation_len is not None:
                _expected_write_end = r_rdi + operation_len
                _canary_reachable = _expected_write_end > _canary_addr
                print(f"  [canary_check] expected_write_end={hex(_expected_write_end)} canary_addr={hex(_canary_addr)} canary_reachable={_canary_reachable}")
            # Read the initial canary value from concrete memory before execution
            _canary_before = _rs_test.solver.eval(
                _rs_test.memory.load(_canary_addr, 8, endness=_rs_test.arch.memory_endness)
            )
            print(f"  [canary_check] canary_addr={hex(_canary_addr)} canary_before={hex(_canary_before)}")

            # Find the return address so we know where to explore to
            _ret_addr = _rs_test.solver.eval(
                _rs_test.memory.load(
                    _rs_test.solver.eval(_rs_test.regs.rsp),
                    8,
                    endness=_rs_test.arch.memory_endness
                )
            )
            print(f"  [canary_check] return_addr={hex(_ret_addr)}")

            _sim = self.project.factory.simgr(_rs_test)
            _sim.explore(find=_ret_addr)

            print(f"  [canary_check] post-explore found={len(_sim.found)} active={len(_sim.active)} dead={len(_sim.deadended)}")

            if not _sim.found:
                return {
                    "fired":  False,
                    "reason": "explore did not reach return address"
                }

            _canary_after   = _canary_before
            _canary_changed = False

            # Check the canary value in all found states (there may be multiple due to path explosion) — if any of them shows a changed canary, we flag it as an overflow.
            for _st in _sim.found[:4]:
                _val = _st.solver.eval(
                    _st.memory.load(_canary_addr, 8, endness=_st.arch.memory_endness)
                )
                if _val != _canary_before:
                    _canary_after   = _val
                    _canary_changed = True
                    print(f"  [canary_check] canary changed at pc={hex(_st.solver.eval(_st.regs.pc))}")
                    break

            # Debug print the final rsp and rbp values at the return address for the first few found states, to help understand how the overflow reached the canary.
            if _sim.found:
                _st0 = _sim.found[0]
                _rsp_after = _st0.solver.eval(_st0.regs.rsp)
                _rbp_after = _st0.solver.eval(_st0.regs.rbp)
                print(f"  [canary_check] rsp_after={hex(_rsp_after)} rbp_after={hex(_rbp_after)}")
                

            _verdict = "OVERFLOW_TRIGGERED" if _canary_changed else "OVERFLOW_UNDETECTED"

            return {
                "fired":          True,
                "canary_changed": _canary_changed,
                "canary_reachable": _canary_reachable,
                "canary_before":  hex(_canary_before),
                "canary_after":   hex(_canary_after),
                "verdict":        _verdict,
                "evidence_quality": "SOUND" if _canary_changed else "HEURISTIC",
            }

        except Exception as e:
            print(f"  [canary_check] exception: {e}")
            return {"fired": False, "reason": str(e)}

    # Helper extractor ctx call chain for approach X 
    def _get_direct_callees(self, fn_addr):
        """
        Returns set of function names directly called by the function at fn_addr,
        by scanning its basic blocks for call instructions.
        """
        callees  = set()
        visited  = set()
        queue    = [fn_addr]
        max_bbls = self.settings.get("LEA_RDI_MAX_BBLS")
        count    = 0

        while queue and count < max_bbls:
            addr = queue.pop(0)
            if addr in visited:
                continue
            visited.add(addr)
            count += 1

            try:
                blk = self.project.factory.block(addr)
            except Exception as e:
                print(f"[callees-scan] block error at {hex(addr)}: {e}")
                continue

            for insn in blk.capstone.insns:
                if insn.mnemonic == "call":
                    target_str = insn.op_str.strip()
                    print(f"[callees-scan] call @ {hex(insn.address)} target={target_str}")
                    # resolve numeric target to symbol name
                    try:
                        target_addr = int(target_str, 16)
                        sym = self.project.loader.find_symbol(target_addr)
                        if sym and sym.name:
                            print(f"[callees-scan] resolved {hex(target_addr)} -> {sym.name}")
                            callees.add(sym.name)
                        else:
                            # try plt reverse lookup
                            for name, plt_addr in self.project.loader.main_object.plt.items():
                                if plt_addr == target_addr:
                                    print(f"[callees-scan] plt match {hex(target_addr)} -> {name}")
                                    callees.add(name)
                                    break
                    except ValueError:
                        pass

            # follow only intra-function jumps (Ijk_Boring), not calls
            try:
                if blk.vex.jumpkind == "Ijk_Boring":
                    for tgt in blk.vex.constant_jump_targets:
                        if tgt not in visited:
                            queue.append(tgt)
            except Exception:
                pass

        print(f"[callees-scan] fn={hex(fn_addr)} callees={callees}")
        return callees

    # Helper extractor ctx call chain for approach X 
    def _extract_caller_from_symbolic_chain(self, ctx):
        in_function = ctx.get("in_function", "")
        sym_chain   = ctx.get("symbolic_execution_call_chain", [])

        print(f"[caller-recovery] in_function={in_function}")
        print(f"[caller-recovery] chain_length={len(sym_chain)}")
        print(f"[caller-recovery] chain={sym_chain}")

        if not sym_chain or not in_function:
            print(f"[caller-recovery] ABORT: missing chain or in_function")
            return None

        # Resolve in_function address to scan its callees
        res = self.resolve_address(in_function)
        if not res or not res.value:
            print(f"[caller-recovery] ABORT: cannot resolve in_function address")
            return None

        sink_fn_addr = res.value
        callees_of_sink = self._get_direct_callees(sink_fn_addr)
        print(f"[caller-recovery] callees_of_sink={callees_of_sink}")

        candidate_indices = [
            i for i in range(1, len(sym_chain))
            if sym_chain[i] == in_function and sym_chain[i - 1] != in_function
        ]
        print(f"[caller-recovery] raw_candidate_indices={candidate_indices}")

        # Filter: predecessor must not be a callee of in_function (those are re-entries)
        genuine_indices = [
            i for i in candidate_indices
            if sym_chain[i - 1] not in callees_of_sink
        ]
        print(f"[caller-recovery] genuine_indices={genuine_indices}")
        print(f"[caller-recovery] reentry_indices={[i for i in candidate_indices if i not in genuine_indices]}")

        if not genuine_indices:
            print(f"[caller-recovery] ABORT: no genuine call entries found")
            return None

        # Take the last genuine entry — corresponds to the bad path execution
        best_idx    = genuine_indices[-1]
        caller_name = sym_chain[best_idx - 1]
        print(f"[caller-recovery] selected idx={best_idx} caller={caller_name}")

        return caller_name

    # Tier 3
    # Approach 8: Caller Frame Scan
    # Heuristic buf_size recovery for cross-function declare pattern (rdi > rbp).
    # Applies when the destination buffer lives in the caller's frame, not the current
    # function's frame. Recovers the caller from symbolic_execution_call_chain, reads
    # the actual saved caller rbp from memory at [r_rbp] (standard frame: push rbp;
    # mov rbp, rsp), computes target_offset = caller_rbp - r_rdi, then scans the
    # caller's bbls for a matching lea [rbp-N]. Slot boundary = matched offset minus
    # next smaller offset in caller frame (buf_size = slot).
    # Evidence quality: HEURISTIC — slot boundary only, not declared size. Fires=False
    # for single-local callers where no adjacent slot exists.
    def _approach_caller_frame_scan(self, rs, r_rdi, r_rbp, op_len, ctx):
        """
        Recover buf_size for cross-function declare case by scanning the caller's frame.
        Trigger condition: rdi > rbp (buffer lives in caller's frame).
        Evidence quality: HEURISTIC (slot boundary only, not declared size).
        Limitation: fires=False when caller has only one stack local (no adjacency possible).
        """
        print(f"[caller-frame-scan] ── START ──")
        print(f"[caller-frame-scan] r_rdi={hex(r_rdi)} r_rbp={hex(r_rbp)} op_len={op_len}")

        caller_name = self._extract_caller_from_symbolic_chain(ctx)
        if not caller_name:
            print(f"[caller-frame-scan] fired=False reason=caller_name_not_recovered")
            return {"fired": False, "reason": "caller_name_not_recovered"}

        res_caller = self.resolve_address(caller_name)
        if not res_caller or not res_caller.value:
            print(f"[caller-frame-scan] fired=False reason=caller_address_unresolvable caller={caller_name}")
            return {"fired": False, "reason": "caller_address_unresolvable", "caller_name": caller_name}

        caller_addr = res_caller.value
        print(f"[caller-frame-scan] caller={caller_name} addr={hex(caller_addr)}")

        max_bbls   = self.settings.get("LEA_RDI_MAX_BBLS")
        leas_found = []
        visited    = set()
        queue      = [caller_addr]
        bbl_count  = 0

        while queue and bbl_count < max_bbls:
            addr = queue.pop(0)
            if addr in visited:
                continue
            visited.add(addr)
            bbl_count += 1

            try:
                blk   = self.project.factory.block(addr)
                capst = blk.capstone.insns
            except Exception as e:
                print(f"[caller-frame-scan] block decode error at {hex(addr)}: {e}")
                continue

            for insn in capst:
                if insn.mnemonic == "lea":
                    m = re.match(r'\w+,\s*\[rbp\s*-\s*(0x[0-9a-fA-F]+|\d+)\]', insn.op_str)
                    if m:
                        raw    = m.group(1)
                        offset = int(raw, 16) if raw.startswith("0x") else int(raw)
                        print(f"[caller-frame-scan] lea rbp-{hex(offset)} @ {hex(insn.address)}")
                        leas_found.append((offset, insn.address))

            jk = blk.vex.jumpkind
            if jk == "Ijk_Ret":
                continue
            if jk == "Ijk_Call":
                # follow fall-through (instruction after the call)
                last_insn    = capst[-1]
                fallthrough  = last_insn.address + last_insn.size
                if fallthrough not in visited:
                    queue.append(fallthrough)
            else:
                # Ijk_Boring, Ijk_boring conditional — follow all constant targets
                for tgt in blk.vex.constant_jump_targets:
                    if tgt not in visited:
                        queue.append(tgt)

        print(f"[caller-frame-scan] total leas in caller: {len(leas_found)} -> {[(hex(o), hex(a)) for o,a in leas_found]}")

        if not leas_found:
            print(f"[caller-frame-scan] fired=False reason=no_leas_in_caller")
            return {"fired": False, "reason": "no_leas_in_caller", "caller_name": caller_name}


        # Read actual saved caller rbp from the concrete state.
        # Standard frame: push rbp; mov rbp, rsp → saved rbp is at [r_rbp] in memory.
        try:
            caller_rbp = rs.solver.eval(
                rs.memory.load(r_rbp, 8, endness=archinfo.Endness.LE)
            )
            print(f"[caller-frame-scan] caller_rbp from memory: {hex(caller_rbp)}")
        except Exception as e:
            print(f"[caller-frame-scan] fired=False reason=caller_rbp_unreadable: {e}")
            return {"fired": False, "reason": "caller_rbp_unreadable", "caller_name": caller_name}

        # Compute exact target offset: caller_rbp - r_rdi
        target_offset = caller_rbp - r_rdi
        print(f"[caller-frame-scan] target_offset={hex(target_offset)}")

        # Sort descending by offset
        leas_sorted = sorted(leas_found, key=lambda x: x[0], reverse=True)

        # Find the lea matching target_offset exactly, then take the next smaller offset as slot boundary
        slot_size  = None
        buf_offset = None
        for idx, (offset, insn_addr) in enumerate(leas_sorted):
            print(f"[caller-frame-scan] testing lea rbp-{hex(offset)} vs target_offset={hex(target_offset)}")
            if offset != target_offset:
                continue
            # Matched — slot is this offset minus the next smaller offset
            if idx + 1 < len(leas_sorted):
                next_offset = leas_sorted[idx + 1][0]
                slot_size   = offset - next_offset
                buf_offset  = offset
                print(f"[caller-frame-scan] match: buf_offset={hex(buf_offset)} next_offset={hex(next_offset)} slot_size={slot_size}")
            else:
                print(f"[caller-frame-scan] matched lea has no lower neighbor — single local, slot uncomputable")
            break



        if slot_size is None:
            reason = (
                "slot_size_uncomputable"
                if any(o == target_offset for o, _ in leas_found)
                else "no_lea_matches_target_offset"
            )
            print(f"[caller-frame-scan] fired=False reason={reason}")
            return {"fired": False, "reason": reason, "caller_name": caller_name, "caller_addr": hex(caller_addr)}



        verdict         = "OVERFLOW_TRIGGERED" if op_len > slot_size else "OVERFLOW_NOT_TRIGGERED"
        overflow_margin = op_len - slot_size
        print(f"[caller-frame-scan] buf_offset={hex(buf_offset)} slot_size={slot_size} op_len={op_len} verdict={verdict} margin={overflow_margin}")

        return {
            "fired":           True,
            "buf_size":        slot_size,
            "verdict":         verdict,
            "overflow_margin": overflow_margin,
            "caller_name":     caller_name,
            "caller_addr":     caller_addr,
            "buf_rbp_offset":  buf_offset,
            "assumption":      "caller_rbp_unverified__slot_boundary_only",
        }

    # Tier 3
    # Approach 9: Frame Slot Adjacency
    # Heuristic buf_size recovery for same-function pointer-variable declare pattern.
    # Applies when lea_rdi_encoding fired=False (no direct `lea rdi,[rbp-N]` at call site)
    # but rbp-relative leas exist in the bbl history — indicating rdi was loaded indirectly
    # via a pointer variable. Finds the lea whose rbp_offset matches r_rbp - r_rdi, then
    # uses the next smaller rbp_offset in the frame as the slot boundary (buf_size = slot).
    # Evidence quality: HEURISTIC — slot boundary only, not declared size. Tight overflows
    # where op_len <= slot but op_len > actual buf are false negatives by construction.
    def _approach_frame_slot_adjacency(self, r_rdi, r_rbp, op_len, leas_found, stack_floor=None):
        """
        Recover buf_size for same-function pointer-variable declare case.
        Trigger: lea_rdi_encoding fired=False but leas_found is non-empty.
        Strategy: find the lea whose rbp_offset matches r_rbp - r_rdi, then
        take the next smaller offset as the slot boundary.
        Evidence quality: HEURISTIC (slot boundary, not declared size).
        Limitation: fires=False when buffer is the topmost local (no lower neighbor).
        """

        if not leas_found:
            print(f"[frame-slot-adjacency] fired=False reason=no_leas_available")
            return {"fired": False, "reason": "no_leas_available"}

        target_offset = r_rbp - r_rdi
        print(f"[frame-slot-adjacency] target_offset={hex(target_offset)}")

        # Sort descending by rbp_offset (largest = lowest address = topmost local)
        _sorted = sorted(leas_found, key=lambda x: x["rbp_offset"], reverse=True)

        slot_size  = None
        buf_offset = None
        for idx, entry in enumerate(_sorted):
            offset = entry["rbp_offset"]
            print(f"[frame-slot-adjacency] testing rbp_offset={hex(offset)} vs target={hex(target_offset)}")
            if offset != target_offset:
                continue

            # if idx + 1 < len(_sorted):
            #     next_offset = _sorted[idx + 1]["rbp_offset"]
            #     slot_size   = offset - next_offset
            #     buf_offset  = offset
            #     print(f"[frame-slot-adjacency] match: buf_offset={hex(buf_offset)} next_offset={hex(next_offset)} slot_size={slot_size}")
            # else:
            #     print(f"[frame-slot-adjacency] matched lea is topmost local — no lower neighbor, slot uncomputable")
            # break

            if idx + 1 < len(_sorted):
                next_offset = _sorted[idx + 1]["rbp_offset"]
                slot_size   = offset - next_offset
                buf_offset  = offset
                print(f"[frame-slot-adjacency] match: buf_offset={hex(buf_offset)} next_offset={hex(next_offset)} slot_size={slot_size}")
            elif stack_floor is not None:
                next_offset = 0
                slot_size   = offset - next_offset
                buf_offset  = offset
                print(f"[frame-slot-adjacency] no lower neighbor — using rbp boundary: buf_offset={hex(buf_offset)} floor_offset={hex(next_offset)} slot_size={slot_size}")        
            else:
                print(f"[frame-slot-adjacency] matched lea is topmost local — no lower neighbor, slot uncomputable")
                break

        if slot_size is None:
            reason = (
                "slot_size_uncomputable"
                if any(e["rbp_offset"] == target_offset for e in leas_found)
                else "no_lea_matches_target_offset"
            )
            print(f"[frame-slot-adjacency] fired=False reason={reason}")
            return {"fired": False, "reason": reason}

        verdict         = "OVERFLOW_TRIGGERED" if op_len > slot_size else "OVERFLOW_NOT_TRIGGERED"
        overflow_margin = op_len - slot_size
        print(f"[frame-slot-adjacency] buf_offset={hex(buf_offset)} slot_size={slot_size} op_len={op_len} verdict={verdict} margin={overflow_margin}")

        return {
            "fired":            True,
            "buf_size":         slot_size,
            "verdict":          verdict,
            "overflow_margin":  overflow_margin,
            "buf_rbp_offset":   buf_offset,
            "evidence_quality": "HEURISTIC",
            "assumption":       "slot_boundary_only__not_declared_size",
        }

    # ------------------------------------------------------------------ #
    # FINAL AGGREGATION APPROACHES                                       #
    # ------------------------------------------------------------------ #

    # Aggregate verdict approach: sound-first verdict hierarchy over all approach results.
    #
    # Tier 1 (SOUND): symbolic_satisfiability (Cases A/B) or canary_check with
    #   canary_changed=True (Cases C2a/C2b). Mutually exclusive by dispatch.
    # Tier 2 (SOUND_UNDER_ASSUMPTION): rdi_rsp_derivation non-fallback, or fallback
    #   with alloca confirmed; lea_rdi_encoding direct. Both may fire — if they
    #   agree, verdict carries assumption label; if they conflict, emits CONFLICT.
    # Tier 3 (HEURISTIC): no sound approach fired -> NO_VERDICT. Heuristic results
    #   attached as advisory only. _compute_heuristic_strategies called here.
    # canary OVERFLOW_UNDETECTED (canary_changed=False) does not block Tier 2 —
    #   absence of evidence, not counter-evidence.
    def _aggregate_verdict(self, phase_b_result):
        """
        Sound-first verdict hierarchy over all approach results.
        Returns a dict consumed by _extract_overflow_result and surfaced
        in final_aggregation_verdict in the output JSON.

        Tier 1 (SOUND): symbolic_satisfiability or canary_check with canary_changed=True.
        Tier 2 (SOUND_UNDER_ASSUMPTION): rdi_rsp_derivation non-fallback, lea_rdi_encoding.
        Tier 3 (HEURISTIC): all remaining — emits NO_VERDICT with advisory only.
        """

        _approaches = phase_b_result.get("approaches", {})

        # ── Tier 1: SOUND ─────────────────────────────────────────────────────────
        # Two possible SOUND sources:
        #   - symbolic_satisfiability: Cases A and B only. Direct SAT query on the
        #     symbolic BV — if satisfiable, a concrete overflowing input exists.
        #   - canary_check with canary_changed=True: Cases C2a/C2b only. angr
        #     concretely executed the sink and observed the canary byte change.
        # These two are mutually exclusive by dispatch (A/B never run approach-suite;
        # C2a/C2b never run symbolic_satisfiability). Both firing is a pipeline bug.
        _ss = _approaches.get("symbolic_satisfiability", {})
        _cc = _approaches.get("canary_check", {})

        _ss_fired          = _ss.get("fired", False)
        _cc_fired          = _cc.get("fired", False)
        _cc_canary_changed = _cc.get("canary_changed", False)

        assert not (_ss_fired and _cc_fired and _cc_canary_changed), (
            "_aggregate_verdict: symbolic_satisfiability and canary_check(SOUND) "
            "both fired — impossible by dispatch, indicates a pipeline bug"
        )

        if _ss_fired:
            # Verdict comes directly from the SAT query result.
            return {
                "final_verdict":      _ss.get("verdict"),
                "verdict_tier":       1,
                "verdict_tier_label": "SOUND — direct satisfiability query on symbolic input",
                "verdict_source":     "symbolic_satisfiability",
                "verdict_assumption": None,
                "verdict_conflict":   None,
                "heuristic_advisory": None,
                "canary_undetected":  False,
            }

        if _cc_fired and _cc_canary_changed:
            # Canary byte was concretely overwritten — overflow confirmed.
            return {
                "final_verdict":      "OVERFLOW_TRIGGERED",
                "verdict_tier":       1,
                "verdict_tier_label": "SOUND — concrete canary overwrite observed",
                "verdict_source":     "canary_check",
                "verdict_assumption": None,
                "verdict_conflict":   None,
                "heuristic_advisory": None,
                "canary_undetected":  False,
            }

        # canary fired but canary_changed=False → OVERFLOW_UNDETECTED.
        # This is absence of evidence, not evidence of absence — the overflow may
        # exist but the write did not reach the canary address. Does not block Tier 2.
        _cc_undetected = _cc_fired and not _cc_canary_changed

        # Two possible sources, both may fire on the same binary:
        #   - rdi_rsp_derivation non-fallback: buf_size from direct register derivation.
        #     Assumption: rdi unmodified between tracked write and call site.
        #   - rdi_rsp_derivation via ledger fallback + sub_rsp_imm_vs_reg=alloca:
        #     buf_size = old_rsp - r_rdi from RSP ledger. Sound for alloca because
        #     the interval physically bounds the allocation. Block 1 already excluded
        #     this path for declare before _aggregate_verdict is called.
        #   - lea_rdi_encoding: buf_size from lea rdi,[rbp-N] at call site.
        #     Assumption: rdi not modified after the lea.
        _rdi = _approaches.get("rdi_rsp_derivation", {})
        _lea = _approaches.get("lea_rdi_encoding", {})

        _t2_results = []

        _sub = _approaches.get("sub_rsp_imm_vs_reg", {})
        _sub_classification = _sub.get("classification") if _sub.get("fired", False) else None

        # rdi_rsp_derivation is Tier 2 when:
        #   - non-fallback: always sound under assumption (rdi unmodified)
        #   - fallback + alloca: ledger gives old_rsp - r_rdi which is the exact
        #     alloca size; sound under same assumption. Block 1 already demoted it
        #     for declare, so if it survived to here with alloca classification it
        #     is legitimate.
        # Excluded: fallback + declare (Block 1 demoted), fallback + no classifier.
        _rdi_fallback = _rdi.get("via_ledger_fallback", True)
        _rdi_qualifies = (
            _rdi.get("fired", False) and (
                not _rdi_fallback or
                (_rdi_fallback and _sub_classification == "alloca")
            )
        )

        if _rdi_qualifies:
            _assumption = (
                "rdi_unmodified_after_write"
                if not _rdi_fallback
                else "rdi_unmodified_after_write & alloca_confirmed_by_sub_rsp_reg"
            )
            _t2_results.append({
                "source":     "rdi_rsp_derivation",
                "verdict":    _rdi.get("verdict"),
                "assumption": _assumption,
            })

        if _lea.get("fired", False):
            _t2_results.append({
                "source":     "lea_rdi_encoding",
                "verdict":    _lea.get("verdict"),
                "assumption": "no_post_lea_rdi_modification",
            })

        if _t2_results:
            _t2_verdicts = [r["verdict"] for r in _t2_results]
            _assumptions = list(dict.fromkeys(r["assumption"] for r in _t2_results))
            _assumption_str = " & ".join(_assumptions) if len(_assumptions) > 1 else _assumptions[0]

            if len(set(_t2_verdicts)) == 1:
                # Both Tier 2 approaches agree — verdict is sound under the stated assumption.
                return {
                    "final_verdict":      _t2_verdicts[0],
                    "verdict_tier":       2,
                    "verdict_tier_label": "SOUND_UNDER_ASSUMPTION — buf_size from register trace; assumption stated in verdict_assumption",
                    "verdict_source":     [r["source"] for r in _t2_results] if len(_t2_results) > 1 else _t2_results[0]["source"],
                    "verdict_assumption": _assumption_str,
                    "verdict_conflict":   None,
                    "heuristic_advisory": None,
                    "canary_undetected":  _cc_undetected,
                }
            else:
                # Two Tier 2 approaches fired but their buf_size estimates lead to
                # opposite verdicts. Flag explicitly — do not force a verdict.
                _conflict_desc = (
                    f"rdi_rsp_derivation→{_t2_results[0]['verdict']} vs "
                    f"lea_rdi_encoding→{_t2_results[1]['verdict']}: "
                    f"buf_size estimates diverge"
                )
                return {
                    "final_verdict":      "CONFLICT",
                    "verdict_tier":       2,
                    "verdict_tier_label": "SOUND_UNDER_ASSUMPTION — two approaches disagree; see verdict_conflict",
                    "verdict_source":     [r["source"] for r in _t2_results],
                    "verdict_assumption": _assumption_str,
                    "verdict_conflict":   _conflict_desc,
                    "heuristic_advisory": None,
                    "canary_undetected":  _cc_undetected,
                }

        # ── FRAME_UPPER_BOUND override (Case C only, one-sided) ──────────────────
        # Local buffer lies inside [rsp, rbp), so rbp - rdi is an upper bound on its
        # real size. operation_len > bound => overruns saved rbp / return address
        # regardless of true size. Only raises findings, never clears them.
        _pr  = phase_b_result.get("registers") or {}
        _pol = phase_b_result.get("operation_len")
        if ("symbolic_satisfiability" not in _approaches
                and _pol is not None
                and _pr.get("rdi") is not None and _pr.get("rbp") is not None):
            _ub = _pr["rbp"] - _pr["rdi"]
            if 0 < _ub < 0x10000 and _pol > _ub:
                print(f"  [frame-ub] FIRED upper_bound={_ub} op_len={_pol}")
                return {
                    "final_verdict":      "OVERFLOW_TRIGGERED",
                    "verdict_tier":       2,
                    "verdict_tier_label": "FRAME_UPPER_BOUND — operation_len exceeds rbp-rdi (max possible local size)",
                    "verdict_source":     "frame_upper_bound",
                    "verdict_assumption": "stack_local_dst & rbp_is_frame_base",
                    "verdict_conflict":   None,
                    "heuristic_advisory": None,
                    "canary_undetected":  _cc_undetected,
                }

        # ── Tier 3: HEURISTIC only ────────────────────────────────────────────────
        # No SOUND or SOUND_UNDER_ASSUMPTION approach fired.
        # Emit NO_VERDICT. Heuristic results are attached as advisory — they inform
        # the researcher but never drive a verdict. Typical for declare dst binaries
        # where buf_size is not recoverable without full backward data-flow on rdi.
        _heuristic_verdicts = {}
        for _name in ("retaddr_frame_boundary", "frame_prologue_sub", "padding_threshold",
              "caller_frame_scan", "frame_slot_adjacency"):
            _a = _approaches.get(_name, {})
            if _a.get("fired", False) and _a.get("verdict"):
                _heuristic_verdicts[_name] = _a.get("verdict")

        _undetected_note = (
            "canary_check fired but canary_changed=False — write may not have reached canary"
            if _cc_undetected else None
        )

        # ── Compute alternative strategies ───────────────────────────────
        _diagnostics   = phase_b_result.get("diagnostics", {})
        _operation_len = phase_b_result.get("operation_len")
        _heuristic_strategies = (
            self._compute_heuristic_strategies(_approaches, _diagnostics, _operation_len)
            if _operation_len is not None
            else None
        )

        return {
            "final_verdict":        "NO_VERDICT",
            "verdict_tier":         3,
            "verdict_tier_label":   "HEURISTIC — no sound approach fired; see heuristic_advisory",
            "verdict_source":       None,
            "verdict_assumption":   None,
            "verdict_conflict":     None,
            "heuristic_advisory":   _heuristic_verdicts or None,
            "canary_undetected":    _cc_undetected,
            "canary_note":          _undetected_note,
            "heuristic_strategies": _heuristic_strategies,   # None when nothing fired
        }


    # Compute merging heuristic approach: five independent advisory strategies over
    # fired Tier 3 heuristics. Called only from the NO_VERDICT branch of
    # _aggregate_verdict. Never overwrites the canonical NO_VERDICT.
    #
    # Strategies (all computed independently, returned together):
    #   majority_vote          — one vote per approach; tie → OVERFLOW_TRIGGERED.
    #   weighted_vote          — votes weighted by measurement-directness rank
    #                            (config: frame_slot_adjacency=4 … padding_threshold=1).
    #   median_buf_size        — median buf_size vs operation_len; sidesteps
    #                            vote-counting artifacts from structurally correlated
    #                            frame-bound heuristics.
    #   conservative_minimum   — min buf_size vs operation_len; zero false negatives
    #                            if any one heuristic is correct; highest FP rate.
    #   spread_gated_consensus — spread ≤ gate → median; spread > gate → minimum.
    #                            Spread from diagnostics (frame-bound heuristics only).
    #
    # Known limitation: spread_gated_consensus degrades to median on declare
    # pointer-variable binaries — frame-bound heuristics are always internally
    # consistent (same structural overestimate), so spread never exceeds the gate.
    def _compute_heuristic_strategies(self, _approaches, _diagnostics, operation_len):
        """
        Alternative verdict strategies over fired Tier 3 heuristic approaches.
        Called only from the NO_VERDICT branch of _aggregate_verdict.
        Returns a dict keyed by strategy name, or None if no heuristic fired with
        both a verdict and a buf_size (nothing to aggregate).

        All five strategies are computed independently and returned together —
        none overwrites the canonical NO_VERDICT in the parent dict.
        """
        _HEURISTIC_NAMES = (
            "retaddr_frame_boundary",
            "frame_prologue_sub",
            "padding_threshold",
            "caller_frame_scan",
            "frame_slot_adjacency",
        )

        _weights = {
            "frame_slot_adjacency":   self.settings.get("HEURISTIC_WEIGHT_FRAME_SLOT_ADJACENCY"),
            "caller_frame_scan":      self.settings.get("HEURISTIC_WEIGHT_CALLER_FRAME_SCAN"),
            "retaddr_frame_boundary": self.settings.get("HEURISTIC_WEIGHT_RETADDR_FRAME_BOUNDARY"),
            "frame_prologue_sub":     self.settings.get("HEURISTIC_WEIGHT_FRAME_PROLOGUE_SUB"),
            "padding_threshold":      self.settings.get("HEURISTIC_WEIGHT_PADDING_THRESHOLD"),
        }
        _spread_gate = self.settings.get("HEURISTIC_SPREAD_GATE_THRESHOLD")

        # Collect fired heuristics that have both a verdict and a resolved buf_size.
        # Approaches without buf_size (e.g. fired=True but size uncomputable) are excluded
        # — they cannot contribute a meaningful buf_size comparison.
        _fired = {}
        for _name in _HEURISTIC_NAMES:
            _a = _approaches.get(_name, {})
            if not _a.get("fired", False):
                continue
            _v = _a.get("verdict")
            _b = _a.get("buf_size") if _a.get("buf_size") is not None else _a.get("buf_size_estimate")
            if _v is not None and _b is not None:
                _fired[_name] = {"verdict": _v, "buf_size": _b}

        if not _fired:
            return None

        _fired_names     = list(_fired.keys())
        _fired_verdicts  = [e["verdict"]  for e in _fired.values()]
        _fired_buf_sizes = [e["buf_size"] for e in _fired.values()]

        # ── Strategy 1: Majority vote ──────────────────────────────────────────────
        # Each fired approach casts one vote regardless of reliability.
        # Tie broken to OVERFLOW_TRIGGERED (security-conservative).
        _n_trig     = sum(1 for v in _fired_verdicts if v == "OVERFLOW_TRIGGERED")
        _n_not_trig = len(_fired_verdicts) - _n_trig
        _mv_tie     = (_n_trig == _n_not_trig)
        _mv_verdict = (
            "OVERFLOW_TRIGGERED"
            if _n_trig >= _n_not_trig      # >= catches tie conservatively
            else "OVERFLOW_NOT_TRIGGERED"
        )
        _s1 = {
            "description": (
                "Each fired heuristic casts one vote regardless of reliability. "
                "Majority wins. Tie broken conservatively to OVERFLOW_TRIGGERED."
            ),
            "verdict": _mv_verdict,
            "details": {
                "fired_approaches":    _fired_names,
                "votes_triggered":     _n_trig,
                "votes_not_triggered": _n_not_trig,
                "tie_broken":          _mv_tie,
            },
        }

        # ── Strategy 2: Weighted vote ──────────────────────────────────────────────
        # Votes weighted by static per-approach reliability scores from config.
        # frame_slot_adjacency / caller_frame_scan (LEA-measured slot) > retaddr
        # (principled upper bound, +8 overestimate) > frame_prologue (coarse bound)
        # > padding_threshold (fixed ABI heuristic).
        # Tie broken conservatively.
        _w_trig     = sum(_weights.get(_n, 1) for _n, e in _fired.items() if e["verdict"] == "OVERFLOW_TRIGGERED")
        _w_not_trig = sum(_weights.get(_n, 1) for _n, e in _fired.items() if e["verdict"] == "OVERFLOW_NOT_TRIGGERED")
        _wv_tie     = (_w_trig == _w_not_trig)
        _wv_verdict = (
            "OVERFLOW_TRIGGERED"
            if _w_trig >= _w_not_trig
            else "OVERFLOW_NOT_TRIGGERED"
        )
        _s2 = {
            "description": (
                "Votes weighted by static approach reliability "
                "(frame_slot_adjacency=4, caller_frame_scan=4, retaddr_frame_boundary=3, "
                "frame_prologue_sub=2, padding_threshold=1). "
                "Weights in config. Tie broken conservatively."
            ),
            "verdict": _wv_verdict,
            "details": {
                "fired_approaches":     _fired_names,
                "weight_triggered":     _w_trig,
                "weight_not_triggered": _w_not_trig,
                "weights_used":         {_n: _weights.get(_n, 1) for _n in _fired_names},
                "tie_broken":           _wv_tie,
            },
        }

        # ── Strategy 3: Median buf_size ────────────────────────────────────────────
        # Collect buf_sizes, take median, compare against operation_len directly.
        # Rationale: heuristic approaches are structurally correlated (they all read
        # the same frame layout), so vote-counting independence assumptions are wrong.
        # A single comparison against the median buf_size sidesteps that problem.
        _sorted_bufs = sorted(_fired_buf_sizes)
        _nb          = len(_sorted_bufs)
        _median_buf  = (
            _sorted_bufs[_nb // 2]
            if _nb % 2
            else (_sorted_bufs[_nb // 2 - 1] + _sorted_bufs[_nb // 2]) // 2
        )
        _med_verdict = (
            "OVERFLOW_TRIGGERED"
            if operation_len > _median_buf
            else "OVERFLOW_NOT_TRIGGERED"
        )
        _s3 = {
            "description": (
                "Take the median buf_size across all fired heuristics and compare directly "
                "against operation_len. Avoids vote-counting artifacts from structurally "
                "correlated heuristics (all read the same frame layout, so their agreement "
                "is not statistical independence)."
            ),
            "verdict": _med_verdict,
            "details": {
                "fired_approaches": _fired_names,
                "buf_sizes":        {_n: e["buf_size"] for _n, e in _fired.items()},
                "median_buf_size":  _median_buf,
                "operation_len":    operation_len,
                "overflow_margin":  operation_len - _median_buf,
            },
        }

        # ── Strategy 4: Conservative minimum ──────────────────────────────────────
        # Use the smallest buf_size any fired heuristic reports.
        # If operation_len exceeds even the smallest estimate, the overflow is very
        # likely real. Zero false negatives if any one heuristic is correct; highest
        # false-positive rate of all strategies. Useful as a security-conservative floor.
        _min_buf    = min(_fired_buf_sizes)
        _min_source = next(_n for _n, e in _fired.items() if e["buf_size"] == _min_buf)
        _cons_verdict = (
            "OVERFLOW_TRIGGERED"
            if operation_len > _min_buf
            else "OVERFLOW_NOT_TRIGGERED"
        )
        _s4 = {
            "description": (
                "Use the minimum buf_size across all fired heuristics. "
                "If operation_len exceeds even the smallest estimate, the overflow is "
                "highly likely. Zero false negatives if any heuristic is correct; "
                "highest false-positive rate of all strategies."
            ),
            "verdict": _cons_verdict,
            "details": {
                "fired_approaches": _fired_names,
                "buf_sizes":        {_n: e["buf_size"] for _n, e in _fired.items()},
                "min_buf_size":     _min_buf,
                "min_source":       _min_source,
                "operation_len":    operation_len,
                "overflow_margin":  operation_len - _min_buf,
            },
        }

        # ── Strategy 5: Spread-gated consensus ────────────────────────────────────
        # Uses heuristic_buf_size_spread from diagnostics (computed in _run_approach_suite).
        # Small spread (≤ HEURISTIC_SPREAD_GATE_THRESHOLD) → heuristics agree on frame
        # size → median is reliable. Large spread or None → disagreement or only one
        # heuristic fired → fall back to minimum (safe under uncertainty).
        # Note: spread is computed only over retaddr_frame_boundary, frame_prologue_sub,
        # padding_threshold — the three frame-bound heuristics. frame_slot_adjacency and
        # caller_frame_scan are not included in diagnostics spread but are included in
        # the buf_size pool used by median and minimum above.
        _spread   = _diagnostics.get("heuristic_buf_size_spread")
        _use_med  = (_spread is not None and _spread <= _spread_gate)
        _gate_key = "median_buf_size" if _use_med else "conservative_minimum"
        _sg_verdict = _med_verdict if _use_med else _cons_verdict
        _s5 = {
            "description": (
                f"Route to median_buf_size when heuristic buf_size spread "
                f"≤ HEURISTIC_SPREAD_GATE_THRESHOLD ({_spread_gate}), indicating the "
                "frame-bound heuristics agree. Fall back to conservative_minimum when "
                "spread is large or unavailable (heuristics disagree or too few fired)."
            ),
            "verdict": _sg_verdict,
            "details": {
                "fired_approaches": _fired_names,
                "spread":           _spread,
                "spread_gate":      _spread_gate,
                "gate_passed":      _use_med,
                "delegated_to":     _gate_key,
            },
        }

        return {
            "majority_vote":          _s1,
            "weighted_vote":          _s2,
            "median_buf_size":        _s3,
            "conservative_minimum":   _s4,
            "spread_gated_consensus": _s5,
        }
