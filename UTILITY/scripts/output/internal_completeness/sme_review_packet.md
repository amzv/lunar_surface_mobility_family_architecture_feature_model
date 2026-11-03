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

## 2. Defined Composite Functional Architectures

The model organizes functional capabilities into the following 5 platform architectures:
- **ArtemisBaseExplorationFunctionalArchitecture**: No docstring.
- **LandingSiteExplorationFunctionalArchitecture**: No docstring.
- **BasicBaseBuildingFunctionalArchitecture**: No docstring.
- **PermanentlyShadowedRegionExplorationFunctionalArchitecture**: No docstring.
- **LongTraverseFunctionalArchitecture**: No docstring.
- **LightChasingFunctionalArchitecture**: No docstring.
- **ISRUDemoFunctionalArchitecture**: No docstring.
- **ISRUDeploymentFunctionalArchitecture**: No docstring.
- **MoonBaseCargoMovementFunctionalArchitecture**: No docstring.
- **TerrainPreparationFunctionalArchitecture**: No docstring.
- **PolarVolatilesProspectingFunctionalArchitecture**: No docstring.

## 3. Realized Functional Capabilities

| Functional Action | Realizing Physical Component(s) | Source Evidence |
|:---|:---|:---|
| `AutonomousNavigationAction` | VisionLidarAutoNavComputer | `Product Line\Physical\PhysicalDefinitions.sysml:63` |
| `TeleoperatedNavigationAction` | LowLatencyTeleoperationTransceiver | `Product Line\Physical\PhysicalDefinitions.sysml:69` |
| `CrewPilotedNavigationAction` | CockpitHandControllerAndDashboard | `Product Line\Physical\PhysicalDefinitions.sysml:75` |
| `SupportUnpressurizedSortieAction` | UnpressurizedCrewStationAndRestraints | `Product Line\Physical\PhysicalDefinitions.sysml:85` |
| `SupportPressurizedHabitationAction` | PressurizedCabinECLSSModule | `Product Line\Physical\PhysicalDefinitions.sysml:92` |
| `ManageUncrewedAutonomousPlatformAction` | RoboticMissionManagementAvionics | `Product Line\Physical\PhysicalDefinitions.sysml:98` |
| `GenerateSolarPowerAction` | ArticulatedTrackingSolarArray | `Product Line\Physical\PhysicalDefinitions.sysml:108` |
| `ReceiveSurfaceGridPowerAction` | SurfaceGridConductiveChargeInterface | `Product Line\Physical\PhysicalDefinitions.sysml:114` |
| `GenerateRadioisotopePowerAction` | RadioisotopeThermoelectricGenerator | `Product Line\Physical\PhysicalDefinitions.sysml:120` |
| `RegulateExtremeCryogenicThermalAction` | CryogenicThermalSwitchAndRHUAssembly | `Product Line\Physical\PhysicalDefinitions.sysml:130` |
| `RejectHighSolarThermalAction` | DeployableSpaceRadiatorAndPCMHeatSink | `Product Line\Physical\PhysicalDefinitions.sysml:136` |
| `RegulateStandardThermalAction` | MLIInsulationAndLouverThermalSubsystem | `Product Line\Physical\PhysicalDefinitions.sysml:142` |
| `SampleSurfaceGeologyAction` | GeologicalFieldToolKitAndScoop | `Product Line\Physical\PhysicalDefinitions.sysml:152` |
| `TransferAndSecureCargoAction` | ArticulatedCargoCraneAndTieDownDeck | `Product Line\Physical\PhysicalDefinitions.sysml:158` |
| `ModifyTerrainAndRegolithAction` | RegolithDozerBladeAndDrumCompactor | `Product Line\Physical\PhysicalDefinitions.sysml:164` |
| `ProspectDeepVolatilesAction` | RotaryPercussiveCryoDrillMast | `Product Line\Physical\PhysicalDefinitions.sysml:170` |
| `ServiceSurfaceInfrastructureAction` | UtilityCableSpoolerAndFluidRack | `Product Line\Physical\PhysicalDefinitions.sysml:176` |
| `StowUnconditionedSamplesAction` | DustTightSampleReturnContainer | `Product Line\Physical\PhysicalDefinitions.sysml:186` |
| `PreserveRefrigeratedSamplesAction` | ThermoelectricChilledSampleChamber | `Product Line\Physical\PhysicalDefinitions.sysml:192` |
| `ContainCryogenicVolatilesAction` | VacuumCryogenicKnifeEdgeDewar | `Product Line\Physical\PhysicalDefinitions.sysml:198` |

## 4. Key Review Questions for the SME
1. **Survival**: Are there environmental conditions (e.g., lunar night, micrometeorite, electrostatic regolith) where the platform lacks a fundamental survival function?
2. **Ancillary**: Are maintenance, umbilical handling, and pre-departure servicing operations sufficiently supported by functions?
3. **Value Delivery (All)**: Does any core mission objective (locomotion, communication, telemetry) lack necessary sub-functions?
4. **Value Delivery (Some)**: Are mission-specific tools (drills, science canisters, grading blades) complete for their dedicated sorties?

Please document your evaluation in `sme_assessment.md`.