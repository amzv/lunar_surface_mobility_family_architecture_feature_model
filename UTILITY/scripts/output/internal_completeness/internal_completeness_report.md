# Internal Completeness & Bidirectional Traceability Report

- **Date (UTC)**: `2026-10-29T18:06:50.398823+00:00`
- **Git Commit**: `78b8ea6a1c6b6383f57421e4b7bf78a4877cda33`
- **Parser Architecture**: Nomograph SysML 0.2.0 + Scoped Lexical Extractor (for `perform` and `@FB`)

## 1. Summary of Traceability Checks

| Check ID | Verification Rule | Passed | Total | Coverage | Status |
|:---|:---|:---:|:---:|:---:|:---:|
| **C1** | Operation → Function Traceability | 0 | 11 | 0.0% | `FAIL` |
| **C2** | Function → Operation Traceability | 0 | 5 | 0.0% | `FAIL` |
| **C3** | Function → Physical Realization | 22 | 22 | 100.0% | `PASS` |
| **C4** | Physical → Function Allocation | 25 | 25 | 100.0% | `PASS` |
| **C5** | Element ↔ Feature Binding (@FB) | 47 | 47 | 100.0% | `PASS` |
| **C6** | Variation Point Integrity | 62 | 62 | 100.0% | `PASS` |
| **C7** | Per-Architecture Realizability | 5 | 5 | 100.0% | `PASS` |

---

## 2. Findings & Gaps

### Operational ↔ Functional Traceability Gaps (C1 & C2)
> [!WARNING]
> Composite functional architectures currently cite operational scenarios only inside documentation comments (e.g. `doc /* ... (e.g. artemisBaseExploration) */`).
> In accordance with strict auditability standards, these are not parsed as semantic model links.
> **Action Required**: Introduce formal SysML v2 `perform action` or `allocate` relationships between operational subjects/use cases and composite functional architectures.

- Missing Operation → Function Links: **11** items
- Missing Function → Operation Links: **5** items

### Physical Realization Traceability (C3 & C4)
- **Function Variants Realized**: 22 / 22
- **Physical Variants Allocating Functions**: 25 / 25

### Feature Model Binding Traceability (C5)
- Variants correctly bound via `@FB`: **47** / 47