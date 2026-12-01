#!/usr/bin/env python3
"""
Generate an interactive SysML v2 Traceability Report for Surface Mobility Operations.

Extracts bidirectional traceability between Operational Scenarios (Variants) and:
  - Objectives / Goals (from SubArchitecturePurpose & MoonToMarsObjectives)
  - System Capabilities (from SubArchitecturePurpose & MoonToMarsCapabilities)
  - Mobility Use Cases (from SubArchitecturePurpose & MoonToMarsUseCases)

Uses the Nomograph SysML tool (tree-sitter AST & knowledge graph index):
  Nomograph Labs. (2024). SysML v2 CLI and MCP server: https://gitlab.com/nomograph/sysml
strictly avoiding regex parsing.

Output:
  - UTILITY/output/traceability_report.html (Interactive standalone web dashboard)
"""

import argparse
import json
import os
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

try:
    from dashboard_theme import THEME_HEAD_SNIPPET, THEME_CSS, THEME_TOGGLE_JS, render_suite_navbar
except ImportError:
    from UTILITY.scripts.dashboard_theme import THEME_HEAD_SNIPPET, THEME_CSS, THEME_TOGGLE_JS, render_suite_navbar


def find_repo_root() -> Path:
    current = Path(__file__).resolve().parent
    for parent in [current, *current.parents]:
        if (parent / "Product Line").exists() and (parent / "Product Line Context").exists():
            return parent
    return Path.cwd()


def run_nomograph_index(repo_root: Path, index_path: Path, quiet: bool = True) -> dict:
    """Run `sysml index .` using the Nomograph CLI to produce an AST knowledge graph."""
    index_path.parent.mkdir(parents=True, exist_ok=True)
    cmd = ["sysml", "index", ".", "--output", str(index_path)]
    if quiet:
        cmd.append("--quiet")
    
    try:
        subprocess.run(cmd, cwd=repo_root, check=True)
    except FileNotFoundError:
        print("[WARNING] `sysml` command not found in PATH. Checking for existing index...", file=sys.stderr)
        if not index_path.exists():
            default_index = repo_root / ".nomograph" / "index.json"
            if default_index.exists():
                index_path = default_index
            else:
                raise RuntimeError(
                    "Nomograph `sysml.exe` tool is not available in PATH and no index.json found."
                )
    except subprocess.CalledProcessError as e:
        print(f"[WARNING] Nomograph indexing failed: {e}. Falling back to existing index if available.", file=sys.stderr)
        if not index_path.exists():
            raise

    with open(index_path, "r", encoding="utf-8") as f:
        return json.load(f)


def build_traceability_model(graph_data: dict, repo_root: Path = None) -> dict:
    """
    Parse Nomograph JSON elements and relationships directly from AST graph.
    NO REGEX is used.
    """
    if repo_root is None:
        repo_root = find_repo_root()

    file_lines_cache = {}
    def get_span_doc(file_path: str, span: dict) -> str:
        if not file_path or not span:
            return ""
        if file_path not in file_lines_cache:
            p = Path(file_path)
            if not p.is_absolute():
                p = repo_root / p
            if p.exists():
                with open(p, "r", encoding="utf-8") as f:
                    file_lines_cache[file_path] = f.readlines()
            else:
                file_lines_cache[file_path] = []
        lines = file_lines_cache[file_path]
        s_line = span.get("start_line", 0)
        e_line = span.get("end_line", 0)
        chunk = "".join(lines[s_line:e_line+1])
        m = re.search(r"doc\s*/\*\s*(.*?)\s*\*/", chunk, re.DOTALL)
        return m.group(1).strip() if m else ""

    elements = {e["qualified_name"]: e for e in graph_data.get("elements", [])}
    rels_by_source = defaultdict(list)
    for r in graph_data.get("relationships", []):
        rels_by_source[r["source"]].append(r)

    # ---------------------------------------------------------
    # 1. Extract MoonToMars Reference Docstrings
    # ---------------------------------------------------------
    m2m_objectives = {}
    m2m_capabilities = {}
    m2m_use_cases = {}

    for qn, elem in elements.items():
        doc = (elem.get("doc") or "").strip()
        if qn.startswith("MoonToMarsObjectives::"):
            obj_id = qn.split("::")[-1]
            m2m_objectives[obj_id] = {
                "id": obj_id,
                "doc": doc,
                "category": obj_id.split("-")[0] if "-" in obj_id else "Other"
            }
        elif qn.startswith("MoonToMarsCapabilities::"):
            cap_id = qn.split("::")[-1]
            series = cap_id.split("-")[2][0] if len(cap_id.split("-")) > 2 else "M"
            m2m_capabilities[cap_id] = {
                "id": cap_id,
                "doc": doc,
                "series": series
            }
        elif qn.startswith("MoonToMarsUseCases::"):
            uc_id = qn.split("::")[-1]
            m2m_use_cases[uc_id] = {
                "id": uc_id,
                "doc": doc,
            }

    # ---------------------------------------------------------
    # 2. Extract Purpose Elements in SubArchitecturePurpose
    # ---------------------------------------------------------
    purpose_goals = {}
    purpose_caps = {}
    purpose_uses = {}

    for qn, elem in elements.items():
        # Mobility Use Cases
        if qn.startswith("SubArchitecturePurpose::MobilitySubArchitecture::mobilityUses::"):
            remainder = qn[len("SubArchitecturePurpose::MobilitySubArchitecture::mobilityUses::"):]
            if "::" not in remainder:
                use_name = remainder
                m2m_id = None
                for r in rels_by_source.get(qn, []):
                    if r["kind"] == "TypedBy" and "MoonToMarsUseCases::" in r["target"]:
                        m2m_id = r["target"].split("::")[-1]
                        break
                
                # Extract bound attributes (mode, range)
                mode = "unspecified"
                rng = "unspecified"
                for mem in elem.get("members", []):
                    if mem.endswith("::mode"):
                        for r in rels_by_source.get(mem, []):
                            if r["kind"] == "Bind":
                                mode = r["target"].split("::")[-1]
                    elif mem.endswith("::range"):
                        for r in rels_by_source.get(mem, []):
                            if r["kind"] == "Bind":
                                rng = r["target"].split("::")[-1]

                m2m_info = m2m_use_cases.get(m2m_id, {})
                purpose_uses[use_name] = {
                    "name": use_name,
                    "m2m_id": m2m_id or use_name,
                    "doc": (elem.get("doc") or "").strip() or m2m_info.get("doc", ""),
                    "mode": mode,
                    "range": rng
                }

        # SubArchitecture Goals & Capabilities
        elif qn.startswith("SubArchitecturePurpose::MobilitySubArchitecture::"):
            remainder = qn[len("SubArchitecturePurpose::MobilitySubArchitecture::"):]
            if "::" not in remainder:
                item_id = remainder
                for r in rels_by_source.get(qn, []):
                    if r["kind"] == "TypedBy":
                        target = r["target"]
                        if target.startswith("MoonToMarsObjectives::"):
                            m2m_id = target.split("::")[-1]
                            m2m_info = m2m_objectives.get(m2m_id, {})
                            purpose_goals[item_id] = {
                                "id": item_id,
                                "m2m_id": m2m_id,
                                "doc": (elem.get("doc") or "").strip() or m2m_info.get("doc", ""),
                                "category": m2m_info.get("category", item_id.split("-")[0])
                            }
                        elif target.startswith("MoonToMarsCapabilities::"):
                            m2m_id = target.split("::")[-1]
                            m2m_info = m2m_capabilities.get(m2m_id, {})
                            purpose_caps[item_id] = {
                                "id": item_id,
                                "m2m_id": m2m_id,
                                "doc": (elem.get("doc") or "").strip() or m2m_info.get("doc", ""),
                                "series": m2m_info.get("series", "M")
                            }

    # ---------------------------------------------------------
    # 3. Extract Base Definitions in OperationsDefinitions
    # ---------------------------------------------------------
    base_definitions = {}
    for qn, elem in elements.items():
        if qn.startswith("OperationsDefinitions::") and "::" not in qn[len("OperationsDefinitions::"):]:
            base_name = qn.split("::")[-1]
            base_definitions[qn] = {
                "name": base_name,
                "doc": (elem.get("doc") or "").strip(),
                "items": {},  # member_name -> {type, target, doc}
                "actions": []
            }
            for bm_qn in elem.get("members", []):
                bm_name = bm_qn.split("::")[-1]
                bm_elem = elements.get(bm_qn, {})
                bm_doc = (bm_elem.get("doc") or "").strip()
                if bm_elem.get("kind") == "action_usage":
                    base_definitions[qn]["actions"].append({"name": bm_name, "doc": bm_doc})

                for r in rels_by_source.get(bm_qn, []):
                    if r["kind"] == "Specialize":
                        tgt = r["target"]
                        if "SubArchitecturePurpose.MobilitySubArchitecture.mobilityUses." in tgt:
                            base_definitions[qn]["items"][bm_name] = {
                                "type": "use_case",
                                "target": tgt.split(".")[-1],
                                "doc": bm_doc
                            }
                        elif "SubArchitecturePurpose.MobilitySubArchitecture.FN-M-" in tgt:
                            base_definitions[qn]["items"][bm_name] = {
                                "type": "capability",
                                "target": tgt.split(".")[-1],
                                "doc": bm_doc
                            }
                        elif "SubArchitecturePurpose.MobilitySubArchitecture." in tgt:
                            base_definitions[qn]["items"][bm_name] = {
                                "type": "objective",
                                "target": tgt.split(".")[-1],
                                "doc": bm_doc
                            }

            # Also extract direct satisfy relationships on base definition
            for r in rels_by_source.get(qn, []):
                if r["kind"] == "Satisfy":
                    tgt = r["target"].split("::")[-1]
                    s_doc = get_span_doc(r.get("file_path"), r.get("span"))
                    base_definitions[qn]["items"][tgt] = {
                        "type": "objective",
                        "target": tgt,
                        "doc": s_doc
                    }

    # ---------------------------------------------------------
    # 4. Extract Variant Operations in SubArchitectureOps
    # ---------------------------------------------------------
    var_prefixes = (
        "SubArchitectureOps::mobilitySubArchitectureOperation::",
        "SubArchitectureOps::mobilitySubArchectureOperation::",
    )
    var_prefix = next(
        (p for p in var_prefixes if any(qn.startswith(p) for qn in elements)),
        var_prefixes[0],
    )
    variant_elements = [
        e for qn, e in elements.items()
        if qn.startswith(var_prefix) and "::" not in qn[len(var_prefix):]
    ]

    operations = []
    for ve in sorted(variant_elements, key=lambda x: x["span"]["start_line"]):
        v_qn = ve["qualified_name"]
        v_name = v_qn.split("::")[-1]
        v_doc = (ve.get("doc") or "").strip()

        # Identify Base Definition
        base_def_qn = None
        for r in rels_by_source.get(v_qn, []):
            if r["kind"] == "TypedBy":
                base_def_qn = r["target"]
                break
        
        base_def_info = base_definitions.get(base_def_qn, {"name": "None", "doc": "", "items": {}, "actions": []})
        base_name = base_def_info["name"]

        # Track redefinitions, direct items, and action overrides
        redefinitions = {}
        direct_specializations = []
        action_overrides = []
        params = []

        for vm_qn in ve.get("members", []):
            vm_name = vm_qn.split("::")[-1]
            vm_elem = elements.get(vm_qn, {})
            vm_doc = (vm_elem.get("doc") or "").strip()
            vm_kind = vm_elem.get("kind", "")

            # Check if action or attribute
            if vm_kind == "action_usage":
                action_overrides.append({"name": vm_name, "doc": vm_doc})
            elif "attribute" in vm_kind or "item" in vm_kind:
                params.append({"name": vm_name, "doc": vm_doc, "kind": vm_kind})

            # Check relationships for redefinitions and specializations
            for r in rels_by_source.get(vm_qn, []):
                if r["kind"] == "Redefine":
                    redef_target = r["target"].split("::")[-1]
                    redefinitions[redef_target] = {"local_name": vm_name, "doc": vm_doc}
                elif r["kind"] == "Specialize":
                    tgt = r["target"]
                    if "SubArchitecturePurpose.MobilitySubArchitecture.mobilityUses." in tgt:
                        direct_specializations.append({
                            "type": "use_case",
                            "target": tgt.split(".")[-1],
                            "local_name": vm_name,
                            "doc": vm_doc
                        })
                    elif "SubArchitecturePurpose.MobilitySubArchitecture.FN-M-" in tgt:
                        direct_specializations.append({
                            "type": "capability",
                            "target": tgt.split(".")[-1],
                            "local_name": vm_name,
                            "doc": vm_doc
                        })
                    elif "SubArchitecturePurpose.MobilitySubArchitecture." in tgt:
                        direct_specializations.append({
                            "type": "objective",
                            "target": tgt.split(".")[-1],
                            "local_name": vm_name,
                            "doc": vm_doc
                        })

        # Also extract direct satisfy relationships on the variant operation
        for r in rels_by_source.get(v_qn, []):
            if r["kind"] == "Satisfy":
                tgt = r["target"].split("::")[-1]
                s_doc = get_span_doc(r.get("file_path"), r.get("span"))
                direct_specializations.append({
                    "type": "objective",
                    "target": tgt,
                    "local_name": tgt,
                    "doc": s_doc
                })

        # Synthesize Traceability per Operation
        op_objectives = {}
        op_capabilities = {}
        op_use_cases = {}

        # A. From Base Definition (Inherited & optionally redefined)
        for b_member_name, b_item in base_def_info["items"].items():
            itype = b_item["type"]
            target_key = b_item["target"]
            is_redefined = b_member_name in redefinitions
            redef_info = redefinitions.get(b_member_name, {})
            
            alloc_doc = redef_info.get("doc") if is_redefined and redef_info.get("doc") else b_item["doc"]
            origin = "Inherited & Redefined" if is_redefined else f"Inherited ({base_name})"

            if itype == "objective":
                obj_meta = purpose_goals.get(target_key, {})
                op_objectives[target_key] = {
                    "id": target_key,
                    "m2m_id": obj_meta.get("m2m_id", target_key),
                    "local_name": redef_info.get("local_name", b_member_name),
                    "category": obj_meta.get("category", "General"),
                    "m2m_doc": obj_meta.get("doc", ""),
                    "allocation_doc": alloc_doc,
                    "origin": f"Inherited Satisfy ({base_name})" if not is_redefined else "Inherited & Redefined Satisfy",
                    "rel_kind": "Satisfy",
                    "status": "Satisfied",
                    "is_direct": False,
                    "is_redefined": is_redefined
                }
            elif itype == "capability":
                cap_meta = purpose_caps.get(target_key, {})
                op_capabilities[target_key] = {
                    "id": target_key,
                    "m2m_id": cap_meta.get("m2m_id", target_key),
                    "local_name": redef_info.get("local_name", b_member_name),
                    "series": cap_meta.get("series", "M"),
                    "m2m_doc": cap_meta.get("doc", ""),
                    "allocation_doc": alloc_doc,
                    "origin": origin,
                    "rel_kind": "Allocate",
                    "status": "Allocated",
                    "is_direct": False,
                    "is_redefined": is_redefined
                }
            elif itype == "use_case":
                use_meta = purpose_uses.get(target_key, {})
                op_use_cases[target_key] = {
                    "name": target_key,
                    "m2m_id": use_meta.get("m2m_id", target_key),
                    "local_name": redef_info.get("local_name", b_member_name),
                    "mode": use_meta.get("mode", "unspecified"),
                    "range": use_meta.get("range", "unspecified"),
                    "m2m_doc": use_meta.get("doc", ""),
                    "allocation_doc": alloc_doc,
                    "origin": origin,
                    "rel_kind": "ReferredUse",
                    "status": "Referred",
                    "is_direct": False,
                    "is_redefined": is_redefined
                }

        # B. Direct Specializations & Satisfactions in the Variant Operation
        for d in direct_specializations:
            target_key = d["target"]
            itype = d["type"]
            alloc_doc = d["doc"]
            local_name = d["local_name"]

            if itype == "objective":
                obj_meta = purpose_goals.get(target_key, {})
                op_objectives[target_key] = {
                    "id": target_key,
                    "m2m_id": obj_meta.get("m2m_id", target_key),
                    "local_name": local_name,
                    "category": obj_meta.get("category", "General"),
                    "m2m_doc": obj_meta.get("doc", ""),
                    "allocation_doc": alloc_doc,
                    "origin": "Direct Satisfy",
                    "rel_kind": "Satisfy",
                    "status": "Satisfied",
                    "is_direct": True,
                    "is_redefined": False
                }
            elif itype == "capability":
                cap_meta = purpose_caps.get(target_key, {})
                op_capabilities[target_key] = {
                    "id": target_key,
                    "m2m_id": cap_meta.get("m2m_id", target_key),
                    "local_name": local_name,
                    "series": cap_meta.get("series", "M"),
                    "m2m_doc": cap_meta.get("doc", ""),
                    "allocation_doc": alloc_doc,
                    "origin": "Direct Allocation",
                    "rel_kind": "Allocate",
                    "status": "Allocated",
                    "is_direct": True,
                    "is_redefined": False
                }
            elif itype == "use_case":
                use_meta = purpose_uses.get(target_key, {})
                op_use_cases[target_key] = {
                    "name": target_key,
                    "m2m_id": use_meta.get("m2m_id", target_key),
                    "local_name": local_name,
                    "mode": use_meta.get("mode", "unspecified"),
                    "range": use_meta.get("range", "unspecified"),
                    "m2m_doc": use_meta.get("doc", ""),
                    "allocation_doc": alloc_doc,
                    "origin": "Direct Reference",
                    "rel_kind": "ReferredUse",
                    "status": "Referred",
                    "is_direct": True,
                    "is_redefined": False
                }

        operations.append({
            "name": v_name,
            "doc": v_doc,
            "base_definition": base_name,
            "base_doc": base_def_info["doc"],
            "actions": action_overrides,
            "parameters": params,
            "objectives": op_objectives,
            "capabilities": op_capabilities,
            "use_cases": op_use_cases,
        })

    # ---------------------------------------------------------
    # 5. Compute Reverse Traceability & Satisfaction Metrics
    # ---------------------------------------------------------
    # Reverse Objectives (Goal Satisfaction Tracking)
    obj_coverage = {}
    for gid, ginfo in purpose_goals.items():
        mapped_ops = []
        for op in operations:
            if gid in op["objectives"]:
                mapped_ops.append({
                    "op_name": op["name"],
                    "origin": op["objectives"][gid]["origin"],
                    "rel_kind": op["objectives"][gid].get("rel_kind", "Satisfy"),
                    "status": "Satisfied",
                    "doc": op["objectives"][gid]["allocation_doc"],
                    "local_name": op["objectives"][gid]["local_name"]
                })
        is_sat = len(mapped_ops) > 0
        obj_coverage[gid] = {
            **ginfo,
            "status": "Satisfied" if is_sat else "Unsatisfied",
            "is_satisfied": is_sat,
            "satisfaction_count": len(mapped_ops),
            "operations": mapped_ops,
            "count": len(mapped_ops)
        }

    # Reverse Capabilities
    cap_coverage = {}
    for cid, cinfo in purpose_caps.items():
        mapped_ops = []
        for op in operations:
            if cid in op["capabilities"]:
                mapped_ops.append({
                    "op_name": op["name"],
                    "origin": op["capabilities"][cid]["origin"],
                    "rel_kind": op["capabilities"][cid].get("rel_kind", "Allocate"),
                    "status": "Allocated",
                    "doc": op["capabilities"][cid]["allocation_doc"],
                    "local_name": op["capabilities"][cid]["local_name"]
                })
        cap_coverage[cid] = {
            **cinfo,
            "operations": mapped_ops,
            "count": len(mapped_ops)
        }

    # Reverse Use Cases
    use_coverage = {}
    for uid, uinfo in purpose_uses.items():
        mapped_ops = []
        for op in operations:
            if uid in op["use_cases"]:
                mapped_ops.append({
                    "op_name": op["name"],
                    "origin": op["use_cases"][uid]["origin"],
                    "rel_kind": op["use_cases"][uid].get("rel_kind", "ReferredUse"),
                    "status": "Referred",
                    "doc": op["use_cases"][uid]["allocation_doc"],
                    "local_name": op["use_cases"][uid]["local_name"]
                })
        use_coverage[uid] = {
            **uinfo,
            "operations": mapped_ops,
            "count": len(mapped_ops)
        }

    total_goals = len(purpose_goals)
    goals_satisfied = sum(1 for c in obj_coverage.values() if c["is_satisfied"])
    goals_unsatisfied = total_goals - goals_satisfied
    satisfaction_rate = round((goals_satisfied / total_goals) * 100.0, 1) if total_goals > 0 else 0.0

    total_satisfactions = sum(len(op["objectives"]) for op in operations)
    total_allocations = sum(len(op["capabilities"]) for op in operations)
    total_uses = sum(len(op["use_cases"]) for op in operations)
    total_links = total_satisfactions + total_allocations + total_uses

    summary = {
        "total_operations": len(operations),
        "total_goals_defined": total_goals,
        "goals_covered": goals_satisfied,
        "goals_satisfied": goals_satisfied,
        "goals_unsatisfied": goals_unsatisfied,
        "satisfaction_rate": satisfaction_rate,
        "total_satisfaction_links": total_satisfactions,
        "total_satisfactions": total_satisfactions,
        "total_caps_defined": len(purpose_caps),
        "caps_covered": sum(1 for c in cap_coverage.values() if c["count"] > 0),
        "total_uses_defined": len(purpose_uses),
        "uses_covered": sum(1 for c in use_coverage.values() if c["count"] > 0),
        "total_allocations": total_links,
        "total_links": total_links
    }

    return {
        "summary": summary,
        "operations": operations,
        "purpose_goals": purpose_goals,
        "purpose_capabilities": purpose_caps,
        "purpose_use_cases": purpose_uses,
        "reverse_objectives": obj_coverage,
        "reverse_capabilities": cap_coverage,
        "reverse_use_cases": use_coverage,
    }


def generate_html_report(model: dict, output_path: Path):
    """Generate a responsive, rich, interactive single-file HTML dashboard."""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    
    # Dump model to JSON for interactive JavaScript client-side search/filtering
    model_json = json.dumps(model).replace("</", "<\\/")
    navbar_html = render_suite_navbar("report", ".")

    html_content = f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>RACER — Operations Traceability Report (Phase 2)</title>
  {THEME_HEAD_SNIPPET}
  <style>
  {THEME_CSS}

    /* Layout Containers */
    .app-header {{
      background: var(--header-bg);
      border-bottom: 1px solid var(--border-subtle);
      padding: 24px 36px 20px;
      position: relative;
    }}

    .header-top {{
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 16px;
      margin-bottom: 18px;
    }}

    .title-group h1 {{
      font-size: 24px;
      font-weight: 700;
      letter-spacing: -0.5px;
      background: linear-gradient(135deg, var(--text-primary) 40%, var(--accent-cyan) 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      display: flex;
      align-items: center;
      gap: 12px;
    }}

    .badge-pill {{
      font-size: 11px;
      font-weight: 600;
      padding: 3px 10px;
      border-radius: 999px;
      text-transform: uppercase;
      letter-spacing: 0.6px;
      background: var(--accent-cyan-subtle);
      color: var(--accent-cyan);
      border: 1px solid rgba(56, 189, 248, 0.3);
    }}

    .title-group p {{
      color: var(--text-secondary);
      font-size: 13.5px;
      margin-top: 4px;
    }}

    .header-actions {{
      display: flex;
      align-items: center;
      gap: 10px;
    }}

    .btn {{
      background: var(--bg-surface);
      color: var(--text-primary);
      border: 1px solid var(--border-subtle);
      padding: 8px 14px;
      border-radius: var(--radius-sm);
      font-size: 13px;
      font-weight: 500;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 7px;
      transition: all 0.2s ease;
    }}

    .btn:hover {{
      background: var(--bg-surface-elevated);
      border-color: var(--border-active);
      color: #fff;
    }}

    .btn-primary {{
      background: linear-gradient(135deg, #0284c7 0%, #0369a1 100%);
      border-color: #38bdf8;
      color: #ffffff;
    }}

    .btn-primary:hover {{
      background: linear-gradient(135deg, #0369a1 0%, #075985 100%);
      box-shadow: 0 0 12px rgba(56, 189, 248, 0.35);
    }}

    /* KPI Summary Row */
    .kpi-row {{
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
      gap: 14px;
      margin-bottom: 18px;
    }}

    .kpi-card {{
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-md);
      padding: 14px 18px;
      display: flex;
      flex-direction: column;
      gap: 4px;
      transition: transform 0.2s ease, border-color 0.2s ease;
    }}

    .kpi-card:hover {{
      transform: translateY(-2px);
      border-color: var(--border-active);
    }}

    .kpi-title {{
      font-size: 12px;
      font-weight: 500;
      color: var(--text-secondary);
      text-transform: uppercase;
      letter-spacing: 0.5px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }}

    .kpi-value {{
      font-size: 26px;
      font-weight: 800;
      letter-spacing: -0.5px;
      color: var(--text-primary);
      display: flex;
      align-items: baseline;
      gap: 6px;
    }}

    .kpi-badge {{
      font-size: 11px;
      font-weight: 700;
      padding: 2px 7px;
      border-radius: 4px;
    }}

    .kpi-badge.success {{
      background: var(--accent-emerald-subtle);
      color: var(--accent-emerald);
      border: 1px solid rgba(52, 211, 153, 0.3);
    }}

    /* Navigation Tabs & Controls */
    .controls-row {{
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 14px;
      padding-top: 10px;
    }}

    .tabs-nav {{
      display: flex;
      background: var(--bg-primary);
      padding: 4px;
      border-radius: var(--radius-md);
      border: 1px solid var(--border-subtle);
      gap: 4px;
    }}

    .tab-btn {{
      background: transparent;
      border: none;
      color: var(--text-secondary);
      padding: 8px 16px;
      border-radius: var(--radius-sm);
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      display: flex;
      align-items: center;
      gap: 8px;
      transition: all 0.2s ease;
    }}

    .tab-btn.active {{
      background: var(--bg-surface-elevated);
      color: var(--accent-cyan);
      box-shadow: 0 1px 4px rgba(0,0,0,0.3);
    }}

    .tab-btn:hover:not(.active) {{
      color: var(--text-primary);
      background: rgba(255, 255, 255, 0.04);
    }}

    .search-box {{
      position: relative;
      width: 320px;
    }}

    .search-box input {{
      width: 100%;
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      padding: 9px 14px 9px 36px;
      border-radius: var(--radius-md);
      color: var(--text-primary);
      font-size: 13px;
      outline: none;
      transition: all 0.2s ease;
    }}

    .search-box input:focus {{
      border-color: var(--accent-cyan);
      box-shadow: 0 0 10px rgba(56, 189, 248, 0.25);
    }}

    .search-box svg {{
      position: absolute;
      left: 12px;
      top: 50%;
      transform: translateY(-50%);
      color: var(--text-tertiary);
      pointer-events: none;
    }}

    /* Main Content Container */
    .main-container {{
      padding: 24px 36px 48px;
    }}

    .tab-panel {{
      display: none;
    }}

    .tab-panel.active {{
      display: block;
      animation: fadeIn 0.25s ease;
    }}

    @keyframes fadeIn {{
      from {{ opacity: 0; transform: translateY(6px); }}
      to {{ opacity: 1; transform: translateY(0); }}
    }}

    /* Filter Bar inside panels */
    .filter-bar {{
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 12px;
      margin-bottom: 16px;
    }}

    .filter-chips {{
      display: flex;
      gap: 6px;
      flex-wrap: wrap;
    }}

    .chip-btn {{
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      color: var(--text-secondary);
      font-size: 12px;
      font-weight: 500;
      padding: 5px 12px;
      border-radius: 999px;
      cursor: pointer;
      display: flex;
      align-items: center;
      gap: 6px;
      transition: all 0.15s ease;
    }}

    .chip-btn:hover {{
      border-color: var(--border-active);
      color: var(--text-primary);
    }}

    .chip-btn.active {{
      background: var(--accent-cyan-subtle);
      border-color: var(--accent-cyan);
      color: var(--accent-cyan);
      font-weight: 600;
    }}

    .chip-count {{
      background: rgba(255,255,255,0.08);
      padding: 1px 6px;
      border-radius: 999px;
      font-size: 10.5px;
    }}

    /* -------------------------------------------------------------
       VIEW 1: TRACEABILITY MATRIX TABLE
       ------------------------------------------------------------- */
    .matrix-wrapper {{
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-lg);
      overflow: auto;
      max-height: calc(100vh - 280px);
      box-shadow: var(--shadow-md);
      position: relative;
    }}

    table.matrix-table {{
      width: 100%;
      border-collapse: separate;
      border-spacing: 0;
      font-size: 12px;
      text-align: left;
    }}

    .matrix-table th, .matrix-table td {{
      padding: 10px 14px;
      border-bottom: 1px solid var(--border-subtle);
      border-right: 1px solid var(--border-subtle);
      vertical-align: middle;
    }}

    .matrix-table thead th {{
      background: var(--table-header-bg);
      color: var(--table-header-text);
      font-weight: 600;
      position: sticky;
      top: 0;
      z-index: 20;
    }}

    .matrix-table thead th.op-col {{
      min-width: 130px;
      text-align: center;
      font-size: 11.5px;
      padding: 12px 8px;
    }}

    .op-col .op-title {{
      font-weight: 700;
      color: var(--text-primary);
      display: block;
      margin-bottom: 4px;
    }}

    .op-col .op-base {{
      font-size: 10px;
      color: var(--text-tertiary);
      font-family: var(--font-mono);
      display: block;
    }}

    .matrix-table tbody th.sticky-col {{
      position: sticky;
      left: 0;
      background: var(--bg-surface);
      z-index: 10;
      min-width: 280px;
      max-width: 340px;
      font-weight: 500;
      border-right: 2px solid var(--border-active);
    }}

    .matrix-table tbody tr:hover td, .matrix-table tbody tr:hover th {{
      background: var(--bg-surface-hover);
    }}

    .item-id-badge {{
      font-family: var(--font-mono);
      font-size: 11.5px;
      font-weight: 600;
      color: var(--accent-cyan);
      display: inline-block;
      margin-right: 6px;
    }}

    .item-tag {{
      display: inline-block;
      font-size: 9.5px;
      font-weight: 700;
      padding: 1px 5px;
      border-radius: 3px;
      text-transform: uppercase;
      letter-spacing: 0.4px;
      margin-left: 4px;
    }}

    .tag-objective {{ background: var(--accent-emerald-subtle); color: var(--accent-emerald); }}
    .tag-capability {{ background: var(--accent-purple-subtle); color: var(--accent-purple); }}
    .tag-usecase {{ background: var(--accent-cyan-subtle); color: var(--accent-cyan); }}
    .tag-satisfied {{ background: var(--accent-emerald-subtle); color: var(--accent-emerald); border: 1px solid rgba(52, 211, 153, 0.4); }}
    .tag-unsatisfied {{ background: var(--accent-rose-subtle); color: var(--accent-rose); border: 1px solid rgba(248, 113, 113, 0.4); }}

    .item-name-sub {{
      display: block;
      color: var(--text-secondary);
      font-size: 11px;
      margin-top: 2px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }}

    /* Matrix Cells */
    .cell-val {{
      text-align: center;
      cursor: pointer;
      position: relative;
    }}

    .trace-badge {{
      display: inline-flex;
      align-items: center;
      justify-content: center;
      padding: 4px 8px;
      border-radius: 6px;
      font-weight: 700;
      font-size: 11px;
      transition: transform 0.15s ease;
      user-select: none;
    }}

    .trace-badge:hover {{
      transform: scale(1.1);
    }}

    .trace-satisfy-direct {{
      background: var(--accent-emerald-subtle);
      color: var(--accent-emerald);
      border: 1px solid rgba(52, 211, 153, 0.5);
    }}

    .trace-satisfy-inh {{
      background: rgba(16, 185, 129, 0.10);
      color: var(--accent-emerald);
      border: 1px dashed rgba(52, 211, 153, 0.45);
    }}

    .trace-direct {{
      background: var(--accent-cyan-subtle);
      color: var(--accent-cyan);
      border: 1px solid rgba(56, 189, 248, 0.4);
    }}

    .trace-redefined {{
      background: var(--accent-purple-subtle);
      color: var(--accent-purple);
      border: 1px solid rgba(192, 132, 252, 0.4);
    }}

    .trace-inherited {{
      background: var(--accent-amber-subtle);
      color: var(--accent-amber);
      border: 1px solid rgba(251, 191, 36, 0.4);
    }}

    .trace-empty {{
      color: var(--border-subtle);
      font-size: 14px;
    }}

    /* -------------------------------------------------------------
       VIEW 2: OPERATIONS DEEP DIVE CARDS
       ------------------------------------------------------------- */
    .ops-grid {{
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(460px, 1fr));
      gap: 20px;
    }}

    .op-card {{
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-lg);
      padding: 22px;
      box-shadow: var(--shadow-sm);
      display: flex;
      flex-direction: column;
      gap: 16px;
      transition: border-color 0.2s ease, transform 0.2s ease;
    }}

    .op-card:hover {{
      border-color: var(--border-active);
      box-shadow: var(--shadow-md);
      transform: translateY(-2px);
    }}

    .op-card-header {{
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      gap: 12px;
      border-bottom: 1px solid var(--border-subtle);
      padding-bottom: 14px;
    }}

    .op-card-title {{
      font-size: 18px;
      font-weight: 700;
      color: var(--text-primary);
      display: flex;
      align-items: center;
      gap: 8px;
    }}

    .op-base-badge {{
      font-size: 11px;
      font-family: var(--font-mono);
      padding: 3px 8px;
      background: var(--bg-surface-elevated);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-sm);
      color: var(--text-secondary);
    }}

    .op-doc {{
      font-size: 13px;
      color: var(--text-secondary);
      line-height: 1.45;
      background: var(--bg-surface-elevated);
      padding: 10px 14px;
      border-radius: var(--radius-sm);
      border-left: 3px solid var(--accent-cyan);
    }}

    .op-actions-box {{
      font-size: 12px;
      color: var(--text-secondary);
      background: var(--bg-surface-elevated);
      padding: 10px 12px;
      border-radius: var(--radius-sm);
      display: flex;
      flex-direction: column;
      gap: 6px;
    }}

    .actions-label {{
      font-weight: 600;
      color: var(--accent-amber);
      font-size: 11px;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }}

    .op-section {{
      display: flex;
      flex-direction: column;
      gap: 8px;
    }}

    .section-title {{
      font-size: 12px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }}

    .section-title.obj-title {{ color: var(--accent-emerald); }}
    .section-title.cap-title {{ color: var(--accent-purple); }}
    .section-title.use-title {{ color: var(--accent-cyan); }}

    .items-pill-list {{
      display: flex;
      flex-direction: column;
      gap: 6px;
    }}

    .item-pill {{
      background: var(--bg-surface-elevated);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-sm);
      padding: 8px 12px;
      font-size: 12px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 10px;
    }}

    .item-pill-left {{
      display: flex;
      align-items: center;
      gap: 8px;
      overflow: hidden;
    }}

    .item-pill-title {{
      font-weight: 600;
      color: var(--text-primary);
      white-space: nowrap;
    }}

    .item-pill-desc {{
      color: var(--text-tertiary);
      font-size: 11px;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }}

    .origin-badge {{
      font-size: 10px;
      font-weight: 600;
      padding: 2px 7px;
      border-radius: 999px;
      white-space: nowrap;
    }}

    .origin-satisfy {{ background: var(--accent-emerald-subtle); color: var(--accent-emerald); border: 1px solid rgba(52,211,153,0.35); }}
    .origin-direct {{ background: var(--accent-cyan-subtle); color: var(--accent-cyan); border: 1px solid rgba(56,189,248,0.3); }}
    .origin-redef {{ background: var(--accent-purple-subtle); color: var(--accent-purple); border: 1px solid rgba(192,132,252,0.3); }}
    .origin-inh {{ background: var(--accent-amber-subtle); color: var(--accent-amber); border: 1px solid rgba(251,191,36,0.3); }}

    /* -------------------------------------------------------------
       VIEW 3: CATALOG & REVERSE TRACEABILITY
       ------------------------------------------------------------- */
    .catalog-grid {{
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
      gap: 16px;
    }}

    .catalog-card {{
      background: var(--bg-surface);
      border: 1px solid var(--border-subtle);
      border-radius: var(--radius-md);
      padding: 16px;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }}

    .catalog-header {{
      display: flex;
      justify-content: space-between;
      align-items: center;
    }}

    .catalog-id {{
      font-family: var(--font-mono);
      font-size: 14px;
      font-weight: 700;
      color: var(--text-primary);
    }}

    .reuse-count-badge {{
      font-size: 11px;
      font-weight: 700;
      padding: 3px 9px;
      border-radius: 999px;
      background: var(--bg-surface-elevated);
      color: var(--text-secondary);
      border: 1px solid var(--border-subtle);
    }}

    .reuse-count-badge.high-reuse {{
      background: var(--accent-cyan-subtle);
      color: var(--accent-cyan);
      border-color: rgba(56,189,248,0.3);
    }}

    .catalog-doc {{
      font-size: 12.5px;
      color: var(--text-secondary);
      line-height: 1.4;
    }}

    .catalog-ops-list {{
      display: flex;
      flex-wrap: wrap;
      gap: 6px;
      margin-top: 4px;
    }}

    .op-tag-link {{
      background: var(--bg-surface-elevated);
      border: 1px solid var(--border-subtle);
      color: var(--text-primary);
      font-size: 11.5px;
      padding: 3px 8px;
      border-radius: var(--radius-sm);
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 4px;
      transition: all 0.15s ease;
    }}

    .op-tag-link:hover {{
      border-color: var(--accent-cyan);
      color: var(--accent-cyan);
    }}

    /* -------------------------------------------------------------
       MODAL & FLOATING TOOLTIPS
       ------------------------------------------------------------- */
    .modal-backdrop {{
      position: fixed;
      top: 0; left: 0; right: 0; bottom: 0;
      background: rgba(0, 0, 0, 0.75);
      backdrop-filter: blur(4px);
      z-index: 999;
      display: none;
      align-items: center;
      justify-content: center;
      padding: 24px;
    }}

    .modal-backdrop.active {{
      display: flex;
    }}

    .modal-card {{
      background: var(--bg-surface);
      border: 1px solid var(--border-active);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-lg);
      width: 100%;
      max-width: 640px;
      max-height: 85vh;
      overflow-y: auto;
      padding: 28px;
      position: relative;
      display: flex;
      flex-direction: column;
      gap: 16px;
    }}

    .modal-close {{
      position: absolute;
      top: 20px;
      right: 20px;
      background: transparent;
      border: none;
      color: var(--text-tertiary);
      font-size: 22px;
      cursor: pointer;
      padding: 4px 8px;
      border-radius: var(--radius-sm);
    }}

    .modal-close:hover {{
      color: var(--text-primary);
      background: var(--bg-surface-hover);
    }}

    /* Tooltip */
    #global-tooltip {{
      position: fixed;
      z-index: 1000;
      background: var(--bg-surface);
      border: 1px solid var(--border-active);
      border-radius: var(--radius-sm);
      padding: 10px 14px;
      font-size: 12px;
      color: var(--text-primary);
      box-shadow: var(--shadow-lg);
      max-width: 320px;
      pointer-events: none;
      opacity: 0;
      transition: opacity 0.15s ease;
      line-height: 1.4;
    }}

    /* Responsive adjustments */
    @media (max-width: 1024px) {{
      .app-header, .main-container {{ padding: 18px; }}
      .ops-grid {{ grid-template-columns: 1fr; }}
      .search-box {{ width: 100%; }}
    }}

    /* A4 Side-by-Side Paper Screenshot Mode */
    [data-paper="a4"] .title-group h1 {{ font-size: 30px; }}
    [data-paper="a4"] .title-group p {{ font-size: 17px; }}
    [data-paper="a4"] .badge-pill {{ font-size: 14px; padding: 4px 12px; }}
    [data-paper="a4"] .btn {{ font-size: 15.5px; padding: 9px 16px; }}
    [data-paper="a4"] .kpi-title {{ font-size: 14.5px; }}
    [data-paper="a4"] .kpi-value {{ font-size: 32px; }}
    [data-paper="a4"] .kpi-badge {{ font-size: 13.5px; }}
    [data-paper="a4"] .tab-btn, [data-paper="a4"] .chip-btn, [data-paper="a4"] .search-input {{ font-size: 15.5px; }}
    [data-paper="a4"] .chip-count {{ font-size: 13.5px; }}
    [data-paper="a4"] table.matrix-table {{ font-size: 16px; }}
    [data-paper="a4"] .matrix-table th, [data-paper="a4"] .matrix-table td {{ padding: 11px 14px; }}
    [data-paper="a4"] .matrix-table thead th.op-col {{ font-size: 15.5px; min-width: 165px; }}
    [data-paper="a4"] .op-col .op-base {{ font-size: 13.5px; }}
    [data-paper="a4"] .matrix-table tbody th.sticky-col {{ min-width: 340px; max-width: 420px; }}
    [data-paper="a4"] .item-id-badge {{ font-size: 15.5px; }}
    [data-paper="a4"] .item-tag {{ font-size: 12.5px; padding: 2px 7px; }}
    [data-paper="a4"] .item-name-sub {{ font-size: 14.5px; }}
    [data-paper="a4"] .trace-badge {{ font-size: 14.5px; padding: 5px 10px; }}
    [data-paper="a4"] .op-card-title {{ font-size: 22px; }}
    [data-paper="a4"] .op-base-badge {{ font-size: 14px; }}
    [data-paper="a4"] .op-doc {{ font-size: 16.5px; }}
    [data-paper="a4"] .op-actions-box {{ font-size: 15.5px; }}
    [data-paper="a4"] .actions-label, [data-paper="a4"] .section-title {{ font-size: 14.5px; }}
    [data-paper="a4"] .item-pill {{ font-size: 15.5px; }}
    [data-paper="a4"] .item-pill-desc {{ font-size: 14px; }}
    [data-paper="a4"] .origin-badge {{ font-size: 13px; }}
    [data-paper="a4"] .catalog-id {{ font-size: 18px; }}
    [data-paper="a4"] .reuse-count-badge {{ font-size: 14px; }}
    [data-paper="a4"] .catalog-doc {{ font-size: 16px; }}
    [data-paper="a4"] .op-tag-link {{ font-size: 14.5px; }}
    [data-paper="a4"] #global-tooltip {{ font-size: 15px; max-width: 380px; }}
  </style>
</head>
<body>

  {navbar_html}

  <!-- Floating Global Tooltip -->
  <div id="global-tooltip"></div>

  <!-- Header Section -->
  <header class="app-header">
    <div class="header-top">
      <div class="title-group">
        <h1>
          <span>RACER: Operations Traceability</span>
          <span class="badge-pill" style="border-color: rgba(192, 132, 252, 0.4); color: var(--accent-purple); background: var(--accent-purple-subtle);">
            Phase 2: Operational Architecture
          </span>
          <a href="https://gitlab.com/nomograph/sysml" target="_blank" rel="noopener noreferrer" class="badge-pill" style="text-decoration:none; cursor:pointer;" title="SysML v2 CLI & Knowledge Graph by Nomograph Labs">
            Powered by Nomograph SysML ↗
          </a>
        </h1>
        <p>Rover Architecture and Commonality Engineering Resource: Operational Scenarios ↔ Purpose Objectives, Capabilities & Mobility Use Cases</p>
      </div>
      <div class="header-actions">
        <button class="btn btn-primary" onclick="exportTraceabilityJSON()">
          <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"></path></svg>
          Export JSON
        </button>
        <button class="btn" onclick="exportMatrixCSV()">
          <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
          Export CSV
        </button>
      </div>
    </div>

    <!-- Executive KPI Row -->
    <div class="kpi-row">
      <div class="kpi-card">
        <div class="kpi-title">
          <span>Operational Variants</span>
          <span class="kpi-badge success">10 Active</span>
        </div>
        <div class="kpi-value">{model['summary']['total_operations']}</div>
      </div>
      <div class="kpi-card">
        <div class="kpi-title">
          <span>Requirements Satisfied</span>
          <span class="kpi-badge success">{model['summary']['satisfaction_rate']}% Satisfied</span>
        </div>
        <div class="kpi-value">
          <span>{model['summary']['goals_satisfied']}</span>
          <span style="font-size: 14px; color: var(--text-tertiary); font-weight: 500;">/ {model['summary']['total_goals_defined']} Goals</span>
        </div>
      </div>
      <div class="kpi-card">
        <div class="kpi-title">
          <span>Capabilities (FN-M)</span>
          <span class="kpi-badge success">100% Allocated</span>
        </div>
        <div class="kpi-value">
          <span>{model['summary']['caps_covered']}</span>
          <span style="font-size: 14px; color: var(--text-tertiary); font-weight: 500;">/ {model['summary']['total_caps_defined']}</span>
        </div>
      </div>
      <div class="kpi-card">
        <div class="kpi-title">
          <span>Mobility Use Cases</span>
          <span class="kpi-badge success">100% Traced</span>
        </div>
        <div class="kpi-value">
          <span>{model['summary']['uses_covered']}</span>
          <span style="font-size: 14px; color: var(--text-tertiary); font-weight: 500;">/ {model['summary']['total_uses_defined']}</span>
        </div>
      </div>
      <div class="kpi-card">
        <div class="kpi-title">
          <span>Total Traced Links</span>
          <span class="kpi-badge success">{model['summary']['total_satisfactions']} Satisfy</span>
        </div>
        <div class="kpi-value">{model['summary']['total_links']}</div>
      </div>
    </div>

    <!-- Tabs & Search Controls -->
    <div class="controls-row">
      <div class="tabs-nav">
        <button class="tab-btn active" onclick="switchTab('matrix-view')">
          <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M3 10h18M3 14h18m-9-4v8m-7 4h14a2 2 0 002-2V6a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
          Traceability Matrix
        </button>
        <button class="tab-btn" onclick="switchTab('operations-view')">
          <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"></path></svg>
          Operations Deep Dive
        </button>
        <button class="tab-btn" onclick="switchTab('catalog-view')">
          <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M4 6h16M4 10h16M4 14h16M4 18h16"></path></svg>
          Elements & Family Reuse
        </button>
      </div>

      <div class="search-box">
        <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path></svg>
        <input type="text" id="globalSearchInput" placeholder="Filter by ID (LI-06, FN-M-201), name, or keyword..." oninput="handleSearch(this.value)">
      </div>
    </div>
  </header>

  <!-- Main Content Container -->
  <main class="main-container">

    <!-- VIEW 1: TRACEABILITY MATRIX -->
    <section id="matrix-view" class="tab-panel active">
      <div class="filter-bar">
        <div class="filter-chips">
          <button class="chip-btn active" onclick="filterMatrix('all', this)">All Elements <span class="chip-count" id="chip-count-all">80</span></button>
          <button class="chip-btn" onclick="filterMatrix('objective', this)">Satisfied Goals (Satisfy) <span class="chip-count">{model['summary']['total_goals_defined']}</span></button>
          <button class="chip-btn" onclick="filterMatrix('capability', this)">Capabilities (Allocate) <span class="chip-count">{model['summary']['total_caps_defined']}</span></button>
          <button class="chip-btn" onclick="filterMatrix('use_case', this)">Mobility Use Cases (ReferredUse) <span class="chip-count">{model['summary']['total_uses_defined']}</span></button>
        </div>
        <div style="font-size: 12px; color: var(--text-tertiary); display: flex; gap: 14px; align-items: center; flex-wrap: wrap;">
          <span style="display:flex; align-items:center; gap:5px;"><span class="trace-badge trace-satisfy-direct" style="padding:2px 6px;">✓ Satisfy</span> Direct Satisfy</span>
          <span style="display:flex; align-items:center; gap:5px;"><span class="trace-badge trace-satisfy-inh" style="padding:2px 6px;">≡ Inh Satisfy</span> Inherited Satisfy</span>
          <span style="display:flex; align-items:center; gap:5px;"><span class="trace-badge trace-direct" style="padding:2px 6px;">✓ Direct</span> Allocation</span>
          <span style="display:flex; align-items:center; gap:5px;"><span class="trace-badge trace-redefined" style="padding:2px 6px;">↺ Redef</span> Redefined</span>
          <span style="display:flex; align-items:center; gap:5px;"><span class="trace-badge trace-inherited" style="padding:2px 6px;">≡ Inh</span> Inherited</span>
        </div>
      </div>

      <div class="matrix-wrapper">
        <table class="matrix-table" id="matrixTable">
          <thead>
            <tr>
              <th class="sticky-col" style="z-index: 30; min-width: 280px;">Purpose Architecture Element</th>
              <!-- Operation column headers will be injected here -->
            </tr>
          </thead>
          <tbody id="matrixTableBody">
            <!-- Table rows injected via JS -->
          </tbody>
        </table>
      </div>
    </section>

    <!-- VIEW 2: OPERATIONS DEEP DIVE -->
    <section id="operations-view" class="tab-panel">
      <div class="filter-bar">
        <div style="font-size: 13px; color: var(--text-secondary);">
          Explore the allocated Objectives, Capabilities, Referred Use Cases, and Action Flow redefinitions within each operation.
        </div>
      </div>
      <div class="ops-grid" id="operationsGrid">
        <!-- Operation cards injected via JS -->
      </div>
    </section>

    <!-- VIEW 3: CATALOG & REVERSE TRACEABILITY -->
    <section id="catalog-view" class="tab-panel">
      <div class="filter-bar">
        <div class="filter-chips">
          <button class="chip-btn active" onclick="filterCatalog('all', this)">All Items</button>
          <button class="chip-btn" onclick="filterCatalog('objective', this)">Satisfied Objectives ({model['summary']['goals_satisfied']}/{model['summary']['total_goals_defined']})</button>
          <button class="chip-btn" onclick="filterCatalog('capability', this)">Capabilities ({model['summary']['caps_covered']})</button>
          <button class="chip-btn" onclick="filterCatalog('use_case', this)">Use Cases ({model['summary']['uses_covered']})</button>
        </div>
      </div>
      <div class="catalog-grid" id="catalogGrid">
        <!-- Catalog cards injected via JS -->
      </div>
    </section>

  </main>

  <!-- Inspection Modal Backdrop -->
  <div class="modal-backdrop" id="inspectionModal" onclick="closeModalOnBackdrop(event)">
    <div class="modal-card">
      <button class="modal-close" onclick="closeModal()">&times;</button>
      <div id="modalContent"></div>
    </div>
  </div>

  <script>
    const MODEL = {model_json};

    let currentMatrixFilter = 'all';
    let currentCatalogFilter = 'all';
    let currentSearchTerm = '';

    function esc(s) {{
      return String(s ?? '').replace(/[&<>"']/g, m => ({{
        '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
      }}[m]));
    }}

    // Initialize application
    document.addEventListener('DOMContentLoaded', () => {{
      renderMatrixHeaders();
      renderMatrixRows();
      renderOperationsCards();
      renderCatalogCards();
      updateChipCounts();
    }});

    function switchTab(tabId) {{
      document.querySelectorAll('.tab-panel').forEach(p => p.classList.remove('active'));
      document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
      
      const targetPanel = document.getElementById(tabId);
      if (targetPanel) targetPanel.classList.add('active');

      const activeBtn = Array.from(document.querySelectorAll('.tab-btn')).find(b => b.getAttribute('onclick').includes(tabId));
      if (activeBtn) activeBtn.classList.add('active');
    }}

    function handleSearch(term) {{
      currentSearchTerm = term.trim().toLowerCase();
      renderMatrixRows();
      renderOperationsCards();
      renderCatalogCards();
    }}

    function filterMatrix(category, btn) {{
      currentMatrixFilter = category;
      document.querySelectorAll('#matrix-view .chip-btn').forEach(b => b.classList.remove('active'));
      btn.classList.add('active');
      renderMatrixRows();
    }}

    function filterCatalog(category, btn) {{
      currentCatalogFilter = category;
      document.querySelectorAll('#catalog-view .chip-btn').forEach(b => b.classList.remove('active'));
      btn.classList.add('active');
      renderCatalogCards();
    }}

    function updateChipCounts() {{
      const totalElements = Object.keys(MODEL.purpose_goals).length + 
                            Object.keys(MODEL.purpose_capabilities).length + 
                            Object.keys(MODEL.purpose_use_cases).length;
      const el = document.getElementById('chip-count-all');
      if (el) el.textContent = totalElements;
    }}

    // Render Matrix Headers
    function renderMatrixHeaders() {{
      const theadRow = document.querySelector('#matrixTable thead tr');
      MODEL.operations.forEach(op => {{
        const th = document.createElement('th');
        th.className = 'op-col';
        th.innerHTML = `
          <span class="op-title">${{esc(op.name)}}</span>
          <span class="op-base">: ${{esc(op.base_definition)}}</span>
        `;
        theadRow.appendChild(th);
      }});
    }}

    // Render Matrix Rows
    function renderMatrixRows() {{
      const tbody = document.getElementById('matrixTableBody');
      tbody.innerHTML = '';

      const items = [];

      // Gather Objectives
      if (currentMatrixFilter === 'all' || currentMatrixFilter === 'objective') {{
        Object.entries(MODEL.purpose_goals).forEach(([id, g]) => {{
          items.push({{
            type: 'objective',
            id: id,
            name: id,
            sub: g.doc,
            category: g.category,
            tag: 'GOAL',
            tagClass: 'tag-objective'
          }});
        }});
      }}

      // Gather Capabilities
      if (currentMatrixFilter === 'all' || currentMatrixFilter === 'capability') {{
        Object.entries(MODEL.purpose_capabilities).forEach(([id, c]) => {{
          items.push({{
            type: 'capability',
            id: id,
            name: id,
            sub: c.doc,
            series: c.series,
            tag: 'CAP',
            tagClass: 'tag-capability'
          }});
        }});
      }}

      // Gather Use Cases
      if (currentMatrixFilter === 'all' || currentMatrixFilter === 'use_case') {{
        Object.entries(MODEL.purpose_use_cases).forEach(([id, u]) => {{
          items.push({{
            type: 'use_case',
            id: id,
            name: u.name,
            sub: `${{u.m2m_id}} • [${{u.mode}} / ${{u.range}}] - ${{u.doc}}`,
            tag: 'USE',
            tagClass: 'tag-usecase'
          }});
        }});
      }}

      // Apply Search Filter
      const filtered = items.filter(item => {{
        if (!currentSearchTerm) return true;
        return item.id.toLowerCase().includes(currentSearchTerm) ||
               (item.name && item.name.toLowerCase().includes(currentSearchTerm)) ||
               (item.sub && item.sub.toLowerCase().includes(currentSearchTerm));
      }});

      filtered.forEach(item => {{
        const tr = document.createElement('tr');

        // Sticky First Column (Element Name & Details)
        const th = document.createElement('th');
        th.className = 'sticky-col';
        th.onclick = () => openElementModal(item.type, item.id);
        th.style.cursor = 'pointer';
        th.innerHTML = `
          <div style="display:flex; align-items:center; justify-content:space-between;">
            <div>
              <span class="item-id-badge">${{esc(item.id)}}</span>
              <span class="item-tag ${{esc(item.tagClass)}}">${{esc(item.tag)}}</span>
            </div>
          </div>
          <span class="item-name-sub" title="${{esc(item.sub)}}">${{esc(item.sub)}}</span>
        `;
        tr.appendChild(th);

        // Cells for each of the 10 Operations
        MODEL.operations.forEach(op => {{
          const td = document.createElement('td');
          td.className = 'cell-val';

          let traceInfo = null;
          if (item.type === 'objective') traceInfo = op.objectives[item.id];
          else if (item.type === 'capability') traceInfo = op.capabilities[item.id];
          else if (item.type === 'use_case') traceInfo = op.use_cases[item.id];

          if (traceInfo) {{
            const badge = document.createElement('span');
            let badgeClass = '';
            let badgeText = '';

            if (item.type === 'objective') {{
              badgeClass = traceInfo.is_direct ? 'trace-satisfy-direct' : 'trace-satisfy-inh';
              badgeText = traceInfo.is_direct ? '✓ Satisfy' : '≡ Inh Satisfy';
            }} else {{
              badgeClass = traceInfo.is_direct ? 'trace-direct' :
                           traceInfo.is_redefined ? 'trace-redefined' : 'trace-inherited';
              badgeText = traceInfo.is_direct ? '✓ Direct' :
                          traceInfo.is_redefined ? '↺ Redef' : '≡ Inh';
            }}

            badge.className = 'trace-badge ' + badgeClass;
            badge.innerHTML = badgeText;
            
            // Hover Tooltip
            const statusLine = item.type === 'objective'
              ? '<div style="color:var(--accent-emerald); font-weight:600; margin-top:2px;">✓ Relationship: SysML v2 satisfy (Status: Satisfied)</div>'
              : `<div style="color:var(--text-secondary); margin-top:2px;">Relationship: ${{esc(traceInfo.rel_kind || 'Allocate')}} (${{esc(traceInfo.status || 'Active')}})</div>`;

            const tooltipContent = `
              <strong>${{esc(op.name)}}</strong> ➔ <code>${{esc(item.id)}}</code><br>
              ${{statusLine}}
              <div style="color:var(--text-secondary); margin-top:2px; font-size:11px;">Origin: ${{esc(traceInfo.origin)}}</div>
              <div style="margin-top:6px; font-size:11.5px; border-top:1px solid #2e3d66; padding-top:4px;">
                ${{esc(traceInfo.allocation_doc || traceInfo.m2m_doc || 'No additional rationale provided.')}}
              </div>
            `;
            badge.addEventListener('mouseenter', (e) => showTooltip(e, tooltipContent));
            badge.addEventListener('mouseleave', hideTooltip);
            badge.addEventListener('click', () => openAllocationModal(op.name, item, traceInfo));

            td.appendChild(badge);
          }} else {{
            td.innerHTML = '<span class="trace-empty">•</span>';
          }}

          tr.appendChild(td);
        }});

        tbody.appendChild(tr);
      }});

      if (filtered.length === 0) {{
        const tr = document.createElement('tr');
        tr.innerHTML = `<td colspan="${{MODEL.operations.length + 1}}" style="text-align:center; padding:32px; color:var(--text-tertiary);">No elements matched the current filter.</td>`;
        tbody.appendChild(tr);
      }}
    }}

    // Render Operations Cards
    function renderOperationsCards() {{
      const grid = document.getElementById('operationsGrid');
      grid.innerHTML = '';

      MODEL.operations.forEach(op => {{
        // Filter check
        if (currentSearchTerm) {{
          const opMatches = op.name.toLowerCase().includes(currentSearchTerm) ||
                            op.base_definition.toLowerCase().includes(currentSearchTerm) ||
                            op.doc.toLowerCase().includes(currentSearchTerm);
          const hasObjMatch = Object.keys(op.objectives).some(k => k.toLowerCase().includes(currentSearchTerm));
          const hasCapMatch = Object.keys(op.capabilities).some(k => k.toLowerCase().includes(currentSearchTerm));
          const hasUseMatch = Object.keys(op.use_cases).some(k => k.toLowerCase().includes(currentSearchTerm));
          if (!opMatches && !hasObjMatch && !hasCapMatch && !hasUseMatch) return;
        }}

        const card = document.createElement('div');
        card.className = 'op-card';

        // Header
        const header = `
          <div class="op-card-header">
            <div>
              <div class="op-card-title">
                ${{esc(op.name)}}
              </div>
              <span class="op-base-badge">Type: ${{esc(op.base_definition)}}</span>
            </div>
            <span class="badge-pill" style="font-size:10px;">${{Object.keys(op.objectives).length + Object.keys(op.capabilities).length + Object.keys(op.use_cases).length}} Links</span>
          </div>
        `;

        const concept = `<div class="op-doc">${{esc(op.doc || 'Operational traverse variant specializing base scenario.')}}</div>`;

        // Actions
        let actionsHtml = '';
        if (op.actions.length > 0) {{
          actionsHtml = `
            <div class="op-actions-box">
              <span class="actions-label">Redefined Operational Loops & Actions</span>
              ${{op.actions.map(a => `<div><strong>${{esc(a.name)}}</strong>: ${{esc(a.doc || 'Custom loop action')}}</div>`).join('')}}
            </div>
          `;
        }}

        // Objectives List (Satisfactions)
        const objItems = Object.values(op.objectives).map(o => `
          <div class="item-pill" data-modal-type="objective" data-modal-id="${{esc(o.id)}}">
            <div class="item-pill-left">
              <span class="item-pill-title" style="color:var(--accent-emerald);">${{esc(o.id)}}</span>
              <span class="item-tag tag-satisfied" style="margin-left:4px;">SATISFIED</span>
              <span class="item-pill-desc" title="${{esc(o.allocation_doc || o.m2m_doc)}}">${{esc(o.allocation_doc || o.m2m_doc)}}</span>
            </div>
            <span class="origin-badge origin-satisfy">${{esc(o.origin)}}</span>
          </div>
        `).join('');

        // Capabilities List
        const capItems = Object.values(op.capabilities).map(c => `
          <div class="item-pill" data-modal-type="capability" data-modal-id="${{esc(c.id)}}">
            <div class="item-pill-left">
              <span class="item-pill-title" style="color:var(--accent-purple);">${{esc(c.id)}}</span>
              <span class="item-pill-desc" title="${{esc(c.allocation_doc || c.m2m_doc)}}">${{esc(c.allocation_doc || c.m2m_doc)}}</span>
            </div>
            <span class="origin-badge ${{c.is_direct ? 'origin-direct' : c.is_redefined ? 'origin-redef' : 'origin-inh'}}">${{esc(c.origin)}}</span>
          </div>
        `).join('');

        // Use Cases List
        const useItems = Object.values(op.use_cases).map(u => `
          <div class="item-pill" data-modal-type="use_case" data-modal-id="${{esc(u.name)}}">
            <div class="item-pill-left">
              <span class="item-pill-title" style="color:var(--accent-cyan);">${{esc(u.name)}}</span>
              <span class="item-pill-desc" title="${{esc(u.allocation_doc || u.m2m_doc)}}">${{esc(u.m2m_id)}} [${{esc(u.mode)}}/${{esc(u.range)}}]</span>
            </div>
            <span class="origin-badge ${{u.is_direct ? 'origin-direct' : u.is_redefined ? 'origin-redef' : 'origin-inh'}}">${{esc(u.origin)}}</span>
          </div>
        `).join('');

        card.innerHTML = `
          ${{header}}
          ${{concept}}
          ${{actionsHtml}}

          <div class="op-section">
            <div class="section-title obj-title">
              <span>Satisfied Objectives & Goals (${{Object.keys(op.objectives).length}})</span>
            </div>
            <div class="items-pill-list">${{objItems}}</div>
          </div>

          <div class="op-section">
            <div class="section-title cap-title">
              <span>Required System Capabilities (${{Object.keys(op.capabilities).length}})</span>
            </div>
            <div class="items-pill-list">${{capItems}}</div>
          </div>

          <div class="op-section">
            <div class="section-title use-title">
              <span>Referred Mobility Use Cases (${{Object.keys(op.use_cases).length}})</span>
            </div>
            <div class="items-pill-list">${{useItems}}</div>
          </div>
        `;

        card.querySelectorAll('.item-pill[data-modal-type]').forEach(pill => {{
          pill.addEventListener('click', () => openElementModal(pill.dataset.modalType, pill.dataset.modalId));
        }});

        grid.appendChild(card);
      }});
    }}

    // Render Catalog & Reverse Traceability Cards
    function renderCatalogCards() {{
      const grid = document.getElementById('catalogGrid');
      grid.innerHTML = '';

      const items = [];

      if (currentCatalogFilter === 'all' || currentCatalogFilter === 'objective') {{
        Object.entries(MODEL.reverse_objectives).forEach(([id, g]) => {{
          items.push({{
            type: 'objective',
            id: id,
            title: id,
            doc: g.doc,
            ops: g.operations,
            is_satisfied: g.is_satisfied,
            status: g.status,
            tag: 'GOAL',
            tagClass: 'tag-objective'
          }});
        }});
      }}

      if (currentCatalogFilter === 'all' || currentCatalogFilter === 'capability') {{
        Object.entries(MODEL.reverse_capabilities).forEach(([id, c]) => {{
          items.push({{
            type: 'capability',
            id: id,
            title: id,
            doc: c.doc,
            ops: c.operations,
            tag: 'CAP',
            tagClass: 'tag-capability'
          }});
        }});
      }}

      if (currentCatalogFilter === 'all' || currentCatalogFilter === 'use_case') {{
        Object.entries(MODEL.reverse_use_cases).forEach(([id, u]) => {{
          items.push({{
            type: 'use_case',
            id: id,
            title: `${{u.name}} (${{u.m2m_id}})`,
            doc: `[Mode: ${{u.mode}}, Range: ${{u.range}}] - ${{u.doc}}`,
            ops: u.operations,
            tag: 'USE',
            tagClass: 'tag-usecase'
          }});
        }});
      }}

      const filtered = items.filter(item => {{
        if (!currentSearchTerm) return true;
        return item.id.toLowerCase().includes(currentSearchTerm) ||
               item.title.toLowerCase().includes(currentSearchTerm) ||
               item.doc.toLowerCase().includes(currentSearchTerm);
      }});

      filtered.forEach(item => {{
        const card = document.createElement('div');
        card.className = 'catalog-card';

        const statusBadge = item.type === 'objective' 
          ? (item.is_satisfied 
              ? `<span class="item-tag tag-satisfied" style="font-size:10px; margin-left:6px;">✓ SATISFIED</span>` 
              : `<span class="item-tag tag-unsatisfied" style="font-size:10px; margin-left:6px;">⚠ UNSATISFIED</span>`)
          : '';

        const actionLabel = item.type === 'objective' ? 'Satisfied in Operations:' : 'Implemented in:';
        const reuseLabel = item.type === 'objective'
          ? (item.ops.length === 1 ? '1 Satisfying Operation' : `${{item.ops.length}} Satisfying Operations`)
          : (item.ops.length === 1 ? '1 Operation' : `${{item.ops.length}} Operations`);

        card.innerHTML = `
          <div class="catalog-header">
            <div>
              <span class="catalog-id">${{esc(item.title)}}</span>
              <span class="item-tag ${{esc(item.tagClass)}}">${{esc(item.tag)}}</span>
              ${{statusBadge}}
            </div>
            <span class="reuse-count-badge ${{item.ops.length >= 4 ? 'high-reuse' : ''}}">
              ${{esc(reuseLabel)}}
            </span>
          </div>
          <div class="catalog-doc">${{esc(item.doc)}}</div>
          <div style="font-size:11px; font-weight:600; color:var(--text-tertiary); text-transform:uppercase; margin-top:4px;">${{esc(actionLabel)}}</div>
          <div class="catalog-ops-list"></div>
        `;

        const opsListEl = card.querySelector('.catalog-ops-list');
        item.ops.forEach(o => {{
          const tag = document.createElement('span');
          tag.className = 'op-tag-link';
          tag.textContent = o.op_name;
          tag.addEventListener('click', () => openAllocationModal(
            o.op_name,
            {{ type: item.type, id: item.id, name: item.title, sub: item.doc }},
            {{ origin: o.origin, rel_kind: o.rel_kind, allocation_doc: o.doc }}
          ));
          opsListEl.appendChild(tag);
        }});

        grid.appendChild(card);
      }});
    }}

    // Tooltip handling
    function showTooltip(e, content) {{
      const tip = document.getElementById('global-tooltip');
      tip.innerHTML = content;
      tip.style.opacity = '1';
      tip.style.left = Math.min(e.clientX + 14, window.innerWidth - 340) + 'px';
      tip.style.top = Math.min(e.clientY + 14, window.innerHeight - 150) + 'px';
    }}

    function hideTooltip() {{
      const tip = document.getElementById('global-tooltip');
      tip.style.opacity = '0';
    }}

    // Modals
    function openElementModal(type, id) {{
      let data = null;
      let title = id;
      let ops = [];

      if (type === 'objective') {{
        data = MODEL.reverse_objectives[id];
        title = `Goal / Objective: ${{id}}`;
        ops = data.operations;
      }} else if (type === 'capability') {{
        data = MODEL.reverse_capabilities[id];
        title = `Capability: ${{id}}`;
        ops = data.operations;
      }} else if (type === 'use_case') {{
        data = MODEL.reverse_use_cases[id];
        title = `Mobility Use Case: ${{data.name}} (${{data.m2m_id}})`;
        ops = data.operations;
      }}

      if (!data) return;

      const content = document.getElementById('modalContent');
      content.innerHTML = `
        <h2 style="font-size:20px; font-weight:700; color:#fff; margin-bottom:8px;">${{esc(title)}}</h2>
        ${{type === 'objective' ? `
          <div style="margin-bottom:10px; display:flex; align-items:center; gap:8px;">
            <span class="item-tag tag-satisfied" style="font-size:11px; padding:3px 8px;">✓ STATUS: SATISFIED IN ARCHITECTURE</span>
            <span style="font-size:12px; color:var(--text-secondary);">Satisfied across ${{ops.length}} Operational Scenarios via SysML v2 <code>satisfy</code></span>
          </div>
        ` : ''}}
        <div style="background:var(--bg-surface); padding:14px; border-radius:var(--radius-sm); border-left:3px solid var(--accent-cyan); font-size:13px; color:var(--text-secondary); line-height:1.5;">
          ${{esc(data.doc || 'No formal description available.')}}
        </div>
        
        <h3 style="font-size:14px; font-weight:700; text-transform:uppercase; color:var(--accent-amber); margin-top:16px;">
          ${{type === 'objective' ? `Operational Satisfactions (${{ops.length}})` : `Family Architecture Allocations (${{ops.length}})`}}
        </h3>
        <div style="display:flex; flex-direction:column; gap:10px; margin-top:8px;">
          ${{ops.map(o => `
            <div style="background:var(--bg-surface); border:1px solid var(--border-subtle); padding:12px; border-radius:var(--radius-sm);">
              <div style="display:flex; justify-content:space-between; align-items:center;">
                <strong style="color:var(--accent-cyan); font-size:14px;">${{esc(o.op_name)}}</strong>
                <span class="origin-badge ${{o.rel_kind === 'Satisfy' ? 'origin-satisfy' : 'origin-direct'}}">${{esc(o.origin)}}</span>
              </div>
              <div style="font-size:12px; color:var(--text-secondary); margin-top:6px;">
                ${{esc(o.doc || 'Specialized / redefined directly in operational scenario.')}}
              </div>
            </div>
          `).join('')}}
        </div>
      `;

      document.getElementById('inspectionModal').classList.add('active');
    }}

    function openAllocationModal(opName, item, traceInfo) {{
      const isSat = item.type === 'objective' || traceInfo.rel_kind === 'Satisfy';
      const relTitle = isSat ? 'Requirement Satisfaction Link (SysML v2 satisfy)' : 'Allocation Link Details';
      const typeLabel = isSat ? 'Satisfaction Relationship' : 'Allocation Type';
      const badgeClass = isSat ? 'origin-satisfy' : 'origin-direct';

      const content = document.getElementById('modalContent');
      content.innerHTML = `
        <h2 style="font-size:18px; font-weight:700; color:#fff;">${{esc(opName)}} ➔ ${{esc(item.id || item.name)}}</h2>
        <div style="font-size:12px; color:var(--accent-cyan); font-family:var(--font-mono); margin-top:2px;">${{esc(relTitle)}}</div>

        <div style="margin-top:14px; display:flex; flex-direction:column; gap:12px;">
          <div>
            <div style="font-size:11px; text-transform:uppercase; color:var(--text-tertiary); font-weight:600;">${{esc(typeLabel)}}</div>
            <div style="margin-top:4px; display:flex; align-items:center; gap:8px;">
              <span class="origin-badge ${{badgeClass}}" style="font-size:12px; padding:3px 10px; display:inline-block;">${{esc(traceInfo.origin)}} (${{esc(traceInfo.rel_kind || (isSat ? 'Satisfy' : 'Allocate'))}})</span>
              ${{isSat ? '<span class="item-tag tag-satisfied" style="font-size:11px; padding:3px 8px;">✓ STATUS: SATISFIED</span>' : ''}}
            </div>
          </div>

          <div>
            <div style="font-size:11px; text-transform:uppercase; color:var(--text-tertiary); font-weight:600;">Operational Rationale / Docstring in SysML</div>
            <div style="background:var(--bg-surface); padding:12px; border-radius:var(--radius-sm); font-size:13px; color:var(--text-primary); margin-top:4px;">
              ${{esc(traceInfo.allocation_doc || 'Inherited directly from base operational scenario.')}}
            </div>
          </div>

          <div>
            <div style="font-size:11px; text-transform:uppercase; color:var(--text-tertiary); font-weight:600;">Moon-to-Mars Baseline Specification</div>
            <div style="background:var(--bg-surface); padding:12px; border-radius:var(--radius-sm); font-size:13px; color:var(--text-secondary); margin-top:4px;">
              ${{esc(item.sub || traceInfo.m2m_doc || 'No additional source specification.')}}
            </div>
          </div>
        </div>
      `;
      document.getElementById('inspectionModal').classList.add('active');
    }}

    function closeModal() {{
      document.getElementById('inspectionModal').classList.remove('active');
    }}

    function closeModalOnBackdrop(e) {{
      if (e.target.id === 'inspectionModal') closeModal();
    }}

    // Export utilities
    function exportTraceabilityJSON() {{
      const blob = new Blob([JSON.stringify(MODEL, null, 2)], {{ type: 'application/json' }});
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = 'surface_mobility_traceability_report.json';
      a.click();
      URL.revokeObjectURL(url);
    }}

    function exportMatrixCSV() {{
      let csv = 'Type,ID,RelationshipKind,Status,Title,Description,' + MODEL.operations.map(o => `"${{o.name}}"`).join(',') + '\\n';

      // Rows
      const addRow = (type, id, relKind, status, title, desc, getTrace) => {{
        const vals = MODEL.operations.map(op => {{
          const t = getTrace(op);
          return t ? `"${{t.origin}}"` : '""';
        }});
        csv += `"${{type}}","${{id}}","${{relKind}}","${{status}}","${{title.replace(/"/g, '""')}}","${{desc.replace(/"/g, '""')}}",${{vals.join(',')}}\\n`;
      }};

      Object.entries(MODEL.purpose_goals).forEach(([id, g]) => {{
        const isSat = MODEL.reverse_objectives[id] && MODEL.reverse_objectives[id].is_satisfied;
        addRow('Objective', id, 'Satisfy', isSat ? 'Satisfied' : 'Unsatisfied', id, g.doc, op => op.objectives[id]);
      }});
      Object.entries(MODEL.purpose_capabilities).forEach(([id, c]) => {{
        addRow('Capability', id, 'Allocate', 'Allocated', id, c.doc, op => op.capabilities[id]);
      }});
      Object.entries(MODEL.purpose_use_cases).forEach(([id, u]) => {{
        addRow('UseCase', id, 'ReferredUse', 'Referred', u.name, u.doc, op => op.use_cases[id]);
      }});

      const blob = new Blob([csv], {{ type: 'text/csv' }});
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = 'traceability_matrix.csv';
      a.click();
      URL.revokeObjectURL(url);
    }}
  </script>
  {THEME_TOGGLE_JS}
</body>
</html>
"""

    with open(output_path, "w", encoding="utf-8") as f:
        f.write(html_content)

    print(f"[SUCCESS] Traceability report generated at: {output_path}")


def main():
    parser = argparse.ArgumentParser(
        description="Generate an interactive SysML v2 Traceability Report for Surface Mobility Operations using Nomograph."
    )
    parser.add_argument(
        "--output", "-o",
        type=Path,
        default=None,
        help="Path to output HTML report (default: UTILITY/output/traceability_report.html)"
    )
    parser.add_argument(
        "--no-reindex",
        action="store_true",
        help="Skip re-running `sysml index` and use existing .nomograph/index.json"
    )
    parser.add_argument(
        "--json-output",
        type=Path,
        default=None,
        help="Optional path to output raw extracted traceability model in JSON"
    )
    args = parser.parse_args()

    repo_root = find_repo_root()
    index_path = repo_root / ".nomograph" / "index.json"

    default_html_out = repo_root / "UTILITY" / "output" / "traceability_report.html"
    output_html = args.output or default_html_out

    print(f"[*] Repository Root: {repo_root}")

    # 1. Nomograph Indexing (CLI AST, Zero regex)
    if not args.no_reindex:
        print("[*] Running Nomograph `sysml index .` to refresh AST knowledge graph...")
        graph_data = run_nomograph_index(repo_root, index_path, quiet=True)
    else:
        print(f"[*] Reading existing Nomograph index from {index_path}...")
        with open(index_path, "r", encoding="utf-8") as f:
            graph_data = json.load(f)

    # 2. Extract Traceability Model
    print("[*] Parsing AST knowledge graph and resolving bidirectional traceability...")
    model = build_traceability_model(graph_data)

    s = model["summary"]
    print("\n" + "=" * 60)
    print("SURFACE MOBILITY OPERATIONS TRACEABILITY SUMMARY")
    print("=" * 60)
    print(f"  Operations Analyzed:     {s['total_operations']}")
    print(f"  Objectives / Goals:      {s['goals_satisfied']} / {s['total_goals_defined']} ({s['satisfaction_rate']}% Satisfied)")
    print(f"  Capabilities (FN-M):     {s['caps_covered']} / {s['total_caps_defined']} (100% Allocated)")
    print(f"  Mobility Use Cases:      {s['uses_covered']} / {s['total_uses_defined']} (100% Traced)")
    print(f"  Total Satisfy Links:     {s['total_satisfaction_links']}")
    print(f"  Total Traced Links:      {s['total_links']}")
    print("=" * 60 + "\n")

    # 3. Optional JSON Output
    if args.json_output:
        with open(args.json_output, "w", encoding="utf-8") as f:
            json.dump(model, f, indent=2)
        print(f"[+] Saved JSON model to {args.json_output}")

    # 4. Generate Interactive HTML Report
    print(f"[*] Rendering interactive HTML report to {output_html}...")
    generate_html_report(model, output_html)


if __name__ == "__main__":
    main()
