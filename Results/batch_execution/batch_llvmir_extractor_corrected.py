import pandas as pd
import traceback
import os
import re

# ── Column selection (same canonical set as the asm/vex_ir extractor) ────────

KEEP_COLS = [
    'identifier', 'finding_id', 'download', 'link', 'tc_description',
    'cwe_id', 'cwe_name', 'vuln_file', 'vuln_line',
    'artifact_count', 'artifact_languages',
    'sink', 'alloc_type', 'overflow_mechanism', 'sub_cwe',
    'flow_variant', 'buffer_role', 'has_size_arg', 'pipeline_case',
    'binary_id', 'data_type', 'bad_source', 'good_source',
    'flow_variant_desc', 'in_function', 'real_verdict',
    'binary_path', 'compilation_status', 'source_path',
    'compiler', 'binary_size', 'arch', 'stripped',
    'pipeline_output_dir',
]

DEFINE_RE = re.compile(r'^\s*define\b.*?@([\w$.]+)\s*\(')

# ── LLVM IR helpers ───────────────────────────────────────────────────────────

def build_ll_path(row) -> str | None:
    """
    Build the path to the RetDec-produced .ll file for this row:
      {pipeline_output_dir}/data/{binary_name}/intermediate/phase1/retdec/{binary_name}.ll
    where binary_name = basename(binary_path)
    """
    pipeline_output_dir = row.get("pipeline_output_dir", "")
    binary_path = row.get("binary_path", "")

    if not isinstance(pipeline_output_dir, str) or not pipeline_output_dir:
        return None
    if not isinstance(binary_path, str) or not binary_path:
        return None

    binary_name = os.path.basename(binary_path.rstrip("/"))
    if not binary_name:
        return None

    return os.path.join(
        pipeline_output_dir, "data", binary_name,
        "intermediate", "phase1", "retdec", f"{binary_name}.ll",
    )


def extract_functions_from_ll(ll_path: str) -> dict[str, str]:
    """
    Parse a RetDec-style .ll file into {function_name: full_ir_text}.
    """
    functions: dict[str, str] = {}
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
        while j < n:
            body_lines.append(lines[j])
            if lines[j].rstrip() == "}":
                break
            j += 1
        functions[func_name] = "".join(body_lines)
        i = j + 1

    return functions


def anonymize_llvmir(ir_text: str) -> str:
    """
    Strips explicit ground-truth indicators (CWE, bad, good) from the LLVM IR 
    to prevent data leakage in LLM prompts.
    """
    if not isinstance(ir_text, str) or ir_text.startswith("<"):
        return ir_text
    
    # 1. Mask any function or variable name containing "CWE"
    ir_text = re.sub(r'@[A-Za-z0-9_]*CWE[A-Za-z0-9_]*', '@func_anon', ir_text)
    ir_text = re.sub(r'%[A-Za-z0-9_]*CWE[A-Za-z0-9_]*', '%var_anon', ir_text)
    
    # 2. Mask explicit "bad" or "good" indicators in identifiers (case insensitive)
    ir_text = re.sub(r'@[A-Za-z0-9_]*bad[A-Za-z0-9_]*', '@func_target', ir_text, flags=re.IGNORECASE)
    ir_text = re.sub(r'@[A-Za-z0-9_]*good[A-Za-z0-9_]*', '@func_target', ir_text, flags=re.IGNORECASE)
    
    # 3. Mask explicit string literals containing the cheat words
    ir_text = re.sub(r'c".*?(CWE|bad|good).*?"', 'c"REDACTED_STR"', ir_text, flags=re.IGNORECASE)
    
    return ir_text


def extract_llvm_ir_for_row(row) -> str:
    """
    Returns the scrubbed LLVM IR text for row's `in_function`, or an error string
    (prefixed with '<') on any failure.
    """
    ll_path = build_ll_path(row)
    if not ll_path:
        return "<could not build .ll path>"
    if not os.path.isfile(ll_path):
        return f"<.ll not found: {ll_path}>"

    func_name = row.get("in_function", "")
    if not func_name or str(func_name).strip() == "":
        return "<in_function is empty>"
    func_name = str(func_name).strip()

    try:
        functions = extract_functions_from_ll(ll_path)
    except Exception as e:
        return f"<parse error: {e}>"

    if func_name in functions:
        # Scrub the IR right before returning it
        return anonymize_llvmir(functions[func_name])

    loose = [fn for fn in functions if func_name in fn]
    if loose:
        # Scrub the IR right before returning it
        return anonymize_llvmir(functions[loose[0]])

    return f"<function '{func_name}' not found in .ll>"


# ── Summary report ────────────────────────────────────────────────────────────

def _print_summary(df: pd.DataFrame, missing_cols: list[str], output_csv: str) -> None:
    total = len(df)

    def _is_error(val: str) -> bool:
        return isinstance(val, str) and val.startswith("<")

    ir_ok = int((~df["llvm_ir"].apply(_is_error)).sum())
    ir_err = total - ir_ok

    ir_errors = df.loc[df["llvm_ir"].apply(_is_error),
                        ["identifier", "binary_path", "in_function", "llvm_ir"]]

    SEP, SEP2 = "=" * 68, "-" * 68
    print(f"\n{SEP}")
    print("  LLVM IR EXTRACTION SUMMARY (ANONYMIZED)")
    print(SEP)
    print(f"  Output file   : {output_csv}")
    print(f"  Total rows    : {total}")
    if missing_cols:
        print(f"  Cols not in input : {missing_cols}")
    print(SEP2)

    status = "  all succeeded" if ir_err == 0 else f"  {ir_err} failed"
    print(f"  LLVM IR extracted : {ir_ok:>4} / {total}   {status}")
    if ir_err:
        for _, r in ir_errors.iterrows():
            print(f"    [{r.get('identifier','?')}]  {r['binary_path']}  ::  {r['in_function']}")
            print(f"       {r['llvm_ir']}")

    print(SEP2)
    verdict = "  ALL OK." if ir_err == 0 else "  COMPLETED WITH ISSUES — see above."
    print(f"  Overall: {verdict}")
    print(SEP)


# ── Main ──────────────────────────────────────────────────────────────────────

def process_findings(
    findings_df: pd.DataFrame,
    output_csv: str = "findings_llvmir_enriched.csv",
    resume: bool = True,
) -> pd.DataFrame:
    present_cols = [c for c in KEEP_COLS if c in findings_df.columns]
    missing_cols = [c for c in KEEP_COLS if c not in findings_df.columns]
    if missing_cols:
        print(f"[warn] columns not found in df (skipped): {missing_cols}")

    df = findings_df[present_cols].copy()

    already_done: set = set()
    if resume and os.path.isfile(output_csv):
        try:
            done_df = pd.read_csv(output_csv)
            if "finding_id" in done_df.columns and "identifier" in done_df.columns:
                already_done = set(
                    zip(done_df["identifier"], done_df["finding_id"])
                )
            else:
                print("[warn] 'identifier'/'finding_id' not both present in existing "
                      "output; cannot safely resume. Treating as no rows done.")
            print(f"[resume] {len(already_done)} rows already processed, skipping.")
        except Exception:
            pass

    if "llvm_ir" not in df.columns:
        df["llvm_ir"] = ""

    total = len(df)
    for idx, row in df.iterrows():
        row_key = (row.get("identifier"), row.get("finding_id"))
        if row_key in already_done:
            continue

        print(f"[{idx+1}/{total}] binary={row.get('binary_path','?')}  func={row.get('in_function','?')}")

        try:
            llvm_ir = extract_llvm_ir_for_row(row)
        except Exception:
            tb = traceback.format_exc()
            llvm_ir = f"<unexpected error>\n{tb}"

        df.at[idx, "llvm_ir"] = llvm_ir

        if (idx + 1) % 10 == 0:
            df.to_csv(output_csv, index=False)
            print(f"  [checkpoint] saved {output_csv}")

    df.to_csv(output_csv, index=False)
    print(f"\nDone. Saved {len(df)} rows -> {output_csv}")

    _print_summary(df, missing_cols, output_csv)
    return df


if __name__ == "__main__":

    #CSV_INPUT = "/home/marcos/Projects/Results/NIST_analysis/4_analysis_results_cwe_121_findings_exploded.csv"
    CSV_INPUT = "/home/marcos/Projects/Results/NIST_analysis/4_analysis_results_cwe_126_findings_exploded.csv"

    #CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/5_analysis_results_cwe_121_findings_exploded_llvmir_extractor.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/5_analysis_results_cwe_126_findings_exploded_llvmir_extractor.csv"

    print(f"Loading {CSV_INPUT} ...")
    findings_df = pd.read_csv(CSV_INPUT)
    print(f"  {len(findings_df)} rows, {len(findings_df.columns)} columns")

    # Important: Setting resume=False to force it to overwrite the leaky data
    process_findings(findings_df, output_csv=CSV_OUTPUT, resume=False)