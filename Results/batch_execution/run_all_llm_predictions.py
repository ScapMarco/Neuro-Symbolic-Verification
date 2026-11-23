"""
run_all_llm_predictions.py

Orchestrates both LLM prediction passes (ASM/VEX and LLVM IR) across a list
of models, sequentially. Prints running progress + coverage stats so you
don't have to babysit or guess where things stand.
"""

import time
import pandas as pd

from batch_executor_llm import LocalLLM as AsmVexLLM, run_predictions as run_asm_vex_predictions
from batch_executor_llm_llvmir import LocalLLM as LlvmIrLLM, run_predictions as run_llvmir_predictions

MODELS = ["mistral", "codellama:34b", "qwen3-coder:30b"]

ASM_VEX_INPUT = "5_analysis_results_cwe_126_findings_exploded_assembly_vexir_extractor.csv"
LLVMIR_INPUT  = "5_analysis_results_cwe_126_findings_exploded_llvmir_extractor.csv"


# ── Progress / coverage reporting ─────────────────────────────────────────

def _is_missing(val) -> bool:
    """True if this cell represents 'no code representation available'."""
    return (
        not isinstance(val, str)
        or val.strip() == ""
        or val.startswith("<")  # our extractor error convention
    )


def summarize_input_coverage(df: pd.DataFrame, code_cols: list[str], label: str):
    """
    Pre-flight check: how many rows actually HAVE a usable code representation
    to feed the LLM, vs how many will be skipped due to upstream extraction
    failures (missing asm/vex_ir/llvm_ir).
    """
    total = len(df)
    print(f"\n{'='*70}")
    print(f"  INPUT COVERAGE — {label}  ({total} rows)")
    print(f"{'='*70}")
    for col in code_cols:
        if col not in df.columns:
            print(f"  {col:12s}: column not found")
            continue
        n_missing = df[col].apply(_is_missing).sum()
        n_present = total - n_missing
        pct = 100 * n_present / total if total else 0
        print(f"  {col:12s}: {n_present:>5}/{total} usable ({pct:.1f}%)   "
              f"{n_missing} missing/error")
    print(f"{'='*70}\n")


def summarize_prediction_progress(csv_output: str, pred_cols: list[str], total_expected: int, label: str):
    """
    Post-run (or mid-run, if you re-call this while it's checkpointing)
    breakdown of verdicts / errors / how much is left.
    """
    import os
    if not os.path.isfile(csv_output):
        print(f"[{label}] no output file yet at {csv_output}")
        return

    df = pd.read_csv(csv_output)
    done = len(df)
    print(f"\n  --- Progress: {label} ---")
    print(f"  Rows completed so far : {done}/{total_expected}  ({100*done/total_expected:.1f}%)")

    for col in pred_cols:
        if col not in df.columns:
            continue
        vuln     = df[col].astype(str).str.contains("VULNERABLE", na=False).sum() - \
                   df[col].astype(str).str.contains("NOT_VULNERABLE", na=False).sum()
        not_vuln = df[col].astype(str).str.contains("NOT_VULNERABLE", na=False).sum()
        unknown  = df[col].astype(str).str.contains("UNKNOWN", na=False).sum()
        errors   = df[col].astype(str).str.startswith("<").sum()
        empty    = df[col].apply(_is_missing).sum()
        print(f"    {col:16s} VULNERABLE={vuln:<5} NOT_VULNERABLE={not_vuln:<5} "
              f"UNKNOWN={unknown:<5} ERROR/SKIPPED={errors:<5} EMPTY={empty:<5}")


# ── Orchestration ──────────────────────────────────────────────────────────

def run_stage(stage_name, models, run_fn, llm_cls, csv_input, output_name_fn, code_cols, pred_cols):
    print(f"\n{'#'*70}")
    print(f"# STAGE: {stage_name}")
    print(f"{'#'*70}")

    df = pd.read_csv(csv_input)
    print(f"[*] Loaded {csv_input}: {len(df)} rows, {len(df.columns)} columns")
    summarize_input_coverage(df, code_cols, label=stage_name)

    total = len(df)
    stage_start = time.time()

    for i, model in enumerate(models, start=1):
        model_slug = model.replace(":", "-")
        csv_output = output_name_fn(model_slug)

        print(f"\n{'-'*70}")
        print(f"[{stage_name}] Model {i}/{len(models)}: {model}  →  {csv_output}")
        print(f"{'-'*70}")

        model_start = time.time()
        llm = llm_cls(model=model, host="http://localhost:11434")
        run_fn(df, llm=llm, output_csv=csv_output, resume=True)
        elapsed = time.time() - model_start

        print(f"[{stage_name}] Model '{model}' finished in {elapsed/60:.1f} min")
        summarize_prediction_progress(csv_output, pred_cols, total_expected=total, label=f"{stage_name} / {model}")

    stage_elapsed = time.time() - stage_start
    print(f"\n[{stage_name}] ALL MODELS DONE. Total stage time: {stage_elapsed/60:.1f} min\n")


def main():
    overall_start = time.time()

    # ── Stage 1: ASM / VEX IR ──
    run_stage(
        stage_name="ASM + VEX IR",
        models=MODELS,
        run_fn=run_asm_vex_predictions,
        llm_cls=AsmVexLLM,
        csv_input=ASM_VEX_INPUT,
        output_name_fn=lambda slug: f"6_analysis_results_cwe_126_findings_exploded_llm_predictions_{slug}.csv",
        code_cols=["asm", "vex_ir"],
        pred_cols=["llm_pred_asm", "llm_pred_vex"],
    )

    # ── Stage 2: LLVM IR ──
    run_stage(
        stage_name="LLVM IR",
        models=MODELS,
        run_fn=run_llvmir_predictions,
        llm_cls=LlvmIrLLM,
        csv_input=LLVMIR_INPUT,
        output_name_fn=lambda slug: f"6_analysis_results_cwe_126_findings_exploded_llm_predictions_llvmir_{slug}.csv",
        code_cols=["llvm_ir"],
        pred_cols=["llm_pred_llvmir"],
    )

    total_elapsed = time.time() - overall_start
    print(f"\n{'='*70}")
    print(f"  ALL STAGES COMPLETE. Total run time: {total_elapsed/60:.1f} min")
    print(f"{'='*70}")


if __name__ == "__main__":
    main()
