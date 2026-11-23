import re
import json
from pathlib import Path

class IRMapper:
    def __init__(self, ll_path: Path):
        self.metadata = {}
        self.functions = {}
        self._parse(ll_path)

    def _parse(self, path: Path):
        if not path.exists(): return
        lines = path.read_text().splitlines()
        current_func = None
        meta_pattern = re.compile(r"^\s*!(\d+)\s*=\s*!\{i64\s*(\d+)\}")
        for line in lines:
            line = line.strip()
            m = meta_pattern.match(line)
            if m:
                self.metadata[m.group(1)] = hex(int(m.group(2)))
                continue
            if line.startswith("define "):
                name_match = re.search(r"@\"?([a-zA-Z_0-9.]+)\"?\s*\(", line)
                if name_match:
                    current_func = name_match.group(1)
                    self.functions[current_func] = []
                continue
            if line == "}":
                current_func = None
                continue
            if current_func and "call " in line and "!insn.addr" in line:
                self.functions[current_func].append(line)

    def get_offset(self, func_names, sink, ordinal):
        llvm_sink = f"@{sink}"
        for name in func_names:
            if not name or name not in self.functions: continue
            sink_calls = [c for c in self.functions[name] if llvm_sink in c]
            if len(sink_calls) >= ordinal:
                target_line = sink_calls[ordinal - 1]
                meta_id_match = re.search(r"!insn\.addr\s*!(\d+)", target_line)
                if meta_id_match:
                    return self.metadata.get(meta_id_match.group(1))
        return None

def fingerprint_with_ir(reconciled_results: dict, ll_path: Path) -> dict:
    #print(f" [*] Stage 3.5.1.2: Anchoring via IR Metadata from {ll_path.name}")
    if not ll_path.exists(): return reconciled_results

    mapper = IRMapper(ll_path)
    query_manifest = reconciled_results.get("queries", {})
    
    for query_src, json_path in query_manifest.items():
        json_path = Path(json_path)
        if not json_path.exists(): continue

        with open(json_path, 'r') as f:
            data = json.load(f)

        findings = data.get("findings", [])
        for f in findings:
            potential_names = [f.get('in_function')]
            func_addr = f.get('assembly_function_address')
            if func_addr and func_addr != "none":
                raw_addr = func_addr.replace("0x", "")
                potential_names.extend([f"function_{raw_addr}", f"sub_{raw_addr}"])

            offset = mapper.get_offset(
                func_names=potential_names,
                sink=f.get('sink_type'),
                ordinal=f.get('sink_ordinal', 1)
            )
            
            # --- CONDITIONAL RENAMING AND PROVENANCE ---
            # If Joern address is null/placeholder, replace it with the ir_sink_address
            joern_val = str(f.get("joern_sink_address", "null")).lower()
            if joern_val in ["null", "none"]:
                f.pop("joern_sink_address", None)
                f["ir_sink_address"] = offset if offset else "none"
            else:
                # Keep both if Joern actually provided something useful
                f["ir_sink_address"] = offset if offset else "none"

            # Always ensure args is last
            if "args" in f:
                args_data = f.pop("args")
                f["args"] = args_data

        with open(json_path, 'w') as out_f:
            json.dump(data, out_f, indent=2)
            
    #print(f"    [+] Provenance anchoring complete.")
    return reconciled_results