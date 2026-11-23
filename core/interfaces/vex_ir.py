import os
import subprocess
from pathlib import Path

def run_vex_ir(
    binary_path: Path,
    output_dir: Path,
    image: str,
    angr_settings: dict
) -> Path:
    """
    Extract VEX IR using angr inside Docker.
    Parameters
    ----------
    binary_path : Path
        Path to input binary.
    output_dir : Path
        Directory for VEX IR JSON output.
    image : str
        Docker image containing angr.
    angr_settings : dict
        Configuration settings for angr analysis.
    """
    # Binary path resolution
    binary_path = Path(binary_path).resolve()
    # Output directory resolution
    output_dir = Path(output_dir).resolve()
    # Prepare directory
    output_dir.mkdir(parents=True, exist_ok=True)
    # Ensure it's writable so the container can drop the file there
    os.chmod(output_dir, 0o777) 
    # Path to the VEX extraction script
    script_path = Path(__file__).resolve().parents[2] / "modules" / "docker_scripts" / "angr_vex_extract.py"
    # Load CFG settings
    cfg = angr_settings.get('cfg_settings', {})
    # Output file path
    output_file = output_dir / f"{binary_path.name}.vex.json"


    if not binary_path.exists():
        raise FileNotFoundError(binary_path)


    cmd = [
        "docker", "run", "--rm",
        "-v", f"{binary_path}:/input/binary:ro",
        "-v", f"{output_dir}:/output",
        "-v", f"{script_path}:/script.py:ro",
        # Use Environment Variables to match the script's os.getenv
        "-e", f"ANGR_NORMALIZE={cfg.get('normalize', True)}",
        "-e", f"ANGR_CALL_DEPTH={cfg.get('call_depth', 2)}",
        "-e", f"ANGR_KEEP_STATE={cfg.get('keep_state', True)}",
        "-e", f"ANGR_CONTEXT_SENSITIVITY_LEVEL={cfg.get('context_sensitivity_level', 2)}",
        "-e", f"ANGR_FORCE_COMPLETE_SCAN={cfg.get('force_complete_scan', True)}",
        "-e", f"ANGR_DATA_REFERENCES={cfg.get('data_references', True)}",
        image,
        "/home/angr/.venv/bin/python3",
        "/script.py"
    ]

    print(f"[*] Executing angr VEX extraction...")
    subprocess.run(cmd, check=True)

    print(f"[+] VEX extraction complete.")
    
    return output_file