"""
stages.py

The three LLM-driven stages as standalone functions:
  - generate_code()      : ask the generator model for a function_bad/function_good C pair
  - repair_code()        : ask a (possibly different) model to fix a compile error
  - verify_code()        : ask the verifier model to confirm the bad/good contract

Each function takes an LLMClient and returns a plain result object; no
file I/O or compilation happens here (see pipeline.py for orchestration).
"""

import json
import re
from dataclasses import dataclass
from typing import Optional

from llm_client import LLMClient
from cwe_config import CWEProfile
from structural_check import clean_llm_code_output
from prompts import (
    build_generation_system_prompt, build_generation_prompt,
    REPAIR_SYSTEM_PROMPT, build_repair_prompt,
    build_verify_system_prompt, VERIFY_JSON_SCHEMA, build_verify_prompt,
)


@dataclass
class VerifyResult:
    bad_sink_confirmed: bool
    bad_input_tainted: bool
    bad_cwe_confirmed: bool
    bad_reachable: bool
    good_sink_confirmed: bool
    good_is_safe: bool
    notes: str
    error: Optional[str] = None

    @property
    def bad_passed(self) -> bool:
        return self.bad_sink_confirmed and self.bad_input_tainted and self.bad_cwe_confirmed and self.bad_reachable

    @property
    def good_passed(self) -> bool:
        return self.good_sink_confirmed and self.good_is_safe

    @property
    def passed(self) -> bool:
        return self.bad_passed and self.good_passed


def generate_code(client: LLMClient, cwe: str, profile: CWEProfile, sink: str) -> str:
    system_prompt = build_generation_system_prompt(profile)
    user_prompt = build_generation_prompt(cwe, profile, sink)
    raw = client.generate_text(
        system_prompt=system_prompt,
        user_prompt=user_prompt,
        no_think=True,
        num_predict=2048,
        temperature=0.7,  # some variation wanted across the 100 samples per sink
    )
    return clean_llm_code_output(raw)


def repair_code(client: LLMClient, code: str, stderr: str, cwe: str, sink: str, prior_attempts: list) -> str:
    user_prompt = build_repair_prompt(code, stderr, cwe, sink, prior_attempts)
    raw = client.generate_text(
        system_prompt=REPAIR_SYSTEM_PROMPT,
        user_prompt=user_prompt,
        no_think=True,
        num_predict=2048,
        temperature=0.0,  # deterministic fix attempt
    )
    return clean_llm_code_output(raw)


def verify_code(client: LLMClient, code: str, cwe: str, profile: CWEProfile, sink: str) -> VerifyResult:
    system_prompt = build_verify_system_prompt(profile)
    user_prompt = build_verify_prompt(code, cwe, profile, sink)
    raw = client.generate_json(
        system_prompt=system_prompt,
        user_prompt=user_prompt,
        schema=VERIFY_JSON_SCHEMA,
        no_think=True,
        num_predict=512,
        temperature=0.0,
    )
    return _parse_verify_response(raw)


def _parse_verify_response(raw: str) -> VerifyResult:
    clean = re.sub(r"<think>.*?</think>", "", raw, flags=re.DOTALL).strip()
    clean = re.sub(r"```(?:json)?|```", "", clean).strip()

    match = re.search(r"\{.*\}", clean, re.DOTALL)
    if not match:
        return VerifyResult(
            bad_sink_confirmed=False, bad_input_tainted=False, bad_cwe_confirmed=False, bad_reachable=False,
            good_sink_confirmed=False, good_is_safe=False,
            notes="", error="json_not_found",
        )

    try:
        data = json.loads(match.group())
    except json.JSONDecodeError as e:
        return VerifyResult(
            bad_sink_confirmed=False, bad_input_tainted=False, bad_cwe_confirmed=False, bad_reachable=False,
            good_sink_confirmed=False, good_is_safe=False,
            notes="", error=f"json_parse_error: {e}",
        )

    return VerifyResult(
        bad_sink_confirmed=bool(data.get("bad_sink_confirmed", False)),
        bad_input_tainted=bool(data.get("bad_input_tainted", False)),
        bad_cwe_confirmed=bool(data.get("bad_cwe_confirmed", False)),
        bad_reachable=bool(data.get("bad_reachable", False)),
        good_sink_confirmed=bool(data.get("good_sink_confirmed", False)),
        good_is_safe=bool(data.get("good_is_safe", False)),
        notes=str(data.get("notes", "")),
    )
