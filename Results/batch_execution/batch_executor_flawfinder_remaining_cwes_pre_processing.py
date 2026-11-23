import re
import signal
import subprocess
import sys
import time
import os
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
# User configuration
# -----------------------

DATASET_ROOT = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases")

CSV_INPUT = DATASET_ROOT / "output" / "run_log.csv"
CSV_OUTPUT = DATASET_ROOT / "output" / "3_flawfinder_results_remaining_cwes_pre_processing_NOHEADERNOISE.csv"

# Macro-expanded sources are saved here, one subfolder per sample_id
PREPROCESSED_ROOT = DATASET_ROOT / "results" / "flawfinder_noheadernoise"

SOURCE_PATH_COL = "source_path"   # .c file path, relative to DATASET_ROOT
ID_COL = "sample_id"
DOCKER_IMAGE = "flawfinder:2.0.20"

# Only used if some source_path values are absolute and still carry the old location
OLD_PREFIX = "/home/marcos/Projects/Results"
NEW_PREFIX = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results"

PREPROC_TIMEOUT_SEC = 60
FLAWFINDER_TIMEOUT_SEC = 600

FAIL_FAST = True   # True: stop at the first error, as in the NIST script


class PipelineError(Exception):
    """Raised on the first error when FAIL_FAST is enabled."""


# -----------------------
# Helpers
# -----------------------

def safe_name(identifier: str) -> str:
    return re.sub(r"[^A-Za-z0-9._-]", "_", identifier)


def resolve_source(source_path_str: str, dataset_root: Path) -> Path:
    if source_path_str.startswith(OLD_PREFIX):
        source_path_str = NEW_PREFIX + source_path_str[len(OLD_PREFIX):]
    p = Path(source_path_str)
    return p if p.is_absolute() else dataset_root / p


# -----------------------
# FIX: strip system-header content after preprocessing
# -----------------------

LM_HEADER = re.compile(r'^#\s+(\d+)\s+"([^"]*)"(.*)$')

def strip_system_header_regions(expanded_text: str, own_src_path: str) -> str:
    """
    Given gcc -E output (linemarkers kept) and the path of the ORIGINAL source
    file that was preprocessed, blank out every line whose current #line-tracked
    file is NOT the original source file (i.e. all system/library header
    content), while preserving line numbers and all #line directives
    themselves, so downstream line-number mapping code keeps working unchanged.
    This prevents flawfinder from flagging glibc/library header declarations
    (e.g. extern srand/random prototypes in stdlib.h) as if they belonged to
    the testcase's own code.
    """
    own_name = Path(own_src_path).name
    lines = expanded_text.split("\n")
    out = []
    current_is_own_file = True  # gcc -E always starts in the original file
    for line in lines:
        m = LM_HEADER.match(line)
        if m:
            _, fname, _flags = m.groups()
            current_is_own_file = Path(fname).name == own_name
            out.append(line)  # keep the directive itself, untouched
            continue
        out.append(line if current_is_own_file else "")
    return "\n".join(out)


# -----------------------
# Preprocessing (FIXED)
# -----------------------

def preprocess_file(src: Path, dst: Path):
    """
    Runs `gcc -E` (linemarkers kept) on a single C file, then strips all
    expanded system/library header content so flawfinder only sees the
    testcase's own (macro-expanded) code.
    Returns (success_bool, error_msg_str).
    """
    dst.parent.mkdir(parents=True, exist_ok=True)
    tmp = dst.with_suffix(dst.suffix + ".full_expanded.tmp")
    cmd = ["gcc", "-E", str(src), "-o", str(tmp)]
    try:
        result = subprocess.run(cmd, capture_output=True, text=True,
                                timeout=PREPROC_TIMEOUT_SEC)
    except subprocess.TimeoutExpired:
        return False, f"{src}: timeout after {PREPROC_TIMEOUT_SEC}s"

    if result.returncode != 0:
        return False, f"{src}: {result.stderr.strip()[:1000]}"

    expanded_text = tmp.read_text(errors="replace")
    cleaned = strip_system_header_regions(expanded_text, str(src))
    dst.write_text(cleaned)
    tmp.unlink(missing_ok=True)
    return True, "None"


# -----------------------
# flawfinder execution
# -----------------------

def run_flawfinder_on_file(pre_file: Path):
    """
    Runs flawfinder (via docker) on the single preprocessed file.
    Only its own folder is mounted, so no other file can be scanned.
    Returns (combined_output_str, success_bool, error_msg_str).
    """
    cmd = [
        "docker", "run", "--rm",
        "-v", f"{pre_file.parent.resolve()}:/src:ro",
        DOCKER_IMAGE,
        "--csv", "--minlevel=1", f"/src/{pre_file.name}",
    ]
    result = subprocess.run(cmd, capture_output=True, text=True,
                            timeout=FLAWFINDER_TIMEOUT_SEC)

    combined_output = result.stdout
    if result.stderr:
        combined_output += "\n--- STDERR ---\n" + result.stderr

    success = (result.returncode == 0)
    error_msg = ("None" if success
                 else f"Docker exit code {result.returncode}: {result.stderr.strip()[:1000]}")
    return combined_output, success, error_msg


# -----------------------
# Error helper
# -----------------------

def record_error(df, index, csv_output, col, message):
    """Record the error in the CSV and save it; stop the run if FAIL_FAST."""
    print(f"[ERROR] {message}")
    df.at[index, col] = message
    df.at[index, 'flawfinder_success'] = False
    df.to_csv(csv_output, index=False)
    if FAIL_FAST:
        raise PipelineError(message)


# -----------------------
# Main
# -----------------------

def run_batch_processing(csv_input, csv_output, dataset_root, preprocessed_root):
    print("\n================ START ================")

    # --- LOAD / RESUME ---
    if os.path.exists(csv_output):
        print(f"[*] Resuming from: {csv_output}")
        df = pd.read_csv(csv_output)
    else:
        print(f"[*] Starting fresh from: {csv_input}")
        df = pd.read_csv(csv_input)

    df.columns = [c.lower() for c in df.columns]
    print(f"[*] Total rows loaded: {len(df)}")

    # --- FILTER discarded rows (no source_path) ---
    sp_valid = df[SOURCE_PATH_COL].notna() & (df[SOURCE_PATH_COL].astype(str).str.strip() != "")
    print(f"[*] Dropped {(~sp_valid).sum()} discarded rows (no source_path).")
    df = df[sp_valid].copy()
    print(f"[*] Rows remaining after filter: {len(df)}")

    assert df[ID_COL].astype(str).is_unique, f"{ID_COL} is not unique: folder names would collide"

    for col, default in [
        ('preprocess_success',    False),
        ('preprocess_time_sec',   0.0),
        ('preprocess_error_log',  "N/A"),
        ('preprocessed_dir',      "N/A"),
        ('preprocessed_file',     "N/A"),
        ('flawfinder_success',    False),
        ('flawfinder_time_sec',   0.0),
        ('flawfinder_error_log',  "N/A"),
        ('flawfinder_raw_output', "N/A"),
    ]:
        if col not in df.columns:
            df[col] = default
    for col in ['preprocess_error_log', 'preprocessed_dir', 'preprocessed_file',
                'flawfinder_error_log', 'flawfinder_raw_output']:
        df[col] = df[col].astype(object)

    preprocessed_root.mkdir(parents=True, exist_ok=True)

    # --- SELECT WORK ---
    to_process = df[df['flawfinder_success'] == False]
    print(f"[*] Remaining files: {len(to_process)}")

    for index, row in to_process.iterrows():
        if stop_requested:
            break

        sample_id = str(row[ID_COL])
        source_path_str = row[SOURCE_PATH_COL]

        print(f"\n------------------------------")
        print(f"[PROCESS] {sample_id}")
        print(f"[PATH]    {source_path_str}")

        source_file = resolve_source(str(source_path_str), dataset_root)
        if not source_file.is_file():
            record_error(df, index, csv_output, 'flawfinder_error_log',
                         f"Source file not found at: {source_file}")
            continue

        pre_folder = preprocessed_root / safe_name(sample_id)
        pre_file = pre_folder / source_file.name

        # ---- Step 1: preprocess the single file (now with header-noise stripped) ----
        t0 = time.perf_counter()
        try:
            pre_ok, pre_err = preprocess_file(source_file, pre_file)
        except Exception as e:
            pre_ok, pre_err = False, f"exception: {e}"
        pre_duration = time.perf_counter() - t0

        df.at[index, 'preprocess_success'] = pre_ok
        df.at[index, 'preprocess_time_sec'] = round(pre_duration, 2)
        df.at[index, 'preprocess_error_log'] = pre_err
        df.at[index, 'preprocessed_dir'] = str(pre_folder)
        df.at[index, 'preprocessed_file'] = str(pre_file)
        print(f"[PREPROC] {'OK' if pre_ok else 'FAILED'} ({pre_duration:.2f}s)")

        if not pre_ok:
            record_error(df, index, csv_output, 'preprocess_error_log',
                         f"PREPROCESSING FAILED: {pre_err}")
            continue

        # ---- Step 2: flawfinder on the preprocessed file ----
        start_time = time.perf_counter()
        try:
            combined_output, success_status, error_msg = run_flawfinder_on_file(pre_file)
            df.at[index, 'flawfinder_raw_output'] = combined_output
        except Exception as e:
            success_status, error_msg = False, f"exception: {e}"
        duration = time.perf_counter() - start_time

        df.at[index, 'flawfinder_success'] = success_status
        df.at[index, 'flawfinder_time_sec'] = round(duration, 2)
        df.at[index, 'flawfinder_error_log'] = error_msg
        print(f"[TIME]   {duration:.2f}s")
        print(f"[STATUS] {'OK' if success_status else 'FAILED'}")

        if not success_status:
            record_error(df, index, csv_output, 'flawfinder_error_log',
                         f"FLAWFINDER FAILED: {error_msg}")
            continue

        df.to_csv(csv_output, index=False)
        print("[SAVE] Progress saved")

    df.to_csv(csv_output, index=False)
    print("\n================ DONE ================")
    print(f"[*] Saved -> {csv_output}")


if __name__ == "__main__":
    try:
        run_batch_processing(CSV_INPUT, CSV_OUTPUT, DATASET_ROOT, PREPROCESSED_ROOT)
    except PipelineError as e:
        print(f"\n[STOPPED] First error encountered, aborting run:\n{e}")
        sys.exit(1)