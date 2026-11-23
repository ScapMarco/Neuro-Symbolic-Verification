import json
from pathlib import Path
from core.utils.timing import Timer

# --- Symbolic Prover Imports ---
from modules.symbolic_prover.angr_interface import AngrInterface
# --- Executor Imports ---
from modules.symbolic_prover.joern_llvm2cpg_executor import run_executor


# --- Settings: which query outputs are eligible for angr symbolic verification ---
# Checkers producing taint-chain findings (source -> sink data flow with args/
# caller_paths) are eligible. Presence-only checkers (e.g. CWE-676, which just
# flags calls to dangerous functions with no taint chain to verify) are reported
# directly without going through angr, since there is no path/witness to construct.
SYMBOLIC_VERIFICATION_ELIGIBLE = {"cwe_119_120_121_125_126_787_buffer_overflow_taint"}



def execute_verification_round(engine, plans, executor_func, output_dir, timing=None) -> list:
    """
    Processes a list of Plan files (e.g., plan_query_A.json, plan_query_B.json).
    Each Plan file contains multiple findings.
    """
    round_results = []

    for plan_info in plans:
        # plan_info is a dict: {'plan_path': ..., 'findings_count': ...}
        plan_path = Path(plan_info['plan_path'])
        #print(f" [DEBUG] Plan path: {plan_path}")

        with Timer() as t_plan:
            try:

                # Load the Json file 
                with open(plan_path, 'r') as f:
                    plan_data = json.load(f)
                    # Safely get query name; Joern JSON uses 'sinks_searched' or 'query'
                    query_name = plan_data.get('query_name', 'Unknown Query')
                    #print(f"\n[*] Processing plan: {plan_path.name} | Query: {query_name}")
                
                # Count total findings in this json plan
                findings_count = len(plan_data['findings'])
                print(f"[*] Executing verification for query: ({plan_path.name}) with {findings_count} findings...")
                
                # Execute symbolic verification
                result = executor_func(engine=engine, blueprint_path=plan_path)

                # Enrich and save
                result["query_name"] = plan_path.name
                result["initial_count_findings"] = findings_count 
                result["status"] = result.get("status", "completed")  

            except Exception as e:
                # A single plan (e.g. angr crashing on a malformed/adversarial binary)
                # must not take down verification for the other plans, or discard
                # phase 1-3 results for the whole binary.
                print(f"[!] Verification round FAILED for {plan_path.name}: {e}")
                result = {
                    "status": "error",
                    "query_name": plan_path.name,
                    "message": str(e),
                }

        if timing is not None:
            timing.record(f"phase4.symexec.{plan_path.stem}", t_plan.elapsed_ms)

        round_results.append(result)
        
        output_file = output_dir / f"verification_results_{plan_path.name}"
        with open(output_file, 'w') as f:
            json.dump(result, f, indent=4)

        print(f"Results for {plan_path.name} saved to: {output_file.name}")

    return round_results


def phase_4_testing(binary_path: Path, 
                    phase_1_results: dict, 
                    phase_2_results: dict, 
                    phase_3_results: dict, 
                    data_dir: Path, 
                    angr_settings: dict,
                    timing=None
                    ) -> dict:
    """
    Phase 4: Testing and Verification Execution
    """
    print("\n[#] Phase 4: Testing and Verification Execution\n")

    with Timer() as t_total:

        # 1. Extract the raw {QueryPath: ResultPath} dictionary
        raw_queries_dict = phase_3_results.get("llvm2cpg_results_improved", {}).get("queries", {})
        
        # Queries that are presence-only (no taint chain) will be reported directly without symbolic verification
        presence_only_queries = {}

        # 2. TRANSFORM: Convert the dict into the List[Dict] format required by execute_verification_round
        # We take the 'values' because those are the enriched JSON paths
        llvm2cpg_plans = []
        for q_path, blueprint_path in raw_queries_dict.items():
            query_stem = Path(q_path).stem

            if query_stem in SYMBOLIC_VERIFICATION_ELIGIBLE:
                llvm2cpg_plans.append({
                    "plan_path": str(blueprint_path),
                    "findings_count": "Calculated in Executor" # Or leave as a placeholder
                })
            else:
                presence_only_queries[query_stem] = blueprint_path


        # Define output directories
        llvm2cpg_testing_out_dir = data_dir / "joern_testing" / "llvm2cpg"
        llvm2cpg_testing_out_dir.mkdir(parents=True, exist_ok=True)

        if not binary_path.exists():
            print(f"[!] Error: Binary not found at {binary_path}")
            return {}
        
        ########################################################## 4.1 LLVM2CPG Symbolic Test Execution
        print("\n[*] Stage 4.1: Testing over LLVM2CPG blueprints")
        
        llvm2cpg_results = []
        if llvm2cpg_plans:

            try:

                #print(f"[*] Verifying {len(llvm2cpg_plans)} LLVM2CPG-based blueprints...")
                engine = AngrInterface(binary_path=binary_path, settings=angr_settings)
                
                # Pass the formatted list of plans here
                llvm2cpg_results = execute_verification_round(
                    engine=engine, 
                    plans=llvm2cpg_plans, 
                    executor_func=run_executor, 
                    output_dir=llvm2cpg_testing_out_dir,
                    timing=timing
                )

            except Exception as e:
                print(f"[!] CRITICAL: Angr engine initialization/execution failed entirely: {e}")
                llvm2cpg_results = [{"status": "error", "message": f"Engine-level failure: {str(e)}"}]

        
        ########################################################## 4.2 Presence-only checkers: pass-through report (no symbolic verification)
        print(f"\n[*] Stage 4.2: Reporting {len(presence_only_queries)} presence-only checker result(s) (no angr verification)")

        presence_only_out_dir = data_dir / "joern_testing" / "presence_only"
        presence_only_out_dir.mkdir(parents=True, exist_ok=True)

        presence_only_results = {}
        for query_stem, enriched_path in presence_only_queries.items():
            enriched_path = Path(enriched_path)
            with open(enriched_path, 'r') as f:
                data = json.load(f)

            findings_count = len(data.get("findings", []))
            print(f"    [-] {query_stem}: {findings_count} finding(s), passed through unverified")

            out_file = presence_only_out_dir / f"{query_stem}.json"
            with open(out_file, 'w') as f:
                json.dump(data, f, indent=2)

            presence_only_results[query_stem] = str(out_file)


        ########################################################## 4.3 .. FUTURE implementations ... adding more analysis (?)

    if timing is not None:
        timing.record("phase4.total", t_total.elapsed_ms)
        timing.save()

    ########################################################## Return a dictionary of all generated artifacts
    return {
        "binary_name": binary_path.name,
        "binary_path": str(binary_path),
        "llvm2cpg_results": llvm2cpg_results,
        "presence_only_results": presence_only_results,
    }