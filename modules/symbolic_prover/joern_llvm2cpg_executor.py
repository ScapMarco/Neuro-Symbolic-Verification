import json
import time
import traceback
from pathlib import Path


def run_executor(engine, blueprint_path):
    """
    Orchestrates forward symbolic execution over a Joern blueprint JSON.
    Each finding is verified independently via AngrInterface.forward_verify_finding().
    """
    results = {}

    try:
        plan_data = engine.read_plan(blueprint_path=blueprint_path)
    except Exception as e:
        return {"status": "error", "message": f"Failed to read plan file: {str(e)}"}

    # --- TOP-LEVEL FIELDS ---
    binary       = plan_data.get("binary", "unknown")
    cpg_kind     = plan_data.get("cpg_kind", "unknown")
    argc_min     = plan_data.get("argc_min_check", 1)
    fn_addresses = plan_data.get("assembly_function_addresses", {})
    findings     = plan_data.get("findings", [])

    # [+] NEW TELEMETRY: Extract the static execution time from the Joern report
    joern_execution_time_ms = plan_data.get("execution_time_ms", 0)

    print(f"\n[EXECUTOR] Binary: {binary} | CPG: {cpg_kind} | argc_min: {argc_min}")
    print(f"[EXECUTOR] Joern Static Analysis Time: {joern_execution_time_ms} ms")
    print(f"[EXECUTOR] Total findings to verify: {len(findings)}")

    for i, finding in enumerate(findings):

        # if i  != 3:
        #     # Debug
        #     # skip all but the specified index for focused debugging
        #     continue


        # [+] NEW TELEMETRY: Start the high-resolution timer for this specific finding
        finding_start_time = time.perf_counter()

        # --- PER-FINDING FIELDS ---
        sink_type        = finding.get("sink_type", "unknown")
        sink_group       = finding.get("sink_group", "?")
        sink_ordinal     = finding.get("sink_ordinal", 1)
        in_function      = finding.get("in_function", "unknown")
        sink_full_name   = finding.get("sink_method_full_name", sink_type)
        fn_addr_hex      = finding.get("assembly_function_address", None)
        ir_sink_addr_hex = finding.get("ir_sink_address", None)
        args             = finding.get("args", [])

        args_cwe_summary = [
            {
                "arg_index": arg.get("arg_index"),
                "role":      arg.get("role", "unknown"),
                "cwe_tags":  arg.get("cwe_tags", []),
            }
            for arg in args
        ]

        print(f"\n[EXECUTOR] ---- Finding {i} ----")
        print(f"  sink_type    : {sink_type} (group={sink_group}, ordinal={sink_ordinal})")
        print(f"  in_function  : {in_function}")
        print(f"  fn_addr      : {fn_addr_hex}")
        print(f"  ir_sink_addr : {ir_sink_addr_hex}")
        print(f"  args count   : {len(args)}")

        # --- PER-ARG SUMMARY ---
        for arg in args:
            role       = arg.get("role", "unknown")
            arg_index  = arg.get("arg_index", -1)
            is_tainted = arg.get("is_tainted", False)
            chains     = arg.get("all_call_chains", [])

            print(f"    arg[{arg_index}] role={role} tainted={is_tainted} "
                  f"chains={len(chains)}")
            for chain in chains:
                print(f"      chain: {chain}")

            if is_tainted:
                for path in arg.get("caller_paths", []):
                    for node in path:
                        if node.get("label") == "PARAM":
                            print(f"      PARAM: function={node.get('function')} "
                                  f"param_order={node.get('param_order')} "
                                  f"code={node.get('code')} "
                                  f"is_external={node.get('is_external')}")

        # --- BASE REPORT ---
        report = {
            "binary":         binary,
            "cpg_kind":       cpg_kind,
            "finding_index":  i,
            "sink_name":      sink_type,
            "sink_group":     sink_group,
            "in_function":    in_function,
            "status":         "analyzed",
            "cwe_tags":       finding.get("cwe_tags", []),
            "args_cwe_summary": args_cwe_summary,
            "symexec_time_seconds": 0.0
        }

        try:
            fwd_results = engine.forward_verify_finding(
                finding=finding,
                plan_data=plan_data,
                verify_all_chains=True,
            )

            # --- HOIST sink_arg_flow TO FINDING LEVEL, BUILD chain_results ---
            sink_arg_flow = None
            chain_results = []
            for idx, fwd_result in enumerate(fwd_results):
                if sink_arg_flow is None and "sink_arg_flow" in fwd_result:
                    sink_arg_flow = fwd_result["sink_arg_flow"]
                chain_entry = {k: v for k, v in fwd_result.items() if k != "sink_arg_flow"}
                chain_entry["chain_index"] = idx + 1
                chain_results.append(chain_entry)

            report["sink_arg_flow"] = sink_arg_flow
            report["chain_results"] = chain_results

            # --- RESULT SUMMARY ---
            for fwd_result in chain_results:
                verdict = fwd_result.get("verdict", "UNKNOWN")
                chain   = fwd_result.get("joern_call_chain", [])
                chain_index = fwd_result.get("chain_index", "?")
                print(f"\n  [RESULT] Finding {i} chain {chain_index} verdict: {verdict} | chain: {chain}")
                
                
                if verdict == "REACHABLE":

                    if fwd_result.get("prior_vulnerability_detected"):
                        print(f"  [!] WARNING: __stack_chk_fail also triggered on a parallel path — a prior buffer overflow exists in this binary")

                    witness = fwd_result.get("witness", {})
                    call_key = next((k for k in witness if k.endswith("_call")), None)

                    if call_key:
                        # Source-is-sink finding: witness is call-site register state
                        entry = witness[call_key]
                        print(f"  [+] REACHABLE (source-is-sink) — call site reached:")
                        print(f"      fn   : {entry.get('fn')}")
                        print(f"      buf  : {entry.get('buf')}")
                        if "size" in entry:
                            print(f"      size : {entry.get('size')}")
                        if "fd" in entry:
                            print(f"      fd   : {entry.get('fd')}")
                        print(f"      note : {entry.get('note')}")
                    else:
                        print(f"  [+] VULNERABILITY REACHABLE — concrete witness found:")
                        for k, v in witness.items():
                            print(f"      {k}: {v}")

                elif verdict == "UNREACHABLE":
                    print(f"  [-] Path to sink is UNREACHABLE (solver proved infeasible)")

                elif verdict == "TIMEOUT":
                    print(f"  [~] Exploration TIMED OUT — inconclusive")

                elif verdict == "ERROR":
                    msg = fwd_result.get("message", "")
                    print(f"  [!] Error on this chain: {msg}")

                elif verdict == "PRIOR_VULNERABILITY_DETECTED":
                    msg = fwd_result.get("message", "")
                    print(f"  [!] PRIOR VULNERABILITY DETECTED — fix earlier overflow first: {msg}")
                    locations = fwd_result.get("prior_overflow_locations", [])
                    if locations:
                        print(f"  [!] Overflow location(s) detected:")
                        for loc in locations:
                            fn  = loc.get("in_function") or "unknown"
                            addr = loc.get("caller_addr", "?")
                            print(f"        function={fn} caller_addr={addr}")

                elif verdict == "REACHABLE_UNVERIFIED_ENTRY":
                    witness = fwd_result.get("witness", {})
                    print(f"  [~] REACHABLE_UNVERIFIED_ENTRY — sink reached from call_state only (entry reachability unproven):")
                    for k, v in witness.items():
                        print(f"      {k}: {v}")

                else:
                    print(f"  [!] Unexpected verdict: {verdict}")

                # Phase B summary
                overflow_result = fwd_result.get("overflow_result")
                if overflow_result:
                    _approaches = overflow_result.get("approaches", {})
                    _op_len     = overflow_result.get("operation_len")
                    _op_app     = overflow_result.get("operation_len_approach")
                    print(f"  [PHASE_B] operation_len={_op_len} via {_op_app}")



                    for _name, _res in _approaches.items():
                        if not _res.get("fired"):
                            continue
                        if _res.get("verdict") is None and _name != "canary_check":
                            continue
                        if _name == "canary_check":
                            print(f"  [PHASE_B] {_name:<30} verdict={_res.get('verdict')}")
                        else:
                            _buf = _res.get('buf_size') if _res.get('buf_size') is not None else _res.get('buf_size_estimate')
                            print(f"  [PHASE_B] {_name:<30} verdict={_res.get('verdict')} buf_size={_buf}")



        except Exception as e:
            print(f"  [!] Critical failure in Finding {i}: {e}")
            traceback.print_exc()
            report.update({
                "status":        "error",
                "message":       str(e),
                "chain_results": [{"verdict": "ERROR", "message": str(e)}],
            })

        finally:
            finding_elapsed_time = time.perf_counter() - finding_start_time
            report["symexec_time_seconds"] = round(finding_elapsed_time, 4)
            print(f"  [TIME] Symbolic execution for Finding {i} took {report['symexec_time_seconds']}s")


        results[i] = report


    # ── FINAL AGGREGATION VERDICT ─────────────────────────────────────────────
    # One entry per finding. Prefer first REACHABLE chain for overflow_result;
    # fall back to first chain if none reached. Sits at top level alongside
    # query_name and initial_count_findings.
    _final_agg = {}
    for _i, _report in results.items():
        _chain_results = _report.get("chain_results", [])

        # pick best chain: first REACHABLE, else first available
        _best = next(
            (c for c in _chain_results if c.get("verdict") == "REACHABLE"),
            _chain_results[0] if _chain_results else None,
        )
        _overflow_result = _best.get("overflow_result") if _best else None
        _agg             = _overflow_result.get("aggregated_verdict") if _overflow_result else None

        # pull buf_size and overflow_margin from the approach that drove the verdict
        _buf_size        = None
        _overflow_margin = None
        if _agg and _overflow_result:
            _src     = _agg.get("verdict_source")
            _src_key = _src if isinstance(_src, str) else (_src[0] if _src else None)
            _src_app = _overflow_result.get("approaches", {}).get(_src_key, {})
            _buf_size        = _src_app.get("buf_size") or _src_app.get("buf_size_estimate")
            _overflow_margin = _src_app.get("overflow_margin")

        _final_agg[str(_i)] = {
            # ── sink identity ──────────────────────────────────────────────────
            "sink_name":   _report.get("sink_name"),
            "sink_group":  _report.get("sink_group"),
            "in_function": _report.get("in_function"),
            "cwe_tags":    _report.get("cwe_tags", []),
            "args_cwe_summary": _report.get("args_cwe_summary", []),
            "symexec_time_seconds": _report.get("symexec_time_seconds", 0.0),

            # ── verdict metadata ───────────────────────────────────────────────
            "verdicts": {
                "final_verdict":        _agg.get("final_verdict")        if _agg else None,
                "verdict_tier":         _agg.get("verdict_tier")         if _agg else None,
                "verdict_tier_label":   _agg.get("verdict_tier_label")   if _agg else None,
                "verdict_source":       _agg.get("verdict_source")       if _agg else None,
                "verdict_assumption":   _agg.get("verdict_assumption")   if _agg else None,
                "verdict_conflict":     _agg.get("verdict_conflict")     if _agg else None,
                "heuristic_advisory":   _agg.get("heuristic_advisory")   if _agg else None,
                "canary_undetected":    _agg.get("canary_undetected")    if _agg else None,
                "canary_note":          _agg.get("canary_note")          if _agg else None,
                "heuristic_strategies": _agg.get("heuristic_strategies") if _agg else None,
            },

            # ── numeric evidence ───────────────────────────────────────────────
            "verdict_evidence": {
                "operation_len":    _overflow_result.get("operation_len") if _overflow_result else None,
                "buf_size":         _buf_size,
                "overflow_margin":  _overflow_margin,
            },
        }

    results["final_aggregation_verdict"] = _final_agg

    # [+] NEW TELEMETRY: Propagate the static analysis time to the final Phase 4 output
    results["joern_execution_time_ms"] = joern_execution_time_ms

    return results

