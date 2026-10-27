# User
Use the process outlined in[Functional Decomposition and Variability Modeling](slashCommand;Functional Decomposition and Variability Modeling)  to create the models for the Product Line associated with the surface mobility family architecture based on the operational descriptions in this model

# Agent
See files +
The three-stage engineering progression from operational reasoning to functional decomposition, feasibility traceability, and 150% reference feature modeling for the Surface Mobility Family Architecture has been executed in accordance with the 

Functional Decomposition and Feature Modeling
 skill.

Step 1: Operational Reasoning & Functional Decomposition
Based on the operational scenarios defined in 

OperationsDefinitions.sysml
 and 

SubArchitectureOps.sysml
 (spanning local sorties, multi-day pressurized habitation, PSR cold-trap exploration, logistics transport, surface construction, and robotic prospecting), the required functional capabilities are delineated into six key variation points:

Locomotion Mobility: Short-range local sorties within walk-back range, multi-day regional habitation transit, extreme cryogenic (<40 K) permanently shadowed region (PSR) mobility, heavy cargo haulage, civil earthmoving manipulation, and robotic prospecting.
Guidance, Navigation & Control: Manual crew-piloted driving, autonomous waypoint navigation with hazard avoidance, and remote teleoperation.
Habitation & Life Support: Ambient open-air EVA spacesuit support vs. closed-cabin shirt-sleeve ECLSS.
Payload Handling & Logistics: Light sample/tool carriage, automated pallet handling, heavy asset offloading with umbilical hookup, and regolith excavation/grading.
Science & Prospecting: Ambient surface rock/core collection, 1-meter rotary-percussive cryogenic drilling, hermetic cryogenic sample preservation, in-situ analytical spectrometry, and onboard laboratory glovebox triage.
Crew Surface Access: Unpressurized direct walk-up step access vs. pressurized suitport docking / airlock access with dust mitigation.
Step 2: Feasible Function Identification via Traceability
Feasibility between operational operating envelopes and functional action definitions is established directly on the operational scenario subjects in 

OperationsDefinitions.sysml
 using SysML v2 perform action allocations:



BasicCrewedScientificTraverse
: subject crewedVehicle performs 

ExecuteLocalSortieMobility
, 

NavigateViaCrewManualPiloting
, 

NavigateViaAutonomousWayfinding
, 

SupportUnpressurizedCrewEVA
, 

CollectSurfaceGeologicalSamples
, and 

IngressEgressUnpressurizedStation
.


BasicCrewedUtilityTraverse
: subject crewedVehicle performs local sortie mobility, autonomous wayfinding, EVA support, 

TransferAndStowPalletizedCargo
, and unpressurized step access.


ExtendedCrewedScientificTraverse
: subject crewedVehicle performs 

ExecuteRegionalHabitationMobility
, 

ExecuteExtremeColdPSRMobility
, 

SustainPressurizedCabinHabitation
, 

PreserveCryogenicVolatileSamples
, 

TriageAndAnalyzeSamplesInOnboardLab
, and 

IngressEgressPressurizedAirlockSuitport
.


BasicLogisticsTransport
: subject uncrewedVehicle performs 

ExecuteHeavyCargoHaulageMobility
, 

NavigateViaRemoteTeleoperation
, autonomous wayfinding, pallet handling, and 

OffloadHeavyAssetAndConnectUmbilicals
.


ConstructionActivity
: subject constructionVehicle performs 

ExecuteCivilTerrainManipulationMobility
, autonomous wayfinding, teleoperation, and 

ExcavateGradeAndCompactRegolith
.


UncrewedScientificTraverse
: subject uncrewedVehicle performs 

ExecuteRoboticProspectingMobility
, autonomous wayfinding, teleoperation, 

DrillDeepSubsurfaceCryogenicCore
, 

PerformInSituAnalyticalSpectrometry
, and cryogenic sample preservation.
Step 3: 150% Reference Feature Models Created
Target 1: 

Product Line/Functional/functional_features.sysml
Canonical PLEML Feature Model: Defines 

SurfaceMobilityFunctionalFeatureModel
 with #featureTree functionalFeatureTree :> featureTrees, configuring 6 variation points: locomotionFunctionKind[1], navigationControlKind[1], habitationFunctionKind[0..1], payloadHandlingKind[0..1], scienceExplorationKind[0..1], and crewAccessKind[0..1].
150% Functional Architecture: Declares 

SurfaceMobilityFunction
 containing SysML v2 variation action points: executeLocomotion, guideAndNavigate, provideLifeSupportAndHabitation, handlePayloadAndLogistics, conductScienceAndProspecting, and accommodateCrewAccess.
Mandatory Feature Bindings: Contains 22 machine-traceable #FeatureBinding dependency from ... to ...; links binding every variant action to its corresponding feature in the tree.
Target 2: 

Product Line/Physical/physical_features.sysml
Canonical PLEML Feature Model: Defines 

SurfaceMobilityPhysicalFeatureModel
 organizing physical hardware alternatives across running gear, control suites, crew accommodations, access mechanisms, cargo tooling, science payloads, and power/thermal systems.
Physical Part Definitions & Allocations: Declares abstract technical components specialized by concrete realization parts, allocating realized functions via perform action:


LightweightSortieChassis
 (perform action sortieLocomotion)


MultiAxleHabitationChassis
 (perform action habitationLocomotion)


HeavyCargoHaulerChassis
 (perform action haulageLocomotion)


HighTractionConstructionChassis
 (perform action civilLocomotion)


RoboticProspectingChassis
 (perform action prospectingLocomotion)


PressurizedHabitationModule
 (perform action cabinHabitation)


RotaryPercussiveCryoDrill
 (perform action subDrilling), etc.
150% Reference Physical Platform: Defines 

SurfaceMobilityPlatform
 (:> MassedComponent) with SysML v2 variation part points.
Mandatory Feature Bindings: Declares 24 #FeatureBinding dependency from ... to ...; links connecting physical variant parts to physical features.
Step 4: Verification & Validation
Deterministic Kernel Validation: Executed validate_model.py across all 15 models in the repository. All 15 passed with 0 errors and generated standalone SVG tree visualizations:


viz_functional_features_tree.svg


viz_physical_features_tree.svg
Nomograph Knowledge Graph Indexing: Refreshed .nomograph/index.json using sysml index ., indexing 1,127 elements and 3,606 semantic relationships with zero broken model bindings.
