"""
vuln_analysis.py
----------------
Runs INSIDE the Manticore Docker container.
Called by manticore_pipeline_vuln.py as:

    python3 vuln_analysis.py <binary_path> <report_path>

Detects vulnerabilities via Manticore Python API hooks (no symbolic stdin).

Key insight: when a stack smashing abort fires, the binary calls:
  tgkill(getpid(), gettid(), SIGABRT)
Manticore doesn't implement sys_tgkill, so the state never produces
test_*.stderr files. We must catch it via a syscall hook, not by
inspecting output files after the run.
"""

import sys
import os
import re
import json

from manticore.native import Manticore
from manticore.core.smtlib import issymbolic

# ── Args ──────────────────────────────────────────────────────────
if len(sys.argv) != 3:
    print(f"Usage: python3 {sys.argv[0]} <binary_path> <report_path>")
    sys.exit(1)

binary_path = sys.argv[1]
report_path = sys.argv[2]

print(f"[vuln] Binary      : {binary_path}")
print(f"[vuln] Report path : {report_path}")

# ── Shared findings (written from hooks, read after run) ──────────
findings = {
    "vulnerabilities": [],
    "crash_states":    [],
    "abort_states":    [],
}


# ── Run Manticore ─────────────────────────────────────────────────
m = Manticore(binary_path)   # no stdin_size → purely internal exploration
m.verbosity(1)


@m.hook(None)
def check_pc(state):
    """Detect symbolic PC -> control flow hijack / stack overflow ROP."""
    try:
        if issymbolic(state.cpu.PC):
            with m.locked_context() as ctx:
                ctx.setdefault("vulnerabilities", []).append({
                    "type":        "CONTROL_FLOW_HIJACK",
                    "description": "PC became symbolic — stack buffer overflow or ROP",
                    "state_id":    str(state.id),
                })
            state.generate_testcase("control_flow_hijack")
            print(f"[vuln] !! CONTROL_FLOW_HIJACK in state {state.id}")
    except Exception:
        pass


# Intercept write() to catch "stack smashing detected" on stderr (fd=2)
@m.hook(None)
def check_write(state):
    """Catch stack smashing / abort messages written to stderr."""
    try:
        cpu = state.cpu
        # On x86-64 Linux: syscall number in RAX, args in RDI, RSI, RDX
        if cpu.RAX == 1:          # sys_write
            fd  = cpu.RDI
            buf = cpu.RSI
            n   = cpu.RDX
            if fd == 2 and not issymbolic(buf) and not issymbolic(n):
                # Read up to 256 bytes from the buffer
                try:
                    data = state.cpu.read_bytes(buf, min(int(n), 256))
                    text = bytes(
                        b if isinstance(b, int) else 0
                        for b in data
                    ).decode(errors="ignore")
                    if any(kw in text for kw in [
                        "stack smashing", "buffer overflow",
                        "abort", "corrupted", "double free",
                        "segfault", "SIGSEGV",
                    ]):
                        with m.locked_context() as ctx:
                            ctx.setdefault("crash_states", []).append({
                                "state_id": str(state.id),
                                "stderr":   text.strip(),
                            })
                        state.generate_testcase("crash_detected")
                        print(f"[vuln] !! CRASH via stderr write in state {state.id}: {text.strip()[:80]}")
                except Exception:
                    pass
    except Exception:
        pass


# Intercept tgkill / kill → these are how abort() sends SIGABRT
@m.hook(None)
def check_kill_syscall(state):
    """
    Catch abort via tgkill (syscall 234) or kill (syscall 62).
    Manticore doesn't implement tgkill, so the state stops — we must
    hook it *before* Manticore drops it, which is what this does.
    """
    try:
        cpu = state.cpu
        rax = cpu.RAX
        if rax in (62, 234):   # sys_kill=62, sys_tgkill=234
            sig = cpu.RDX if rax == 234 else cpu.RSI
            if not issymbolic(sig) and int(sig) == 6:   # SIGABRT = 6
                with m.locked_context() as ctx:
                    existing = {a["state_id"] for a in ctx.get("abort_states", [])}
                    if str(state.id) not in existing:
                        ctx.setdefault("abort_states", []).append({
                            "state_id": str(state.id),
                            "syscalls": f"tgkill/kill with SIGABRT (syscall {rax})",
                        })
                        print(f"[vuln] !! ABORT (SIGABRT via syscall {rax}) in state {state.id}")
                state.generate_testcase("abort_sigabrt")
    except Exception:
        pass


m.run()

workspace = m.workspace
print(f"[vuln] Workspace   : {workspace}")

# ── Merge shared context into findings ────────────────────────────
with m.locked_context() as ctx:
    findings["vulnerabilities"] = ctx.get("vulnerabilities", [])
    findings["crash_states"]    = ctx.get("crash_states", [])
    findings["abort_states"]    = ctx.get("abort_states", [])

# ── Also scan finished test_* files as a fallback ─────────────────
seen = {s["state_id"] for s in findings["crash_states"]}
for fname in sorted(os.listdir(workspace)):
    hit = re.match(r"test_(\d+)\.(stderr|syscalls)", fname)
    if not hit:
        continue
    sid, kind = hit.group(1), hit.group(2)
    try:
        content = open(os.path.join(workspace, fname), errors="ignore").read()
    except Exception:
        content = ""

    if kind == "stderr" and content.strip() and sid not in seen:
        findings["crash_states"].append({"state_id": sid, "stderr": content[:400]})
        seen.add(sid)
        print(f"[vuln] !! CRASH (file) state {sid}: {content[:80]}")
    elif kind == "syscalls" and "abort" in content.lower():
        findings["abort_states"].append({"state_id": sid, "syscalls": content[:200]})
        print(f"[vuln] !! ABORT (file) state {sid}")

# ── Write report ──────────────────────────────────────────────────
report = {
    "binary":    binary_path,
    "workspace": workspace,
    **findings,
}

with open(report_path, "w") as f:
    json.dump(report, f, indent=2)

total = sum(len(findings[k]) for k in findings)
print(f"[vuln] Control-flow issues : {len(findings['vulnerabilities'])}")
print(f"[vuln] Crash states        : {len(findings['crash_states'])}")
print(f"[vuln] Abort states        : {len(findings['abort_states'])}")
print(f"[vuln] Total issues        : {total}")
print(f"[vuln] Report written to   : {report_path}")

