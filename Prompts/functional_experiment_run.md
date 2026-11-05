# User
Use [Functional Feature Decomposition & Variability Modeling](slashCommand;Functional Feature Decomposition & Variability Modeling) to create the functional variability model associated with the surface mobility family architecture based on the operational descriptions in this model. Make sure to reason through possible functions that are not evident from the operations but that are necessary in the vehicle family.

# Agent
The baseline validation of existing models is underway; standing by for its completion.

I have launched the full model validation including the newly generated functional feature model, definitions, and architectures, and will verify the results as soon as the kernel execution completes.

The functional variability model and functional architecture for the Surface Mobility Vehicle Family Architecture have been developed following the Functional Feature Decomposition & Variability Modeling skill and validated with the local SysML v2 kernel.

1. Functional Architecture Package Structure

The functional architecture layer (Level 3) has been established under Product Line/Functional/:

Product Line/Functional/
├── FunctionalFeatureModel.sysml    # PLEML Feature Tree (Core & Variable features with XOR/Requires constraints)
├── FunctionalDefinitions.sysml     # Reusable action def elements specifying transformations of Energy, Info, & Matter
├── SubArchitectureFunctional.sysml # variation action def variation points, @FB bindings, & 11 composite architectures
└── README.md                       # Architecture documentation and traceability mapping
2. Reasoning Through Non-Evident (Supporting / Background) Functions

While operational scenarios in OperationsDefinitions.sysml specify mission-level outcomes ("travel to designated site", "retrieve samples", "deploy equipment", "ingress vehicle"), the physical and environmental realities of operating vehicles on planetary surfaces demand fundamental underlying functions that are not explicitly visible in the operational flows:

Power Management & Multi-Bus Power Conditioning (ManageElectricalPower):
Rationale: Operations mention "recharging" or "battery", but real-time mobility requires continuous DC-DC conversion (high-voltage 300 V traction bus vs. low-voltage 28 V avionics and 120 V ECLSS/payload buses), state-of-charge calculation, cell balancing, solid-state circuit breaking, and autonomous power mode transitions (peak drive, low-power science, hibernation, and survival safe-hold).
Thermal Homeostasis & Extreme Survival (RegulateThermalEnvironment, SpecializeThermalEnvironment):
Rationale: The lunar surface experiences extremes from sub-40 K in Permanently Shadowed Regions (PSRs) to continuous solar radiation on polar ridges. The vehicle must actively circulate heat transfer fluids via pumped loops, reject excess heat through variable-emittance radiators and Phase Change Material (PCM) sinks, or inject auxiliary survival heat (patch heaters and RHUs) to prevent battery freezing and lubricant solidification.
Multi-Modal State Estimation & Sensor Fusion (EstimateVehicleState):
Rationale: In GPS-denied environments, both autonomous navigation and manual astronaut driving require continuous 6-DOF pose estimation. The vehicle must fuse IMU angular rates, wheel odometry, visual odometry, and LIDAR range scanning into dynamic Digital Elevation Models (DEM) to estimate terrain slip, slopes, and rollover margins.
Environmental Hazard Mitigation & Rotary Sealing (ProtectAgainstEnvironmentalHazards):
Rationale: Lunar regolith is un-eroded, highly abrasive, jagged, and electrostatically charged. Exposed actuators and drive joints require dynamic labyrinth seals and magnetic fluid barriers, while optical windows and radiators require electrostatic dust mitigation waves or mechanical sweepers.
System-Level FDIR & Autonomous Safe-Hold (ManageFaultsAndSafety):
Rationale: Surface vehicles operate under communications delay or terrain shadowing. Continuous threshold monitoring, bus fault isolation, load shedding, and automatic transition to safe-hold modes are necessary to preserve vehicle health and crew safety.
Pressurized Life Support & Shirt-Sleeve Habitation (SupportPressurizedHabitationAction):
Rationale: Extended multi-day traverses require closed-loop Environmental Control and Life Support (ECLSS): two-gas atmospheric regulation (
𝑝
𝑂
2
/
𝑝
𝑁
2
p
O
2
	​

	​

/p
N
2
	​

	​

), regenerable amine 
𝐶
𝑂
2
CO
2
	​

 scrubbing, humidity condensation, potable water recovery, vacuum waste collection, and suitport dust isolation.
Cryogenic Volatile Preservation (ContainCryogenicVolatilesAction):
Rationale: Polar volatile and ice-cemented regolith cores sublimate if heated above 90 K. Containment requires active or passive vacuum-jacketed cryogenic dewars and knife-edge hermetic seals to preserve scientific fidelity.
3. PLEML Feature Model & Variability (FunctionalFeatureModel.sysml)

The #featureTree occurrence functionalFeatureTree : FeatureTree defines:

Core Features (Mandatory across the entire vehicle family):

coreMobilityLocomotionFeature
corePowerManagementFeature
coreThermalRegulationFeature
coreVehicleStateEstimationFeature
coreCommunicationsFeature
coreEnvironmentalProtectionFeature
coreFaultManagementFeature

Variation Points (XORConstraint):

navigationModeFeature: autonomousNavigationFeature XOR teleoperatedNavigationFeature XOR crewedManualPilotingFeature
crewHabitationModeFeature: unpressurizedCrewSortieFeature XOR pressurizedCabinHabitationFeature XOR uncrewedAutonomousFeature
powerGenerationModeFeature: solarPhotovoltaicGenerationFeature XOR surfaceInfrastructureGridFeature XOR radioisotopeEndurancePowerFeature
thermalSpecializationModeFeature: extremeCryogenicHeatingFeature XOR continuousSolarRejectionFeature XOR balancedSortieThermalFeature
missionWorkPayloadFeature: fieldGeologySamplingFeature XOR heavyCargoHandlingFeature XOR terrainModificationCivilFeature XOR deepVolatilesProspectingFeature XOR infrastructureDeploymentFeature
samplePreservationModeFeature: unconditionedSampleStowageFeature XOR refrigeratedSamplePreservationFeature XOR cryogenicVolatileContainmentFeature

Cross-Tree Dependencies (RequiresConstraint):

deepDrillRequiresCryoPreservation: deepVolatilesProspectingFeature REQUIRES cryogenicVolatileContainmentFeature
deepDrillRequiresCryoThermal: deepVolatilesProspectingFeature REQUIRES extremeCryogenicHeatingFeature
4. Traceability to Operational Scenarios (SubArchitectureFunctional.sysml)

All 11 operational scenario variants from SubArchitectureOps.sysml are realized by dedicated composite functional architectures, incorporating both core functions and variation points bound via @FB metadata:

Operational Scenario Variant	Realizing Functional Architecture	Navigation Mode	Habitation Mode	Thermal Mode	Mission Work Tool	Preservation
artemisBaseExploration	ArtemisBaseExplorationFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Field Geology	Unconditioned
landingSiteExploration	LandingSiteExplorationFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Field Geology	Unconditioned
basicBaseBuilding	BasicBaseBuildingFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Infrastructure Svc	N/A
permanentlyShadowedRegionExploration	PermanentlyShadowedRegionExplorationFunctionalArchitecture	Auto / Piloted	Pressurized	Extreme Cryo	Field Geology	Cryogenic Volatile
longTraverse	LongTraverseFunctionalArchitecture	Auto / Piloted	Pressurized	Balanced	Field Geology	Refrigerated
lightChasing	LightChasingFunctionalArchitecture	Auto / Piloted	Pressurized	Continuous Solar	Field Geology	N/A
isruDemo	ISRUDemoFunctionalArchitecture	Piloted / Auto	Unpressurized	Balanced	Infrastructure Svc	N/A
isruDeployment	ISRUDeploymentFunctionalArchitecture	Autonomous	Uncrewed	Balanced	Heavy Cargo	N/A
moonBaseCargoMovement	MoonBaseCargoMovementFunctionalArchitecture	Autonomous	Uncrewed	Balanced	Heavy Cargo	N/A
terrainPreparation	TerrainPreparationFunctionalArchitecture	Auto / Teleop	Uncrewed	Balanced	Civil Earthmoving	N/A
polarVolatilesProspecting	PolarVolatilesProspectingFunctionalArchitecture	Autonomous	Uncrewed	Extreme Cryo	Deep Drill & Spec	Cryogenic Volatile
5. Model Validation

The complete product line model was validated using UTILITY/scripts/validate_model.py:

Kernel Compilation: 18 of 18 files passed with 0 errors and 0 warnings.
Vector Diagrams Generated:
viz_FunctionalFeatureModel_tree.svg
viz_FunctionalDefinitions_tree.svg
viz_SubArchitectureFunctional_tree.svg