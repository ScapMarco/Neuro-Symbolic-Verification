"""
pipeline.py

Orchestrates the full generate -> structural check -> compile -> repair ->
verify flow for one CWE at a time, with:
  - bounded retries per slot (structural, compile-repair), no cap on total attempts
  - top-up loop: keeps generating until n_per_cwe accepted samples exist
  - CSV logging of every attempt (success or discard)
  - cleanup: discarded samples have their source/binary deleted
  - resume: on startup, scan the existing CSV for already-successful
    samples per CWE and skip re-doing them

Output layout:
    output/
      source/CWE-XX/sample_XXXX.c
      compiled/CWE-XX/sample_XXXX        (ELF binary)
      run_log.csv
      summary.json
"""

import os
import csv
import json
import time
import traceback
from dataclasses import dataclass, field
from typing import Optional, List, Dict

from llm_client import LLMClient
from cwe_config import CWE_PROFILES, get_profile
from scheduler import build_sink_queue, SinkSlot
from structural_check import structural_check
from compiler import compile_c_file, verify_elf
from stages import generate_code, repair_code, verify_code

MAX_STRUCTURAL_RETRIES = 2
MAX_COMPILE_REPAIR_ATTEMPTS = 3
CHECKPOINT_EVERY = 10

CSV_FIELDS = [
    "sample_id", "cwe", "sink", "status", "discard_reason",
    "structural_retries", "compile_repair_attempts", "compiler_warnings",
    "bad_sink_confirmed", "bad_input_tainted", "bad_cwe_confirmed", "bad_reachable",
    "good_sink_confirmed", "good_is_safe", "verifier_notes",
    "source_path", "binary_path", "timestamp",
]


@dataclass
class SampleOutcome:
    sample_id: str
    cwe: str
    sink: str
    status: str  # "success" | "discarded"
    discard_reason: str = ""
    structural_retries: int = 0
    compile_repair_attempts: int = 0
    compiler_warnings: str = ""
    bad_sink_confirmed: Optional[bool] = None
    bad_input_tainted: Optional[bool] = None
    bad_cwe_confirmed: Optional[bool] = None
    bad_reachable: Optional[bool] = None
    good_sink_confirmed: Optional[bool] = None
    good_is_safe: Optional[bool] = None
    verifier_notes: str = ""
    source_path: str = ""
    binary_path: str = ""
    timestamp: float = field(default_factory=time.time)

    def to_csv_row(self) -> dict:
        row = {}
        for k in CSV_FIELDS:
            v = getattr(self, k)
            if isinstance(v, str):
                v = v.replace("\x00", "").replace("\r", " ")
            row[k] = v
        return row


class Pipeline:
    def __init__(
        self,
        output_dir: str = "output",
        generator_model: str = "qwen3-coder:30b",
        repair_model: str = "qwen3-coder:30b",
        verifier_model: str = "mistral",
        host: str = "http://localhost:11434",
        n_per_cwe: int = 100,
        verbose: bool = False,
    ):
        self.output_dir = output_dir
        self.source_dir = os.path.join(output_dir, "source")
        self.compiled_dir = os.path.join(output_dir, "compiled")
        self.csv_path = os.path.join(output_dir, "run_log.csv")
        self.summary_path = os.path.join(output_dir, "summary.json")
        self.n_per_cwe = n_per_cwe

        os.makedirs(self.source_dir, exist_ok=True)
        os.makedirs(self.compiled_dir, exist_ok=True)

        self.generator = LLMClient(model=generator_model, host=host, verbose=verbose)
        self.repairer = LLMClient(model=repair_model, host=host, verbose=verbose)
        self.verifier = LLMClient(model=verifier_model, host=host, verbose=verbose)

        self._existing_success_counts: Dict[str, int] = {}
        self._sample_counter = 0

        self._load_resume_state()

    # ── Resume support ───────────────────────────────────────────────────────

    def _load_resume_state(self):
        """Scan existing CSV (if present) to find how many successes already
        exist per CWE, so we can resume without redoing completed work."""
        if not os.path.isfile(self.csv_path):
            return

        counts: Dict[str, int] = {}
        max_id = 0
        with open(self.csv_path, newline="") as f:
            reader = csv.DictReader(f)
            for row in reader:
                cwe = row.get("cwe", "")
                if row.get("status") == "success":
                    counts[cwe] = counts.get(cwe, 0) + 1
                sid = row.get("sample_id", "")
                m = sid.split("_")[-1] if sid else ""
                if m.isdigit():
                    max_id = max(max_id, int(m))

        self._existing_success_counts = counts
        self._sample_counter = max_id
        if counts:
            print(f"[resume] Found existing progress: {counts}")

    def _already_done_for_cwe(self, cwe: str) -> int:
        return self._existing_success_counts.get(cwe, 0)

    # ── CSV logging ───────────────────────────────────────────────────────────

    def _append_csv_row(self, outcome: SampleOutcome):
        file_exists = os.path.isfile(self.csv_path)
        with open(self.csv_path, "a", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=CSV_FIELDS, escapechar="\\")
            if not file_exists:
                writer.writeheader()
            writer.writerow(outcome.to_csv_row())

    def _next_sample_id(self, cwe: str) -> str:
        self._sample_counter += 1
        return f"{cwe}_{self._sample_counter:05d}"

    def _cleanup_discarded(self, outcome: SampleOutcome):
        """Remove source/binary files of a discarded sample so that the
        source/ and compiled/ folders contain only accepted samples."""
        for path in (
            os.path.join(self.source_dir, outcome.cwe, f"{outcome.sample_id}.c"),
            os.path.join(self.compiled_dir, outcome.cwe, outcome.sample_id),
        ):
            try:
                os.remove(path)
            except FileNotFoundError:
                pass
        outcome.source_path = ""
        outcome.binary_path = ""

    # ── Per-sample flow ──────────────────────────────────────────────────────

    def _run_one_slot(self, slot: SinkSlot) -> SampleOutcome:
        cwe, sink = slot.cwe, slot.sink
        profile = get_profile(cwe)
        sample_id = self._next_sample_id(cwe)

        outcome = SampleOutcome(sample_id=sample_id, cwe=cwe, sink=sink, status="discarded")

        # ── Stage 1+2: generate, structurally validate, retry on failure ────
        code = ""
        structural_retries = 0
        while True:
            try:
                code = generate_code(self.generator, cwe, profile, sink)
            except Exception:
                outcome.discard_reason = f"generation_exception: {traceback.format_exc(limit=1).strip()}"
                return outcome

            check = structural_check(code, sink,
                            requires_external_input=profile.requires_external_input,
                            strict_sink_scope=profile.strict_sink_scope,
                            argv_only=getattr(profile, "argv_only", False))

        
            if check.ok:
                break

            structural_retries += 1
            print(f"    [structural] try {structural_retries} rejected: {check.reason}")
            if structural_retries > MAX_STRUCTURAL_RETRIES:
                outcome.structural_retries = structural_retries
                outcome.discard_reason = f"structural_fail_exhausted: {check.reason}"
                return outcome

        outcome.structural_retries = structural_retries

        # ── Stage 3+4: compile, repair loop ──────────────────────────────────
        source_path = os.path.join(self.source_dir, cwe, f"{sample_id}.c")
        binary_path = os.path.join(self.compiled_dir, cwe, sample_id)
        os.makedirs(os.path.dirname(source_path), exist_ok=True)
        os.makedirs(os.path.dirname(binary_path), exist_ok=True)

        prior_errors: List[str] = []
        repair_attempts = 0
        compile_result = None

        while True:
            with open(source_path, "w") as f:
                f.write(code)

            compile_result = compile_c_file(source_path, binary_path)

            if compile_result.success:
                break

            repair_attempts += 1
            if repair_attempts > MAX_COMPILE_REPAIR_ATTEMPTS:
                outcome.compile_repair_attempts = repair_attempts - 1
                outcome.discard_reason = "compile_fail_exhausted"
                return outcome

            prior_errors.append(compile_result.stderr[:300])
            try:
                code = repair_code(self.repairer, code, compile_result.stderr, cwe, sink, prior_errors)
            except Exception:
                outcome.compile_repair_attempts = repair_attempts
                outcome.discard_reason = f"repair_exception: {traceback.format_exc(limit=1).strip()}"
                return outcome

        outcome.compile_repair_attempts = repair_attempts
        outcome.compiler_warnings = compile_result.stderr[:1000] if compile_result.stderr else ""

        if not verify_elf(binary_path):
            outcome.discard_reason = "not_elf"
            return outcome

        # ── Stage 5: semantic verification (different model) ────────────────
        try:
            verify_result = verify_code(self.verifier, code, cwe, profile, sink)
        except Exception:
            outcome.discard_reason = f"verify_exception: {traceback.format_exc(limit=1).strip()}"
            return outcome

        outcome.bad_sink_confirmed = verify_result.bad_sink_confirmed
        outcome.bad_input_tainted = verify_result.bad_input_tainted
        outcome.bad_cwe_confirmed = verify_result.bad_cwe_confirmed
        outcome.bad_reachable = verify_result.bad_reachable
        outcome.good_sink_confirmed = verify_result.good_sink_confirmed
        outcome.good_is_safe = verify_result.good_is_safe
        outcome.verifier_notes = verify_result.notes

        if not verify_result.passed:
            reason = []
            if not verify_result.bad_sink_confirmed:
                reason.append("bad_sink_missing")
            if not verify_result.bad_input_tainted:
                reason.append("bad_flaw_not_expressed_correctly")
            if not verify_result.bad_cwe_confirmed:
                reason.append("bad_cwe_mismatch")
            if not verify_result.bad_reachable:
                reason.append("bad_dead_code")
            if not verify_result.good_sink_confirmed:
                reason.append("good_sink_missing")
            if not verify_result.good_is_safe:
                reason.append("good_not_actually_safe")
            outcome.discard_reason = ",".join(reason) or "verify_failed"
            return outcome

        outcome.status = "success"
        outcome.source_path = source_path
        outcome.binary_path = binary_path
        return outcome

    def _safe_run_one_slot(self, slot: SinkSlot) -> SampleOutcome:
        """Wrap _run_one_slot so an unexpected error (e.g. Ollama hiccup,
        file error) becomes a discarded row instead of killing a long run."""
        try:
            return self._run_one_slot(slot)
        except Exception:
            sample_id = f"{slot.cwe}_{self._sample_counter:05d}"
            return SampleOutcome(
                sample_id=sample_id, cwe=slot.cwe, sink=slot.sink, status="discarded",
                discard_reason=f"unexpected_exception: {traceback.format_exc(limit=1).strip()}",
            )

    # ── Per-CWE loop ──────────────────────────────────────────────────────────

    def run_cwe(self, cwe: str):
        profile = get_profile(cwe)
        sinks = profile.sinks
        already = self._already_done_for_cwe(cwe)
        remaining = self.n_per_cwe - already

        if remaining <= 0:
            print(f"[{cwe}] already has {already}/{self.n_per_cwe} successes, skipping.")
            return

        print(f"[{cwe}] {already}/{self.n_per_cwe} done, generating {remaining} more "
              f"across {len(sinks)} sink(s). requires_external_input={profile.requires_external_input}")

        successes = 0
        attempts = 0

        # No cap on total attempts: keep topping up until the target is reached.
        while successes < remaining:
            queue = build_sink_queue(cwe, sinks, n_target=remaining - successes)
            for slot in queue:
                if successes >= remaining:
                    break

                attempts += 1
                outcome = self._safe_run_one_slot(slot)
                if outcome.status != "success":
                    self._cleanup_discarded(outcome)
                self._append_csv_row(outcome)

                if outcome.status == "success":
                    successes += 1
                    print(f"  [{cwe}] +1 success ({successes}/{remaining})  sink={slot.sink}  id={outcome.sample_id}")
                else:
                    print(f"  [{cwe}] discard  sink={slot.sink}  reason={outcome.discard_reason}")

                if attempts % CHECKPOINT_EVERY == 0:
                    print(f"  [checkpoint] {cwe}: {attempts} attempts, {successes} successes so far")

        print(f"[{cwe}] complete: {already + successes}/{self.n_per_cwe} ({attempts} attempts)")

    def run_all(self, cwes: Optional[List[str]] = None):
        cwes = cwes or list(CWE_PROFILES.keys())
        for cwe in cwes:
            self.run_cwe(cwe)
        self._write_summary()

    # ── Summary ───────────────────────────────────────────────────────────────

    def _write_summary(self):
        if not os.path.isfile(self.csv_path):
            return

        per_cwe: Dict[str, dict] = {}
        with open(self.csv_path, newline="") as f:
            reader = csv.DictReader(f)
            for row in reader:
                cwe = row["cwe"]
                d = per_cwe.setdefault(cwe, {"success": 0, "discarded": 0, "discard_reasons": {}})
                if row["status"] == "success":
                    d["success"] += 1
                else:
                    d["discarded"] += 1
                    reason = row.get("discard_reason", "unknown")
                    d["discard_reasons"][reason] = d["discard_reasons"].get(reason, 0) + 1

        with open(self.summary_path, "w") as f:
            json.dump(per_cwe, f, indent=2)

        print(f"\nSummary written to {self.summary_path}")
        for cwe, d in per_cwe.items():
            print(f"  {cwe:10s}  success={d['success']:3d}  discarded={d['discarded']:3d}")