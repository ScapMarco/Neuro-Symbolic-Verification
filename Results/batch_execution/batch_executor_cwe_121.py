import pandas as pd
import os
import sys
import time
import signal
import subprocess
import re
import json
from pathlib import Path

# --- 1. IMPORT & PATH SETUP ---
project_root_initial = "/home/marcos/Projects/Neuro-Symbolic-Verification"
if project_root_initial not in sys.path:
    sys.path.append(project_root_initial)

from core.orchestrator import main as run_pipeline

# --- GLOBAL FLAG ---
stop_requested = False

def handle_interrupt(signum, frame):
    global stop_requested
    sys.__stderr__.write("\n[!] Stop request received. Finishing current binary and saving...\n")
    stop_requested = True

signal.signal(signal.SIGINT, handle_interrupt)

# --- CONSTANTS ---
RESULTS_JSON_NAME = "verification_results_pipeline_queries.enriched.json"

# --- PATH REMAP HELPER ---
OLD_RESULTS_ROOT = "/home/marcos/Projects/Results"
NEW_RESULTS_ROOT = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results"

def remap_path(p) -> str:
    p = str(p)
    if p.startswith(OLD_RESULTS_ROOT):
        return NEW_RESULTS_ROOT + p[len(OLD_RESULTS_ROOT):]
    return p

# --- 2. VARIANT HELPER ---
def get_juliet_variant(file_path_raw, binary_name):
    path_obj = Path(file_path_raw)

    for part in path_obj.parts:
        if part.startswith('s') and part[1:].isdigit():
            return part

    match = re.search(r'_(\d+)(?:\.[^.]+)?$', binary_name)
    if match:
        return f"s{match.group(1).zfill(2)}"

    return "s00"


# --- 3. JSON EXTRACTION ---
def extract_pipeline_json_fields(json_path: Path) -> dict:
    """
    Reads verification_results_pipeline_queries.enriched.json and extracts
    summary fields for the binary-level CSV row.

    Returns a dict with keys:
        n_findings              int — initial_count_findings
        finding_ids             str — "0,1,2"
        in_functions            str — "0:fn_bad,1:goodG2B1,2:goodG2B2"
        verdict_summary         str — "0:OVERFLOW_TRIGGERED,1:OVERFLOW_NOT_TRIGGERED,..."
        verdict_tiers           str — "0:2,1:2,2:2"
        verdict_sources         str — "0:rdi_rsp_derivation,1:rdi_rsp_derivation,..."
        buf_sizes               str — "0:64,1:112,2:112"
        operation_lens          str — "0:100,1:100,2:100"
        overflow_margins        str — "0:36,1:-12,2:-12"
        hs_majority_vote        str — "0:OVERFLOW_NOT_TRIGGERED,1:..." or "0:None,..."
        hs_weighted_vote        str — same
        hs_median_buf_size      str — same
        hs_conservative_minimum str — same
        hs_spread_gated_consensus str — same

    On any error, returns a dict with all fields set to "parse_error".
    """
    all_keys = [
        "n_findings", "finding_ids", "in_functions", "verdict_summary",
        "verdict_tiers", "verdict_sources", "buf_sizes", "operation_lens",
        "overflow_margins", "hs_majority_vote", "hs_weighted_vote",
        "hs_median_buf_size", "hs_conservative_minimum", "hs_spread_gated_consensus",
    ]
    empty = {k: "parse_error" for k in all_keys}

    try:
        with open(json_path, "r") as f:
            data = json.load(f)

        fav = data.get("final_aggregation_verdict", {})
        n_findings = data.get("initial_count_findings", len(fav))

        finding_ids             = []
        in_functions            = []
        verdict_summary         = []
        verdict_tiers           = []
        verdict_sources         = []
        buf_sizes               = []
        operation_lens          = []
        overflow_margins        = []
        hs_majority_vote        = []
        hs_weighted_vote        = []
        hs_median_buf_size      = []
        hs_conservative_minimum = []
        hs_spread_gated_consensus = []

        for idx_str, entry in fav.items():
            verdicts = entry.get("verdicts", {})
            evidence = entry.get("verdict_evidence", {})
            hs       = verdicts.get("heuristic_strategies")  # None for Tier 1/2

            finding_ids.append(idx_str)
            in_functions.append(f"{idx_str}:{entry.get('in_function', 'unknown')}")
            verdict_summary.append(f"{idx_str}:{verdicts.get('final_verdict', 'unknown')}")
            verdict_tiers.append(f"{idx_str}:{verdicts.get('verdict_tier', 'unknown')}")
            verdict_sources.append(f"{idx_str}:{verdicts.get('verdict_source', 'unknown')}")
            buf_sizes.append(f"{idx_str}:{evidence.get('buf_size', 'unknown')}")
            operation_lens.append(f"{idx_str}:{evidence.get('operation_len', 'unknown')}")
            overflow_margins.append(f"{idx_str}:{evidence.get('overflow_margin', 'unknown')}")

            def _hs_verdict(strategy_name: str) -> str:
                if hs is None:
                    return "None"
                return hs.get(strategy_name, {}).get("verdict", "unknown")

            hs_majority_vote.append(f"{idx_str}:{_hs_verdict('majority_vote')}")
            hs_weighted_vote.append(f"{idx_str}:{_hs_verdict('weighted_vote')}")
            hs_median_buf_size.append(f"{idx_str}:{_hs_verdict('median_buf_size')}")
            hs_conservative_minimum.append(f"{idx_str}:{_hs_verdict('conservative_minimum')}")
            hs_spread_gated_consensus.append(f"{idx_str}:{_hs_verdict('spread_gated_consensus')}")

        return {
            "n_findings":               n_findings,
            "finding_ids":              ",".join(finding_ids),
            "in_functions":             ",".join(in_functions),
            "verdict_summary":          ",".join(verdict_summary),
            "verdict_tiers":            ",".join(verdict_tiers),
            "verdict_sources":          ",".join(verdict_sources),
            "buf_sizes":                ",".join(buf_sizes),
            "operation_lens":           ",".join(operation_lens),
            "overflow_margins":         ",".join(overflow_margins),
            "hs_majority_vote":         ",".join(hs_majority_vote),
            "hs_weighted_vote":         ",".join(hs_weighted_vote),
            "hs_median_buf_size":       ",".join(hs_median_buf_size),
            "hs_conservative_minimum":  ",".join(hs_conservative_minimum),
            "hs_spread_gated_consensus": ",".join(hs_spread_gated_consensus),
        }

    except Exception as e:
        empty["n_findings"] = f"parse_error: {e}"
        return empty
    


# --- 4. CORE ---
def run_batch_processing(csv_input, csv_output, base_out, root_path, cleanup_path, run_symexec=False, query_filter=None):
    global stop_requested

    print("\n================ START ================")

    # --- LOAD / RESUME ---
    if os.path.exists(csv_output):
        print(f"[*] Resuming from: {csv_output}")
        df = pd.read_csv(csv_output)
    else:
        print(f"[*] Starting fresh from: {csv_input}")
        df = pd.read_csv(csv_input)

    # Normalize columns
    df.columns = [c.lower() for c in df.columns]

    # Remap paths after the Results folder was moved
    for col in ('binary_path', 'vuln_file'):
        if col in df.columns:
            df[col] = df[col].apply(remap_path)

    print(f"[*] Total rows loaded: {len(df)}")

    # --- FILTER compiled ---
    if 'compilation_status' in df.columns:
        df = df[df['compilation_status'] == 'success'].copy()
        print(f"[*] Rows after compilation filter: {len(df)}")

    # --- INIT columns ---
    for col, default in [
        ('pipeline_success',    False),
        ('pipeline_time_sec',   0.0),
        ('pipeline_error_log',  "N/A"),
        ('pipeline_log_path',   "N/A"),
        ('pipeline_output_dir', "N/A"),
        ('pipeline_json_path',  "N/A"),
        # extraction columns
        ('n_findings',          "N/A"),
        ('finding_ids',         "N/A"),
        ('in_functions',        "N/A"),
        ('verdict_summary',     "N/A"),
        ('verdict_tiers',       "N/A"),
        ('verdict_sources',     "N/A"),
        ('buf_sizes',           "N/A"),
        ('operation_lens',      "N/A"),
        ('overflow_margins',    "N/A"),
        ('hs_majority_vote',         "N/A"),
        ('hs_weighted_vote',         "N/A"),
        ('hs_median_buf_size',       "N/A"),
        ('hs_conservative_minimum',  "N/A"),
        ('hs_spread_gated_consensus',"N/A"),
    ]:
        if col not in df.columns:
            df[col] = default

    # --- SELECT WORK ---
    to_process = df[df['pipeline_success'] == False]
    print(f"[*] Remaining binaries: {len(to_process)}")

    # --- LOOP ---
    for index, row in to_process.iterrows():

        if stop_requested:
            break

        identifier    = str(row['identifier'])
        binary_path   = Path(row['binary_path'])
        cwe_id        = str(row['cwe_id'])
        file_path_raw = str(row['vuln_file'])

        print(f"\n------------------------------")
        print(f"[PROCESS] {identifier}")
        print(f"[PATH]    {binary_path}")

        # --- CHECK BINARY ---
        if not binary_path.exists():
            print("[ERROR] Binary not found")
            df.at[index, 'pipeline_success']    = False
            df.at[index, 'pipeline_error_log']  = "Binary not found"
            df.at[index, 'pipeline_log_path']   = "N/A"
            df.to_csv(csv_output, index=False)
            continue

        # --- VARIANT ---
        variant_folder = get_juliet_variant(file_path_raw, binary_path.name)

        # --- OUTPUT DIR ---
        specific_output_dir = base_out / cwe_id / variant_folder / identifier
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        # --- PATHS ---
        data_dir = specific_output_dir / "data" / binary_path.name
        json_path = data_dir / "intermediate" / "phase4" / "joern_testing" / "llvm2cpg" / RESULTS_JSON_NAME
        log_file_path = data_dir / f"{binary_path.name}_pipeline.log"


        log_file_path.parent.mkdir(parents=True, exist_ok=True)

        # Store stable paths now — before run, regardless of outcome
        df.at[index, 'pipeline_output_dir'] = str(specific_output_dir)
        df.at[index, 'pipeline_json_path']  = str(json_path)
        df.at[index, 'pipeline_log_path']   = str(log_file_path)

        # --- RESUME CHECK ---
        phase4_check = specific_output_dir / "data" / binary_path.name / "intermediate" / "phase4"
        if phase4_check.exists():
            print("[SKIP] Already processed (phase4 exists)")
            df.at[index, 'pipeline_success'] = True

            # Extract JSON if it exists and fields not yet populated
            if df.at[index, 'n_findings'] in ("N/A", 0, "parse_error"):
                if not json_path.exists():
                    matches = list((data_dir / "intermediate" / "phase4" / "joern_testing").glob(f"*/{RESULTS_JSON_NAME}"))
                    if matches:
                        json_path = matches[0]
                if json_path.exists():
                    extracted = extract_pipeline_json_fields(json_path)
                    for k, v in extracted.items():
                        df.at[index, k] = v

            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUN] CWE={cwe_id} | Variant={variant_folder}")
        print(f"[OUT] {specific_output_dir}")
        print(f"[LOG] {log_file_path}")

        start_time    = time.perf_counter()
        success_status = False
        error_msg     = "N/A"

        # --- OPEN LOG AND REDIRECT FDs ---
        log_f       = open(log_file_path, "w", buffering=1)
        save_stdout = os.dup(1)
        save_stderr = os.dup(2)
        os.dup2(log_f.fileno(), 1)
        os.dup2(log_f.fileno(), 2)

        try:
            print("[PIPELINE] START")  # goes to log

            success_status = run_pipeline(
                str(binary_path),
                str(specific_output_dir),
                run_symexec=run_symexec,
                query_filter=query_filter
            )

            print(f"[PIPELINE] END → {success_status}")  # goes to log

            error_msg = "None" if success_status else "Check log file"

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] {e}")  # goes to log

        finally:
            duration = time.perf_counter() - start_time

            print(f"[TIME] {duration:.2f}s")   # goes to log
            print("[SAVE] Progress saved")      # goes to log

            # --- RESTORE STREAMS BEFORE ANY TERMINAL PRINTS ---
            os.dup2(save_stdout, 1)
            os.dup2(save_stderr, 2)
            os.close(save_stdout)
            os.close(save_stderr)
            log_f.close()

            # --- NOW SAFE TO PRINT TO TERMINAL ---
            df.at[index, 'pipeline_success']  = success_status
            df.at[index, 'pipeline_time_sec'] = round(duration, 2)
            df.at[index, 'pipeline_error_log'] = error_msg

            # --- EXTRACT JSON FIELDS IF RUN SUCCEEDED ---
            if success_status:
                if not json_path.exists():
                    matches = list((data_dir / "intermediate" / "phase4" / "joern_testing").glob(f"*/{RESULTS_JSON_NAME}"))
                    if matches:
                        json_path = matches[0]
                if json_path.exists():
                    extracted = extract_pipeline_json_fields(json_path)
                    for k, v in extracted.items():
                        df.at[index, k] = v
                    print(f"[JSON]  {extracted['n_findings']} findings extracted")
                else:
                    print(f"[WARN]  Pipeline succeeded but JSON not found at {json_path}")


            if not success_status and error_msg not in ("None", "N/A", "Check log file"):
                print(f"[ERROR] {error_msg}")

            print(f"[TIME]  {duration:.2f}s")
            print(f"[STATUS] {'OK' if success_status else 'FAILED'}")

            df.to_csv(csv_output, index=False)
            print("[SAVE] Progress saved")

            # --- CLEANUP ---
            try:
                subprocess.run(
                    ["python", cleanup_path, "-y", root_path],
                    capture_output=True,
                    text=True,
                    check=False
                )
            except Exception:
                pass

    print("\n================ DONE ================")


# --- MAIN ---
if __name__ == "__main__":
    PROJECT_ROOT  = "/home/marcos/Projects/Neuro-Symbolic-Verification"
    DELETE_PYCACHE = "/home/marcos/Projects/delete_pycache.py"

    BASE_RESULTS  = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/NIST_results/ID_116/CWE-121")

    # Input CSV path
    CSV_INPUT  = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results/NIST_analysis/2_compiled_dataset_cwe_121.csv"
    
    # Output CSV path
    CSV_OUTPUT = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results/NIST_analysis/3_analysis_results_cwe_121.csv"

    # Enable symbolic execution (True/False)
    enable_symexec = True

    query_filter = [
        "cwe_119_120_121_125_126_787_buffer_overflow_taint",
        "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker",
    ]

    run_batch_processing(
        csv_input=CSV_INPUT,
        csv_output=CSV_OUTPUT,
        base_out=BASE_RESULTS,
        root_path=PROJECT_ROOT,
        cleanup_path=DELETE_PYCACHE,
        run_symexec=enable_symexec,
        query_filter=query_filter
    )