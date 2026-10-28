# Functional Architecture & Variability Models: Surface Mobility Family

This directory contains the formal **SysML v2** and **PLEML** functional models for the **Surface Mobility Family**. It establishes the functional layer (Level 3) of the product line, decomposing the Level 2 operational scenarios into internal system functions, classifying commonality and variability across the vehicle family, and reasoning through necessary implicit functions not directly visible in operational action flows.

---

## 1. Architectural Scope & Abstraction Hierarchy

The functional architecture sits between operational mission scenarios (Level 2) and physical hardware allocations (Level 4):

```
┌────────────────────────────────────────────────────────────────────────┐
│ Level 1: Campaign Context (Objectives, Capabilities, Use Cases)       │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ satisfies & requires
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 2: Operational Architecture (Product Line/Operational/)          │
│ • OperationsDefinitions.sysml (6 Base Scenarios)                       │
│ • SubArchitectureOps.sysml (11 Concrete Mission Variants)              │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ realized by
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 3: Functional Architecture (Product Line/Functional/)            │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │ FEATURE TREE: FunctionalFeatureModel.sysml                       │  │
│  │ • #featureTree occurrence surfaceMobilityFunctionalFeatureTree   │  │
│  │ • Common Core Features & Variable Feature Groups (XOR / Requires)│  │
│  └──────────────────────────────────┬───────────────────────────────┘  │
│                                     │ typed / bound by @FB             │
│  ┌──────────────────────────────────▼───────────────────────────────┐  │
│  │ DEFINITIONS: FunctionalDefinitions.sysml                         │  │
│  │ • Transformation of Energy (Power, Thermal, Motive Drive)        │  │
│  │ • Transformation of Information (GNC, FDIR, Avionics, Comms)     │  │
│  │ • Transformation of Matter (ECLSS, Science, Cargo, Construction) │  │
│  └──────────────────────────────────┬───────────────────────────────┘  │
│                                     │ used in variation points         │
│  ┌──────────────────────────────────▼───────────────────────────────┐  │
│  │ VARIABILITY: SubArchitectureFunctional.sysml                     │  │
│  │ • variation action def NavigationVariationPoint                  │  │
│  │ • variation action def CrewAccommodationsVariationPoint          │  │
│  │ • variation action def PrimaryPowerVariationPoint                │  │
│  │ • variation action def ThermalRegimeVariationPoint               │  │
│  │ • variation action def Science / Cargo / Construction Points     │  │
│  │ • 5 Vehicle Class Functional Architectures                       │  │
│  └──────────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────────────────┘
```

---

## 2. Functional Feature Decomposition & Implicit Function Reasoning

Operational scenarios describe external stakeholder interactions and end-to-end task sequences (e.g., `travelToDesignatedSite`, `retrieveSamples`, `ingressVehicleInSpacesuits`). To realize these operations, the mobility system must perform internal transformations across three primary flows: **Energy**, **Information**, and **Matter**.

### Reasoning Through Functions Not Evident in Operations

Many mission-critical functions are abstract or completely absent from operational action descriptions:

| Operational Step | Apparent Operation | Implied / Necessary Internal Vehicle Functions | Fundamental Transformation |
|---|---|---|---|
| `travelToDesignatedSite` | Driving across surface | • Closed-loop drive torque generation per wheel<br>• Multi-wheel steering angle modulation<br>• Wheel slip detection & soft-soil traction control<br>• Regenerative braking & friction holding brakes<br>• Dynamic vehicle rollover and stability protection | **Energy & Motive Force** |
| `autonomousPathNavigation` | Moving autonomously | • 3D LiDAR & stereo camera point-cloud acquisition<br>• Digital elevation mapping & obstacle detection<br>• Kinodynamic path generation & obstacle avoidance<br>• Visual & inertial odometry state estimation | **Information / Signal** |
| `downlinkScienceDataAndTelemetry` | Sending data | • High-Gain Antenna (HGA) closed-loop Earth pointing<br>• Lunar communication relay orbiter tracking<br>• Ultra-Wideband local EVA crew suit mesh link<br>• Real-time bus telemetry encoding & command verification | **Information / Signal** |
| `ingressVehicleInSpacesuits` | Crew mounting vehicle | • Ergonomic suited seat restraint & latching<br>• Auxiliary power supply to spacesuit PLSS<br>• Cockpit heads-up situational awareness displays | **Matter & Ergonomics** |
| `conductMorningHabitationRoutine` | Daily living in vehicle | • Two-gas (O2/N2) cabin atmospheric pressure regulation<br>• Regenerative amine CO2 scrubbing & catalytic filtration<br>• Cabin temperature & humidity condensing heat exchange<br>• Urine/greywater distillation & potable recycling<br>• Solid/liquid metabolic waste processing & storage | **Matter & Life Support** |
| `depressurizeAirlockAndEgress` | Airlock depressurization | • Atmospheric gas scavenging (90%+ gas pumping back to cabin volume prior to venting, preventing consumable loss) | **Matter & Fluid Dynamics** |
| `triageAndCatalogSamples` | Examining rocks | • Sealed nitrogen-purged glovebox workstation<br>• Microscopic imaging, Raman & X-ray fluorescence<br>• Hermetic vacuum packaging in barcoded canisters | **Matter & Science Processing** |
| `retrieveGeologicalSamples` (in PSRs) | Sampling volatile ice | • Active Stirling/pulse-tube cryocooling (<40 K)<br>• Multi-layer vacuum insulation dewar containment<br>• Continuous sample thermal history logging | **Energy & Thermal Control** |
| `traverse in PSR / lunar night` | Operating in cold darkness | • Radioisotope Heater Units (RHUs) thermal looping<br>• Actuator seal & grease freeze-prevention heating<br>• Nuclear RTG baseline electrical power supply | **Energy & Thermal Control** |
| `manipulateRegolith` | Earthmoving & excavation | • Ripper tine penetration into consolidated regolith<br>• High-torque bucket/blade articulation & scraping<br>• Bulk density haul bed dumping & layer dispersal | **Matter & Mechanical Work** |
| `compactAndShapeSurface` | Site leveling | • Laser-guided leveling beacon grade control<br>• Vibratory compaction for bearing capacity<br>• Topographical LiDAR tolerance verification | **Information & Mechanical Work** |
| Surface longevity & survival | Platform endurance | • Electrostatic dust repulsion on optics & radiators<br>• Mechanical wiper sweeps & gas-puff nozzle purging<br>• Hermetic hatch collar & wheel labyrinth seals<br>• Continuous FDIR & autonomous safe-mode entry | **Information & Material Protection** |

---

## 3. PLEML Feature Model: `FunctionalFeatureModel.sysml`

The product line functional variability is formally structured using **PLEML** constructs:

### 3.1 Feature Hierarchy
1. **`coreMobilityPlatformFeature`** (Mandatory Common Core):
   - `coreLocomotionControlFeature`
   - `corePowerManagementFeature`
   - `coreThermalManagementFeature`
   - `coreHealthAndFDIRFeature`
   - `coreLocalSensingFeature`
   - `coreDustMitigationFeature`
   - `coreCommunicationsFeature`
2. **`navigationControlFeature`** (XOR Variability):
   - `autonomousNavigationFeature`
   - `teleoperatedNavigationFeature`
   - `manualCrewPilotedFeature`
3. **`crewAccommodationsFeature`** (XOR Variability):
   - `uncrewedAutonomousFeature`
   - `unpressurizedCrewFeature`
   - `pressurizedHabitationECLSSFeature`
4. **`powerGenerationFeature`** (XOR Variability):
   - `solarArrayGenerationFeature`
   - `nuclearRTGGenerationFeature`
   - `surfaceGridRechargeFeature`
5. **`thermalRegimeFeature`** (XOR Variability):
   - `standardThermalFeature`
   - `cryogenicColdTrapPreservationFeature`
   - `deepPSRHeatingFeature`
   - `continuousHighHeatRejectionFeature`
6. **`missionPayloadFeature`** (Specialized Tooling & Instruments):
   - **Science**: `roboticDrillAndSpectrometryFeature`, `manualEVASamplingToolsFeature`, `onboardLaboratoryProcessingFeature`
   - **Logistics**: `cargoHoistingAndOffloadingFeature`, `cargoRestraintAndSecuringFeature`, `infrastructureUmbilicalFeature`
   - **Civil Construction**: `regolithExcavationAndHaulingFeature`, `surfaceGradingAndCompactingFeature`, `bermBuildingAndStabilizingFeature`

### 3.2 Inter-Feature Constraints
* `onboardLabRequiresPressurizedHabitation`: `onboardLaboratoryProcessingFeature` **requires** `pressurizedHabitationECLSSFeature`.
* `umbilicalRequiresCargoSecuring`: `infrastructureUmbilicalFeature` **requires** `cargoRestraintAndSecuringFeature`.
* `bermBuildingRequiresExcavation`: `bermBuildingAndStabilizingFeature` **requires** `regolithExcavationAndHaulingFeature`.

---

## 4. SysML v2 Functional Definitions: `FunctionalDefinitions.sysml`

Declares parameterized `action def` elements modeling internal execution flows:
* **Locomotion**: `ExecuteWheeledLocomotion` (drive torque, steering, traction, braking).
* **Guidance**: `ExecuteAutonomousNavigation`, `ExecuteTeleoperatedNavigation`, `ExecuteCrewPilotedNavigation`.
* **Power**: `ManageElectricalPower`, `HarvestSolarEnergy`, `GenerateNuclearThermalEnergy`, `RechargeFromSurfaceGrid`.
* **Thermal**: `ManageThermalBalance`, `PreserveSamplesCryogenically`, `ProvideDeepPSRSurvivalHeating`, `RejectHighFluxSolarHeat`.
* **Avionics & Dust**: `MonitorPlatformHealthAndFDIR`, `ManageSurfaceDustAndSeals`, `PerformCommunicationsAndTelemetry`.
* **Crew / ECLSS**: `SupportUnpressurizedCrewAccommodations`, `ProvidePressurizedECLSSAndHabitation`.
* **Payload Tasks**: `DrillAndAnalyzeVolatilesInSitu`, `CollectManualEVASamplesWithCrew`, `ConductOnboardLaboratoryProcessing`, `HoistAndOffloadCargoPayload`, `SecureCargoRestraintsAndMonitorStability`, `EstablishSurfaceInfrastructureUmbilicals`, `ExcavateAndHaulRegolith`, `GradeAndCompactSurface`, `BuildAndStabilizeProtectiveBerm`.

---

## 5. Variability & Architectural Realizations: `SubArchitectureFunctional.sysml`

Defines `variation action def` variation points bound to PLEML features with `@FB FeatureBinding` annotations, and assembles them into five concrete functional vehicle architectures:

| Vehicle Functional Architecture | Target Mission Variants | Key Bound Features |
|---|---|---|
| `LunarTerrainVehicleFunctionalArchitecture` | `artemisBaseExploration`, `landingSiteExploration`, `basicBaseBuilding`, `isruDemo` | `unpressurizedCrewFeature`, `manualCrewPilotedFeature`, `manualEVASamplingToolsFeature`, `surfaceGridRechargeFeature` |
| `PressurizedRoverFunctionalArchitecture` | `longTraverse`, `permanentlyShadowedRegionExploration`, `lightChasing` | `pressurizedHabitationECLSSFeature`, `onboardLaboratoryProcessingFeature`, `cryogenicColdTrapPreservationFeature` / `continuousHighHeatRejectionFeature` |
| `AutonomousCargoHaulerFunctionalArchitecture` | `isruDeployment`, `moonBaseCargoMovement` | `uncrewedAutonomousFeature`, `autonomousNavigationFeature`, `cargoHoistingAndOffloadingFeature`, `infrastructureUmbilicalFeature` |
| `CivilConstructionVehicleFunctionalArchitecture` | `terrainPreparation` | `uncrewedAutonomousFeature`, `regolithExcavationAndHaulingFeature`, `surfaceGradingAndCompactingFeature`, `bermBuildingAndStabilizingFeature` |
| `RoboticProspectorRoverFunctionalArchitecture` | `polarVolatilesProspecting` | `uncrewedAutonomousFeature`, `roboticDrillAndSpectrometryFeature`, `deepPSRHeatingFeature`, `nuclearRTGGenerationFeature` |

---

## 6. Verification & Consistency Validation

All functional models are validated using the SysML v2 Jupyter kernel via:
```powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/validate_model.py --repo-path . --no-viz
```
Ensuring 100% semantic consistency, scoping accuracy, and zero parsing errors across the entire repository.
