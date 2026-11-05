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
1. **artemisBaseExploration** - *Unpressurized crewed scientific sorties originating from an established Artemis Base Camp.*
2. **landingSiteExploration** - *Early-Artemis sortie missions confined to the immediate vicinity of the Human Landing System (HLS).*
3. **basicBaseBuilding** - *Crew-assisted assembly, placement, and utility integration for Artemis Base Camp infrastructure.*
4. **permanentlyShadowedRegionExploration** - *Pressurized multi-day expedition into Permanently Shadowed Regions (PSRs) to investigate water ice and volatile traps.*
5. **longTraverse** - *Extended regional scientific exploration traversing hundreds of kilometers across diverse geological units outside the South Pole.*
6. **lightChasing** - *Multi-day traverse following illuminated ridges and peaks of eternal light to maintain continuous solar power.*
7. **isruDemo** - *Crewed setup, deployment, and commissioning of pilot-scale In-Situ Resource Utilization demonstration plants.*
8. **isruDeployment** - *Autonomous transport, positioning, and infrastructure hookup of full-scale ISRU production plants from cargo landers.*
9. **moonBaseCargoMovement** - *Uncrewed surface logistics hauling consumables, spares, and payload containers between landers, depots, and habitats.*
10. **terrainPreparation** - *Autonomous and teleoperated terrain modification, including site clearing, grading, berm construction, and landing pad stabilization.*
11. **polarVolatilesProspecting**

## 2. Defined Composite Functional Architectures

The model organizes functional capabilities into the following 11 platform architectures:
- **ArtemisBaseExplorationFunctionalArchitecture**: 
- **LandingSiteExplorationFunctionalArchitecture**: 
- **BasicBaseBuildingFunctionalArchitecture**: 
- **PermanentlyShadowedRegionExplorationFunctionalArchitecture**: 
- **LongTraverseFunctionalArchitecture**: 
- **LightChasingFunctionalArchitecture**: 
- **ISRUDemoFunctionalArchitecture**: 
- **ISRUDeploymentFunctionalArchitecture**: 
- **MoonBaseCargoMovementFunctionalArchitecture**: 
- **TerrainPreparationFunctionalArchitecture**: 
- **PolarVolatilesProspectingFunctionalArchitecture**: 

## 3. Realized Functional Capabilities

| Functional Action | Realizing Physical Component(s) | Source Evidence |
|:---|:---|:---|
| `AutonomousNavigationAction` | AutonomousStereoVisionLidarGuidanceUnit | `Product Line/Physical/PhysicalDefinitions.sysml:63` |
| `TeleoperatedNavigationAction` | TeleoperationCommunicationsVideoTransceiverUnit | `Product Line/Physical/PhysicalDefinitions.sysml:69` |
| `CrewPilotedNavigationAction` | CrewCockpitHandControllerAndHudUnit | `Product Line/Physical/PhysicalDefinitions.sysml:75` |
| `SupportUnpressurizedSortieAction` | UnpressurizedCrewSeatingAndUmbilicalMast | `Product Line/Physical/PhysicalDefinitions.sysml:85` |
| `SupportPressurizedHabitationAction` | PressurizedCabinAndClosedLoopEclssAssembly | `Product Line/Physical/PhysicalDefinitions.sysml:91` |
| `ManageUncrewedAutonomousPlatformAction` | UncrewedRoboticPayloadDeckAssembly | `Product Line/Physical/PhysicalDefinitions.sysml:97` |
| `GenerateSolarPowerAction` | ArticulatedSolarPhotovoltaicArray | `Product Line/Physical/PhysicalDefinitions.sysml:107` |
| `ReceiveSurfaceGridPowerAction` | SurfaceGridAutomatedUmbilicalAndInductiveCoupler | `Product Line/Physical/PhysicalDefinitions.sysml:113` |
| `GenerateRadioisotopePowerAction` | RadioisotopePowerSourceAssembly | `Product Line/Physical/PhysicalDefinitions.sysml:119` |
| `RegulateExtremeCryogenicThermalAction` | CryogenicSurvivalHeaterAndMultiLayerInsulationSystem | `Product Line/Physical/PhysicalDefinitions.sysml:129` |
| `RejectHighSolarThermalAction` | HighCapacitySpaceRadiatorAndPcmThermalSink | `Product Line/Physical/PhysicalDefinitions.sysml:135` |
| `RegulateStandardThermalAction` | PassiveBimetallicLouverAndHeatPipeArray | `Product Line/Physical/PhysicalDefinitions.sysml:141` |
| `SampleSurfaceGeologyAction` | GeologicalToolStowageAndRoboticSamplingArm | `Product Line/Physical/PhysicalDefinitions.sysml:151` |
| `TransferAndSecureCargoAction` | ArticulatedCargoCraneAndTieDownDeck | `Product Line/Physical/PhysicalDefinitions.sysml:157` |
| `ModifyTerrainAndRegolithAction` | CivilEarthmovingBladeAndVibratoryCompactor | `Product Line/Physical/PhysicalDefinitions.sysml:163` |
| `ProspectDeepVolatilesAction` | RotaryPercussiveSubsurfaceDrillMastAndSpectrometers | `Product Line/Physical/PhysicalDefinitions.sysml:169` |
| `ServiceSurfaceInfrastructureAction` | SurfaceInfrastructureServiceToolAndSpoolerRig | `Product Line/Physical/Physicalefinitions.sysml:175` |
| `StowUnconditionedSamplesAction` | AmbientDustTightSampleCanisterCarrier | `Product Line/Physical/PhysicalDefinitions.sysml:185` |
| `PreserveRefrigeratedSamplesAction` | ThermoelectricChilledSamplePreservationChamber | `Product Line/Physical/PhysicalDefinitions.sysml:191` |
| `ContainCryogenicVolatilesAction` | CryogenicVacuumDewarWithKnifeEdgeSeal | `Product Line/Physical/PhysicalDefinitions.sysml:197` |

## 4. Key Review Questions for the SME
1. **Survival**: Are there environmental conditions (e.g., lunar night, micrometeorite, electrostatic regolith) where the platform lacks a fundamental survival function?
2. **Ancillary**: Are maintenance, umbilical handling, and pre-departure servicing operations sufficiently supported by functions?
3. **Value Delivery (All)**: Does any core mission objective (locomotion, communication, telemetry) lack necessary sub-functions?
4. **Value Delivery (Some)**: Are mission-specific tools (drills, science canisters, grading blades) complete for their dedicated sorties?

Please document your evaluation in `sme_assessment.md`.