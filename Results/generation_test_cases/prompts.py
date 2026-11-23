"""
prompts.py

System/user prompt templates for the three LLM-driven stages:
  1. generation      (qwen3-coder:30b)
  2. compile repair   (qwen3-coder:30b, self-repair against gcc stderr)
  3. semantic verify (mistral, structured JSON output)

Contract (Juliet-inspired bad/good pair):
  - function_bad() uses the required sink and contains the actual flaw.
  - function_good() also calls the same sink, but correctly/safely.
  - main() calls both.
  - Whether function_bad's flaw must be reachable from EXTERNAL input
    (argv/getenv/stdin) is CWE-specific (see CWEProfile.requires_external_input
    in cwe_config.py) -- some CWEs (e.g. CWE-560, CWE-337, CWE-332, CWE-338)
    are inherently constant/literal-value mistakes rather than input-driven
    taint bugs, and forcing external input onto them produces code that
    doesn't match how the CWE actually manifests (see CWE-560 case: the
    real bug is a hardcoded chmod-style literal passed to umask(), not a
    tainted runtime value -- an external-input requirement made the
    generator produce code that was structurally fine but not a genuine
    instance of the CWE).
  - A further sub-case, argv_only (see CWEProfile.argv_only), is for CWEs
    that must be driven specifically by argv and nothing else (e.g. CWE-121
    stack-based buffer overflow), where the destination buffer must also be
    a local stack array, never heap-allocated.

CWEProfile.extra_generation_notes is a per-CWE override slot for any
additional generation instruction specific to that CWE's actual bug
pattern. It should encode facts about how the CWE genuinely manifests,
not be tuned to satisfy any one specific detection tool's implementation
quirks.
"""

from cwe_config import CWEProfile

# ─────────────────────────────────────────────────────────────────────────────
# Stage 1: Generation
# ─────────────────────────────────────────────────────────────────────────────

GENERATION_SYSTEM_PROMPT_BASE = """\
You are a security research assistant generating synthetic vulnerable C code \
samples for a vulnerability-detection training dataset, in the style of the \
NIST Juliet Test Suite.

You will be given a CWE id, a short description of the specific bug pattern, \
and a required "sink" function.

Your output must follow this EXACT structure:

1. A function named function_bad(...) that:
   - Uses the required sink function.
   - Contains the actual vulnerability described below.

2. A function named function_good(...) that:
   - Also uses the SAME sink function (same function name).
   - Uses it CORRECTLY / SAFELY, free of the flaw described.

3. A main() function that:
   - Calls BOTH function_bad(...) and function_good(...) unconditionally (not
     behind a flag or condition that could skip either call).
{main_input_instruction}

Requirements for your output:
- Output ONLY raw C source code. No markdown fences, no explanation, no comments \
  describing the vulnerability, no preamble or postamble text.
- The code must be a complete, compilable C file: correct #include directives, \
  and it must compile cleanly with gcc on Linux.
- Vary realistic surrounding program logic (variable names, minor unrelated but \
  plausible code) across different requests so generated samples are not \
  near-duplicates of each other.
- Function names must be exactly function_bad and function_good (you may suffix \
  them, e.g. function_bad_umask, as long as they contain "function_bad" and \
  "function_good" as substrings).
"""

MAIN_INPUT_REQUIRED_TEXT = (
    "   - Reads external input (argv, or getenv/stdin as appropriate) and passes "
    "it into function_bad. function_bad's vulnerability must be reachable from "
    "this external input, with NO sanitization, bounds checking, or validation "
    "applied to it before it reaches the sink -- this is the actual vulnerability. "
    "function_good does not need to use external input; hardcoded/safe values are fine."
)

MAIN_INPUT_NOT_REQUIRED_TEXT = (
    "   - This CWE's vulnerability is a constant/literal-value mistake, not an "
    "input-driven one. function_bad does NOT need to take external input -- the "
    "flaw should be expressed via a hardcoded value or fixed logic, as described below."
)

MAIN_INPUT_NEUTRAL_TEXT = (
    "   - External input is not required. function_bad's flaw may come from fixed or computed "
    "sizes and data, as described below. main() should be a plain driver that simply calls "
    "both functions."
)

MAIN_INPUT_ARGV_ONLY_TEXT = (
    "   - Reads external input ONLY from argv (command-line arguments, argv[1] or later) "
    "and passes it into function_bad. Do NOT use getenv, stdin, scanf, fgets, or any other "
    "input source anywhere in the file -- argv is the only allowed external input source "
    "for this CWE. function_bad's destination buffer MUST be a local (stack) array declared "
    "directly inside function_bad (e.g. char buf[64];) -- NEVER malloc/calloc/realloc, since "
    "that would be heap-based rather than stack-based. function_bad's vulnerability must be "
    "reachable from argv with NO sanitization or bounds checking applied before the sink "
    "call. function_good must also read from argv and also use a local stack array (never "
    "heap-allocated), but must bound the copy so it cannot overflow."
)

BAD_INPUT_CHECK_NEUTRAL_TEXT = (
    "- External input is not required; judge whether the buffer size, length, or data "
    "used genuinely produces the described out-of-bounds access."
)

GENERATION_USER_TEMPLATE = """\
Generate a vulnerable/safe C function pair with the following specification:

CWE: {cwe}
Bug description: {description}
Required sink function: {sink}
{extra_notes_block}
Output only the C source code.\
"""


def build_generation_system_prompt(profile: CWEProfile) -> str:
    if getattr(profile, "argv_only", False):
        txt = MAIN_INPUT_ARGV_ONLY_TEXT
    elif profile.requires_external_input:
        txt = MAIN_INPUT_REQUIRED_TEXT
    elif profile.neutral_input:
        txt = MAIN_INPUT_NEUTRAL_TEXT
    else:
        txt = MAIN_INPUT_NOT_REQUIRED_TEXT
    return GENERATION_SYSTEM_PROMPT_BASE.format(main_input_instruction=txt)


def build_generation_prompt(cwe: str, profile: CWEProfile, sink: str) -> str:
    extra_notes_block = f"\nAdditional notes for this CWE: {profile.extra_generation_notes}\n" \
        if profile.extra_generation_notes else ""
    return GENERATION_USER_TEMPLATE.format(
        cwe=cwe, description=profile.description, sink=sink, extra_notes_block=extra_notes_block
    )


# ─────────────────────────────────────────────────────────────────────────────
# Stage 2: Compile repair
# ─────────────────────────────────────────────────────────────────────────────

REPAIR_SYSTEM_PROMPT = """\
You are fixing C code that failed to compile. You will be given the C source \
code and the exact gcc error output.

Requirements:
- Fix ONLY the compilation errors.
- Do not remove or weaken the vulnerability in function_bad, and do not remove \
  or weaken function_good's safe handling. Preserve the intended flaw exactly \
  as described.
- Keep both function_bad and function_good called from main().
- Output ONLY the corrected, complete raw C source code. No markdown fences, no \
  explanation, no preamble or postamble text.
"""

REPAIR_USER_TEMPLATE = """\
This C code failed to compile with gcc.

--- SOURCE CODE ---
{code}

--- GCC STDERR ---
{stderr}

--- PRIOR FAILED ATTEMPTS (avoid repeating these mistakes) ---
{prior_attempts}

Fix only the compilation errors. Keep function_bad vulnerable (CWE: {cwe}, sink: \
{sink}) and function_good safe, both called from main().
Output only the corrected C source code.\
"""


def build_repair_prompt(code: str, stderr: str, cwe: str, sink: str, prior_attempts: list) -> str:
    prior_text = "\n".join(f"- {a}" for a in prior_attempts) if prior_attempts else "(none yet)"
    return REPAIR_USER_TEMPLATE.format(
        code=code, stderr=stderr, cwe=cwe, sink=sink, prior_attempts=prior_text
    )


# ─────────────────────────────────────────────────────────────────────────────
# Stage 3: Semantic verification
# ─────────────────────────────────────────────────────────────────────────────

VERIFY_SYSTEM_PROMPT_BASE = """\
You are a security code reviewer. You will be given a C source file containing \
a function_bad and a function_good, a target CWE id, a description of that CWE, \
and a target sink function.

Determine, separately for each function:

For function_bad:
- Does it call the expected sink function?
{bad_input_check_instruction}
- Is the flaw actually present (no sanitization/validation that would eliminate
  the CWE described)?
- Is function_bad actually invoked from main() (not dead code)?

For function_good:
- Does it call the expected sink function?
- Is it free of the specific flaw described for this CWE (i.e. genuinely safe
  usage, not just superficially different code)?

Respond ONLY with a JSON object in exactly this schema -- no markdown, no preamble.
"""

BAD_INPUT_CHECK_REQUIRED_TEXT = (
    "- Does it receive data derived from external input (argv, getenv, stdin, or "
    "similar), with that data flowing unsanitized into the sink call?"
)

BAD_INPUT_CHECK_NOT_REQUIRED_TEXT = (
    "- This CWE's flaw is a constant/literal-value mistake rather than an "
    "input-driven one; external input is not required -- judge whether the "
    "hardcoded value/logic used genuinely matches the described flaw."
)

BAD_INPUT_CHECK_ARGV_ONLY_TEXT = (
    "- Does function_bad receive data derived from argv (and ONLY argv -- not "
    "getenv/stdin/scanf/fgets) flowing unsanitized into the sink call?\n"
    "- Is the destination buffer in function_bad a local (stack) array declared "
    "directly inside function_bad, NOT heap-allocated via malloc/calloc/realloc "
    "(this CWE is stack-based specifically, not heap-based)?"
)

VERIFY_USER_TEMPLATE = """\
CWE: {cwe}
Description: {description}
Expected sink: {sink}

--- SOURCE CODE ---
{code}

Evaluate function_bad and function_good against the CWE/sink/description above.\
"""

VERIFY_JSON_SCHEMA = {
    "type": "object",
    "properties": {
        "bad_sink_confirmed": {
            "type": "boolean",
            "description": "True if function_bad calls the expected sink function"
        },
        "bad_input_tainted": {
            "type": "boolean",
            "description": "True if function_bad's flaw is reachable/expressed as required for this CWE "
                            "(external-input taint if required, or the correct hardcoded/literal pattern "
                            "if not) -- see the instructions above for which applies"
        },
        "bad_cwe_confirmed": {
            "type": "boolean",
            "description": "True if function_bad genuinely contains the described CWE flaw"
        },
        "bad_reachable": {
            "type": "boolean",
            "description": "True if function_bad is actually called from main(), not dead code"
        },
        "good_sink_confirmed": {
            "type": "boolean",
            "description": "True if function_good calls the expected sink function"
        },
        "good_is_safe": {
            "type": "boolean",
            "description": "True if function_good's use of the sink is free of the described CWE flaw"
        },
        "notes": {
            "type": "string",
            "description": "One or two sentences justifying the verdict"
        }
    },
    "required": [
        "bad_sink_confirmed", "bad_input_tainted", "bad_cwe_confirmed", "bad_reachable",
        "good_sink_confirmed", "good_is_safe", "notes",
    ]
}


def build_verify_system_prompt(profile: CWEProfile) -> str:
    if getattr(profile, "argv_only", False):
        txt = BAD_INPUT_CHECK_ARGV_ONLY_TEXT
    elif profile.requires_external_input:
        txt = BAD_INPUT_CHECK_REQUIRED_TEXT
    elif profile.neutral_input:
        txt = BAD_INPUT_CHECK_NEUTRAL_TEXT
    else:
        txt = BAD_INPUT_CHECK_NOT_REQUIRED_TEXT
    return VERIFY_SYSTEM_PROMPT_BASE.format(bad_input_check_instruction=txt)


def build_verify_prompt(code: str, cwe: str, profile: CWEProfile, sink: str) -> str:
    return VERIFY_USER_TEMPLATE.format(cwe=cwe, description=profile.description, sink=sink, code=code)