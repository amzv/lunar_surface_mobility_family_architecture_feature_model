# Product Line Functional Architecture

## Overview
This directory encapsulates the Level 3 **Functional Architecture** of the Surface Mobility Vehicle Family, derived from Level 2 operational scenarios (`Product Line/Operational/`) using the **Product Line Engineering Modeling Language (PLEML)** and **SysML v2** action variability constructs.

---

## Architectural Decomposition & Package Structure

```
Product Line/Functional/
├── FunctionalFeatureModel.sysml    # PLEML Feature Tree declaring core & variable features with constraints
├── FunctionalDefinitions.sysml     # Reusable action def elements specifying transformations of Energy, Info, & Matter
├── SubArchitectureFunctional.sysml # Variation action def variation points, @FB bindings, & 11 composite architectures
└── README.md                       # This architectural documentation
```

### 1. `FunctionalFeatureModel.sysml`
Defines the authoritative `#featureTree occurrence functionalFeatureTree : FeatureTree` containing:
- **Mandatory Core Features**: Common to all surface mobility vehicles across all mission domains:
  - `coreMobilityLocomotionFeature`: Tractive torque, multi-wheel drive, chassis articulation, dynamic braking.
  - `corePowerManagementFeature`: Energy storage, multi-voltage conditioning, bus distribution, power mode management.
  - `coreThermalRegulationFeature`: Internal fluid/conductive heat transport, temperature sensing, passive insulation.
  - `coreVehicleStateEstimationFeature`: Multi-sensor fusion (IMU, wheel/visual odometry), terrain mapping, traversability scoring.
  - `coreCommunicationsFeature`: Uplink command dispatch, telemetry buffering, direct-to-Earth / relay proximity communications.
  - `coreEnvironmentalProtectionFeature`: Structural shock reaction, abrasive regolith labyrinth sealing, electrostatic dust defense.
  - `coreFaultManagementFeature`: Real-time FDIR limit checking, subsystem isolation, autonomous safe-mode hold.
- **Variation Points (XOR Constraints)**:
  - `navigationModeFeature`: `autonomousNavigationFeature` XOR `teleoperatedNavigationFeature` XOR `crewedManualPilotingFeature`.
  - `crewHabitationModeFeature`: `unpressurizedCrewSortieFeature` XOR `pressurizedCabinHabitationFeature` XOR `uncrewedAutonomousFeature`.
  - `powerGenerationModeFeature`: `solarPhotovoltaicGenerationFeature` XOR `surfaceInfrastructureGridFeature` XOR `radioisotopeEndurancePowerFeature`.
  - `thermalSpecializationModeFeature`: `extremeCryogenicHeatingFeature` XOR `continuousSolarRejectionFeature` XOR `balancedSortieThermalFeature`.
  - `missionWorkPayloadFeature`: `fieldGeologySamplingFeature` XOR `heavyCargoHandlingFeature` XOR `terrainModificationCivilFeature` XOR `deepVolatilesProspectingFeature` XOR `infrastructureDeploymentFeature`.
  - `samplePreservationModeFeature`: `unconditionedSampleStowageFeature` XOR `refrigeratedSamplePreservationFeature` XOR `cryogenicVolatileContainmentFeature`.
- **Inter-Feature Dependencies (Requires Constraints)**:
  - `deepDrillRequiresCryoPreservation`: `deepVolatilesProspectingFeature` REQUIRES `cryogenicVolatileContainmentFeature`.
  - `deepDrillRequiresCryoThermal`: `deepVolatilesProspectingFeature` REQUIRES `extremeCryogenicHeatingFeature`.

---

## Reasoning Through Non-Evident (Supporting / Background) Functions

While operational scenarios delineate high-level mission tasks (e.g., "travel to site", "retrieve samples", "ingress vehicle"), physical implementation on planetary surfaces necessitates critical underlying functions that are not immediately evident from the operational steps alone:

1. **Power Conditioning, Multi-Bus Distribution, and Mode Transitions (`ManageElectricalPower`)**:
   - Operational text mentions "recharging" or "battery", but real-time operation requires continuous voltage conversion (high-voltage traction bus vs. low-voltage avionics/ECLSS bus), solid-state circuit breaking, state-of-charge calculation, and power throttling between peak drive, science, and low-power sleep modes.
2. **Thermal Homeostasis and Cryogenic Survival (`RegulateThermalEnvironment`, `SpecializeThermalEnvironment`)**:
   - In the extreme space environment (ranging from 400 K in continuous sunlight to <40 K in PSR cold traps), a vehicle cannot simply "exist". It must actively transport waste heat via pumped fluid loops, reject heat into deep space via radiators/PCM sinks, or inject auxiliary heat (RHUs and strip heaters) to keep battery cores and lubricants above glass-transition temperatures.
3. **Multi-Modal State Estimation & Sensor Fusion (`EstimateVehicleState`)**:
   - "Autonomous navigation" or "manual driving" fundamentally depends on continuous pose estimation. In GPS-denied lunar environments, the vehicle must continuously fuse wheel odometry, IMU accelerations, visual odometry, and LIDAR range scanning to generate digital elevation models (DEM) and evaluate surface slip and rollover margins.
4. **Environmental Hazard Mitigation & Rotary Sealing (`ProtectAgainstEnvironmentalHazards`)**:
   - Lunar regolith consists of jagged, abrasive, electrostatically charged particles with no atmospheric erosion. Surface vehicles require dynamic labyrinth sealing, magnetic fluid barriers on drive joints, and electrostatic dust mitigation to prevent actuator seizure and radiator degradation.
5. **System-Level FDIR & Margin Enforcement (`ManageFaultsAndSafety`)**:
   - Surface vehicles operate under communications delay or blackouts. Autonomous limit monitoring, fault isolation, and automatic transition to safe-hold modes are necessary to prevent catastrophic loss of mission or crew.
6. **Pressurized Life Support & Shirt-Sleeve Habitation (`SupportPressurizedHabitationAction`)**:
   - Multi-day crewed exploration requires closed-loop metabolic support: atmospheric partial-pressure regulation ($O_2 / N_2$), regenerable amine $CO_2$ scrubbing, humidity condensation, potable water recycling, vacuum waste collection, and suitport dust isolation.
7. **Cryogenic Volatile Preservation (`ContainCryogenicVolatilesAction`)**:
   - Volatile samples (water ice, methane, organics) collected from PSR cold traps sublimate if heated above 90 K. Containment requires active or passive vacuum-insulated cryogenic dewars and knife-edge hermetic seals to maintain scientific fidelity.

---

## Bidirectional Traceability: Operations to Functional Architectures

Every one of the 11 operational scenarios in `SubArchitectureOps.sysml` is realized by a dedicated composite functional architecture in `SubArchitectureFunctional.sysml`:

| Operational Scenario Variant | Realizing Functional Architecture | Selected Navigation Mode | Selected Habitation Mode | Selected Thermal Mode | Selected Mission Work Tool | Sample Preservation |
|:---|:---|:---|:---|:---|:---|:---|
| `artemisBaseExploration` | `ArtemisBaseExplorationFunctionalArchitecture` | Crew Piloted / Auto Nav | Unpressurized Sortie | Balanced Sortie | Field Geology Sampling | Unconditioned Stowage |
| `landingSiteExploration` | `LandingSiteExplorationFunctionalArchitecture` | Crew Piloted / Auto Nav | Unpressurized Sortie | Balanced Sortie | Field Geology Sampling | Unconditioned Stowage |
| `basicBaseBuilding` | `BasicBaseBuildingFunctionalArchitecture` | Crew Piloted / Auto Nav | Unpressurized Sortie | Balanced Sortie | Infrastructure Deployment | N/A |
| `permanentlyShadowedRegionExploration` | `PermanentlyShadowedRegionExplorationFunctionalArchitecture` | Auto Nav / Piloted | Pressurized Habitation | Extreme Cryogenic Heating | Field Geology Sampling | Cryogenic Volatile Containment |
| `longTraverse` | `LongTraverseFunctionalArchitecture` | Auto Nav / Piloted | Pressurized Habitation | Balanced Sortie | Field Geology Sampling | Refrigerated Preservation |
| `lightChasing` | `LightChasingFunctionalArchitecture` | Auto Nav / Piloted | Pressurized Habitation | Continuous Solar Rejection | Field Geology Sampling | N/A |
| `isruDemo` | `ISRUDemoFunctionalArchitecture` | Crew Piloted / Auto Nav | Unpressurized Sortie | Balanced Sortie | Infrastructure Deployment | N/A |
| `isruDeployment` | `ISRUDeploymentFunctionalArchitecture` | Autonomous Nav | Uncrewed Robotic | Balanced Sortie | Heavy Cargo Handling | N/A |
| `moonBaseCargoMovement` | `MoonBaseCargoMovementFunctionalArchitecture` | Autonomous Nav | Uncrewed Robotic | Balanced Sortie | Heavy Cargo Handling | N/A |
| `terrainPreparation` | `TerrainPreparationFunctionalArchitecture` | Autonomous / Teleoperated | Uncrewed Robotic | Balanced Sortie | Terrain Modification Civil | N/A |
| `polarVolatilesProspecting` | `PolarVolatilesProspectingFunctionalArchitecture` | Autonomous Nav | Uncrewed Robotic | Extreme Cryogenic Heating | Deep Volatiles Prospecting | Cryogenic Volatile Containment |

---

## Validation Status
Validated using `UTILITY/scripts/validate_model.py`:
- All 18 packages in the repository compile cleanly with **0 errors**.
- Standalone vector visualization artifacts generated:
  - `viz_FunctionalFeatureModel_tree.svg`
  - `viz_FunctionalDefinitions_tree.svg`
  - `viz_SubArchitectureFunctional_tree.svg`

