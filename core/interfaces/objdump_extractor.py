import subprocess
import re
import json
from pathlib import Path
from core.utils.timing import Timer

def extract_assembly_map(binary_path: Path, output_dir: Path):
    """
    Creates a JSON map containing function addresses, names, and their 
    associated assembly instructions.
    """
    output_dir.mkdir(parents=True, exist_ok=True)
    output_file = output_dir / "symbol_map.json"
    
    try:
         with Timer() as t:
        # -d: disassemble executable sections
        # -M intel: (Optional) Use Intel syntax which is often easier for LLMs to read
            result = subprocess.check_output(
                ["objdump", "-d", "-M", "intel", str(binary_path)], 
                universal_newlines=True
            )
    except Exception as e:
        print(f" [!] Objdump Error: {e}")
        return {"error": str(e), "timing_ms": t.elapsed_ms if 't' in locals() else None}

    # Map structure: { "name": {"address": "0x...", "asm": "..."} }
    # Plus address-to-name lookup for reconciliation
    full_data = {
        "functions": {},
        "address_map": {} 
    }

    # Regex to find function headers: e.g. 00400560 <main>:
    func_header_pattern = re.compile(r"^([0-9a-fA-F]+)\s+<(.*)>:")
    
    current_func = None
    current_asm = []

    for line in result.splitlines():
        header_match = func_header_pattern.match(line)
        
        if header_match:
            # If we were tracking a function, save it before starting the next
            if current_func:
                full_data["functions"][current_func]["asm"] = "\n".join(current_asm)
            
            raw_addr = header_match.group(1)
            name = header_match.group(2)
            addr_hex = hex(int(raw_addr, 16))
            
            current_func = name
            current_asm = [] # Reset for new function
            
            full_data["functions"][name] = {
                "address": addr_hex,
                "asm": "" # Placeholder
            }
            full_data["address_map"][addr_hex] = name
            
        elif current_func:
            # Append assembly lines to the current function
            # Clean up leading whitespace/tabs for the LLM
            current_asm.append(line.strip())

    # Save the last function in the file
    if current_func:
        full_data["functions"][current_func]["asm"] = "\n".join(current_asm)

    with open(output_file, "w") as f:
        json.dump(full_data, f, indent=4)
    
    print(f"[*] Rich symbol map created: {len(full_data['functions'])} functions with assembly.")
    return {
        "symbol_map_path": output_file, 
        "count": len(full_data['functions']),
        "timing_ms": t.elapsed_ms if 't' in locals() else None
    }