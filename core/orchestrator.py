import sys
import yaml
import os
import argparse
from pathlib import Path

# --- Phase Imports ---
from core.utils.timing import TimingCollector
from core.phases.phase_1_lift import phase_1_binary_transformation
from core.phases.phase_2_scan import phase_2_static_analysis
from core.phases.phase_3_merging import phase_3_merging
from core.phases.phase_4_testing import phase_4_testing

# --- ROOT Configuration ---
ROOT = Path(__file__).resolve().parents[1]

def load_yaml_config(file_name: str) -> dict:
    cfg_path = ROOT / "config" / file_name
    if not cfg_path.exists():
        print(f"[!] Warning: {file_name} not found.")
        return {}
    with open(cfg_path, "r") as f:
        return yaml.safe_load(f)

    
def main(binary_input: str, output_dir: str, run_symexec: bool = False, query_filter: list[str] | None = None):
    """
    Main orchestration pipeline.

    Pipeline:

        Phase 1: Binary Transformation & Lifting
            1.0 RetDec       : binary -> LLVM bitcode (.bc) and High Level pseudo C code
            1.1 llvm2cpg     : LLVM bitcode -> CPG
            1.9 objdump        : binary -> Symbols, function names and assembly extraction

        Phase 2: Static Analysis over Phase 1 results
            2.1 Joern queries : static analysis over CPG (llvm2cpg)

        Phase 3: Merging and Improving Phase 1 and Phase 2 results
            3.1 Symbol Reconciliation and Enrichment : Improve llvm2cpg findings using symbol map from Phase 1 objdump
            3.2 IR Fingerprinting : Add IR context to findings by matching llvm2cpg with RetDec's LLVM IR

        Phase 4: Testing & Symbolic Execution verification
            4.1 LLVM2CPG Symbolic Execution : Execute symbolic tests over llvm2cpg plans

    Parameters
    ----------
    binary_input : str
        Path to the input binary executable.
    output_dir : str
        Path to the output directory.
    run_symexec : bool
        Flag to determine if Phase 4 (Symbolic Execution) should run.
    """   
    # Resolve binary path
    binary_path = Path(binary_input).resolve()
    if not binary_path.exists():
        raise FileNotFoundError(f"Binary not found: {binary_path}")
    # Binary name 
    binary_name = binary_path.name
    # Base path for this specific binary
    binary_data_root = Path(output_dir).resolve() / "data" / binary_name

    # Phases subfolders paths 
    phase1_out = binary_data_root / "intermediate" / "phase1"
    phase2_out = binary_data_root / "intermediate" / "phase2"
    phase3_out = binary_data_root / "intermediate" / "phase3"     
    phase4_out = binary_data_root / "intermediate" / "phase4"   

    # Ensure all paths exist
    for folder in [phase1_out, phase2_out, phase3_out, phase4_out]:
        folder.mkdir(parents=True, exist_ok=True)
        try:
            os.chmod(folder, 0o777) 
        except PermissionError:
            pass # Handle environments where chmod is restricted    

    # Load Configs
    docker_settings = load_yaml_config("docker.yaml")
    angr_settings = load_yaml_config("angr.yaml")
    timing = TimingCollector(
        output_path=binary_data_root / "timing_summary.json",
        binary_name=binary_name,
    )

    # --- EXECUTION ---

    try:
        # Phase 1: Binary Transformation & Lifting
        phase_1_results = phase_1_binary_transformation( \
                        binary_path=binary_path, 
                        data_dir=phase1_out, 
                        docker_settings=docker_settings,
                        timing=timing
        )
        print(f"\n[+] Phase 1 complete. Artifacts in: {phase1_out}")

        # Phase 2: Static Analysis over Phase 1 results
        phase_2_results = phase_2_static_analysis(
            binary_name=binary_path.name, 
            phase_1_results = phase_1_results,
            data_dir=phase2_out, 
            docker_settings=docker_settings, 
            root_path=ROOT,
            query_filter=query_filter,
            timing=timing
        )
        print(f"\n[+] Phase 2 complete. Findings in: {phase2_out}")

        # Phase 3: Merging and Improving phase 1 and phase 2 results 
        phase_3_results = phase_3_merging(
            binary_name=binary_path.name, 
            binary_path=binary_path,
            phase_1_results = phase_1_results,
            phase_2_results=phase_2_results,
            data_dir=phase3_out, 
            root_path=ROOT,
            timing=timing
        )
        print(f"\n[+] Phase 3 complete. Merged data in: {phase3_out}")

        # Phase 4: Neuro-Symbolic Verification Execution
        if run_symexec:
            phase_4_results = phase_4_testing(
                binary_path=binary_path, 
                phase_1_results=phase_1_results,
                phase_2_results=phase_2_results,
                phase_3_results=phase_3_results,
                data_dir=phase4_out, 
                angr_settings=angr_settings,
                timing=timing
            )
            print(f"\n[+] Phase 4 complete. Final Proofs in: {phase4_out}")
        else:
            print("\n" + "="*50)
            print("PHASE 4: SYMBOLIC EXECUTION SKIPPED")
            print("Use the --run-symexec flag to enable verification.")
            print("="*50)

        timing.save()
            
        return True


    except Exception as e:
        print(f"Critical Pipeline Error on {binary_name} with path {binary_path}: {str(e)}")

        # Log the error to a file for later review
        with open(Path(output_dir) / "pipeline_errors.log", "a") as f:
            f.write(f"{binary_name}: {str(e)}\n")
        timing.save()
        return False


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Run the Neuro-Symbolic Verification pipeline on a single binary.")
    parser.add_argument("binary", help="Path to the input binary executable.")
    parser.add_argument("output_dir", help="Path to the output directory.")
    parser.add_argument("--run-symexec", action="store_true", help="Enable Phase 4 (Symbolic Execution).")
    parser.add_argument(
        "--queries",
        default=None,
        help="Comma-separated list of Joern query stems to run in Phase 2 (e.g. 'cwe_426,cwe_415_416'). "
             "If omitted, all queries in templates/joern_queries run (default behavior)."
    )
    args = parser.parse_args()

    query_filter = args.queries.split(",") if args.queries else None

    main(
        binary_input=args.binary,
        output_dir=args.output_dir,
        run_symexec=args.run_symexec,
        query_filter=query_filter,
    )

# Case Study
# python -m core.orchestrator \
#     /home/marcos/Projects/Case_Study/bspc/bspc \
#     /home/marcos/Projects/Neuro-Symbolic-Verification/data/pipeline_output_case_study_bspc \
#     --run-symexec
