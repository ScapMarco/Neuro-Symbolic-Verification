import subprocess
import json
import tempfile
from pathlib import Path
import re
from core.utils.timing import Timer

def print_detailed_report(data, debug=False):
    """
    Python version of your Scala 'Box' output.
    """
    findings = data.get("findings", [])
    binary = data.get("binary", "unknown")
    query = data.get("query_name", "unknown")

    # Debug prints
    print(f"Total sink sites: {len(findings)}")
    print(f"Target Binary   : {binary}")
    print(f"Applied Query   : {query}")

    if debug:
        for r in findings:
            verdict = "   VULNERABLE" if r.get("vulnerable") else "   SAFE (no external taint)"
            print(f"{'='*5} [Group {r.get('sink_group')}] [{r.get('sink_type', '').upper()}#{r.get('sink_ordinal')}] {r.get('sink_code')}")
            print(f"   in_function : {r.get('in_function')}")
            print(f"   verdict     : {verdict}")

            for a in r.get("args", []):
                taint_mark = "TAINTED" if a.get("is_tainted") else "local"
                role = a.get("role", "unknown")
                print(f"||")
                print(f"   ARG[{a.get('arg_index')}] [role={role}] [{taint_mark}] entry_fn={a.get('entry_function')}")
                
                paths = a.get("caller_paths", [])
                print(f"   {len(paths)} caller path(s):")

                for p_idx, path in enumerate(paths):
                    entry_node = "unknown"
                    if path and len(path) > 0:
                        entry_node = f"{path[0].get('code')}@{path[0].get('function')}"
                    
                    print(f"||   PATH[{p_idx + 1}] entry={entry_node} ({len(path)} hops)")

        print(f"{'='*30}\n")

def run_joern_queries(
    cpg_path: Path,
    binary_name: str,
    cpg_kind: str,   
    queries_dir: Path,
    output_root: Path,
    image: str,
    workdir: str,
    query_filter: list[str] | None = None,
    timing=None
):
    cpg_path = Path(cpg_path).resolve()
    queries_dir = Path(queries_dir).resolve()
    out_dir = (Path(output_root) / cpg_kind)
    out_dir.mkdir(parents=True, exist_ok=True)
    
    queries_map = {}

    all_query_paths = sorted(queries_dir.glob("*.sc"))


    all_query_paths = sorted(queries_dir.glob("*.sc"))
    if query_filter is not None:
        filter_set = set(query_filter)
        all_query_paths = [q for q in all_query_paths if q.stem in filter_set]
        missing = filter_set - {q.stem for q in all_query_paths}
        if missing:
            print(f"    [!] Warning: requested query_filter names not found on disk: {missing}")

    for query_path in all_query_paths:
        query_name = query_path.stem
        
        with tempfile.NamedTemporaryFile(mode="w", suffix=".sc", delete=False) as tmp:
            tmp.write(query_path.read_text())
            tmp_path = Path(tmp.name)

        print(f"Joern Engine | Query: {query_name} | Target: {binary_name}")
        
        cmd = [
            "docker", "run", "--rm", 
            "-w", workdir,
            "-v", f"{cpg_path}:/cpg.bin:ro",
            "-v", f"{tmp_path}:/script.sc:ro",
            image, 
            "joern", "--script", "/script.sc", "--param", f"cpgFile=/cpg.bin"
        ]

        with Timer() as query_timer:
            proc = subprocess.run(cmd, capture_output=True, text=True)
        docker_total_ms = query_timer.elapsed_ms

        tmp_path.unlink(missing_ok=True)

        stdout = proc.stdout
        match = re.search(r"---JSON_START---\s*(.*?)\s*---JSON_END---", stdout, re.DOTALL)
        
        final_data = {}
        cpg_load_ms = None
        query_logic_ms = None
        if match:            
            try:
                json_str = match.group(1).strip()
                raw_data = json.loads(json_str)
                
                # --- DATA ENRICHMENT & KEY ORDERING ---
                # We place binary and query_name at the top of the new dictionary
                final_data = {
                    "binary": binary_name,
                    "query_name": query_name
                }
                
                # Copy remaining fields from Joern (avoiding the old empty "binary" key)
                for k, v in raw_data.items():
                    if k != "binary":
                        final_data[k] = v

                cpg_load_ms = raw_data.get("cpg_load_ms")
                query_logic_ms = raw_data.get("query_logic_ms")
                
                if final_data.get("findings"):
                    print_detailed_report(final_data, debug=False)
                else:
                    print(f"    [-] Finished: No findings for {query_name}")
                    
            except json.JSONDecodeError as e:
                print(f"    [!] Error: JSON parsing failed: {e}")
        else:
            print(f"    [!] Error: No JSON markers found in output.")


        overhead = None
        if cpg_load_ms is not None and query_logic_ms is not None:
            overhead = docker_total_ms - cpg_load_ms - query_logic_ms

        final_data["timing"] = {
            "docker_total_ms": round(docker_total_ms, 3),
            "cpg_load_ms": cpg_load_ms,
            "query_logic_ms": query_logic_ms,
            "docker_jvm_overhead_ms": round(overhead, 3) if overhead is not None else None,
        }

        if timing is not None:
            timing.record_dict(f"phase2.queries.{query_name}", final_data["timing"])

        out_file = out_dir / f"{query_name}.json"



        out_file = out_dir / f"{query_name}.json"
        # Using indent=2 to match your earlier scripts
        out_file.write_text(json.dumps(final_data, indent=2))
        queries_map[query_path] = out_file
    
    return {"cpg_path": cpg_path, "queries": queries_map}