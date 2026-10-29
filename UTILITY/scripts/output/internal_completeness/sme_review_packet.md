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

The model organizes functional capabilities into the following composite functional architecture(s):
- **SurfaceMobilityFunction**: 150% reference functional architecture encapsulating all functional capabilities and variation points across the surface mobility product line.

## 3. Realized Functional Capabilities

| Functional Action | Realizing Physical Component(s) | Source Evidence |
|:---|:---|:---|
| `ExecuteLocalSortieMobility` | LightweightSortieChassis | `Product Line\Physical\physical_features.sysml:276` |
| `ExecuteRegionalHabitationMobility` | MultiAxleHabitationChassis | `Product Line\Physical\physical_features.sysml:280` |
| `ExecuteExtremeColdPSRMobility` | CryogenicBatteryAndActiveThermalControl | `Product Line\Physical\physical_features.sysml:368` |
| `ExecuteHeavyCargoHaulageMobility` | HeavyCargoHaulerChassis | `Product Line\Physical\physical_features.sysml:284` |
| `ExecuteCivilTerrainManipulationMobility` | ConstructionImplement, HighTractionConstructionChassis | `Product Line\Operational\OperationsDefinitions.sysml:535, Product Line\Physical\physical_features.sysml:288` |
| `ExecuteRoboticProspectingMobility` | ScientificInstrument, RoboticProspectingChassis | `Product Line\Operational\OperationsDefinitions.sysml:603, Product Line\Physical\physical_features.sysml:292` |
| `NavigateViaCrewManualPiloting` | CrewManualCockpitSuite | `Product Line\Physical\physical_features.sysml:297` |
| `NavigateViaAutonomousWayfinding` | ConstructionImplement, ScientificInstrument, AutonomousGNCSensorSuite | `Product Line\Operational\OperationsDefinitions.sysml:536, Product Line\Operational\OperationsDefinitions.sysml:604, Product Line\Physical\physical_features.sysml:301` |
| `NavigateViaRemoteTeleoperation` | ConstructionImplement, ScientificInstrument, TeleoperationAvionicsSuite | `Product Line\Operational\OperationsDefinitions.sysml:537, Product Line\Operational\OperationsDefinitions.sysml:605, Product Line\Physical\physical_features.sysml:305` |
| `SupportUnpressurizedCrewEVA` | UnpressurizedCrewStation | `Product Line\Physical\physical_features.sysml:310` |
| `SustainPressurizedCabinHabitation` | PressurizedHabitationModule | `Product Line\Physical\physical_features.sysml:314` |
| `TransportLightToolsAndSamples` | SampleRackAndCarrierBracket | `Product Line\Physical\physical_features.sysml:328` |
| `TransferAndStowPalletizedCargo` | AutomatedPalletBed | `Product Line\Physical\physical_features.sysml:332` |
| `OffloadHeavyAssetAndConnectUmbilicals` | HeavyLanderCraneAndUmbilicalCoupler | `Product Line\Physical\physical_features.sysml:336` |
| `ExcavateGradeAndCompactRegolith` | ConstructionImplement, EarthmovingBladeAndCompactor | `Product Line\Operational\OperationsDefinitions.sysml:538, Product Line\Physical\physical_features.sysml:340` |
| `CollectSurfaceGeologicalSamples` | GeologicalHandToolAndSampleBinSuite | `Product Line\Physical\physical_features.sysml:345` |
| `DrillDeepSubsurfaceCryogenicCore` | ScientificInstrument, RotaryPercussiveCryoDrill | `Product Line\Operational\OperationsDefinitions.sysml:606, Product Line\Physical\physical_features.sysml:349` |
| `PreserveCryogenicVolatileSamples` | ScientificInstrument, CryogenicFreezerContainment | `Product Line\Operational\OperationsDefinitions.sysml:608, Product Line\Physical\physical_features.sysml:353` |
| `PerformInSituAnalyticalSpectrometry` | ScientificInstrument, InSituAnalyticalSpectrometerSuite | `Product Line\Operational\OperationsDefinitions.sysml:607, Product Line\Physical\physical_features.sysml:357` |
| `TriageAndAnalyzeSamplesInOnboardLab` | OnboardGloveboxAnalyticalStation | `Product Line\Physical\physical_features.sysml:361` |
| `IngressEgressUnpressurizedStation` | OpenBoardingSteps | `Product Line\Physical\physical_features.sysml:319` |
| `IngressEgressPressurizedAirlockSuitport` | SuitportAirlockModule | `Product Line\Physical\physical_features.sysml:323` |

## 4. Key Review Questions for the SME
1. **Survival**: Are there environmental conditions (e.g., lunar night, micrometeorite, electrostatic regolith) where the platform lacks a fundamental survival function?
2. **Ancillary**: Are maintenance, umbilical handling, and pre-departure servicing operations sufficiently supported by functions?
3. **Value Delivery (All)**: Does any core mission objective (locomotion, communication, telemetry) lack necessary sub-functions?
4. **Value Delivery (Some)**: Are mission-specific tools (drills, science canisters, grading blades) complete for their dedicated sorties?

Please document your evaluation in `sme_assessment.md`.