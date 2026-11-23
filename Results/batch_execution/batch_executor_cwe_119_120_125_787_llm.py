import os
import time
import logging
import traceback
import hashlib
import random
import string
import csv as csv_module
import pandas as pd
import json, re
from abc import ABC, abstractmethod
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from typing import Optional

from llm_client import LLMClient

logger = logging.getLogger(__name__)

# ── Run settings ──────────────────────────────────────────────────────────────

ANON_VERSION      = "anon-v3"   # change whenever you change any anonymisation or prompt rule
ANON_SALT         = "anon-v3"   # fixed string; changing it changes every random name
REBASE_ADDRESSES  = True        # rewrite code addresses as offsets from the function entry
SAVE_ANON_TEXT    = True        # store the exact anonymised text sent to the LLM in the CSV
PREVIEW_N         = 3           # print this many anonymised samples per representation
PARALLEL_REPS     = False       # True: run asm/vex/llvm of one row concurrently.
                                # Needs OLLAMA_NUM_PARALLEL>=3 on the server, and the per-representation
                                # timing columns will be inflated by contention.
SMOKE_N           = None        # e.g. 6 -> run only the first 6 rows into a separate "_smoke" file

# libc and compiler symbols that stay visible, because they are real analysis signals
SAFE_EXTERNALS = {
    "strcpy", "strncpy", "strcat", "strncat", "memcpy", "memmove", "memset",
    "sprintf", "snprintf", "vsprintf", "printf", "scanf", "sscanf", "gets",
    "fgets", "read", "recv", "puts", "strlen", "malloc", "calloc", "realloc",
    "free", "alloca", "main", "__stack_chk_fail",
}

# residual label hints, used only to FLAG rows after anonymisation, never to rename
RESIDUAL_LEAK = re.compile(r"(?i)(cwe\d+|juliet|testcase|\bgood|\bbad|_good|_bad|goodg2b|goodb2g)")


# ── Deterministic, per-function random names ──────────────────────────────────

class NameFactory:
    """Same (sample_id, function_role, representation) always yields the same names."""

    def __init__(self, sample_id, function_role, representation):
        seed_src = f"{ANON_SALT}|{sample_id}|{function_role}|{representation}"
        digest = hashlib.sha256(seed_src.encode()).digest()
        self.rng = random.Random(int.from_bytes(digest[:8], "big"))
        self.map: dict = {}
        self.taken: set = set()

    def get(self, key: str) -> str:
        if key not in self.map:
            while True:
                name = "".join(self.rng.choices(string.ascii_lowercase, k=8))
                if name not in self.taken:
                    break
            self.taken.add(name)
            self.map[key] = name
        return self.map[key]


def _strip_strings(code: str) -> str:
    return re.sub(r'"[^"\n]*"', '"str"', code)


def _rebase_addresses(code: str) -> str:
    """Rewrite code addresses as offsets from the lowest instruction address in the text."""
    starts = [int(a, 16) for a in re.findall(r"^\s*(?:0x)?([0-9a-fA-F]{4,}):", code, flags=re.M)]
    starts += [int(a, 16) for a in re.findall(r"IMark\(0x([0-9a-fA-F]+)", code)]
    if not starts:
        return code
    base = min(starts)
    span = 0x200000

    def lit(m):
        v = int(m.group(1), 16)
        return f"0x{v - base:x}" if base <= v < base + span else m.group(0)

    code = re.sub(r"0x([0-9a-fA-F]+)", lit, code)

    def lead(m):
        v = int(m.group(2), 16)
        return f"{m.group(1)}0x{v - base:x}:" if base <= v < base + span else m.group(0)

    return re.sub(r"^(\s*)([0-9a-fA-F]{4,}):", lead, code, flags=re.M)


# ── LLVM IR ───────────────────────────────────────────────────────────────────

def anonymize_llvm_ir(code: str, nf: NameFactory) -> str:
    code = re.sub(r"^\s*(source_filename|; ModuleID|target datalayout|target triple).*$", "", code, flags=re.M)
    code = re.sub(r"^\s*attributes\s+#\d+.*$", "", code, flags=re.M)     # attribute groups
    code = re.sub(r"^\s*!.*$", "", code, flags=re.M)                     # metadata nodes
    code = re.sub(r",?\s*!\w+(\s+!?\d+)?", "", code)                     # !dbg and similar attachments
    code = re.sub(r";.*$", "", code, flags=re.M)                         # comments
    code = re.sub(r'c"[^"\n]*"', 'c"str"', code)                         # constant byte strings
    code = _strip_strings(code)

    # Names DEFINED in this text (the function itself, locally defined globals) are
    # sample-specific. External libc/compiler symbols (@strncat, @wcsncpy, @fread, ...) are
    # real analysis signals and are kept as they are.
    defined = set(re.findall(r"^\s*define\b[^\n]*?@([\w.$]+)\s*\(", code, flags=re.M))
    defined |= set(re.findall(r"^@([\w.$]+)\s*=\s*(?!external)", code, flags=re.M))

    def glob(m):
        name = m.group(1)
        if name.startswith("llvm.") or name.isdigit():
            return m.group(0)
        if name in defined or name.startswith(("function_", "__const.", ".str")):
            return "@" + nf.get("@" + name)
        return m.group(0)
    code = re.sub(r"@([A-Za-z_.$][\w.$]*)", glob, code)

    def local(m):
        name = m.group(1)
        return m.group(0) if name.isdigit() else "%" + nf.get("%" + name)
    code = re.sub(r"%([A-Za-z_.$][\w.$]*)", local, code)

    def label(m):   # same key as the references (%name), so definitions and uses stay consistent
        return nf.get("%" + m.group(1)) + ":"
    code = re.sub(r"^([A-Za-z_.$][\w.$]*):", label, code, flags=re.M)

    return re.sub(r"\n{3,}", "\n\n", code).strip()


# ── Assembly ──────────────────────────────────────────────────────────────────

_REG = re.compile(
    r"^(?:[re]?[a-d]x|[a-d][lh]|[re]?[sd]il?|[re]?[sb]pl?|[re]ip|r\d+[dwb]?|[xyz]mm\d+|"
    r"[cdefgs]s|x\d+|w\d+|sp|lr|pc)$", re.I)

def anonymize_asm(code: str, nf: NameFactory) -> str:
    if REBASE_ADDRESSES:
        code = _rebase_addresses(code)
    code = re.sub(r"^\s*\.(file|ident|section|type|size|globl|p2align).*$", "", code, flags=re.M)
    code = re.sub(r"(#|;).*$", "", code, flags=re.M)
    code = _strip_strings(code)

    names = set(re.findall(r"^([A-Za-z_.$][\w.$]*):", code, flags=re.M))
    names |= set(re.findall(r"<([A-Za-z_.$][\w.$]*?)(?:@plt)?(?:\+0x[0-9a-fA-F]+)?>", code))
    names |= {t.split("@")[0] for t in
              re.findall(r"\b(?:call|jmp|j[a-z]+|bl|b)\s+([A-Za-z_.$][\w.$@]*)", code)}
    names = {n for n in names if n not in SAFE_EXTERNALS and not _REG.match(n)}

    for n in sorted(names, key=len, reverse=True):          # longest first avoids partial overlaps
        code = re.sub(rf"(?<![\w.$]){re.escape(n)}(?![\w$])", nf.get(n), code)
    return re.sub(r"\n{3,}", "\n\n", code).strip()


# ── VEX IR ────────────────────────────────────────────────────────────────────

_VEX_KEEP = re.compile(
    r"^(?:Block|jk|t\d+|Ity_\w+|Iop_\w+|Ijk_\w+|Ico_\w+|Iex_\w+|Ist_\w+|Iend_\w+|"
    r"[A-Z][A-Za-z]*\d+\w*|"                                   # Add64, CmpEQ64, LDle, etc. with width suffix
    r"IRSB|IMark|AbiHint|NoOp|IR|NEXT|GET|PUT|LDle|STle|LDbe|STbe|ITE|CAS|LL|SC|DIRTY|MBE|Mux0X|"
    r"If|if|Exit|goto|Boring|Call|Ret|Sys\w*|Yield|NoDecode|"
    r"[re]?[a-d]x|[a-d][lh]|[re]?[sd]il?|[re]?[sb]pl?|[re]ip|r\d+[dwb]?|[xyz]mm\d+|st\d+|mm\d+|"
    r"cc_\w+|offset|guest_\w+|d|ldt|gdt|fs|gs|cs|ds|es|ss|fpround|fc3210|ftop|sseround|emnote|"
    r"cmstart|cmlen|nraddr|ip_at_syscall|"
    r"(?:x86g|amd64g|armg|ppcg|arm64g)_\w+)$")

def anonymize_vex(code: str, nf: NameFactory) -> str:
    if REBASE_ADDRESSES:
        code = _rebase_addresses(code)
    code = _strip_strings(code)
    names = set(re.findall(r"(?<![\w$])([A-Za-z_][\w$]*)", code))
    for n in sorted(names, key=len, reverse=True):
        if n in SAFE_EXTERNALS or _VEX_KEEP.match(n):
            continue
        code = re.sub(rf"(?<![\w$]){re.escape(n)}(?![\w$])", nf.get(n), code)
    return code.strip()


def has_residual_leak(code: str) -> bool:
    return bool(RESIDUAL_LEAK.search(code))


# ── LLM Response dataclass ────────────────────────────────────────────────────

@dataclass
class LLMPrediction:
    verdict: str
    confidence: str
    reasoning: str
    raw_response: str
    error: Optional[str] = None


# ── Pre-prompt templates (generic across CWE-119/120/125/787) ────────────────

BASE_SYSTEM_PROMPT = """\
You are a program analysis assistant. You will be given the {rep_name} of one function from a compiled C program.

{rep_description}

Assess whether the function contains an out-of-bounds memory access, meaning a read or a write
outside the bounds of a buffer or object. Functions you receive may or may not contain such a defect.
Judge only from the code you are given.

Respond with a JSON object only, with no other text, using exactly these keys in this order:
{{
  "verdict":    "VULNERABLE" | "NOT_VULNERABLE" | "UNKNOWN",
  "confidence": "HIGH" | "MEDIUM" | "LOW",
  "reasoning":  "<one or two sentences (max 40 words) naming the key indicator(s)>"
}}

Rules:
- Use VULNERABLE only if you can point to a specific access that can exceed its bounds.
- Use NOT_VULNERABLE only if the accesses you found stay within their bounds.
- Use UNKNOWN with LOW confidence if the code is too incomplete to decide.
- Do not assume a defect exists, and do not assume the function is correct.
- Do not rely on names; use the operations and the sizes involved.
"""

ASM_DESCRIPTION = "The code is disassembled assembly for a single function."
VEX_DESCRIPTION = ("The code is VEX IR (Valgrind Intermediate Representation), a low-level SSA-style "
                   "representation used by tools such as angr and pyvex.")
LLVMIR_DESCRIPTION = ("The code is LLVM IR, a typed SSA-based representation with basic blocks, "
                      "alloca instructions for stack allocations, and explicit load, store and call operations.")

ASM_SYSTEM_PROMPT    = BASE_SYSTEM_PROMPT.format(rep_name="assembly code", rep_description=ASM_DESCRIPTION)
VEX_SYSTEM_PROMPT    = BASE_SYSTEM_PROMPT.format(rep_name="VEX IR", rep_description=VEX_DESCRIPTION)
LLVMIR_SYSTEM_PROMPT = BASE_SYSTEM_PROMPT.format(rep_name="LLVM IR", rep_description=LLVMIR_DESCRIPTION)

ASM_USER_TEMPLATE    = "Here is the assembly code of one function. Assess its memory safety.\n\n{code}"
VEX_USER_TEMPLATE    = "Here is the VEX IR of one function. Assess its memory safety.\n\n{code}"
LLVMIR_USER_TEMPLATE = "Here is the LLVM IR of one function. Assess its memory safety.\n\n{code}"

VALID_VERDICTS = {"VULNERABLE", "NOT_VULNERABLE", "UNKNOWN"}

# ── Abstract LLM base class ───────────────────────────────────────────────────

class BaseLLM(ABC):
    max_retries: int   = 3
    retry_delay: float = 2.0
    max_tokens:  int   = 160     # ~20 tokens verdict/confidence + ~60 reasoning, 2x margin
    temperature: float = 0.0

    def predict_from_assembly(self, asm_code: str) -> LLMPrediction:
        return self._predict(ASM_SYSTEM_PROMPT, ASM_USER_TEMPLATE.format(code=asm_code))

    def predict_from_vex_ir(self, vex_code: str) -> LLMPrediction:
        return self._predict(VEX_SYSTEM_PROMPT, VEX_USER_TEMPLATE.format(code=vex_code))

    def predict_from_llvm_ir(self, llvm_code: str) -> LLMPrediction:
        return self._predict(LLVMIR_SYSTEM_PROMPT, LLVMIR_USER_TEMPLATE.format(code=llvm_code))

    def _predict(self, system_prompt: str, user_prompt: str) -> LLMPrediction:
        last_error = None
        for attempt in range(1, self.max_retries + 1):
            try:
                raw = self._call(system_prompt, user_prompt)
                return self._parse_response(raw)
            except Exception as exc:
                last_error = exc
                logger.warning(f"LLM call attempt {attempt}/{self.max_retries} failed: {exc}")
                if attempt < self.max_retries:
                    time.sleep(self.retry_delay)

        return LLMPrediction(
            verdict="UNKNOWN",
            confidence="LOW",
            reasoning="LLM call failed after all retries.",
            raw_response="",
            error=str(last_error),
        )

    @staticmethod
    def _parse_response(raw: str) -> LLMPrediction:
        clean = re.sub(r"<think>.*?</think>", "", raw, flags=re.DOTALL).strip()
        clean = re.sub(r"```(?:json)?|```", "", clean).strip()

        # greedy: a "}" inside the reasoning text must not cut the JSON short
        match = re.search(r"\{.*\}", clean, re.DOTALL)
        if not match:
            print(f"  [DEBUG] JSON block not found. Raw response was:\n{raw}\n")
            return LLMPrediction(
                verdict="UNKNOWN", confidence="LOW",
                reasoning="Could not locate JSON in response.",
                raw_response=raw, error="json_not_found",
            )

        try:
            data = json.loads(match.group())
            if not isinstance(data, dict):
                raise ValueError("JSON is not an object")
        except (json.JSONDecodeError, ValueError) as e:
            print(f"  [DEBUG] JSON parse error: {e}")
            print(f"  [DEBUG] Matched block was:\n{match.group()}\n")
            print(f"  [DEBUG] Full raw response was:\n{raw}\n")
            return LLMPrediction(
                verdict="UNKNOWN", confidence="LOW",
                reasoning="JSON parse error.",
                raw_response=raw, error=str(e),
            )

        verdict    = str(data.get("verdict",    "UNKNOWN")).strip().upper()
        confidence = str(data.get("confidence", "LOW")).strip().upper()
        reasoning  = str(data.get("reasoning",  "")).replace("\n", " ").strip()

        if verdict not in VALID_VERDICTS:
            verdict = "UNKNOWN"
        if confidence not in {"HIGH", "MEDIUM", "LOW"}:
            confidence = "LOW"

        return LLMPrediction(verdict=verdict, confidence=confidence,
                             reasoning=reasoning, raw_response=raw)

    @abstractmethod
    def _call(self, system_prompt: str, user_prompt: str) -> str: ...


# ── JSON schema for Ollama's structured output ───────────────────────────────

VERDICT_SCHEMA = {
    "type": "object",
    "properties": {
        "verdict":    {"type": "string", "enum": ["VULNERABLE", "NOT_VULNERABLE", "UNKNOWN"]},
        "confidence": {"type": "string", "enum": ["HIGH", "MEDIUM", "LOW"]},
        "reasoning":  {"type": "string"},
    },
    "required": ["verdict", "confidence", "reasoning"],
}


# ── Local Ollama backend ──────────────────────────────────────────────────────

class LocalLLM(BaseLLM):
    def __init__(self, model: str = "qwen3-coder:30b", host: str = "http://localhost:11434"):
        self.client = LLMClient(model=model, host=host, verbose=False)

    def _call(self, system_prompt: str, user_prompt: str) -> str:
        return self.client.generate_json(
            system_prompt=system_prompt,
            user_prompt=user_prompt,
            schema=VERDICT_SCHEMA,
            no_think=True,
            num_predict=self.max_tokens,
            temperature=self.temperature,
        )


# ── Prediction serialisation helper ──────────────────────────────────────────

def _pred_to_str(pred: LLMPrediction) -> str:
    if pred.error and pred.verdict == "UNKNOWN":
        return f"<ERROR: {pred.error}>"
    return f"{pred.verdict} | {pred.confidence} | {pred.reasoning}"


def _fmt_t(t) -> str:
    return "N/A" if t is None else f"{t:.3f}s"


# ── Safe, crash-proof, atomic CSV writer ─────────────────────────────────────
# NOTE: written with escapechar="\\", so it must be READ with escapechar="\\" too.

CSV_ESCAPECHAR = "\\"

def safe_to_csv(df: pd.DataFrame, path: str):
    """Atomic write (temp file + os.replace). Never raises; a failed write leaves the
    previous checkpoint untouched."""
    tmp_path = path + ".tmp"
    try:
        df.to_csv(tmp_path, index=False, quoting=csv_module.QUOTE_ALL, escapechar=CSV_ESCAPECHAR)
        os.replace(tmp_path, path)
    except Exception:
        print(f"  [WARN] checkpoint save failed, continuing run:\n{traceback.format_exc(limit=1)}")
        if os.path.isfile(tmp_path):
            try:
                os.remove(tmp_path)
            except Exception:
                pass


# ── One representation: anonymise, then predict ──────────────────────────────

def _process_representation(raw_val, rep_name, anonymizer, predictor, row, preview_state):
    """
    Returns (prediction_string, elapsed_seconds, anonymised_text, leak_flag).
    The raw (non-anonymised) code is never sent to the LLM: if anonymisation
    fails, the row is skipped for this representation.
    """
    if not isinstance(raw_val, str):
        return f"<SKIPPED: missing {rep_name} input>", None, "", False
    if raw_val.startswith("<"):
        return f"<SKIPPED: upstream {rep_name} error>", None, "", False

    try:
        nf = NameFactory(row.get("sample_id"), row.get("function_role"), rep_name)
        anon = anonymizer(raw_val, nf)
    except Exception:
        return (f"<SKIPPED: anonymisation error {traceback.format_exc(limit=1).strip()}>",
                None, "", False)

    leak = has_residual_leak(anon)

    if preview_state.get(rep_name, 0) < PREVIEW_N:
        preview_state[rep_name] = preview_state.get(rep_name, 0) + 1
        print(f"  [PREVIEW {rep_name}] first 25 lines after anonymisation "
              f"(residual_leak={leak}):")
        print("  " + "\n  ".join(anon.splitlines()[:25]))
        print()

    start_time = time.perf_counter()
    try:
        pred_str = _pred_to_str(predictor(anon))
    except Exception:
        pred_str = f"<ERROR: {traceback.format_exc(limit=1).strip()}>"
    finally:
        elapsed = time.perf_counter() - start_time

    return pred_str, elapsed, anon, leak


# ── Resume helpers ────────────────────────────────────────────────────────────

PRED_COLS = ["llm_pred_asm", "llm_pred_vex", "llm_pred_llvmir"]
TIME_COLS = ["llm_prediction_time_asm_sec", "llm_prediction_time_vex_sec",
             "llm_prediction_time_llvmir_sec"]
ANON_COLS = ["anon_asm", "anon_vex", "anon_llvmir"]
META_COLS = ["anon_version", "anon_residual_leak"]


def _row_done(r) -> bool:
    """Done = produced with the current anon version, all 3 predictions present, none an error/skip."""
    if r.get("anon_version") != ANON_VERSION:
        return False
    for c in PRED_COLS:
        v = r.get(c)
        if not isinstance(v, str) or v.startswith("<"):   # NaN / skipped / error -> redo
            return False
    return True


# ── Core runner ───────────────────────────────────────────────────────────────

def run_predictions(
    df: pd.DataFrame,
    llm: BaseLLM,
    output_csv: str,
    resume: bool = True,
    checkpoint_every: int = 10,
) -> pd.DataFrame:

    out = df.copy().reset_index(drop=True)

    for col in PRED_COLS + TIME_COLS + META_COLS + (ANON_COLS if SAVE_ANON_TEXT else []):
        if col not in out.columns:
            out[col] = None
        out[col] = out[col].astype(object)

    # ── resume ──
    already_done: set = set()
    if resume and os.path.isfile(output_csv):
        try:
            done_df = pd.read_csv(output_csv, escapechar=CSV_ESCAPECHAR)
            if not {"sample_id", "function_role", "anon_version"}.issubset(done_df.columns):
                print("[warn] output file lacks resume columns; starting fresh.")
            else:
                n_all = len(done_df)
                done_df = done_df[done_df.apply(_row_done, axis=1)]
                done_df = done_df.drop_duplicates(["sample_id", "function_role"], keep="last")
                already_done = set(zip(done_df["sample_id"], done_df["function_role"]))
                print(f"[resume] {len(already_done)} / {n_all} rows complete "
                      f"(error/unfinished/other-version rows will be re-run).")

                merge_cols = [c for c in PRED_COLS + TIME_COLS + META_COLS + ANON_COLS
                              if c in done_df.columns and c in out.columns]
                done_idx = done_df.set_index(["sample_id", "function_role"])
                for idx, row in out.iterrows():
                    key = (row.get("sample_id"), row.get("function_role"))
                    if key in already_done:
                        for c in merge_cols:
                            out.at[idx, c] = done_idx.loc[key, c]
        except Exception:
            already_done = set()
            print(f"[warn] failed to load existing output for resume:\n{traceback.format_exc(limit=1)}")

    total = len(out)
    processed_since_ckpt = 0
    preview_state: dict = {}

    for idx, row in out.iterrows():
        row_key = (row.get("sample_id"), row.get("function_role"))

        if row_key in already_done:
            continue

        asm_val    = row.get("asm", "")
        vex_val    = row.get("vex_ir", "")
        llvmir_val = row.get("llvm_ir", "")

        print(f"[{idx+1}/{total}] id={row_key}")

        jobs = [
            (asm_val,    "asm",    anonymize_asm,      llm.predict_from_assembly),
            (vex_val,    "vex",    anonymize_vex,      llm.predict_from_vex_ir),
            (llvmir_val, "llvmir", anonymize_llvm_ir,  llm.predict_from_llvm_ir),
        ]
        if PARALLEL_REPS:
            with ThreadPoolExecutor(3) as ex:
                futs = [ex.submit(_process_representation, v, n, a, p, row, preview_state)
                        for v, n, a, p in jobs]
                results = [f.result() for f in futs]
        else:
            results = [_process_representation(v, n, a, p, row, preview_state)
                       for v, n, a, p in jobs]

        (pred_asm, t_asm, anon_asm, leak_asm), \
        (pred_vex, t_vex, anon_vex, leak_vex), \
        (pred_llvm, t_llvm, anon_llvm, leak_llvm) = results

        out.at[idx, "llm_pred_asm"]    = pred_asm
        out.at[idx, "llm_pred_vex"]    = pred_vex
        out.at[idx, "llm_pred_llvmir"] = pred_llvm
        out.at[idx, "llm_prediction_time_asm_sec"]    = t_asm
        out.at[idx, "llm_prediction_time_vex_sec"]    = t_vex
        out.at[idx, "llm_prediction_time_llvmir_sec"] = t_llvm
        out.at[idx, "anon_version"] = ANON_VERSION
        out.at[idx, "anon_residual_leak"] = ",".join(
            n for n, f in (("asm", leak_asm), ("vex", leak_vex), ("llvmir", leak_llvm)) if f)
        if SAVE_ANON_TEXT:
            out.at[idx, "anon_asm"]    = anon_asm
            out.at[idx, "anon_vex"]    = anon_vex
            out.at[idx, "anon_llvmir"] = anon_llvm

        print(f"  ASM     → {pred_asm}   ({_fmt_t(t_asm)})")
        print(f"  VEX     → {pred_vex}   ({_fmt_t(t_vex)})")
        print(f"  LLVM IR → {pred_llvm}   ({_fmt_t(t_llvm)})")
        print()

        processed_since_ckpt += 1
        if processed_since_ckpt >= checkpoint_every:
            safe_to_csv(out, output_csv)
            processed_since_ckpt = 0
            print(f"  [checkpoint] saved → {output_csv}")

    safe_to_csv(out, output_csv)
    print(f"\n Done. Saved {len(out)} rows → {output_csv}")

    _print_summary(out, output_csv)
    return out


# ── Summary ───────────────────────────────────────────────────────────────────

def _print_summary(df: pd.DataFrame, output_csv: str) -> None:
    total = len(df)

    def _count(col, tag):
        # NOT_VULNERABLE contains the substring VULNERABLE, so compare the exact leading verdict
        return int(df[col].apply(
            lambda v: isinstance(v, str) and v.split(" | ")[0].strip() == tag).sum())

    def _is_error(v):
        return isinstance(v, str) and v.startswith("<")

    cols = {"ASM": "llm_pred_asm", "VEX IR": "llm_pred_vex", "LLVM IR": "llm_pred_llvmir"}

    stats = {}
    for label, col in cols.items():
        stats[label] = {
            "VULNERABLE":     _count(col, "VULNERABLE"),
            "NOT_VULNERABLE": _count(col, "NOT_VULNERABLE"),
            "UNKNOWN":        _count(col, "UNKNOWN"),
            "Errors/skipped": int(df[col].apply(_is_error).sum()),
        }

    all_ok = all(stats[l]["Errors/skipped"] == 0 and stats[l]["UNKNOWN"] == 0 for l in cols)

    SEP, SEP2 = "=" * 78, "-" * 78
    print(f"\n{SEP}\n  LLM PREDICTION SUMMARY\n{SEP}")
    print(f"  Output file : {output_csv}")
    print(f"  Total rows  : {total}")
    print(f"  Anonymiser  : {ANON_VERSION}  (rebase addresses: {REBASE_ADDRESSES})")
    print(SEP2)
    print(f"  {'':20s}  {'ASM':>12}  {'VEX IR':>12}  {'LLVM IR':>12}")
    for row_label in ["VULNERABLE", "NOT_VULNERABLE", "UNKNOWN", "Errors/skipped"]:
        print(f"  {row_label:20s}  {stats['ASM'][row_label]:>12}  "
              f"{stats['VEX IR'][row_label]:>12}  {stats['LLVM IR'][row_label]:>12}")
    print(SEP2)

    if "anon_residual_leak" in df.columns:
        flagged = int(df["anon_residual_leak"].apply(lambda v: isinstance(v, str) and v != "").sum())
        print(f"  Rows with residual label hints after anonymisation: {flagged}")
        print(SEP2)

    if "ground_truth_label" in df.columns:
        label_counts = df["ground_truth_label"].value_counts().to_dict()
        print(f"  Ground-truth label balance: {label_counts}")
        print(SEP2)

    verdict = ("  ALL OK — all rows predicted successfully."
               if all_ok else
               "  COMPLETED WITH ISSUES — check UNKNOWN / error rows above.")
    print(f"  Overall: {verdict}")
    print(SEP)


# ── Entry point ───────────────────────────────────────────────────────────────

if __name__ == "__main__":

    MODELS = ["mistral", "codellama:34b", "qwen3-coder:30b"]  # add/remove as needed

    BASE_DIR = os.path.dirname(os.path.abspath(__file__))
    INPUT_DIR = os.path.join(BASE_DIR, "llm_tests", "input_data")
    OUTPUT_DIR = os.path.join(BASE_DIR, "llm_tests", "output_data")

    CSV_INPUT = os.path.join(INPUT_DIR, "5_analysis_results_cwe_119_120_125_787_findings_extractor.csv")

    print(f"Loading {CSV_INPUT} …")
    df = pd.read_csv(CSV_INPUT)
    print(f"  {len(df)} rows, {len(df.columns)} columns")

    # only use rows whose extraction fully succeeded
    if "extraction_ok" in df.columns:
        n0 = len(df)
        df = df[df["extraction_ok"] == True].reset_index(drop=True)
        print(f"  extraction_ok: {len(df)} / {n0} rows kept")

    if SMOKE_N:
        df = df.head(SMOKE_N)
        print(f"  SMOKE TEST: only the first {len(df)} rows")

    os.makedirs(OUTPUT_DIR, exist_ok=True)

    for MODEL in MODELS:
        MODEL_SLUG = MODEL.replace(":", "-")
        suffix = "_smoke" if SMOKE_N else ""
        CSV_OUTPUT = os.path.join(
            OUTPUT_DIR,
            f"6_analysis_results_cwe_119_120_125_787_llm_predictions_{MODEL_SLUG}_{ANON_VERSION}{suffix}.csv",
        )

        print(f"\n{'#'*70}")
        print(f"# MODEL: {MODEL}  ->  {CSV_OUTPUT}")
        print(f"{'#'*70}\n")

        llm = LocalLLM(model=MODEL, host="http://localhost:11434")
        run_predictions(df, llm=llm, output_csv=CSV_OUTPUT, resume=not SMOKE_N)