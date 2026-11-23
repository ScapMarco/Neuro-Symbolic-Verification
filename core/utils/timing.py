from __future__ import annotations
import json, time
from pathlib import Path
from typing import Any

class Timer:
    def __enter__(self):
        self.start = time.perf_counter()
        return self
    def __exit__(self, *a):
        self.elapsed_ms = (time.perf_counter() - self.start) * 1000.0

class TimingCollector:
    def __init__(self, output_path: Path, binary_name: str | None = None):
        self.output_path = Path(output_path)
        self.data: dict[str, Any] = {}
        if self.output_path.exists():
            try:
                self.data = json.loads(self.output_path.read_text())
            except (json.JSONDecodeError, OSError):
                self.data = {}
        if binary_name is not None:
            self.data.setdefault("binary_name", binary_name)
        self.data.setdefault("steps", {})

    def record(self, key: str, value_ms: float, **extra):
        entry = {"ms": round(value_ms, 3)}
        entry.update(extra)
        self.data["steps"][key] = entry

    def record_dict(self, key: str, payload: dict):
        self.data["steps"][key] = payload

    def save(self):
        self.output_path.parent.mkdir(parents=True, exist_ok=True)
        self.output_path.write_text(json.dumps(self.data, indent=2))