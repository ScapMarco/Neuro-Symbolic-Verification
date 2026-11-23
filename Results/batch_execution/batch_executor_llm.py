import os
import time
import logging
import traceback
import pandas as pd
import json, re
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import Optional

from llm_client import LLMClient

logger = logging.getLogger(__name__)

# ── LLM Response dataclass ────────────────────────────────────────────────────

@dataclass
class LLMPrediction:
    verdict: str
    confidence: str
    reasoning: str
    raw_response: str
    error: Optional[str] = None


# ── Pre-prompt templates ──────────────────────────────────────────────────────

ASM_SYSTEM_PROMPT = """\
You are a binary security analyst specialising in CWE-121 stack-based buffer overflow detection.

You will be given the disassembled assembly code of a single C function extracted from a compiled binary.
Your task is to determine whether the function contains a stack-based buffer overflow vulnerability.

Respond ONLY with a JSON object — no markdown, no preamble — in exactly this schema:
{
  "verdict":    "VULNERABLE" | "NOT_VULNERABLE" | "UNKNOWN",
  "confidence": "HIGH" | "MEDIUM" | "LOW",
  "reasoning":  "<one or two sentences explaining the key indicator(s)>"
}

Guidelines:
- Analyse the code to determine whether a stack-based buffer overflow is possible.
- If the code is too short or ambiguous to decide, use verdict "UNKNOWN" with LOW confidence.
- Do not invent details not present in the code.
"""

VEX_SYSTEM_PROMPT = """\
You are a binary security analyst specialising in CWE-121 stack-based buffer overflow detection.

You will be given the VEX IR (Valgrind Intermediate Representation) of a single C function
lifted from a compiled binary. VEX IR is an SSA-like low-level IR used by tools such as angr/pyvex.

Your task is to determine whether the function contains a stack-based buffer overflow vulnerability.

Respond ONLY with a JSON object — no markdown, no preamble — in exactly this schema:
{
  "verdict":    "VULNERABLE" | "NOT_VULNERABLE" | "UNKNOWN",
  "confidence": "HIGH" | "MEDIUM" | "LOW",
  "reasoning":  "<one or two sentences explaining the key indicator(s)>"
}

Guidelines:
- Analyse the IR to determine whether a stack-based buffer overflow is possible.
- If the IR is too fragmentary or ambiguous to decide, use verdict "UNKNOWN" with LOW confidence.
- Do not invent details not present in the IR.
"""

ASM_USER_TEMPLATE = "Analyse the following assembly code and predict whether it is vulnerable:\n\n{code}"
VEX_USER_TEMPLATE = "Analyse the following VEX IR and predict whether it is vulnerable:\n\n{code}"


# ── Abstract LLM base class ───────────────────────────────────────────────────

class BaseLLM(ABC):
    max_retries: int   = 3
    retry_delay: float = 2.0
    max_tokens:  int   = 512
    temperature: float = 0.0

    def predict_from_assembly(self, asm_code: str) -> LLMPrediction:
        return self._predict(
            system_prompt=ASM_SYSTEM_PROMPT,
            user_prompt=ASM_USER_TEMPLATE.format(code=asm_code),
        )

    def predict_from_vex_ir(self, vex_code: str) -> LLMPrediction:
        return self._predict(
            system_prompt=VEX_SYSTEM_PROMPT,
            user_prompt=VEX_USER_TEMPLATE.format(code=vex_code),
        )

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
        # Strip <think>...</think> blocks (qwen3 thinking mode)
        clean = re.sub(r"<think>.*?</think>", "", raw, flags=re.DOTALL).strip()

        # Strip markdown fences
        clean = re.sub(r"```(?:json)?|```", "", clean).strip()

        match = re.search(r"\{.*?\}", clean, re.DOTALL)
        if not match:
            print(f"  [DEBUG] JSON block not found. Raw response was:\n{raw}\n")
            return LLMPrediction(
                verdict="UNKNOWN",
                confidence="LOW",
                reasoning="Could not locate JSON in response.",
                raw_response=raw,
                error="json_not_found",
            )

        try:
            data = json.loads(match.group())
        except json.JSONDecodeError as e:
            print(f"  [DEBUG] JSON parse error: {e}")
            print(f"  [DEBUG] Matched block was:\n{match.group()}\n")
            print(f"  [DEBUG] Full raw response was:\n{raw}\n")
            return LLMPrediction(
                verdict="UNKNOWN",
                confidence="LOW",
                reasoning="JSON parse error.",
                raw_response=raw,
                error=str(e),
            )

        verdict    = str(data.get("verdict",    "UNKNOWN")).upper()
        confidence = str(data.get("confidence", "LOW")).upper()
        reasoning  = str(data.get("reasoning",  ""))

        if verdict not in {"VULNERABLE", "NOT_VULNERABLE", "UNKNOWN"}:
            verdict = "UNKNOWN"
        if confidence not in {"HIGH", "MEDIUM", "LOW"}:
            confidence = "LOW"

        return LLMPrediction(
            verdict=verdict,
            confidence=confidence,
            reasoning=reasoning,
            raw_response=raw,
        )

    @abstractmethod
    def _call(self, system_prompt: str, user_prompt: str) -> str: ...


# ── Local Ollama backend ──────────────────────────────────────────────────────

class LocalLLM(BaseLLM):
    """
    Concrete LLM backend using a local Ollama instance via LLMClient.
    Supports any model served by Ollama (mistral, codellama:34b, qwen3-coder:30b, …).
    Uses /api/chat with proper system/user role separation and JSON schema enforcement.
    """

    def __init__(
        self,
        model: str = "qwen3-coder:30b",
        host: str = "http://localhost:11434",
    ):
        self.client = LLMClient(model=model, host=host)

    def _call(self, system_prompt: str, user_prompt: str) -> str:
        return self.client.generate_with_system(system_prompt, user_prompt)


# ── Prediction serialisation helpers ─────────────────────────────────────────

def _pred_to_str(pred: LLMPrediction) -> str:
    if pred.error and pred.verdict == "UNKNOWN":
        return f"<ERROR: {pred.error}>"
    return f"{pred.verdict} | {pred.confidence} | {pred.reasoning}"


# ── Core runner ───────────────────────────────────────────────────────────────

def run_predictions(
    df: pd.DataFrame,
    llm: BaseLLM,
    output_csv: str = "findings_llm_predictions.csv",
    resume: bool = True,
    checkpoint_every: int = 10,
) -> pd.DataFrame:

    out = df.copy()

    already_done: set = set()
    if resume and os.path.isfile(output_csv):
        try:
            done_df = pd.read_csv(output_csv)
            if "identifier" in done_df.columns and "finding_id" in done_df.columns:
                already_done = set(zip(done_df["identifier"], done_df["finding_id"]))
                print(f"[resume] {len(already_done)} rows already done, skipping.")
            else:
                print("[warn] cannot safely resume without both keys.")
        except Exception:
            pass

    if "llm_pred_asm" not in out.columns:
        out["llm_pred_asm"] = ""
    if "llm_pred_vex" not in out.columns:
        out["llm_pred_vex"] = ""

    if "llm_prediction_time_asm_sec" not in out.columns:
        out["llm_prediction_time_asm_sec"] = None

    if "llm_prediction_time_vex_sec" not in out.columns:
        out["llm_prediction_time_vex_sec"] = None

    total = len(out)

    for idx, row in out.iterrows():
        row_key = (row.get("identifier"), row.get("finding_id"))

        if row_key in already_done:
            continue

        asm_val = row.get("asm", "")
        vex_val = row.get("vex_ir", "")

        asm_is_error = isinstance(asm_val, str) and asm_val.startswith("<")
        vex_is_error = isinstance(vex_val, str) and vex_val.startswith("<")

        print(f"[{idx+1}/{total}] id={row_key}  asm_ok={not asm_is_error}  vex_ok={not vex_is_error}")

        if asm_is_error:
            pred_asm_str = "<SKIPPED: upstream asm error>"
            asm_elapsed_time = None
        else:

            start_time = time.perf_counter()

            try:
                pred_asm = llm.predict_from_assembly(str(asm_val))
                pred_asm_str = _pred_to_str(pred_asm)
            except Exception:
                pred_asm_str = f"<ERROR: {traceback.format_exc(limit=1).strip()}>"
            finally:
                asm_elapsed_time = time.perf_counter() - start_time


        if vex_is_error:
            pred_vex_str = "<SKIPPED: upstream vex error>"
            vex_elapsed_time = None
        else:

            start_time = time.perf_counter()

            try:
                pred_vex = llm.predict_from_vex_ir(str(vex_val))
                pred_vex_str = _pred_to_str(pred_vex)
            except Exception:
                pred_vex_str = f"<ERROR: {traceback.format_exc(limit=1).strip()}>"
            finally:
                vex_elapsed_time = time.perf_counter() - start_time


        out.at[idx, "llm_pred_asm"] = pred_asm_str
        out.at[idx, "llm_pred_vex"] = pred_vex_str
        out.at[idx, "llm_prediction_time_asm_sec"] = asm_elapsed_time
        out.at[idx, "llm_prediction_time_vex_sec"] = vex_elapsed_time

        # ── Visual feedback ──
        print(f"  ASM → {pred_asm_str}")
        if asm_elapsed_time is None:
            print("    Time: N/A")
        else:
            print(f"    Time: {asm_elapsed_time:.3f} s")

        print(f"  VEX → {pred_vex_str}")

        if vex_elapsed_time is None:
            print("    Time: N/A")
        else:
            print(f"    Time: {vex_elapsed_time:.3f} s")

        print()

        if (idx + 1) % checkpoint_every == 0:
            out.to_csv(output_csv, index=False)
            print(f"  [checkpoint] saved → {output_csv}")

    out.to_csv(output_csv, index=False)
    print(f"\n Done. Saved {len(out)} rows → {output_csv}")

    _print_summary(out, output_csv)
    return out


# ── Summary ───────────────────────────────────────────────────────────────────

def _print_summary(df: pd.DataFrame, output_csv: str) -> None:
    total = len(df)

    def _count(col, tag):
        return int(df[col].apply(lambda v: isinstance(v, str) and tag in v).sum())

    def _is_error(v):
        return isinstance(v, str) and v.startswith("<")

    asm_vuln     = _count("llm_pred_asm", "VULNERABLE")
    asm_not_vuln = _count("llm_pred_asm", "NOT_VULNERABLE")
    asm_unknown  = _count("llm_pred_asm", "UNKNOWN")
    asm_errors   = int(df["llm_pred_asm"].apply(_is_error).sum())

    vex_vuln     = _count("llm_pred_vex", "VULNERABLE")
    vex_not_vuln = _count("llm_pred_vex", "NOT_VULNERABLE")
    vex_unknown  = _count("llm_pred_vex", "UNKNOWN")
    vex_errors   = int(df["llm_pred_vex"].apply(_is_error).sum())

    all_ok = (asm_errors == 0 and vex_errors == 0
              and asm_unknown == 0 and vex_unknown == 0)

    SEP  = "=" * 68
    SEP2 = "-" * 68

    print(f"\n{SEP}")
    print("  LLM PREDICTION SUMMARY")
    print(SEP)
    print(f"  Output file : {output_csv}")
    print(f"  Total rows  : {total}")
    print(SEP2)
    print(f"  {'':30s}  {'ASM':>10}  {'VEX IR':>10}")
    print(f"  {'VULNERABLE':30s}  {asm_vuln:>10}  {vex_vuln:>10}")
    print(f"  {'NOT_VULNERABLE':30s}  {asm_not_vuln:>10}  {vex_not_vuln:>10}")
    print(f"  {'UNKNOWN':30s}  {asm_unknown:>10}  {vex_unknown:>10}")
    print(f"  {'Errors / skipped':30s}  {asm_errors:>10}  {vex_errors:>10}")
    print(SEP2)
    verdict = ("  ALL OK — all rows predicted successfully."
               if all_ok else
               "  COMPLETED WITH ISSUES — check UNKNOWN / error rows above.")
    print(f"  Overall: {verdict}")
    print(SEP)


# ── Entry point ───────────────────────────────────────────────────────────────

if __name__ == "__main__":

    MODELS = ["mistral", "codellama:34b", "qwen3-coder:30b"]  # add/remove as needed

    CSV_INPUT = "5_analysis_results_cwe_121_findings_exploded_assembly_vexir_extractor.csv"

    print(f"Loading {CSV_INPUT} …")
    df = pd.read_csv(CSV_INPUT)
    print(f"  {len(df)} rows, {len(df.columns)} columns")

    for MODEL in MODELS:
        MODEL_SLUG = MODEL.replace(":", "-")
        CSV_OUTPUT = f"6_analysis_results_cwe_121_findings_exploded_llm_predictions_{MODEL_SLUG}.csv"

        print(f"\n{'#'*70}")
        print(f"# MODEL: {MODEL}  →  {CSV_OUTPUT}")
        print(f"{'#'*70}\n")

        llm = LocalLLM(model=MODEL, host="http://localhost:11434")
        run_predictions(df, llm=llm, output_csv=CSV_OUTPUT, resume=True)