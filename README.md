# Surface Mobility Family Architecture

A Model-Based Systems Engineering (MBSE) and Product Line Engineering (PLE) repository implemented in **SysML v2**, defining the architecture for an exploration surface mobility family operating on the Moon and Mars.

---

## 1. Architectural Abstraction Framework

The architecture is structured across disciplined levels of abstraction to separate domain ontology, external operational context, and future vehicle product-line implementations:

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
                                    │ satisfies & realizes (Future Work)
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 2 & 3: Product Line Architecture & Vehicle Family (Planned)      │
│ Location: Product Line/                                                │
│ • 150% Reference Architecture, Feature Trees & Vehicle Functions       │
│ • Concrete Variants (LTV, Pressurized Rover, Autonomous Logistics)     │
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

### Level 2: Surface Mobility Product Line Architecture (`Product Line/`)
Defines the reference architecture, purpose, and operational concept for the surface mobility system family:
* **Purpose Layer (`Product Line/Purpose/`)**: Defines the [SubArchitecturePurpose.sysml](Product%20Line/Purpose/SubArchitecturePurpose.sysml) allocating 33 exploration goals, 28 capabilities, 220 derivation connections, and 18 specialized mobility uses to the `MobilitySubArchitecture`.
* **Operational Layer (`Product Line/Operational/`)**: Encodes the operational architecture separating base definitions from variant mission usages:
  * **[OperationsDefinitions.sysml](Product%20Line/Operational/OperationsDefinitions.sysml)**: Reusable domain items, parts, and 6 parameterized operational scenario use case definitions with end-to-end action flows.
  * **[SubArchitectureOps.sysml](Product%20Line/Operational/SubArchitectureOps.sysml)**: 11 concrete variant operational scenario usages realizing missions across crewed exploration, multi-day pressurized traverses, autonomous logistics, civil construction, and robotic prospecting.
  * For full action flow diagrams, attribute bindings, and traceability matrices, see the dedicated **[Operational Architecture README](Product%20Line/Operational/README.md)**.

*(Note: Level 3—encompassing vehicle-level functional actions, feature models, and physical asset variants—will be established in subsequent modeling phases).*

---

## 2. Repository Structure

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
├── Product Line/                  # Level 2: Surface mobility reference architecture
│   ├── Purpose/                   # Sub-architecture purpose & allocations
│   │   └── SubArchitecturePurpose.sysml
│   ├── Operational/               # Operational scenarios & mission usages
│   │   ├── README.md              # Level 2 operational technical documentation
│   │   ├── OperationsDefinitions.sysml # 6 scenario use case definitions & flows
│   │   └── SubArchitectureOps.sysml    # 11 variant scenario usages
│   └── Functional/                # Level 3: Vehicle functional decomposition (Planned)
│
├── References/                    # Ingestion source tables & reference specifications
│   └── NASA_MoonMars_ObjectivesUseCaseFunctions_Table.csv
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

## 3. Tooling & Verification Pipeline

### Prerequisites
* **Operating System**: Windows / Linux / macOS
* **Python Environment**: Conda environment with SysML kernel dependencies (`jupyter-sysml-kernel`, `jupyter_client`, `nbformat`).
* **SysML v2 Parser**: `sysml.exe` (Nomograph tree-sitter CLI).

### Model Validation
The repository enforces deterministic consistency validation via the Jupyter SysML v2 Kernel. The verification driver resolves dependencies in topological order and executes all packages:

```powershell
python UTILITY/validate_model.py --repo-path .
```

* Current Status: **7/7 packages validated with 0 errors**.
* Generates standalone SVG tree diagrams and an evaluation notebook in `UTILITY/output/`.

### Interactive Visualizations
To regenerate the interactive web-based architecture exploration dashboards:

```powershell
python UTILITY/visualize_dependencies.py
```

* **[Dependency Graph](UTILITY/output/viz/dependency_graph.html)**: 3-column interactive tripartite graph (**Capabilities** | **Use Cases** | **Objectives**) with full transitive hover highlighting and real-time filtering.
* **[Traceability Matrix](UTILITY/output/viz/traceability_matrix.html)**: Heatmap matrix featuring the Capabilities column, Capabilities × Use Cases allocation matrix, and end-to-end trace explorer.
