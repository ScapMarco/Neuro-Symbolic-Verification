import angr
import pyvex
import pandas as pd
import traceback
import os
import logging

# Suppress angr/claripy spam
logging.getLogger("angr").setLevel(logging.ERROR)
logging.getLogger("cle").setLevel(logging.ERROR)
logging.getLogger("pyvex").setLevel(logging.ERROR)
logging.getLogger("claripy").setLevel(logging.ERROR)

# ── Column selection ──────────────────────────────────────────────────────────

KEEP_COLS = [
    'identifier', 'download', 'link', 'tc_description',
    'cwe_id', 'cwe_name', 'vuln_file', 'vuln_line',
    'artifact_count', 'artifact_languages',
    'sink', 'alloc_type', 'overflow_mechanism', 'sub_cwe',
    'flow_variant', 'buffer_role', 'has_size_arg', 'pipeline_case',
    'binary_id', 'data_type', 'bad_source', 'good_source',
    'flow_variant_desc', 'in_function', 'real_verdict',
    'binary_path', 'compilation_status', 'source_path',
    'compiler', 'binary_size', 'arch', 'stripped',
]

# ── angr helpers ──────────────────────────────────────────────────────────────

def _load_project(binary_path: str) -> angr.Project | None:
    """Load binary into angr. Returns None on failure."""
    try:
        proj = angr.Project(
            binary_path,
            auto_load_libs=False,
            load_options={"rebase_granularity": 0x1000},
        )
        return proj
    except Exception as e:
        return None


def _find_function(cfg, func_name: str):
    """
    Search CFG knowledge base for a function whose name matches func_name.
    Handles demangled names and weak prefix matches.
    Returns the first matching Function object, or None.
    """
    kb = cfg.kb
    # exact match first
    for addr, func in kb.functions.items():
        if func.name == func_name:
            return func
    # partial / demangled fallback
    for addr, func in kb.functions.items():
        if func_name in func.name:
            return func
    return None


def extract_assembly(proj: angr.Project, func) -> str:
    """
    Disassemble all basic blocks of `func` using Capstone via angr.
    Returns a single string with one instruction per line.
    """
    lines = []
    for block_addr in func.block_addrs_set:
        try:
            block = proj.factory.block(block_addr)
            for insn in block.capstone.insns:
                lines.append(f"0x{insn.address:x}:  {insn.mnemonic}  {insn.op_str}")
        except Exception:
            lines.append(f"0x{block_addr:x}:  <disasm error>")
    return "\n".join(lines)


def extract_vex_ir(proj: angr.Project, func) -> str:
    """
    Lift all basic blocks of `func` to VEX IR via pyvex.
    Returns a single string with the IRSB pretty-print per block.
    """
    sections = []
    for block_addr in func.block_addrs_set:
        try:
            block = proj.factory.block(block_addr)
            irsb = block.vex
            # Collect IR statements
            stmts = []
            for stmt in irsb.statements:
                stmts.append(f"  {stmt}")
            # Add the exit (next) statement
            stmts.append(f"  NEXT: {irsb.next} (jk={irsb.jumpkind})")
            sections.append(f"Block 0x{block_addr:x}:\n" + "\n".join(stmts))
        except Exception as e:
            sections.append(f"Block 0x{block_addr:x}: <VEX error: {e}>")
    return "\n\n".join(sections)


# ── Per-row extraction ────────────────────────────────────────────────────────

def extract_features_for_row(row) -> tuple[str, str]:
    """
    Returns (assembly_str, vex_ir_str).
    On any failure returns error strings instead of raising.
    """
    binary_path = row.get("binary_path", "")
    func_name   = row.get("in_function", "")

    if not binary_path or not os.path.isfile(str(binary_path)):
        err = f"<binary not found: {binary_path}>"
        return err, err

    if not func_name or str(func_name).strip() == "":
        err = "<in_function is empty>"
        return err, err

    proj = _load_project(str(binary_path))
    if proj is None:
        err = f"<angr load failed: {binary_path}>"
        return err, err

    try:
        # Build a fast CFG (CFGFast is much quicker than CFGEmulated)
        cfg = proj.analyses.CFGFast(
            normalize=True,
            resolve_indirect_jumps=False,
            force_complete_scan=False,
        )
    except Exception as e:
        err = f"<CFGFast failed: {e}>"
        return err, err

    func = _find_function(cfg, str(func_name).strip())
    if func is None:
        err = f"<function '{func_name}' not found in binary>"
        return err, err

    asm    = extract_assembly(proj, func)
    vex_ir = extract_vex_ir(proj, func)
    return asm, vex_ir


# ── Summary report ────────────────────────────────────────────────────────────

def _print_summary(df: pd.DataFrame, missing_cols: list[str], output_csv: str) -> None:
    """Print a structured end-of-run summary to stdout."""
    total = len(df)

    # ── column coverage ──
    expected_cols = KEEP_COLS + ["asm", "vex_ir"]
    present_in_output   = [c for c in expected_cols if c in df.columns]
    absent_from_output  = [c for c in expected_cols if c not in df.columns]

    # ── asm / vex_ir quality ──
    def _is_error(val: str) -> bool:
        return isinstance(val, str) and val.startswith("<")

    asm_ok    = int((~df["asm"].apply(_is_error)).sum())
    asm_err   = total - asm_ok
    vex_ok    = int((~df["vex_ir"].apply(_is_error)).sum())
    vex_err   = total - vex_ok

    # collect unique error kinds for reporting
    asm_errors   = df.loc[df["asm"].apply(_is_error),   ["identifier", "binary_path", "in_function", "asm"]]
    vex_errors   = df.loc[df["vex_ir"].apply(_is_error),["identifier", "binary_path", "in_function", "vex_ir"]]

    # ── blank / null checks on canonical cols ──
    null_counts = {
        c: int(df[c].isna().sum())
        for c in present_in_output
        if df[c].isna().any()
    }

    # ── overall verdict ──
    all_ok = (
        asm_err == 0
        and vex_err == 0
        and not absent_from_output
        and not null_counts
    )

    SEP  = "=" * 68
    SEP2 = "-" * 68

    print(f"\n{SEP}")
    print("  EXTRACTION SUMMARY")
    print(SEP)
    print(f"  Output file   : {output_csv}")
    print(f"  Total rows    : {total}")
    print(SEP2)

    # columns
    print(f"  Columns expected  : {len(expected_cols)}")
    print(f"  Columns present   : {len(present_in_output)}")
    if absent_from_output:
        print(f"  Columns MISSING   : {len(absent_from_output)}     {absent_from_output}")
    if missing_cols:
        print(f"  Cols not in input : {missing_cols}  (were never in findings_df)")
    print(SEP2)

    # assembly
    status_asm = "  all succeeded" if asm_err == 0 else f"  {asm_err} failed"
    print(f"  Assembly extracted: {asm_ok:>4} / {total}   {status_asm}")
    if asm_err:
        for _, r in asm_errors.iterrows():
            print(f"    [{r.get('identifier','?')}]  {r['binary_path']}  ::  {r['in_function']}")
            print(f"       {r['asm']}")

    # vex ir
    status_vex = "  all succeeded" if vex_err == 0 else f"  {vex_err} failed"
    print(f"  VEX IR extracted  : {vex_ok:>4} / {total}   {status_vex}")
    if vex_err:
        for _, r in vex_errors.iterrows():
            print(f"    [{r.get('identifier','?')}]  {r['binary_path']}  ::  {r['in_function']}")
            print(f"       {r['vex_ir']}")

    print(SEP2)

    # null / blank cells in canonical cols
    if null_counts:
        print(f"  Columns with NULL values:")
        for col, n in null_counts.items():
            print(f"    {col:<30} {n} null(s)")
    else:
        print(f"  No NULL values in any canonical column  ")

    print(SEP2)
    verdict = "  ALL OK — extraction complete and fully successful." if all_ok else \
              "  COMPLETED WITH ISSUES — see details above."
    print(f"  Overall: {verdict}")
    print(SEP)


# ── Main ──────────────────────────────────────────────────────────────────────

def process_findings(
    findings_df: pd.DataFrame,
    output_csv: str = "findings_angr_enriched.csv",
    resume: bool = True,
) -> pd.DataFrame:
    """
    Processes findings_df, adds `asm` and `vex_ir` columns, saves CSV.

    Args:
        findings_df:  The original findings dataframe.
        output_csv:   Path for the output CSV.
        resume:       If True and output_csv already exists, skip already-done rows.
    """

    # ── 1. Slice to canonical columns (ignore missing ones gracefully) ──
    present_cols = [c for c in KEEP_COLS if c in findings_df.columns]
    missing_cols = [c for c in KEEP_COLS if c not in findings_df.columns]
    if missing_cols:
        print(f"[warn] columns not found in df (skipped): {missing_cols}")

    df = findings_df[present_cols].copy()

    # ── 2. Resume support ──
    already_done: set = set()
    if resume and os.path.isfile(output_csv):
        try:
            done_df = pd.read_csv(output_csv)
            if "finding_id" in done_df.columns:
                already_done = set(done_df["finding_id"].dropna().tolist())
            elif "identifier" in done_df.columns:
                already_done = set(done_df["identifier"].dropna().tolist())
            print(f"[resume] {len(already_done)} rows already processed, skipping.")
        except Exception:
            pass

    # ── 3. Initialise new columns if not present ──
    if "asm" not in df.columns:
        df["asm"] = ""
    if "vex_ir" not in df.columns:
        df["vex_ir"] = ""

    # ── 4. Process ──
    total = len(df)
    for idx, row in df.iterrows():
        row_key = row.get("identifier", idx)

        if row_key in already_done:
            continue

        print(f"[{idx+1}/{total}] binary={row.get('binary_path','?')}  func={row.get('in_function','?')}")

        try:
            asm, vex_ir = extract_features_for_row(row)
        except Exception:
            tb = traceback.format_exc()
            asm    = f"<unexpected error>\n{tb}"
            vex_ir = f"<unexpected error>\n{tb}"

        df.at[idx, "asm"]    = asm
        df.at[idx, "vex_ir"] = vex_ir

        # Incremental save every 10 rows
        if (idx + 1) % 10 == 0:
            df.to_csv(output_csv, index=False)
            print(f"  [checkpoint] saved {output_csv}")

    # ── 5. Final save ──
    df.to_csv(output_csv, index=False)
    print(f"\n Done. Saved {len(df)} rows → {output_csv}")

    # ── 6. Summary report ──
    _print_summary(df, missing_cols, output_csv)

    return df


# ── Entry point ───────────────────────────────────────────────────────────────

if __name__ == "__main__":

    #CSV_INPUT  = "/home/marcos/Projects/Results/NIST_analysis/subset_findings_filtered.csv"
    #CSV_INPUT  = "/home/marcos/Projects/Results/NIST_analysis/4_analysis_results_cwe_121_findings_exploded.csv"
    CSV_INPUT  = "/home/marcos/Projects/Results/NIST_analysis/4_analysis_results_cwe_126_findings_exploded.csv"

    #CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/subset_findings_assembly_vexir_extractor.csv"
    #CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/5_analysis_results_cwe_121_findings_exploded_assembly_vexir_extractor.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/5_analysis_results_cwe_126_findings_exploded_assembly_vexir_extractor.csv"

    print(f"Loading {CSV_INPUT} …")
    findings_df = pd.read_csv(CSV_INPUT)
    print(f"  {len(findings_df)} rows, {len(findings_df.columns)} columns")

    process_findings(findings_df, output_csv=CSV_OUTPUT, resume=True)