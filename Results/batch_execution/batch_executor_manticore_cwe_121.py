import os
import re
import ast
import json
import time
import signal
import subprocess
import sys
import pandas as pd
from pathlib import Path

# ─────────────────────────────────────────────────────────────────
# GLOBAL FLAG FOR GRACEFUL STOP
# ─────────────────────────────────────────────────────────────────

stop_requested = False

def handle_interrupt(signum, frame):
    global stop_requested
    sys.__stderr__.write("\n[!] Stop request received. Finishing current binary and saving...\n")
    stop_requested = True

signal.signal(signal.SIGINT, handle_interrupt)


# ─────────────────────────────────────────────────────────────────
# Configuration
# ─────────────────────────────────────────────────────────────────

DOCKER_IMAGE      = "trailofbits/manticore"
MANTICORE_TIMEOUT = 60000

VULN_SCRIPT_HOST  = Path(__file__).parent / "vuln_analysis.py"

# How many tail addresses from the trace to resolve to function names
TRACE_TAIL_N = 20


# ─────────────────────────────────────────────────────────────────
# Helpers (unchanged from single-case script)
# ─────────────────────────────────────────────────────────────────

def _extract_target_name(makefile: Path) -> str | None:
    content = makefile.read_text(errors="ignore")
    match = re.search(r'^\s*TARGET\s*=\s*(.+)$', content, re.MULTILINE)
    if match:
        raw = match.group(1).strip()
        return Path(raw.replace("$(BUILD)", "build").replace("${BUILD}", "build")).name
    return None


def _fix_permissions(output_dir: Path, name: str):
    uid, gid = os.getuid(), os.getgid()
    subprocess.run([
        "docker", "run", "--rm",
        "-v", f"{output_dir.resolve()}:/workspace",
        "alpine", "chown", "-R", f"{uid}:{gid}",
        f"/workspace/{name}",
    ], capture_output=True)


def _fix_all_new_mcore(output_dir: Path, existing_mcore: set):
    current = set(output_dir.glob("mcore_*"))
    for d in current - existing_mcore:
        _fix_permissions(output_dir, d.name)
        print(f"  Permissions fixed: {d.name} ✓")


def _run_docker(cmd: list, timeout: int, label: str) -> subprocess.CompletedProcess | None:
    print(f"\n  Running Docker ({label}, timeout={timeout}s) ...")
    try:
        return subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        print(f"  WARNING: {label} timed out.")
        return None


def _print_and_save(result, log_file: Path, show_lines: int = 40):
    if result is None:
        return
    combined = result.stdout + ("\n--- STDERR ---\n" + result.stderr if result.stderr else "")
    log_file.write_text(combined)
    status = "OK" if result.returncode == 0 else f"exit {result.returncode}"
    print(f"  Docker finished ({status}). Log → {log_file}")
    if result.stdout:
        print(f"\n  --- stdout (first {show_lines} lines) ---")
        for line in result.stdout.splitlines()[:show_lines]:
            print(f"  {line}")
    if result.returncode != 0 and result.stderr:
        print("\n  --- stderr (last 20 lines) ---")
        for line in result.stderr.splitlines()[-20:]:
            print(f"  {line}")


def _make_shell_compile(inner_binary: str) -> str:
    return (
        "cp -r /src /work && cd /work && "
        "make clean 2>/dev/null; "
        "make build CFLAGS='-I src/testcasesupport -DINCLUDEMAIN' && "
        f"echo '--- Binary built: {inner_binary} ---' && file {inner_binary}"
    )


# ─────────────────────────────────────────────────────────────────
# VARIANT HELPER (Juliet Dataset) — same as BinAbsInspector batch script
# ─────────────────────────────────────────────────────────────────

def get_juliet_variant(file_path_raw, binary_name):
    path_obj = Path(file_path_raw)

    for part in path_obj.parts:
        if part.startswith('s') and part[1:].isdigit():
            return part

    match = re.search(r'_(\d+)(?:\.[^.]+)?$', binary_name)
    if match:
        return f"s{match.group(1).zfill(2)}"

    return "s00"


# ─────────────────────────────────────────────────────────────────
# STEP 1+2 — Compile + Manticore CLI
# ─────────────────────────────────────────────────────────────────

def compile_and_run_cli(
    tc_path: Path, output_dir: Path, target_name: str
) -> tuple[Path | None, float | None]:
    """
    Returns (mcore_dir, manticore_analysis_time_seconds).
    Time is parsed from Manticore's own 'Total time: X' log line —
    it reflects only symbolic execution time, NOT compile time.
    """
    print("\n" + "=" * 60)
    print("STEP 1+2 — Compile + Manticore CLI (no symbolic stdin)")
    print("=" * 60)

    output_dir.mkdir(parents=True, exist_ok=True)
    existing_mcore = set(output_dir.glob("mcore_*"))
    inner_binary   = f"/work/build/{target_name}"

    shell_cmd = (
        f"{_make_shell_compile(inner_binary)} && "
        f"cd /results && manticore {inner_binary}"
    )
    cmd = [
        "docker", "run", "--rm",
        "--ulimit", "stack=100000000:100000000",
        "-v", f"{tc_path.resolve()}:/src:ro",
        "-v", f"{output_dir.resolve()}:/results",
        DOCKER_IMAGE, "bash", "-c", shell_cmd,
    ]

    result = _run_docker(cmd, MANTICORE_TIMEOUT, "CLI")
    _print_and_save(result, output_dir / f"{target_name}_cli.log")
    _fix_all_new_mcore(output_dir, existing_mcore)

    # Parse Manticore's own reported analysis time (excludes compile time)
    manticore_time = None
    if result and result.stdout:
        m = re.search(r"Total time:\s+([\d.]+)", result.stdout)
        if m:
            manticore_time = float(m.group(1))
            print(f"  Manticore analysis time: {manticore_time:.2f}s")
        else:
            print("  WARNING: could not find 'Total time:' in Manticore output.")

    new_dirs = set(output_dir.glob("mcore_*")) - existing_mcore
    if not new_dirs:
        print("  WARNING: no mcore_* folder created.")
        return None, manticore_time

    mcore_dir = sorted(new_dirs)[0]
    print(f"  mcore dir → {mcore_dir.name}")
    return mcore_dir, manticore_time


# ─────────────────────────────────────────────────────────────────
# STEP 3 — vuln_analysis.py (hook-based detection)
# ─────────────────────────────────────────────────────────────────

def run_vuln_detection(tc_path: Path, output_dir: Path, target_name: str) -> dict | None:
    print("\n" + "=" * 60)
    print("STEP 3 — Vulnerability Detection (vuln_analysis.py)")
    print("=" * 60)

    if not VULN_SCRIPT_HOST.exists():
        print(f"  ERROR: {VULN_SCRIPT_HOST} not found.")
        return None

    output_dir.mkdir(parents=True, exist_ok=True)
    existing_mcore = set(output_dir.glob("mcore_*"))
    inner_binary   = f"/work/build/{target_name}"
    inner_script   = "/vuln_analysis.py"
    inner_report   = "/results/vuln_report.json"

    shell_cmd = (
        f"{_make_shell_compile(inner_binary)} && "
        f"cd /results && python3 {inner_script} {inner_binary} {inner_report}"
    )
    cmd = [
        "docker", "run", "--rm",
        "--ulimit", "stack=100000000:100000000",
        "-v", f"{tc_path.resolve()}:/src:ro",
        "-v", f"{VULN_SCRIPT_HOST.resolve()}:{inner_script}:ro",
        "-v", f"{output_dir.resolve()}:/results",
        DOCKER_IMAGE, "bash", "-c", shell_cmd,
    ]

    result = _run_docker(cmd, MANTICORE_TIMEOUT, "vuln detection")
    _print_and_save(result, output_dir / f"{target_name}_vuln.log")
    _fix_all_new_mcore(output_dir, existing_mcore)
    _fix_permissions(output_dir, "vuln_report.json")

    report_path = output_dir / "vuln_report.json"
    if not report_path.exists():
        print("  WARNING: vuln_report.json not created.")
        return None
    try:
        return json.loads(report_path.read_text())
    except json.JSONDecodeError:
        print("  WARNING: could not parse vuln_report.json.")
        return None


# ─────────────────────────────────────────────────────────────────
# STEP 4 — addr2line: resolve user-space addresses to function names
# ─────────────────────────────────────────────────────────────────

def resolve_function_names(
    tc_path: Path, output_dir: Path,
    target_name: str, runtime_addresses: list[str],
    memory_map: list[dict],
) -> list[dict]:
    """
    Resolve runtime addresses → function names via addr2line inside Docker.

    PIE binaries are loaded at a runtime base (e.g. 0x555555555000) but
    addr2line needs file-relative offsets. We convert:
        file_offset = runtime_addr - segment_load_base + segment_file_offset

    memory_map entries for the text segment look like:
        start=0x555555555000  end=0x555555556000  perms="r x"  offset=00001000
    So: file_offset = runtime_addr - 0x555555555000 + 0x1000
    """
    print("\n" + "=" * 60)
    print("STEP 4 — Resolve function names (addr2line)")
    print("=" * 60)

    if not runtime_addresses:
        print("  No user-space addresses to resolve.")
        return []

    # ── Find the executable text segment for the binary ──────────
    text_seg = None
    for entry in memory_map:
        if "x" in entry.get("perms", "") and "555555" in entry["start"]:
            text_seg = entry
            break

    if text_seg is None:
        print("  ERROR: could not find binary text segment in memory map.")
        print("  Memory map entries with 555555:")
        for e in memory_map:
            if "555555" in e.get("start", ""):
                print(f"    {e}")
        return []

    load_base   = int(text_seg["start"],  16)
    file_offset = int(text_seg["offset"], 16)
    print(f"  Text segment  : {text_seg['start']} – {text_seg['end']}  (perms={text_seg['perms']})")
    print(f"  Load base     : 0x{load_base:x}")
    print(f"  File offset   : 0x{file_offset:x}")

    # ── Convert runtime addresses to file-relative offsets ────────
    file_offsets = []
    for rt in runtime_addresses:
        rt_int = int(rt, 16)
        fo     = rt_int - load_base + file_offset
        file_offsets.append(hex(fo))
        print(f"  {rt}  →  file offset {hex(fo)}")

    addr_args    = " ".join(file_offsets)
    inner_binary = f"/work/build/{target_name}"
    shell_cmd    = (
        f"{_make_shell_compile(inner_binary)} && "
        f"echo '--- nm symbols ---' && "
        f"nm --defined-only {inner_binary} 2>/dev/null | grep ' T ' || true && "
        f"echo '--- addr2line ---' && "
        f"addr2line -f -e {inner_binary} {addr_args} 2>/dev/null || true"
    )
    cmd = [
        "docker", "run", "--rm",
        "-v", f"{tc_path.resolve()}:/src:ro",
        DOCKER_IMAGE, "bash", "-c", shell_cmd,
    ]

    result = _run_docker(cmd, 120, "addr2line")
    if result is None or result.returncode not in (0, 1):
        print("  WARNING: addr2line Docker step failed.")
        return []

    lines = result.stdout.splitlines()
    print(f"\n  --- addr2line raw output ---")
    for line in lines:
        print(f"  {line}")

    # ── Parse addr2line output ────────────────────────────────────
    addr2line_lines = []
    capture = False
    for line in lines:
        if "--- addr2line ---" in line:
            capture = True
            continue
        if capture:
            addr2line_lines.append(line.strip())

    print(f"\n  addr2line parsed lines : {len(addr2line_lines)}")
    print(f"  expected pairs         : {len(runtime_addresses)} addresses x 2 lines = {len(runtime_addresses)*2}")

    resolved = []
    for i, rt_addr in enumerate(runtime_addresses):
        fn_idx = i * 2
        func   = addr2line_lines[fn_idx] if fn_idx < len(addr2line_lines) else "?"
        resolved.append({
            "runtime_address": rt_addr,
            "file_offset":     file_offsets[i],
            "function":        func if func not in ("??", "", "?") else "unknown",
        })
        print(f"  {rt_addr}  →  {func}")

    return resolved


# ─────────────────────────────────────────────────────────────────
# STEP 5 — Parse mcore files into enriched dict
# ─────────────────────────────────────────────────────────────────

def _parse_messages(messages_text: str) -> dict:
    """Extract final instruction address, registers, and memory map."""
    result = {
        "final_instruction_address": None,
        "final_instruction":         None,
        "exit_code":                 None,
        "registers":                 {},
        "memory_map":                [],
    }

    instr_match = re.search(
        r"Instruction:\s+(0x[0-9a-fA-F]+):\s+(.+)", messages_text
    )
    if instr_match:
        result["final_instruction_address"] = instr_match.group(1)
        result["final_instruction"]         = instr_match.group(2).strip()

    for reg_match in re.finditer(
        r"^(R\w+|EFLAGS):\s+(0x[0-9a-fA-F]+)", messages_text, re.MULTILINE
    ):
        result["registers"][reg_match.group(1)] = reg_match.group(2)

    for line in messages_text.splitlines():
        line = line.strip()
        if not re.match(r'^[0-9a-f]{16}-[0-9a-f]{16}', line):
            continue
        parts = line.split()
        if len(parts) < 3:
            continue
        start, end = parts[0].split('-')

        offset_idx = None
        for i, p in enumerate(parts[1:], 1):
            if re.match(r'^[0-9a-f]{8}$', p):
                offset_idx = i
                break
        if offset_idx is None:
            continue

        perms = " ".join(parts[1:offset_idx])
        name  = " ".join(parts[offset_idx + 1:]).strip()
        name  = re.sub(r'\s*CPU:\s*$', '', name).strip()

        result["memory_map"].append({
            "start":  "0x" + start,
            "end":    "0x" + end,
            "perms":  perms,
            "offset": parts[offset_idx],
            "name":   name or "[anon]",
        })

    return result


def _parse_syscalls(syscalls_text: str) -> dict:
    """
    Parse the syscalls file (Python list-of-tuples literal).
    Returns:
      - sequence: list of syscall names in order
      - crash_writes: stderr writes that form the crash message
      - last_syscall: name of the final syscall
    """
    result = {
        "sequence":     [],
        "crash_writes": [],
        "last_syscall": None,
    }
    if not syscalls_text.strip():
        return result

    try:
        entries = ast.literal_eval(syscalls_text.strip())
    except Exception:
        entries = []
        for m in re.finditer(r"\('(_\w+)'", syscalls_text):
            entries.append((m.group(1),))

    crash_msg_parts = []
    for entry in entries:
        name = entry[0] if entry else "?"
        result["sequence"].append(name)

        if len(entry) >= 3 and name == "_write":
            fd   = entry[1]
            data = entry[2]
            if fd == 2:
                if isinstance(data, bytes):
                    crash_msg_parts.append(data.decode(errors="ignore"))
                elif isinstance(data, str):
                    crash_msg_parts.append(data)

    result["crash_writes"] = crash_msg_parts
    result["last_syscall"] = result["sequence"][-1] if result["sequence"] else None
    return result


def _classify_crash(stderr_text: str, crash_writes: list[str]) -> dict:
    """Infer crash type and mechanism from stderr / syscall writes."""
    full_msg = stderr_text + " ".join(crash_writes)

    if "stack smashing detected" in full_msg:
        return {
            "crash_type":      "Stack Buffer Overflow",
            "crash_mechanism": "stack_canary",
            "crash_signal":    "SIGABRT",
        }
    if "double free" in full_msg or "corrupted" in full_msg:
        return {
            "crash_type":      "Heap Corruption",
            "crash_mechanism": "heap_check",
            "crash_signal":    "SIGABRT",
        }
    if "Segmentation fault" in full_msg or "SIGSEGV" in full_msg:
        return {
            "crash_type":      "Invalid Memory Access",
            "crash_mechanism": "sigsegv",
            "crash_signal":    "SIGSEGV",
        }
    if full_msg.strip():
        return {
            "crash_type":      "Unknown Crash",
            "crash_mechanism": "unknown",
            "crash_signal":    "unknown",
        }
    return {
        "crash_type":      None,
        "crash_mechanism": None,
        "crash_signal":    None,
    }


def _resolve_crash_location(final_pc: str, memory_map: list[dict]) -> str:
    """Map the final PC to a library/binary name using the memory map."""
    if not final_pc:
        return "unknown"
    try:
        pc = int(final_pc, 16)
    except ValueError:
        return "unknown"

    for entry in memory_map:
        try:
            start = int(entry["start"], 16)
            end   = int(entry["end"],   16)
            if start <= pc < end and entry["name"] != "[anon]":
                return entry["name"]
        except ValueError:
            continue
    return "unknown"


def _get_user_space_addresses(trace_text: str, memory_map: list[dict], n: int = 20) -> list[str]:
    """
    Get last N addresses from trace that fall in the binary's own
    text segment (not libc, not ld). These are the user-space PCs.
    """
    binary_ranges = []
    for entry in memory_map:
        if "x" in entry.get("perms", "") and "555555" in entry["start"]:
            binary_ranges.append((int(entry["start"], 16), int(entry["end"], 16)))

    all_pcs = [l.strip() for l in trace_text.splitlines() if l.strip()]

    user_pcs = []
    for pc_str in reversed(all_pcs):
        try:
            pc = int(pc_str, 16)
            if any(s <= pc < e for s, e in binary_ranges):
                user_pcs.append(pc_str)
                if len(user_pcs) >= n:
                    break
        except ValueError:
            continue

    return list(reversed(user_pcs))


def parse_and_enrich(
    mcore_dir: Path,
    target_name: str,
    vuln_report: dict | None,
    resolved_functions: list[dict],
    manticore_time: float | None = None,
) -> dict:
    print("\n" + "=" * 60)
    print("STEP 5 — Parse mcore files + build enriched report")
    print("=" * 60)

    def read(fname: str) -> str:
        p = mcore_dir / fname
        return p.read_text(errors="ignore").strip() if p.exists() else ""

    messages_data = _parse_messages(read("test_00000000.messages"))
    syscalls_data = _parse_syscalls(read("test_00000000.syscalls"))
    stderr_text   = read("test_00000000.stderr")
    stdout_text   = read("test_00000000.stdout")
    trace_text    = read("test_00000000.trace")
    smt_text      = read("test_00000000.smt")

    crash_class   = _classify_crash(stderr_text, syscalls_data["crash_writes"])
    crash_message = (stderr_text or "".join(syscalls_data["crash_writes"])).strip()
    crash_loc     = _resolve_crash_location(
        messages_data["final_instruction_address"],
        messages_data["memory_map"]
    )

    trace_lines   = [l.strip() for l in trace_text.splitlines() if l.strip()]
    last_trace    = trace_lines[-TRACE_TAIL_N:] if trace_lines else []

    solver_stats  = {}
    stats_file    = mcore_dir / "global.solver_stats"
    if stats_file.exists():
        for line in stats_file.read_text().splitlines():
            if ":" in line:
                k, _, v = line.partition(":")
                solver_stats[k.strip()] = int(v.strip()) if v.strip().isdigit() else v.strip()

    visited_file  = mcore_dir / "visited.txt"
    unique_pcs    = len(visited_file.read_text().splitlines()) if visited_file.exists() else 0

    smt_summary   = "no_constraints" if smt_text.count("\n") <= 1 else f"{smt_text.count(chr(10))+1}_lines"

    api_vulns     = vuln_report.get("vulnerabilities", []) if vuln_report else []
    api_crashes   = vuln_report.get("crash_states",    []) if vuln_report else []
    api_aborts    = vuln_report.get("abort_states",    []) if vuln_report else []
    tgkill_count  = sum(
        1 for a in api_aborts if "tgkill" in a.get("syscalls", "").lower()
    )

    report = {
        "binary":               f"/work/build/{target_name}",

        "crash_detected":       bool(crash_message or api_aborts or api_crashes),
        "crash_type":           crash_class["crash_type"],
        "crash_mechanism":      crash_class["crash_mechanism"],
        "crash_signal":         crash_class["crash_signal"],
        "crash_message":        crash_message or None,
        "crash_location":       crash_loc,

        "syscall_sequence":     syscalls_data["sequence"],
        "crash_triggering_syscall": syscalls_data["last_syscall"] if crash_message or api_aborts or api_crashes else None,
        "stderr_writes":        syscalls_data["crash_writes"],
        "tgkill_detected":      tgkill_count > 0,
        "tgkill_call_count":    tgkill_count,

        "final_instruction_address": messages_data["final_instruction_address"],
        "final_instruction":         messages_data["final_instruction"],
        "final_registers":           messages_data["registers"],

        "user_space_crash_functions": resolved_functions,

        "total_instructions":   len(trace_lines),
        "unique_pcs_visited":   unique_pcs,
        "last_trace_addresses": last_trace,

        "memory_map":           messages_data["memory_map"],

        "solver_stats":         solver_stats,
        "smt_constraints":      smt_summary,

        "stdout":               stdout_text or None,
        "stderr":               stderr_text or None,

        "manticore_analysis_time_seconds": manticore_time,

        "api_control_flow_issues": api_vulns,
        "api_crash_states":        api_crashes,
        "api_abort_states":        api_aborts,
    }

    print(f"  Crash detected: {report['crash_detected']}")
    print(f"  Crash type    : {report['crash_type']}")
    print(f"  Crash message : {crash_message[:80] if crash_message else '(none)'}")
    print(f"  Crash location: {crash_loc}")
    print(f"  Instructions  : {len(trace_lines)}")
    print(f"  Unique PCs    : {unique_pcs}")
    print(f"  Analysis time : {manticore_time:.2f}s" if manticore_time else "  Analysis time : unknown")
    print(f"  tgkill caught : {report['tgkill_detected']} ({tgkill_count}x)")

    return report


# ─────────────────────────────────────────────────────────────────
# Per-row pipeline (= single-case main(), parameterized)
# ─────────────────────────────────────────────────────────────────

def run_manticore_pipeline_for_case(tc_path: Path, output_dir: Path) -> dict:
    """
    Runs the full Manticore pipeline for one test case directory.
    Returns a dict with at least: success, error, report (or None), manticore_time.
    Raises nothing — all failures are captured and returned.
    """
    result_info = {
        "success":        False,
        "error":          "N/A",
        "report":         None,
        "manticore_time": None,
    }

    if not VULN_SCRIPT_HOST.exists():
        result_info["error"] = f"vuln_analysis.py not found at {VULN_SCRIPT_HOST}"
        return result_info

    makefile = tc_path / "Makefile"
    if not makefile.exists():
        result_info["error"] = f"Makefile not found at {makefile}"
        return result_info

    target_name = _extract_target_name(makefile)
    if not target_name:
        result_info["error"] = "could not parse TARGET from Makefile"
        return result_info

    print(f"  Target      : {target_name}\n")

    # Step 1+2: CLI
    mcore_dir, manticore_time = compile_and_run_cli(tc_path, output_dir, target_name)
    result_info["manticore_time"] = manticore_time
    if mcore_dir is None:
        result_info["error"] = "no mcore output produced"
        return result_info

    # Step 3: API vuln detection
    vuln_report = run_vuln_detection(tc_path, output_dir, target_name)

    # Step 4: resolve user-space addresses to function names
    trace_text    = (mcore_dir / "test_00000000.trace").read_text(errors="ignore")
    messages_text = (mcore_dir / "test_00000000.messages").read_text(errors="ignore")
    mem_map_raw   = _parse_messages(messages_text)["memory_map"]
    user_addrs    = _get_user_space_addresses(trace_text, mem_map_raw, TRACE_TAIL_N)

    resolved_fns  = resolve_function_names(tc_path, output_dir, target_name, user_addrs, mem_map_raw)

    # Step 5: parse + enrich
    report = parse_and_enrich(mcore_dir, target_name, vuln_report, resolved_fns, manticore_time)

    # Write final merged JSON
    report_path = output_dir / "vuln_report.json"
    report_path.write_text(json.dumps(report, indent=2))
    _fix_permissions(output_dir, "vuln_report.json")
    print(f"\n  Report → {report_path}")

    result_info["success"] = True
    result_info["error"]   = "None"
    result_info["report"]  = report
    return result_info


# ─────────────────────────────────────────────────────────────────
# CORE BATCH ENGINE
# ─────────────────────────────────────────────────────────────────

def run_batch_processing(csv_input, csv_output, base_out):
    global stop_requested

    print("\n================ STARTING MANTICORE BATCH MODE ================")

    # --- LOAD OR RESUME ---
    if os.path.exists(csv_output):
        print(f"[*] Resuming progress from: {csv_output}")
        df = pd.read_csv(csv_output)
    else:
        print(f"[*] Starting fresh pipeline from: {csv_input}")
        df = pd.read_csv(csv_input)

    # Normalize columns to lower-case for clean lookups
    df.columns = [c.lower() for c in df.columns]
    print(f"[*] Dataset lines loaded: {len(df)}")

    # --- FILTER FOR SUCCESSFULLY COMPILED BINARIES ONLY ---
    if 'compilation_status' in df.columns:
        df = df[df['compilation_status'] == 'success'].copy()
        print(f"[*] Valid records remaining after compilation filter: {len(df)}")

    # --- INITIALIZE TRACKING COLUMNS ---
    for col, default in [
        ('manticore_success',         False),
        ('manticore_time_sec',        0.0),
        ('manticore_error_log',       "N/A"),
        ('manticore_output_dir',      "N/A"),
        ('manticore_report_path',     "N/A"),
        ('manticore_crash_detected',  False),
        ('manticore_crash_type',      "N/A"),
    ]:
        if col not in df.columns:
            df[col] = default

    # --- SELECT PENDING RUNS ---
    to_process = df[df['manticore_success'] == False]
    print(f"[*] Total queue length left to analyze: {len(to_process)}")

    # --- PIPELINE ENGINE ---
    for index, row in to_process.iterrows():

        if stop_requested:
            print("[*] Loop broken cleanly by request flag.")
            break

        identifier    = str(row['identifier'])
        cwe_id        = str(row['cwe_id'])
        file_path_raw = str(row['vuln_file'])
        binary_name   = Path(str(row['binary_path'])).name

        source_path   = Path(str(row['source_path']))
        tc_path       = source_path.parent  # drop "Makefile"

        print(f"\n------------------------------------------------------------")
        print(f"[PROCESS] ID: {identifier}")
        print(f"[TC_PATH] {tc_path}")

        # --- VALIDATE TARGET ACCESSIBILITY ---
        if not tc_path.exists():
            print(f"[ERROR] Test case folder could not be found locally: {tc_path}")
            df.at[index, 'manticore_success']   = False
            df.at[index, 'manticore_error_log'] = "Test case folder missing"
            df.to_csv(csv_output, index=False)
            continue

        # --- ARTIFACT STRUCTURES ---
        variant_folder = get_juliet_variant(file_path_raw, binary_name)
        specific_output_dir = base_out / cwe_id / variant_folder / identifier
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        report_file = specific_output_dir / "vuln_report.json"

        df.at[index, 'manticore_output_dir']  = str(specific_output_dir)
        df.at[index, 'manticore_report_path'] = str(report_file)

        # --- DUPLICATE RESUME CHECK ---
        if report_file.exists():
            print("[SKIP] Already verified (vuln_report.json exists)")
            try:
                existing_report = json.loads(report_file.read_text())
                df.at[index, 'manticore_crash_detected'] = existing_report.get('crash_detected', False)
                df.at[index, 'manticore_crash_type']     = existing_report.get('crash_type') or "N/A"
                df.at[index, 'manticore_time_sec']       = existing_report.get('manticore_analysis_time_seconds') or 0.0
            except (json.JSONDecodeError, OSError):
                pass
            df.at[index, 'manticore_success'] = True
            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUNNING] Analysing CWE: {cwe_id} | Variant Slot: {variant_folder}")

        start_time     = time.perf_counter()
        success_status = False
        error_msg      = "N/A"
        report         = None
        manticore_time = None

        try:
            result_info    = run_manticore_pipeline_for_case(tc_path, specific_output_dir)
            success_status = result_info["success"]
            error_msg       = result_info["error"]
            report          = result_info["report"]
            manticore_time  = result_info["manticore_time"]

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] System thread fault: {e}")

        finally:
            duration = time.perf_counter() - start_time

            df.at[index, 'manticore_success']   = success_status
            df.at[index, 'manticore_time_sec']  = round(manticore_time, 2) if manticore_time else round(duration, 2)
            df.at[index, 'manticore_error_log'] = error_msg
            if report:
                df.at[index, 'manticore_crash_detected'] = report.get('crash_detected', False)
                df.at[index, 'manticore_crash_type']     = report.get('crash_type') or "N/A"

            print(f"[TIME]   Analysis concluded in {duration:.2f}s")
            print(f"[STATUS] Workflow state: {'OK' if success_status else 'FAILED'}")

            # Commit iteration checkpoint updates safely back to disk
            df.to_csv(csv_output, index=False)
            print("[SAVE] Progress pipeline checkpoint synchronized to CSV")

    print("\n================ ENGINE PROCESSING COMPLETE ================")


# ─────────────────────────────────────────────────────────────────
# CONFIGURATION ENTRY
# ─────────────────────────────────────────────────────────────────

if __name__ == "__main__":
    # Base outputs for Manticore JSON reports
    BASE_RESULTS = Path("/home/marcos/Projects/Results/NIST_results/ID_116_manticore/CWE-121")

    # CSV sources
    CSV_INPUT  = "/home/marcos/Projects/Results/NIST_analysis/2_compiled_dataset_cwe_121.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/3_manticore_results_cwe_121.csv"

    run_batch_processing(
        csv_input=CSV_INPUT,
        csv_output=CSV_OUTPUT,
        base_out=BASE_RESULTS,
    )