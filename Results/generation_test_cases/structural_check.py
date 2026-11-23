"""
structural_check.py

Fast, non-LLM sanity checks on generated C source, run BEFORE compiling.

Checks the bad/good contract structurally (cheaply, via regex) so we never
burn a compile attempt -- let alone a verify call -- on code that obviously
doesn't even have the right shape. The external-input check is CONDITIONAL
on the CWE profile: some CWEs (e.g. CWE-560, CWE-337, CWE-332, CWE-338) are
inherently constant/literal-value mistakes, not input-taint bugs, so
requiring argv/getenv/stdin for those would reject genuinely correct samples.

argv_only (new): for CWEs that must be driven specifically by argv (not any
external input, and not heap-allocated buffers -- e.g. CWE-121 stack-based
buffer overflow), a stricter gate additionally requires argv indexing and a
local (stack) array declaration inside function_bad, and rejects malloc/
calloc/realloc there.

This does NOT check compilability (gcc's job) and does NOT check deep
semantic correctness of the CWE/taint relationship (the verifier's job,
run only after successful compilation).
"""

import re
from dataclasses import dataclass


@dataclass
class StructuralCheckResult:
    ok: bool
    reason: str = ""


def clean_llm_code_output(raw: str) -> str:
    """Strip <think>...</think> blocks and markdown code fences."""
    clean = re.sub(r"<think>.*?</think>", "", raw, flags=re.DOTALL)
    clean = re.sub(r"```(?:c|cpp)?", "", clean)
    return clean.strip()


# matches e.g. "function_bad(", "function_bad_umask(", "void function_bad_x(int argc..."
FUNCTION_BAD_DEF_RE = re.compile(r"\bfunction_bad\w*\s*\(")
FUNCTION_GOOD_DEF_RE = re.compile(r"\bfunction_good\w*\s*\(")

EXTERNAL_INPUT_RE = re.compile(
    r"\bargv\b|\bgetenv\s*\(|\bfgets\s*\(|\bscanf\s*\(|\bread\s*\(|\bgetchar\s*\("
)

# argv_only-specific checks
ARGV_INDEX_RE = re.compile(r"\bargv\s*\[")
DISALLOWED_INPUT_FOR_ARGV_ONLY_RE = re.compile(
    r"\bgetenv\s*\(|\bscanf\s*\(|\bfgets\s*\(|\bgetchar\s*\(|\bstdin\b"
)
HEAP_ALLOC_RE = re.compile(r"\b(malloc|calloc|realloc)\s*\(")
STACK_BUF_DECL_RE = re.compile(r"\bchar\s+\w+\s*\[\s*[^\]]+\]\s*;")


def structural_check(code: str, sink: str, requires_external_input: bool = True,
                     strict_sink_scope: bool = False, argv_only: bool = False) -> StructuralCheckResult:
    if not code or not code.strip():
        return StructuralCheckResult(ok=False, reason="empty_output")

    if "#include" not in code:
        return StructuralCheckResult(ok=False, reason="no_includes")

    if not re.search(r"\bint\s+main\s*\(", code) and not re.search(r"\bvoid\s+main\s*\(", code):
        return StructuralCheckResult(ok=False, reason="no_main")

    if "```" in code:
        return StructuralCheckResult(ok=False, reason="markdown_fence_leaked")

    bad_match = FUNCTION_BAD_DEF_RE.search(code)
    good_match = FUNCTION_GOOD_DEF_RE.search(code)

    if not bad_match:
        return StructuralCheckResult(ok=False, reason="no_function_bad")
    if not good_match:
        return StructuralCheckResult(ok=False, reason="no_function_good")

    bad_name = _extract_function_name(code, bad_match.start())
    good_name = _extract_function_name(code, good_match.start())

    main_body = _extract_main_body(code)
    if main_body is None:
        return StructuralCheckResult(ok=False, reason="main_body_not_found")

    if bad_name not in main_body:
        return StructuralCheckResult(ok=False, reason="function_bad_not_called_from_main")
    if good_name not in main_body:
        return StructuralCheckResult(ok=False, reason="function_good_not_called_from_main")

    # sink must appear at least twice overall (once in bad, once in good) --
    # cheap proxy check; exact per-function attribution is the verifier's job
    sink_occurrences = len(re.findall(rf"\b{re.escape(sink)}\s*\(", code))
    if sink_occurrences < 2:
        return StructuralCheckResult(ok=False, reason="sink_not_in_both_functions")

    if requires_external_input and not EXTERNAL_INPUT_RE.search(code):
        return StructuralCheckResult(ok=False, reason="no_external_input_source")


    if strict_sink_scope:
        for fname in (bad_name, good_name):
            body = _extract_function_body(code, fname)
            if body is None:
                return StructuralCheckResult(ok=False, reason=f"{fname}_body_not_found")
            if _count_calls(body, sink) != 1:
                return StructuralCheckResult(ok=False, reason=f"sink_not_exactly_once_in_{fname}")
            for other in STRICT_BUFFER_FAMILY:
                if other != sink and _count_calls(body, other) > 0:
                    return StructuralCheckResult(ok=False, reason=f"extra_buffer_call_{other}_in_{fname}")

    if argv_only:
        argv_check = check_argv_only_and_stack(code, bad_name, good_name)
        if not argv_check.ok:
            return argv_check

    return StructuralCheckResult(ok=True)


def check_argv_only_and_stack(code: str, bad_name: str, good_name: str) -> StructuralCheckResult:
    """Extra gate for argv_only CWEs (e.g. CWE-121): the file must use argv
    indexing, must not use any other external-input source, and
    function_bad's destination buffer must be a local stack array, never
    heap-allocated."""
    if not ARGV_INDEX_RE.search(code):
        return StructuralCheckResult(ok=False, reason="no_argv_indexing_found")

    if DISALLOWED_INPUT_FOR_ARGV_ONLY_RE.search(code):
        return StructuralCheckResult(ok=False, reason="non_argv_input_source_used")

    bad_body = _extract_function_body(code, bad_name)
    if bad_body is None:
        return StructuralCheckResult(ok=False, reason=f"{bad_name}_body_not_found")

    if HEAP_ALLOC_RE.search(bad_body):
        return StructuralCheckResult(ok=False, reason="heap_alloc_in_function_bad_not_stack_based")

    if not STACK_BUF_DECL_RE.search(bad_body):
        return StructuralCheckResult(ok=False, reason="no_local_stack_array_in_function_bad")

    good_body = _extract_function_body(code, good_name)
    if good_body is None:
        return StructuralCheckResult(ok=False, reason=f"{good_name}_body_not_found")

    if HEAP_ALLOC_RE.search(good_body):
        return StructuralCheckResult(ok=False, reason="heap_alloc_in_function_good_not_stack_based")

    return StructuralCheckResult(ok=True)


def _extract_function_name(code: str, def_start_idx: int) -> str:
    """Given the start index of a regex match like 'function_bad_umask(',
    return the bare function name up to (not including) the '('."""
    tail = code[def_start_idx:]
    m = re.match(r"(\w+)\s*\(", tail)
    return m.group(1) if m else ""


def _extract_main_body(code: str) -> str | None:
    """Extract the text of main()'s body via brace matching, so we check
    calls *inside* main rather than anywhere in the file."""
    m = re.search(r"\b(?:int|void)\s+main\s*\([^)]*\)\s*\{", code)
    if not m:
        return None

    start = m.end() - 1  # index of the opening '{'
    depth = 0
    for i in range(start, len(code)):
        if code[i] == "{":
            depth += 1
        elif code[i] == "}":
            depth -= 1
            if depth == 0:
                return code[start:i + 1]
    return None

STRICT_BUFFER_FAMILY = ["strcpy", "strncpy", "strcat", "strncat", "memcpy", "memmove",
                        "sprintf", "snprintf", "scanf", "sscanf", "fscanf", "fgets",
                        "gets", "read", "recv"]


def _count_calls(body: str, name: str) -> int:
    return len(re.findall(rf"\b{re.escape(name)}\s*\(", body))


def _extract_function_body(code: str, name: str) -> str | None:
    """Body of a function *definition* (name(...) { ... }), via brace matching."""
    m = re.search(rf"\b{re.escape(name)}\s*\([^)]*\)\s*\{{", code)
    if not m:
        return None
    start = m.end() - 1
    depth = 0
    for i in range(start, len(code)):
        if code[i] == "{":
            depth += 1
        elif code[i] == "}":
            depth -= 1
            if depth == 0:
                return code[start:i + 1]
    return None