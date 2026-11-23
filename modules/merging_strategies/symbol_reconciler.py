import json
import re
from pathlib import Path

def reconcile_and_enrich(joern_results, symbol_map_path, output_base_dir):
    """
    Phase 2.5 Reconciler:
    - Heals function names and retrieves entry point addresses.
    - Substitutes empty 'function_addresses' with 'assembly_function_addresses'.
    - Ensures the address map is positioned near the top of the JSON.
    """
    #print(f"\n[*] Starting Provenance-Aware Symbol Reconciliation")
    enrichment_dir = output_base_dir / "llvm2cpg_enrichment"
    enrichment_dir.mkdir(parents=True, exist_ok=True)
    
    with open(symbol_map_path, 'r') as f:
        map_data = json.load(f)
    
    functions_meta = map_data.get("functions", {})       
    address_map = map_data.get("address_map", {})   

    # This is the "Gold Standard" map from Phase 1
    assembly_function_addresses = {name: meta["address"] for name, meta in functions_meta.items()}

    improved_queries = {}
    addr_regex = re.compile(r"(?:function_|sub_)([0-9a-fA-F]+)")

    for query_path, findings_json in joern_results.get("queries", {}).items():
        json_path = Path(findings_json)
        if not json_path.exists(): continue

        with open(json_path, 'r') as f:
            data = json.load(f)

        findings = data.get("findings", [])
        healed_findings = []
        seen_findings = set() 

        for finding in findings:
            joern_name = finding.get("in_function", "")
            match = addr_regex.search(joern_name)
            
            extracted_addr = f"0x{match.group(1).lower()}" if match else None
            real_name = address_map.get(extracted_addr) if extracted_addr else address_map.get(joern_name)
            final_func_name = real_name if real_name else joern_name

            # Filter PLT Stubs
            if final_func_name.endswith("@plt") or final_func_name.startswith("."):
                continue 

            # Deduplication
            finding_sig = (final_func_name, finding.get("sink_type"), finding.get("sink_code"))
            if finding_sig in seen_findings: continue 
            seen_findings.add(finding_sig)

            # --- PROVENANCE UPDATES ---
            finding["joern_sink_address"] = finding.pop("sink_address", "null")
            finding["in_function"] = final_func_name
            
            func_addr = extracted_addr or assembly_function_addresses.get(final_func_name)
            finding["assembly_function_address"] = func_addr if func_addr else "none"
            finding["assembly_reconciled"] = True if real_name != joern_name else False
            finding["ir_sink_address"] = "none" # Placeholder for IR Stage

            # Ensure args is last in the finding object
            if "args" in finding:
                args_content = finding.pop("args")
                finding["args"] = args_content

            healed_findings.append(finding)

        # --- REBUILD ROOT DICT FOR PROPER ORDERING ---
        new_root = {}
        for key, value in data.items():
            if key == "function_addresses":
                # BUG FIX: If empty, substitute. In any case, place it here (near top).
                if not value: 
                    new_root["assembly_function_addresses"] = assembly_function_addresses
                else:
                    new_root["function_addresses"] = value
                    new_root["assembly_function_addresses"] = assembly_function_addresses
            elif key == "findings":
                new_root["findings"] = healed_findings
            else:
                new_root[key] = value

        # Final check if the assembly field was ever added (in case key was missing)
        if "assembly_function_addresses" not in new_root:
            new_root["assembly_function_addresses"] = assembly_function_addresses

        out_file = enrichment_dir / f"{json_path.stem}.enriched.json"
        with open(out_file, 'w') as f:
            json.dump(new_root, f, indent=2)
        
        improved_queries[query_path] = out_file

    return {"queries": improved_queries}