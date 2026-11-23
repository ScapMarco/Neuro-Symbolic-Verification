"""
llm_client.py

Ollama chat client for this pipeline. Supports:
  - free-form text generation (raw C source code)
  - schema-constrained JSON generation (semantic verification)
"""

import json
import requests
from typing import Optional


class LLMClient:
    """Client for a local Ollama model via /api/chat."""

    def __init__(self, model: str, host: str = "http://localhost:11434", verbose: bool = True,
                 num_ctx: int = 8192, timeout=(10, 600), keep_alive: str = "30m"):
        self.model = model
        self.url = f"{host}/api/chat"
        self.verbose = verbose
        self.num_ctx = num_ctx          # context window; must fit prompt + output
        self.timeout = timeout          # (connect, read) seconds
        self.keep_alive = keep_alive    # keep the model loaded between calls
        self.last_stats: dict = {}

    def generate_text(self, system_prompt: Optional[str], user_prompt: str,
                      no_think: bool = True, num_predict: int = 2048,
                      temperature: float = 0.0) -> str:
        return self._chat(system_prompt, user_prompt, None, no_think, num_predict, temperature)

    def generate_json(self, system_prompt: Optional[str], user_prompt: str, schema: dict,
                      no_think: bool = True, num_predict: int = 512,
                      temperature: float = 0.0) -> str:
        return self._chat(system_prompt, user_prompt, schema, no_think, num_predict, temperature)

    def _supports_no_think(self) -> bool:
        m = self.model.lower()
        return "qwen3" in m and "coder" not in m     # only plain Qwen3 has the /no_think switch

    def _chat(self, system_prompt, user_prompt, response_format,
              no_think=True, num_predict=512, temperature=0.0) -> str:
        messages = []
        if system_prompt:
            messages.append({"role": "system", "content": system_prompt})

        content = f"/no_think\n{user_prompt}" if (no_think and self._supports_no_think()) else user_prompt
        messages.append({"role": "user", "content": content})

        payload = {
            "model": self.model,
            "messages": messages,
            "stream": True,
            "keep_alive": self.keep_alive,
            "options": {
                "temperature": temperature,
                "num_predict": num_predict,
                "num_ctx": self.num_ctx,
            },
        }
        if response_format is not None:
            payload["format"] = response_format

        if self.verbose:
            print(f"  [CLIENT] POST -> {self.url}  model={self.model}  "
                  f"schema={'yes' if response_format else 'no'}  "
                  f"num_predict={num_predict}  num_ctx={self.num_ctx}")

        with requests.post(self.url, json=payload, stream=True, timeout=self.timeout) as response:
            response.raise_for_status()

            final_answer = ""
            stats = {}
            for line in response.iter_lines():
                if not line:
                    continue
                data = json.loads(line.decode("utf-8"))

                if "error" in data:
                    raise RuntimeError(f"Ollama error: {data['error']}")

                if "message" in data:
                    final_answer += data["message"].get("content", "")

                if data.get("done"):
                    stats = {
                        "prompt_tokens": data.get("prompt_eval_count"),
                        "output_tokens": data.get("eval_count"),
                        "done_reason": data.get("done_reason"),
                    }
                    break

        self.last_stats = stats
        pt = stats.get("prompt_tokens")
        if pt is not None and pt + num_predict >= self.num_ctx:
            print(f"  [WARN] prompt ({pt} tokens) + output budget ({num_predict}) may exceed "
                  f"num_ctx={self.num_ctx}: the START of the prompt may have been truncated. "
                  f"Increase num_ctx.")
        if self.verbose:
            print(f"  [CLIENT] done. {stats}")

        return final_answer