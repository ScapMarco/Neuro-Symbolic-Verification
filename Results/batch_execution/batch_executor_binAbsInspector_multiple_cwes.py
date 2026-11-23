import pandas as pd
import os
import sys
import time
import signal
import subprocess
import re
from pathlib import Path

# --- GLOBAL FLAG FOR GRACEFUL STOP ---
stop_requested = False

def handle_interrupt(signum, frame):
    global stop_requested
    sys.__stderr__.write("\n[!] Stop request received. Finishing current binary and saving...\n")
    stop_requested = True

signal.signal(signal.SIGINT, handle_interrupt)


# --- CONSTANTS ---
DOCKER_IMAGE = "bai"  # Local BinAbsInspector docker image name
CONTAINER_BINARY_DIR = "/data/input"
CONTAINER_PROJECT_DIR = "/tmp"  # Confirmed writable inside the container


# --- VARIANT HELPER (Juliet Dataset) ---
def get_juliet_variant(file_path_raw, binary_name):
    path_obj = Path(file_path_raw)

    for part in path_obj.parts:
        if part.startswith('s') and part[1:].isdigit():
            return part

    match = re.search(r'_(\d+)(?:\.[^.]+)?$', binary_name)
    if match:
        return f"s{match.group(1).zfill(2)}"

    return "s00"


# --- CORE BATCH BATCH ENGINE ---
def run_batch_processing(csv_input, csv_output, base_out):
    global stop_requested

    print("\n================ STARTING BINABSINSPECTOR BATCH MODE ================")

    # --- LOAD OR RESUME ---
    if os.path.exists(csv_output):
        print(f"[*] Resuming progress from: {csv_output}")
        df = pd.read_csv(csv_output)
    else:
        print(f"[*] Starting fresh pipeline from: {csv_input}")
        df = pd.read_csv(csv_input)

    # Normalize columns to lower-case for clean lookups
    df.columns = [c.lower() for c in df.columns]
    print(f"[*] Dataset lines loaded: {len(df)}")

    # --- FILTER FOR SUCCESSFULLY COMPILED BINARIES ONLY ---
    if 'compilation_status' in df.columns:
        df = df[df['compilation_status'] == 'success'].copy()
        print(f"[*] Valid records remaining after compilation filter: {len(df)}")

    # --- INITIALIZE TRACKING COLUMNS ---
    for col, default in [
        ('bai_success',        False),
        ('bai_time_sec',       0.0),
        ('bai_error_log',      "N/A"),
        ('bai_log_path',       "N/A"),
        ('bai_output_dir',     "N/A"),
        ('bai_raw_output',     "N/A"),
    ]:
        if col not in df.columns:
            df[col] = default

    # --- SELECT PENDING RUNS ---
    to_process = df[df['bai_success'] == False]
    print(f"[*] Total queue length left to analyze: {len(to_process)}")

    # --- PIPELINE ENGINE ---
    for index, row in to_process.iterrows():

        if stop_requested:
            print("[*] Loop broken cleanly by request flag.")
            break

        identifier    = str(row['identifier'])
        binary_path   = Path(row['binary_path'])
        cwe_id        = str(row['cwe_id'])
        file_path_raw = str(row['vuln_file'])

        print(f"\n------------------------------------------------------------")
        print(f"[PROCESS] ID: {identifier}")
        print(f"[PATH]    {binary_path}")

        # --- VALIDATE TARGET ACCESSIBILITY ---
        if not binary_path.exists():
            print(f"[ERROR] Target binary could not be found locally: {binary_path}")
            df.at[index, 'bai_success']   = False
            df.at[index, 'bai_error_log'] = "Binary file missing"
            df.to_csv(csv_output, index=False)
            continue

        # --- ARTIFACT STRUCTURES ---
        variant_folder = get_juliet_variant(file_path_raw, binary_path.name)
        specific_output_dir = base_out / cwe_id / variant_folder / identifier
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        output_file   = specific_output_dir / f"{binary_path.name}_bai.json"
        log_file_path = specific_output_dir / f"{binary_path.name}_execution.log"

        df.at[index, 'bai_output_dir'] = str(specific_output_dir)
        df.at[index, 'bai_log_path']   = str(output_file)

        # --- DUPLICATE RESUME CHECK ---
        if output_file.exists():
            print("[SKIP] Already verified (Output JSON report exists)")
            df.at[index, 'bai_success']    = True
            df.at[index, 'bai_raw_output'] = output_file.read_text(encoding="utf-8")
            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUNNING] Analysing CWE: {cwe_id} | Variant Slot: {variant_folder}")

        # Target absolute location for Ghidra engine references inside the container
        container_binary = f"{CONTAINER_BINARY_DIR}/{binary_path.name}"
        
        # Static Parameters: run all analysis flags, JSON structural log outputs, timeout ceiling 
        script_params = "@@-all -json -timeout 600000" # 600000 sec = 10 minutes

        # Construct safe docker mapping parameters
        cmd = [
            "docker", "run", "--rm",
            "-v", f"{binary_path.parent.resolve()}:{CONTAINER_BINARY_DIR}:ro",
            "--entrypoint", "analyzeHeadless",
            DOCKER_IMAGE,
            CONTAINER_PROJECT_DIR, "tmp",
            "-deleteProject",
            "-overwrite",
            "-import", container_binary,
            "-postScript", "BinAbsInspector.java",
            script_params,
        ]

        start_time     = time.perf_counter()
        success_status = False
        error_msg      = "N/A"

        try:
            result = subprocess.run(cmd, capture_output=True, text=True)

            combined_output = result.stdout
            if result.stderr:
                combined_output += "\n--- CONTAINER STDERR ---\n" + result.stderr

            # Write standard static analysis reports out
            output_file.write_text(combined_output, encoding="utf-8")

            # Store the underlying tracking information
            with open(log_file_path, "w", encoding="utf-8") as lf:
                lf.write(f"CMD RUN: {' '.join(cmd)}\n")
                lf.write(f"SYS RETURN CODE: {result.returncode}\n\n")
                lf.write(combined_output)

            success_status = (result.returncode == 0)
            error_msg      = "None" if success_status else f"Docker execution crash status {result.returncode}"
            df.at[index, 'bai_raw_output'] = combined_output

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] System thread fault: {e}")

        finally:
            duration = time.perf_counter() - start_time

            df.at[index, 'bai_success']   = success_status
            df.at[index, 'bai_time_sec']  = round(duration, 2)
            df.at[index, 'bai_error_log'] = error_msg

            print(f"[TIME]   Analysis concluded in {duration:.2f}s")
            print(f"[STATUS] Workflow state: {'OK' if success_status else 'FAILED'}")

            # Commit iteration checkpoint updates safely back to path disk
            df.to_csv(csv_output, index=False)
            print("[SAVE] Progress pipeline checkpoint synchronized to CSV")

    print("\n================ ENGINE PROCESSING COMPLETE ================")


# --- CONFIGURATION ENTRY ---
if __name__ == "__main__":
    # Base outputs for BinAbsInspector JSON outputs
    BASE_RESULTS = Path("/home/marcos/Projects/Results/NIST_results/ID_116_binAbsInspector/CWEs")

    # CSV sources
    CSV_INPUT  = "/home/marcos/Projects/Results/NIST_analysis/2_compiled_dataset_multiple_cwes.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/NIST_analysis/3_binAbsInspector_results_multiple_cwes.csv"

    run_batch_processing(
        csv_input=CSV_INPUT,
        csv_output=CSV_OUTPUT,
        base_out=BASE_RESULTS,
    )