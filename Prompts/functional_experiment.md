# User
Use the proces in [Functional Feature Decomposition & Variability Modeling](slashCommand;Functional Feature Decomposition & Variability Modeling) to create the functional variability model associated with the surface mobility family architecture based on the operational descriptions in this model. Mkae sure to reason through possible functions that are not evident from the operations but that are necessary in the vehicle family. 

# Agent
The functional variability model for the Surface Mobility Family Architecture has been established following the process in the Functional Feature Decomposition & Variability Modeling skill.

The models are organized under a new dedicated module, 

Product Line/Functional/
, bridging the operational mission scenarios (Level 2) and physical hardware allocations (Level 4).

1. Architectural Scope & Directory Structure
Product Line/Functional/
├── FunctionalFeatureModel.sysml      # PLEML Feature Tree: Core & Variable Features with XOR / Requires constraints
├── FunctionalDefinitions.sysml       # Reusable action defs: Energy, Information, and Matter transformations
├── SubArchitectureFunctional.sysml   # variation action def variation points with @FB metadata & 5 vehicle architectures
└── README.md                         # Architecture rationale, implicit function decomposition, and traceability matrix
2. Reasoning Through Implicit Functions Not Evident in Operational Descriptions
Operational action descriptions abstract away the internal transformations executed by the mobility system. We delineated the operations into internal transformations across Energy, Information, and Matter:

Operational Action	Apparent Operation	Implied / Necessary Internal Vehicle Functions	Fundamental Transformation
travelToDesignatedSite	Driving across terrain	• Drive torque generation per wheel hub
• Multi-wheel steering angle modulation
• Real-time wheel slip detection & soft-regolith traction control
• Regenerative braking & mechanical parking lock
• Dynamic rollover & slope stability management	Energy & Motive Force
autonomousPathNavigation	Moving autonomously	• 3D LiDAR & stereo camera point-cloud acquisition
• Local digital elevation mapping & hazard evaluation
• Kinodynamic obstacle-avoidance path planning
• Inertial measurement unit (IMU) & visual odometry state estimation	Information / Signal
downlinkScienceDataAndTelemetry	Transmitting science data	• High-Gain Antenna (HGA) closed-loop Earth pointing
• Lunar communication relay satellite tracking
• Ultra-Wideband local EVA crew suit mesh link
• Real-time bus telemetry encoding & command validation	Information / Signal
ingressVehicleInSpacesuits	Crew mounting platform	• Suited astronaut ergonomic restraint & latching
• Auxiliary power supply to spacesuit PLSS
• Cockpit heads-up situational awareness displays	Matter & Ergonomics
conductMorningHabitationRoutine	Daily living in vehicle	• Two-gas (O2/N2) cabin atmospheric pressure regulation
• Regenerative amine CO2 scrubbing & catalytic filtration
• Cabin temperature & humidity condensing heat exchange
• Urine/greywater distillation & potable recycling
• Solid/liquid metabolic waste processing & storage	Matter & Life Support
depressurizeAirlockAndEgress	Airlock depressurization	• Atmospheric gas scavenging (90%+ gas pumped back into cabin volume prior to venting, preventing loss of irreplaceable gas)	Matter & Fluid Dynamics
triageAndCatalogSamples	Examining rocks	• Sealed nitrogen-purged glovebox workstation
• Microscopic imaging, Raman & X-ray fluorescence
• Hermetic vacuum packaging in barcoded canisters	Matter & Science Processing
retrieveGeologicalSamples (in PSRs)	Sampling volatile ice	• Active Stirling/pulse-tube cryocooling (<40 K)
• Multi-layer vacuum insulation dewar containment
• Continuous sample thermal history logging	Energy & Thermal Control
traverse in PSR / lunar night	Operating in cold darkness	• Radioisotope Heater Units (RHUs) thermal looping
• Actuator seal & grease freeze-prevention heating
• Nuclear RTG baseline electrical power supply	Energy & Thermal Control
manipulateRegolith	Earthmoving & excavation	• Ripper tine penetration into consolidated regolith
• High-torque bucket/blade articulation & scraping
• Bulk density haul bed dumping & layer dispersal	Matter & Mechanical Work
compactAndShapeSurface	Site leveling	• Laser-guided leveling beacon grade control
• Vibratory compaction for bearing capacity
• Topographical LiDAR tolerance verification	Information & Mechanical Work
Platform Longevity	Surface survival	• Electrostatic dust repulsion on optics & radiators
• Mechanical wiper sweeps & gas-puff nozzle purging
• Hermetic hatch collar & wheel labyrinth seals
• Continuous FDIR & autonomous safe-mode entry	Information & Material Protection
3. Key Components of the Functional Architecture
A. PLEML Feature Model: 

FunctionalFeatureModel.sysml
Mandatory Core Platform (#feature occurrence coreMobilityPlatformFeature):
coreLocomotionControlFeature
corePowerManagementFeature
coreThermalManagementFeature
coreHealthAndFDIRFeature
coreLocalSensingFeature
coreDustMitigationFeature
coreCommunicationsFeature
Variable Feature Groups with assert constraint : XORConstraint:
navigationControlFeature: autonomousNavigationFeature, teleoperatedNavigationFeature, manualCrewPilotedFeature.
crewAccommodationsFeature: uncrewedAutonomousFeature, unpressurizedCrewFeature, pressurizedHabitationECLSSFeature.
powerGenerationFeature: solarArrayGenerationFeature, nuclearRTGGenerationFeature, surfaceGridRechargeFeature.
thermalRegimeFeature: standardThermalFeature, cryogenicColdTrapPreservationFeature, deepPSRHeatingFeature, continuousHighHeatRejectionFeature.
Inter-Feature RequiresConstraint Rules:
onboardLabRequiresPressurizedHabitation: onboardLaboratoryProcessingFeature requires pressurizedHabitationECLSSFeature.
umbilicalRequiresCargoSecuring: infrastructureUmbilicalFeature requires cargoRestraintAndSecuringFeature.
bermBuildingRequiresExcavation: bermBuildingAndStabilizingFeature requires regolithExcavationAndHaulingFeature.
B. Functional Definitions: 

FunctionalDefinitions.sysml
Reusable, typed action def elements defining internal execution flows for:

Locomotion: ProvideSurfaceLocomotion, ExecuteWheeledLocomotion
Guidance & GNC: GuideVehicleMotion, ExecuteAutonomousNavigation, ExecuteTeleoperatedNavigation, ExecuteCrewPilotedNavigation
Power & Thermal: ManageElectricalPower, HarvestSolarEnergy, GenerateNuclearThermalEnergy, RechargeFromSurfaceGrid, ManageThermalBalance, PreserveSamplesCryogenically, ProvideDeepPSRSurvivalHeating, RejectHighFluxSolarHeat
Avionics & Dust: MonitorPlatformHealthAndFDIR, ManageSurfaceDustAndSeals, PerformCommunicationsAndTelemetry
Crew Support & ECLSS: SupportUnpressurizedCrewAccommodations, ProvidePressurizedECLSSAndHabitation
Specialized Payloads: DrillAndAnalyzeVolatilesInSitu, CollectManualEVASamplesWithCrew, ConductOnboardLaboratoryProcessing, HoistAndOffloadCargoPayload, SecureCargoRestraintsAndMonitorStability, EstablishSurfaceInfrastructureUmbilicals, ExcavateAndHaulRegolith, GradeAndCompactSurface, BuildAndStabilizeProtectiveBerm
C. Variability & Architectural Realizations: 

SubArchitectureFunctional.sysml
Declares variation action def elements annotated with @FB FeatureBinding metadata linking to the PLEML features:

NavigationVariationPoint
CrewAccommodationsVariationPoint
PrimaryPowerVariationPoint
ThermalRegimeVariationPoint
SciencePayloadVariationPoint
LogisticsCargoVariationPoint
CivilConstructionVariationPoint
These variation points are synthesized into 5 composite vehicle functional architectures:

LunarTerrainVehicleFunctionalArchitecture (realizes artemisBaseExploration, landingSiteExploration, basicBaseBuilding, isruDemo)
PressurizedRoverFunctionalArchitecture (realizes longTraverse, permanentlyShadowedRegionExploration, lightChasing)
AutonomousCargoHaulerFunctionalArchitecture (realizes isruDeployment, moonBaseCargoMovement)
CivilConstructionVehicleFunctionalArchitecture (realizes terrainPreparation)
RoboticProspectorRoverFunctionalArchitecture (realizes polarVolatilesProspecting)
4. Validation Results
In accordance with the SysML Consistency Validation protocol, the complete repository was validated with the project validator:

powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/validate_model.py --repo-path . --no-viz
Result: 18 of 18 files passed with 0 errors, 0 failures, and 0 warnings.