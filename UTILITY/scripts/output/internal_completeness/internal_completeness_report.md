# Internal Completeness & Bidirectional Traceability Report

- **Date (UTC)**: `2026-10-29T19:45:35.347864+00:00`
- **Git Commit**: `9f9d2e8f6e9f56c3ef639bac63db079e31a3925f`
- **Parser Architecture**: Nomograph SysML 0.2.0 + Scoped Lexical Extractor (for `perform` and `@FB`)

## 1. Summary of Traceability Checks

| Check ID | Verification Rule | Passed | Total | Coverage | Status |
|:---|:---|:---:|:---:|:---:|:---:|
| **C1** | Operation → Function Traceability | 0 | 11 | 0.0% | `FAIL` |
| **C2** | Function → Operation Traceability | 0 | 1 | 0.0% | `FAIL` |
| **C3** | Function → Physical Realization | 26 | 30 | 86.7% | `FAIL` |
| **C4** | Physical → Function Allocation | 26 | 33 | 78.8% | `FAIL` |
| **C5** | Element ↔ Feature Binding (@FB) | 63 | 63 | 100.0% | `PASS` |
| **C6** | Variation Point Integrity | 19 | 19 | 100.0% | `PASS` |
| **C7** | Per-Architecture Realizability | 0 | 1 | 0.0% | `FAIL` |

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
- **Function Variants Realized**: 26 / 30
- **Physical Variants Allocating Functions**: 26 / 33

**Unrealized Functional Variants:**
- `teleoperatedNav` (`NavigateTeleoperated`) at `.\Product Line\Functional\functional_features.sysml:175`
- `cargoTransfer` (`TransferAndSecureCargo`) at `.\Product Line\Functional\functional_features.sysml:189`
- `noCargo` (`IdleCargoTransport`) at `.\Product Line\Functional\functional_features.sysml:214`
- `noConstruction` (`IdleCivilConstruction`) at `.\Product Line\Functional\functional_features.sysml:221`

**Orphan Physical Variants (No Functional Allocation):**
- `rockerBogie` (`PassiveRockerBogieSuspension`) at `.\Product Line\Physical\physical_features.sysml:464`
- `activeSuspension` (`ActiveHydropneumaticSuspension`) at `.\Product Line\Physical\physical_features.sysml:465`
- `trailingArm` (`TrailingArmSuspension`) at `.\Product Line\Physical\physical_features.sysml:466`
- `fourWheelSteer` (`IndependentFourWheelSteeringMechanism`) at `.\Product Line\Physical\physical_features.sysml:471`
- `skidSteer` (`SkidSteerMechanism`) at `.\Product Line\Physical\physical_features.sysml:472`
- `articulatedSteer` (`ArticulatedChassisSteeringMechanism`) at `.\Product Line\Physical\physical_features.sysml:473`
- `noAirlock` (`NoAirlockModule`) at `.\Product Line\Physical\physical_features.sysml:501`

### Feature Model Binding Traceability (C5)
- Variants correctly bound via `#FeatureBinding` / `@FB`: **63** / 63