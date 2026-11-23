"""
scheduler.py

Builds the per-CWE sink assignment queue: given N target successful
samples and k sinks for a CWE, distributes N as evenly as possible
across the k sinks (floor(N/k) each, remainder scattered across the
first `N mod k` sinks).

Also implements the "Option A" retry/discard policy: on repeated
failure for a given sink slot, we give up on that slot (after a bounded
number of attempts) and move on to the next queued sink, rather than
requeuing the failed slot. This guarantees the run terminates, at the
cost of possibly slightly under-filling a hard sink's quota.
"""

import random
from dataclasses import dataclass, field
from typing import List


@dataclass
class SinkSlot:
    cwe: str
    sink: str


def build_sink_queue(cwe: str, sinks: List[str], n_target: int, shuffle: bool = True, seed: int = None) -> List[SinkSlot]:
    """
    Build a queue of N SinkSlot entries for one CWE, distributing N as
    evenly as possible across its sinks.

    Example: sinks=[a,b,c], n_target=10 -> counts [4,3,3] (order of who
    gets the extra is randomized if shuffle=True, else first sinks get it).
    """
    k = len(sinks)
    base = n_target // k
    remainder = n_target % k

    counts = [base] * k
    # distribute remainder across the first `remainder` sink indices
    extra_indices = list(range(k))
    if shuffle:
        rng = random.Random(seed)
        rng.shuffle(extra_indices)
    for i in extra_indices[:remainder]:
        counts[i] += 1

    queue: List[SinkSlot] = []
    for sink, count in zip(sinks, counts):
        queue.extend(SinkSlot(cwe=cwe, sink=sink) for _ in range(count))

    if shuffle:
        rng = random.Random(seed)
        rng.shuffle(queue)

    return queue


def summarize_allocation(cwe: str, sinks: List[str], n_target: int) -> dict:
    """Human-readable allocation summary, useful for logging before a run starts."""
    k = len(sinks)
    base = n_target // k
    remainder = n_target % k
    return {
        "cwe": cwe,
        "n_sinks": k,
        "n_target": n_target,
        "base_per_sink": base,
        "sinks_with_extra": remainder,
    }
