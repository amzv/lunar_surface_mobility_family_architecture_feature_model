package SubArchitectureFunctional {
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;
    private import PLEML::*;
    private import FunctionalFeatureModel::*;
    private import FunctionalDefinitions::*;
    private import OperationsDefinitions::*;
    private import SubArchitectureOps::*;

    doc /* SubArchitectureFunctional Package.
           Contains the functional variation points, variant functional actions bound to PLEML features,
           and composite functional architectures realizing the 11 operational scenarios of the
           Surface Mobility Vehicle Family Architecture. */

    // =========================================================================
    // Functional Variation Points
    // =========================================================================

    variation action def NavigationVariationPoint {
        doc /* Variation point defining available vehicle guidance and navigation control modes. */

        @FB { featureName = "autonomousNavigationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action autonomousNavigation : AutonomousNavigationAction;

        @FB { featureName = "teleoperatedNavigationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action teleoperatedNavigation : TeleoperatedNavigationAction;

        @FB { featureName = "crewedManualPilotingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action crewedManualPiloting : CrewPilotedNavigationAction;
    }

    variation action def CrewAccommodationVariationPoint {
        doc /* Variation point defining the level of crew accommodation and life support. */

        @FB { featureName = "unpressurizedCrewSortieFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action unpressurizedSortie : SupportUnpressurizedSortieAction;

        @FB { featureName = "pressurizedCabinHabitationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action pressurizedHabitation : SupportPressurizedHabitationAction;

        @FB { featureName = "uncrewedAutonomousFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action uncrewedRoboticPlatform : ManageUncrewedAutonomousPlatformAction;
    }

    variation action def PowerGenerationVariationPoint {
        doc /* Variation point defining the method of electrical power acquisition and conversion. */

        @FB { featureName = "solarPhotovoltaicGenerationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action solarGeneration : GenerateSolarPowerAction;

        @FB { featureName = "surfaceInfrastructureGridFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action gridPowerInterface : ReceiveSurfaceGridPowerAction;

        @FB { featureName = "radioisotopeEndurancePowerFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action radioisotopePower : GenerateRadioisotopePowerAction;
    }

    variation action def ThermalManagementVariationPoint {
        doc /* Variation point defining environmental thermal specialization. */

        @FB { featureName = "extremeCryogenicHeatingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action extremeCryogenicHeating : RegulateExtremeCryogenicThermalAction;

        @FB { featureName = "continuousSolarRejectionFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action continuousSolarRejection : RejectHighSolarThermalAction;

        @FB { featureName = "balancedSortieThermalFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action balancedSortieThermal : RegulateStandardThermalAction;
    }

    variation action def MissionPayloadVariationPoint {
        doc /* Variation point defining specialized mission work tools and physical manipulation. */

        @FB { featureName = "fieldGeologySamplingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action fieldGeologySampling : SampleSurfaceGeologyAction;

        @FB { featureName = "heavyCargoHandlingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action heavyCargoHandling : TransferAndSecureCargoAction;

        @FB { featureName = "terrainModificationCivilFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action terrainModificationCivil : ModifyTerrainAndRegolithAction;

        @FB { featureName = "deepVolatilesProspectingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action deepVolatilesProspecting : ProspectDeepVolatilesAction;

        @FB { featureName = "infrastructureDeploymentFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action infrastructureDeployment : ServiceSurfaceInfrastructureAction;
    }

    variation action def SamplePreservationVariationPoint {
        doc /* Variation point defining conditioning and containment for collected scientific samples. */

        @FB { featureName = "unconditionedSampleStowageFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action unconditionedStowage : StowUnconditionedSamplesAction;

        @FB { featureName = "refrigeratedSamplePreservationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action refrigeratedPreservation : PreserveRefrigeratedSamplesAction;

        @FB { featureName = "cryogenicVolatileContainmentFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action cryogenicVolatileContainment : ContainCryogenicVolatilesAction;
    }

    // =========================================================================
    // Composite Functional Architectures
    // Realizing the 11 Operational Scenarios in SubArchitectureOps
    // =========================================================================

    // -------------------------------------------------------------------------
    // 1. Artemis Base Exploration Functional Architecture
    // -------------------------------------------------------------------------
    action def ArtemisBaseExplorationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration.
               Functional architecture for unpressurized crewed scientific sorties within walk-back range 
               of the established Artemis Base Camp. */

        // Core Functions
        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        // Selected Variation Points
        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;
        action samplePreservation : SamplePreservationVariationPoint;

        first start;
        then action executePositioning {
            doc /* Reposition vehicle close to Artemis Base Camp airlock via teleoperation or autonomous nav. */
            action performNav : NavigationVariationPoint;
        }
        then action supportSuitedIngress {
            doc /* Secure suited crew in open seats, verify foot restraints, and connect suit telemetry umbilicals. */
            action crewAccommodate : CrewAccommodationVariationPoint;
        }
        then action conductSortieTraverse {
            doc /* Drive to designated exploration sites, continuously checking battery and suit walk-back margins. */
            action driveMobility : ProvideTractionAndLocomotion;
            action estimateState : EstimateVehicleState;
            action monitorSafety : ManageFaultsAndSafety;
        }
        then action executeGeologicalSampling {
            doc /* Collect lunar regolith and rock samples at exploration stations. */
            action collectRock : MissionPayloadVariationPoint;
            action stowSample : SamplePreservationVariationPoint;
        }
        then action returnAndDebarkBase {
            doc /* Return to Artemis Base Camp habitat and disconnect crew restraints. */
            action driveReturn : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 2. Landing Site Exploration Functional Architecture
    // -------------------------------------------------------------------------
    action def LandingSiteExplorationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::landingSiteExploration.
               Functional architecture for early-Artemis crewed sorties confined to the immediate 
               landing vicinity of the Human Landing System (HLS). */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;
        action samplePreservation : SamplePreservationVariationPoint;

        first start;
        then action egressFromHLSVicinity {
            doc /* Position vehicle at the base of the HLS descent ladder and embark astronauts. */
            action crewIngress : CrewAccommodationVariationPoint;
        }
        then action executeLocalSortie {
            doc /* Traverse local terrain around the lander to observe landing blast effects and collect regolith. */
            action driveMobility : ProvideTractionAndLocomotion;
            action sampleRegolith : MissionPayloadVariationPoint;
            action stowSample : SamplePreservationVariationPoint;
        }
        then action returnToHLS {
            doc /* Return crew directly to the HLS ingress ladder. */
            action driveBack : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 3. Basic Base Building Functional Architecture
    // -------------------------------------------------------------------------
    action def BasicBaseBuildingFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::basicBaseBuilding.
               Functional architecture for crew-assisted assembly, placement, and utility integration 
               for Artemis Base Camp infrastructure. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;

        first start;
        then action loadEquipmentAndIngress {
            doc /* Outfit platform with utility deployment gear, cable reels, and suited crew. */
            action crewRestraint : CrewAccommodationVariationPoint;
        }
        then action transitToBuildSite {
            doc /* Drive platform carrying tools and cables to infrastructure construction site. */
            action driveTransit : ProvideTractionAndLocomotion;
            action navPlanning : NavigationVariationPoint;
        }
        then action deployAndIntegrateInfrastructure {
            doc /* Unspool cables, position utility junction boxes, and connect power umbilicals. */
            action serviceUtilities : MissionPayloadVariationPoint;
        }
        then action returnToHabitat {
            doc /* Return crew to base habitat or staging facility. */
            action driveHome : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 4. Permanently Shadowed Region Exploration Functional Architecture
    // -------------------------------------------------------------------------
    action def PermanentlyShadowedRegionExplorationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::permanentlyShadowedRegionExploration.
               Functional architecture for pressurized multi-day expeditions into Permanently Shadowed 
               Regions (PSRs) to investigate water ice and volatile traps under extreme cryogenic conditions. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;
        action samplePreservation : SamplePreservationVariationPoint;

        first start;
        then action preparePressurizedCabinAndIngress {
            doc /* Pre-departure ECLSS verification, shirt-sleeve ingress, and cabin seal check. */
            action habitatSupport : CrewAccommodationVariationPoint;
            action thermalPrep : ThermalManagementVariationPoint;
        }
        then action traverseToPSRCraterRim {
            doc /* Autonomous and crew-piloted transit to the lip of the permanently shadowed crater. */
            action navTransit : NavigationVariationPoint;
            action driveChassis : ProvideTractionAndLocomotion;
        }
        then action descendIntoCryogenicShadow {
            doc /* Navigate into sub-40 K darkness using active LIDAR and engaging survival heating loops. */
            action cryoHeating : ThermalManagementVariationPoint;
            action lidarNav : NavigationVariationPoint;
            action stateEst : EstimateVehicleState;
        }
        then action conductColdTrapSampling {
            doc /* Collect volatile ice cores, hermetically seal in cryogenic dewars (<90 K). */
            action extractCore : MissionPayloadVariationPoint;
            action cryoPreserve : SamplePreservationVariationPoint;
        }
        then action egressPSRAndReturn {
            doc /* Climb out of crater and return crew and frozen samples safely to base habitat. */
            action driveAscent : ProvideTractionAndLocomotion;
            action safeECLSS : CrewAccommodationVariationPoint;
        }
    }

    // -------------------------------------------------------------------------
    // 5. Long Traverse Functional Architecture
    // -------------------------------------------------------------------------
    action def LongTraverseFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::longTraverse.
               Functional architecture for extended regional multi-week scientific expeditions 
               traversing hundreds of kilometers outside the South Pole operations zone. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;
        action samplePreservation : SamplePreservationVariationPoint;

        first start;
        then action outfitLongDurationExpedition {
            doc /* Load consumables, verify closed-loop water/O2 recycling, and calibrate avionics. */
            action eclssInit : CrewAccommodationVariationPoint;
            action powerCheck : ManageElectricalPower;
        }
        then action executeDailyTraverseCycle {
            doc /* Repeated daily cycle of crew morning hygiene, long-range driving, surface EVA, 
                   onboard science analysis in glovebox, data downlink, and crew sleep period. */
            action driveCrossCountry : ProvideTractionAndLocomotion;
            action autoNav : NavigationVariationPoint;
            action geologyWork : MissionPayloadVariationPoint;
            action preserveSamples : SamplePreservationVariationPoint;
            action cabinLiving : CrewAccommodationVariationPoint;
            action commsDownlink : ManageCommunicationsAndData;
        }
        then action returnToPrimaryOutpost {
            doc /* Return to primary base habitat and transfer curated sample collection. */
            action driveReturn : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 6. Light Chasing Functional Architecture
    // -------------------------------------------------------------------------
    action def LightChasingFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::lightChasing.
               Functional architecture for multi-day pressurized traverses synchronized with 
               illuminated topographic ridges to maintain continuous solar power. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;

        first start;
        then action initializeSolarTracking {
            doc /* Align articulated solar arrays with low-elevation rotating lunar sun. */
            action sunTracking : PowerGenerationVariationPoint;
            action thermalRadiators : ThermalManagementVariationPoint;
        }
        then action navigateIlluminatedCorridor {
            doc /* Drive along elevated ridge paths while rejecting continuous high solar flux. */
            action driveRidges : ProvideTractionAndLocomotion;
            action navPlanning : NavigationVariationPoint;
            action solarRejection : ThermalManagementVariationPoint;
            action cabinHabitation : CrewAccommodationVariationPoint;
        }
        then action executeRidgeScience {
            doc /* Conduct heliophysics and solar wind observations from elevated vantage points. */
            action scienceWork : MissionPayloadVariationPoint;
        }
    }

    // -------------------------------------------------------------------------
    // 7. ISRU Demo Functional Architecture
    // -------------------------------------------------------------------------
    action def ISRUDemoFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::isruDemo.
               Functional architecture for crewed setup, deployment, and commissioning of 
               pilot-scale In-Situ Resource Utilization demonstration plants. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;

        first start;
        then action transportPilotISRUHardware {
            doc /* Drive suited crew and pilot extraction reactor to volatile prospecting site. */
            action driveMobility : ProvideTractionAndLocomotion;
            action crewRestraint : CrewAccommodationVariationPoint;
        }
        then action deployAndCommissionISRUReactor {
            doc /* Unload reactor, connect power/fluid test umbilicals, and verify initial production cycle. */
            action serviceDeployment : MissionPayloadVariationPoint;
        }
        then action returnToHabitatBase {
            doc /* Return crew safely to base camp. */
            action driveReturn : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 8. ISRU Deployment Functional Architecture
    // -------------------------------------------------------------------------
    action def ISRUDeploymentFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::isruDeployment.
               Functional architecture for autonomous transport, positioning, and infrastructure 
               hookup of industrial-scale ISRU production plants from cargo landers. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;

        first start;
        then action approachLanderDeck {
            doc /* Autonomously navigate to cargo lander and align heavy transport deck. */
            action autoDrive : NavigationVariationPoint;
            action stateEst : EstimateVehicleState;
        }
        then action loadHeavyISRUPlant {
            doc /* Hoist industrial extraction module from lander, engage high-load tie-downs, verify center of mass. */
            action cargoHoist : MissionPayloadVariationPoint;
            action protectStructure : ProtectAgainstEnvironmentalHazards;
        }
        then action transportToProductionSite {
            doc /* Haul heavy plant across lunar terrain with obstacle-avoidance path planning. */
            action driveHeavy : ProvideTractionAndLocomotion;
            action autoNav : NavigationVariationPoint;
        }
        then action unloadAndHookupISRUPlant {
            doc /* Lower plant to surface, level foundation, and connect surface grid power umbilicals. */
            action offloadAsset : MissionPayloadVariationPoint;
            action connectGrid : PowerGenerationVariationPoint;
        }
    }

    // -------------------------------------------------------------------------
    // 9. Moon Base Cargo Movement Functional Architecture
    // -------------------------------------------------------------------------
    action def MoonBaseCargoMovementFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::moonBaseCargoMovement.
               Functional architecture for uncrewed surface logistics hauling consumables, spares, 
               and payload containers between landers, depots, and habitats. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;

        first start;
        then action approachCargoLander {
            doc /* Autonomously transit to landing site and dock with cargo pallet interface. */
            action autoNav : NavigationVariationPoint;
            action drivePlatform : ProvideTractionAndLocomotion;
        }
        then action transferAndLockPallet {
            doc /* Transfer logistics containers onto platform deck and engage automated retention latches. */
            action loadPallet : MissionPayloadVariationPoint;
        }
        then action haulCargoToDepot {
            doc /* Autonomous transit across base transport corridors to logistics storage depot. */
            action driveHaul : ProvideTractionAndLocomotion;
            action autoGuide : NavigationVariationPoint;
        }
        then action offloadAndStageCargo {
            doc /* Lower cargo containers at depot staging zone and verify clear perimeter. */
            action offloadAsset : MissionPayloadVariationPoint;
        }
    }

    // -------------------------------------------------------------------------
    // 10. Terrain Preparation Functional Architecture
    // -------------------------------------------------------------------------
    action def TerrainPreparationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::terrainPreparation.
               Functional architecture for autonomous and teleoperated civil engineering, 
               including site clearing, grading, berm construction, and landing pad stabilization. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;

        first start;
        then action surveyAndCalibrateWorksite {
            doc /* 3D topographic scan of designated construction zone and calibration of earthmoving implement. */
            action mapTerrain : EstimateVehicleState;
            action teleopControl : NavigationVariationPoint;
        }
        then action executeEarthmovingLoop {
            doc /* Repetitive excavation, regolith hauling, berm building, and vibratory surface compaction. */
            action cutAndGrade : MissionPayloadVariationPoint;
            action highTorqueDrive : ProvideTractionAndLocomotion;
            action dustProtection : ProtectAgainstEnvironmentalHazards;
            action thermalRegulationLoop : RegulateThermalEnvironment;
        }
        then action verifyTopographyAndPark {
            doc /* Laser inspection of final grading tolerances and return to equipment staging park. */
            action scanSurface : EstimateVehicleState;
            action drivePark : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 11. Polar Volatiles Prospecting Functional Architecture
    // -------------------------------------------------------------------------
    action def PolarVolatilesProspectingFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::polarVolatilesProspecting.
               Functional architecture for uncrewed robotic field-prospecting and in-situ volatile 
               characterization, deploying deep drilling tools and cryogenic sample containment. */

        action traction : ProvideTractionAndLocomotion;
        action powerManagement : ManageElectricalPower;
        action thermalRegulation : RegulateThermalEnvironment;
        action stateEstimation : EstimateVehicleState;
        action communications : ManageCommunicationsAndData;
        action environmentalProtection : ProtectAgainstEnvironmentalHazards;
        action faultManagement : ManageFaultsAndSafety;

        action crewSupport : CrewAccommodationVariationPoint;
        action navigation : NavigationVariationPoint;
        action powerSource : PowerGenerationVariationPoint;
        action thermalControl : ThermalManagementVariationPoint;
        action payloadTool : MissionPayloadVariationPoint;
        action samplePreservation : SamplePreservationVariationPoint;

        first start;
        then action deployAndEgressLander {
            doc /* Release lander tiedowns, initialize avionics, deploy ramps, and egress onto polar surface. */
            action uncrewedPlatform : CrewAccommodationVariationPoint;
            action egressNav : NavigationVariationPoint;
            action driveRamp : ProvideTractionAndLocomotion;
        }
        then action navigatePolarProspectingTraverse {
            doc /* Waypoint navigation across shadowed crater floors and illuminated rim vantage points. */
            action autoDrive : NavigationVariationPoint;
            action driveMobility : ProvideTractionAndLocomotion;
            action cryoThermal : ThermalManagementVariationPoint;
        }
        then action executeDeepDrillingAndSpectrometry {
            doc /* Deploy 1-meter drill, extract ice-cemented regolith cores, and perform mass spectrometry. */
            action drillAndAnalyze : MissionPayloadVariationPoint;
            action sealCryoSample : SamplePreservationVariationPoint;
        }
        then action downlinkProspectingCatalog {
            doc /* Downlink high-resolution volatile maps, geochemical data, and rover health telemetry to Earth. */
            action commsDownlink : ManageCommunicationsAndData;
        }
        then action executeTerminalSafeMode {
            doc /* Transition to permanent safe-hold disposition upon mission completion or end of life. */
            action safeHold : ManageFaultsAndSafety;
        }
    }

}

