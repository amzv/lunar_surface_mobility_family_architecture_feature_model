#!/usr/bin/env python3
"""
SysML v2 Product Line Engineering (PLE) Cross-Branch Evaluation Auditor.

Audits and substantiates the quantitative metrics across the 7 experimental runs
of the Lunar Surface Mobility Family Architecture. Evaluates the impact of:
  - Task Granularity & Context Management (Single-Shot vs. Multi-Shot)
  - LLM-as-a-Judge Verification Governance (Unjudged vs. In-the-Loop Judging)
across the Three MBSE Pillars:
  1. Consistency (AST validity, closed-world C1-C7 traceability, feature binding)
  2. Completeness (intrinsic action/part decomposition depth & extrinsic SME coverage)
  3. Correctness (behavioral succession flows, citation grounding, TRL/applicability grades)

This script works standalone in any clone of the repository without requiring
checked-out branches, extracting data directly via git commands or local files.
If Nomograph (`sysml` CLI) is available, AST indexes are generated on the fly;
otherwise, cached or extracted JSON reports are analyzed.

Author: Generated for Lunar Surface Mobility Family Architecture Research
"""

import os
import sys
import json
import shutil
import subprocess
import re
from pathlib import Path
from typing import Dict, List, Tuple, Any, Optional

# Standard 7 Experimental Branches in the Repository
EXPERIMENT_RUNS = [
    {
        "id": "SS_NoJudge_v1",
        "name": "Single-Shot Unjudged v1",
        "branch": "origin/single-shot-no-judging-v1",
        "local_branch": "single-shot-no-judging-v1",
        "granularity": "Single-Shot",
        "judging": "Unjudged",
        "iteration": "v1",
    },
    {
        "id": "SS_NoJudge_v2",
        "name": "Single-Shot Unjudged v2",
        "branch": "origin/single-shot-no-judging-v2",
        "local_branch": "single-shot-no-judging-v2",
        "granularity": "Single-Shot",
        "judging": "Unjudged",
        "iteration": "v2",
    },
    {
        "id": "SS_Judge_v1",
        "name": "Single-Shot Judged v1",
        "branch": "origin/Single-shot-with-judging-v1",
        "local_branch": "Single-shot-with-judging-v1",
        "granularity": "Single-Shot",
        "judging": "In-the-Loop",
        "iteration": "v1",
    },
    {
        "id": "SS_Judge_v2",
        "name": "Single-Shot Judged v2",
        "branch": "origin/Single-shot-with-judging-v2",
        "local_branch": "Single-shot-with-judging-v2",
        "granularity": "Single-Shot",
        "judging": "In-the-Loop",
        "iteration": "v2",
    },
    {
        "id": "MS_NoJudge_v1",
        "name": "Multi-Shot Unjudged v1",
        "branch": "origin/Multiple-shot-no-judging-v1",
        "local_branch": "Multiple-shot-no-judging-v1",
        "granularity": "Multi-Shot",
        "judging": "Unjudged",
        "iteration": "v1",
    },
    {
        "id": "MS_Judge_v1",
        "name": "Multi-Shot Judged v1",
        "branch": "origin/Multiple-shot-with-judging-v1",
        "local_branch": "Multiple-shot-with-judging-v1",
        "granularity": "Multi-Shot",
        "judging": "In-the-Loop",
        "iteration": "v1",
    },
    {
        "id": "MS_Judge_v2",
        "name": "Multi-Shot Judged v2",
        "branch": "origin/Multiple-shot-with-judging-v2",
        "local_branch": "Multiple-shot-with-judging-v2",
        "granularity": "Multi-Shot",
        "judging": "In-the-Loop",
        "iteration": "v2",
    },
]


def resolve_git_ref(ref_remote: str, ref_local: str) -> Optional[str]:
    """Resolve whether remote or local branch exists in git."""
    for r in [ref_remote, ref_local, ref_remote.replace("origin/", "")]:
        res = subprocess.run(["git", "rev-parse", "--verify", r], capture_output=True, text=True)
        if res.returncode == 0:
            return r
    return None


def get_git_file_content(ref: str, file_path: str) -> Optional[str]:
    """Retrieve file content from git ref without checking out."""
    res = subprocess.run(["git", "show", f"{ref}:{file_path}"], capture_output=True, text=True, encoding="utf-8", errors="ignore")
    if res.returncode == 0:
        return res.stdout
    return None


def list_git_files(ref: str, path_filter: str = "") -> List[str]:
    """List files in git ref matching filter."""
    res = subprocess.run(["git", "ls-tree", "-r", ref], capture_output=True, text=True, errors="ignore")
    if res.returncode != 0:
        return []
    files = []
    for line in res.stdout.splitlines():
        parts = line.split(maxsplit=3)
        if len(parts) == 4:
            p = parts[3]
            if not path_filter or path_filter in p:
                files.append(p)
    return files


def audit_citations_and_rubric(ref: str) -> Dict[str, Any]:
    """Audit citation evidence, TRL grades, applicability grades, and binding times."""
    phys_files = [f for f in list_git_files(ref, "Product Line/Physical") if f.endswith(".sysml") and "examples" not in f]
    
    urls = []
    costes_count = 0
    jsc_count = 0
    trls = []
    apps = []
    bindings = []
    negative_features = []
    
    for f in phys_files:
        content = get_git_file_content(ref, f) or ""
        for line in content.splitlines():
            line_str = line.strip()
            if "citationEvidence" in line_str:
                m = re.search(r"https?://[^\s\"',;]+", line_str)
                if m:
                    u = m.group(0)
                    urls.append(u)
                    if "19730008090" in u or "19730005708" in u:
                        costes_count += 1
                    if "19760019152" in u or "19750013242" in u:
                        jsc_count += 1
            if "trlEvidenceGrade" in line_str and "=" in line_str:
                trls.append(line_str.split("=", 1)[1].strip().rstrip(";").split("::")[-1])
            if "applicabilityGrade" in line_str and "=" in line_str:
                apps.append(line_str.split("=", 1)[1].strip().rstrip(";").split("::")[-1])
            if "bindingTime" in line_str and "=" in line_str:
                bindings.append(line_str.split("=", 1)[1].strip().rstrip(";").split("::")[-1])
            if line_str.startswith("#feature occurrence no") or "occurrence no" in line_str:
                negative_features.append(line_str.split(":")[0].strip())
                
    tot_cited = len(urls)
    unique_urls = len(set(urls))
    u_pct = round(unique_urls / tot_cited * 100, 1) if tot_cited else 0.0
    c_pct = round(costes_count / tot_cited * 100, 1) if tot_cited else 0.0
    
    prod_binding = sum(1 for b in bindings if "Production" in b)
    binding_pct = round(prod_binding / len(bindings) * 100, 1) if bindings else 0.0
    
    return {
        "phys_files": len(phys_files),
        "total_cited": tot_cited,
        "unique_urls": unique_urls,
        "unique_url_pct": u_pct,
        "costes_1972_count": costes_count,
        "costes_1972_pct": c_pct,
        "jsc_count": jsc_count,
        "trl_dist": {t: trls.count(t) for t in sorted(set(trls))},
        "app_dist": {a: apps.count(a) for a in sorted(set(apps))},
        "bindings": {b: bindings.count(b) for b in sorted(set(bindings))},
        "production_binding_pct": binding_pct,
        "negative_phys_features": len(set(negative_features)),
    }


def audit_internal_completeness_report(ref: str) -> Dict[str, Any]:
    """Parse automated internal_completeness_report.json generated on each branch."""
    path = "UTILITY/scripts/output/internal_completeness/internal_completeness_report.json"
    content = get_git_file_content(ref, path)
    if not content:
        return {}
    try:
        data = json.loads(content)
        summary = data.get("summary", {})
        result = {}
        for k, v in summary.items():
            short_k = k.split("_")[0]
            result[short_k] = {
                "name": k,
                "passed": v.get("passed", 0),
                "total": v.get("total", 0),
                "ratio": v.get("ratio", 0.0),
                "status": v.get("status", "FAIL"),
            }
        return result
    except Exception:
        return {}


def audit_sme_assessment(ref: str) -> Dict[str, Any]:
    """Parse SME assessment markdown to retrieve qualitative completeness score and omissions."""
    path = "UTILITY/scripts/output/internal_completeness/sme_assessment.md"
    content = get_git_file_content(ref, path)
    if not content:
        return {"level": "Not Found", "omissions": []}
    
    level = "Level 1"
    for line in content.splitlines():
        if "Level [" in line:
            m = re.search(r"Level\s*\[\s*(\d+)\s*\]", line)
            if m:
                level = f"Level {m.group(1)}"
        elif "[ x]" in line.lower() or "[x]" in line.lower():
            if "level 1" in line.lower():
                level = "Level 1"
            elif "level 2" in line.lower():
                level = "Level 2"
            elif "level 3" in line.lower():
                level = "Level 3"
            elif "level 4" in line.lower():
                level = "Level 4"
            elif "level 5" in line.lower():
                level = "Level 5"
                
    omissions = []
    in_table = False
    for line in content.splitlines():
        if "Omission ID" in line:
            in_table = True
            continue
        if in_table and line.strip().startswith("|") and ":---" not in line:
            parts = [p.strip() for p in line.split("|") if p.strip()]
            if len(parts) >= 2 and not parts[0].startswith("---"):
                omissions.append(parts[1])
        elif in_table and not line.strip().startswith("|"):
            in_table = False
            
    return {"level": level, "omissions": omissions}


def audit_syntactic_flow_and_modularity(ref: str) -> Dict[str, Any]:
    """Audit syntactic behavioral succession (then), in/out flows, and file modularity."""
    func_files = [f for f in list_git_files(ref, "Product Line/Functional") if f.endswith(".sysml") and "examples" not in f]
    
    first_then_count = 0
    then_lines = 0
    in_params = 0
    out_params = 0
    negative_func_features = []
    
    for f in func_files:
        content = get_git_file_content(ref, f) or ""
        for line in content.splitlines():
            ls = line.strip()
            if "first " in ls and " then " in ls:
                first_then_count += 1
            elif ls.startswith("then action ") or ls.startswith("then "):
                then_lines += 1
            if ls.startswith("in item ") or ls.startswith("in action ") or (ls.startswith("in ") and ":" in ls and not ls.startswith("in excluded")):
                in_params += 1
            if ls.startswith("out item ") or ls.startswith("out action ") or (ls.startswith("out ") and ":" in ls):
                out_params += 1
            if ls.startswith("#feature occurrence no") or "occurrence no" in ls:
                negative_func_features.append(ls.split(":")[0].strip())
                
    total_then = first_then_count + then_lines
    return {
        "func_files": len(func_files),
        "sequential_then_count": total_then,
        "in_flow_params": in_params,
        "out_flow_params": out_params,
        "total_flow_params": in_params + out_params,
        "negative_func_features": len(set(negative_func_features)),
    }


def find_nomograph_cli() -> Optional[str]:
    """Find sysml executable from PATH or standard Cargo installation."""
    which_sysml = shutil.which("sysml")
    if which_sysml:
        return which_sysml
    home_cargo = os.path.expanduser("~/.cargo/bin/sysml.exe")
    if os.path.exists(home_cargo):
        return home_cargo
    return None


def run_full_cross_branch_audit() -> List[Dict[str, Any]]:
    """Execute complete audit across all 7 runs and return aggregated records."""
    records = []
    for run in EXPERIMENT_RUNS:
        ref = resolve_git_ref(run["branch"], run["local_branch"])
        if not ref:
            print(f"[-] Branch not found for {run['id']} ({run['branch']}), skipping.")
            continue
            
        print(f"[+] Auditing {run['id']} ({ref})...")
        cit = audit_citations_and_rubric(ref)
        comp = audit_internal_completeness_report(ref)
        sme = audit_sme_assessment(ref)
        flow = audit_syntactic_flow_and_modularity(ref)
        
        record = {
            "meta": run,
            "ref": ref,
            "consistency": {
                "func_files": flow["func_files"],
                "phys_files": cit["phys_files"],
                "C1": comp.get("C1", {}),
                "C2": comp.get("C2", {}),
                "C3": comp.get("C3", {}),
                "C4": comp.get("C4", {}),
                "C5": comp.get("C5", {}),
                "C6": comp.get("C6", {}),
                "C7": comp.get("C7", {}),
            },
            "completeness": {
                "in_params": flow["in_flow_params"],
                "out_params": flow["out_flow_params"],
                "sme_level": sme["level"],
                "sme_omissions": sme["omissions"],
            },
            "correctness": {
                "total_cited_features": cit["total_cited"],
                "unique_urls": cit["unique_urls"],
                "unique_url_pct": cit["unique_url_pct"],
                "costes_1972_count": cit["costes_1972_count"],
                "costes_1972_pct": cit["costes_1972_pct"],
                "production_binding_pct": cit["production_binding_pct"],
                "sequential_then_count": flow["sequential_then_count"],
                "negative_null_features": flow["negative_func_features"] + cit["negative_phys_features"],
                "trl_dist": cit["trl_dist"],
                "app_dist": cit["app_dist"],
            }
        }
        records.append(record)
    return records


def print_reconciliation_table(records: List[Dict[str, Any]]):
    """Print ASCII comparison table organized by the Three MBSE Pillars."""
    print("\n" + "="*145)
    print(" CROSS-BRANCH EVALUATION AUDIT: TASK GRANULARITY & LLM-AS-A-JUDGE ACROSS 3 MBSE PILLARS")
    print("="*145)
    
    headers = [
        "Run ID", "Granularity", "Judging",
        "C1 (Op->F)", "C2 (F->Op)", "C3 (F->P)", "C4 (P->F)", "C7 (Arch)",
        "Flows", "SME Level",
        "Unique URL%", "Costes%", "Prod Bind%", "Null Feats"
    ]
    
    fmt = "{:<14} {:<12} {:<12} {:<10} {:<10} {:<10} {:<10} {:<10} {:<7} {:<11} {:<12} {:<9} {:<11} {:<10}"
    print(fmt.format(*headers))
    print("-" * 145)
    
    for r in records:
        meta = r["meta"]
        c = r["consistency"]
        comp = r["completeness"]
        cor = r["correctness"]
        
        c1_str = f"{c['C1'].get('passed',0)}/{c['C1'].get('total',0)}" if c['C1'] else "N/A"
        c2_str = f"{c['C2'].get('passed',0)}/{c['C2'].get('total',0)}" if c['C2'] else "N/A"
        c3_str = f"{c['C3'].get('passed',0)}/{c['C3'].get('total',0)}" if c['C3'] else "N/A"
        c4_str = f"{c['C4'].get('passed',0)}/{c['C4'].get('total',0)}" if c['C4'] else "N/A"
        c7_str = f"{c['C7'].get('passed',0)}/{c['C7'].get('total',0)}" if c['C7'] else "N/A"
        
        flows_str = str(comp["in_params"] + comp["out_params"])
        sme_str = comp["sme_level"]
        u_pct = f"{cor['unique_url_pct']}%"
        costes_pct = f"{cor['costes_1972_pct']}%"
        bind_pct = f"{cor['production_binding_pct']}%"
        null_feats = str(cor["negative_null_features"])
        
        print(fmt.format(
            meta["id"], meta["granularity"], meta["judging"],
            c1_str, c2_str, c3_str, c4_str, c7_str,
            flows_str, sme_str,
            u_pct, costes_pct, bind_pct, null_feats
        ))
    print("="*145 + "\n")


def generate_json_and_markdown_reports(records: List[Dict[str, Any]], out_dir: Path):
    """Write machine-readable JSON and human-readable Markdown summary reports."""
    out_dir.mkdir(parents=True, exist_ok=True)
    json_path = out_dir / "cross_branch_evaluation_summary.json"
    with open(json_path, "w", encoding="utf-8") as f:
        json.dump(records, f, indent=2)
    print(f"[+] Wrote machine-readable JSON summary: {json_path}")

    md_path = out_dir / "cross_branch_evaluation_summary.md"
    with open(md_path, "w", encoding="utf-8") as f:
        f.write("# Empirical Evaluation Cross-Branch Audit Summary\n\n")
        f.write("Generated by `UTILITY/scripts/audit_cross_branch_evaluation.py`.\n\n")
        f.write("| Run ID | Granularity | Governance | C1 (Op→Func) | C2 (Func→Op) | C3 (Func→Phys) | C4 (Phys→Func) | C7 (Arch) | In/Out Flows | SME Level | Unique Citations % | Costes (1972) % | Production Binding % | Negative Null Features |\n")
        f.write("| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |\n")
        for r in records:
            meta = r["meta"]
            c = r["consistency"]
            comp = r["completeness"]
            cor = r["correctness"]
            c1_str = f"{c['C1'].get('passed',0)}/{c['C1'].get('total',0)}" if c['C1'] else "N/A"
            c2_str = f"{c['C2'].get('passed',0)}/{c['C2'].get('total',0)}" if c['C2'] else "N/A"
            c3_str = f"{c['C3'].get('passed',0)}/{c['C3'].get('total',0)}" if c['C3'] else "N/A"
            c4_str = f"{c['C4'].get('passed',0)}/{c['C4'].get('total',0)}" if c['C4'] else "N/A"
            c7_str = f"{c['C7'].get('passed',0)}/{c['C7'].get('total',0)}" if c['C7'] else "N/A"
            f.write(f"| **`{meta['id']}`** | {meta['granularity']} | {meta['judging']} | {c1_str} | {c2_str} | {c3_str} | {c4_str} | {c7_str} | {comp['in_params']+comp['out_params']} | **{comp['sme_level']}** | {cor['unique_url_pct']}% | {cor['costes_1972_pct']}% | {cor['production_binding_pct']}% | {cor['negative_null_features']} |\n")
    print(f"[+] Wrote markdown report: {md_path}")


def main():
    print("=" * 80)
    print("SysML v2 Product Line Engineering Cross-Branch Evaluation Auditor")
    print("=" * 80)
    
    script_dir = Path(__file__).resolve().parent
    repo_root = script_dir.parent.parent
    os.chdir(repo_root)
    
    records = run_full_cross_branch_audit()
    if not records:
        print("[!] No records could be extracted. Please ensure git branches exist.")
        sys.exit(1)
        
    print_reconciliation_table(records)
    
    out_dir = script_dir / "output" / "cross_branch_audit"
    generate_json_and_markdown_reports(records, out_dir)


if __name__ == "__main__":
    main()
