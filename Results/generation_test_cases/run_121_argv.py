"""
run_121_argv.py

Entry point for the CWE-121 (stack-based buffer overflow, argv-controlled)
batch. Reuses Pipeline unmodified; only output_dir and cwes differ.
"""

import argparse
from pipeline import Pipeline


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--n", type=int, default=100)
    parser.add_argument("--output", type=str, default="output_121_argv")
    parser.add_argument("--host", type=str, default="http://localhost:11434")
    parser.add_argument("--generator-model", type=str, default="qwen3-coder:30b")
    parser.add_argument("--repair-model", type=str, default="qwen3-coder:30b")
    parser.add_argument("--verifier-model", type=str, default="mistral")
    parser.add_argument("--verbose", action="store_true")
    args = parser.parse_args()

    pipeline = Pipeline(
        output_dir=args.output,
        generator_model=args.generator_model,
        repair_model=args.repair_model,
        verifier_model=args.verifier_model,
        host=args.host,
        n_per_cwe=args.n,
        verbose=args.verbose,
    )
    pipeline.run_all(cwes=["CWE-121"])


if __name__ == "__main__":
    main()