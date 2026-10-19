"""
NASA Moon to Mars Objectives Generator and Auditor

This script reads the NASA Moon to Mars Objectives CSV file, extracts all unique
objectives, and generates the SysML v2 model in 'Product Line Context/MoonToMarsObjectives.sysml'
defining each objective as a Goal specializing CoSMAPackage::Goal.

Location: UTILITY/generate_moon_to_mars_objectives.py
"""

import csv
import re
import sys
from pathlib import Path

def sanitize_doc(text: str) -> str:
    """Ensure comment delimiters in documentation strings do not break SysML comments."""
    text = text.replace("*/", "* /").replace("/*", "/ *").strip()
    return text

def extract_objectives_from_csv(csv_path: Path):
    """
    Extract unique objectives from the CSV file.
    Returns:
        dict: {obj_id: description}
        int: total rows inspected
    """
    objectives = {}
    total_rows = 0

    with open(csv_path, mode="r", encoding="utf-8-sig") as f:
        reader = csv.DictReader(f)
        for row in reader:
            total_rows += 1
            obj_id = row.get("OBJ ID", "").strip()
            obj_desc = row.get("Objectives", "").strip()

            if not obj_id and not obj_desc:
                continue

            # Some rows might have ID but no description or vice versa if table is sparse
            if obj_id:
                if obj_id in objectives:
                    # Update description if currently empty or check for consistency
                    if not objectives[obj_id] and obj_desc:
                        objectives[obj_id] = obj_desc
                    elif obj_desc and objectives[obj_id] != obj_desc:
                        # Normalize whitespace for minor differences
                        if " ".join(objectives[obj_id].split()) != " ".join(obj_desc.split()):
                            print(f"Warning: Discrepancy for {obj_id}")
                else:
                    objectives[obj_id] = obj_desc

    return objectives, total_rows

def generate_sysml_model(objectives: dict, output_sysml_path: Path):
    """
    Generate SysML v2 model file adhering to CoSMAPackage specifications.
    """
    lines = [
        "//",
        "// NASA Moon to Mars Objectives Model",
        f"// Auto-generated from {output_sysml_path.name}",
        "// Defines each objective as a Goal specializing CoSMAPackage::Goal",
        "//",
        "",
        "package MoonToMarsObjectives {",
        "\tprivate import CoSMAPackage::*;",
        "",
        "\tdoc",
        "\t/*",
        "\t * NASA Moon to Mars Architecture Objectives",
        f"\t * Total Objectives: {len(objectives)}",
        "\t * Defined as goals specializing CoSMAPackage::Goal.",
        "\t */",
        ""
    ]

    sorted_ids = sorted(objectives.keys())

    for obj_id in sorted_ids:
        desc = sanitize_doc(objectives[obj_id])
        lines.append(f"\trequirement def '{obj_id}' :> Goal {{")
        if desc:
            lines.append(f"\t\tdoc /* {desc} */")
        lines.append("\t}")
        lines.append("")

    lines.append("}")
    lines.append("")

    content = "\n".join(lines)
    output_sysml_path.parent.mkdir(parents=True, exist_ok=True)
    with open(output_sysml_path, "w", encoding="utf-8") as f:
        f.write(content)

    return content

def audit_sysml_model(sysml_path: Path):
    """
    Counts goals defined in the SysML file.
    Matches requirement def '<ID>' :> Goal or requirement def <ID> :> Goal
    """
    with open(sysml_path, "r", encoding="utf-8") as f:
        content = f.read()

    pattern = re.compile(r"requirement\s+def\s+(?:'([^']+)'|(\w+))\s+:>\s*Goal")
    matches = pattern.findall(content)
    found_ids = [m[0] if m[0] else m[1] for m in matches]
    return found_ids

def main():
    root_dir = Path(__file__).resolve().parent.parent.parent
    references_dir = root_dir / "References"
    
    # Locate the active CSV in References
    csv_candidates = list(references_dir.glob("*.csv"))
    if not csv_candidates:
        print(f"Error: No CSV file found in {references_dir}")
        sys.exit(1)
        
    # Prefer NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv if present
    csv_file = None
    for cand in csv_candidates:
        if "NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv" in cand.name:
            csv_file = cand
            break
    if not csv_file:
        csv_file = csv_candidates[0]

    # Destination in Product Line Context
    sysml_file = root_dir / "Product Line Context" / "MoonToMarsObjectives.sysml"

    print(f"Reading CSV: {csv_file}")
    objectives, total_rows = extract_objectives_from_csv(csv_file)
    csv_goal_count = len(objectives)
    print(f"Total rows scanned in CSV: {total_rows}")
    print(f"Unique objectives in CSV: {csv_goal_count}")

    print(f"\nGenerating SysML model: {sysml_file}")
    generate_sysml_model(objectives, sysml_file)

    print("\nAuditing generated SysML model...")
    sysml_goal_ids = audit_sysml_model(sysml_file)
    sysml_goal_count = len(sysml_goal_ids)
    print(f"Total goals defined in SysML model: {sysml_goal_count}")

    # Cross-comparison
    missing_in_sysml = set(objectives.keys()) - set(sysml_goal_ids)
    extra_in_sysml = set(sysml_goal_ids) - set(objectives.keys())

    print("\n================ AUDIT SUMMARY ================")
    print(f"CSV file:                      {csv_file.name}")
    print(f"CSV unique objectives count:   {csv_goal_count}")
    print(f"SysML model goals count:       {sysml_goal_count}")
    if csv_goal_count == sysml_goal_count and not missing_in_sysml and not extra_in_sysml:
        print("MATCH VERIFIED: All objectives from CSV are accurately defined in SysML model!")
    else:
        print("MISMATCH DETECTED!")
        if missing_in_sysml:
            print(f"Missing in SysML: {missing_in_sysml}")
        if extra_in_sysml:
            print(f"Extra in SysML: {extra_in_sysml}")
    print("================================================")
    
    print("\nList of defined Objective IDs:")
    for obj_id in sorted(objectives.keys()):
        preview = objectives[obj_id][:60] + "..." if len(objectives[obj_id]) > 60 else objectives[obj_id]
        print(f"  [{obj_id}] {preview}")

if __name__ == "__main__":
    main()
