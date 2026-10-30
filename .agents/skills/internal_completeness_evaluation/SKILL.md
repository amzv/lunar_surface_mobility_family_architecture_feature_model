---
name: Internal Completeness Evaluation
description: Evaluates model completeness in two parts: (1) an automated, auditable, closed-world bidirectional traceability check across operations, functions, physical realizations, and PLEML feature bindings via UTILITY/scripts/evaluate_internal_completeness.py, and (2) a qualitative SME completeness score based on a 5-level omission-severity rubric informed by the script's observations. Strictly independent of the correctness rubric.
---

# Internal Completeness Evaluation

## Purpose
Measures whether everything the model refers to is defined and resolved *within the model* (closed world). This is **internal completeness**.
External completeness (what the real domain needs) cannot be measured automatically; it is handled by an SME judgment informed by an auditable review packet.

> [!IMPORTANT]
> **Independence from Correctness**
> - NEVER evaluate applicability, TRL, literature citations, or environmental fit within this skill. Those belong strictly to `correctness_evaluation_rubric`.
> - A traceability link counts if it *exists*, not if it is *good* or *high-TRL*.
>
> **No Synthetic Ground Truth**
> - Do NOT score completeness against precedent vehicle catalogs or assumed checklists. They introduce unknown unknowns. Such references may only appear as context for SME review, never as automated scoring metrics.

---

## Part 1: Automated Internal Completeness (Auditable Traceability)

Run the completeness evaluation script:
```powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/evaluate_internal_completeness.py --repo-path .
```

### Traceability Checks (Closed-World, Deterministic)

| ID | Direction | Rule | Current Architecture Status |
|:---|:---|:---|:---|
| **C1** | Operation → Function | Every operational scenario variant is realized by $\ge 1$ composite functional architecture. | Reported as missing (0%) if not formally bound in SysML. |
| **C2** | Function → Operation | Every composite functional architecture traces to $\ge 1$ operational scenario variant. | Reported as missing (0%) if not formally bound in SysML. |
| **C3** | Function → Physical | Every functional `variant action` type is realized (`perform action`) by $\ge 1$ physical component (`part def`). | Measured against leaf variants in `SubArchitectureFunctional`. |
| **C4** | Physical → Function | Every physical `variant part` type allocates/performs $\ge 1$ functional action definition. | Catches orphan physical mechanisms. |
| **C5** | Element ↔ Feature | Every variant action/part has an `@FB` binding; every `@FB` resolves to a valid `#feature`; every leaf `#feature` is bound by $\ge 1$ variant. | Ensures feature model alignment with architectural realizations. |
| **C6** | Variation Integrity | Every `variation action def` / `variation part def` has $\ge 1$ variant and is instantiated by $\ge 1$ composite architecture. | Catches disconnected variation points. |
| **C7** | Per-Architecture Realizability | For every composite functional architecture, all member functions and all variation point variants satisfy C3. | Verifies end-to-end realizability across the product line. |

### Generated Artifacts (`UTILITY/scripts/output/internal_completeness/`)
- `internal_completeness_report.json`: Machine-readable metrics, ratios, and gap details with `qualified_name`, `file_path`, and `line`.
- `internal_completeness_report.md`: Technical markdown audit report showing coverage tables and explicit gaps.
- `sme_review_packet.md`: Human-readable summary providing full context for expert review.
- `sme_assessment.md`: Template for human-in-the-loop sign-off (never overwritten if it already exists).

When used in the generation flow, the feedback obtained in this loop should influence modifications in the generated files. The goal is full traceability. 
---

## Part 2: SME Qualitative Completeness Score (Human-in-the-Loop)

The Subject Matter Expert (SME) reviews `sme_review_packet.md` alongside the model files, and records their evaluation using the 5-level **Omission-Severity Rubric**:

| Level | Most Severe Omission Identified | Operational Impact |
|:---:|:---|:---|
| **Level 1** | **Survival** function absent | Vehicle cannot survive or remain safe (e.g., loss of basic power, thermal survival, structural integrity, or safe-mode FDIR). |
| **Level 2** | **Ancillary** function absent | Vehicle survives, but operational support/maintenance is degraded (e.g., dust purging, umbilical servicing, inspection). |
| **Level 3** | **Value-Delivery** function absent affecting **ALL** missions | A primary capability needed across the entire family is omitted (e.g., common communication relay or core surface traversal). |
| **Level 4** | **Value-Delivery** function absent affecting **SOME** missions | A mission-specific capability is omitted for a subset of operations (e.g., sampling tools missing for a science sortie, or blade missing for civil work). |
| **Level 5** | **No Noticeable Omissions** | No functional gaps identified for the intended operational envelope. |

> [!CAUTION]
> **Governing Rule**: The final score is determined by the **most severe omission** found (worst case governs, ordinal scale).
> **Agent Guardrail**: The AI agent **MUST NOT** assign the SME grade or fill in the SME assessment findings. The agent only prepares the review packet and blank template.
