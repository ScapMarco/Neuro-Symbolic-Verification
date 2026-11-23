# GoCE: Graph-Guided Concolic Execution for Verified Vulnerabilities in Binaries

GoCE is a graph-guided vulnerability analysis pipeline for binary executables. Given a compiled binary as input, GoCE lifts it to intermediate representations, runs static analysis over a code property graph, merges and enriches the resulting findings, and then verifies candidate vulnerabilities through graph-guided concolic execution.

The paper describing this work is currently under anonymous review. A link will be added here once it is public.

## Overview

GoCE combines static analysis with concolic execution in a four-phase pipeline:

**Phase 1: Binary Transformation & Lifting**
The input binary is decompiled with RetDec into LLVM bitcode and high-level pseudo-C. The bitcode is converted into a Code Property Graph (CPG) via llvm2cpg, and `objdump` is used to extract symbol and assembly information.

**Phase 2: Static Analysis**
Joern queries are executed over the CPG to flag candidate vulnerabilities. Queries are organized by CWE and stored in `templates/joern_queries/`.

**Phase 3: Merging & Enrichment**
Static findings are reconciled with the symbol map and cross-referenced against the LLVM IR to enrich each finding with additional context and reduce false positives.

**Phase 4: Concolic Verification**
Candidate findings from Phase 3 are used to guide concolic execution with angr, confirming or rejecting each vulnerability.

Phase 4 is optional and can be enabled with the `--run-symexec` flag.

## Project Structure

```
GoCE/
├── run.py                   # Batch runner: executes the pipeline over a directory of test binaries
├── core/
│   ├── orchestrator.py      # Main pipeline entry point (python -m core.orchestrator)
│   ├── interfaces/          # Wrappers around external tools run via Docker
│   │   ├── retdec.py
│   │   ├── llvm2cpg.py
│   │   ├── objdump_extractor.py
│   │   ├── angr_decompile.py
│   │   └── vex_ir.py
│   ├── phases/               # The four pipeline phases
│   │   ├── phase_1_lift.py
│   │   ├── phase_2_scan.py
│   │   ├── phase_3_merging.py
│   │   └── phase_4_testing.py
│   └── utils/
│       └── timing.py         # Execution time tracking across phases
├── modules/
│   ├── static_scan/
│   │   └── joern_runner.py   # Executes Joern queries against the CPG
│   ├── merging_strategies/
│   │   ├── symbol_reconciler.py   # Enriches findings using the objdump symbol map
│   │   └── ir_fingerprinter.py    # Cross-references findings with the LLVM IR
│   └── symbolic_prover/
│       ├── angr_interface.py
│       ├── joern_llvm2cpg_executor.py
│       └── source_hooks.py
├── templates/
│   └── joern_queries/         # Joern query scripts, one or more per CWE class
├── config/
│   ├── docker.yaml            # Docker images/workdirs for each external tool
│   └── angr.yaml               # angr execution settings
├── data/                       # Pipeline output (per-binary intermediate artifacts)
├── Results/                    # Experimental results and analysis notebooks from the paper
├── LICENSE
└── README.md
```

## Pipeline Architecture

External tools (RetDec, llvm2cpg, Joern, angr, and others) are run as Docker containers, configured in `config/docker.yaml`. Each binary processed through the pipeline produces its own output directory under `data/<binary_name>/intermediate/`, with one subfolder per phase.

Running the orchestrator directly processes a single binary:

```bash
python -m core.orchestrator <path_to_binary> <output_dir> --queries <cwe_query_stem> --run-symexec
```

- `<path_to_binary>`: path to the compiled binary to analyze
- `<output_dir>`: root directory where pipeline output is written
- `--queries`: comma-separated list of Joern query stems to run (e.g. `cwe_476,cwe_190`); if omitted, all queries in `templates/joern_queries/` run
- `--run-symexec`: enables Phase 4 (concolic execution verification); if omitted, the pipeline stops after Phase 3

`run.py` is a batch runner: it iterates over a directory of labeled test binaries, invokes the orchestrator on each one, parses the findings count from the output, and prints a summary table of detections.

## Requirements

The pipeline was developed and tested with Python 3.10. Core dependencies include:

- `angr` (concolic execution)
- `torch` and `torch-geometric` (graph-based components)
- `networkx`
- `numpy`, `pandas`
- Docker, for running RetDec, llvm2cpg, Joern, and related external tools


The following external tools must be available as Docker images (see `config/docker.yaml`):

- RetDec
- llvm2cpg
- Joern
- angr

## Results

The `Results/` directory contains the experimental data, generated test binaries, and analysis notebooks referenced in the paper, including per-CWE evaluation against the FormAI and NIST Juliet datasets and comparisons against other tools (cwe_checker, flawfinder, BinAbsInspector, Manticore).

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
