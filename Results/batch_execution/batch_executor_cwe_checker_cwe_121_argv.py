import pandas as pd
import os
import re
import sys
import time
import signal
import argparse
import subprocess
from pathlib import Path

# --- GLOBAL FLAG ---
stop_requested = False


def handle_interrupt(signum, frame):
    global stop_requested
    sys.__stderr__.write("\n[!] Stop request received. Finishing current binary and saving...\n")
    stop_requested = True


signal.signal(signal.SIGINT, handle_interrupt)

# --- CONSTANTS ---
DOCKER_IMAGE = "ghcr.io/fkie-cad/cwe_checker:stable"

GEN_ROOT = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases")

# Dataset: CWE-121 (argv-driven stack buffer overflow)
DATASET_ROOT = GEN_ROOT / "output_121_argv"
COMPILED_DIR = DATASET_ROOT / "compiled"
SOURCE_DIR = DATASET_ROOT / "source"

# Results: results_121_argv/cwe_checker/CWE-121/<identifier>
RESULTS_ROOT = GEN_ROOT / "results_121_argv"
TOOL_NAME = "cwe_checker"

CWES = ["CWE-121"]


# --- 1. DATASET DISCOVERY ---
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


def count_warnings(text: str) -> int:
    """Number of cwe_checker warnings, i.e. lines starting with [CWEnnn]."""
    return len(re.findall(r"^\[CWE\d+\]", text, flags=re.MULTILINE))


# --- 2. CORE (one CWE) ---
def run_cwe(cwe_id: str, limit=None):
    global stop_requested

    print(f"\n================ START {cwe_id} ================")

    cwe_out_dir = RESULTS_ROOT / TOOL_NAME / cwe_id
    cwe_out_dir.mkdir(parents=True, exist_ok=True)
    csv_output = cwe_out_dir / f"cwe_checker_results_{cwe_id.lower().replace('-', '_')}.csv"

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
        ("cwe_checker_success", False),
        ("cwe_checker_time_sec", 0.0),
        ("cwe_checker_error_log", "N/A"),
        ("cwe_checker_log_path", "N/A"),
        ("cwe_checker_output_dir", "N/A"),
        ("cwe_checker_output_path", "N/A"),
        ("cwe_checker_n_warnings", "N/A"),
        ("cwe_checker_raw_output", "N/A"),
    ]
    for col, default in defaults:
        if col not in df.columns:
            df[col] = default
    for col in ["cwe_checker_error_log", "cwe_checker_log_path", "cwe_checker_output_dir",
                "cwe_checker_output_path", "cwe_checker_n_warnings", "cwe_checker_raw_output"]:
        df[col] = df[col].astype(object)

    df.to_csv(csv_output, index=False)

    # --- SELECT WORK ---
    to_process = df[df["cwe_checker_success"] != True]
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
            df.at[index, "cwe_checker_success"] = False
            df.at[index, "cwe_checker_error_log"] = "Binary not found"
            df.to_csv(csv_output, index=False)
            continue

        # --- OUTPUT DIR: results_121_argv/cwe_checker/<CWE>/<identifier> ---
        specific_output_dir = cwe_out_dir / identifier
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        output_file = specific_output_dir / f"{binary_path.name}.txt"
        log_file_path = specific_output_dir / f"{binary_path.name}_cwe_checker.log"

        df.at[index, "cwe_checker_output_dir"] = str(specific_output_dir)
        df.at[index, "cwe_checker_output_path"] = str(output_file)
        df.at[index, "cwe_checker_log_path"] = str(log_file_path)

        # --- RESUME CHECK (output file is only written on success) ---
        if output_file.exists():
            print("[SKIP] Already processed (output file exists)")
            text = output_file.read_text()
            df.at[index, "cwe_checker_success"] = True
            df.at[index, "cwe_checker_raw_output"] = text
            df.at[index, "cwe_checker_n_warnings"] = count_warnings(text)
            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUN] CWE={cwe_id}")
        print(f"[OUT] {specific_output_dir}")

        start_time = time.perf_counter()
        success_status = False
        error_msg = "N/A"

        try:
            cmd = [
                "docker", "run", "--rm",
                "-v", f"{binary_path.resolve()}:/input",
                DOCKER_IMAGE,
                "/input",
            ]

            result = subprocess.run(cmd, capture_output=True, text=True)

            combined_output = result.stdout
            if result.stderr:
                combined_output += "\n--- STDERR ---\n" + result.stderr

            # Run log is always written (command, exit code, full output)
            with open(log_file_path, "w") as lf:
                lf.write(f"CMD: {' '.join(cmd)}\n")
                lf.write(f"EXIT CODE: {result.returncode}\n\n")
                lf.write(combined_output)

            success_status = (result.returncode == 0)
            error_msg = "None" if success_status else f"Docker exit code {result.returncode}"

            if success_status:
                output_file.write_text(combined_output)
                df.at[index, "cwe_checker_raw_output"] = combined_output
                df.at[index, "cwe_checker_n_warnings"] = count_warnings(result.stdout)
                print(f"[WARNINGS] {count_warnings(result.stdout)} cwe_checker warnings")

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] {e}")

        finally:
            duration = time.perf_counter() - start_time

            df.at[index, "cwe_checker_success"] = bool(success_status)
            df.at[index, "cwe_checker_time_sec"] = round(duration, 2)
            df.at[index, "cwe_checker_error_log"] = error_msg

            if not success_status and error_msg not in ("None", "N/A"):
                print(f"[ERROR] {error_msg}")

            print(f"[TIME]   {duration:.2f}s")
            print(f"[STATUS] {'OK' if success_status else 'FAILED'}")

            df.to_csv(csv_output, index=False)
            print("[SAVE] Progress saved")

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