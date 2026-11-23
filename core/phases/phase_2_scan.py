from pathlib import Path
from modules.static_scan.joern_runner import run_joern_queries

def phase_2_static_analysis(binary_name: str, phase_1_results: dict, data_dir: Path, docker_settings: dict, root_path: Path, query_filter: list[str] | None = None, timing=None):
    """
    Phase 2: Run Static Analysis over the Phase 1 results
    """
    print("\n[#] Phase 2: Static Analysis over Phase 1 results\n")

    ########################################################## Settings
    query_templates = root_path / "templates" / "joern_queries" # Path to Joern query templates
    llvm_cpg_path = phase_1_results["llvm_cpg_path"]            # Path to LLVM-based CPG generated in Phase 1

    ########################################################## 2.1 Joern (LLVM)
    print("\n[*] Stage 2.1: Running Joern queries on LLVM-based CPG")
    joern_llvm_results = run_joern_queries(
        cpg_path=Path(llvm_cpg_path), 
        binary_name=binary_name, 
        cpg_kind="llvm2cpg",
        queries_dir=query_templates, 
        output_root=data_dir/"joern", 
        image=docker_settings["joern"]["image"], 
        workdir=docker_settings["joern"]["workdir"],
        query_filter=query_filter, 
        timing=timing
    )

    if timing is not None:
        timing.save()

    ########################################################## Return a dictionary of all generated artifacts
    return {
        "joern_llvm_results": joern_llvm_results,
    }