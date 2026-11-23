from pathlib import Path
from core.interfaces.retdec import run_retdec                   
from core.interfaces.llvm2cpg import run_llvm2cpg
from core.interfaces.objdump_extractor import extract_assembly_map
from core.utils.timing import TimingCollector
#from core.interfaces.rizin_ir import run_rizin_ir

def phase_1_binary_transformation(binary_path: Path, data_dir: Path, docker_settings: dict, timing=None):
    """
    Phase 1: Binary Transformation & Lifting
    """
    print("\n[#] Phase 1: Binary Transformation (Lifting, IRs, and CPGs)\n")

    ########################################################## 1.0 RetDec (binary -> LLVM bitcode, and High Level pseudo C code)
    print("\n[*] Stage 0: RetDec")
    retdec_results = run_retdec(
        binary_path=binary_path,
        output_dir=data_dir / "retdec",
        image=docker_settings["retdec"]["image"],
    )
    
    ########################################################## 1.1 CPG Generation: LLVM bitcode -> CPG (llvm2cpg)
    print("\n[*] Stage 1.1: CPG Generation (LLVM2CPG)")
    llvm2cpg_result = run_llvm2cpg(
        bitcode_path=retdec_results["bc"],
        output_dir=data_dir / "llvm2cpg",
        image=docker_settings["llvm2cpg"]["image"],
        workdir=docker_settings["llvm2cpg"]["workdir"],
    )

    llvm_cpg_path = llvm2cpg_result["cpg_path"]

    # ########################################################## 1.9 Binary -> assembly (objdump)
    print("\n[*] Stage 1.9: Assembly Extraction (objdump)")
    assembly_path = extract_assembly_map(
        binary_path=binary_path, 
        output_dir=data_dir / "obj_assembly"
    )


    if timing is not None:
        timing.record("phase1.retdec", retdec_results["timing_ms"])
        timing.record("phase1.llvm2cpg", llvm2cpg_result["timing_ms"])
        timing.record("phase1.objdump", assembly_path["timing_ms"])

    return {
        "retdec_results": retdec_results,
        "llvm_cpg_path": llvm_cpg_path,
        "assembly_path": assembly_path
    }