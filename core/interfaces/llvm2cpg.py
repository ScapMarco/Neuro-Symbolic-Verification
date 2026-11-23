from pathlib import Path
import subprocess
import os
from core.utils.timing import Timer


def run_llvm2cpg(
    bitcode_path: Path,
    output_dir: Path,
    image: str,
    workdir: str,
) -> Path:
    """
    Run llvm2cpg inside Docker to generate a CPG from LLVM bitcode.

    Parameters
    ----------
    bitcode_path : Path
        Path to the input .bc file.
    output_dir : Path
        Directory where the generated CPG will be stored.
    image : str
        Docker image name for llvm2cpg.
    workdir : str
        Working directory inside the container.

    Returns
    -------
    Path
        Path to the generated CPG file (.bin.zip).
    """
    bitcode_path = Path(bitcode_path).resolve()
    output_dir = Path(output_dir).resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    if not bitcode_path.exists():
        raise FileNotFoundError(f"Bitcode file not found: {bitcode_path}")

    binary_stem = bitcode_path.stem
    output_name = f"cpg_{binary_stem}_llvm2cpg.bin.zip"
    output_path = output_dir / output_name

    container_bc = f"/input/{bitcode_path.name}"
    container_out = f"/output/{output_name}"

    inner_cmd = (
        f"cd {workdir} && "
        f"./llvm2cpg -output={container_out} {container_bc}"
    )

    cmd = [
        "docker", "run", "--rm",
        "--user", f"{os.getuid()}:{os.getgid()}",
        "-v", f"{bitcode_path}:{container_bc}:ro",
        "-v", f"{output_dir}:/output",
        image,
        "bash", "-lc",
        inner_cmd,
    ]

    with Timer() as t:
        subprocess.run(cmd, check=True)

    if not output_path.exists():
        raise RuntimeError("llvm2cpg did not produce a CPG file")

    return {"cpg_path": output_path, "timing_ms": t.elapsed_ms}
