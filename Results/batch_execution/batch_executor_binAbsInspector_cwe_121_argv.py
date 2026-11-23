import pandas as pd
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
DOCKER_IMAGE = "bai"  # Local BinAbsInspector docker image name
CONTAINER_BINARY_DIR = "/data/input"
CONTAINER_PROJECT_DIR = "/tmp"  # Writable inside the container

# BinAbsInspector's -timeout is in SECONDS.
BAI_TIMEOUT_SEC = 600
# Hard wall-clock limit for the whole docker run (Ghidra import + analysis + startup)
DOCKER_HARD_TIMEOUT_SEC = BAI_TIMEOUT_SEC + 300

GEN_ROOT = Path("/home/marcos/Projects/Neuro-Symbolic-Verification/Results/generation_test_cases")

# Dataset: CWE-121 (argv-driven stack buffer overflow)
DATASET_ROOT = GEN_ROOT / "output_121_argv"
COMPILED_DIR = DATASET_ROOT / "compiled"
SOURCE_DIR = DATASET_ROOT / "source"

# Results: results_121_argv/binAbsInspector/CWE-121/<identifier>
RESULTS_ROOT = GEN_ROOT / "results_121_argv"
TOOL_NAME = "binAbsInspector"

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


# --- 2. CORE (one CWE) ---
def run_cwe(cwe_id: str, limit=None):
    global stop_requested

    print(f"\n================ START {cwe_id} ================")

    cwe_out_dir = RESULTS_ROOT / TOOL_NAME / cwe_id
    cwe_out_dir.mkdir(parents=True, exist_ok=True)
    csv_output = cwe_out_dir / f"binAbsInspector_results_{cwe_id.lower().replace('-', '_')}.csv"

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
        ("bai_success", False),
        ("bai_time_sec", 0.0),
        ("bai_error_log", "N/A"),
        ("bai_log_path", "N/A"),
        ("bai_output_dir", "N/A"),
        ("bai_output_path", "N/A"),
        ("bai_raw_output", "N/A"),
    ]
    for col, default in defaults:
        if col not in df.columns:
            df[col] = default
    for col in ["bai_error_log", "bai_log_path", "bai_output_dir", "bai_output_path", "bai_raw_output"]:
        df[col] = df[col].astype(object)

    df.to_csv(csv_output, index=False)

    # --- SELECT WORK ---
    to_process = df[df["bai_success"] != True]
    if limit:
        to_process = to_process.head(limit)
    print(f"[*] Remaining binaries: {len(to_process)}")

    # --- LOOP ---
    for index, row in to_process.iterrows():
        if stop_requested:
            print("[*] Loop broken cleanly by request flag.")
            break

        identifier = str(row["identifier"])
        binary_path = Path(str(row["binary_path"]))

        print("\n------------------------------------------------------------")
        print(f"[PROCESS] ID: {identifier}")
        print(f"[PATH]    {binary_path}")

        # --- CHECK BINARY ---
        if str(row["binary_path"]) == "N/A" or not binary_path.is_file():
            print("[ERROR] Binary not found")
            df.at[index, "bai_success"] = False
            df.at[index, "bai_error_log"] = "Binary not found"
            df.to_csv(csv_output, index=False)
            continue

        # --- OUTPUT DIR: results_121_argv/binAbsInspector/<CWE>/<identifier> ---
        specific_output_dir = cwe_out_dir / identifier
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        output_file = specific_output_dir / f"{binary_path.name}_bai.json"
        log_file_path = specific_output_dir / f"{binary_path.name}_execution.log"

        df.at[index, "bai_output_dir"] = str(specific_output_dir)
        df.at[index, "bai_output_path"] = str(output_file)
        df.at[index, "bai_log_path"] = str(log_file_path)

        # --- RESUME CHECK (output file is only written on success) ---
        if output_file.exists():
            print("[SKIP] Already processed (output file exists)")
            df.at[index, "bai_success"] = True
            df.at[index, "bai_raw_output"] = output_file.read_text(encoding="utf-8")
            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUN] CWE={cwe_id}")
        print(f"[OUT] {specific_output_dir}")

        container_binary = f"{CONTAINER_BINARY_DIR}/{binary_path.name}"
        script_params = f"@@-all -json -timeout {BAI_TIMEOUT_SEC}"

        # Mount only this one binary (not its whole parent folder)
        cmd = [
            "docker", "run", "--rm",
            "-v", f"{binary_path.resolve()}:{container_binary}:ro",
            "--entrypoint", "analyzeHeadless",
            DOCKER_IMAGE,
            CONTAINER_PROJECT_DIR, "tmp",
            "-deleteProject",
            "-overwrite",
            "-import", container_binary,
            "-postScript", "BinAbsInspector.java",
            script_params,
        ]

        start_time = time.perf_counter()
        success_status = False
        error_msg = "N/A"

        try:
            result = subprocess.run(cmd, capture_output=True, text=True,
                                    timeout=DOCKER_HARD_TIMEOUT_SEC)

            combined_output = result.stdout
            if result.stderr:
                combined_output += "\n--- CONTAINER STDERR ---\n" + result.stderr

            # Execution log is always written
            with open(log_file_path, "w", encoding="utf-8") as lf:
                lf.write(f"CMD RUN: {' '.join(cmd)}\n")
                lf.write(f"SYS RETURN CODE: {result.returncode}\n\n")
                lf.write(combined_output)

            success_status = (result.returncode == 0)
            error_msg = "None" if success_status else f"Docker exit code {result.returncode}"

            if success_status:
                output_file.write_text(combined_output, encoding="utf-8")
                df.at[index, "bai_raw_output"] = combined_output

        except subprocess.TimeoutExpired:
            error_msg = f"Timeout after {DOCKER_HARD_TIMEOUT_SEC}s"
            print(f"[TIMEOUT] {error_msg}")
            # Note: the docker client is killed on timeout; check `docker ps` for a stray container.

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] {e}")

        finally:
            duration = time.perf_counter() - start_time

            df.at[index, "bai_success"] = bool(success_status)
            df.at[index, "bai_time_sec"] = round(duration, 2)
            df.at[index, "bai_error_log"] = error_msg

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