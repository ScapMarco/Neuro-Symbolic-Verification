import pandas as pd
import os
import sys
import time
import re
import json
import multiprocessing as mp
from pathlib import Path
from functools import partial

# --- 1. IMPORT & PATH SETUP ---
project_root_initial = "/home/marcos/Projects/Neuro-Symbolic-Verification"
if project_root_initial not in sys.path:
    sys.path.append(project_root_initial)

# Base directory that binary_path / source_path in the CSV are relative to
DATASET_ROOT = "/home/marcos/Projects/Results/generation_test_cases"

RESULTS_JSON_NAME = "verification_results_pipeline_queries.enriched.json"

# --- CWE NUMBER -> JOERN QUERY STEM(S) MAPPING ---
CWE_TO_QUERY_STEMS = {
    "78":  ["cwe_78"],
    "119": ["cwe_119_120_121_125_126_787_buffer_overflow_taint",
            "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker"],
    "120": ["cwe_119_120_121_125_126_787_buffer_overflow_taint",
            "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker"],
    "121": ["cwe_119_120_121_125_126_787_buffer_overflow_taint",
            "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker"],
    "125": ["cwe_119_120_121_125_126_787_buffer_overflow_taint",
            "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker"],
    "126": ["cwe_119_120_121_125_126_787_buffer_overflow_taint",
            "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker"],
    "787": ["cwe_119_120_121_125_126_787_buffer_overflow_taint",
            "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker"],
    "134": ["cwe_134"],
    "190": ["cwe_190"],
    "22":  ["cwe_22"],
    "243": ["cwe_243"],
    "250": ["cwe_250"],
    "252": ["cwe_252"],
    "327": ["cwe_327"],
    "332": ["cwe_332"],
    "337": ["cwe_337"],
    "338": ["cwe_338"],
    "367": ["cwe_367"],
    "377": ["cwe_377"],
    "400": ["cwe_400"],
    "415": ["cwe_415"],
    "416": ["cwe_416"],
    "426": ["cwe_426"],
    "467": ["cwe_467"],
    "476": ["cwe_476"],
    "560": ["cwe_560"],
    "676": ["cwe_676"],
    "732": ["cwe_732"],
    "785": ["cwe_785"],
    "789": ["cwe_789"],
    "829": ["cwe_829"],
}


def get_query_filter_for_cwe(cwe_id_raw):
    """
    Given a cwe value like 'CWE-190' or 'CWE-415-416' or '190',
    return the list of joern query stems to run for that row.
    Handles multi-CWE ids by unioning the stems for each number found,
    and de-duplicates while preserving order.

    The current dataset only has single-CWE values (e.g. 'CWE-22'), but
    this stays general (kept as a safety net) in case multi-CWE ids show
    up later, same as the original Juliet-based script.
    """
    numbers = re.findall(r'\d+', str(cwe_id_raw))

    stems = []
    for num in numbers:
        for stem in CWE_TO_QUERY_STEMS.get(num, []):
            if stem not in stems:
                stems.append(stem)

    if not stems:
        print(f"[WARN] No query mapping found for cwe='{cwe_id_raw}'. Falling back to all queries (None).")
        return None

    return stems


def extract_pipeline_json_fields(json_path: Path) -> dict:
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

        finding_ids, in_functions = [], []
        verdict_summary, verdict_tiers, verdict_sources = [], [], []
        buf_sizes, operation_lens, overflow_margins = [], [], []
        hs_majority_vote, hs_weighted_vote = [], []
        hs_median_buf_size, hs_conservative_minimum, hs_spread_gated_consensus = [], [], []

        for idx_str, entry in fav.items():
            verdicts = entry.get("verdicts", {})
            evidence = entry.get("verdict_evidence", {})
            hs = verdicts.get("heuristic_strategies")

            finding_ids.append(idx_str)
            in_functions.append(f"{idx_str}:{entry.get('in_function', 'unknown')}")
            verdict_summary.append(f"{idx_str}:{verdicts.get('final_verdict', 'unknown')}")
            verdict_tiers.append(f"{idx_str}:{verdicts.get('verdict_tier', 'unknown')}")
            verdict_sources.append(f"{idx_str}:{verdicts.get('verdict_source', 'unknown')}")
            buf_sizes.append(f"{idx_str}:{evidence.get('buf_size', 'unknown')}")
            operation_lens.append(f"{idx_str}:{evidence.get('operation_len', 'unknown')}")
            overflow_margins.append(f"{idx_str}:{evidence.get('overflow_margin', 'unknown')}")

            def _hs_verdict(strategy_name):
                if hs is None:
                    return "None"
                return hs.get(strategy_name, {}).get("verdict", "unknown")

            hs_majority_vote.append(f"{idx_str}:{_hs_verdict('majority_vote')}")
            hs_weighted_vote.append(f"{idx_str}:{_hs_verdict('weighted_vote')}")
            hs_median_buf_size.append(f"{idx_str}:{_hs_verdict('median_buf_size')}")
            hs_conservative_minimum.append(f"{idx_str}:{_hs_verdict('conservative_minimum')}")
            hs_spread_gated_consensus.append(f"{idx_str}:{_hs_verdict('spread_gated_consensus')}")

        return {
            "n_findings": n_findings,
            "finding_ids": ",".join(finding_ids),
            "in_functions": ",".join(in_functions),
            "verdict_summary": ",".join(verdict_summary),
            "verdict_tiers": ",".join(verdict_tiers),
            "verdict_sources": ",".join(verdict_sources),
            "buf_sizes": ",".join(buf_sizes),
            "operation_lens": ",".join(operation_lens),
            "overflow_margins": ",".join(overflow_margins),
            "hs_majority_vote": ",".join(hs_majority_vote),
            "hs_weighted_vote": ",".join(hs_weighted_vote),
            "hs_median_buf_size": ",".join(hs_median_buf_size),
            "hs_conservative_minimum": ",".join(hs_conservative_minimum),
            "hs_spread_gated_consensus": ",".join(hs_spread_gated_consensus),
        }
    except Exception as e:
        empty["n_findings"] = f"parse_error: {e}"
        return empty


def process_one_row(row_dict, base_out_str, dataset_root_str, run_symexec):
    project_root = "/home/marcos/Projects/Neuro-Symbolic-Verification"
    if project_root not in sys.path:
        sys.path.append(project_root)
    from core.orchestrator import main as run_pipeline

    base_out = Path(base_out_str)
    dataset_root = Path(dataset_root_str)

    index = row_dict['_index']
    sample_id = str(row_dict['sample_id'])
    cwe_id = str(row_dict['cwe'])  # e.g. "CWE-22"

    # binary_path in the CSV is relative to dataset_root,
    # e.g. "output/compiled/CWE-22/CWE-22_00001"
    binary_path = dataset_root / str(row_dict['binary_path'])

    result = {'_index': index}

    # --- Derive query filter for THIS row's CWE ---
    query_filter = get_query_filter_for_cwe(cwe_id)
    result['pipeline_query_filter'] = ",".join(query_filter) if query_filter else "ALL"

    if not binary_path.exists():
        result.update({
            'pipeline_success': False,
            'pipeline_error_log': "Binary not found",
            'pipeline_log_path': "N/A",
        })
        return result

    # Results laid out as: results_root/<CWE>/<sample_id>/
    specific_output_dir = base_out / cwe_id / sample_id
    specific_output_dir.mkdir(parents=True, exist_ok=True)

    data_dir = specific_output_dir / "data" / binary_path.name
    json_path = data_dir / "intermediate" / "phase4" / "joern_testing" / "llvm2cpg" / RESULTS_JSON_NAME
    log_file_path = data_dir / f"{binary_path.name}_pipeline.log"
    log_file_path.parent.mkdir(parents=True, exist_ok=True)

    result['pipeline_output_dir'] = str(specific_output_dir)
    result['pipeline_json_path'] = str(json_path)
    result['pipeline_log_path'] = str(log_file_path)

    start_time = time.perf_counter()
    success_status = False
    error_msg = "N/A"

    log_f = open(log_file_path, "w", buffering=1)
    save_stdout = os.dup(1)
    save_stderr = os.dup(2)
    os.dup2(log_f.fileno(), 1)
    os.dup2(log_f.fileno(), 2)

    try:
        print(f"[PIPELINE] START {sample_id}")
        print(f"[CWE]     {cwe_id}")
        print(f"[QUERIES] {query_filter}")
        success_status = run_pipeline(
            str(binary_path),
            str(specific_output_dir),
            run_symexec=run_symexec,
            query_filter=query_filter,  # per-CWE filtered queries
        )
        print(f"[PIPELINE] END -> {success_status}")
        error_msg = "None" if success_status else "Check log file"
    except Exception as e:
        error_msg = str(e)
        print(f"[EXCEPTION] {e}")
    finally:
        duration = time.perf_counter() - start_time
        print(f"[TIME] {duration:.2f}s")

        os.dup2(save_stdout, 1)
        os.dup2(save_stderr, 2)
        os.close(save_stdout)
        os.close(save_stderr)
        log_f.close()

        result['pipeline_success'] = success_status
        result['pipeline_time_sec'] = round(duration, 2)
        result['pipeline_error_log'] = error_msg

        if success_status:
            jp = json_path
            if not jp.exists():
                matches = list((data_dir / "intermediate" / "phase4" / "joern_testing").glob(f"*/{RESULTS_JSON_NAME}"))
                if matches:
                    jp = matches[0]
            if jp.exists():
                result.update(extract_pipeline_json_fields(jp))

        try:
            import subprocess
            subprocess.run(
                ["python", "/home/marcos/Projects/delete_pycache.py", "-y",
                 "/home/marcos/Projects/Neuro-Symbolic-Verification"],
                capture_output=True, text=True, check=False
            )
        except Exception:
            pass

    return result


def run_batch_processing_parallel(csv_input, csv_output, base_out, dataset_root,
                                   run_symexec=False, n_workers=None, checkpoint_every=5):
    print(f"[*] Starting fresh from: {csv_input}")
    df = pd.read_csv(csv_input)
    df.columns = [c.lower() for c in df.columns]
    print(f"[*] Total rows loaded: {len(df)}")

    # --- Filter out discarded rows (no binary_path) before processing ---
    bp_valid = df['binary_path'].notna() & (df['binary_path'].astype(str).str.strip() != "")
    n_discarded = (~bp_valid).sum()
    df = df[bp_valid].copy()
    print(f"[*] Dropped {n_discarded} discarded rows (no binary_path).")
    print(f"[*] Rows remaining after filter: {len(df)}")

    for col, default in [
        ('pipeline_success', False), ('pipeline_time_sec', 0.0),
        ('pipeline_error_log', "N/A"), ('pipeline_log_path', "N/A"),
        ('pipeline_output_dir', "N/A"), ('pipeline_json_path', "N/A"),
        ('pipeline_query_filter', "N/A"),
        ('n_findings', "N/A"), ('finding_ids', "N/A"), ('in_functions', "N/A"),
        ('verdict_summary', "N/A"), ('verdict_tiers', "N/A"), ('verdict_sources', "N/A"),
        ('buf_sizes', "N/A"), ('operation_lens', "N/A"), ('overflow_margins', "N/A"),
        ('hs_majority_vote', "N/A"), ('hs_weighted_vote', "N/A"),
        ('hs_median_buf_size', "N/A"), ('hs_conservative_minimum', "N/A"),
        ('hs_spread_gated_consensus', "N/A"),
    ]:
        df[col] = default

    df['_index'] = df.index
    rows = df.to_dict('records')
    print(f"[*] Rows to process: {len(rows)}")

    n_workers = n_workers or max(1, mp.cpu_count() // 2)
    print(f"[*] Using {n_workers} parallel workers")

    worker_fn = partial(
        process_one_row,
        base_out_str=str(base_out),
        dataset_root_str=str(dataset_root),
        run_symexec=run_symexec,
    )

    completed = 0
    with mp.Pool(n_workers) as pool:
        for result in pool.imap_unordered(worker_fn, rows):
            idx = result.pop('_index')
            for k, v in result.items():
                df.at[idx, k] = v
            completed += 1
            print(f"[{completed}/{len(rows)}] row {idx} -> "
                  f"{'OK' if result.get('pipeline_success') else 'FAILED'}")

            if completed % checkpoint_every == 0:
                df.to_csv(csv_output, index=False)
                print(f"[SAVE] Checkpoint at {completed}/{len(rows)}")

    df.to_csv(csv_output, index=False)
    print("\n================ DONE ================")
    return df


if __name__ == "__main__":
    BASE_RESULTS = Path("/home/marcos/Projects/Results/generation_test_cases/results/our_pipeline")
    DATASET_ROOT = Path("/home/marcos/Projects/Results/generation_test_cases")
    CSV_INPUT = "/home/marcos/Projects/Results/generation_test_cases/output/run_log.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/generation_test_cases/output/3_analysis_results_remaining_cwes.csv"

    enable_symexec = False
    N_WORKERS = 8

    run_batch_processing_parallel(
        csv_input=CSV_INPUT,
        csv_output=CSV_OUTPUT,
        base_out=BASE_RESULTS,
        dataset_root=DATASET_ROOT,
        run_symexec=enable_symexec,
        n_workers=N_WORKERS,
        checkpoint_every=5,
    )