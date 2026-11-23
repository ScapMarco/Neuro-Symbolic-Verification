from pathlib import Path

from core.utils.timing import Timer


# --- Merging Imports ---
from modules.merging_strategies.symbol_reconciler import reconcile_and_enrich
from modules.merging_strategies.ir_fingerprinter import fingerprint_with_ir

def phase_3_merging(binary_name: str, 
                    binary_path: Path, 
                    phase_1_results: dict, 
                    phase_2_results: dict, 
                    data_dir: Path, 
                    root_path: Path,
                    timing=None) -> dict:
    
    print(f"\n[#] Phase 3: Merging and Improving Results\n")

    ########################################################## Settings
    symbol_map_path = phase_1_results["assembly_path"]["symbol_map_path"]              # Setup Data Map from Phase 1
    ll_ir_path = phase_1_results["retdec_results"]["ll"]

    # Final dictionary results to return
    merged_results = {
        "llvm2cpg_results_improved": {},     # Improved LLVM2CPG results
    }

    ########################################################## 3.1 LLVM2CPG Improvement with Symbol Reconciliation and Enrichment
    # --- Stage 3.1.1: Symbol Reconciliation ---
    print(f"[*] Stage 3.1.1: Healing Symbols for {binary_name}")
    if "joern_llvm_results" in phase_2_results:
        with Timer() as t1:
            reconciled_results = reconcile_and_enrich(
                joern_results=phase_2_results["joern_llvm_results"], 
                symbol_map_path=symbol_map_path,
                output_base_dir=data_dir
            )
        if timing is not None:
            timing.record("phase3.symbol_reconciliation", t1.elapsed_ms)

        
        # --- Stage 3.1.2: IR Fingerprinting ---
        print(f"[*] Stage 3.1.2: Injecting IR Context from {ll_ir_path.name}")
        with Timer() as t2:
            merged_results["llvm2cpg_results_improved"] = fingerprint_with_ir(
                reconciled_results=reconciled_results,
                ll_path=ll_ir_path
            )
        if timing is not None:
            timing.record("phase3.ir_fingerprinting", t2.elapsed_ms)
                
    
    ########################################################## Return a dictionary of all generated artifacts
    return merged_results

