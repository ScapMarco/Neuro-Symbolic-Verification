import angr
import claripy


############# Hooked Functions #############


# Argument-based source hooks 
# These functions write external data into a buffer argument.
# We replace them with a SimProcedure that writes a fresh symbolic BVS
# into the buffer pointer and stores it in state.globals.

class HookReadLike(angr.SimProcedure):
    """
    Covers: read(fd, buf, n), recv(fd, buf, n, flags), recvfrom(fd, buf, n, ...)
    Buffer is ARG[1] (0-indexed), i.e. the second argument.
    Size is ARG[2] (0-indexed), i.e. the third argument.
    fd is ARG[0], represent the file descriptor being read from.
    """
    SOURCE_NAME = None  # overridden per subclass

    def run(self, fd, buf, size, *args):

        # If file descriptor is not concretely 0 (stdin), we assume it's a terminal/tty read, 
        # not attacker-controlled. We write a concrete '\n' to satisfy any loop-exit condition immediately.
        # fd_val = self.state.solver.min(fd)
        # if fd_val != 0:
        #     # Non-stdin read — terminal/tty interaction, not attacker-controlled.
        #     # Write concrete '\n' to satisfy any loop-exit condition immediately.
        #     # No BVS injection, no OFFICIAL_INPUT_SOURCES entry.
        #     self.state.memory.store(buf, claripy.BVV(b'\n\x00', 16))
        #     print(f"  [hook:read] STUB non-stdin fd={fd_val} — concrete newline, no symbolic injection")
        #     return claripy.BVV(1, HOOK_CONFIG.get("SOURCE_HOOK_RETURN_REG_BITS"))


        # --- Concrete stub for argv findings ---
        # If the taint source for this finding is argv, this hook firing is
        # incidental (e.g. fgets called in a function not on the taint path).
        # Write a short concrete string so execution continues without stack
        # corruption. No symbolic injection, no OFFICIAL_INPUT_SOURCES entry.
        if self.state.globals.get('external_entry') == "argv":
            stub_str = HOOK_CONFIG.get("SOURCE_HOOK_ARGV_STUB_STRING")
            concrete = stub_str.encode() + b"\x00"
            self.state.memory.store(buf, claripy.BVV(concrete, len(concrete) * 8))
            print(f"  [hook:{self.SOURCE_NAME}] STUB (argv finding) — concrete write, no symbolic injection")
            return claripy.BVV(len(concrete), HOOK_CONFIG.get("SOURCE_HOOK_RETURN_REG_BITS"))
        
        # Concretize size — use it to bound the symbolic input length
        try:
            size_concrete = self.state.solver.min(size)
            max_size = HOOK_CONFIG.get("SOURCE_HOOK_MAX_SIZE_BYTES")
            default_size = HOOK_CONFIG.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")
            if size_concrete == 0 or (max_size is not None and size_concrete > max_size):
                size_concrete = default_size
        except Exception:
            size_concrete = HOOK_CONFIG.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")

        sym = claripy.BVS(f"src_{self.SOURCE_NAME}", size_concrete * 8)

        # Constrain the last byte to be null to prevent overreads and make string handling easier.
        last_byte = sym.get_byte(size_concrete - 1)
        self.state.add_constraints(last_byte == 0x00)

        # Write symbolic bytes into the buffer
        self.state.memory.store(buf, sym)

        # Register in globals for Phase 3 witness extraction
        sources = self.state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        sources.append({
            "source_fn":  self.SOURCE_NAME,
            "arg_index":  2,   # 1-based, matches inputSourceDef taintArgIndex
            "sym":        sym,
            "size":       size_concrete,
        })
        self.state.globals['OFFICIAL_INPUT_SOURCES'] = sources

        print(f"  [hook:{self.SOURCE_NAME}] FIRED — fd={self.state.solver.eval(fd)} buf={hex(self.state.solver.eval(buf))} size_concrete={size_concrete} sym={sym}")
        # Return bytes_read = size_concrete (plausible, keeps callers happy)
        return size_concrete

class HookRead(HookReadLike):
    SOURCE_NAME = "read"

class HookRecv(HookReadLike):
    SOURCE_NAME = "recv"

class HookRecvfrom(HookReadLike):
    SOURCE_NAME = "recvfrom"

class HookFreadLike(angr.SimProcedure):
    """
    Covers: fread(buf, size, nmemb, fp), fgets(buf, n, fp)
    Buffer is ARG[0] (0-indexed), i.e. the first argument.
    """
    SOURCE_NAME = None
    RETURN_BUF  = False

    def run(self, buf, size, *args):


        # --- Concrete stub for argv findings ---
        # If the taint source for this finding is argv, this hook firing is
        # incidental (e.g. fgets called in a function not on the taint path).
        # Write a short concrete string so execution continues without stack
        # corruption. No symbolic injection, no OFFICIAL_INPUT_SOURCES entry.
        if self.state.globals.get('external_entry') == "argv":
            stub_str = HOOK_CONFIG.get("SOURCE_HOOK_ARGV_STUB_STRING")
            concrete = stub_str.encode() + b"\x00"
            self.state.memory.store(buf, claripy.BVV(concrete, len(concrete) * 8))
            print(f"  [hook:{self.SOURCE_NAME}] STUB (argv finding) — concrete write, no symbolic injection")
            return buf if self.RETURN_BUF else claripy.BVV(len(concrete), HOOK_CONFIG.get("SOURCE_HOOK_RETURN_REG_BITS"))
        
        try:
            size_concrete = self.state.solver.min(size)
            max_size = HOOK_CONFIG.get("SOURCE_HOOK_MAX_SIZE_BYTES")
            default_size = HOOK_CONFIG.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")
            if size_concrete == 0 or (max_size is not None and size_concrete > max_size):
                size_concrete = default_size
        except Exception:
            size_concrete = HOOK_CONFIG.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")


        sym = claripy.BVS(f"src_{self.SOURCE_NAME}", size_concrete * 8)
        last_byte = sym.get_byte(size_concrete - 1)
        self.state.add_constraints(last_byte == 0x00)
        self.state.memory.store(buf, sym)

        sources = self.state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        sources.append({
            "source_fn":  self.SOURCE_NAME,
            "arg_index":  1,
            "sym":        sym,
            "size":       size_concrete,
        })
        self.state.globals['OFFICIAL_INPUT_SOURCES'] = sources

        print(f"  [hook:{self.SOURCE_NAME}] FIRED — buf={hex(self.state.solver.eval(buf))} size_concrete={size_concrete} sym={sym}")
        print(f"  [hook:{self.SOURCE_NAME}] sat={self.state.solver.satisfiable()} n_constraints={len(self.state.solver.constraints)}")

        if self.RETURN_BUF:
            return buf  # fgets() returns the buffer pointer
        else:
            return size_concrete  # fread() returns nmemb read, we return size_concrete for simplicity

class HookFread(HookFreadLike):
    SOURCE_NAME = "fread"
    # RETURN_BUF = False by inheritance 

class HookFgets(HookFreadLike):
    SOURCE_NAME = "fgets"
    RETURN_BUF  = True

class HookGets(angr.SimProcedure):
    """
    gets(buf) — no size argument, assume 256 bytes.
    Buffer is ARG[0].
    """
    SOURCE_NAME = "gets"

    def run(self, buf):

        # --- Concrete stub for argv findings ---
        # If the taint source for this finding is argv, this hook firing is
        # incidental (e.g. fgets called in a function not on the taint path).
        # Write a short concrete string so execution continues without stack
        # corruption. No symbolic injection, no OFFICIAL_INPUT_SOURCES entry.
        if self.state.globals.get('external_entry') == "argv":
            stub_str = HOOK_CONFIG.get("SOURCE_HOOK_ARGV_STUB_STRING")
            concrete = stub_str.encode() + b"\x00"
            self.state.memory.store(buf, claripy.BVV(concrete, len(concrete) * 8))
            print(f"  [hook:gets] STUB (argv finding) — concrete write, no symbolic injection")
            return buf
        
        size_concrete = HOOK_CONFIG.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")
        sym = claripy.BVS(f"src_gets", size_concrete * 8)
        last_byte = sym.get_byte(size_concrete - 1)
        self.state.add_constraints(last_byte == 0x00)
        self.state.memory.store(buf, sym)

        sources = self.state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        sources.append({
            "source_fn":  "gets",
            "arg_index":  1,
            "sym":        sym,
            "size":       size_concrete,
        })
        self.state.globals['OFFICIAL_INPUT_SOURCES'] = sources

        print(f"  [hook:gets] FIRED — buf={hex(self.state.solver.eval(buf))} size_concrete={size_concrete} sym={sym}")
        return buf  # gets() returns the buffer pointer

class HookScanfLike(angr.SimProcedure):
    """
    Covers: scanf(fmt, buf), fscanf(fp, fmt, buf), sscanf(str, fmt, buf)
    We only inject into the first output buffer (after fmt).
    These are lower priority — scanf into a fixed buffer is unusual.
    """
    SOURCE_NAME = None
    SKIP_ARGS   = 1   # args before the first buffer (scanf=1, fscanf/sscanf=2)

    def run(self, *args):

        # --- Concrete stub for argv findings ---
        # If the taint source for this finding is argv, this hook firing is
        # incidental (e.g. fscanf called in a function not on the taint path).
        # Write a short concrete string so execution continues without stack corruption. 
        # No symbolic injection, no OFFICIAL_INPUT_SOURCES entry.
        if self.state.globals.get('external_entry') == "argv":
            stub_str = HOOK_CONFIG.get("SOURCE_HOOK_ARGV_STUB_STRING")
            concrete = stub_str.encode() + b"\x00"
            buf = args[self.SKIP_ARGS]
            self.state.memory.store(buf, claripy.BVV(concrete, len(concrete) * 8))
            print(f"  [hook:{self.SOURCE_NAME}] STUB (argv finding) — concrete write, no symbolic injection")
            return claripy.BVV(HOOK_CONFIG.get("SOURCE_HOOK_SCANF_ITEMS_MATCHED"), HOOK_CONFIG.get("SOURCE_HOOK_SCANF_RETURN_BITS"))
        

        size_concrete = HOOK_CONFIG.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")
        buf = args[self.SKIP_ARGS]  # first buffer argument

        sym = claripy.BVS(f"src_{self.SOURCE_NAME}", size_concrete * 8)
        last_byte = sym.get_byte(size_concrete - 1)
        self.state.add_constraints(last_byte == 0x00)
        self.state.memory.store(buf, sym)

        sources = self.state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        sources.append({
            "source_fn":  self.SOURCE_NAME,
            "arg_index":  self.SKIP_ARGS + 1,  # 1-based
            "sym":        sym,
            "size":       size_concrete,
        })
        self.state.globals['OFFICIAL_INPUT_SOURCES'] = sources

        print(f"  [hook:{self.SOURCE_NAME}] FIRED — buf={hex(self.state.solver.eval(buf))} size_concrete={size_concrete} sym={sym}")
        return HOOK_CONFIG.get("SOURCE_HOOK_SCANF_ITEMS_MATCHED")  # items matched

class HookScanf(HookScanfLike):
    SOURCE_NAME = "scanf"
    SKIP_ARGS   = 1

class HookFscanf(HookScanfLike):
    SOURCE_NAME = "fscanf"
    SKIP_ARGS   = 2

class HookSscanf(HookScanfLike):
    SOURCE_NAME = "sscanf"
    SKIP_ARGS   = 2


# Return-value taint hooks
# ntohl/ntohs: taint is on the return value, not a buffer argument.
# We return a fresh symbolic BVV of the appropriate width.

class HookNtohl(angr.SimProcedure):
    SOURCE_NAME = "ntohl"

    def run(self, netlong):
        sym = claripy.BVS("src_ntohl", HOOK_CONFIG.get("SOURCE_HOOK_NTOHL_BITS"))
        sources = self.state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        sources.append({
            "source_fn":  "ntohl",
            "arg_index":  -1,
            "sym":        sym,
            "size":       4,
        })
        self.state.globals['OFFICIAL_INPUT_SOURCES'] = sources

        print(f"  [hook:ntohl] FIRED — netlong={self.state.solver.eval(netlong)} sym={sym}")
        return sym

class HookNtohs(angr.SimProcedure):
    SOURCE_NAME = "ntohs"

    def run(self, netshort):
        sym = claripy.BVS("src_ntohs", HOOK_CONFIG.get("SOURCE_HOOK_NTOHS_BITS"))
        sources = self.state.globals.get('OFFICIAL_INPUT_SOURCES', [])
        sources.append({
            "source_fn":  "ntohs",
            "arg_index":  -1,
            "sym":        sym,
            "size":       2,
        })
        self.state.globals['OFFICIAL_INPUT_SOURCES'] = sources

        print(f"  [hook:ntohs] FIRED — netshort={self.state.solver.eval(netshort)} sym={sym}")
        return sym





# Stack Canary Violation Hook
# Extract useful info when __stack_chk_fail is hit, 
# which indicates a stack canary violation.
# This is a strong signal of a buffer overflow occurring.
class HookStackChkFail(angr.SimProcedure):
    """
    Hook for __stack_chk_fail.
    Records that a stack canary violation occurred before deadending the state.
    This means a buffer overflow was detected on the path before the target sink.
    Info is stored in state.globals for Phase 3 to read and report.
    """
    def run(self):
        # Record the violation in globals for Phase 3
        try:
            caller_addr = self.state.callstack.current_return_target
        except Exception:
            caller_addr = None

        self.state.globals['stack_chk_fail_detected'] = True
        self.state.globals['stack_chk_fail_caller']   = caller_addr
        print(f"  [hook:__stack_chk_fail] FIRED — caller_return={hex(caller_addr) if caller_addr else 'unknown'}")
        print(f"  [hook:stack_chk_fail] phase_b flag: {self.state.globals.get('phase_b')}")
        if self.state.globals.get('phase_b'):
            # Phase B: __stack_chk_fail is the find target — let the state land in found
            return
        # Phase A: deadend this state cleanly
        self.exit(1)



# Configuration function to set global parameters for hooks, loaded from YAML settings.
def configure(settings: dict):
    """Called once by AngrInterface.__init__ to push pipeline settings into hooks."""
    HOOK_CONFIG["SOURCE_HOOK_DEFAULT_SIZE_BYTES"]  = settings.get("SOURCE_HOOK_DEFAULT_SIZE_BYTES")
    HOOK_CONFIG["SOURCE_HOOK_MAX_SIZE_BYTES"]      = settings.get("SOURCE_HOOK_MAX_SIZE_BYTES")
    HOOK_CONFIG["WITNESS_ASCII_PREVIEW_LEN"]       = settings.get("WITNESS_ASCII_PREVIEW_LEN")
    HOOK_CONFIG["SOURCE_HOOK_ARGV_STUB_STRING"]    = settings.get("SOURCE_HOOK_ARGV_STUB_STRING")
    HOOK_CONFIG["SOURCE_HOOK_RETURN_REG_BITS"]     = settings.get("SOURCE_HOOK_RETURN_REG_BITS")
    HOOK_CONFIG["SOURCE_HOOK_NTOHL_BITS"]          = settings.get("SOURCE_HOOK_NTOHL_BITS")
    HOOK_CONFIG["SOURCE_HOOK_NTOHS_BITS"]          = settings.get("SOURCE_HOOK_NTOHS_BITS")
    HOOK_CONFIG["SOURCE_HOOK_SCANF_ITEMS_MATCHED"] = settings.get("SOURCE_HOOK_SCANF_ITEMS_MATCHED")
    HOOK_CONFIG["SOURCE_HOOK_SCANF_RETURN_BITS"]   = settings.get("SOURCE_HOOK_SCANF_RETURN_BITS")

# Global configuration for hooks, set by configure() and read by hook implementations.
HOOK_CONFIG = {}

# Registry
# Maps PLT name to SimProcedure class.
# Used by _apply_source_hooks() to install hooks selectively
# (only if the symbol exists in the binary's PLT).
SOURCE_HOOK_REGISTRY = {
    "read":     HookRead,
    "recv":     HookRecv,
    "recvfrom": HookRecvfrom,
    "fread":    HookFread,
    "fgets":    HookFgets,
    "gets":     HookGets,
    "scanf":    HookScanf,
    "fscanf":   HookFscanf,
    "sscanf":   HookSscanf,
    "ntohl":    HookNtohl,
    "ntohs":    HookNtohs,
}

# Operation-length lookup for source-is-sink overflow checking.
# Maps each sink to how to recover its "bytes written to buffer" value
# from CPU registers at the call site, for use by
# AngrInterface._handle_source_is_sink_case().
#
# SOURCE_SIZE_REGISTER: a single register holds the value directly.
# SOURCE_SIZE_REGISTER_PRODUCT: the value is the product of two registers.
# A sink absent from both has no register-derivable size (e.g. gets has no
# size argument at all; scanf-family size is format-string driven, not a
# register; ntohl/ntohs don't write a buffer and shouldn't reach this logic).
SOURCE_SIZE_REGISTER = {
    "fgets":     "rsi",   # fgets(buf, size, stream)    -> size is arg2
    "read":      "rdx",   # read(fd, buf, count)        -> count is arg3
    "recv":      "rdx",   # recv(fd, buf, len, flags)   -> len is arg3
    "recvfrom":  "rdx",   # recvfrom(fd, buf, len, ...) -> len is arg3
}

SOURCE_SIZE_REGISTER_PRODUCT = {
    "fread": ("rsi", "rdx"),   # fread(buf, size, nmemb, fp) -> size * nmemb
}

# Register holding the dst/buffer argument for source-is-sink functions
# whose dst is NOT arg1 (rdi). Sinks not listed default to rdi.
DST_BUF_REGISTER = {
    "scanf":  "rsi",
    "fscanf": "rdx",
    "sscanf": "rdx",
}

