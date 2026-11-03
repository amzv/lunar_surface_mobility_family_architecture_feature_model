# Internal Completeness & Bidirectional Traceability Report

- **Date (UTC)**: `2026-11-01T19:34:05.828931+00:00`
- **Git Commit**: `db4b3fb09aa52cec7f10977a45cb93e790faebad`
- **Parser Architecture**: Nomograph SysML 0.2.0 + Scoped Lexical Extractor (for `perform` and `@FB`)

## 1. Summary of Traceability Checks

| Check ID | Verification Rule | Passed | Total | Coverage | Status |
|:---|:---|:---:|:---:|:---:|:---:|
| **C1** | Operation → Function Traceability | 0 | 11 | 0.0% | `FAIL` |
| **C2** | Function → Operation Traceability | 0 | 11 | 0.0% | `FAIL` |
| **C3** | Function → Physical Realization | 20 | 20 | 100.0% | `PASS` |
| **C4** | Physical → Function Allocation | 20 | 20 | 100.0% | `PASS` |
| **C5** | Element ↔ Feature Binding (@FB) | 40 | 40 | 100.0% | `PASS` |
| **C6** | Variation Point Integrity | 52 | 52 | 100.0% | `PASS` |
| **C7** | Per-Architecture Realizability | 11 | 11 | 100.0% | `PASS` |

---

## 2. Findings & Gaps

### Operational ↔ Functional Traceability Gaps (C1 & C2)
> [!WARNING]
> Composite functional architectures currently cite operational scenarios only inside documentation comments (e.g. `doc /* ... (e.g. artemisBaseExploration) */`).
> In accordance with strict auditability standards, these are not parsed as semantic model links.
> **Action Required**: Introduce formal SysML v2 `perform action` or `allocate` relationships between operational subjects/use cases and composite functional architectures.

- Missing Operation → Function Links: **0** items
- Missing Function → Operation Links: **11** items

### Physical Realization Traceability (C3 & C4)
- **Function Variants Realized**: 20 / 20
- **Physical Variants Allocating Functions**: 20 / 20

### Feature Model Binding Traceability (C5)
- Variants correctly bound via `@FB`: **40** / 40