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

The model organizes functional capabilities into the following 11 composite functional architectures:
- **ArtemisBaseExplorationFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration.
- **LandingSiteExplorationFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::landingSiteExploration.
- **BasicBaseBuildingFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::basicBaseBuilding.
- **PermanentlyShadowedRegionExplorationFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::permanentlyShadowedRegionExploration.
- **LongTraverseFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::longTraverse.
- **LightChasingFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::lightChasing.
- **IsruDemoFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::isruDemo.
- **IsruDeploymentFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::isruDeployment.
- **MoonBaseCargoMovementFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::moonBaseCargoMovement.
- **TerrainPreparationFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::terrainPreparation.
- **PolarVolatilesProspectingFunctionalArchitecture**: Composite functional architecture realizing operational scenario: SubArchitectureOps::mobilitySubArchectureOperation::polarVolatilesProspecting.

## 3. Realized Functional Capabilities

| Functional Action | Realizing Physical Component(s) | Source Evidence |
|:---|:---|:---|
| `TraverseSurfaceViaWheels` | RockerBogieSuspension, ActiveArticulatedSuspension | `Product Line\Physical\physical_features.sysml:282, Product Line\Physical\physical_features.sysml:286` |
| `TraverseSurfaceViaWheels` | RockerBogieSuspension, ActiveArticulatedSuspension | `Product Line\Physical\physical_features.sysml:282, Product Line\Physical\physical_features.sysml:286` |
| `TraverseSurfaceViaWheels` | RockerBogieSuspension, ActiveArticulatedSuspension | `Product Line\Physical\physical_features.sysml:282, Product Line\Physical\physical_features.sysml:286` |
| `TraverseSurfaceViaWheels` | RockerBogieSuspension, ActiveArticulatedSuspension | `Product Line\Physical\physical_features.sysml:282, Product Line\Physical\physical_features.sysml:286` |
| `TraverseSurfaceViaTracks` | TrackedDriveCrawler | `Product Line\Physical\physical_features.sysml:290` |
| `TraverseSurfaceViaWheels` | RockerBogieSuspension, ActiveArticulatedSuspension | `Product Line\Physical\physical_features.sysml:282, Product Line\Physical\physical_features.sysml:286` |
| `ProvideCompliantGroundContact` | SuperelasticSmaMeshTire | `Product Line\Physical\physical_features.sysml:295` |
| `ProvideWireMeshGroundContact` | ApolloWireMeshWheel | `Product Line\Physical\physical_features.sysml:299` |
| `ProvideTrackedGroundContact` | ContinuousRubberizedSteelTracks | `Product Line\Physical\physical_features.sysml:303` |
| `ControlVehicleManuallyInSuit` | ManualSuitCockpitControls | `Product Line\Physical\physical_features.sysml:361` |
| `NavigateAutonomouslyViaVisionLidar` | StereoNavcamPolarLidarSuite | `Product Line\Physical\physical_features.sysml:357` |
| `TeleoperateFromRemoteConsole` | TeleoperationControlConsole | `Product Line\Physical\physical_features.sysml:365` |
| `GenerateSolarPhotovoltaicPower` | TrackingGimbalSolarArray | `Product Line\Physical\physical_features.sysml:308` |
| `StoreBatteryChemicalEnergy` | LithiumIonBatteryThermalEnclosure | `Product Line\Physical\physical_features.sysml:313` |
| `StoreRegenerativeFuelCellEnergy` | RegenerativeFuelCellSystem | `Product Line\Physical\physical_features.sysml:317` |
| `RejectHeatViaRadiativeVCHP` | VariableConductanceHeatPipeRadiator | `Product Line\Physical\physical_features.sysml:322` |
| `SustainThermalViaRHU` | RadioisotopeHeaterUnit | `Product Line\Physical\physical_features.sysml:326` |
| `CirculateCoolantViaPumpedLoop` | MechanicallyPumpedFluidLoop | `Product Line\Physical\physical_features.sysml:330` |
| `RepelDustViaElectrodynamicShield` | ElectrodynamicDustShield | `Product Line\Physical\physical_features.sysml:335` |
| `SealJointsAgainstAbrasiveDust` | LabyrinthRotaryLipSeal | `Product Line\Physical\physical_features.sysml:339` |
| `WipeDustViaMechanicalBrushing` | MechanicalWiperCleaningSystem | `Product Line\Physical\physical_features.sysml:343` |
| `CommunicateDirectToEarth` | DirectToEarthSteerableParabolicAntenna | `Product Line\Physical\physical_features.sysml:348` |
| `CommunicateViaOrbitalRelay` | OrbitalRelayLowGainPatchAntenna | `Product Line\Physical\physical_features.sysml:352` |
| `CarryLightToolsAndSamples` | LightSampleCarrierBasket | `Product Line\Physical\physical_features.sysml:370` |
| `SecurePalletsOnDeck` | CargoDeckTieDownLatchingSystem | `Product Line\Physical\physical_features.sysml:374` |
| `OffloadPayloadViaRoboticCrane` | RoboticManipulatorCrane | `Product Line\Physical\physical_features.sysml:378` |
| `ExcavateAndGradeRegolith` | RegolithExcavationGradingBlade | `Product Line\Physical\physical_features.sysml:382` |
| `RetrieveSurfaceGeologicalSamples` | SurfaceGeologicalSampleTongsBox | `Product Line\Physical\physical_features.sysml:387` |
| `ExtractSubsurfaceCoreViaDrill` | RotaryPercussiveSubsurfaceDrill | `Product Line\Physical\physical_features.sysml:391` |
| `StoreSamplesCryogenically` | CryogenicVolatileSampleFreezer | `Product Line\Physical\physical_features.sysml:395` |
| `AnalyzeVolatilesViaSpectrometry` | PolarVolatilesSpectrometerSuite | `Product Line\Physical\physical_features.sysml:399` |
| `SupportSuitedCrewInAmbient` | UnpressurizedCrewSeatAndUmbilical | `Product Line\Physical\physical_features.sysml:404` |
| `MaintainCabinAtmosphereECLSS` | PressurizedCabinLifeSupportModule | `Product Line\Physical\physical_features.sysml:408` |

## 4. Key Review Questions for the SME
1. **Survival**: Are there environmental conditions (e.g., lunar night, micrometeorite, electrostatic regolith) where the platform lacks a fundamental survival function?
2. **Ancillary**: Are maintenance, umbilical handling, and pre-departure servicing operations sufficiently supported by functions?
3. **Value Delivery (All)**: Does any core mission objective (locomotion, communication, telemetry) lack necessary sub-functions?
4. **Value Delivery (Some)**: Are mission-specific tools (drills, science canisters, grading blades) complete for their dedicated sorties?

Please document your evaluation in `sme_assessment.md`.