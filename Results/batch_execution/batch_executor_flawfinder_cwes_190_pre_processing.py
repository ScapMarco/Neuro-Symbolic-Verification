import re
import subprocess
import sys
import time
from pathlib import Path

import pandas as pd

# -----------------------
# User configuration
# -----------------------

BASE = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results")

CSV_INPUT = BASE / "FormAI_analysis" / "2_compiled_df_cwe_190_476.csv"
CSV_OUTPUT = BASE / "FormAI_analysis" / "3_flawfinder_results_cwe_190_pre_processed.csv"

# One subfolder per identifier, each holding the single preprocessed file
PREPROCESSED_ROOT = BASE / "FormAI_results" / "flawfinder"

SOURCE_PATH_COL = "source_path"   # column holding the path of the .c file
DOCKER_IMAGE = "flawfinder:2.0.20"

SUPPORTED_CWES = ["CWE-190"]

PREPROC_TIMEOUT_SEC = 60
FLAWFINDER_TIMEOUT_SEC = 600

FAIL_FAST = True

OLD_PREFIX = "/home/marcos/Projects/Results"
NEW_PREFIX = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results"

class PipelineError(Exception):
    """Raised on the first error when FAIL_FAST is enabled."""


# -----------------------
# Preprocessing
# -----------------------

def safe_name(identifier: str) -> str:
    return re.sub(r"[^A-Za-z0-9._-]", "_", identifier)


# ============================ FIX: strip system-header content from preprocessed files ============================
import re
import subprocess
from pathlib import Path

LM = re.compile(r'^#\s+(\d+)\s+"([^"]*)"(.*)$')

def strip_system_header_regions(expanded_text: str, own_src_path: str) -> str:
    """
    Given gcc -E output (linemarkers kept) and the path of the ORIGINAL source file
    that was preprocessed, blank out every line whose current #line-tracked file is
    NOT the original source file (i.e. all system/library header content), while
    preserving line numbers and all #line directives themselves (so downstream
    line-number mapping code keeps working unchanged).
    """
    own_name = Path(own_src_path).name
    lines = expanded_text.split("\n")
    out = []
    current_is_own_file = True  # gcc -E always starts in the original file
    for line in lines:
        m = LM.match(line)
        if m:
            _, fname, _flags = m.groups()
            # fname is the file this #line block is now entering
            current_is_own_file = Path(fname).name == own_name
            out.append(line)  # keep the directive itself, untouched
            continue
        if current_is_own_file:
            out.append(line)
        else:
            out.append("")  # blank the line, preserve numbering
    return "\n".join(out)


def preprocess_file_no_header_noise(src: Path, dst: Path, timeout_sec=60):
    """
    Drop-in replacement for preprocess_file(): runs gcc -E as before (so your own
    #define macros still get expanded at their use site, fixing the Juliet-style
    aliasing problem), then strips out all expanded system-header content so
    flawfinder never sees glibc/library declarations.
    """
    dst.parent.mkdir(parents=True, exist_ok=True)
    tmp = dst.with_suffix(dst.suffix + ".full_expanded.tmp")
    cmd = ["gcc", "-E", str(src), "-o", str(tmp)]
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout_sec)
    except subprocess.TimeoutExpired:
        return False, f"{src}: timeout after {timeout_sec}s"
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

def run_flawfinder_on_folder(folder: Path):
    cmd = [
        "docker", "run", "--rm",
        "-v", f"{folder.resolve()}:/src:ro",
        DOCKER_IMAGE,
        "--csv", "--minlevel=1", "/src",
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
    print(f"[ERROR] {message}")
    df.at[index, col] = message
    df.at[index, 'flawfinder_success'] = False
    df.to_csv(csv_output, index=False)
    if FAIL_FAST:
        raise PipelineError(message)


# -----------------------
# Main
# -----------------------

def run_batch_processing(csv_input, csv_output, preprocessed_root):
    print("\n================ START ================")

    print(f"[*] Loading: {csv_input}")
    df = pd.read_csv(csv_input)
    df.columns = [c.lower() for c in df.columns]
    print(f"[*] Total rows loaded: {len(df)}")

    if 'compilation_status' in df.columns:
        df = df[df['compilation_status'] == 'success'].copy()
        print(f"[*] Rows after compilation filter: {len(df)}")

    df['cwe_id'] = df['cwe_id'].astype(str)
    df = df[df['cwe_id'].isin(SUPPORTED_CWES)].copy()
    print(f"[*] Rows after CWE filter (only {SUPPORTED_CWES}): {len(df)}")

    def remap(p):
        if isinstance(p, str) and p.startswith(OLD_PREFIX):
            return NEW_PREFIX + p[len(OLD_PREFIX):]
        return p

    df[SOURCE_PATH_COL] = df[SOURCE_PATH_COL].apply(remap)
    print(f"[*] Example remapped path: {df[SOURCE_PATH_COL].iloc[0]}")

    for col, default in [
        ('preprocess_success',     False),
        ('preprocess_time_sec',    0.0),
        ('preprocess_error_log',   "N/A"),
        ('preprocessed_dir',       "N/A"),
        ('preprocessed_vuln_file', "N/A"),
        ('flawfinder_success',     False),
        ('flawfinder_time_sec',    0.0),
        ('flawfinder_error_log',   "N/A"),
        ('flawfinder_raw_output',  "N/A"),
    ]:
        if col not in df.columns:
            df[col] = default
    for col in ['preprocess_error_log', 'preprocessed_dir', 'preprocessed_vuln_file',
                'flawfinder_error_log', 'flawfinder_raw_output']:
        df[col] = df[col].astype(object)

    preprocessed_root.mkdir(parents=True, exist_ok=True)

    total = len(df)
    for index, row in df.iterrows():
        identifier = Path(str(row['file_name'])).stem
        source_path_str = row[SOURCE_PATH_COL]

        print(f"\n------------------------------")
        print(f"[PROCESS] {identifier}")
        print(f"[PATH]    {source_path_str}")

        if not source_path_str or not isinstance(source_path_str, str):
            record_error(df, index, csv_output, 'flawfinder_error_log', "empty source_path")
            continue

        src_file = Path(source_path_str)
        if not src_file.is_file():
            record_error(df, index, csv_output, 'flawfinder_error_log',
                         f"source file not found at: {source_path_str}")
            continue

        pre_folder = preprocessed_root / safe_name(identifier)
        pre_file = pre_folder / src_file.name

        # ---- Step 1: preprocess the single file ----
        t0 = time.perf_counter()
        try:
            pre_ok, pre_err = preprocess_file_no_header_noise(src_file, pre_file)
        except Exception as e:
            pre_ok, pre_err = False, f"exception: {e}"
        pre_duration = time.perf_counter() - t0

        df.at[index, 'preprocess_success'] = pre_ok
        df.at[index, 'preprocess_time_sec'] = round(pre_duration, 2)
        df.at[index, 'preprocess_error_log'] = pre_err
        df.at[index, 'preprocessed_dir'] = str(pre_folder)
        df.at[index, 'preprocessed_vuln_file'] = str(pre_file)
        print(f"[PREPROC] {'OK' if pre_ok else 'FAILED'} ({pre_duration:.2f}s)")

        if not pre_ok:
            record_error(df, index, csv_output, 'preprocess_error_log',
                         f"PREPROCESSING FAILED: {pre_err}")
            continue

        # ---- Step 2: flawfinder on the folder holding only this file ----
        start_time = time.perf_counter()
        try:
            combined_output, success_status, error_msg = run_flawfinder_on_folder(pre_folder)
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

    print("\n================ DONE ================")
    print(f"[*] Rows processed : {total}")
    print(f"[*] Saved -> {csv_output}")


if __name__ == "__main__":
    try:
        run_batch_processing(CSV_INPUT, CSV_OUTPUT, PREPROCESSED_ROOT)
    except PipelineError as e:
        print(f"\n[STOPPED] First error encountered, aborting run:\n{e}")
        sys.exit(1)

