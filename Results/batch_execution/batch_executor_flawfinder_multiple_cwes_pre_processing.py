import re
import shlex
import subprocess
import sys
import time
from pathlib import Path

import pandas as pd

# -----------------------
# User configuration
# -----------------------

CSV_INPUT = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results/NIST_analysis/2_compiled_dataset_multiple_cwes.csv"
CSV_OUTPUT = "/home/marcos/Projects/Neuro-Symbolic-Verification/Results/NIST_analysis/3_flawfinder_results_multiple_cwes_pre_processed.csv"

# Macro-expanded sources are saved here, one subfolder per identifier
PREPROCESSED_ROOT = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/NIST_results/ID_116_flawfinder/CWEs/preprocessed_sources")

SOURCE_PATH_COL = "source_path"   # column holding the Makefile path
DOCKER_IMAGE = "flawfinder:2.0.20"

C_EXTENSIONS = {".c"}
CPP_EXTENSIONS = {".cpp", ".cc", ".cxx"}

PREPROC_TIMEOUT_SEC = 60
FLAWFINDER_TIMEOUT_SEC = 600

TEST_MODE = False
TEST_CWES = ["CWE-78", "CWE-134", "CWE-252", "CWE-367", "CWE-377",
             "CWE-415", "CWE-416", "CWE-426", "CWE-789"]
TEST_ROWS_PER_CWE = 5      # random rows per CWE, fixed seed so runs are repeatable


class PipelineError(Exception):
    """Raised on the first error to stop the whole run immediately."""


# -----------------------
# Makefile flag extraction
# -----------------------

def parse_makefile_flags(makefile: Path, case_dir: Path):
    """
    Reads CFLAGS from the case's own Makefile, resolves $(VAR) references,
    and returns (include_dirs, defines, src_dir, raw_cflags).
    Raises ValueError if anything cannot be resolved (no guessing).
    """
    assign = re.compile(r"^([A-Za-z_][A-Za-z0-9_]*)\s*(?::|\?)?=\s*(.*?)\s*$")
    variables = {}
    for line in makefile.read_text(errors="replace").splitlines():
        if line.startswith("\t") or line.lstrip().startswith("#"):
            continue
        m = assign.match(line)
        if m:
            variables[m.group(1)] = m.group(2)

    if "CFLAGS" not in variables:
        raise ValueError("no CFLAGS assignment found in Makefile")

    def expand(text):
        for _ in range(10):
            new = re.sub(r"\$\(([A-Za-z_][A-Za-z0-9_]*)\)",
                         lambda mo: variables.get(mo.group(1), mo.group(0)), text)
            if new == text:
                break
            text = new
        return text

    cflags = expand(variables["CFLAGS"])
    if "$(" in cflags or "${" in cflags:
        raise ValueError(f"unresolved variable in CFLAGS: {cflags}")

    tokens = shlex.split(cflags)
    include_dirs, defines = [], []
    i = 0
    while i < len(tokens):
        tok = tokens[i]
        if tok == "-I" and i + 1 < len(tokens):
            include_dirs.append(tokens[i + 1]); i += 2; continue
        if tok.startswith("-I"):
            include_dirs.append(tok[2:])
        elif tok == "-D" and i + 1 < len(tokens):
            defines.append("-D" + tokens[i + 1]); i += 2; continue
        elif tok.startswith("-D"):
            defines.append(tok)
        i += 1

    resolved_includes = []
    for d in include_dirs:
        p = Path(d)
        p = p if p.is_absolute() else (case_dir / p)
        if not p.is_dir():
            raise ValueError(f"include dir from Makefile does not exist: {p}")
        resolved_includes.append(p)

    src_dir = case_dir / expand(variables.get("SRC", "src"))
    if not src_dir.is_dir():
        raise ValueError(f"source dir does not exist: {src_dir}")

    return resolved_includes, defines, src_dir, cflags


# -----------------------
# Preprocessing
# -----------------------

def safe_name(identifier: str) -> str:
    return re.sub(r"[^A-Za-z0-9._-]", "_", identifier)


def preprocess_case(case_dir: Path, dst_folder: Path, include_dirs, defines, src_root: Path):
    """
    Runs `gcc -E` (linemarkers kept) on every C/C++ file under src_root using the
    flags read from the case's Makefile. Output mirrors the layout relative to
    case_dir, keeping file names. Stops at the FIRST failing file.
    Returns (success_bool, error_msg_str, n_files).
    """
    dst_folder.mkdir(parents=True, exist_ok=True)
    n_files = 0

    for src in sorted(src_root.rglob("*")):
        ext = src.suffix.lower()
        if not src.is_file() or ext not in (C_EXTENSIONS | CPP_EXTENSIONS):
            continue

        dst = dst_folder / src.relative_to(case_dir)
        dst.parent.mkdir(parents=True, exist_ok=True)

        compiler = "g++" if ext in CPP_EXTENSIONS else "gcc"
        cmd = [compiler, "-E"]
        for d in include_dirs:
            cmd += ["-I", str(d)]
        cmd += defines
        cmd += [str(src), "-o", str(dst)]

        n_files += 1
        try:
            result = subprocess.run(cmd, capture_output=True, text=True,
                                    timeout=PREPROC_TIMEOUT_SEC)
        except subprocess.TimeoutExpired:
            return False, f"{src}: timeout after {PREPROC_TIMEOUT_SEC}s", n_files

        if result.returncode != 0:
            return False, f"{src}: {result.stderr.strip()[:1000]}", n_files

    if n_files == 0:
        return False, "no C/C++ files found to preprocess", 0
    return True, "None", n_files


# -----------------------
# flawfinder execution
# -----------------------

def run_flawfinder_on_folder(folder: Path):
    """
    Runs flawfinder (via docker) recursively over `folder`.
    Returns (combined_output_str, success_bool, error_msg_str).
    """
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
# Fail-fast helper
# -----------------------

def fail(df, index, csv_output, col, message):
    """Record the error in the CSV, save it, then stop the whole run."""
    df.at[index, col] = message
    df.at[index, 'flawfinder_success'] = False
    df.to_csv(csv_output, index=False)
    raise PipelineError(message)


# -----------------------
# Main
# -----------------------

def run_batch_processing(csv_input, csv_output, preprocessed_root):
    print("\n================ START ================")
    if TEST_MODE:
        print(f"[*] TEST MODE: first row of each of {TEST_CWES}")

    print(f"[*] Loading: {csv_input}")
    df = pd.read_csv(csv_input)
    print(f"[*] Total rows loaded: {len(df)}")

    if 'compilation_status' in df.columns:
        df = df[df['compilation_status'] == 'success'].copy()
        print(f"[*] Rows after compilation filter: {len(df)}")

    if TEST_MODE:
        parts = [df[df['cwe_id'] == cwe].sample(n=min(TEST_ROWS_PER_CWE, (df['cwe_id'] == cwe).sum()),
                                                random_state=42)
                 for cwe in TEST_CWES]
        df = pd.concat(parts).copy()
        print(f"[*] Rows selected for test: {len(df)}")

    for col, default in [
        ('preprocess_success',     False),
        ('preprocess_time_sec',    0.0),
        ('preprocess_error_log',   "N/A"),
        ('preprocess_flags',       "N/A"),   # flags read from the Makefile
        ('preprocessed_dir',       "N/A"),
        ('preprocessed_vuln_file', "N/A"),
        ('flawfinder_success',     False),
        ('flawfinder_time_sec',    0.0),
        ('flawfinder_error_log',   "N/A"),
        ('flawfinder_raw_output',  "N/A"),
    ]:
        if col not in df.columns:
            df[col] = default
    for col in ['preprocess_error_log', 'preprocess_flags', 'preprocessed_dir',
                'preprocessed_vuln_file', 'flawfinder_error_log', 'flawfinder_raw_output']:
        df[col] = df[col].astype(object)

    preprocessed_root.mkdir(parents=True, exist_ok=True)

    total = len(df)
    for index, row in df.iterrows():
        identifier = str(row['identifier'])
        source_path_str = row[SOURCE_PATH_COL]

        print(f"\n------------------------------")
        print(f"[PROCESS] {identifier}  ({row.get('cwe_id', '?')})")
        print(f"[PATH]    {source_path_str}")

        if not source_path_str or not isinstance(source_path_str, str):
            fail(df, index, csv_output, 'flawfinder_error_log', "empty source_path")

        makefile = Path(source_path_str)
        if not makefile.is_file():
            fail(df, index, csv_output, 'flawfinder_error_log',
                 f"Makefile not found at: {source_path_str}")

        case_dir = makefile.parent
        suite_root = case_dir.parent
        pre_folder = preprocessed_root / safe_name(identifier)

        # ---- Step 0: read flags from THIS case's Makefile ----
        try:
            include_dirs, defines, src_root, raw_cflags = parse_makefile_flags(makefile, case_dir)
        except Exception as e:
            fail(df, index, csv_output, 'preprocess_error_log', f"MAKEFILE PARSE FAILED: {e}")
        flags_str = " ".join([f"-I {d}" for d in include_dirs] + defines)
        df.at[index, 'preprocess_flags'] = flags_str
        print(f"[FLAGS]   CFLAGS = {raw_cflags}")
        print(f"[FLAGS]   used   = {flags_str}")

        # ---- Step 1: preprocess ----
        t0 = time.perf_counter()
        try:
            pre_ok, pre_err, n_files = preprocess_case(
                case_dir, pre_folder, include_dirs, defines, src_root)
        except Exception as e:
            pre_ok, pre_err, n_files = False, f"exception: {e}", 0
        pre_duration = time.perf_counter() - t0

        df.at[index, 'preprocess_success'] = pre_ok
        df.at[index, 'preprocess_time_sec'] = round(pre_duration, 2)
        df.at[index, 'preprocess_error_log'] = pre_err
        df.at[index, 'preprocessed_dir'] = str(pre_folder)
        print(f"[PREPROC] {'OK' if pre_ok else 'FAILED'} ({n_files} files, {pre_duration:.2f}s)")

        if not pre_ok:
            fail(df, index, csv_output, 'preprocess_error_log', f"PREPROCESSING FAILED: {pre_err}")

        # Preprocessed counterpart of the original vulnerable file
        try:
            orig_vuln = suite_root / str(row['vuln_file'])
            pre_vuln = pre_folder / orig_vuln.relative_to(case_dir)
            df.at[index, 'preprocessed_vuln_file'] = str(pre_vuln)
            if not pre_vuln.is_file():
                fail(df, index, csv_output, 'preprocess_error_log',
                     f"preprocessed vuln file missing: {pre_vuln}")
        except ValueError as e:
            fail(df, index, csv_output, 'preprocess_error_log',
                 f"cannot map vuln_file to case_dir: {e}")

        # ---- Step 2: flawfinder on the preprocessed folder ----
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
            fail(df, index, csv_output, 'flawfinder_error_log', f"FLAWFINDER FAILED: {error_msg}")

        df.to_csv(csv_output, index=False)
        print("[SAVE] Progress saved")

    print("\n================ DONE ================")
    print(f"[*] Rows processed : {total}")
    print(f"[*] Saved -> {csv_output}")


if __name__ == "__main__":
    out_csv = CSV_OUTPUT
    pre_root = PREPROCESSED_ROOT
    if TEST_MODE:
        out_csv = CSV_OUTPUT.replace(".csv", "_TEST.csv")
        pre_root = PREPROCESSED_ROOT.parent / (PREPROCESSED_ROOT.name + "_TEST")

    try:
        run_batch_processing(CSV_INPUT, out_csv, pre_root)
    except PipelineError as e:
        print(f"\n[STOPPED] First error encountered, aborting run:\n{e}")
        sys.exit(1)