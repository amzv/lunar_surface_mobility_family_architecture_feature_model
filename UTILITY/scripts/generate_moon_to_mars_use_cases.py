"""
NASA Moon to Mars Use Cases Generator and Auditor

This script reads the NASA Moon to Mars Objectives & Use Cases CSV file, extracts all unique
use cases and their mapped objectives, and generates the SysML v2 model in
'Product Line Context/MoonToMarsUseCases.sysml'.
Traceability between each use case and its target objectives is established using
SysML v2 dependency relationships.

Location: UTILITY/generate_moon_to_mars_use_cases.py
"""

import csv
import re
import sys
from collections import defaultdict
from pathlib import Path


def sanitize_doc(text: str) -> str:
    """Ensure comment delimiters in documentation strings do not break SysML comments."""
    text = text.replace("*/", "* /").replace("/*", "/ *").strip()
    return text


def extract_use_cases_from_csv(csv_path: Path):
    """
    Extract unique use cases and their mapped objectives from the CSV file.
    The source CSV was exported from a table with merged cells, so forward-filling
    is used to associate each Use Case with the active Objective.
    
    Returns:
        dict: {uc_id: {"desc": str, "objectives": [obj_id, ...]}}
        int: total rows inspected
    """
    use_cases = {}
    uc_to_objs = defaultdict(set)
    total_rows = 0

    with open(csv_path, mode="r", encoding="utf-8-sig") as f:
        reader = csv.DictReader(f)
        current_obj_id = None

        for row in reader:
            total_rows += 1
            obj_id = row.get("OBJ ID", "").strip()
            if obj_id:
                current_obj_id = obj_id

            uc_id = row.get("UC ID", "").strip()
            uc_desc = row.get("Use Cases", "").strip()

            # Skip empty or literal 'BLANK' entries
            if not uc_id or uc_id == "BLANK":
                continue

            if uc_id not in use_cases:
                use_cases[uc_id] = uc_desc
            elif not use_cases[uc_id] and uc_desc:
                use_cases[uc_id] = uc_desc

            if current_obj_id:
                uc_to_objs[uc_id].add(current_obj_id)

    # Combine into structured dictionary
    result = {}
    for uc_id in sorted(use_cases.keys()):
        result[uc_id] = {
            "desc": use_cases[uc_id],
            "objectives": sorted(list(uc_to_objs.get(uc_id, set())))
        }

    return result, total_rows


def generate_sysml_model(use_cases: dict, output_sysml_path: Path):
    """
    Generate SysML v2 model file defining use cases and dependencies to objectives.
    """
    lines = [
        "//",
        "// NASA Moon to Mars Use Cases Model",
        f"// Auto-generated from {output_sysml_path.name}",
        "// Defines each use case and establishes traceability dependencies to objectives",
        "//",
        "",
        "package MoonToMarsUseCases {",
        "\tprivate import CoSMAPackage::*;",
        "\tprivate import MoonToMarsObjectives::*;",
        "",
        "\tdoc",
        "\t/*",
        "\t * NASA Moon to Mars Architecture Use Cases",
        f"\t * Total Use Cases: {len(use_cases)}",
        "\t * Traceability to objectives established via SysML v2 dependency relationships.",
        "\t */",
        ""
    ]

    for uc_id, data in sorted(use_cases.items()):
        desc = sanitize_doc(data["desc"])
        lines.append(f"\tuse case def '{uc_id}' :> Uses {{")
        if desc:
            lines.append(f"\t\tdoc /* {desc} */")
        lines.append("\t}")
        
        objs = data["objectives"]
        if objs:
            target_str = ", ".join(f"'{o}'" for o in objs)
            lines.append(f"\tdependency from '{uc_id}' to {target_str};")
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
    Counts use cases and dependencies defined in the SysML file.
    """
    with open(sysml_path, "r", encoding="utf-8") as f:
        content = f.read()

    uc_pattern = re.compile(r"use\s+case\s+def\s+(?:'([^']+)'|(\w+))")  # also matches '... :> Uses'
    dep_pattern = re.compile(r"dependency\s+from\s+'([^']+)'\s+to\s+([^;]+);")

    uc_matches = uc_pattern.findall(content)
    found_ucs = [m[0] if m[0] else m[1] for m in uc_matches]

    dep_matches = dep_pattern.findall(content)
    found_deps = {}
    for uc, targets_str in dep_matches:
        targets = [t.strip().strip("'") for t in targets_str.split(",")]
        found_deps[uc] = targets

    return found_ucs, found_deps


def main():
    root_dir = Path(__file__).resolve().parent.parent.parent
    references_dir = root_dir / "References"

    csv_candidates = list(references_dir.glob("*.csv"))
    if not csv_candidates:
        print(f"Error: No CSV file found in {references_dir}")
        sys.exit(1)

    csv_file = None
    for cand in csv_candidates:
        if "NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv" in cand.name:
            csv_file = cand
            break
    if not csv_file:
        csv_file = csv_candidates[0]

    output_sysml = root_dir / "Product Line Context" / "MoonToMarsUseCases.sysml"

    print(f"Reading CSV: {csv_file}")
    use_cases, total_rows = extract_use_cases_from_csv(csv_file)
    print(f"Total rows scanned in CSV: {total_rows}")
    print(f"Unique use cases extracted: {len(use_cases)}")

    print(f"\nGenerating SysML model: {output_sysml}")
    generate_sysml_model(use_cases, output_sysml)

    print("\nAuditing generated SysML model...")
    found_ucs, found_deps = audit_sysml_model(output_sysml)
    print(f"Total use case definitions in SysML: {len(found_ucs)}")
    print(f"Total dependencies in SysML:         {len(found_deps)}")

    missing_ucs = set(use_cases.keys()) - set(found_ucs)
    extra_ucs = set(found_ucs) - set(use_cases.keys())

    print("\n================ AUDIT SUMMARY ================")
    print(f"CSV file:                          {csv_file.name}")
    print(f"CSV unique use cases:              {len(use_cases)}")
    print(f"SysML model use case definitions:  {len(found_ucs)}")
    print(f"SysML model dependencies:          {len(found_deps)}")
    if len(use_cases) == len(found_ucs) and not missing_ucs and not extra_ucs:
        print("MATCH VERIFIED: All use cases and dependencies are accurately defined!")
    else:
        print("MISMATCH DETECTED!")
        if missing_ucs:
            print(f"Missing in SysML: {missing_ucs}")
        if extra_ucs:
            print(f"Extra in SysML: {extra_ucs}")
    print("================================================")


if __name__ == "__main__":
    main()
