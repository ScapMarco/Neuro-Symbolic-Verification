from pathlib import Path
import subprocess
import os

def run_angr_decompile(
    binary_path: Path,
    output_dir: Path,
    image: str,
    angr_settings: dict
) -> Path:
    """
    Extract high-level decompiled pseudo-code using angr inside Docker.
    Parameters
    ----------
    binary_path : Path
        Path to input binary.
    output_dir : Path
        Directory for decompiler JSON output.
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
    # Path to the decompiler extraction script
    script_path = Path(__file__).resolve().parents[2] / "modules" / "docker_scripts" / "angr_decompiler_extract.py"
    # Load CFG settings
    cfg = angr_settings.get('cfg_settings', {})
    # Output file path
    output_file = output_dir / f"{binary_path.name}.decompiled.json"

    if not binary_path.exists():
        raise FileNotFoundError(binary_path)

    if not script_path.exists():
        raise FileNotFoundError(script_path)

    # cmd = [
    #     "docker", "run", "--rm",
    #     "-v", f"{binary_path}:/input/binary:ro",
    #     "-v", f"{output_dir}:/output",
    #     "-v", f"{script_path}:/script.py:ro",
    #     image, 
    #     # Use angr venv Python inside container
    #     "/home/angr/.venv/bin/python3", 
    #     # Script to run
    #     "/script.py",
    #     str(angr_settings['cfg_settings']['normalize']), # Arg normalize
    #     str(angr_settings['cfg_settings']['call_depth']),  # Arg call_depth
    #     str(angr_settings['cfg_settings']['keep_state']),  # Arg keep_state
    #     str(angr_settings['cfg_settings']['context_sensitivity_level'])  # Arg context_sensitivity_level
    # ]

    cmd = [
        "docker", "run", "--rm",
        "-v", f"{binary_path}:/input/binary:ro",
        "-v", f"{output_dir}:/output",
        "-v", f"{script_path}:/script.py:ro",
        # Aligning with os.getenv inside the container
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

    print(f"[*] Executing angr decompilation...")
    subprocess.run(cmd, check=True)

    print(f"[+] Decompiled code extraction complete.")

    return output_file
