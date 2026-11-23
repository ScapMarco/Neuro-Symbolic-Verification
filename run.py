import os
import subprocess
import re

# Define your paths
tests_dir = "/home/marcos/Projects/Tests"
base_dir = "/home/marcos/Projects/Neuro-Symbolic-Verification/"

# Regex to catch the findings line. 
# It looks for "[-]", followed by the cwe name, a colon, and the number of findings.
findings_pattern = re.compile(r"\[-\]\s+(cwe_[\w]+):\s+(\d+)\s+finding\(s\)")

# Get a sorted list of all CWE binaries in the tests directory
binaries = sorted([f for f in os.listdir(tests_dir) if f.startswith("CWE-")])

# Dictionary to hold the final results for the summary
summary = {}

for binary_name in binaries:
    binary_path = os.path.join(tests_dir, binary_name)
    query_name = binary_name.split('_')[0].lower().replace('-', '_')
    
    print(f"[*] Starting analysis for: {binary_name} (Query: {query_name})")
    
    command = [
        "python", "-m", "core.orchestrator",
        binary_path,
        base_dir,
        "--queries", query_name,
        "--run-symexec"
    ]
    
    findings_count = "No output matched"
    
    try:
        # Use Popen to read output line-by-line in real-time
        with subprocess.Popen(command, cwd=base_dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True) as process:
            for line in process.stdout:
                # Print to terminal exactly as it happens
                print(line, end="") 
                
                # Scan the line for our regex pattern
                match = findings_pattern.search(line)
                if match:
                    findings_count = int(match.group(2))
        
        # Check if the process exited cleanly
        if process.returncode != 0:
            print(f"[-] Error running {binary_name}: Return code {process.returncode}\n")
            summary[binary_name] = "Failed execution"
        else:
            summary[binary_name] = findings_count
            print(f"[+] Successfully finished {binary_name}\n")
            
    except Exception as e:
        print(f"[-] Exception running {binary_name}: {e}\n")
        summary[binary_name] = "Exception"

# ==========================================
# Print the final summary table
# ==========================================
print("\n" + "="*50)
print("BATCH PROCESSING SUMMARY")
print("="*50)

for binary, count in summary.items():
    if isinstance(count, int):
        # Updated logic: > 0 is a True Positive, 0 is a False Negative
        status = "✅ DETECTED" if count > 0 else "❌ MISSED"
        # :<15 aligns the binary names into a neat column
        print(f"{binary:<15} | {count} finding(s) | {status}")
    else:
        print(f"{binary:<15} | {count}")

print("="*50 + "\n")