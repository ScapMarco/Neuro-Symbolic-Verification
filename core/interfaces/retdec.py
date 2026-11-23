from pathlib import Path
import os
import subprocess
from core.utils.timing import Timer

def run_retdec(binary_path: Path, output_dir: Path, image: str) -> dict[str, Path]:
    binary_path = Path(binary_path).resolve()
    output_dir = Path(output_dir).resolve()

    if not binary_path.is_file():
        raise FileNotFoundError(binary_path)

    output_dir.mkdir(parents=True, exist_ok=True)

    base = binary_path.name
    container_binary = f"/input/{base}"
    output_prefix = f"/output/{base}"

    cmd = [
        "docker", "run", "--rm",
        "--user", f"{os.getuid()}:{os.getgid()}",
        "-v", f"{binary_path}:{container_binary}:ro",
        "-v", f"{output_dir}:/output",
        image,
        "bash", "-lc",
        f"retdec-decompiler --output {output_prefix} {container_binary}"
    ]

    with Timer() as t:
        subprocess.run(cmd, check=True)

    artifacts = {
        "c": output_dir / base,
        "bc": output_dir / f"{base}.bc",
        "ll": output_dir / f"{base}.ll",
        "dsm": output_dir / f"{base}.dsm",
        "config": output_dir / f"{base}.config.json",
        "prefix": output_dir / base,
        "output_dir": output_dir,
        "timing_ms": t.elapsed_ms,
    }

    # Minimal correctness check
    if not artifacts["bc"].exists():
        raise RuntimeError("RetDec failed: LLVM bitcode (.bc) not produced")

    return artifacts
