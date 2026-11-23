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

RESULTS_JSON_NAME = "verification_results_pipeline_queries.enriched.json"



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


def process_one_row(row_dict, base_out_str, run_symexec, query_filter=None):
    project_root = "/home/marcos/Projects/Neuro-Symbolic-Verification"
    if project_root not in sys.path:
        sys.path.append(project_root)
    from core.orchestrator import main as run_pipeline

    base_out = Path(base_out_str)
    index = row_dict['_index']
    identifier = Path(str(row_dict['file_name'])).stem   # e.g. "gemma7b-6536"
    binary_path = Path(row_dict['binary_path'])
    cwe_id = str(row_dict['cwe_id'])

    result = {'_index': index}

    if not binary_path.exists():
        result.update({
            'pipeline_success': False,
            'pipeline_error_log': "Binary not found",
            'pipeline_log_path': "N/A",
        })
        return result

    specific_output_dir = base_out / cwe_id / identifier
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
        print(f"[PIPELINE] START {identifier}")
        success_status = run_pipeline(
            str(binary_path),
            str(specific_output_dir),
            run_symexec=run_symexec,
            query_filter=query_filter,   # <-- restricts Phase 2 Joern queries, e.g. ["cwe_190", "cwe_476"]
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


def run_batch_processing_parallel(csv_input, csv_output, base_out, run_symexec=False,
                                   n_workers=None, checkpoint_every=5, query_filter=None):
    print(f"[*] Starting fresh from: {csv_input}")
    df = pd.read_csv(csv_input)
    df.columns = [c.lower() for c in df.columns]
    print(f"[*] Total rows loaded: {len(df)}")

    if 'compilation_status' in df.columns:
        df = df[df['compilation_status'] == 'success'].copy()
        print(f"[*] Rows after compilation filter: {len(df)}")

    for col, default in [
        ('pipeline_success', False), ('pipeline_time_sec', 0.0),
        ('pipeline_error_log', "N/A"), ('pipeline_log_path', "N/A"),
        ('pipeline_output_dir', "N/A"), ('pipeline_json_path', "N/A"),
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
    print(f"[*] Query filter: {query_filter if query_filter else 'ALL (unfiltered)'}")

    n_workers = n_workers or max(1, mp.cpu_count() // 2)
    print(f"[*] Using {n_workers} parallel workers")

    worker_fn = partial(process_one_row, base_out_str=str(base_out),
                         run_symexec=run_symexec, query_filter=query_filter)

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
    BASE_RESULTS = Path("/home/marcos/Projects/Results/FormAI_results/our_pipeline/CWEs_190_476")
    CSV_INPUT = "/home/marcos/Projects/Results/FormAI_analysis/2_compiled_df_cwe_190_476.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/FormAI_analysis/3_analysis_results_cwes_190_476.csv"

    enable_symexec = False
    N_WORKERS = 4
    QUERY_FILTER = ["cwe_190", "cwe_476"]

    run_batch_processing_parallel(
        csv_input=CSV_INPUT,
        csv_output=CSV_OUTPUT,
        base_out=BASE_RESULTS,
        run_symexec=enable_symexec,
        n_workers=N_WORKERS,
        checkpoint_every=5,
        query_filter=QUERY_FILTER,
    )