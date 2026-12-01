"""
Shared design system, CSS tokens, suite navigation bar, and dynamic theme switcher
for Surface Mobility Family Architecture interactive dashboards.

Dashboards supported:
  1. Operations Traceability Report (traceability_report.html)
  2. NASA Moon to Mars 3-Tier Dependency Graph (viz/dependency_graph.html)
  3. NASA Moon to Mars Traceability Matrix (viz/traceability_matrix.html)
"""

THEME_HEAD_SNIPPET = """
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
  <script>
    (function() {
      const savedTheme = localStorage.getItem('smfa-theme');
      if (savedTheme === 'light' || (!savedTheme && window.matchMedia && window.matchMedia('(prefers-color-scheme: light)').matches)) {
        document.documentElement.setAttribute('data-theme', 'light');
      } else {
        document.documentElement.setAttribute('data-theme', 'dark');
      }
      const savedPaper = localStorage.getItem('smfa-paper-mode');
      if (savedPaper !== 'screen') {
        document.documentElement.setAttribute('data-paper', 'a4');
      } else {
        document.documentElement.setAttribute('data-paper', 'screen');
      }
    })();
  </script>
"""

THEME_CSS = """
/* ==========================================================================
   Surface Mobility Architecture — Unified Design System & Tokens
   ========================================================================== */

:root {
  --font-sans: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  --font-mono: 'JetBrains Mono', Consolas, Monaco, monospace;

  /* Theme Tokens: Default NASA Deep Space Dark */
  --bg-primary: #0a0e1a;
  --bg-surface: #10162a;
  --bg-surface-elevated: #161f3a;
  --bg-surface-hover: #1c2748;
  --bg-active: #24335c;
  --border-subtle: #1e2a4a;
  --border-active: #2f4374;
  --border-highlight: #38bdf8;
  
  --text-primary: #e6edf8;
  --text-secondary: #94a3b8;
  --text-tertiary: #64748b;
  --text-inverse: #0a0e1a;
  
  --accent-cyan: #38bdf8;
  --accent-cyan-subtle: rgba(56, 189, 248, 0.14);
  --accent-purple: #c084fc;
  --accent-purple-subtle: rgba(192, 132, 252, 0.14);
  --accent-emerald: #34d399;
  --accent-emerald-subtle: rgba(52, 211, 153, 0.14);
  --accent-amber: #fbbf24;
  --accent-amber-subtle: rgba(251, 191, 36, 0.14);
  --accent-rose: #f87171;
  --accent-rose-subtle: rgba(248, 113, 113, 0.14);
  --accent-blue: #60a5fa;
  --accent-blue-subtle: rgba(96, 165, 250, 0.14);

  --radius-sm: 6px;
  --radius-md: 10px;
  --radius-lg: 14px;
  --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.4);
  --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.5);
  --shadow-lg: 0 12px 28px rgba(0, 0, 0, 0.65);

  --header-bg: linear-gradient(180deg, #131b34 0%, #0d1222 100%);
  --nav-bar-bg: #0b1022;
  --nav-bar-border: #1c2646;
  --nav-tab-active-bg: #1c274c;
  --nav-tab-active-color: #ffffff;
  
  --table-bg: #10162e;
  --table-border: #1a2140;
  --table-header-bg: #0b1020;
  --table-header-text: #a5b2e0;
  --table-row-hover: #172042;
  --matrix-cell-empty: #0e142b;
  --matrix-cell-border: #182042;
  --matrix-active-gradient: linear-gradient(135deg, #38bdf8, #ec4899);
  
  --input-bg: #10162e;
  --input-border: #2a3566;
  --input-focus: #38bdf8;
  --tab-bg: #10162e;
  --tab-btn-active: #1d274e;
  --tooltip-bg: #121933;
  --canvas-bg: #0a0e1a;
  
  --graph-node-text-dim: #b2beea;
  --graph-node-text-hot: #ffffff;
  --graph-edge-idle: rgba(110, 130, 200, 0.14);
  --graph-edge-dim: rgba(100, 120, 180, 0.035);
}

[data-theme="light"] {
  /* Theme Tokens: Clean Technical Paper Light Mode */
  --bg-primary: #f8fafc;
  --bg-surface: #ffffff;
  --bg-surface-elevated: #f1f5f9;
  --bg-surface-hover: #e2e8f0;
  --bg-active: #e2e8f0;
  --border-subtle: #cbd5e1;
  --border-active: #94a3b8;
  --border-highlight: #0284c7;

  --text-primary: #0f172a;
  --text-secondary: #475569;
  --text-tertiary: #64748b;
  --text-inverse: #ffffff;

  --accent-cyan: #0284c7;
  --accent-cyan-subtle: rgba(2, 132, 199, 0.12);
  --accent-purple: #9333ea;
  --accent-purple-subtle: rgba(147, 51, 234, 0.12);
  --accent-emerald: #059669;
  --accent-emerald-subtle: rgba(5, 150, 105, 0.12);
  --accent-amber: #d97706;
  --accent-amber-subtle: rgba(217, 119, 6, 0.12);
  --accent-rose: #e11d48;
  --accent-rose-subtle: rgba(225, 29, 72, 0.12);
  --accent-blue: #2563eb;
  --accent-blue-subtle: rgba(37, 99, 235, 0.12);

  --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.06);
  --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.08);
  --shadow-lg: 0 12px 28px rgba(0, 0, 0, 0.12);

  --header-bg: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
  --nav-bar-bg: #ffffff;
  --nav-bar-border: #cbd5e1;
  --nav-tab-active-bg: #0f172a;
  --nav-tab-active-color: #ffffff;

  --table-bg: #ffffff;
  --table-border: #e2e8f0;
  --table-header-bg: #f1f5f9;
  --table-header-text: #1e293b;
  --table-row-hover: #f8fafc;
  --matrix-cell-empty: #f8fafc;
  --matrix-cell-border: #e2e8f0;
  --matrix-active-gradient: linear-gradient(135deg, #0284c7, #db2777);

  --input-bg: #ffffff;
  --input-border: #cbd5e1;
  --input-focus: #0284c7;
  --tab-bg: #f1f5f9;
  --tab-btn-active: #ffffff;
  --tooltip-bg: #ffffff;
  --canvas-bg: #f8fafc;

  --graph-node-text-dim: #475569;
  --graph-node-text-hot: #0f172a;
  --graph-edge-idle: rgba(71, 85, 105, 0.18);
  --graph-edge-dim: rgba(71, 85, 105, 0.04);
}

/* Base resets & typography */
* { box-sizing: border-box; }
body {
  margin: 0;
  background: var(--bg-primary);
  color: var(--text-primary);
  font-family: var(--font-sans);
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
  transition: background-color 0.25s ease, color 0.25s ease;
}

/* ==========================================================================
   Suite Top Navigation Bar
   ========================================================================== */
.smfa-suite-nav {
  background: var(--nav-bar-bg);
  border-bottom: 1px solid var(--nav-bar-border);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 24px;
  position: sticky;
  top: 0;
  z-index: 999;
  backdrop-filter: blur(12px);
  box-shadow: var(--shadow-sm);
  transition: all 0.25s ease;
}

.smfa-brand {
  display: flex;
  align-items: center;
  gap: 10px;
  text-decoration: none;
  color: var(--text-primary);
}

.smfa-brand-logo {
  padding: 0 9px;
  height: 28px;
  border-radius: 6px;
  background: linear-gradient(135deg, #0284c7 0%, #38bdf8 45%, #9333ea 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  font-weight: 800;
  font-size: 12px;
  letter-spacing: 0.8px;
  box-shadow: 0 2px 8px rgba(56, 189, 248, 0.35);
}

.smfa-brand-title {
  font-weight: 800;
  font-size: 14px;
  letter-spacing: 0.2px;
  display: flex;
  flex-direction: column;
  line-height: 1.2;
}

.smfa-brand-title span {
  color: var(--text-secondary);
  font-weight: 400;
  font-size: 11px;
  letter-spacing: normal;
}

/* Phase Grouped Tabs */
.smfa-suite-groups {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

.smfa-nav-group {
  display: flex;
  align-items: center;
  gap: 8px;
  background: var(--bg-surface-elevated);
  padding: 3px 6px 3px 10px;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-subtle);
  box-shadow: var(--shadow-sm);
}

.smfa-group-label {
  font-size: 10px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 0.6px;
  color: var(--accent-cyan);
  white-space: nowrap;
}

.smfa-nav-group:nth-child(3) .smfa-group-label {
  color: var(--accent-purple);
}

.smfa-group-tabs {
  display: flex;
  align-items: center;
  gap: 4px;
}

.smfa-tab-link {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 5px 12px;
  border-radius: var(--radius-sm);
  font-size: 11.5px;
  font-weight: 600;
  text-decoration: none;
  color: var(--text-secondary);
  transition: all 0.2s ease;
  white-space: nowrap;
}

.smfa-tab-link:hover {
  color: var(--text-primary);
  background: var(--bg-surface-hover);
}

.smfa-tab-link.active {
  background: var(--nav-tab-active-bg);
  color: var(--nav-tab-active-color);
  box-shadow: var(--shadow-sm);
}

.smfa-group-divider {
  width: 1px;
  height: 22px;
  background: var(--border-subtle);
}

.smfa-nav-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.smfa-theme-btn {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  background: var(--bg-surface-elevated);
  border: 1px solid var(--border-subtle);
  color: var(--text-primary);
  padding: 6px 12px;
  border-radius: var(--radius-md);
  font-size: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
  user-select: none;
}

.smfa-theme-btn:hover {
  background: var(--bg-surface-hover);
  border-color: var(--border-active);
}

.smfa-badge-link {
  font-size: 11px;
  font-weight: 600;
  padding: 4px 10px;
  border-radius: 9999px;
  background: var(--accent-cyan-subtle);
  color: var(--accent-cyan);
  border: 1px solid var(--border-subtle);
  text-decoration: none;
  transition: all 0.2s ease;
}

.smfa-badge-link:hover {
  background: var(--accent-cyan);
  color: var(--text-inverse);
}

/* A4 Side-by-Side Paper Screenshot Mode */
[data-paper="a4"] .smfa-suite-nav {
  position: static;
  padding: 10px 20px;
}
[data-paper="a4"] .smfa-brand-title {
  font-size: 16px;
}
[data-paper="a4"] .smfa-brand-title span {
  font-size: 12.5px;
}
[data-paper="a4"] .smfa-group-label {
  font-size: 11.5px;
}
[data-paper="a4"] .smfa-tab-link {
  font-size: 13.5px;
  padding: 6px 14px;
}
[data-paper="a4"] .smfa-theme-btn {
  font-size: 13.5px;
  padding: 7px 13px;
}
[data-paper="a4"] .smfa-badge-link {
  font-size: 12.5px;
}
"""

THEME_TOGGLE_JS = """
<script>
  function toggleTheme() {
    const root = document.documentElement;
    const current = root.getAttribute('data-theme') || 'dark';
    const next = current === 'dark' ? 'light' : 'dark';
    root.setAttribute('data-theme', next);
    localStorage.setItem('smfa-theme', next);
    updateThemeButtonText(next);
    if (typeof window.onThemeChanged === 'function') {
      window.onThemeChanged(next);
    }
  }

  function updateThemeButtonText(theme) {
    const btn = document.getElementById('smfaThemeBtn');
    if (!btn) return;
    if (theme === 'light') {
      btn.innerHTML = '<span>🌙 Dark Mode</span>';
      btn.setAttribute('title', 'Switch to NASA Deep Space Dark Mode');
    } else {
      btn.innerHTML = '<span>☀️ Light Mode</span>';
      btn.setAttribute('title', 'Switch to Clean Technical Light Mode');
    }
  }

  function togglePaperMode() {
    const root = document.documentElement;
    const current = root.getAttribute('data-paper') || 'a4';
    const next = current === 'a4' ? 'screen' : 'a4';
    root.setAttribute('data-paper', next);
    localStorage.setItem('smfa-paper-mode', next);
    updatePaperButtonText(next);
    if (typeof window.onPaperModeChanged === 'function') {
      window.onPaperModeChanged(next);
    }
  }

  function updatePaperButtonText(mode) {
    const btn = document.getElementById('smfaPaperBtn');
    if (!btn) return;
    if (mode === 'a4') {
      btn.innerHTML = '<span>📄 A4 Paper: ON</span>';
      btn.setAttribute('title', 'A4 Side-by-Side Paper Screenshot Font Size (Click for Screen Size)');
      btn.style.borderColor = 'var(--accent-cyan)';
    } else {
      btn.innerHTML = '<span>🖥️ Screen Size</span>';
      btn.setAttribute('title', 'Standard Screen Font Size (Click for A4 Paper Screenshot Size)');
      btn.style.borderColor = 'var(--border-subtle)';
    }
  }

  document.addEventListener('DOMContentLoaded', () => {
    const current = document.documentElement.getAttribute('data-theme') || 'dark';
    updateThemeButtonText(current);
    const paper = document.documentElement.getAttribute('data-paper') || 'a4';
    updatePaperButtonText(paper);
  });
</script>
"""


def render_suite_navbar(active_page: str, relative_to_root: str = ".") -> str:
    """
    Renders the unified RACER suite navigation bar.
    active_page can be 'report', 'graph', or 'matrix'.
    relative_to_root is '.' when in UTILITY/output/, or '..' when in UTILITY/output/viz/.
    """
    if relative_to_root == ".":
        report_url = "traceability_report.html"
        graph_url = "viz/dependency_graph.html"
        matrix_url = "viz/traceability_matrix.html"
    else:
        report_url = "../traceability_report.html"
        graph_url = "dependency_graph.html"
        matrix_url = "traceability_matrix.html"

    report_active = ' active' if active_page == 'report' else ''
    graph_active = ' active' if active_page == 'graph' else ''
    matrix_active = ' active' if active_page == 'matrix' else ''

    return f"""
<nav class="smfa-suite-nav" aria-label="RACER Suite Navigation">
  <a href="{matrix_url}" class="smfa-brand">
    <div class="smfa-brand-logo">RACER</div>
    <div class="smfa-brand-title">
      RACER
      <span>Rover Architecture &amp; Commonality Engineering Resource</span>
    </div>
  </a>

  <div class="smfa-suite-groups">
    <!-- Category 1: Phase 1 — Architecture Purpose -->
    <div class="smfa-nav-group" title="Phase 1: Architecture Purpose &amp; Capabilities">
      <span class="smfa-group-label">Phase 1: Purpose</span>
      <div class="smfa-group-tabs">
        <a href="{matrix_url}" class="smfa-tab-link{matrix_active}" title="Traceability Matrix: Capabilities × Use Cases × Objectives">
          <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M3 3h18v18H3V3zm6 0v18M15 3v18M3 9h18M3 15h18"></path></svg>
          Traceability Matrix
        </a>
        <a href="{graph_url}" class="smfa-tab-link{graph_active}" title="Interactive Tripartite Dependency Dendrogram">
          <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="5" cy="6" r="3"></circle><circle cx="19" cy="6" r="3"></circle><circle cx="12" cy="18" r="3"></circle><path d="M5 9v3a3 3 0 003 3h4m7-6v3a3 3 0 01-3 3h-4"></path></svg>
          Dendrogram Graph
        </a>
      </div>
    </div>

    <div class="smfa-group-divider"></div>

    <!-- Category 2: Phase 2 — Operational Architecture -->
    <div class="smfa-nav-group" title="Phase 2: Operational Architecture Traceability">
      <span class="smfa-group-label">Phase 2: Operations</span>
      <div class="smfa-group-tabs">
        <a href="{report_url}" class="smfa-tab-link{report_active}" title="Operations Traceability: Variant Scenarios ↔ Purpose &amp; Capabilities">
          <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
          Operations Traceability
        </a>
      </div>
    </div>
  </div>

  <div class="smfa-nav-actions">
    <button id="smfaPaperBtn" class="smfa-theme-btn" onclick="togglePaperMode()" title="Toggle A4 Paper Screenshot Font Size">
      <span>📄 A4 Paper: ON</span>
    </button>
    <button id="smfaThemeBtn" class="smfa-theme-btn" onclick="toggleTheme()" title="Toggle Dark/Light Mode">
      <span>☀️ Light Mode</span>
    </button>
    <a href="https://gitlab.com/nomograph/sysml" target="_blank" rel="noopener noreferrer" class="smfa-badge-link" title="SysML v2 CLI &amp; Knowledge Graph by Nomograph Labs">
      Nomograph SysML ↗
    </a>
  </div>
</nav>
"""
