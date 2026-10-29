# Internal Completeness & Bidirectional Traceability Report

- **Date (UTC)**: `2026-10-29T18:36:30.429260+00:00`
- **Git Commit**: `014135b950472dc29760dc908bf8d449f1da4c9d`
- **Parser Architecture**: Nomograph SysML 0.2.0 + Scoped Lexical Extractor (for `perform` and `@FB`)

## 1. Summary of Traceability Checks

| Check ID | Verification Rule | Passed | Total | Coverage | Status |
|:---|:---|:---:|:---:|:---:|:---:|
| **C1** | Operation → Function Traceability | 0 | 11 | 0.0% | `FAIL` |
| **C2** | Function → Operation Traceability | 0 | 1 | 0.0% | `FAIL` |
| **C3** | Function → Physical Realization | 22 | 22 | 100.0% | `PASS` |
| **C4** | Physical → Function Allocation | 22 | 23 | 95.7% | `FAIL` |
| **C5** | Element ↔ Feature Binding (@FB) | 45 | 45 | 100.0% | `PASS` |
| **C6** | Variation Point Integrity | 13 | 13 | 100.0% | `PASS` |
| **C7** | Per-Architecture Realizability | 1 | 1 | 100.0% | `PASS` |

---

## 2. Findings & Gaps

### Operational ↔ Functional Traceability Gaps (C1 & C2)
> [!WARNING]
> Composite functional architectures currently cite operational scenarios only inside documentation comments (e.g. `doc /* ... (e.g. artemisBaseExploration) */`).
> In accordance with strict auditability standards, these are not parsed as semantic model links.
> **Action Required**: Introduce formal SysML v2 `perform action` or `allocate` relationships between operational subjects/use cases and composite functional architectures.

- Missing Operation → Function Links: **11** items
- Missing Function → Operation Links: **1** items

### Physical Realization Traceability (C3 & C4)
- **Function Variants Realized**: 22 / 22
- **Physical Variants Allocating Functions**: 22 / 23

**Orphan Physical Variants (No Functional Allocation):**
- `solarTracking` (`SolarTrackingArrayAndRegenerativeFuelCell`) at `.\Product Line\Physical\physical_features.sysml:417`

### Feature Model Binding Traceability (C5)
- Variants correctly bound via `@FB`: **45** / 45