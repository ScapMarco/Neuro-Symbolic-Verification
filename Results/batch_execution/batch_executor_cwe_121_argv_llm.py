"""
batch_executor_cwe_121_argv_llm.py

Runs the LLM predictions on the CWE-121 (argv) dataset. All logic (prompts, anonymiser,
parser, resume, summary) is reused from batch_executor_cwe_119_120_125_787_llm.py, so both
datasets are processed identically.
"""

import os
import pandas as pd

import batch_executor_cwe_119_120_125_787_llm as base   # same prompt/anonymiser/settings
from batch_executor_cwe_119_120_125_787_llm import LocalLLM, run_predictions

# ── settings ──────────────────────────────────────────────────────────────────
MODELS  = ["mistral", "codellama:34b", "qwen3-coder:30b"]   # keep identical to the first run
SMOKE_N = None        # e.g. 6 -> only the first 6 rows, written to a separate "_smoke" file
HOST    = "http://localhost:11434"

BASE_DIR   = os.path.dirname(os.path.abspath(__file__))
INPUT_DIR  = os.path.join(BASE_DIR, "llm_tests", "input_data")
OUTPUT_DIR = os.path.join(BASE_DIR, "llm_tests", "output_data")

CSV_INPUT = os.path.join(INPUT_DIR, "5_analysis_results_cwe_121_argv_findings_extractor.csv")


def main():
    print(f"Loading {CSV_INPUT} …")
    df = pd.read_csv(CSV_INPUT)
    print(f"  {len(df)} rows, {len(df.columns)} columns")

    # only rows whose extraction fully succeeded
    if "extraction_ok" in df.columns:
        n0 = len(df)
        df = df[df["extraction_ok"] == True].reset_index(drop=True)
        print(f"  extraction_ok: {len(df)} / {n0} rows kept")

    if SMOKE_N:
        df = df.head(SMOKE_N)
        print(f"  SMOKE TEST: only the first {len(df)} rows")

    os.makedirs(OUTPUT_DIR, exist_ok=True)
    print(f"  anonymiser/prompt version: {base.ANON_VERSION}")

    for MODEL in MODELS:
        model_slug = MODEL.replace(":", "-")
        suffix = "_smoke" if SMOKE_N else ""
        csv_output = os.path.join(
            OUTPUT_DIR,
            f"6_analysis_results_cwe_121_argv_llm_predictions_{model_slug}_{base.ANON_VERSION}{suffix}.csv",
        )

        print(f"\n{'#'*70}")
        print(f"# MODEL: {MODEL}  ->  {csv_output}")
        print(f"{'#'*70}\n")

        llm = LocalLLM(model=MODEL, host=HOST)
        run_predictions(df, llm=llm, output_csv=csv_output, resume=not SMOKE_N)


if __name__ == "__main__":
    main()