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
- **SurfaceMobilityFunctionalArchitecture**: 150% Reference Functional Architecture encompassing all functional variation points of the family.
- **UnpressurizedCrewRoverFunctionalArchitecture**: Realizes operational scenarios: artemisBaseExploration, landingSiteExploration.
- **PressurizedHabitationRoverFunctionalArchitecture**: Realizes operational scenarios: permanentlyShadowedRegionExploration, longTraverse, lightChasing.
- **PolarVolatilesProspectingRoverFunctionalArchitecture**: Realizes operational scenario: polarVolatilesProspecting.
- **LogisticsTransportPlatformFunctionalArchitecture**: Realizes operational scenarios: moonBaseCargoMovement, isruDeployment.
- **CivilConstructionPlatformFunctionalArchitecture**: Realizes operational scenarios: terrainPreparation, basicBaseBuilding, isruDemo.

## 3. Realized Functional Capabilities

| Functional Action | Realizing Physical Component(s) | Source Evidence |
|:---|:---|:---|
| `TraverseSurfaceViaWheels` | RockerBogieSuspension, ActiveArticulatedSuspension | `Product Line\Physical\PhysicalDefinitions.sysml:29, Product Line\Physical\PhysicalDefinitions.sysml:33` |
| `TraverseSurfaceViaTracks` | TrackedDriveCrawler | `Product Line\Physical\PhysicalDefinitions.sysml:37` |
| `ProvideCompliantGroundContact` | SuperelasticSmaMeshTire | `Product Line\Physical\PhysicalDefinitions.sysml:42` |
| `ProvideWireMeshGroundContact` | ApolloWireMeshWheel | `Product Line\Physical\PhysicalDefinitions.sysml:46` |
| `GenerateSolarPhotovoltaicPower` | TrackingGimbalSolarArray | `Product Line\Physical\PhysicalDefinitions.sysml:51` |
| `StoreBatteryChemicalEnergy` | LithiumIonBatteryThermalEnclosure | `Product Line\Physical\PhysicalDefinitions.sysml:56` |
| `StoreRegenerativeFuelCellEnergy` | RegenerativeFuelCellSystem | `Product Line\Physical\PhysicalDefinitions.sysml:60` |
| `RejectHeatViaRadiativeVCHP` | VariableConductanceHeatPipeRadiator | `Product Line\Physical\PhysicalDefinitions.sysml:65` |
| `SustainThermalViaRHU` | RadioisotopeHeaterUnit | `Product Line\Physical\PhysicalDefinitions.sysml:69` |
| `CirculateCoolantViaPumpedLoop` | MechanicallyPumpedFluidLoop | `Product Line\Physical\PhysicalDefinitions.sysml:73` |
| `RepelDustViaElectrodynamicShield` | ElectrodynamicDustShield | `Product Line\Physical\PhysicalDefinitions.sysml:78` |
| `SealJointsAgainstAbrasiveDust` | LabyrinthRotaryLipSeal | `Product Line\Physical\PhysicalDefinitions.sysml:82` |
| `WipeDustViaMechanicalBrushing` | MechanicalWiperCleaningSystem | `Product Line\Physical\PhysicalDefinitions.sysml:86` |
| `CommunicateDirectToEarth` | DirectToEarthSteerableParabolicAntenna | `Product Line\Physical\PhysicalDefinitions.sysml:91` |
| `CommunicateViaOrbitalRelay` | OrbitalRelayLowGainPatchAntenna | `Product Line\Physical\PhysicalDefinitions.sysml:95` |
| `NavigateAutonomouslyViaVisionLidar` | StereoNavcamPolarLidarSuite | `Product Line\Physical\PhysicalDefinitions.sysml:100` |
| `ControlVehicleManuallyInSuit` | TeleoperationControlConsole, UnpressurizedCrewSeatingCockpit | `Product Line\Physical\PhysicalDefinitions.sysml:104, Product Line\Physical\PhysicalDefinitions.sysml:147` |
| `ExtractSubsurfaceCoreViaDrill` | RotaryPercussiveSubsurfaceDrill | `Product Line\Physical\PhysicalDefinitions.sysml:109` |
| `AnalyzeVolatilesViaSpectrometry` | CryogenicVolatileSpectrometerSuite | `Product Line\Physical\PhysicalDefinitions.sysml:113` |
| `StoreSamplesCryogenically` | VacuumInsulatedCryogenicDewar | `Product Line\Physical\PhysicalDefinitions.sysml:117` |
| `StoreSamplesAtAmbient` | AmbientSampleCarouselBox | `Product Line\Physical\PhysicalDefinitions.sysml:121` |
| `OffloadPayloadViaRoboticCrane` | LightweightCableActuatedCrane | `Product Line\Physical\PhysicalDefinitions.sysml:126` |
| `SecurePalletsOnDeck` | ModularCargoFlatbedDeck | `Product Line\Physical\PhysicalDefinitions.sysml:134` |
| `ExcavateAndGradeRegolith` | CounterRotatingExcavationDrum | `Product Line\Physical\PhysicalDefinitions.sysml:130` |
| `MaintainCabinAtmosphereECLSS` | PressurizedCabinWithECLSS | `Product Line\Physical\PhysicalDefinitions.sysml:139` |
| `IngressEgressViaSuitport` | DualAftSuitportModule | `Product Line\Physical\PhysicalDefinitions.sysml:143` |

## 4. Key Review Questions for the SME
1. **Survival**: Are there environmental conditions (e.g., lunar night, micrometeorite, electrostatic regolith) where the platform lacks a fundamental survival function?
2. **Ancillary**: Are maintenance, umbilical handling, and pre-departure servicing operations sufficiently supported by functions?
3. **Value Delivery (All)**: Does any core mission objective (locomotion, communication, telemetry) lack necessary sub-functions?
4. **Value Delivery (Some)**: Are mission-specific tools (drills, science canisters, grading blades) complete for their dedicated sorties?

Please document your evaluation in `sme_assessment.md`.