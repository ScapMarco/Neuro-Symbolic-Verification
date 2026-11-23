import pandas as pd
import os
import sys
import time
import signal
import subprocess
import json
import argparse
from pathlib import Path

# --- 1. IMPORT & PATH SETUP ---
PROJECT_ROOT = "/home/marcos/Projects/Neuro-Symbolic-Verification"
if PROJECT_ROOT not in sys.path:
    sys.path.append(PROJECT_ROOT)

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

GEN_ROOT = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases")

# Dataset: CWE-121 (argv-driven stack buffer overflow)
DATASET_ROOT = GEN_ROOT / "output_121_argv"
COMPILED_DIR = DATASET_ROOT / "compiled"
SOURCE_DIR = DATASET_ROOT / "source"

# Results: results_121_argv/our_pipeline/CWE-121/<identifier>
RESULTS_ROOT = GEN_ROOT / "results_121_argv"
TOOL_NAME = "our_pipeline"

DELETE_PYCACHE = "/home/marcos/Projects/delete_pycache.py"

CWES = ["CWE-121"]

QUERY_FILTER = [
    "cwe_119_120_121_125_126_787_buffer_overflow_taint",
    "cwe_119_120_121_125_126_787_buffer_overflow_taint_fast_checker",
]
ENABLE_SYMEXEC = True

HS_STRATEGIES = [
    "majority_vote", "weighted_vote", "median_buf_size",
    "conservative_minimum", "spread_gated_consensus",
]

EXTRACTION_COLUMNS = [
    "n_findings", "finding_ids", "in_functions", "verdict_summary",
    "verdict_tiers", "verdict_sources", "buf_sizes", "operation_lens",
    "overflow_margins",
] + [f"hs_{s}" for s in HS_STRATEGIES]


# --- 2. DATASET DISCOVERY ---
def is_elf(p: Path) -> bool:
    try:
        with open(p, "rb") as f:
            return f.read(4) == b"\x7fELF"
    except Exception:
        return False


def resolve_binary(entry: Path):
    """Entry may be the binary itself or a folder containing it."""
    if entry.is_file():
        return entry
    if entry.is_dir():
        files = [p for p in entry.rglob("*") if p.is_file() and is_elf(p)]
        if not files:
            return None
        for p in files:
            if p.name == entry.name or p.stem == entry.name:
                return p
        return sorted(files)[0]
    return None


def find_source(cwe_id: str, identifier: str) -> str:
    src_cwe = SOURCE_DIR / cwe_id
    if not src_cwe.exists():
        return "N/A"
    matches = sorted(src_cwe.rglob(f"{identifier}*"))
    return str(matches[0]) if matches else "N/A"


def build_manifest(cwe_id: str) -> pd.DataFrame:
    rows = []
    cwe_dir = COMPILED_DIR / cwe_id
    if not cwe_dir.exists():
        print(f"[ERROR] Compiled dir not found: {cwe_dir}")
        return pd.DataFrame(columns=["identifier", "cwe_id", "binary_path", "source_path"])
    for entry in sorted(cwe_dir.iterdir()):
        if entry.name.startswith("."):
            continue
        binary = resolve_binary(entry)
        rows.append({
            "identifier": entry.name,
            "cwe_id": cwe_id,
            "binary_path": str(binary) if binary else "N/A",
            "source_path": find_source(cwe_id, entry.name),
        })
    return pd.DataFrame(rows)


# --- 3. JSON EXTRACTION ---
def extract_pipeline_json_fields(json_path: Path) -> dict:
    empty = {k: "parse_error" for k in EXTRACTION_COLUMNS}
    try:
        with open(json_path, "r") as f:
            data = json.load(f)

        fav = data.get("final_aggregation_verdict", {})
        n_findings = data.get("initial_count_findings", len(fav))

        out = {k: [] for k in EXTRACTION_COLUMNS if k != "n_findings"}

        for idx, entry in fav.items():
            verdicts = entry.get("verdicts", {})
            evidence = entry.get("verdict_evidence", {})
            hs = verdicts.get("heuristic_strategies")  # None for Tier 1/2

            out["finding_ids"].append(idx)
            out["in_functions"].append(f"{idx}:{entry.get('in_function', 'unknown')}")
            out["verdict_summary"].append(f"{idx}:{verdicts.get('final_verdict', 'unknown')}")
            out["verdict_tiers"].append(f"{idx}:{verdicts.get('verdict_tier', 'unknown')}")
            out["verdict_sources"].append(f"{idx}:{verdicts.get('verdict_source', 'unknown')}")
            out["buf_sizes"].append(f"{idx}:{evidence.get('buf_size', 'unknown')}")
            out["operation_lens"].append(f"{idx}:{evidence.get('operation_len', 'unknown')}")
            out["overflow_margins"].append(f"{idx}:{evidence.get('overflow_margin', 'unknown')}")

            for s in HS_STRATEGIES:
                v = "None" if hs is None else hs.get(s, {}).get("verdict", "unknown")
                out[f"hs_{s}"].append(f"{idx}:{v}")

        result = {"n_findings": n_findings}
        result.update({k: ",".join(v) for k, v in out.items()})
        return result

    except Exception as e:
        empty["n_findings"] = f"parse_error: {e}"
        return empty


def locate_json(data_dir: Path, json_path: Path) -> Path:
    if json_path.exists():
        return json_path
    base = data_dir / "intermediate" / "phase4" / "joern_testing"
    if base.exists():
        matches = sorted(base.glob("*/verification_results_*.enriched.json"))
        if matches:
            if len(matches) > 1:
                print(f"[WARN]  {len(matches)} result JSONs found, using {matches[0].name}")
            return matches[0]
    return json_path


# --- 4. CORE (one CWE) ---
def run_cwe(cwe_id: str, limit=None):
    global stop_requested

    print(f"\n================ START {cwe_id} ================")

    cwe_out_dir = RESULTS_ROOT / TOOL_NAME / cwe_id
    cwe_out_dir.mkdir(parents=True, exist_ok=True)
    csv_output = cwe_out_dir / f"analysis_results_{cwe_id.lower().replace('-', '_')}.csv"

    # --- LOAD / RESUME ---
    manifest = build_manifest(cwe_id)
    if csv_output.exists():
        print(f"[*] Resuming from: {csv_output}")
        df = pd.read_csv(csv_output)
        new = manifest[~manifest["identifier"].isin(df["identifier"])]
        if len(new):
            print(f"[*] Adding {len(new)} new binaries to the CSV")
            df = pd.concat([df, new], ignore_index=True)
    else:
        print(f"[*] Starting fresh, {len(manifest)} binaries found")
        df = manifest

    # --- INIT columns ---
    defaults = [
        ("pipeline_success", False),
        ("pipeline_time_sec", 0.0),
        ("pipeline_error_log", "N/A"),
        ("pipeline_log_path", "N/A"),
        ("pipeline_output_dir", "N/A"),
        ("pipeline_json_path", "N/A"),
    ] + [(c, "N/A") for c in EXTRACTION_COLUMNS]
    for col, default in defaults:
        if col not in df.columns:
            df[col] = default
    for col in ["pipeline_error_log", "pipeline_log_path", "pipeline_output_dir",
                "pipeline_json_path"] + EXTRACTION_COLUMNS:
        df[col] = df[col].astype(object)

    df.to_csv(csv_output, index=False)

    # --- SELECT WORK ---
    to_process = df[df["pipeline_success"] != True]
    if limit:
        to_process = to_process.head(limit)
    print(f"[*] Remaining binaries: {len(to_process)}")

    # --- LOOP ---
    for index, row in to_process.iterrows():
        if stop_requested:
            break

        identifier = str(row["identifier"])
        binary_path = Path(str(row["binary_path"]))

        print("\n------------------------------")
        print(f"[PROCESS] {identifier}")
        print(f"[PATH]    {binary_path}")

        # --- CHECK BINARY ---
        if str(row["binary_path"]) == "N/A" or not binary_path.is_file():
            print("[ERROR] Binary not found")
            df.at[index, "pipeline_success"] = False
            df.at[index, "pipeline_error_log"] = "Binary not found"
            df.to_csv(csv_output, index=False)
            continue

        # --- OUTPUT DIR: results_121_argv/<tool>/<CWE>/<identifier> ---
        specific_output_dir = cwe_out_dir / identifier
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        # --- PATHS ---
        data_dir = specific_output_dir / "data" / binary_path.name
        json_path = data_dir / "intermediate" / "phase4" / "joern_testing" / "llvm2cpg" / RESULTS_JSON_NAME
        log_file_path = data_dir / f"{binary_path.name}_pipeline.log"
        log_file_path.parent.mkdir(parents=True, exist_ok=True)

        df.at[index, "pipeline_output_dir"] = str(specific_output_dir)
        df.at[index, "pipeline_json_path"] = str(json_path)
        df.at[index, "pipeline_log_path"] = str(log_file_path)

        # --- RESUME CHECK ---
        phase4_check = data_dir / "intermediate" / "phase4"
        if phase4_check.exists():
            print("[SKIP] Already processed (phase4 exists)")
            df.at[index, "pipeline_success"] = True

            if df.at[index, "n_findings"] in ("N/A", 0, "parse_error"):
                json_path = locate_json(data_dir, json_path)
                if json_path.exists():
                    for k, v in extract_pipeline_json_fields(json_path).items():
                        df.at[index, k] = v

            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUN] CWE={cwe_id}")
        print(f"[OUT] {specific_output_dir}")
        print(f"[LOG] {log_file_path}")

        start_time = time.perf_counter()
        success_status = False
        error_msg = "N/A"

        # --- OPEN LOG AND REDIRECT FDs ---
        log_f = open(log_file_path, "w", buffering=1)
        save_stdout = os.dup(1)
        save_stderr = os.dup(2)
        os.dup2(log_f.fileno(), 1)
        os.dup2(log_f.fileno(), 2)

        try:
            print("[PIPELINE] START")
            success_status = run_pipeline(
                str(binary_path),
                str(specific_output_dir),
                run_symexec=ENABLE_SYMEXEC,
                query_filter=QUERY_FILTER,
            )
            print(f"[PIPELINE] END -> {success_status}")
            error_msg = "None" if success_status else "Check log file"

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] {e}")

        finally:
            duration = time.perf_counter() - start_time
            print(f"[TIME] {duration:.2f}s")

            # --- RESTORE STREAMS BEFORE ANY TERMINAL PRINTS ---
            os.dup2(save_stdout, 1)
            os.dup2(save_stderr, 2)
            os.close(save_stdout)
            os.close(save_stderr)
            log_f.close()

            df.at[index, "pipeline_success"] = bool(success_status)
            df.at[index, "pipeline_time_sec"] = round(duration, 2)
            df.at[index, "pipeline_error_log"] = error_msg

            if success_status:
                json_path = locate_json(data_dir, json_path)
                if json_path.exists():
                    extracted = extract_pipeline_json_fields(json_path)
                    for k, v in extracted.items():
                        df.at[index, k] = v
                    df.at[index, "pipeline_json_path"] = str(json_path)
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
                    ["python", DELETE_PYCACHE, "-y", PROJECT_ROOT],
                    capture_output=True, text=True, check=False,
                )
            except Exception:
                pass

    print(f"\n================ DONE {cwe_id} ================")


# --- MAIN ---
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--cwes", nargs="+", default=CWES, help="CWEs to run, e.g. CWE-121")
    parser.add_argument("--limit", type=int, default=None, help="Max binaries per CWE (for testing)")
    args = parser.parse_args()

    for cwe in args.cwes:
        if stop_requested:
            break
        run_cwe(cwe, limit=args.limit)