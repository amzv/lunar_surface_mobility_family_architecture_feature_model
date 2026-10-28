# User
Use the proces in [Physical Feature Realization and Variability Modeling](slashCommand;Physical Feature Realization and Variability Modeling)  to create the physical variability model associated with the surface mobility family architecture based on the functions identified that can achieve the operations in this model. 

# Agent
The physical variability model for the Surface Mobility Family Architecture has been established following the process outlined in the 

Physical Feature Realization and Variability Modeling
 skill.

1. Functional-to-Physical Realization Mapping
Each identified function in 

FunctionalDefinitions.sysml
 that achieves operational scenarios in 

OperationsDefinitions.sysml
 and 

SubArchitectureOps.sysml
 is mapped to physical realization structures:

Domain	Functional Demand (FunctionalDefinitions)	Physical Realizations (PhysicalDefinitions)	Trade-offs & Operational Alignment
Locomotion	ExecuteWheeledLocomotion / ProvideSurfaceLocomotion	• 

WheeledRockerBogieSuspension

• 

MultiAxleActiveSuspension

• 

ContinuousTrackDriveAssembly
Rocker-bogie for passive obstacle traversal (robotic prospector); multi-axle active for high-speed crew/cargo transit; continuous tracks for heavy civil earthmoving.
Guidance & Sensing	ExecuteAutonomousNavigation
ExecuteTeleoperatedNavigation
ExecuteCrewPilotedNavigation	• 

AutonomousPerceptionSuite

• 

TeleoperationAvionicsSuite

• 

CrewCockpitControlConsole
LiDAR/stereo camera suite for uncrewed autonomy; low-latency teleoperation for supervisory control; cockpit hand-controllers and HUDs for suited crew.
Primary Power	HarvestSolarEnergy
GenerateNuclearThermalEnergy
RechargeFromSurfaceGrid	• 

ArticulatingSolarArrayWing

• 

RadioisotopeThermoelectricGenerator

• 

SurfaceGridRechargeInterface
Deployable PV wings for circum-polar illumination; RTG for perpetual operation in dark PSRs; high-power umbilical/inductive interfaces for base recharge.
Thermal & Cryo	ManageThermalBalance
PreserveSamplesCryogenically
ProvideDeepPSRSurvivalHeating
RejectHighFluxSolarHeat	• 

PassiveLoopThermalRadiator

• 

CryogenicStirlingDewarSystem

• 

RadioisotopeHeaterLoopAssembly

• 

SteerableRadiatorPCMSystem
Passive fluid loops for diurnal balance; Stirling cryocoolers for <40 K volatile core preservation; RHU loops for PSR cold survival; steerable PCM radiators for continuous sunlit sprint.
Habitation & Deck	StandaloneUncrewedOperation
SupportUnpressurizedCrewAccommodations
ProvidePressurizedECLSSAndHabitation	• 

UncrewedEquipmentDeck

• 

OpenCockpitSuitedCrewStation

• 

PressurizedMonocoqueCabin
Minimal mass equipment decks for robotic assets; open cockpit with suit PLSS charging for LTV sorties; hermetic cabin with closed-loop ECLSS for multi-week expeditions.
Science Payloads	DrillAndAnalyzeVolatilesInSitu
CollectManualEVASamplesWithCrew
ConductOnboardLaboratoryProcessing	• 

RoboticArmAndDrillRig

• 

EVASampleToolRackAndCanisters

• 

IntravehicularAnalyticalGlovebox
Rotary-percussive coring arm and spectrometer; exterior tool racks and sample return carriers; pressurized nitrogen-purged science glovebox.
Logistics Payloads	HoistAndOffloadCargoPayload
SecureCargoRestraintsAndMonitorStability
EstablishSurfaceInfrastructureUmbilicals	• 

ArticulatedCargoCraneAndWinch

• 

AutomatedCargoTieDownBed

• 

RoboticUmbilicalMatingArm
Articulated crane for lander offloading; motorized kinematic tie-down flatbed with axle load cells; vision-guided compliant fluid/power umbilical mating.
Civil Payloads	ExcavateAndHaulRegolith
GradeAndCompactSurface
BuildAndStabilizeProtectiveBerm	• 

ExcavatorBladeAndHaulBed

• 

GradingBladeAndCompactorRoller

• 

BermStackerAndMicrowaveSinterer
Dozer blade, rippers, and hydraulic tip bed; laser-guided grading scraper and vibratory compaction roller; regolith stacker arm and microwave ceramic sintering horn.
2. Physical Architecture Models Created


PhysicalFeatureModel.sysml
:

Encodes #featureTree occurrence surfaceMobilityPhysicalFeatureTree : FeatureTree using PLEML.
Defines mutually exclusive physical realization alternatives through XORConstraint groups across Locomotion, Navigation Sensing, Power Generation, Thermal Control, Crew Accommodations, and Mission Tooling.


PhysicalDefinitions.sysml
:

Lean SysML v2 part def components representing physical mechanisms.
Allocates functional actions from FunctionalDefinitions to physical parts using perform action.
Includes shared core components: 

PowerDistributionAndBatteryUnit
, 

AvionicsAndFDIRComputer
, 

DustProtectionAndPurgeSystem
, and 

ProximityAndRelayCommsPackage
.


SubArchitecturePhysical.sysml
:

Declares variation part def elements for each physical subsystem with variant part members bound via @FB FeatureBinding to PhysicalFeatureModel.
Establishes the generic reference platform 

SurfaceMobilityPhysicalPlatform
 and concrete vehicle platform definitions:


LunarTerrainVehiclePhysicalPlatform


PressurizedRoverPhysicalPlatform


AutonomousCargoHaulerPhysicalPlatform


CivilConstructionVehiclePhysicalPlatform


RoboticProspectorRoverPhysicalPlatform


Product Line/Physical/README.md
:

Comprehensive technical documentation detailing the Level 4 physical layer, functional-to-physical mapping rationale, PLEML feature structure, and validation instructions.
3. Model Consistency & Validation Status
The models were validated using the configured Python environment (C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe) via the SysML v2 Jupyter kernel validator:

powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/validate_model.py --repo-path .
Result: 21/21 packages passed with 0 errors.
Generated Visualizations:
viz_PhysicalFeatureModel_tree.svg
viz_PhysicalDefinitions_tree.svg
viz_SubArchitecturePhysical_tree.svg