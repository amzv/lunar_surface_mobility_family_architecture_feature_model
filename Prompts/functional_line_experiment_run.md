# User
Use [Functional Feature Decomposition & Variability Modeling](slashCommand;Functional Feature Decomposition & Variability Modeling) to create the functional variability model associated with the surface mobility family architecture based on the operational descriptions in this model. Make sure to reason through possible functions that are not evident from the operations but that are necessary in the vehicle family. 

# Agent
The functional variability model for the Surface Mobility Vehicle Family Architecture has been developed following the Functional Feature Decomposition & Variability Modeling skill and validated with the local SysML v2 kernel.

1. Functional Architecture Package Structure

The functional layer (Level 3) is organized under Product Line/Functional/:

Product Line/Functional/
├── FunctionalFeatureModel.sysml    # PLEML Feature Tree (Core & Variable features with XOR/Requires constraints)
├── FunctionalDefinitions.sysml     # Reusable action def elements specifying transformations of Energy, Info, & Matter
├── SubArchitectureFunctional.sysml # variation action def variation points, @FB bindings, & 11 composite architectures
└── README.md                       # Architecture documentation and traceability matrix
2. Reasoning Through Non-Evident (Supporting / Background) Functions

While the operational scenarios in OperationsDefinitions.sysml define high-level mission tasks ("travel to site", "retrieve samples", "ingress vehicle"), the physical realities of operating surface mobility platforms on planetary surfaces require critical underlying functions that are not explicitly stated in operational descriptions:

Power Management & Multi-Bus Power Conditioning (ManageElectricalPower):
Beyond simple "battery charging", real-time operation requires continuous voltage conversion (high-voltage traction bus vs. low-voltage avionics/payload buses), solid-state circuit breaker protection, depth-of-discharge monitoring, and power operating mode transitions (peak traverse, science, hibernation, and safe survival).
Thermal Regulation & Extreme Survival (RegulateThermalEnvironment, SpecializeThermalEnvironment):
In environments ranging from sub-40 K in Permanently Shadowed Regions (PSRs) to continuous high-flux solar exposure along elevated ridges, the vehicle must actively collect and transport internal heat via pumped loops, reject heat into deep space via radiators/phase change material (PCM) heat sinks, or inject survival heat (RHUs and patch heaters) to prevent battery freezing and lubricant solidification.
Multi-Modal State Estimation & Sensor Fusion (EstimateVehicleState):
In GPS-denied environments, both autonomous navigation and piloted driving depend on continuous state estimation: fusing IMU angular rates, wheel encoders, and visual/LIDAR odometry into 6-DOF pose estimates and dynamic digital elevation models (DEM) to evaluate terrain slopes, wheel slip, and rollover margins.
Environmental Hazard Mitigation & Rotary Sealing (ProtectAgainstEnvironmentalHazards):
Abrasive, electrostatically charged lunar regolith rapidly degrades unsealed mechanisms. Vehicles require dynamic labyrinth seals and magnetic fluid barriers on drive actuators, electrostatic dust mitigation on optical windows and radiators, and structural suspension damping for shock absorption.
System-Level FDIR & Autonomous Safe-Hold (ManageFaultsAndSafety):
Surface vehicles operate under communications delay or shadowing. Autonomous limit checking, subsystem isolation, and automatic transition to safe-hold modes are necessary to prevent catastrophic loss of mission or crew.
Pressurized Life Support & Shirt-Sleeve Habitation (SupportPressurizedHabitationAction):
Multi-day expeditions require closed-loop metabolic support: atmospheric partial-pressure regulation (
𝑂
2
/
𝑁
2
O
2
	​

/N
2
	​

), regenerable amine 
𝐶
𝑂
2
CO
2
	​

 scrubbing, humidity condensation, potable water recycling, vacuum waste collection, and suitport dust isolation.
Cryogenic Volatile Preservation (ContainCryogenicVolatilesAction):
Volatile samples (water ice, methane, organics) collected from PSR cold traps sublimate if heated above 90 K. Containment requires vacuum-jacketed cryogenic dewars and knife-edge hermetic seals to maintain volatile phase integrity.
3. Summary of the PLEML Feature Model & Constraints

In FunctionalFeatureModel.sysml, the #featureTree occurrence functionalFeatureTree : FeatureTree defines:

Mandatory Core Features:
coreMobilityLocomotionFeature
corePowerManagementFeature
coreThermalRegulationFeature
coreVehicleStateEstimationFeature
coreCommunicationsFeature
coreEnvironmentalProtectionFeature
coreFaultManagementFeature
Variation Points (XOR Constraints):
navigationModeFeature: autonomousNavigationFeature XOR teleoperatedNavigationFeature XOR crewedManualPilotingFeature
crewHabitationModeFeature: unpressurizedCrewSortieFeature XOR pressurizedCabinHabitationFeature XOR uncrewedAutonomousFeature
powerGenerationModeFeature: solarPhotovoltaicGenerationFeature XOR surfaceInfrastructureGridFeature XOR radioisotopeEndurancePowerFeature
thermalSpecializationModeFeature: extremeCryogenicHeatingFeature XOR continuousSolarRejectionFeature XOR balancedSortieThermalFeature
missionWorkPayloadFeature: fieldGeologySamplingFeature XOR heavyCargoHandlingFeature XOR terrainModificationCivilFeature XOR deepVolatilesProspectingFeature XOR infrastructureDeploymentFeature
samplePreservationModeFeature: unconditionedSampleStowageFeature XOR refrigeratedSamplePreservationFeature XOR cryogenicVolatileContainmentFeature
Inter-Feature Dependencies (Requires Constraints):
deepDrillRequiresCryoPreservation: deepVolatilesProspectingFeature REQUIRES cryogenicVolatileContainmentFeature
deepDrillRequiresCryoThermal: deepVolatilesProspectingFeature REQUIRES extremeCryogenicHeatingFeature
4. Traceability to Operational Scenarios

In SubArchitectureFunctional.sysml, all 11 operational scenarios from SubArchitectureOps.sysml are realized by composite functional architectures:

Operational Scenario Variant	Composite Functional Architecture	Navigation	Habitation	Thermal	Payload Work	Preservation
artemisBaseExploration	ArtemisBaseExplorationFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Field Geology	Unconditioned
landingSiteExploration	LandingSiteExplorationFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Field Geology	Unconditioned
basicBaseBuilding	BasicBaseBuildingFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Infrastructure Service	N/A
permanentlyShadowedRegionExploration	PermanentlyShadowedRegionExplorationFunctionalArchitecture	Auto / Piloted	Pressurized	Extreme Cryo	Field Geology	Cryogenic Volatile
longTraverse	LongTraverseFunctionalArchitecture	Auto / Piloted	Pressurized	Balanced	Field Geology	Refrigerated
lightChasing	LightChasingFunctionalArchitecture	Auto / Piloted	Pressurized	Continuous Solar	Field Geology	N/A
isruDemo	ISRUDemoFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Infrastructure Service	N/A
isruDeployment	ISRUDeploymentFunctionalArchitecture	Autonomous	Uncrewed	Balanced	Heavy Cargo	N/A
moonBaseCargoMovement	MoonBaseCargoMovementFunctionalArchitecture	Autonomous	Uncrewed	Balanced	Heavy Cargo	N/A
terrainPreparation	TerrainPreparationFunctionalArchitecture	Auto / Teleop	Uncrewed	Balanced	Civil Earthmoving	N/A
polarVolatilesProspecting	PolarVolatilesProspectingFunctionalArchitecture	Autonomous	Uncrewed	Extreme Cryo	Deep Drill & Spec	Cryogenic Volatile
5. Verification & Validation Result

Executed validation using UTILITY/scripts/validate_model.py:

Repository Status: 18 of 18 packages passed with 0 errors.
Generated Visualizations:
UTILITY/scripts/output/viz_FunctionalFeatureModel_tree.svg
UTILITY/scripts/output/viz_FunctionalDefinitions_tree.svg
UTILITY/scripts/output/viz_SubArchitectureFunctional_tree.svg

