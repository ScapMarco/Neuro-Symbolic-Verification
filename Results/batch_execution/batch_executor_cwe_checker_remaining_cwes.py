import pandas as pd
import os
import sys
import time
import signal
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


# --- CORE ---
def run_batch_processing(csv_input, csv_output, base_out, dataset_root):
    global stop_requested

    print("\n================ START ================")

    # --- LOAD / RESUME ---
    if os.path.exists(csv_output):
        print(f"[*] Resuming from: {csv_output}")
        df = pd.read_csv(csv_output)
    else:
        print(f"[*] Starting fresh from: {csv_input}")
        df = pd.read_csv(csv_input)

    # Normalize columns
    df.columns = [c.lower() for c in df.columns]

    print(f"[*] Total rows loaded: {len(df)}")

    # --- FILTER discarded rows (no binary_path) ---
    bp_valid = df['binary_path'].notna() & (df['binary_path'].astype(str).str.strip() != "")
    n_discarded = (~bp_valid).sum()
    df = df[bp_valid].copy()
    print(f"[*] Dropped {n_discarded} discarded rows (no binary_path).")
    print(f"[*] Rows remaining after filter: {len(df)}")

    # --- INIT columns ---
    for col, default in [
        ('cwe_checker_success',    False),
        ('cwe_checker_time_sec',   0.0),
        ('cwe_checker_error_log',  "N/A"),
        ('cwe_checker_log_path',   "N/A"),
        ('cwe_checker_output_dir', "N/A"),
        ('cwe_checker_raw_output', "N/A"),
    ]:
        if col not in df.columns:
            df[col] = default

    # --- SELECT WORK ---
    to_process = df[df['cwe_checker_success'] == False]
    print(f"[*] Remaining binaries: {len(to_process)}")

    # --- LOOP ---
    for index, row in to_process.iterrows():

        if stop_requested:
            break

        sample_id   = str(row['sample_id'])
        cwe_id      = str(row['cwe'])
        # binary_path in the CSV is relative to dataset_root,
        # e.g. "output/compiled/CWE-22/CWE-22_00001"
        binary_path = dataset_root / str(row['binary_path'])

        print(f"\n------------------------------")
        print(f"[PROCESS] {sample_id}")
        print(f"[PATH]    {binary_path}")

        # --- CHECK BINARY ---
        if not binary_path.exists():
            print("[ERROR] Binary not found")
            df.at[index, 'cwe_checker_success']   = False
            df.at[index, 'cwe_checker_error_log'] = "Binary not found"
            df.to_csv(csv_output, index=False)
            continue

        # --- OUTPUT DIR: results_root/<CWE>/<sample_id>/ ---
        specific_output_dir = base_out / cwe_id / sample_id
        specific_output_dir.mkdir(parents=True, exist_ok=True)

        # --- PATHS ---
        output_file   = specific_output_dir / f"{binary_path.name}.txt"
        log_file_path = specific_output_dir / f"{binary_path.name}_cwe_checker.log"

        # Store stable paths now
        df.at[index, 'cwe_checker_output_dir'] = str(specific_output_dir)
        df.at[index, 'cwe_checker_log_path']   = str(output_file)

        # --- RESUME CHECK ---
        if output_file.exists():
            print("[SKIP] Already processed (output file exists)")
            df.at[index, 'cwe_checker_success']    = True
            df.at[index, 'cwe_checker_raw_output'] = output_file.read_text()
            df.to_csv(csv_output, index=False)
            continue

        print(f"[RUN] CWE={cwe_id} | Sample={sample_id}")
        print(f"[OUT] {specific_output_dir}")

        start_time     = time.perf_counter()
        success_status = False
        error_msg      = "N/A"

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

            output_file.write_text(combined_output)

            # Also write a run log with the command and exit code
            with open(log_file_path, "w") as lf:
                lf.write(f"CMD: {' '.join(cmd)}\n")
                lf.write(f"EXIT CODE: {result.returncode}\n\n")
                lf.write(combined_output)

            success_status = (result.returncode == 0)
            error_msg      = "None" if success_status else f"Docker exit code {result.returncode}"
            df.at[index, 'cwe_checker_raw_output'] = combined_output

        except Exception as e:
            error_msg = str(e)
            print(f"[EXCEPTION] {e}")

        finally:
            duration = time.perf_counter() - start_time

            df.at[index, 'cwe_checker_success']   = success_status
            df.at[index, 'cwe_checker_time_sec']  = round(duration, 2)
            df.at[index, 'cwe_checker_error_log'] = error_msg

            if not success_status and error_msg not in ("None", "N/A"):
                print(f"[ERROR] {error_msg}")

            print(f"[TIME]   {duration:.2f}s")
            print(f"[STATUS] {'OK' if success_status else 'FAILED'}")

            df.to_csv(csv_output, index=False)
            print("[SAVE] Progress saved")

    print("\n================ DONE ================")


# --- MAIN ---
if __name__ == "__main__":
    BASE_RESULTS = Path("/home/marcos/Projects/Results/generation_test_cases/results/cwe_checker")
    DATASET_ROOT = Path("/home/marcos/Projects/Results/generation_test_cases")
    CSV_INPUT  = "/home/marcos/Projects/Results/generation_test_cases/output/run_log.csv"
    CSV_OUTPUT = "/home/marcos/Projects/Results/generation_test_cases/output/3_cwe_checker_results_remaining_cwes.csv"
    

    run_batch_processing(
        csv_input=CSV_INPUT,
        csv_output=CSV_OUTPUT,
        base_out=BASE_RESULTS,
        dataset_root=DATASET_ROOT,
    )

