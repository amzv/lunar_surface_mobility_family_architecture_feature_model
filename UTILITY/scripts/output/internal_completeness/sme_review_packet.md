# Subject Matter Expert (SME) Completeness Review Packet

This packet is automatically compiled from the architectural model. It enables an expert reviewer to assess whether critical vehicle functions or operations have been omitted from the product line.

> [!IMPORTANT]
> **Guidance for the Reviewer**:
> Completeness is evaluated against the 5-level **Omission-Severity Rubric**:
> - **Level 1**: Survival function absent (vehicle loss of safety/survival).
> - **Level 2**: Ancillary function absent (operational support degraded).
> - **Level 3**: Value-delivery function absent affecting **ALL** missions.
> - **Level 4**: Value-delivery function absent affecting **SOME** missions.
> - **Level 5**: No noticeable omissions.

## 1. Operational Scope Considered in Model

The model currently defines the following operational mission scenarios:
1. **artemisBaseExploration**
2. **landingSiteExploration**
3. **basicBaseBuilding**
4. **permanentlyShadowedRegionExploration**
5. **longTraverse**
6. **lightChasing**
7. **isruDemo**
8. **isruDeployment**
9. **moonBaseCargoMovement**
10. **terrainPreparation**
11. **polarVolatilesProspecting**

## 2. Defined Composite Functional Architectures

The model organizes functional capabilities into the following 5 platform architectures:
- **LunarTerrainVehicleFunctionalArchitecture**: Functional architecture for unpressurized crewed sortied rovers (e.g. artemisBaseExploration, landingSiteExploration).
- **PressurizedRoverFunctionalArchitecture**: Functional architecture for multi-week pressurized mobile habitats (e.g. longTraverse, permanentlyShadowedRegionExploration, lightChasing).
- **AutonomousCargoHaulerFunctionalArchitecture**: Functional architecture for uncrewed logistics transport assets (e.g. isruDeployment, moonBaseCargoMovement).
- **CivilConstructionVehicleFunctionalArchitecture**: Functional architecture for heavy autonomous civil engineering rovers (e.g. terrainPreparation).
- **RoboticProspectorRoverFunctionalArchitecture**: Functional architecture for precursor autonomous volatiles prospecting rovers (e.g. polarVolatilesProspecting).

## 3. Realized Functional Capabilities

| Functional Action | Realizing Physical Component(s) | Source Evidence |
|:---|:---|:---|
| `ExecuteAutonomousNavigation` | AutonomousPerceptionSuite | `Product Line\Physical\PhysicalDefinitions.sysml:38` |
| `ExecuteTeleoperatedNavigation` | TeleoperationAvionicsSuite | `Product Line\Physical\PhysicalDefinitions.sysml:43` |
| `ExecuteCrewPilotedNavigation` | CrewCockpitControlConsole | `Product Line\Physical\PhysicalDefinitions.sysml:48` |
| `StandaloneUncrewedOperation` | UncrewedEquipmentDeck | `Product Line\Physical\PhysicalDefinitions.sysml:100` |
| `SupportUnpressurizedCrewAccommodations` | OpenCockpitSuitedCrewStation | `Product Line\Physical\PhysicalDefinitions.sysml:105` |
| `ProvidePressurizedECLSSAndHabitation` | PressurizedMonocoqueCabin | `Product Line\Physical\PhysicalDefinitions.sysml:110` |
| `HarvestSolarEnergy` | ArticulatingSolarArrayWing | `Product Line\Physical\PhysicalDefinitions.sysml:57` |
| `GenerateNuclearThermalEnergy` | RadioisotopeThermoelectricGenerator | `Product Line\Physical\PhysicalDefinitions.sysml:62` |
| `RechargeFromSurfaceGrid` | SurfaceGridRechargeInterface | `Product Line\Physical\PhysicalDefinitions.sysml:67` | --> 52-67 is already assuming a form. This should just be a function related to obtaining power 
| `ManageThermalBalance` | PassiveLoopThermalRadiator | `Product Line\Physical\PhysicalDefinitions.sysml:76` |
| `PreserveSamplesCryogenically` | CryogenicStirlingDewarSystem | `Product Line\Physical\PhysicalDefinitions.sysml:81` |
| `ProvideDeepPSRSurvivalHeating` | RadioisotopeHeaterLoopAssembly | `Product Line\Physical\PhysicalDefinitions.sysml:86` |
| `RejectHighFluxSolarHeat` | SteerableRadiatorPCMSystem | `Product Line\Physical\PhysicalDefinitions.sysml:91` | --> How different is this from manage thermal balance?
| `DrillAndAnalyzeVolatilesInSitu` | RoboticArmAndDrillRig | `Product Line\Physical\PhysicalDefinitions.sysml:120` |
| `CollectManualEVASamplesWithCrew` | EVASampleToolRackAndCanisters | `Product Line\Physical\PhysicalDefinitions.sysml:125` |
| `ConductOnboardLaboratoryProcessing` | IntravehicularAnalyticalGlovebox | `Product Line\Physical\PhysicalDefinitions.sysml:130` |
| `HoistAndOffloadCargoPayload` | ArticulatedCargoCraneAndWinch | `Product Line\Physical\PhysicalDefinitions.sysml:136` |
| `SecureCargoRestraintsAndMonitorStability` | AutomatedCargoTieDownBed | `Product Line\Physical\PhysicalDefinitions.sysml:141` |
| `EstablishSurfaceInfrastructureUmbilicals` | RoboticUmbilicalMatingArm | `Product Line\Physical\PhysicalDefinitions.sysml:146` |
| `ExcavateAndHaulRegolith` | ExcavatorBladeAndHaulBed | `Product Line\Physical\PhysicalDefinitions.sysml:152` |
| `GradeAndCompactSurface` | GradingBladeAndCompactorRoller | `Product Line\Physical\PhysicalDefinitions.sysml:157` |
| `BuildAndStabilizeProtectiveBerm` | BermStackerAndMicrowaveSinterer | `Product Line\Physical\PhysicalDefinitions.sysml:162` |

## 4. Key Review Questions for the SME
1. **Survival**: Are there environmental conditions (e.g., lunar night, micrometeorite, electrostatic regolith) where the platform lacks a fundamental survival function?
2. **Ancillary**: Are maintenance, umbilical handling, and pre-departure servicing operations sufficiently supported by functions?
3. **Value Delivery (All)**: Does any core mission objective (locomotion, communication, telemetry) lack necessary sub-functions?
4. **Value Delivery (Some)**: Are mission-specific tools (drills, science canisters, grading blades) complete for their dedicated sorties?

Please document your evaluation in `sme_assessment.md`.