# Surface Mobility Family Architecture

A Model-Based Systems Engineering (MBSE) and Product Line Engineering (PLE) repository implemented in **SysML v2**, defining the architecture for an exploration surface mobility family operating on the Moon and Mars.

---

## 1. Architectural Abstraction Framework

The architecture is structured across disciplined levels of abstraction to separate domain ontology, external operational context, and vehicle product-line implementations:

```
┌────────────────────────────────────────────────────────────────────────┐
│ Level 0: Foundation Ontologies & Meta-Models                           │
│ Location: Auxiliary_Models/                                            │
│ • CoSMAPackage: System-of-Systems semantic foundation                  │
│ • PLEML: Product Line Engineering Modeling Language (variability)      │
│ • Quantities, Units, and View Definitions                              │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ imports & specializes
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 1: Mission & Campaign Context                                    │
│ Location: Product Line Context/                                        │
│ • NASA Moon to Mars Architecture Context                               │
│ • 52 Objectives (Goals) ──► 163 Use Cases ──► 208 Capabilities         │
│ • Full traceability chain (1,178 formal SysML v2 dependencies)        │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ satisfies, requires & allocates
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 2: Surface Mobility Purpose & Operational Architecture           │
│ Location: Product Line/Purpose/ & Product Line/Operational/            │
│ • Purpose: 33 Goals & 28 Capabilities allocated to Mobility Sub-Arch   │
│ • Operational: 6 Base Scenario Definitions & 11 Variant Mission Usages │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ decomposes into actions & functions
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 3: Functional Layer (150% Functional Architecture)               │
│ Location: Product Line/Functional/                                     │
│ • Functional Decomposition: Action definitions & energy/matter flows   │
│ • Supporting/Background Functions: Power, Thermal, FDIR, Nav, ECLSS    │
│ • PLEML Functional Feature Tree & Variability Variation Points         │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ realized & performed by
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 4: Physical Layer (150% Physical Architecture)                   │
│ Location: Product Line/Physical/                                       │
│ • Physical Subsystems & Components (Suspension, Tires, Power, Cabins)  │
│ • SysML v2 `perform action` Allocations & PLEML Physical Feature Tree   │
│ • Empirical TRL & Flight Heritage Correctness Rubrics                  │
└────────────────────────────────────────────────────────────────────────┘
```

### Level 0: Foundation Ontologies & Meta-Models (`Auxiliary_Models/`)
Defines the formal semantics and modeling conventions utilized across the repository:
* **[CoSMAPackage.sysml](Auxiliary_Models/CoSMAPackage.sysml)**: Airbus CoSMA (Complex Systems Modeling Architecture) ontology defining foundational engineering concepts such as `Goal`, `Capability`, `Function`, `Mission`, `MassedComponent`, `SystemOfInterest`, and derivation connections (`CapabilityToGoalDerivation`).
* **[PLEML.sysml](Auxiliary_Models/PLEML.sysml)**: Core Product Line Engineering modeling language defining feature models, binding times (`LifeCycleKind`), feature trees, and variability constraints (`RequiresConstraint`, `XORConstraint`).
* **[CoSMAQuantitiesAndUnitsPackage.sysml](Auxiliary_Models/CoSMAQuantitiesAndUnitsPackage.sysml)** & **[CoSMAViewsPackage.sysml](Auxiliary_Models/CoSMAViewsPackage.sysml)**: Units, quantities of interest, and viewpoint rendering specifications.

### Level 1: Mission & Campaign Context (`Product Line Context/`)
Captures the external boundary conditions, operational objectives, and capability demands imposed on the surface mobility product line by NASA's Moon to Mars campaign.
* **[MoonToMarsObjectives.sysml](Product%20Line%20Context/MoonToMarsObjectives.sysml)**: 52 exploration objectives modeled as `requirement def :> Goal`.
* **[MoonToMarsUseCases.sysml](Product%20Line%20Context/MoonToMarsUseCases.sysml)**: 163 operational use cases with 522 dependencies to objectives.
* **[MoonToMarsCapabilities.sysml](Product%20Line%20Context/MoonToMarsCapabilities.sysml)**: 208 campaign capabilities modeled as `part def :> Capability` with 656 dependencies to use cases.
* For complete data ingestion algorithms, forward-filling details, and typing rationale, see the dedicated **[Product Line Context README](Product%20Line%20Context/README.md)**.

### Level 2: Surface Mobility Purpose & Operational Architecture (`Product Line/`)
Defines the reference architecture, purpose, and operational concept for the surface mobility system family:
* **Purpose Layer (`Product Line/Purpose/`)**: Defines [SubArchitecturePurpose.sysml](Product%20Line/Purpose/SubArchitecturePurpose.sysml) allocating 33 exploration goals, 28 capabilities, 220 derivation connections, and 18 specialized mobility uses to the `MobilitySubArchitecture`.
* **Operational Layer (`Product Line/Operational/`)**: Encodes the operational architecture separating base definitions from variant mission usages:
  * **[OperationsDefinitions.sysml](Product%20Line/Operational/OperationsDefinitions.sysml)**: Reusable domain items, parts, and 6 parameterized operational scenario use case definitions with end-to-end action flows.
  * **[SubArchitectureOps.sysml](Product%20Line/Operational/SubArchitectureOps.sysml)**: 11 concrete variant operational scenario usages realizing missions across crewed exploration, multi-day pressurized traverses, autonomous logistics, civil construction, and robotic prospecting.
  * For full action flow diagrams, attribute bindings, and traceability matrices, see the dedicated **[Operational Architecture README](Product%20Line/Operational/README.md)**.

### Level 3: Functional Layer (`Product Line/Functional/`)
Translates mission-level operational scenarios and use case flows into formal system-level functional transformations:
* **Functional Decomposition (`action def :> Function`)**: Delineates operational activities into constituent actions that transform energy, information, and matter across demanding surface operating envelopes.
* **Non-Evident & Supporting Functions**: Formulates critical background functions that are not explicitly stated in high-level operational concepts but are strictly required for surface vehicle survival, control, and autonomy:
  * *Power Conditioning & Distribution (`ManageElectricalPower`)*: Multi-bus conversion (e.g., high-voltage 300 V traction vs. regulated 28 V avionics vs. 120 V payload buses), battery state-of-charge calculation, cell balancing, and safe-hold power states.
  * *Thermal Homeostasis & Cryogenic Survival (`RegulateThermalEnvironment`)*: Active pumped fluid loop circulation, radiator thermal dissipation during lunar noon, and supplemental heating (patch heaters and RHUs) in sub-40 K Permanently Shadowed Regions (PSRs).
  * *GN&C State Estimation & Sensor Fusion (`EstimateVehicleState`)*: Continuous 6-DOF pose, terrain slip, and slope estimation in GPS-denied planetary terrain by fusing IMU data, visual odometry, and LIDAR elevation scans.
  * *Environmental Protection & Dust Mitigation (`ProtectAgainstEnvironmentalHazards`)*: Labyrinth sealing of rotating drive joints and electrodynamic / mechanical removal of abrasive, charged lunar regolith.
  * *Autonomous FDIR (`ManageFaultsAndSafety`)*: Real-time threshold monitoring, bus fault isolation, load shedding, and contingency safe-holds.
  * *Closed-Loop Life Support (`SupportPressurizedHabitationAction`)*: Two-gas ($pO_2/pN_2$) atmospheric regulation, cabin trace contaminant removal, and metabolic heat rejection for long-duration crewed traverses.


### Level 4: Physical Layer (`Product Line/Physical/`)
Realizes functional demands through concrete physical hardware subsystems, assemblies, and multi-asset vehicle variants:
* **Physical Component Realization (`part def :> MassedComponent`)**: Defines physical assemblies and apparatus alternatives that allocate and perform functional actions using native SysML v2 `perform action` relationships.
* **Key Physical Variation Points**:
  * *Locomotion & Suspension*: Articulated 6-wheel rocker-bogie passive suspension (JPL Mars heritage), active 4-wheel independent double-wishbone suspension with torsion bars (Apollo LRV heritage), and continuous tracked crawler drives for civil excavation (RASSOR heritage).
  * *Wheel & Running Gear*: Non-pneumatic superelastic NiTi shape memory alloy (SMA) mesh tires, woven titanium-grouser wire mesh wheels, and continuous segmented crawler tracks.
  * *Power Generation & Storage*: Gimbaled mast-mounted tracking photovoltaic solar arrays, closed-loop proton-exchange membrane (PEM) regenerative fuel cells, space-qualified Li-ion battery banks enclosed in phase-change material (PCM) sinks, and radioisotope thermoelectric generators (MMRTGs).
  * *Thermal Regulation*: Variable-conductance heat pipe (VCHP) radiators, bimetallic louvers, pumped fluid loops, and radioisotope heater units (RHUs).
  * *Crew & Mission Accommodations*: Unpressurized crew seats with spacesuit umbilicals (LTV), sealed pressurized cockpits with closed-loop ECLSS (MMSEV / Pressurized Rover), uncrewed robotic instrument decks, rotary percussive cryogenic drills (TRIDENT/VIPER), and regolith earthmoving blades.
* **TRL & Heritage Correctness Rubrics**: Every physical alternative is vetted against an empirical rubric capturing spaceflight heritage citations, Technology Readiness Level (TRL) evidence grades (1–4), and lunar/Mars mission applicability grades (1–4).

---

## 2. Workflow Architecture Experiments & Branch Matrix

A core objective of the repository branches is to experiment with and evaluate **how different workflow architectures defined and governed by agentic skills yield different modeling results** when synthesizing complex MBSE / PLE architectures in SysML v2.

The experiment evaluates combinations across multiple workflow design axes:

1. **Workflow Decomposition Granularity (Single-Shot vs. Multiple-Shot)**:
   * **Single-Shot**: Generates both the Functional Layer (Level 3) and Physical Layer (Level 4) concurrently in a single step using a combined skill (`functional_feature_modeling`).
   * **Multiple-Shot**: Decomposes the engineering process into modular, sequential stages governed by dedicated skills: first deriving functional transformations (`functional_feature_decomposition`), followed by physical synthesis and hardware allocation (`physical_feature_realization`).
2. **Evaluation & Verification Governance (Unjudged vs. In-the-Loop Judging)**:
   * **Without Judging (`no-judging`)**: Generates models directly without intermediate structured self-assessment or automated rubric evaluation.
   * **With Judging (`with-judging`)**: Employs in-the-loop verification skills (`correctness_evaluation_rubric` assessing TRL/heritage and `internal_completeness_evaluation` checking `#FB` bindings, `perform` allocations, and constraint consistency), generating automated evaluation reports and structured Subject Matter Expert (SME) review packets.
3. **Iterative Refinement Generations (`v1`, `v2`)**:
   * Evaluates prompt and skill refinements across successive runs to measure repeatability, error mitigation, and convergence in SysML v2 kernel compliance.

### Branch Matrix & Direct Links

| Workflow Architecture | Judging Mode | Iteration / Variant | Branch Link | Primary Skills Used |
|---|---|---|---|---|
| **Single-Shot** | **With Judging** | `v2` (Latest) | [**`Single-shot-with-judging-v2`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Single-shot-with-judging-v2) | `functional_feature_modeling`, `correctness_evaluation_rubric`, `internal_completeness_evaluation`, `sysml_validation` |
| **Single-Shot** | **With Judging** | `v1` | [**`Single-shot-with-judging-v1`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Single-shot-with-judging-v1) | `functional_feature_modeling`, `correctness_evaluation_rubric`, `sysml_validation` |
| **Single-Shot** | **With Judging** | Baseline | [**`Single-shot-with-judging`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Single-shot-with-judging) | `functional_feature_modeling`, `correctness_evaluation_rubric`, `sysml_validation` |
| **Single-Shot** | **Without Judging** | `v2` (Latest) | [**`single-shot-no-judging-v2`**](https://github.com/amzv/surface_mobility_family_architecture/tree/single-shot-no-judging-v2) | `functional_feature_modeling`, `sysml_validation` |
| **Single-Shot** | **Without Judging** | `v1` | [**`single-shot-no-judging-v1`**](https://github.com/amzv/surface_mobility_family_architecture/tree/single-shot-no-judging-v1) | `functional_feature_modeling`, `sysml_validation` |
| **Single-Shot** | **Without Judging** | Baseline | [**`Single-shot-no-judging`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Single-shot-no-judging) | `functional_feature_modeling`, `sysml_validation` |
| **Multiple-Shot** | **With Judging** | `v2` (Latest) | [**`Multiple-shot-with-judging-v2`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Multiple-shot-with-judging-v2) | `functional_feature_decomposition`, `physical_feature_realization`, `correctness_evaluation_rubric`, `internal_completeness_evaluation`, `sysml_validation` |
| **Multiple-Shot** | **With Judging** | `v1` | [**`Multiple-shot-with-judging-v1`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Multiple-shot-with-judging-v1) | `functional_feature_decomposition`, `physical_feature_realization`, `correctness_evaluation_rubric`, `sysml_validation` |
| **Multiple-Shot** | **With Judging** | Baseline | [**`Multiple-shot-with-judging`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Multiple-shot-with-judging) | `functional_feature_decomposition`, `physical_feature_realization`, `correctness_evaluation_rubric`, `sysml_validation` |
| **Multiple-Shot** | **Without Judging** | `v1` | [**`Multiple-shot-no-judging-v1`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Multiple-shot-no-judging-v1) | `functional_feature_decomposition`, `physical_feature_realization`, `sysml_validation` |
| **Multiple-Shot** | **Without Judging** | Baseline | [**`Multiple-shot-no-judging`**](https://github.com/amzv/surface_mobility_family_architecture/tree/Multiple-shot-no-judging) | `functional_feature_decomposition`, `physical_feature_realization`, `sysml_validation` |

---

## 3. Repository Structure

```
surface_mobility_family_architecture/
├── Auxiliary_Models/              # Level 0: CoSMA ontology & PLEML modeling library
│   ├── CoSMAPackage.sysml
│   ├── CoSMAQuantitiesAndUnitsPackage.sysml
│   ├── CoSMAViewsPackage.sysml
│   └── PLEML.sysml
│
├── Product Line Context/          # Level 1: NASA Moon to Mars architectural context
│   ├── README.md                  # Level 1 technical documentation & rationale
│   ├── MoonToMarsObjectives.sysml # 52 NASA objectives (Goals)
│   ├── MoonToMarsUseCases.sysml   # 163 NASA use cases
│   └── MoonToMarsCapabilities.sysml # 208 campaign capabilities
│
├── Product Line/                  # Level 2-4: Surface mobility reference architecture
│   ├── Purpose/                   # Level 2: Sub-architecture purpose & allocations
│   │   └── SubArchitecturePurpose.sysml
│   ├── Operational/               # Level 2: Operational scenarios & mission usages
│   │   ├── README.md              # Level 2 operational technical documentation
│   │   ├── OperationsDefinitions.sysml # 6 scenario use case definitions & flows
│   │   └── SubArchitectureOps.sysml    # 11 variant scenario usages
│   ├── Functional/                # Level 3: Vehicle functional decomposition & feature trees
│   │   ├── FunctionalFeatureModel.sysml
│   │   ├── FunctionalDefinitions.sysml
│   │   └── SubArchitectureFunctional.sysml
│   └── Physical/                  # Level 4: Physical component realizations & feature trees
│       ├── PhysicalFeatureModel.sysml
│       ├── PhysicalDefinitions.sysml
│       └── SubArchitecturePhysical.sysml
│
├── References/                    # Ingestion source tables & reference specifications
│   └── NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv
│
├── .agents/skills/                # Agentic engineering workflow skills
│   ├── functional_feature_decomposition/ # Decomposed functional modeling skill
│   ├── physical_feature_realization/     # Decomposed physical realization skill
│   ├── functional_feature_modeling/      # Unified single-shot feature modeling skill
│   ├── correctness_evaluation_rubric/    # TRL & heritage verification rubric
│   ├── internal_completeness_evaluation/ # Allocation & binding coverage checker
│   ├── nomograph_sysml/                  # Knowledge graph AST parsing skill
│   └── sysml_validation/                 # Kernel consistency verification skill
│
└── UTILITY/                       # Engineering automation, verification & visualization
    ├── generate_moon_to_mars_objectives.py
    ├── generate_moon_to_mars_use_cases.py
    ├── generate_moon_to_mars_capabilities.py
    ├── validate_model.py          # Jupyter SysML v2 kernel automated validator
    ├── visualize_dependencies.py  # Nomograph-powered interactive visualization builder
    └── output/
        ├── validation_report.json # Automated validation report
        ├── viz_*.svg              # Standalone package tree diagrams
        └── viz/
            ├── dependency_graph.html    # Interactive 3-column dependency graph
            └── traceability_matrix.html # Multi-view traceability matrix
```

---

## 4. Tooling & Verification Pipeline

### Prerequisites
* **Operating System**: Windows / Linux / macOS
* **Python Environment**: Conda environment with SysML kernel dependencies (`jupyter-sysml-kernel`, `jupyter_client`, `nbformat`).
* **SysML v2 Parser**: `sysml.exe` (Nomograph tree-sitter CLI).

### Model Validation
The repository enforces deterministic consistency validation via the Jupyter SysML v2 Kernel. The verification driver resolves dependencies in topological order and executes all packages:

```powershell
python UTILITY/validate_model.py --repo-path .
```

* Current Status: **7/7 packages validated with 0 errors** on `main`.
* Generates standalone SVG tree diagrams and an evaluation notebook in `UTILITY/output/`.

### Interactive Visualizations
To regenerate the interactive web-based architecture exploration dashboards:

```powershell
python UTILITY/visualize_dependencies.py
```

* **[Dependency Graph](UTILITY/output/viz/dependency_graph.html)**: 3-column interactive tripartite graph (**Capabilities** | **Use Cases** | **Objectives**) with full transitive hover highlighting and real-time filtering.
* **[Traceability Matrix](UTILITY/output/viz/traceability_matrix.html)**: Heatmap matrix featuring the Capabilities column, Capabilities × Use Cases allocation matrix, and end-to-end trace explorer.

---

## 5. License & Third-Party Attributions

Unless otherwise noted, original SysML v2 models, scripts, and documentation in this repository are licensed under the **Apache License, Version 2.0** (see [LICENSE](LICENSE)).

Third-party foundation models and reference data retain their original licenses and copyright notices:
* **CoSMA Ontology (`Auxiliary_Models/CoSMA*.sysml`)**: Copyright (c) 2026 AIRBUS and its affiliates, licensed under the **Mozilla Public License, v. 2.0 (MPL-2.0)**.
* **PLEML (`Auxiliary_Models/PLEML.sysml`)**: Copyright (c) 2026 Tim Weilkiens, Marco Forlingieri, Vince Molnar, licensed under the **MIT License**.
* **NASA Moon to Mars Reference Table (`References/NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv`)**: Derived from public-domain NASA Moon to Mars Architecture documentation.

