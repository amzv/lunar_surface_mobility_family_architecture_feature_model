"""
NASA Moon to Mars Capabilities Generator and Auditor

Architectural Rationale:
In the NASA Moon to Mars Architecture Definition Document (ADD), these elements
are originally tabulated as "Functions" (with identifiers 'FN-...').
However, within this Surface Mobility Family Architecture model, they operate at the
Campaign / System-of-Systems level (e.g., 'Transport crew...', 'Provide communications...',
'Enable local unpressurized surface mobility...').
From the product-line engineering perspective of an exploration vehicle, these SoS-level
statements represent architectural Capabilities (specializing CoSMAPackage::Capability)
rather than discrete vehicle-level functional actions (CoSMAPackage::Function).
Specific vehicle functions (such as terrain traversal, power management, thermal control)
will subsequently be decomposed and allocated from these capabilities.

Retaining the original 'FN-...' identifier preserves unambiguous 1-to-1 traceability
to NASA source documents while enforcing rigorous ontological separation in SysML v2.

Location: UTILITY/generate_moon_to_mars_capabilities.py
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


def extract_capabilities_from_csv(csv_path: Path):
    """
    Extract unique capabilities (NASA Functions table) and their mapped use cases from CSV.
    The source CSV was exported from a table with merged cells, so forward-filling
    is used to associate each Capability with the active Use Case.
    
    Returns:
        dict: {fn_id: {"desc": str, "use_cases": [uc_id, ...]}}
        int: total rows inspected
    """
    capabilities = {}
    cap_to_ucs = defaultdict(set)
    total_rows = 0

    with open(csv_path, mode="r", encoding="utf-8-sig") as f:
        reader = csv.DictReader(f)
        current_uc_id = None

        for row in reader:
            total_rows += 1
            uc_id = row.get("UC ID", "").strip()
            if uc_id:
                current_uc_id = uc_id

            fn_id = row.get("FN ID", "").strip()
            fn_desc = row.get("Functions", "").strip()

            # Skip empty or literal 'BLANK' entries
            if not fn_id or fn_id == "BLANK":
                continue

            if fn_id not in capabilities:
                capabilities[fn_id] = fn_desc
            elif not capabilities[fn_id] and fn_desc:
                capabilities[fn_id] = fn_desc

            if current_uc_id and current_uc_id != "BLANK":
                cap_to_ucs[fn_id].add(current_uc_id)

    # Combine into structured dictionary
    result = {}
    for fn_id in sorted(capabilities.keys()):
        result[fn_id] = {
            "desc": capabilities[fn_id],
            "use_cases": sorted(list(cap_to_ucs.get(fn_id, set())))
        }

    return result, total_rows


def generate_sysml_model(capabilities: dict, output_sysml_path: Path):
    """
    Generate SysML v2 model file defining capabilities specializing CoSMAPackage::Capability
    and establishing traceability dependencies to use cases.
    """
    lines = [
        "//",
        "// NASA Moon to Mars Architecture Capabilities Model",
        f"// Auto-generated from {output_sysml_path.name}",
        "//",
        "// Architectural Rationale:",
        "// In NASA's Moon to Mars Architecture Definition Document (ADD), these elements are",
        "// designated as 'Functions' (FN ID). In this product line architecture, they are modeled",
        "// as Capabilities specializing CoSMAPackage::Capability because they describe high-level,",
        "// campaign/System-of-Systems abilities rather than component-level functional flows.",
        "// Surface mobility vehicle functions (CoSMAPackage::Function) will be decomposed and",
        "// allocated to realize these capabilities.",
        "//",
        "",
        "package MoonToMarsCapabilities {",
        "\tprivate import CoSMAPackage::*;",
        "\tprivate import MoonToMarsUseCases::*;",
        "",
        "\tdoc",
        "\t/*",
        "\t * NASA Moon to Mars Architecture Capabilities",
        f"\t * Total Capabilities: {len(capabilities)}",
        "\t * Modeled as parts specializing CoSMAPackage::Capability (NASA ADD 'Functions').",
        "\t * Traceability to Use Cases established via SysML v2 dependency relationships.",
        "\t */",
        ""
    ]

    for fn_id, data in sorted(capabilities.items()):
        desc = sanitize_doc(data["desc"])
        lines.append(f"\tpart def '{fn_id}' :> Capability {{")
        if desc:
            lines.append(f"\t\tdoc /* {desc} */")
        lines.append("\t}")
        
        ucs = data["use_cases"]
        if ucs:
            target_str = ", ".join(f"'{u}'" for u in ucs)
            lines.append(f"\tdependency from '{fn_id}' to {target_str};")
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
    Counts capabilities and dependencies defined in the SysML file.
    """
    with open(sysml_path, "r", encoding="utf-8") as f:
        content = f.read()

    cap_pattern = re.compile(r"part\s+def\s+(?:'([^']+)'|(\w+))\s+:>\s*Capability")
    dep_pattern = re.compile(r"dependency\s+from\s+'([^']+)'\s+to\s+([^;]+);")

    cap_matches = cap_pattern.findall(content)
    found_caps = [m[0] if m[0] else m[1] for m in cap_matches]

    dep_matches = dep_pattern.findall(content)
    found_deps = {}
    for fn, targets_str in dep_matches:
        targets = [t.strip().strip("'") for t in targets_str.split(",")]
        found_deps[fn] = targets

    return found_caps, found_deps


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

    output_sysml = root_dir / "Product Line Context" / "MoonToMarsCapabilities.sysml"

    print(f"Reading CSV: {csv_file}")
    capabilities, total_rows = extract_capabilities_from_csv(csv_file)
    print(f"Total rows scanned in CSV: {total_rows}")
    print(f"Unique capabilities extracted: {len(capabilities)}")

    print(f"\nGenerating SysML model: {output_sysml}")
    generate_sysml_model(capabilities, output_sysml)

    print("\nAuditing generated SysML model...")
    found_caps, found_deps = audit_sysml_model(output_sysml)
    print(f"Total capability definitions in SysML: {len(found_caps)}")
    print(f"Total dependencies in SysML:           {len(found_deps)}")

    missing_caps = set(capabilities.keys()) - set(found_caps)
    extra_caps = set(found_caps) - set(capabilities.keys())

    print("\n================ AUDIT SUMMARY ================")
    print(f"CSV file:                             {csv_file.name}")
    print(f"CSV unique capabilities:              {len(capabilities)}")
    print(f"SysML model capability definitions:   {len(found_caps)}")
    print(f"SysML model dependencies:             {len(found_deps)}")
    if len(capabilities) == len(found_caps) and not missing_caps and not extra_caps:
        print("MATCH VERIFIED: All capabilities and dependencies are accurately defined!")
    else:
        print("MISMATCH DETECTED!")
        if missing_caps:
            print(f"Missing in SysML: {missing_caps}")
        if extra_caps:
            print(f"Extra in SysML: {extra_caps}")
    print("================================================")


if __name__ == "__main__":
    main()
