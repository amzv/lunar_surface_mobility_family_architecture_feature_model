#!/usr/bin/env python3
"""
Extracts per-run physical feature citation diversity and top-source concentration
metrics across the four 2x2 workflow configurations using the Nomograph SysML v2
AST indexer (`sysml` CLI), prints a clean verification table, and generates a
publication-ready two-panel vector figure (`citation_diversity.pdf`).

Configurations evaluated (7 experimental runs total):
  1. Single-shot (In-Loop Judge)   : Single-shot-with-judging-v1, Single-shot-with-judging-v2
  2. Single-shot (Post-Hoc Judge)  : single-shot-no-judging-v1, single-shot-no-judging-v2
  3. Multi-step (In-Loop Judge)    : Multiple-shot-with-judging-v1, Multiple-shot-with-judging-v2
  4. Multi-step (Post-Hoc Judge)   : Multiple-shot-no-judging-v1
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import tempfile
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple
from urllib.parse import urlparse

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.lines import Line2D
from matplotlib.patches import Patch

# Ordered 2x2 workflow configurations and their experimental git branches
CONFIGURATIONS = [
    "Single-shot (In-Loop Judge)",
    "Single-shot (Post-Hoc Judge)",
    "Multi-step (In-Loop Judge)",
    "Multi-step (Post-Hoc Judge)",
]

EXPERIMENT_RUNS = [
    {
        "run_id": "SS_InLoop_v1",
        "config": "Single-shot (In-Loop Judge)",
        "granularity": "Single-shot",
        "judge_mode": "In-Loop Judge",
        "branch_candidates": [
            "origin/Single-shot-with-judging-v1",
            "Single-shot-with-judging-v1",
        ],
    },
    {
        "run_id": "SS_InLoop_v2",
        "config": "Single-shot (In-Loop Judge)",
        "granularity": "Single-shot",
        "judge_mode": "In-Loop Judge",
        "branch_candidates": [
            "origin/Single-shot-with-judging-v2",
            "Single-shot-with-judging-v2",
        ],
    },
    {
        "run_id": "SS_PostHoc_v1",
        "config": "Single-shot (Post-Hoc Judge)",
        "granularity": "Single-shot",
        "judge_mode": "Post-Hoc Judge",
        "branch_candidates": [
            "origin/single-shot-no-judging-v1",
            "single-shot-no-judging-v1",
        ],
    },
    {
        "run_id": "SS_PostHoc_v2",
        "config": "Single-shot (Post-Hoc Judge)",
        "granularity": "Single-shot",
        "judge_mode": "Post-Hoc Judge",
        "branch_candidates": [
            "origin/single-shot-no-judging-v2",
            "single-shot-no-judging-v2",
        ],
    },
    {
        "run_id": "MS_InLoop_v1",
        "config": "Multi-step (In-Loop Judge)",
        "granularity": "Multi-step",
        "judge_mode": "In-Loop Judge",
        "branch_candidates": [
            "origin/Multiple-shot-with-judging-v1",
            "Multiple-shot-with-judging-v1",
        ],
    },
    {
        "run_id": "MS_InLoop_v2",
        "config": "Multi-step (In-Loop Judge)",
        "granularity": "Multi-step",
        "judge_mode": "In-Loop Judge",
        "branch_candidates": [
            "origin/Multiple-shot-with-judging-v2",
            "Multiple-shot-with-judging-v2",
        ],
    },
    {
        "run_id": "MS_PostHoc_v1",
        "config": "Multi-step (Post-Hoc Judge)",
        "granularity": "Multi-step",
        "judge_mode": "Post-Hoc Judge",
        "branch_candidates": [
            "origin/Multiple-shot-no-judging-v1",
            "Multiple-shot-no-judging-v1",
        ],
    },
]

# Canonical titles for well-known multi-ID / multi-section NASA technical reports
CANONICAL_REPORT_TITLES = {
    "nasa-tr-r-401": "Mobility Performance of the Lunar Roving Vehicle: Terrestrial Studies: Apollo 15 Results (Costes et al., 1972)",
    "jsc-09423": "Apollo Program Summary Report (NASA JSC, 1975, JSC-09423 / NASA-TM-X-68725)",
    "jsc-23454": "Catalog of Apollo Lunar Surface Geological Sampling Tools and Containers (Allton / NASA JSC, 1989, JSC-23454)",
}


def find_sysml_cli() -> Optional[str]:
    """Locate the Nomograph `sysml` CLI binary."""
    found = shutil.which("sysml")
    if found:
        return found
    cargo_bin = Path.home() / ".cargo" / "bin" / ("sysml.exe" if os.name == "nt" else "sysml")
    if cargo_bin.exists():
        return str(cargo_bin)
    return None


def resolve_git_ref(repo_root: Path, candidates: List[str]) -> Optional[str]:
    """Resolve the first existing git ref from a list of branch names."""
    for ref in candidates:
        res = subprocess.run(
            ["git", "rev-parse", "--verify", ref],
            cwd=repo_root,
            capture_output=True,
            text=True,
        )
        if res.returncode == 0:
            return ref
    return None


def extract_branch_citations_via_nomograph(
    repo_root: Path, git_ref: str, sysml_bin: str
) -> List[Tuple[str, str]]:
    """
    Export physical & auxiliary SysML v2 files from `git_ref`, build a Nomograph
    AST index (`sysml index`), and extract `(feature_name, citation_string)` for
    every evaluated physical feature using Nomograph AST spans (no regex on .sysml).
    """
    ls_res = subprocess.run(
        ["git", "ls-tree", "-r", "--name-only", git_ref],
        cwd=repo_root,
        capture_output=True,
        text=True,
        check=True,
    )
    sysml_paths = [
        p
        for p in ls_res.stdout.splitlines()
        if (p.startswith("Product Line/Physical/") or p.startswith("Auxiliary_Models/"))
        and p.endswith(".sysml")
        and "examples" not in p
    ]

    with tempfile.TemporaryDirectory(prefix="nomograph_cit_") as tmp:
        tmp_dir = Path(tmp)
        for rel_path in sysml_paths:
            out_path = tmp_dir / rel_path
            out_path.parent.mkdir(parents=True, exist_ok=True)
            show_res = subprocess.run(
                ["git", "show", f"{git_ref}:{rel_path}"],
                cwd=repo_root,
                capture_output=True,
                text=True,
                encoding="utf-8",
                errors="replace",
                check=True,
            )
            out_path.write_text(show_res.stdout, encoding="utf-8")

        index_path = tmp_dir / "index.json"
        subprocess.run(
            [
                sysml_bin,
                "index",
                str(tmp_dir / "Product Line" / "Physical"),
                str(tmp_dir / "Auxiliary_Models"),
                "--output",
                str(index_path),
                "--quiet",
            ],
            check=True,
        )

        graph = json.loads(index_path.read_text(encoding="utf-8"))
        elements_by_qn = {el["qualified_name"]: el for el in graph["elements"]}
        file_lines_cache: Dict[str, List[str]] = {}

        def slice_ast_span(el: Dict[str, Any]) -> str:
            fp = el["file_path"]
            if fp not in file_lines_cache:
                file_lines_cache[fp] = Path(fp).read_text(encoding="utf-8").splitlines()
            lines = file_lines_cache[fp]
            sp = el["span"]
            sl, sc, el_line, ec = sp["start_line"], sp["start_col"], sp["end_line"], sp["end_col"]
            if sl == el_line:
                return lines[sl][sc:ec]
            parts = [lines[sl][sc:]]
            for ln in range(sl + 1, el_line):
                parts.append(lines[ln])
            parts.append(lines[el_line][:ec])
            return " ".join(parts)

        evaluated_features: List[Tuple[str, str]] = []
        for el in graph["elements"]:
            if "Auxiliary_Models" in el["file_path"]:
                continue
            if el["kind"] != "occurrence_usage":
                continue
            members = el.get("members", [])
            cit_qns = [m for m in members if m.endswith("::citationEvidence") and m in elements_by_qn]
            trl_qns = [m for m in members if m.endswith("::trlEvidenceGrade") and m in elements_by_qn]
            app_qns = [m for m in members if m.endswith("::applicabilityGrade") and m in elements_by_qn]
            if not (cit_qns or trl_qns or app_qns):
                continue

            feat_name = el["qualified_name"].split("::")[-1]
            cit_val = ""
            if cit_qns:
                stmt = slice_ast_span(elements_by_qn[cit_qns[0]])
                if "=" in stmt:
                    rhs = stmt.split("=", 1)[1].strip().rstrip(";").strip()
                    if len(rhs) >= 2 and rhs[0] == '"' and rhs[-1] == '"':
                        cit_val = rhs[1:-1].strip()
                    else:
                        cit_val = rhs
            evaluated_features.append((feat_name, cit_val))

        return evaluated_features


def extract_identifiers_and_title(citation_str: str) -> Tuple[List[str], str]:
    """
    Extract all canonical literature keys (DOI, NTRS ID, canonical NASA report ID,
    handle, normalized URL, normalized title) and a human-readable paper title from
    a `citationEvidence` string so duplicate references to the same work merge.
    """
    keys: List[str] = []
    s = " ".join(citation_str.split())

    # 1. Canonical multi-URL / multi-section NASA report identifiers
    low = s.lower()
    canonical_report_hit: Optional[str] = None
    if "r-401" in low or "19730005708" in low or "19730008090" in low:
        keys.append("report:nasa-tr-r-401")
        canonical_report_hit = "nasa-tr-r-401"
    if "jsc-09423" in low or "68725" in low or "19750013242" in low:
        keys.append("report:jsc-09423")
        canonical_report_hit = "jsc-09423"
    if "jsc-23454" in low or "182390" in low or "19890013898" in low:
        keys.append("report:jsc-23454")
        canonical_report_hit = "jsc-23454"

    # 2. DOI extraction
    doi_match = re.search(r"(10\.\d{4,9}/[^\s\"',;]+)", s)
    if doi_match:
        doi = doi_match.group(1).rstrip(".)];,").lower()
        keys.append(f"doi:{doi}")

    # 3. NASA NTRS numeric ID extraction (handles /citations/<ID>, /downloads/<ID>.pdf, NTRS ID: <ID>)
    ntrs_match = re.search(r"(?:ntrs\.nasa\.gov/(?:api/)?citations/|ntrs(?:\s+id)?[:\s]+)(\d{9,12})", low)
    if ntrs_match:
        keys.append(f"ntrs:{ntrs_match.group(1)}")

    # 4. Handle.net identifier
    hdl_match = re.search(r"hdl\.handle\.net/(\d+/\d+)", low)
    if hdl_match:
        keys.append(f"hdl:{hdl_match.group(1)}")

    # 5. Normalized URL (strip scheme, www, query, fragment, trailing slash; collapse NTRS download->citation)
    url_match = re.search(r"https?://[^\s\"',;]+", s)
    url_str = url_match.group(0).rstrip(".)];,") if url_match else ""
    if url_str:
        parsed = urlparse(url_str.lower())
        host = parsed.netloc.removeprefix("www.")
        path = parsed.path.rstrip("/")
        ntrs_dl = re.match(r"^/api/citations/(\d+)/downloads/\d+\.pdf$", path)
        if host == "ntrs.nasa.gov" and ntrs_dl:
            path = f"/citations/{ntrs_dl.group(1)}"
        if host != "doi.org":  # DOI already captured cleanly above
            keys.append(f"url:{host}{path}")

    # 6. Extract human-readable paper title and normalized title key
    text_no_url = re.sub(r"https?://\S+", "", s).strip(" ,.;")
    title = ""

    # Case A: Single-quoted title, e.g. Author (Year), 'Title', Venue
    sq_match = re.search(r"'([^']{12,})'", text_no_url)
    if sq_match:
        title = sq_match.group(1).strip()
    else:
        # Case B: Author (Year). Title. Venue
        paren_yr = re.search(r"\(\d{4}\)\.\s*([^.]+)\.", text_no_url)
        if paren_yr:
            title = paren_yr.group(1).strip()
        else:
            # Case C: Comma-separated Author, Year, Title, Venue
            parts = [p.strip() for p in text_no_url.split(",") if p.strip()]
            for i, p in enumerate(parts):
                if re.fullmatch(r"(19|20)\d{2}", p) and i + 1 < len(parts):
                    # Pick the title segment (skip pure report numbers if title follows)
                    cand = parts[i + 1]
                    if re.match(r"^(NASA|LA-|JSC-|SAE\s)", cand) and i + 2 < len(parts):
                        cand = parts[i + 2]
                    title = cand.strip(" '\"")
                    break

    if not title:
        title = text_no_url

    norm_title = re.sub(r"[^a-z0-9]+", " ", title.lower()).strip()
    if len(norm_title) >= 15:
        keys.append(f"title:{norm_title}")

    display_title = (
        CANONICAL_REPORT_TITLES[canonical_report_hit]
        if canonical_report_hit in CANONICAL_REPORT_TITLES
        else title
    )
    if not keys:
        keys.append(f"raw:{s.lower()}")

    return keys, display_title


def compute_run_citation_metrics(features_and_citations: List[Tuple[str, str]]) -> Dict[str, Any]:
    """
    Cluster citations within a run via Union-Find over shared canonical keys
    (DOI, NTRS ID, report ID, normalized URL, normalized title) so any duplicate
    reference to the same paper is counted once.
    """
    n = len(features_and_citations)
    parent = list(range(n))

    def find(i: int) -> int:
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    def union(i: int, j: int) -> None:
        ri, rj = find(i), find(j)
        if ri != rj:
            if ri < rj:
                parent[rj] = ri
            else:
                parent[ri] = rj

    key_to_first_idx: Dict[str, int] = {}
    extracted_titles: List[str] = []

    for idx, (_feat, cit_str) in enumerate(features_and_citations):
        keys, disp_title = extract_identifiers_and_title(cit_str)
        extracted_titles.append(disp_title)
        for k in keys:
            if k in key_to_first_idx:
                union(idx, key_to_first_idx[k])
            else:
                key_to_first_idx[k] = idx

    cluster_counts: Counter[int] = Counter()
    cluster_titles: Dict[int, List[str]] = defaultdict(list)
    for idx in range(n):
        root = find(idx)
        cluster_counts[root] += 1
        cluster_titles[root].append(extracted_titles[idx])

    unique_citations = len(cluster_counts)
    diversity_ratio = unique_citations / n if n > 0 else 0.0

    max_count = max(cluster_counts.values()) if cluster_counts else 0
    top_roots = [r for r, c in cluster_counts.items() if c == max_count]
    top_titles = [Counter(cluster_titles[r]).most_common(1)[0][0] for r in top_roots]

    if max_count == 1 and len(top_titles) == n:
        top_source_label = f"All {n} sources cited once (e.g., {top_titles[0]})"
    elif len(top_titles) > 1:
        top_source_label = f"Tie ({max_count}x each): " + " | ".join(top_titles)
    else:
        top_source_label = f"{top_titles[0]} ({max_count}x)"

    top_source_share_pct = (max_count / n * 100.0) if n > 0 else 0.0

    return {
        "total_features": n,
        "unique_citations": unique_citations,
        "citation_diversity_ratio": diversity_ratio,
        "top_source_count": max_count,
        "top_source_share_pct": top_source_share_pct,
        "top_source_title": top_source_label,
    }


def print_summary_tables(results: List[Dict[str, Any]]) -> None:
    """Print clean per-run and per-configuration summary tables to the terminal."""
    print("\n" + "=" * 138)
    print(" PER-RUN CITATION DIVERSITY & TOP-SOURCE CONCENTRATION METRICS (2x2 WORKFLOW CONFIGURATIONS)")
    print("=" * 138)
    header = (
        f"{'Configuration':<30} {'Run Branch':<30} "
        f"{'Total Feats':>11} {'Unique Cits':>11} {'Diversity Ratio':>15} {'Top Source %':>13}  {'Most Frequently Cited Source'}"
    )
    print(header)
    print("-" * 138)

    for r in results:
        branch_short = r["git_ref"].replace("origin/", "")
        print(
            f"{r['config']:<30} {branch_short:<30} "
            f"{r['total_features']:>11d} {r['unique_citations']:>11d} "
            f"{r['citation_diversity_ratio']:>15.3f} {r['top_source_share_pct']:>12.1f}%  "
            f"{r['top_source_title']}"
        )

    print("-" * 138)
    print("\nCONFIGURATION SUMMARY (MEAN ACROSS RUNS):")
    print("-" * 92)
    print(
        f"{'Configuration':<32} {'Runs (n)':>8} "
        f"{'Mean Diversity Ratio':>22} {'Mean Top-Source Share (%)':>26}"
    )
    print("-" * 92)
    for cfg in CONFIGURATIONS:
        sub = [r for r in results if r["config"] == cfg]
        mean_div = float(np.mean([r["citation_diversity_ratio"] for r in sub]))
        mean_top = float(np.mean([r["top_source_share_pct"] for r in sub]))
        print(f"{cfg:<32} {len(sub):>8d} {mean_div:>22.3f} {mean_top:>25.1f}%")
    print("=" * 92 + "\n")


def generate_publication_figure(
    results: List[Dict[str, Any]],
    pdf_path: Path,
    preview_png_path: Optional[Path] = None,
) -> None:
    """
    Generate a publication-ready two-panel vector PDF (`figsize=(7.2, 3.0)`):
      - Panel (a): Citation Diversity Ratio (Unique Citations / Proposed Features)
      - Panel (b): Top-Source Concentration (%)
    """
    plt.rcParams.update(
        {
            "font.family": "sans-serif",
            "font.sans-serif": ["Arial", "Helvetica", "Liberation Sans", "DejaVu Sans"],
            "font.size": 9,
            "axes.titlesize": 9.8,
            "axes.labelsize": 9.2,
            "xtick.labelsize": 8.8,
            "ytick.labelsize": 8.8,
            "legend.fontsize": 8.8,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
            "axes.linewidth": 0.8,
            "axes.edgecolor": "#334155",
        }
    )

    # Muted, colorblind-safe academic palette (Steel Blue vs. Slate Teal)
    color_single = "#4B769E"   # Muted steel blue
    edge_single = "#2E4E6E"
    color_multi = "#418983"    # Muted slate/teal
    edge_multi = "#275955"
    marker_fill = "#1E293B"    # Dark charcoal circular run markers

    x_positions = np.array([0.0, 0.94, 2.06, 3.00])
    bar_width = 0.56

    xtick_labels = [
        "Single-shot\n(In-Loop)",
        "Single-shot\n(Post-Hoc)",
        "Multi-step\n(In-Loop)",
        "Multi-step\n(Post-Hoc)",
    ]

    bar_colors = [color_single, color_single, color_multi, color_multi]
    bar_edges = [edge_single, edge_single, edge_multi, edge_multi]

    div_means, div_runs = [], []
    top_means, top_runs = [], []

    for cfg in CONFIGURATIONS:
        sub = [r for r in results if r["config"] == cfg]
        d_vals = [r["citation_diversity_ratio"] for r in sub]
        t_vals = [r["top_source_share_pct"] for r in sub]
        div_means.append(float(np.mean(d_vals)))
        div_runs.append(d_vals)
        top_means.append(float(np.mean(t_vals)))
        top_runs.append(t_vals)

    fig, (ax_a, ax_b) = plt.subplots(1, 2, figsize=(7.2, 3.0))

    # --- Panel (a): Citation Diversity Ratio ---
    ax_a.bar(
        x_positions,
        div_means,
        width=bar_width,
        color=bar_colors,
        edgecolor=bar_edges,
        linewidth=0.85,
        zorder=2,
    )

    for i, runs in enumerate(div_runs):
        if len(runs) == 1:
            offsets = [0.0]
        else:
            offsets = np.linspace(-0.07, 0.07, len(runs))
        ax_a.scatter(
            x_positions[i] + np.array(offsets),
            runs,
            s=30,
            facecolor=marker_fill,
            edgecolor="white",
            linewidth=0.65,
            zorder=4,
        )
        y_anchor = max([div_means[i]] + runs)
        ax_a.annotate(
            f"{div_means[i]:.3f}",
            xy=(x_positions[i], y_anchor),
            xytext=(0, 4.5),
            textcoords="offset points",
            ha="center",
            va="bottom",
            fontsize=8.8,
            fontweight="bold",
            color="#0F172A",
            zorder=5,
        )

    ax_a.set_title("(a) Citation Diversity Ratio", fontweight="bold", pad=8, color="#0F172A")
    ax_a.set_ylabel("Unique Citations / Proposed Features", color="#1E293B")
    ax_a.set_xticks(x_positions)
    ax_a.set_xticklabels(xtick_labels)
    ax_a.set_xlim(-0.54, 3.54)
    ax_a.set_ylim(0.0, 1.16)
    ax_a.set_yticks([0.0, 0.2, 0.4, 0.6, 0.8, 1.0])

    # --- Panel (b): Top-Source Concentration (%) ---
    ax_b.bar(
        x_positions,
        top_means,
        width=bar_width,
        color=bar_colors,
        edgecolor=bar_edges,
        linewidth=0.85,
        zorder=2,
    )

    for i, runs in enumerate(top_runs):
        if len(runs) == 1:
            offsets = [0.0]
        else:
            offsets = np.linspace(-0.07, 0.07, len(runs))
        ax_b.scatter(
            x_positions[i] + np.array(offsets),
            runs,
            s=30,
            facecolor=marker_fill,
            edgecolor="white",
            linewidth=0.65,
            zorder=4,
        )
        y_anchor = max([top_means[i]] + runs)
        ax_b.annotate(
            f"{top_means[i]:.1f}%",
            xy=(x_positions[i], y_anchor),
            xytext=(0, 4.5),
            textcoords="offset points",
            ha="center",
            va="bottom",
            fontsize=8.8,
            fontweight="bold",
            color="#0F172A",
            zorder=5,
        )

    ax_b.set_title("(b) Top-Source Concentration", fontweight="bold", pad=8, color="#0F172A")
    ax_b.set_ylabel("Share of Features from Top Source (%)", color="#1E293B")
    ax_b.set_xticks(x_positions)
    ax_b.set_xticklabels(xtick_labels)
    ax_b.set_xlim(-0.54, 3.54)
    ax_b.set_ylim(0.0, 34.0)
    ax_b.set_yticks([0, 5, 10, 15, 20, 25, 30])

    # Common spine, tick, and grid styling across both panels
    for ax in (ax_a, ax_b):
        ax.spines["top"].set_visible(False)
        ax.spines["right"].set_visible(False)
        ax.yaxis.grid(True, linestyle="-", linewidth=0.6, alpha=0.3, color="#64748B", zorder=0)
        ax.set_axisbelow(True)
        ax.tick_params(axis="x", length=3, color="#334155", pad=3)
        ax.tick_params(axis="y", length=3, color="#334155")

    # Shared figure-level legend at top
    legend_handles = [
        Patch(facecolor=color_single, edgecolor=edge_single, linewidth=0.8, label="Single-shot (mean)"),
        Patch(facecolor=color_multi, edgecolor=edge_multi, linewidth=0.8, label="Multi-step (mean)"),
        Line2D(
            [0],
            [0],
            marker="o",
            linestyle="None",
            markersize=5.5,
            markerfacecolor=marker_fill,
            markeredgecolor="white",
            markeredgewidth=0.6,
            label="Individual run",
        ),
    ]
    fig.legend(
        handles=legend_handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.00),
        ncol=3,
        frameon=False,
        columnspacing=1.5,
        handletextpad=0.5,
    )

    fig.tight_layout(rect=(0.0, 0.0, 1.0, 0.90), w_pad=1.8)
    pdf_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(pdf_path, format="pdf")
    if preview_png_path is not None:
        preview_png_path.parent.mkdir(parents=True, exist_ok=True)
        fig.savefig(preview_png_path, format="png", dpi=300)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="Analyze citation diversity across 2x2 MBSE runs and plot citation_diversity.pdf.")
    parser.add_argument(
        "--output",
        type=Path,
        default=Path(__file__).resolve().parent / "citation_diversity.pdf",
        help="Output path for vector PDF figure (default: ./citation_diversity.pdf).",
    )
    parser.add_argument(
        "--preview-png",
        type=Path,
        default=None,
        help="Optional PNG preview path for visual verification.",
    )
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parent
    sysml_bin = find_sysml_cli()
    if not sysml_bin:
        raise RuntimeError("Nomograph `sysml` CLI not found in PATH or ~/.cargo/bin.")

    results: List[Dict[str, Any]] = []
    for run in EXPERIMENT_RUNS:
        git_ref = resolve_git_ref(repo_root, run["branch_candidates"])
        if not git_ref:
            raise RuntimeError(f"Could not resolve git branch for {run['run_id']}: {run['branch_candidates']}")

        feats_and_cits = extract_branch_citations_via_nomograph(repo_root, git_ref, sysml_bin)
        metrics = compute_run_citation_metrics(feats_and_cits)
        results.append(
            {
                "run_id": run["run_id"],
                "config": run["config"],
                "granularity": run["granularity"],
                "judge_mode": run["judge_mode"],
                "git_ref": git_ref,
                **metrics,
            }
        )

    print_summary_tables(results)
    generate_publication_figure(results, args.output, args.preview_png)
    print(f"[+] Saved publication-ready vector figure to: {args.output}")


if __name__ == "__main__":
    main()
