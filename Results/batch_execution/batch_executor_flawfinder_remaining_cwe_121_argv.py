import re
import sys
import time
import signal
import argparse
import subprocess
from pathlib import Path

import pandas as pd

# -----------------------
# Graceful stop flag
# -----------------------
stop_requested = False


def handle_interrupt(signum, frame):
    global stop_requested
    sys.__stderr__.write("\n[!] Stop request received. Finishing current file and saving...\n")
    stop_requested = True


signal.signal(signal.SIGINT, handle_interrupt)

# -----------------------
# Configuration
# -----------------------
GEN_ROOT = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases")

# Dataset: CWE-121 (argv-driven stack buffer overflow), flat folder of .c files
DATASET_ROOT = GEN_ROOT / "output_121_argv"
SOURCE_DIR = DATASET_ROOT / "source"

# Results: results_121_argv/flawfinder/CWE-121/<identifier>/
RESULTS_ROOT = GEN_ROOT / "results_121_argv"
TOOL_NAME = "flawfinder"

CWES = ["CWE-121"]

DOCKER_IMAGE = "flawfinder:2.0.20"
SRC_EXTS = {".c", ".cc", ".cpp"}

PREPROC_TIMEOUT_SEC = 60
FLAWFINDER_TIMEOUT_SEC = 600

# True: abort at the first error. False: record the error and continue.
FAIL_FAST = False


class PipelineError(Exception):
    """Raised on the first error when FAIL_FAST is enabled."""


# -----------------------
# Dataset discovery
# -----------------------
def resolve_source(entry: Path):
    """Entry may be a source file or a folder containing one."""
    if entry.is_file():
        return entry if entry.suffix in SRC_EXTS else None
    if entry.is_dir():
        files = sorted(p for p in entry.rglob("*") if p.is_file() and p.suffix in SRC_EXTS)
        if not files:
            return None
        for p in files:
            if p.stem == entry.name:
                return p
        if len(files) > 1:
            print(f"[WARN] {entry.name}: {len(files)} source files found, using {files[0].name}")
        return files[0]
    return None


def build_manifest(cwe_id: str) -> pd.DataFrame:
    rows = []
    src_dir = SOURCE_DIR / cwe_id
    if not src_dir.exists():
        print(f"[ERROR] Source dir not found: {src_dir}")
        return pd.DataFrame(columns=["identifier", "cwe_id", "source_path"])
    for entry in sorted(src_dir.iterdir()):
        if entry.name.startswith("."):
            continue
        src = resolve_source(entry)
        if src is None:
            continue  # not a source entry (e.g. stray json/txt)
        identifier = entry.stem if entry.is_file() else entry.name
        rows.append({
            "identifier": identifier,
            "cwe_id": cwe_id,
            "source_path": str(src),
        })
    return pd.DataFrame(rows)


# -----------------------
# Strip system-header content after preprocessing
# -----------------------
LM_HEADER = re.compile(r'^#\s+(\d+)\s+"([^"]*)"(.*)$')


def strip_system_header_regions(expanded_text: str, own_src_path: str) -> str:
    """
    Blank out every line of gcc -E output that does not belong to the original
    source file (system/library headers), keeping line numbers and all #line
    markers so flawfinder line numbers still map to the original file.
    """
    own_name = Path(own_src_path).name
    out = []
    current_is_own_file = True  # gcc -E starts in the original file
    for line in expanded_text.split("\n"):
        m = LM_HEADER.match(line)
        if m:
            current_is_own_file = Path(m.group(2)).name == own_name
            out.append(line)
            continue
        out.append(line if current_is_own_file else "")
    return "\n".join(out)


def preprocess_file(src: Path, dst: Path):
    """gcc -E (linemarkers kept) + header-noise stripping. Returns (ok, error_msg)."""
    dst.parent.mkdir(parents=True, exist_ok=True)
    tmp = dst.with_suffix(dst.suffix + ".full_expanded.tmp")
    cmd = ["gcc", "-E", str(src), "-o", str(tmp)]
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=PREPROC_TIMEOUT_SEC)
    except subprocess.TimeoutExpired:
        return False, f"{src}: timeout after {PREPROC_TIMEOUT_SEC}s"

    if result.returncode != 0:
        return False, f"{src}: {result.stderr.strip()[:1000]}"

    expanded_text = tmp.read_text(errors="replace")
    dst.write_text(strip_system_header_regions(expanded_text, str(src)))
    tmp.unlink(missing_ok=True)
    return True, "None"


# -----------------------
# flawfinder execution
# -----------------------
def run_flawfinder_on_file(pre_file: Path):
    """Runs flawfinder (docker) on one preprocessed file. Returns (stdout, stderr, cmd, returncode)."""
    cmd = [
        "docker", "run", "--rm",
        "-v", f"{pre_file.parent.resolve()}:/src:ro",
        DOCKER_IMAGE,
        "--csv", "--minlevel=1", f"/src/{pre_file.name}",
    ]
    result = subprocess.run(cmd, capture_output=True, text=True, timeout=FLAWFINDER_TIMEOUT_SEC)
    return result.stdout, result.stderr, cmd, result.returncode


def record_error(df, index, csv_output, col, message):
    print(f"[ERROR] {message}")
    df.at[index, col] = message
    df.at[index, "flawfinder_success"] = False
    df.to_csv(csv_output, index=False)
    if FAIL_FAST:
        raise PipelineError(message)


# -----------------------
# Core (one CWE)
# -----------------------
def run_cwe(cwe_id: str, limit=None):
    print(f"\n================ START {cwe_id} ================")

    cwe_out_dir = RESULTS_ROOT / TOOL_NAME / cwe_id
    cwe_out_dir.mkdir(parents=True, exist_ok=True)
    csv_output = cwe_out_dir / f"flawfinder_results_{cwe_id.lower().replace('-', '_')}.csv"

    # --- LOAD / RESUME ---
    manifest = build_manifest(cwe_id)
    if csv_output.exists():
        print(f"[*] Resuming from: {csv_output}")
        df = pd.read_csv(csv_output)
        new = manifest[~manifest["identifier"].isin(df["identifier"])]
        if len(new):
            print(f"[*] Adding {len(new)} new sources to the CSV")
            df = pd.concat([df, new], ignore_index=True)
    else:
        print(f"[*] Starting fresh, {len(manifest)} source files found")
        df = manifest

    assert df["identifier"].astype(str).is_unique, "identifier is not unique: folder names would collide"

    defaults = [
        ("preprocess_success", False),
        ("preprocess_time_sec", 0.0),
        ("preprocess_error_log", "N/A"),
        ("preprocessed_dir", "N/A"),
        ("preprocessed_file", "N/A"),
        ("flawfinder_success", False),
        ("flawfinder_time_sec", 0.0),
        ("flawfinder_error_log", "N/A"),
        ("flawfinder_output_path", "N/A"),
        ("flawfinder_log_path", "N/A"),
        ("flawfinder_raw_output", "N/A"),
    ]
    for col, default in defaults:
        if col not in df.columns:
            df[col] = default
    for col in ["preprocess_error_log", "preprocessed_dir", "preprocessed_file",
                "flawfinder_error_log", "flawfinder_output_path", "flawfinder_log_path",
                "flawfinder_raw_output"]:
        df[col] = df[col].astype(object)

    df.to_csv(csv_output, index=False)

    to_process = df[df["flawfinder_success"] != True]
    if limit:
        to_process = to_process.head(limit)
    print(f"[*] Remaining files: {len(to_process)}")

    for index, row in to_process.iterrows():
        if stop_requested:
            break

        identifier = str(row["identifier"])
        source_file = Path(str(row["source_path"]))

        print("\n------------------------------")
        print(f"[PROCESS] {identifier}")
        print(f"[PATH]    {source_file}")

        if not source_file.is_file():
            record_error(df, index, csv_output, "flawfinder_error_log",
                         f"Source file not found at: {source_file}")
            continue

        # results_121_argv/flawfinder/<CWE>/<identifier>/
        sample_dir = cwe_out_dir / identifier
        pre_file = sample_dir / source_file.name
        output_file = sample_dir / f"{identifier}_flawfinder.csv"
        log_file = sample_dir / f"{identifier}_flawfinder.log"

        df.at[index, "preprocessed_dir"] = str(sample_dir)
        df.at[index, "preprocessed_file"] = str(pre_file)
        df.at[index, "flawfinder_output_path"] = str(output_file)
        df.at[index, "flawfinder_log_path"] = str(log_file)

        # ---- Step 1: preprocess ----
        t0 = time.perf_counter()
        try:
            pre_ok, pre_err = preprocess_file(source_file, pre_file)
        except Exception as e:
            pre_ok, pre_err = False, f"exception: {e}"
        pre_duration = time.perf_counter() - t0

        df.at[index, "preprocess_success"] = pre_ok
        df.at[index, "preprocess_time_sec"] = round(pre_duration, 2)
        df.at[index, "preprocess_error_log"] = pre_err
        print(f"[PREPROC] {'OK' if pre_ok else 'FAILED'} ({pre_duration:.2f}s)")

        if not pre_ok:
            record_error(df, index, csv_output, "preprocess_error_log",
                         f"PREPROCESSING FAILED: {pre_err}")
            continue

        # ---- Step 2: flawfinder ----
        start_time = time.perf_counter()
        success_status, error_msg = False, "N/A"
        try:
            stdout, stderr, cmd, rc = run_flawfinder_on_file(pre_file)

            combined = stdout + (("\n--- STDERR ---\n" + stderr) if stderr else "")
            with open(log_file, "w", encoding="utf-8") as lf:
                lf.write(f"CMD: {' '.join(cmd)}\n")
                lf.write(f"EXIT CODE: {rc}\n\n")
                lf.write(combined)

            success_status = (rc == 0)
            error_msg = "None" if success_status else f"Docker exit code {rc}: {stderr.strip()[:1000]}"
            if success_status:
                output_file.write_text(stdout, encoding="utf-8")
                df.at[index, "flawfinder_raw_output"] = combined
        except subprocess.TimeoutExpired:
            error_msg = f"Timeout after {FLAWFINDER_TIMEOUT_SEC}s"
        except Exception as e:
            error_msg = f"exception: {e}"
        duration = time.perf_counter() - start_time

        df.at[index, "flawfinder_success"] = bool(success_status)
        df.at[index, "flawfinder_time_sec"] = round(duration, 2)
        df.at[index, "flawfinder_error_log"] = error_msg
        print(f"[TIME]   {duration:.2f}s")
        print(f"[STATUS] {'OK' if success_status else 'FAILED'}")

        if not success_status:
            record_error(df, index, csv_output, "flawfinder_error_log",
                         f"FLAWFINDER FAILED: {error_msg}")
            continue

        df.to_csv(csv_output, index=False)
        print("[SAVE] Progress saved")

    df.to_csv(csv_output, index=False)
    print(f"\n================ DONE {cwe_id} ================")
    print(f"[*] Saved -> {csv_output}")


# -----------------------
# Main
# -----------------------
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--cwes", nargs="+", default=CWES, help="CWEs to run, e.g. CWE-121")
    parser.add_argument("--limit", type=int, default=None, help="Max files per CWE (for testing)")
    args = parser.parse_args()

    try:
        for cwe in args.cwes:
            if stop_requested:
                break
            run_cwe(cwe, limit=args.limit)
    except PipelineError as e:
        print(f"\n[STOPPED] First error encountered, aborting run:\n{e}")
        sys.exit(1)