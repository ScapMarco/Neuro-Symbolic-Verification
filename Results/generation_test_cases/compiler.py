import subprocess
from dataclasses import dataclass
from typing import Optional


@dataclass
class CompileResult:
    success: bool
    binary_path: Optional[str]
    stdout: str
    stderr: str
    returncode: int
    timed_out: bool = False


def compile_c_file(source_path: str, binary_path: str, timeout_s: int = 30) -> CompileResult:
    cmd = ["gcc", source_path, "-Wall", "-O0", "-fno-builtin",
           "-D_FORTIFY_SOURCE=0", "-fno-stack-protector", "-o", binary_path]
    try:
        proc = subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            timeout=timeout_s,
        )
        return CompileResult(
            success=(proc.returncode == 0),
            binary_path=binary_path if proc.returncode == 0 else None,
            stdout=proc.stdout,
            stderr=proc.stderr,
            returncode=proc.returncode,
        )
    except subprocess.TimeoutExpired as e:
        return CompileResult(
            success=False,
            binary_path=None,
            stdout=e.stdout or "",
            stderr=(e.stderr or "") + "\n[TIMEOUT] compilation exceeded time limit",
            returncode=-1,
            timed_out=True,
        )


def verify_elf(binary_path: str) -> bool:
    """Cheap assertion that gcc actually produced a Linux ELF binary."""
    try:
        with open(binary_path, "rb") as f:
            magic = f.read(4)
        return magic == b"\x7fELF"
    except OSError:
        return False