"""
run.py

Entry point. Run with:
    python run.py                  # full run, N=100 per CWE
    python run.py --n 5            # pilot run, N=5 per CWE (for timing/testing)
    python run.py --cwes CWE-22 CWE-400   # only specific CWEs
"""

import argparse
from pipeline import Pipeline
from cwe_config import get_all_cwes


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--n", type=int, default=100, help="target successful samples per CWE")
    parser.add_argument("--output", type=str, default="output", help="output directory")
    parser.add_argument("--host", type=str, default="http://localhost:11434")
    parser.add_argument("--generator-model", type=str, default="qwen3-coder:30b")
    parser.add_argument("--repair-model", type=str, default="qwen3-coder:30b")
    parser.add_argument("--verifier-model", type=str, default="mistral")
    parser.add_argument("--cwes", nargs="*", default=None, help="subset of CWE ids to run (default: all)")
    parser.add_argument("--verbose", action="store_true", help="verbose LLMClient HTTP logging")
    args = parser.parse_args()

    cwes = args.cwes if args.cwes else get_all_cwes()

    pipeline = Pipeline(
        output_dir=args.output,
        generator_model=args.generator_model,
        repair_model=args.repair_model,
        verifier_model=args.verifier_model,
        host=args.host,
        n_per_cwe=args.n,
        verbose=args.verbose,
    )
    pipeline.run_all(cwes=cwes)


if __name__ == "__main__":
    main()
