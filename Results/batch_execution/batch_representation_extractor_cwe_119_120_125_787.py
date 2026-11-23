import angr
import pandas as pd
import os
import re
import traceback
import subprocess
import tempfile
import logging
from collections import Counter

logging.getLogger("angr").setLevel(logging.ERROR)
logging.getLogger("cle").setLevel(logging.ERROR)
logging.getLogger("pyvex").setLevel(logging.ERROR)
logging.getLogger("claripy").setLevel(logging.ERROR)

# ── paths ─────────────────────────────────────────────────────────────────────
BASE_DIR = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases/output_buffer_overflow"
CSV_INPUT = os.path.join(BASE_DIR, "run_log.csv")

# run_log paths look like "output/source/..." -> tried relative to these roots
PATH_ROOTS = [BASE_DIR, os.path.dirname(BASE_DIR)]

OUTPUT_DIR = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases/llm_tests/input_data"
CSV_OUTPUT = os.path.join(OUTPUT_DIR, "5_analysis_results_cwe_119_120_125_787_findings_extractor.csv")

FUNC_MAP = {"function_bad": ("bad", "func_0"), "function_good": ("good", "func_1")}

KEEP_COLS = [
    'sample_id', 'cwe', 'sink', 'bad_sink_confirmed', 'bad_input_tainted',
    'bad_cwe_confirmed', 'bad_reachable', 'good_sink_confirmed', 'good_is_safe',
    'source_path', 'binary_path',
]

# Same codegen-relevant settings as the gcc build
# (-Wall omitted: affects warnings only)
CLANG_FLAGS = ["-S", "-emit-llvm", "-g0", "-O0", "-fno-builtin",
               "-D_FORTIFY_SOURCE=0", "-fno-stack-protector"]


# ── path helpers ───────────────────────────────────────────────────────────

def _is_missing(v) -> bool:
    return v is None or (isinstance(v, float) and pd.isna(v)) or str(v).strip() == ""


def find_by_exact_stem(directory: str, sample_id: str, exts) -> str:
    if not sample_id or not os.path.isdir(directory):
        return ""
    for ext in exts:
        p = os.path.join(directory, sample_id + ext)
        if os.path.isfile(p):
            return p
    return ""


def resolve_existing(rel_path, sample_id: str, fallback_dir: str, exts):
    """Returns (path, how). how in {'csv_path', 'exact_stem', 'not_found'}."""
    if not _is_missing(rel_path):
        rel = str(rel_path).strip()
        if os.path.isabs(rel) and os.path.isfile(rel):
            return rel, "csv_path"
        rel = rel.lstrip("/")
        candidates = [rel]
        if rel.startswith("output/"):
            candidates.append(rel[len("output/"):])
        for root in PATH_ROOTS:
            for c in candidates:
                p = os.path.join(root, c)
                if os.path.isfile(p):
                    return p, "csv_path"

    fb = find_by_exact_stem(fallback_dir, sample_id, exts)
    if fb:
        return fb, "exact_stem"
    return "", "not_found"


def resolve_binary(row):
    sid, cwe = str(row.get("sample_id", "")), str(row.get("cwe", ""))
    return resolve_existing(row.get("binary_path"), sid,
                            os.path.join(BASE_DIR, "compiled", cwe),
                            ["", ".out", ".bin", ".elf", ".exe"])


def resolve_source(row):
    sid, cwe = str(row.get("sample_id", "")), str(row.get("cwe", ""))
    return resolve_existing(row.get("source_path"), sid,
                            os.path.join(BASE_DIR, "source", cwe),
                            [".c", ".cpp", ".cc"])


# ── angr: ASM + VEX (full function, linear sweep over the symbol range) ──────

def load_project(binary_path: str):
    return angr.Project(binary_path, auto_load_libs=False,
                        load_options={"rebase_granularity": 0x1000})


def get_function_range(proj, func_name):
    """Exact name match only. Raises if missing or ambiguous."""
    obj = proj.loader.main_object
    matches = {}
    for s in obj.symbols:
        if s.is_function and s.name == func_name:
            matches[s.rebased_addr] = s

    if not matches:
        near = sorted({s.name for s in obj.symbols if s.is_function and func_name in s.name})
        raise LookupError(f"function '{func_name}' not found (similar: {near[:5]})")
    if len(matches) > 1:
        raise LookupError(f"function '{func_name}' ambiguous: "
                          f"{[hex(a) for a in sorted(matches)]}")

    sym = next(iter(matches.values()))
    start = sym.rebased_addr
    if sym.size:
        end = start + sym.size
    else:
        nxt = sorted(s.rebased_addr for s in obj.symbols
                     if s.is_function and s.rebased_addr > start)
        if not nxt:
            raise LookupError(f"function '{func_name}' has no size and no following symbol")
        end = nxt[0]
    return start, end


def iter_blocks(proj, start, end):
    """Linear sweep over the WHOLE [start, end): no block cap, no early stop,
    and blocks can't spill past the function end."""
    addr = start
    while addr < end:
        block = proj.factory.block(addr, size=end - addr)
        if block.size == 0:
            raise RuntimeError(f"zero-size block at 0x{addr:x} (undecodable bytes?)")
        yield block
        addr += block.size


def extract_assembly(proj, start, end) -> str:
    lines = []
    for block in iter_blocks(proj, start, end):
        for insn in block.capstone.insns:
            lines.append(f"0x{insn.address:x}:  {insn.mnemonic}  {insn.op_str}")
    return "\n".join(lines)


def extract_vex_ir(proj, start, end) -> str:
    sections = []
    for block in iter_blocks(proj, start, end):
        irsb = block.vex
        stmts = [f"  {s}" for s in irsb.statements]
        stmts.append(f"  NEXT: {irsb.next} (jk={irsb.jumpkind})")
        sections.append(f"Block 0x{block.addr:x}:\n" + "\n".join(stmts))
    return "\n\n".join(sections)


def extract_asm_vex_for_binary(binary_path: str) -> dict:
    if not binary_path or not os.path.isfile(binary_path):
        err = f"<binary not found: {binary_path}>"
        return {fn: {"asm": err, "vex_ir": err} for fn in FUNC_MAP}
    try:
        proj = load_project(binary_path)
    except Exception as e:
        err = f"<angr load failed: {e}>"
        return {fn: {"asm": err, "vex_ir": err} for fn in FUNC_MAP}

    out = {}
    for fname in FUNC_MAP:
        try:
            start, end = get_function_range(proj, fname)
        except Exception as e:
            err = f"<function lookup failed: {e}>"
            out[fname] = {"asm": err, "vex_ir": err}
            continue
        res = {}
        for key, fn in (("asm", extract_assembly), ("vex_ir", extract_vex_ir)):
            try:
                res[key] = fn(proj, start, end)
            except Exception as e:
                res[key] = f"<{key} extraction failed: {e}>"
        out[fname] = res
    return out


# ── clang: LLVM IR ────────────────────────────────────────────────────────────

DEFINE_RE = re.compile(r'^\s*define\b.*?@([\w$.]+)\s*\(')


def compile_to_ll(source_path: str):
    """Returns (ll_path, error). Exactly one is None."""
    with tempfile.NamedTemporaryFile(suffix=".ll", delete=False) as tmp:
        ll_path = tmp.name
    try:
        proc = subprocess.run(["clang", *CLANG_FLAGS, source_path, "-o", ll_path],
                              capture_output=True, text=True, timeout=30)
        if proc.returncode != 0:
            os.unlink(ll_path)
            return None, f"clang rc={proc.returncode}: {proc.stderr.strip()[:300]}"
        return ll_path, None
    except subprocess.TimeoutExpired:
        os.unlink(ll_path)
        return None, "clang timeout"
    except Exception as e:
        if os.path.isfile(ll_path):
            os.unlink(ll_path)
        return None, f"clang exception: {e}"


def extract_functions_from_ll(ll_path: str) -> dict:
    functions = {}
    with open(ll_path, "r", errors="replace") as f:
        lines = f.readlines()

    i, n = 0, len(lines)
    while i < n:
        line = lines[i]
        m = DEFINE_RE.match(line)
        if not m:
            i += 1
            continue
        func_name = m.group(1)
        sig_lines = [line]
        j = i
        while "{" not in sig_lines[-1] and j + 1 < n:
            j += 1
            sig_lines.append(lines[j])
        body_lines = list(sig_lines)
        j += 1
        closed = False
        while j < n:
            body_lines.append(lines[j])
            if lines[j].rstrip() == "}":
                closed = True
                break
            j += 1
        if not closed:
            raise ValueError(f"unterminated function body for @{func_name}")
        functions[func_name] = "".join(body_lines)
        i = j + 1
    return functions


def extract_llvmir_for_source(source_path: str) -> dict:
    if not source_path or not os.path.isfile(source_path):
        err = f"<source not found: {source_path}>"
        return {fn: err for fn in FUNC_MAP}

    ll_path, cerr = compile_to_ll(source_path)
    if ll_path is None:
        err = f"<clang compilation failed: {cerr}>"
        return {fn: err for fn in FUNC_MAP}

    try:
        functions = extract_functions_from_ll(ll_path)
    except Exception as e:
        err = f"<parse error: {e}>"
        return {fn: err for fn in FUNC_MAP}
    finally:
        os.unlink(ll_path)

    out = {}
    for fname in FUNC_MAP:
        if fname in functions:                      # exact match only
            out[fname] = functions[fname]
        else:
            near = [fn for fn in functions if fname in fn]
            out[fname] = f"<function '{fname}' not found in .ll (similar: {near[:5]})>"
    return out


# ── anonymization + leak check (same tokenizer for both) ─────────────────────
# Hex literals are matched first and left untouched, so 0x...bad... is never corrupted.

TOKEN_RE = re.compile(r'0[xX][0-9a-fA-F]+|bad|good', re.IGNORECASE)
SAMPLE_RE = re.compile(r'CWE[-_]?\d+_\d+', re.IGNORECASE)
CWE_RE = re.compile(r'CWE[-_]?\d+', re.IGNORECASE)


def _swap(m):
    tok = m.group(0)
    if tok[:2].lower() == "0x":
        return tok
    return "func_1" if tok.lower() == "good" else "func_0"


def is_error_text(text) -> bool:
    return isinstance(text, str) and text.startswith("<")


def anonymize_text(text: str) -> str:
    if not isinstance(text, str) or is_error_text(text):
        return text
    out = SAMPLE_RE.sub("SAMPLE_ANON", text)   # sample ids BEFORE bare CWE ids
    out = CWE_RE.sub("CWE_ANON", out)
    out = TOKEN_RE.sub(_swap, out)
    return out


def verify_no_leak(text: str):
    """True = clean, False = leaking, None = not applicable (error text)."""
    if not isinstance(text, str) or is_error_text(text):
        return None
    if SAMPLE_RE.search(text) or CWE_RE.search(text):
        return False
    for m in TOKEN_RE.finditer(text):
        if m.group(0)[:2].lower() != "0x":
            return False
    return True


TERMINATORS = {"ret", "retn", "jmp", "hlt", "ud2"}


def asm_ends_cleanly(asm: str):
    """Warning-only check: last instruction should be ret/jmp/hlt/ud2.
    None if asm is an error text."""
    if not isinstance(asm, str) or is_error_text(asm) or not asm.strip():
        return None
    last = asm.strip().splitlines()[-1]
    parts = last.split(":", 1)[-1].split()
    return bool(parts) and parts[0].lower() in TERMINATORS


# ── per-row processing ────────────────────────────────────────────────────────

def build_out_row(row, func_name, binary_path, source_path, b_how, s_how, asm, vex_ir, llvm_ir):
    label, anon_name = FUNC_MAP[func_name]
    asm_a, vex_a, llvm_a = anonymize_text(asm), anonymize_text(vex_ir), anonymize_text(llvm_ir)

    out_row = {c: row.get(c, None) for c in KEEP_COLS}
    out_row["resolved_binary_path"] = binary_path
    out_row["resolved_source_path"] = source_path
    out_row["binary_resolved_via"] = b_how
    out_row["source_resolved_via"] = s_how
    out_row["function_role"] = anon_name       # fed to model
    out_row["ground_truth_label"] = label      # NOT fed to model
    out_row["asm"] = asm_a
    out_row["vex_ir"] = vex_a
    out_row["llvm_ir"] = llvm_a

    out_row["ok_asm"] = not is_error_text(asm_a)
    out_row["ok_vex_ir"] = not is_error_text(vex_a)
    out_row["ok_llvm_ir"] = not is_error_text(llvm_a)
    out_row["extraction_ok"] = out_row["ok_asm"] and out_row["ok_vex_ir"] and out_row["ok_llvm_ir"]
    out_row["asm_ends_cleanly"] = asm_ends_cleanly(asm_a)

    out_row["leak_check_asm"] = verify_no_leak(asm_a)
    out_row["leak_check_vex_ir"] = verify_no_leak(vex_a)
    out_row["leak_check_llvm_ir"] = verify_no_leak(llvm_a)
    return out_row


def process_row(row) -> list:
    binary_path, b_how = resolve_binary(row)
    source_path, s_how = resolve_source(row)

    asm_vex = extract_asm_vex_for_binary(binary_path)
    llvmir = extract_llvmir_for_source(source_path)

    return [build_out_row(
        row, fn, binary_path, source_path, b_how, s_how,
        asm_vex.get(fn, {}).get("asm", "<missing>"),
        asm_vex.get(fn, {}).get("vex_ir", "<missing>"),
        llvmir.get(fn, "<missing>"),
    ) for fn in FUNC_MAP]


# ── summary ────────────────────────────────────────────────────────────────────

def error_category(val: str) -> str:
    first = val[1:].split("\n")[0].split(":")[0]
    return re.sub(r"'[^']*'", "'…'", first).strip(">").strip()[:70]


def print_summary(df: pd.DataFrame, output_csv: str):
    total = len(df)
    SEP, SEP2 = "=" * 68, "-" * 68
    print(f"\n{SEP}\n  EXTRACTION SUMMARY\n{SEP}")
    print(f"  Output file : {output_csv}")
    print(f"  Total rows  : {total}  (expect even; 2 per binary)")
    print(f"  Samples     : {df['sample_id'].nunique()}")
    if "cwe" in df.columns:
        print(f"  Rows per CWE: {df['cwe'].value_counts().to_dict()}")
    print(SEP2)

    for col, ok_col in [("asm", "ok_asm"), ("vex_ir", "ok_vex_ir"), ("llvm_ir", "ok_llvm_ir")]:
        ok = int(df[ok_col].sum())
        err = total - ok
        status = "all succeeded" if err == 0 else f"{err} FAILED"
        print(f"  {col:<10}: {ok:>4} / {total}   {status}")

    n_ok_rows = int(df["extraction_ok"].sum())
    n_bad_rows = total - n_ok_rows
    print(SEP2)
    print(f"  ROWS fully OK (asm+vex+llvm)   : {n_ok_rows} / {total}")
    print(f"  ROWS with >=1 error            : {n_bad_rows} / {total}")
    bad_samples = df.loc[~df["extraction_ok"], "sample_id"].unique()
    print(f"  SAMPLES with >=1 error         : {len(bad_samples)} / {df['sample_id'].nunique()}")

    if n_bad_rows:
        print("\n  Error breakdown (by representation and type):")
        for col in ["asm", "vex_ir", "llvm_ir"]:
            errs = df.loc[df[f"ok_{col}"] == False, col]
            for cat, cnt in Counter(error_category(v) for v in errs).most_common():
                print(f"    {col:<8} {cnt:>5}  {cat}")
        print("\n  First failing samples:")
        for sid in list(bad_samples)[:15]:
            print(f"    {sid}")
        print("  (filter with df[df.extraction_ok] before training)")

    # ── completeness warning ──
    print(SEP2)
    applicable = df["asm_ends_cleanly"].notna()
    n_app = int(applicable.sum())
    n_warn = int((df.loc[applicable, "asm_ends_cleanly"] == False).sum())
    print(f"  asm ends in ret/jmp/hlt/ud2    : {n_app - n_warn} / {n_app}"
          f"   {'OK' if n_warn == 0 else f'{n_warn} WARNING (possible truncation or noreturn call)'}")
    if n_warn:
        for _, r in df.loc[applicable & (df["asm_ends_cleanly"] == False),
                           ["sample_id", "function_role"]].head(10).iterrows():
            print(f"    [{r['sample_id']} / {r['function_role']}]")

    print(SEP2)
    print(f"  binary resolved via : {df['binary_resolved_via'].value_counts().to_dict()}")
    print(f"  source resolved via : {df['source_resolved_via'].value_counts().to_dict()}")

    print(SEP2)
    for col in ["leak_check_asm", "leak_check_vex_ir", "leak_check_llvm_ir"]:
        applicable = df[col].notna()
        n_app = int(applicable.sum())
        n_leaky = int((df.loc[applicable, col] == False).sum())
        status = "all clean" if n_leaky == 0 else f"{n_leaky} STILL LEAKING"
        print(f"  {col:<20}: {n_app - n_leaky:>4} / {n_app} checked   {status}")
        if n_leaky:
            for _, r in df.loc[applicable & (df[col] == False), ["sample_id", "function_role"]].head(10).iterrows():
                print(f"    [{r['sample_id']} / {r['function_role']}]")

    print(SEP2)
    print(f"  Label balance: {df['ground_truth_label'].value_counts().to_dict()}")
    print(SEP)


# ── main ───────────────────────────────────────────────────────────────────────

def main(limit=None, checkpoint_every: int = 10):
    os.makedirs(OUTPUT_DIR, exist_ok=True)

    df_in = pd.read_csv(CSV_INPUT)
    print(f"run_log.csv columns: {list(df_in.columns)}")

    if "status" in df_in.columns:
        n0 = len(df_in)
        df_in = df_in[df_in["status"] == "success"]
        print(f"status == success: {len(df_in)} / {n0}")
    df_in = df_in.reset_index(drop=True)
    if limit:
        df_in = df_in.head(limit)

    print(f"Processing {len(df_in)} samples -> {2 * len(df_in)} output rows")

    all_rows = []
    for idx, row in df_in.iterrows():
        print(f"[{idx + 1}/{len(df_in)}] {row.get('sample_id', idx)}")
        try:
            rows_out = process_row(row)
        except Exception:
            err = f"<unexpected error: {traceback.format_exc()}>"
            rows_out = [build_out_row(row, fn, None, None, "error", "error", err, err, err)
                        for fn in FUNC_MAP]
        all_rows.extend(rows_out)

        if (idx + 1) % checkpoint_every == 0:
            pd.DataFrame(all_rows).to_csv(CSV_OUTPUT, index=False)
            print(f"  [checkpoint] saved {len(all_rows)} rows -> {CSV_OUTPUT}")

    df_out = pd.DataFrame(all_rows)
    df_out.to_csv(CSV_OUTPUT, index=False)
    print(f"\nDone. Saved {len(df_out)} rows -> {CSV_OUTPUT}")

    print_summary(df_out, CSV_OUTPUT)
    return df_out


if __name__ == "__main__":
    main(limit=None)