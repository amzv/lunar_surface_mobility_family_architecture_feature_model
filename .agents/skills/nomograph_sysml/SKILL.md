---
name: Nomograph SysML Knowledge Graph Parsing
description: Establishes Nomograph (sysml CLI) as the primary tool to parse, index, and query SysML v2 models via its knowledge graph representation, strictly avoiding regex on .sysml files.
---

# Nomograph SysML Knowledge Graph Parsing Protocol

Whenever you need to inspect, query, trace, or generate reports from SysML v2 (`.sysml`) files in this repository, you **MUST NEVER** rely on regular expressions or manual line-by-line text parsing. Instead, use the **Nomograph SysML CLI** (`sysml.exe`) and its knowledge graph index.

## 1. Why Nomograph?
- **Tree-sitter AST**: Parses full SysML v2 syntax including definitions, usages, attributes, ports, loops, actions, and connections.
- **Relational Knowledge Graph**: Automatically resolves and types relationships:
  - `TypedBy`: Element typing (e.g., `requirement 'AS-01' : MoonToMarsObjectives::'AS-01'`)
  - `Specialize`: Inheritance and specialization (`:>` syntax)
  - `Redefine`: Element redefinition and overrides (`:>>` syntax)
  - `Bind`: Attribute assignments and constant bindings (`attribute :>> mode = OperationModeKind::crewed`)
  - `Member`: Package and element hierarchy
- **Docstrings & Spans**: Preserves all model docstrings (`doc /* ... */`) and line spans for every AST element.

---

## 2. Nomograph CLI Commands

| Task | Command | Notes |
| :--- | :--- | :--- |
| **Index Entire Repo** | `sysml index . --output .nomograph/index.json --quiet` | Fast; indexes all `.sysml` files in seconds. |
| **Index Specific Files** | `sysml index <file1> <file2> --output <path> --quiet` | Scoped index for specific sub-models. |
| **Inspect Element** | `sysml inspect <QualifiedName>` | Shows full element detail, members, and relationships. |
| **Trace Relationships** | `sysml trace <QualifiedName>` | Traces relationship chains (specialization/typing). |
| **Structural Check** | `sysml check` | Identifies broken references or orphaned elements. |
| **Ad-Hoc Query** | `sysml query --kind <kind>` | Query elements by AST kind (e.g. `use_case_definition`). |

---

## 3. Reading and Querying the Knowledge Graph in Python

When writing validation scripts, reporting tools, or trace visualizers:

```python
import json
import subprocess
from collections import defaultdict
from pathlib import Path

# 1. Ensure index is refreshed
def get_model_graph(repo_root: Path, index_path: Path = None) -> dict:
    if index_path is None:
        index_path = repo_root / ".nomograph" / "index.json"
    subprocess.run(["sysml", "index", ".", "--output", str(index_path), "--quiet"], cwd=repo_root, check=True)
    with open(index_path, "r", encoding="utf-8") as f:
        return json.load(f)

# 2. Key Graph Structures
# data["elements"] -> list of dicts:
#   - qualified_name: "SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration"
#   - kind: "variant_usage", "requirement_definition", "part_usage", etc.
#   - doc: docstring text or None
#   - members: list of child qualified names
#   - span: {"start_line": int, "end_line": int, ...}

# data["relationships"] -> list of dicts:
#   - source: "SubArchitectureOps::...::ScienceCharacterization"
#   - target: "SubArchitecturePurpose.MobilitySubArchitecture.AS-01 LM"
#   - kind: "Specialize" | "TypedBy" | "Redefine" | "Bind" | "Member" | "Dependency"
```

---

## 4. Resolving Inheritance & Redefinitions
To determine all items active within a variant or specialized definition:
1. Find the base definition via `r["kind"] == "TypedBy"` on the variant.
2. Collect inherited base items from the base definition's members where `r["kind"] == "Specialize"`.
3. Check for variant overrides where `r["kind"] == "Redefine"` matching the member name.
4. Collect direct allocations on the variant where `r["kind"] == "Specialize"`.

---

## 5. References & Tool Citation
- **Tool Name**: Nomograph SysML (`sysml` CLI & MCP server)
- **Developer**: Nomograph Labs
- **Official Repository**: [https://gitlab.com/nomograph/sysml](https://gitlab.com/nomograph/sysml)
- **Description**: SysML v2 CLI and MCP server providing composable tools for AI and engineers to query, validate, index, and render engineering models using tree-sitter AST parsing and relational knowledge graphs.
- **Citation**:
  ```text
  Nomograph Labs. (2024). SysML v2 CLI and MCP server: Composable tools for AI to query, validate, and render engineering models. GitLab. https://gitlab.com/nomograph/sysml
  ```

---

## 6. Known Limitations (nomograph-sysml 0.2.0)
Verified 2026-10-29:
- `perform action <name> : <Type>;` inside `part def` bodies is not captured in `members` or relationships in `index.json` / `sysml inspect` / `sysml parse`.
- `@FB { featureName = "..."; featureModel = "..."; }` metadata annotations are not populated in `attributes`.
- Scripts that evaluate bidirectional traceability involving `perform` or `@FB` must use a narrowly scoped, documented extractor (such as in `UTILITY/scripts/evaluate_internal_completeness.py`), reporting every extracted link with file:line for full auditability.

