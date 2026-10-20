"""
Visualize Capability -> Use Case -> Objective dependencies from the Moon to Mars SysML models.

Architectural Context:
The Moon to Mars architecture elements originally listed as "Functions" in NASA's table
represent System-of-Systems / Campaign Capabilities in this product line context
(specializing CoSMAPackage::Capability).
This script generates multi-tier interactive visualizations across:
  - Capabilities (208)
  - Use Cases (163)
  - Objectives (52)

Generates (in UTILITY/output/viz/):
  - traceability_matrix.html : Multi-view traceability matrix (Use Cases x Objectives with Capabilities column,
                               Capabilities x Use Cases matrix, and End-to-End Traceability table)
  - dependency_graph.html    : Interactive tripartite graph with 3 columns (Capabilities | Use Cases | Objectives)
                               featuring full transitive hover highlighting and search filtering.
"""
import json
import subprocess
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2] if (Path(__file__).resolve().parents[2] / "Product Line Context").exists() else Path(__file__).resolve().parents[1]
CTX = ROOT / "Product Line Context"
OUT = ROOT / "UTILITY" / "output" / "viz"
INDEX = OUT / "index.json"
SOURCES = [
    CTX / "MoonToMarsObjectives.sysml",
    CTX / "MoonToMarsUseCases.sysml",
    CTX / "MoonToMarsCapabilities.sysml",
]


def build_index():
    """Parse the SysML files with Nomograph (tree-sitter grammar) into a knowledge-graph index."""
    OUT.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        ["sysml", "index", *map(str, SOURCES), "--output", str(INDEX), "--quiet"],
        check=True, cwd=ROOT,
    )
    return json.loads(INDEX.read_text(encoding="utf-8"))


def local_name(qualified):
    return qualified.split("::")[-1]


def parse():
    """Return (capabilities, use_cases, objectives, deps, docs) from the typed Nomograph index."""
    graph = build_index()
    docs = {}
    capabilities = []
    use_cases = []
    objectives = []
    for e in graph["elements"]:
        name = local_name(e["qualified_name"])
        doc = (e.get("doc") or "").strip()
        docs[name] = doc
        k = e["kind"]
        if k == "part_definition":
            capabilities.append(name)
        elif k == "use_case_definition":
            use_cases.append(name)
        elif k == "requirement_definition":
            objectives.append(name)

    deps = [(local_name(r["source"]), local_name(r["target"]))
            for r in graph["relationships"] if r["kind"] == "Dependency"]
    return capabilities, use_cases, objectives, deps, docs


def item_cat(name):
    # 'FN-A-101 L' -> 'A', 'UC-A-101 L' -> 'A', 'OP-09 LM' -> 'OP'
    parts = name.split("-")
    if len(parts) >= 2 and parts[0] in ("FN", "UC"):
        return parts[1]
    return parts[0]


PALETTE = [
    "#4cc9f0", "#f72585", "#b5179e", "#7209b7", "#3a0ca3", "#4361ee", "#06d6a0",
    "#ffd166", "#ef476f", "#118ab2", "#f78c6b", "#83e377", "#c77dff", "#ff9e00"
]


def colors(keys):
    return {k: PALETTE[i % len(PALETTE)] for i, k in enumerate(sorted(set(keys)))}


STYLE = """
body{margin:0;background:#0b1020;color:#e6e9f5;font-family:Inter,Segoe UI,sans-serif;-webkit-font-smoothing:antialiased}
h1{font-weight:600;margin:0;padding:18px 24px 4px;font-size:22px;letter-spacing:-0.3px}
.sub{padding:0 24px 12px;color:#8a93b8;font-size:13.5px;line-height:1.5}
.stats-bar{display:flex;flex-wrap:wrap;gap:12px;margin:0 24px 16px}
.stat-card{background:#10162e;border:1px solid #1f2a52;padding:10px 16px;border-radius:8px;font-size:12.5px;display:flex;align-items:center;gap:8px}
.stat-val{font-size:16px;font-weight:700;color:#4cc9f0}
.stat-lbl{color:#8a93b8}
.controls{display:flex;flex-wrap:wrap;align-items:center;gap:12px;margin:0 24px 14px}
input{padding:8px 14px;background:#10162e;color:#fff;border:1px solid #2a3566;border-radius:6px;width:320px;font-size:13px;transition:border-color 0.2s}
input:focus{outline:none;border-color:#4cc9f0;box-shadow:0 0 0 2px rgba(76,201,240,0.15)}
.tab-btns{display:flex;gap:4px;background:#10162e;padding:4px;border-radius:8px;border:1px solid #1f2a52}
.tab-btn{background:transparent;border:none;color:#8a93b8;padding:6px 14px;border-radius:6px;font-size:12.5px;font-weight:600;cursor:pointer;transition:all 0.2s}
.tab-btn.active{background:#1d274e;color:#fff;box-shadow:0 2px 8px rgba(0,0,0,0.3)}
.tab-btn:hover:not(.active){color:#e6e9f5}
"""


def escape_attr(text):
    return text.replace("&", "&amp;").replace('"', "&quot;").replace("<", "&lt;").replace(">", "&gt;").replace("\n", " ")


def matrix_html(caps, ucs, objs, deps, docs):
    pairs = set(deps)
    
    # Map UC -> CAPs and UC -> OBJs
    uc_to_caps = defaultdict(list)
    cap_to_ucs = defaultdict(list)
    uc_to_objs = defaultdict(list)
    obj_to_ucs = defaultdict(list)
    
    for s, t in deps:
        if s in caps and t in ucs:
            uc_to_caps[t].append(s)
            cap_to_ucs[s].append(t)
        elif s in ucs and t in objs:
            uc_to_objs[s].append(t)
            obj_to_ucs[t].append(s)

    for u in ucs:
        uc_to_caps[u].sort()
    for c in caps:
        cap_to_ucs[c].sort()

    objs_sorted = sorted(objs)
    ucs_sorted = sorted(ucs)
    caps_sorted = sorted(caps)

    cc = colors([item_cat(u) for u in ucs] + [item_cat(c) for c in caps] + [item_cat(o) for o in objs])

    # Table 1: Use Cases x Objectives with Capabilities Column
    rows_uc_obj = []
    for u in ucs_sorted:
        u_doc = escape_attr(docs.get(u, ""))
        connected_caps = uc_to_caps[u]
        cap_count = len(connected_caps)
        
        # Tooltip detailing all mapped capabilities
        cap_tip_lines = [f"{c}: {docs.get(c, '')}" for c in connected_caps]
        cap_tooltip = escape_attr("Capabilities allocated to " + u + ":\n\n" + "\n".join(cap_tip_lines) if cap_tip_lines else "No capabilities allocated")
        
        # Build Objective cells
        cells = []
        for o in objs_sorted:
            if (u, o) in pairs:
                o_doc = escape_attr(docs.get(o, ""))
                title = f"{u} → {o}&#10;&#10;Use Case:&#10;{u_doc}&#10;&#10;Objective:&#10;{o_doc}&#10;&#10;Allocated Capabilities ({cap_count}):&#10;{', '.join(connected_caps)}"
                cells.append(f'<td class="on" title="{title}"></td>')
            else:
                cells.append('<td></td>')
                
        u_cat = item_cat(u)
        badge_style = f"background:{cc[u_cat]}22;color:{cc[u_cat]};border:1px solid {cc[u_cat]}55"
        
        rows_uc_obj.append(
            f'<tr data-uc="{u}" data-caps="{" ".join(connected_caps)}">'
            f'<td class="cap-cell" title="{cap_tooltip}">'
            f'<div class="cap-badge" style="{badge_style}">'
            f'<span class="cap-count">{cap_count}</span> <span class="cap-lbl">CAPs</span>'
            f'</div></td>'
            f'<th class="r" title="{u_doc}" style="border-left:4px solid {cc[u_cat]}">'
            f'{u} <span>{len(uc_to_objs[u])}</span></th>'
            f'{"".join(cells)}</tr>'
        )

    head_objs = []
    for o in objs_sorted:
        o_doc = escape_attr(docs.get(o, ""))
        deg = len(obj_to_ucs[o])
        head_objs.append(f'<th class="c" title="{o_doc}"><div>{o} ({deg})</div></th>')

    # Table 2: Capabilities x Use Cases Matrix
    rows_cap_uc = []
    for c in caps_sorted:
        c_doc = escape_attr(docs.get(c, ""))
        c_cat = item_cat(c)
        c_ucs = cap_to_ucs[c]
        cells = []
        for u in ucs_sorted:
            if (c, u) in pairs:
                u_doc = escape_attr(docs.get(u, ""))
                title = f"{c} → {u}&#10;&#10;Capability:&#10;{c_doc}&#10;&#10;Use Case:&#10;{u_doc}"
                cells.append(f'<td class="on" title="{title}"></td>')
            else:
                cells.append('<td></td>')
        rows_cap_uc.append(
            f'<tr data-cap="{c}">'
            f'<th class="r" title="{c_doc}" style="border-left:4px solid {cc[c_cat]}">'
            f'{c} <span>{len(c_ucs)}</span></th>'
            f'{"".join(cells)}</tr>'
        )

    head_ucs = []
    for u in ucs_sorted:
        u_doc = escape_attr(docs.get(u, ""))
        deg = len(uc_to_caps[u])
        head_ucs.append(f'<th class="c" title="{u_doc}"><div>{u} ({deg})</div></th>')

    # Table 3: End-to-End Hierarchical Table
    e2e_rows = []
    for c in caps_sorted:
        c_doc = escape_attr(docs.get(c, ""))
        c_cat = item_cat(c)
        c_ucs = cap_to_ucs[c]
        for u in c_ucs:
            u_doc = escape_attr(docs.get(u, ""))
            u_cat = item_cat(u)
            target_objs = uc_to_objs[u]
            if target_objs:
                for o in target_objs:
                    o_doc = escape_attr(docs.get(o, ""))
                    o_cat = item_cat(o)
                    e2e_rows.append(
                        f'<tr class="e2e-row">'
                        f'<td class="e2e-cap" style="border-left:3px solid {cc[c_cat]}"><strong title="{c_doc}">{c}</strong><div class="e2e-desc">{c_doc}</div></td>'
                        f'<td class="e2e-uc" style="border-left:3px solid {cc[u_cat]}"><strong title="{u_doc}">{u}</strong><div class="e2e-desc">{u_doc}</div></td>'
                        f'<td class="e2e-obj" style="border-left:3px solid {cc[o_cat]}"><strong title="{o_doc}">{o}</strong><div class="e2e-desc">{o_doc}</div></td>'
                        f'</tr>'
                    )
            else:
                e2e_rows.append(
                    f'<tr class="e2e-row">'
                    f'<td class="e2e-cap" style="border-left:3px solid {cc[c_cat]}"><strong title="{c_doc}">{c}</strong><div class="e2e-desc">{c_doc}</div></td>'
                    f'<td class="e2e-uc" style="border-left:3px solid {cc[u_cat]}"><strong title="{u_doc}">{u}</strong><div class="e2e-desc">{u_doc}</div></td>'
                    f'<td class="e2e-obj" style="color:#637199"><i>None</i></td>'
                    f'</tr>'
                )

    uncovered_objs = [o for o in objs if len(obj_to_ucs[o]) == 0]
    total_cap_uc_deps = sum(len(v) for v in uc_to_caps.values())
    total_uc_obj_deps = sum(len(v) for v in uc_to_objs.values())

    return f"""<!doctype html><html><head><meta charset="utf-8"><title>Moon to Mars Traceability Matrix</title>
<style>{STYLE}
table{{border-collapse:collapse;margin:0 24px 24px;font-size:11px}}
td{{width:16px;height:14px;border:1px solid #1a2140;background:#10162e}}
td.on{{background:linear-gradient(135deg,#4cc9f0,#f72585);cursor:pointer}}
td.on:hover{{outline:2px solid #fff;filter:brightness(1.3);z-index:10}}
th.r{{text-align:left;padding:0 8px;white-space:nowrap;background:#10162e;position:sticky;left:90px;cursor:help;z-index:5}}
th.r:hover{{background:#1b2447}}
th.r span{{color:#8a93b8;margin-left:6px;font-weight:normal}}
td.cap-cell{{position:sticky;left:0;width:80px;min-width:80px;max-width:80px;background:#0d1329;border:1px solid #1a2140;padding:0 6px;text-align:center;cursor:help;z-index:6}}
td.cap-cell:hover{{background:#161f42}}
.cap-badge{{display:inline-flex;align-items:center;justify-content:center;gap:4px;padding:2px 6px;border-radius:10px;font-size:10px;font-weight:700;white-space:nowrap}}
.cap-count{{font-size:11px}}
.cap-lbl{{opacity:0.75;font-size:9.5px}}
th.cap-head{{position:sticky;left:0;top:0;width:80px;background:#0b1020;z-index:20;font-size:11px;color:#a5b2e0;text-align:center;padding:8px 4px;vertical-align:bottom;border-bottom:2px solid #2a3566}}
th.uc-head{{position:sticky;left:90px;top:0;background:#0b1020;z-index:19;font-size:11px;color:#a5b2e0;text-align:left;padding:8px 8px;vertical-align:bottom;border-bottom:2px solid #2a3566}}
th.c{{height:96px;vertical-align:bottom;position:sticky;top:0;background:#0b1020;cursor:help;z-index:4;border-bottom:2px solid #2a3566}}
th.c:hover{{background:#151d3b}}
th.c div{{writing-mode:vertical-rl;transform:rotate(180deg);white-space:nowrap;padding:4px 0}}
.view-panel{{display:none}}
.view-panel.active{{display:block}}
/* E2E Table */
.e2e-table{{width:calc(100% - 48px);border-collapse:collapse;margin:0 24px 24px;font-size:12px}}
.e2e-table th{{background:#10162e;padding:10px 14px;text-align:left;color:#a5b2e0;border-bottom:2px solid #2a3566;position:sticky;top:0;z-index:10}}
.e2e-table td{{height:auto;padding:8px 12px;border:1px solid #1a2140;background:#10162e;vertical-align:top;width:auto}}
.e2e-desc{{color:#8a93b8;font-size:11px;margin-top:3px;line-height:1.35}}
.e2e-row:hover td{{background:#172042}}
.links-bar{{margin:0 24px 10px;display:flex;gap:16px;font-size:13px}}
.links-bar a{{color:#4cc9f0;text-decoration:none;font-weight:600}}
.links-bar a:hover{{text-decoration:underline}}
</style></head><body>
<h1>NASA Moon to Mars Architecture Traceability Matrix</h1>
<div class="sub">
  Multi-tier traceability across Capabilities (NASA 'Functions'), Use Cases, and Objectives.
  Hover cells or headers for definitions and mappings.
</div>

<div class="links-bar">
  <span>Switch to: <a href="dependency_graph.html">📊 Interactive 3-Column Dependency Graph →</a></span>
</div>

<div class="stats-bar">
  <div class="stat-card"><span class="stat-val">{len(caps)}</span><span class="stat-lbl">Capabilities (SoS/Campaign)</span></div>
  <div class="stat-card"><span class="stat-val">{len(ucs)}</span><span class="stat-lbl">Use Cases</span></div>
  <div class="stat-card"><span class="stat-val">{len(objs)}</span><span class="stat-lbl">Objectives</span></div>
  <div class="stat-card"><span class="stat-val">{total_cap_uc_deps}</span><span class="stat-lbl">CAP → UC Links</span></div>
  <div class="stat-card"><span class="stat-val">{total_uc_obj_deps}</span><span class="stat-lbl">UC → OBJ Links</span></div>
  <div class="stat-card"><span class="stat-val">{total_cap_uc_deps + total_uc_obj_deps}</span><span class="stat-lbl">Total Direct Dependencies</span></div>
  <div class="stat-card"><span class="stat-lbl">Uncovered Objectives:</span> <span style="color:#ef476f;font-weight:600">{', '.join(uncovered_objs) or 'None'}</span></div>
</div>

<div class="controls">
  <input id="matrixSearch" placeholder="Search ID or description (e.g. FN-A-101, UC-T, sample)...">
  <div class="tab-btns">
    <button class="tab-btn active" onclick="switchView('v-uc-obj', this)">Use Cases × Objectives (with Capabilities Column)</button>
    <button class="tab-btn" onclick="switchView('v-cap-uc', this)">Capabilities × Use Cases Matrix</button>
    <button class="tab-btn" onclick="switchView('v-e2e', this)">End-to-End Traceability (CAP → UC → OBJ)</button>
  </div>
</div>

<!-- View 1: Use Cases x Objectives with Capabilities Column -->
<div id="v-uc-obj" class="view-panel active">
  <table>
    <thead>
      <tr>
        <th class="cap-head">Capabilities</th>
        <th class="uc-head">Use Case</th>
        {''.join(head_objs)}
      </tr>
    </thead>
    <tbody id="ucObjBody">
      {''.join(rows_uc_obj)}
    </tbody>
  </table>
</div>

<!-- View 2: Capabilities x Use Cases Matrix -->
<div id="v-cap-uc" class="view-panel">
  <table>
    <thead>
      <tr>
        <th style="position:sticky;left:0;top:0;background:#0b1020;z-index:20;padding:8px;border-bottom:2px solid #2a3566">Capability</th>
        {''.join(head_ucs)}
      </tr>
    </thead>
    <tbody id="capUcBody">
      {''.join(rows_cap_uc)}
    </tbody>
  </table>
</div>

<!-- View 3: End-to-End Traceability Explorer -->
<div id="v-e2e" class="view-panel">
  <table class="e2e-table">
    <thead>
      <tr>
        <th style="width:33%">Capability (FN ID)</th>
        <th style="width:33%">Use Case (UC ID)</th>
        <th style="width:34%">Objective (OBJ ID)</th>
      </tr>
    </thead>
    <tbody id="e2eBody">
      {''.join(e2e_rows)}
    </tbody>
  </table>
</div>

<script>
function switchView(id, btn){{
  document.querySelectorAll('.view-panel').forEach(p=>p.classList.remove('active'));
  document.querySelectorAll('.tab-btn').forEach(b=>b.classList.remove('active'));
  document.getElementById(id).classList.add('active');
  if(btn) btn.classList.add('active');
}}

document.getElementById('matrixSearch').oninput = function(e){{
  const q = e.target.value.toLowerCase();
  
  // View 1 filter
  document.querySelectorAll('#ucObjBody tr').forEach(tr=>{{
    const text = tr.innerText.toLowerCase() + ' ' + (tr.getAttribute('data-caps') || '');
    tr.style.display = (!q || text.includes(q)) ? '' : 'none';
  }});
  
  // View 2 filter
  document.querySelectorAll('#capUcBody tr').forEach(tr=>{{
    const text = tr.innerText.toLowerCase();
    tr.style.display = (!q || text.includes(q)) ? '' : 'none';
  }});
  
  // View 3 filter
  document.querySelectorAll('#e2eBody tr').forEach(tr=>{{
    const text = tr.innerText.toLowerCase();
    tr.style.display = (!q || text.includes(q)) ? '' : 'none';
  }});
}};
</script>
</body></html>"""


def graph_html(caps, ucs, objs, deps, docs):
    ccc = colors(item_cat(c) for c in caps)
    ucc = colors(item_cat(u) for u in ucs)
    occ = colors(item_cat(o) for o in objs)

    data = {
        "caps": [{"id": c, "color": ccc[item_cat(c)], "doc": docs.get(c, "")} for c in sorted(caps)],
        "ucs": [{"id": u, "color": ucc[item_cat(u)], "doc": docs.get(u, "")} for u in sorted(ucs)],
        "objs": [{"id": o, "color": occ[item_cat(o)], "doc": docs.get(o, "")} for o in sorted(objs)],
        "edges": deps,
    }

    return f"""<!doctype html><html><head><meta charset="utf-8"><title>Moon to Mars Dependency Graph</title>
<style>{STYLE}
canvas{{display:block}}
#info{{position:fixed;right:24px;top:24px;background:#10162eee;backdrop-filter:blur(10px);
padding:16px 18px;border-radius:10px;width:380px;max-height:82vh;overflow-y:auto;
font-size:13px;display:none;border:1px solid #3b487e;box-shadow:0 12px 36px rgba(0,0,0,0.6);line-height:1.45;z-index:100}}
#info .tag{{display:inline-block;padding:3px 9px;border-radius:4px;font-weight:700;font-size:11px;margin-bottom:8px;text-transform:uppercase;letter-spacing:0.5px}}
#info .title{{font-size:17px;font-weight:700;color:#fff;margin-bottom:6px}}
#info .doc{{color:#cdd5f5;background:#0d1226;border-left:3px solid #4cc9f0;padding:8px 10px;border-radius:4px;margin:8px 0;font-size:12px;line-height:1.42}}
#info .links-header{{font-weight:600;color:#a5b2e0;margin-top:12px;margin-bottom:4px;font-size:11.5px;text-transform:uppercase;letter-spacing:0.5px}}
#info .links-list{{display:flex;flex-wrap:wrap;gap:4px;max-height:140px;overflow-y:auto;padding-right:4px}}
#info .link-chip{{background:#1c254b;padding:3px 7px;border-radius:4px;font-size:11px;color:#9ec2ff;border:1px solid #2e3c75}}
.col-labels{{position:sticky;top:0;background:#0b1020f0;backdrop-filter:blur(6px);position:sticky;top:0;height:38px;border-bottom:1px solid #1a2140;font-size:12px;font-weight:700;color:#8a93b8;text-transform:uppercase;letter-spacing:0.8px;z-index:20}}
.col-header{{position:absolute;top:9px;display:flex;align-items:center;gap:6px}}
.col-pill{{padding:2px 8px;border-radius:12px;font-size:11px;background:#161f42;color:#4cc9f0}}
.links-bar{{margin:0 24px 8px;display:flex;gap:16px;font-size:13px}}
.links-bar a{{color:#4cc9f0;text-decoration:none;font-weight:600}}
.links-bar a:hover{{text-decoration:underline}}
</style></head><body>
<h1>NASA Moon to Mars 3-Tier Dependency Graph</h1>
<div class="sub">
  Interactive tripartite dependency graph across Capabilities (NASA 'Functions'), Use Cases, and Objectives.
  Hover any node or label to trace upstream and downstream paths.
</div>

<div class="links-bar">
  <span>Switch to: <a href="traceability_matrix.html">📋 Traceability Matrix with Capabilities Column →</a></span>
</div>

<div class="controls">
  <input id="q" placeholder="Filter nodes (e.g. FN-A-101, UC-T, sample, rover)...">
</div>

<div class="col-labels" id="colLabels">
  <div class="col-header" id="hdr-cap"><span>Capabilities</span> <span class="col-pill">{len(caps)}</span></div>
  <div class="col-header" id="hdr-uc"><span>Use Cases</span> <span class="col-pill">{len(ucs)}</span></div>
  <div class="col-header" id="hdr-obj"><span>Objectives</span> <span class="col-pill">{len(objs)}</span></div>
</div>

<div id="info"></div>
<canvas id="c"></canvas>

<script>
const D = {json.dumps(data)};
const c = document.getElementById('c'), x = c.getContext('2d'), info = document.getElementById('info');
const maxLen = Math.max(D.caps.length, D.ucs.length, D.objs.length);
const H = maxLen * 12 + 80;
c.width = Math.max(window.innerWidth, 1300);
c.height = H;

const X_CAP = 260;
const X_UC = Math.round(c.width * 0.5);
const X_OBJ = c.width - 260;

// Accurately align sticky column headers with column coordinates
const hCap = document.getElementById('hdr-cap');
hCap.style.left = X_CAP + 'px';
hCap.style.transform = 'translateX(-100%)';
hCap.style.paddingRight = '14px';

const hUc = document.getElementById('hdr-uc');
hUc.style.left = X_UC + 'px';
hUc.style.paddingLeft = '8px';

const hObj = document.getElementById('hdr-obj');
hObj.style.left = X_OBJ + 'px';
hObj.style.paddingLeft = '10px';

const nodeMap = {{}};
D.caps.forEach((n, i) => {{
  n.x = X_CAP;
  n.y = 40 + i * (H - 80) / D.caps.length;
  n.type = 'Capability';
  nodeMap[n.id] = n;
}});
D.ucs.forEach((n, i) => {{
  n.x = X_UC;
  n.y = 40 + i * (H - 80) / D.ucs.length;
  n.type = 'Use Case';
  nodeMap[n.id] = n;
}});
D.objs.forEach((n, i) => {{
  n.x = X_OBJ;
  n.y = 40 + i * (H - 80) / D.objs.length;
  n.type = 'Objective';
  nodeMap[n.id] = n;
}});

// Build graph maps for fast traversal
const outEdges = {{}}, inEdges = {{}};
D.edges.forEach(([a, b]) => {{
  if (!outEdges[a]) outEdges[a] = [];
  if (!inEdges[b]) inEdges[b] = [];
  outEdges[a].push(b);
  inEdges[b].push(a);
}});

let hot = null, q = '';

function getConnected(id) {{
  const activeNodes = new Set([id]);
  const activeEdges = new Set();
  const n = nodeMap[id];
  if (!n) return {{ activeNodes, activeEdges, caps: [], ucs: [], objs: [] }};

  if (n.type === 'Capability') {{
    const directUcs = outEdges[id] || [];
    directUcs.forEach(u => {{
      activeNodes.add(u);
      activeEdges.add(id + '->' + u);
      const downstreamObjs = outEdges[u] || [];
      downstreamObjs.forEach(o => {{
        activeNodes.add(o);
        activeEdges.add(u + '->' + o);
      }});
    }});
  }} else if (n.type === 'Use Case') {{
    const upstreamCaps = inEdges[id] || [];
    upstreamCaps.forEach(c => {{
      activeNodes.add(c);
      activeEdges.add(c + '->' + id);
    }});
    const downstreamObjs = outEdges[id] || [];
    downstreamObjs.forEach(o => {{
      activeNodes.add(o);
      activeEdges.add(id + '->' + o);
    }});
  }} else if (n.type === 'Objective') {{
    const directUcs = inEdges[id] || [];
    directUcs.forEach(u => {{
      activeNodes.add(u);
      activeEdges.add(u + '->' + id);
      const upstreamCaps = inEdges[u] || [];
      upstreamCaps.forEach(c => {{
        activeNodes.add(c);
        activeEdges.add(c + '->' + u);
      }});
    }});
  }}

  const caps = [...activeNodes].filter(k => nodeMap[k] && nodeMap[k].type === 'Capability' && k !== id);
  const ucs = [...activeNodes].filter(k => nodeMap[k] && nodeMap[k].type === 'Use Case' && k !== id);
  const objs = [...activeNodes].filter(k => nodeMap[k] && nodeMap[k].type === 'Objective' && k !== id);
  return {{ activeNodes, activeEdges, caps, ucs, objs }};
}}

function draw() {{
  x.clearRect(0, 0, c.width, c.height);
  x.font = '10px Inter, Segoe UI, sans-serif';

  let conn = null;
  if (hot) {{
    conn = getConnected(hot);
  }}

  // Draw Edges
  D.edges.forEach(([a, b]) => {{
    const A = nodeMap[a], B = nodeMap[b];
    if (!A || !B) return;
    const key = a + '->' + b;
    const isHotEdge = conn && conn.activeEdges.has(key);

    if (hot && !isHotEdge) {{
      x.strokeStyle = 'rgba(100, 120, 180, 0.035)';
      x.lineWidth = 0.5;
    }} else if (isHotEdge) {{
      x.strokeStyle = A.color;
      x.lineWidth = 2.2;
    }} else {{
      x.strokeStyle = 'rgba(110, 130, 200, 0.12)';
      x.lineWidth = 0.6;
    }}

    x.beginPath();
    x.moveTo(A.x, A.y);
    const midX = (A.x + B.x) / 2;
    x.bezierCurveTo(midX, A.y, midX, B.y, B.x, B.y);
    x.stroke();
  }});

  // Draw Nodes
  [...D.caps, ...D.ucs, ...D.objs].forEach(n => {{
    const isMatch = q && (n.id.toLowerCase().includes(q) || n.doc.toLowerCase().includes(q));
    const isHot = hot === n.id;
    const isConn = conn && conn.activeNodes.has(n.id);
    const dim = (hot && !isConn && !isHot) || (q && !isMatch);

    x.globalAlpha = dim ? 0.15 : 1;
    x.fillStyle = n.color;

    // Node Dot
    const radius = (isHot || isMatch) ? 5.5 : (isConn ? 4.5 : 3.2);
    x.beginPath();
    x.arc(n.x, n.y, radius, 0, Math.PI * 2);
    x.fill();

    // Node Text
    x.fillStyle = (isHot || isMatch) ? '#ffffff' : (isConn ? '#ffffff' : '#b2beea');
    x.font = (isHot || isMatch || isConn) ? 'bold 10.5px Inter, Segoe UI' : '9.5px Inter, Segoe UI';

    if (n.type === 'Capability') {{
      x.textAlign = 'right';
      x.fillText(n.id, n.x - 10, n.y + 3.5);
    }} else if (n.type === 'Use Case') {{
      x.textAlign = 'left';
      x.fillText(n.id, n.x + 8, n.y + 3.5);
    }} else {{
      x.textAlign = 'left';
      x.fillText(n.id, n.x + 10, n.y + 3.5);
    }}

    x.globalAlpha = 1;
  }});
}}

c.onmousemove = e => {{
  const r = c.getBoundingClientRect();
  const mx = e.clientX - r.left, my = e.clientY - r.top;
  let best = null, bd = 200;

  [...D.caps, ...D.ucs, ...D.objs].forEach(n => {{
    let labelX = n.x;
    if (n.type === 'Capability') labelX = n.x - 40;
    else if (n.type === 'Use Case') labelX = n.x + 40;
    else labelX = n.x + 40;

    const dNode = (n.x - mx) ** 2 + (n.y - my) ** 2;
    const dLabel = (labelX - mx) ** 2 + (n.y - my) ** 2;
    const d = Math.min(dNode, dLabel);
    if (d < bd) {{
      bd = d;
      best = n.id;
    }}
  }});

  if (best !== hot) {{
    hot = best;
    draw();
    if (hot) {{
      const node = nodeMap[hot];
      const conn = getConnected(hot);
      info.style.display = 'block';

      let sectionsHtml = '';
      if (node.type === 'Capability') {{
        sectionsHtml = `
          <div class="links-header">Direct Use Cases (${{conn.ucs.length}})</div>
          <div class="links-list">${{conn.ucs.map(u => '<span class="link-chip">' + u + '</span>').join('') || '<i>None</i>'}}</div>
          <div class="links-header">Downstream Objectives (${{conn.objs.length}})</div>
          <div class="links-list">${{conn.objs.map(o => '<span class="link-chip">' + o + '</span>').join('') || '<i>None</i>'}}</div>
        `;
      }} else if (node.type === 'Use Case') {{
        sectionsHtml = `
          <div class="links-header">Allocated Capabilities (${{conn.caps.length}})</div>
          <div class="links-list">${{conn.caps.map(c => '<span class="link-chip">' + c + '</span>').join('') || '<i>None</i>'}}</div>
          <div class="links-header">Target Objectives (${{conn.objs.length}})</div>
          <div class="links-list">${{conn.objs.map(o => '<span class="link-chip">' + o + '</span>').join('') || '<i>None</i>'}}</div>
        `;
      }} else {{
        sectionsHtml = `
          <div class="links-header">Connected Use Cases (${{conn.ucs.length}})</div>
          <div class="links-list">${{conn.ucs.map(u => '<span class="link-chip">' + u + '</span>').join('') || '<i>None</i>'}}</div>
          <div class="links-header">Upstream Capabilities (${{conn.caps.length}})</div>
          <div class="links-list">${{conn.caps.map(c => '<span class="link-chip">' + c + '</span>').join('') || '<i>None</i>'}}</div>
        `;
      }}

      info.innerHTML = `
        <div class="tag" style="background:${{node.color}}22;color:${{node.color}};border:1px solid ${{node.color}}55">${{node.type}}</div>
        <div class="title">${{node.id}}</div>
        <div class="doc">${{node.doc || '<i>No description available</i>'}}</div>
        ${{sectionsHtml}}
      `;
    }} else {{
      info.style.display = 'none';
    }}
  }}
}};

document.getElementById('q').oninput = e => {{
  q = e.target.value.toLowerCase();
  draw();
}};

window.onresize = () => {{
  c.width = Math.max(window.innerWidth, 1300);
  draw();
}};

draw();
</script></body></html>"""


def main():
    capabilities, use_cases, objectives, deps, docs = parse()
    OUT.mkdir(parents=True, exist_ok=True)
    
    matrix_path = OUT / "traceability_matrix.html"
    graph_path = OUT / "dependency_graph.html"
    
    matrix_path.write_text(matrix_html(capabilities, use_cases, objectives, deps, docs), encoding="utf-8")
    graph_path.write_text(graph_html(capabilities, use_cases, objectives, deps, docs), encoding="utf-8")
    
    # Calculate statistics
    cap_to_uc_cnt = sum(1 for s, t in deps if s in capabilities and t in use_cases)
    uc_to_obj_cnt = sum(1 for s, t in deps if s in use_cases and t in objectives)
    
    print("================ VISUALIZATION GENERATOR ================")
    print(f"Total Capabilities:                 {len(capabilities)}")
    print(f"Total Use Cases:                    {len(use_cases)}")
    print(f"Total Objectives:                   {len(objectives)}")
    print(f"Capability -> Use Case Dependencies:{cap_to_uc_cnt}")
    print(f"Use Case -> Objective Dependencies: {uc_to_obj_cnt}")
    print(f"Total Direct Dependencies:          {len(deps)}")
    print(f"Wrote Traceability Matrix:          {matrix_path}")
    print(f"Wrote Dependency Graph:             {graph_path}")
    print("=========================================================")


if __name__ == "__main__":
    main()
