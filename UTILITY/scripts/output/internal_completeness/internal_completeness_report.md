# Internal Completeness & Bidirectional Traceability Report

- **Date (UTC)**: `2026-10-30T14:05:18.396270+00:00`
- **Git Commit**: `df484dbd9af3b3a6b5ffbea3de7b3b3cba3d58c3`
- **Parser Architecture**: Nomograph SysML 0.2.0 + Scoped Lexical Extractor (for `perform` and `@FB`)

## 1. Summary of Traceability Checks

| Check ID | Verification Rule | Passed | Total | Coverage | Status |
|:---|:---|:---:|:---:|:---:|:---:|
| **C1** | Operation → Function Traceability | 11 | 11 | 100.0% | `PASS` |
| **C2** | Function → Operation Traceability | 11 | 11 | 100.0% | `PASS` |
| **C3** | Function → Physical Realization | 33 | 33 | 100.0% | `PASS` |
| **C4** | Physical → Function Allocation | 30 | 30 | 100.0% | `PASS` |
| **C5** | Element ↔ Feature Binding (@FB) | 63 | 63 | 100.0% | `PASS` |
| **C6** | Variation Point Integrity | 22 | 22 | 100.0% | `PASS` |
| **C7** | Per-Architecture Realizability | 11 | 11 | 100.0% | `PASS` |

---

## 2. Findings & Gaps

### Operational ↔ Functional Traceability (C1 & C2)
- **Operation → Function (C1)**: 100.0% (11/11 scenarios traced via formal SysML v2 dependencies)
- **Function → Operation (C2)**: 100.0% (11/11 architectures traced via formal SysML v2 dependencies)

### Physical Realization Traceability (C3 & C4)
- **Function Variants Realized**: 33 / 33
- **Physical Variants Allocating Functions**: 30 / 30

### Feature Model Binding Traceability (C5)
- Variants correctly bound via `@FB`: **63** / 63