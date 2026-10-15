# Product Line Context: NASA Moon to Mars Architecture Models

This directory contains the foundational SysML v2 models establishing the operational, functional, and strategic context for the **Surface Mobility Family Architecture**. These models encode NASA's **Moon to Mars Architecture Definition Document (ADD)** into a formal, machine-executable SysML v2 knowledge graph.

---

## 1. Context & Architectural Hierarchy

The Product Line Context establishes a three-tier, end-to-end traceability chain connecting high-level exploration goals down to the capabilities required of surface mobility and exploration assets:

```
┌───────────────────────────────────────────────────────────┐
│ Tier 1: Objectives (Goals)                                │
│ Package: MoonToMarsObjectives                             │
│ Requirement Definition :> CoSMAPackage::Goal              │
│ Total: 52 Objectives                                      │
└─────────────────────────────▲─────────────────────────────┘
                              │
                              │ dependency from Use Case to Objective (522 links)
                              │
┌─────────────────────────────┴─────────────────────────────┐
│ Tier 2: Use Cases                                         │
│ Package: MoonToMarsUseCases                               │
│ Use Case Definition                                       │
│ Total: 163 Use Cases                                      │
└─────────────────────────────▲─────────────────────────────┘
                              │
                              │ dependency from Capability to Use Case (656 links)
                              │
┌─────────────────────────────┴─────────────────────────────┐
│ Tier 3: Capabilities (NASA ADD "Functions")               │
│ Package: MoonToMarsCapabilities                           │
│ Part Definition :> CoSMAPackage::Capability               │
│ Total: 208 Capabilities                                   │
└─────────────────────────────▲─────────────────────────────┘
                              │
                              │ realized / satisfied by (Planned Future Work)
                              │
┌─────────────────────────────┴─────────────────────────────┐
│ Tier 4: Vehicle-Level Functional Decomposition (Planned)  │
│ Target: Product Line/                                     │
│ Action Definition :> CoSMAPackage::Function               │
│ (Terrain traversal, energy management, steering, etc.)    │
└───────────────────────────────────────────────────────────┘
```

---

## 2. Process Followed

### Step 1: Source Data Preprocessing & Forward-Filling
* **Primary Source**: `References/NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv` (2,306 rows).
* **Merged-Cell Resolution**: The source table was exported from an Excel matrix where higher-level elements were merged across multiple rows. Automated scripts implement forward-filling state machines to reliably capture:
  * Active Objective (`OBJ ID`)
  * Active Use Case (`UC ID`)
  * Active Capability/Function (`FN ID`)
* **Deduplication & Validation**: Sanitized documentation strings (neutralizing nested `/*` and `*/` delimiters) and confirmed zero missing IDs or orphan entities.

### Step 2: Modeling Architecture Objectives (`MoonToMarsObjectives.sysml`)
* Defined in `package MoonToMarsObjectives`.
* Private import: `CoSMAPackage::*`.
* Specialization: Each objective is defined as `requirement def '<OBJ ID>' :> Goal { doc /* ... */ }`.
* Encodes all **52 NASA exploration goals** across Science (Lunar and Planetary Science `LPS`, Heliophysics `HS`, Astrophysics `AS`, Biological and Physical Sciences `PPS`), Technology (`TH`), Infrastructure (`LI`), Operations (`OP`), and Human and Biological Science (`HBS`).

### Step 3: Modeling Architecture Use Cases (`MoonToMarsUseCases.sysml`)
* Defined in `package MoonToMarsUseCases`.
* Private import: `MoonToMarsObjectives::*`.
* Defined using native SysML v2 `use case def '<UC ID>' { doc /* ... */ }`.
* Established all **522 dependency relationships** targeting their respective Objectives via:
  ```sysml
  dependency from 'UC-A-101 L' to 'OP-09 LM', 'SE-05 LM', 'TH-09 L';
  ```
* Covers all **163 Use Cases** spanning Lunar Surface (`L`) and Mars (`M`) increments.

### Step 4: Modeling Architecture Capabilities (`MoonToMarsCapabilities.sysml`)
* Defined in `package MoonToMarsCapabilities`.
* Private imports: `CoSMAPackage::*` and `MoonToMarsUseCases::*`.
* Defined as `part def '<FN ID>' :> Capability { doc /* ... */ }`.
* Established all **656 dependency relationships** mapping Capabilities to their target Use Cases:
  ```sysml
  dependency from 'FN-A-101 L' to 'UC-A-104 L';
  ```
* Covers all **208 unique capabilities**.

---

## 3. Architectural Rationale: Why "Capabilities" instead of "Functions"?

In NASA's source documents, Tier 3 is labeled "Functions" with identifiers formatted as `FN-...`. However, when applying Model-Based Systems Engineering (MBSE) and Product Line Engineering (PLE) to vehicle architecture design, a fundamental distinction emerges:

1. **System-of-Systems (SoS) Scope vs. Vehicle Scope**:
   * Statements such as *"Enable local unpressurized surface mobility in sunlit areas and non-PSRs"*, *"Provide communications and data exchange between lunar surface and Earth"*, or *"Transport crew from cislunar space to lunar surface"* are broad, campaign-level capabilities.
   * They do not define a discrete, component-level functional flow with specific inputs, transformations, and outputs. A single vehicle (e.g., a Lunar Terrain Vehicle or Pressurized Rover) contributes to only a slice of these capabilities, while multiple vehicles work collectively to satisfy them.

2. **Ontological Integrity within CoSMA**:
   * The core ontology defined in [CoSMAPackage.sysml](../Auxiliary_Models/CoSMAPackage.sysml) defines:
     * `part def Capability`: Represents high-level, capability-based acquisition and mission demands.
     * `abstract action def Function`: Contains recursive functional decomposition (`action subfunctions[*] : Function :>> subactions;`) intended for behavioral flow analysis.
   * Specializing `Capability` (`part def 'FN-...' :> Capability`) cleanly separates high-level campaign capability demands from behavioral vehicle actions.

3. **Reserving `Function` for Vehicle Engineering**:
   * By treating NASA's `FN-...` items as Capabilities, the `action def :> Function` modeling construct is reserved for the engineering of the surface mobility vehicle family in `Product Line/` (e.g., traverse regolith, steer wheels, manage thermal dissipation, regulate cabin atmosphere).
   * Vehicle functions will subsequently realize/satisfy these capabilities via formal SysML v2 allocations or derivation connections (`CapabilityToGoalDerivation`).

4. **100% Traceability Retention**:
   * Retaining the exact NASA identifier (e.g., `'FN-M-303 L'`) ensures immediate, unambiguous traceability to the NASA ADD tables while resolving the architectural ambiguity.

---

## 4. Verification & SysML Consistency Protocol

In adherence to the repository's verification protocol ([SKILL.md](../.agents/skills/sysml_validation/SKILL.md)), all models undergo automated syntax and semantic verification via the Jupyter SysML v2 Kernel:

1. **Automated Driver**: Executed via [validate_model.py](../UTILITY/validate_model.py) using the configured Python environment (`conda: chrono_test`).
2. **Dependency Resolution**: Packages are resolved and loaded into the kernel in topological order:
   1. `CoSMAQuantitiesAndUnitsPackage`
   2. `CoSMAViewsPackage`
   3. `PLEML`
   4. `CoSMAPackage`
   5. `MoonToMarsObjectives`
   6. `MoonToMarsUseCases`
   7. `MoonToMarsCapabilities`
3. **Execution & Namespace Registration**: Loaded via raw kernel execution (`%raw`), confirming proper element definition, typing, and dependency resolution.
4. **Validation Outcome**:
   * **7/7 packages passed** (0 errors, 0 failed, 0 skipped).
   * **Generated Diagrams**: Standalone package tree diagrams generated under `UTILITY/output/`:
     * `viz_MoonToMarsObjectives_tree.svg`
     * `viz_MoonToMarsUseCases_tree.svg`
     * `viz_MoonToMarsCapabilities_tree.svg`

---

## 5. Automated Pipeline & Tooling

The files in this directory are supported by automated generator and audit scripts in `UTILITY/`:

| Script | Purpose | Output File |
| :--- | :--- | :--- |
| `UTILITY/generate_moon_to_mars_objectives.py` | Extracts 52 objectives from CSV & audits model | `Product Line Context/MoonToMarsObjectives.sysml` |
| `UTILITY/generate_moon_to_mars_use_cases.py` | Extracts 163 use cases & 522 dependencies from CSV | `Product Line Context/MoonToMarsUseCases.sysml` |
| `UTILITY/generate_moon_to_mars_capabilities.py` | Extracts 208 capabilities & 656 dependencies from CSV | `Product Line Context/MoonToMarsCapabilities.sysml` |
| `UTILITY/validate_model.py` | Programmatic Jupyter SysML v2 kernel validator | `UTILITY/output/validation_report.json` |
| `UTILITY/visualize_dependencies.py` | Nomograph-powered interactive visualization builder | `UTILITY/output/viz/*.html` |

---

## 6. Interactive Visualizations

Interactive visualization dashboards are generated under `UTILITY/output/viz/`:

* **[Dependency Graph](../UTILITY/output/viz/dependency_graph.html)**:
  * Interactive 3-column tripartite graph: **Capabilities (208)** | **Use Cases (163)** | **Objectives (52)**.
  * Transitive hover highlighting: Hovering a capability illuminates its connected use cases and downstream objectives; hovering an objective traces all the way back to upstream capabilities.
  * Live search and filtering by identifier or keyword.
* **[Traceability Matrix](../UTILITY/output/viz/traceability_matrix.html)**:
  * Primary view: **Use Cases × Objectives** matrix featuring the dedicated **Capabilities column** with allocated counts and interactive tooltip popovers.
  * Multi-view tabs: Switch between Use Cases × Objectives, Capabilities × Use Cases matrix, and a full End-to-End Traceability table.
