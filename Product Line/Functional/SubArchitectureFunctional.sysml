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
        doc /* Variation point defining conditioning and containment for collected geological samples. */

        @FB { featureName = "unconditionedSampleStowageFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action unconditionedStowage : StowUnconditionedSamplesAction;

        @FB { featureName = "refrigeratedSamplePreservationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action refrigeratedPreservation : PreserveRefrigeratedSamplesAction;

        @FB { featureName = "cryogenicVolatileContainmentFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action cryogenicContainment : ContainCryogenicVolatilesAction;
    }

    // =========================================================================
    // Composite Functional Architectures Realizing Operational Scenarios
    // =========================================================================

    // -------------------------------------------------------------------------
    // 1. Artemis Base Exploration Functional Architecture
    // -------------------------------------------------------------------------
    action def ArtemisBaseExplorationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration.
               Functional architecture for unpressurized crewed scientific sorties within walk-back range
               of the established Artemis Base Camp. */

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
        then action positionAndIngressPhase {
            doc /* Select positioning mode, navigate close to astronauts, and support crew ingress in spacesuits. */
            action positionVehicle : NavigationVariationPoint;
            action secureCrew : CrewAccommodationVariationPoint;
        }
        then action executeSiteSortiePhase {
            doc /* Transit to designated sites, retrieve samples, conduct field science, and check safety limits. */
            action driveToSite : ProvideTractionAndLocomotion;
            action collectSamples : MissionPayloadVariationPoint;
            action storeSamples : SamplePreservationVariationPoint;
            action monitorSafety : ManageFaultsAndSafety;
        }
        then action returnToBasePhase {
            doc /* Return astronauts to Artemis Base Camp and transfer telemetry data. */
            action driveHome : ProvideTractionAndLocomotion;
            action downlinkData : ManageCommunicationsAndData;
        }
    }

    // -------------------------------------------------------------------------
    // 2. Landing Site Exploration Functional Architecture
    // -------------------------------------------------------------------------
    action def LandingSiteExplorationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::landingSiteExploration.
               Functional architecture for early-mission unpressurized sorties confined to the immediate
               vicinity of the Human Landing System (HLS). */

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
        then action ingressAtLanderLadder {
            doc /* Astronauts disembark HLS ladder and ingress vehicle in spacesuits. */
            action crewIngress : CrewAccommodationVariationPoint;
            action initialCheck : ManageFaultsAndSafety;
        }
        then action exploreLandingVicinity {
            doc /* Local sortie loop collecting first-look samples within direct line of sight. */
            action transit : ProvideTractionAndLocomotion;
            action sample : MissionPayloadVariationPoint;
            action stow : SamplePreservationVariationPoint;
        }
        then action returnToLander {
            doc /* Return crew to HLS descent stage and recharge batteries. */
            action driveHome : ProvideTractionAndLocomotion;
            action recharge : PowerGenerationVariationPoint;
        }
    }

    // -------------------------------------------------------------------------
    // 3. Basic Base Building Functional Architecture
    // -------------------------------------------------------------------------
    action def BasicBaseBuildingFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::basicBaseBuilding.
               Functional architecture for crew-assisted assembly, equipment positioning,
               and utility integration for Artemis Base Camp infrastructure. */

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
        then action stageUtilityEquipment {
            doc /* Transport and stage heavy utility equipment and construction implements. */
            action driveToSite : ProvideTractionAndLocomotion;
            action stageTools : MissionPayloadVariationPoint;
        }
        then action executeUtilityIntegrationLoop {
            doc /* Traverse build sites, deploy power cables, and couple habitat interface components. */
            action positionAsset : ProvideTractionAndLocomotion;
            action connectInfrastructure : MissionPayloadVariationPoint;
            action monitorCrewSafety : ManageFaultsAndSafety;
        }
        then action returnCrewToHab {
            doc /* Return crew to base habitat or staging facility. */
            action returnDrive : ProvideTractionAndLocomotion;
            action logWorkData : ManageCommunicationsAndData;
        }
    }

    // -------------------------------------------------------------------------
    // 4. Permanently Shadowed Region Exploration Functional Architecture
    // -------------------------------------------------------------------------
    action def PermanentlyShadowedRegionExplorationFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::permanentlyShadowedRegionExploration.
               Functional architecture for multi-day pressurized expedition into ultra-cold PSRs (<40 K)
               with onboard laboratory triage and cryogenic volatile core containment. */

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
            doc /* Shirt-sleeve ingress, seal cabin, verify ECLSS O2/N2 pressure, and initialize cryo heating. */
            action sealCabin : CrewAccommodationVariationPoint;
            action activateCryoThermal : ThermalManagementVariationPoint;
        }
        then action executePSRMultiDayLoop {
            doc /* Daily intravehicular routine, transit across dark craters, suitport EVA, and onboard triage. */
            action cabinLiving : CrewAccommodationVariationPoint;
            action lidarTransit : ProvideTractionAndLocomotion;
            action volatileDrilling : MissionPayloadVariationPoint;
            action cryogenicContainmentAction : SamplePreservationVariationPoint;
            action extremeSurvivalHeating : ThermalManagementVariationPoint;
        }
        then action returnToPrimaryHabitatWithCryoSamples {
            doc /* Return crew and preserved ice cores to base habitat and transfer samples. */
            action returnDrive : ProvideTractionAndLocomotion;
            action downlinkScience : ManageCommunicationsAndData;
        }
    }

    // -------------------------------------------------------------------------
    // 5. Long Traverse Functional Architecture
    // -------------------------------------------------------------------------
    action def LongTraverseFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::longTraverse.
               Functional architecture for multi-week pressurized regional scientific traverses
               spanning hundreds of kilometers across diverse lunar terrain units. */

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
        then action outfitExpeditionConsumables {
            doc /* Maximize consumable loads (O2, water, power), verify long-range navigation and ECLSS loops. */
            action cabinSetup : CrewAccommodationVariationPoint;
            action systemCheckout : ManageFaultsAndSafety;
        }
        then action executeRegionalTraverseLoop {
            doc /* Long-distance transit, autonomous waypoint navigation, tactical crew piloting, and field EVAs. */
            action mobileLifeSupport : CrewAccommodationVariationPoint;
            action longDistanceDrive : ProvideTractionAndLocomotion;
            action fieldScience : MissionPayloadVariationPoint;
            action refrigeratedStow : SamplePreservationVariationPoint;
            action highRateDownlink : ManageCommunicationsAndData;
        }
        then action completeLongTraverseReturn {
            doc /* Return to primary habitat outpost, debark crew, and offload geological collection. */
            action returnDrive : ProvideTractionAndLocomotion;
        }
    }

    // -------------------------------------------------------------------------
    // 6. Light Chasing Functional Architecture
    // -------------------------------------------------------------------------
    action def LightChasingFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::lightChasing.
               Functional architecture for multi-day traverses tracking elevated ridges of continuous
               solar illumination, managing high solar heat rejection and synchronized mobility. */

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
        then action initializeSolarTrackingAndIngress {
            doc /* Orient solar arrays, initialize PCM heat sinks, and verify illumination ephemeris model. */
            action crewIngress : CrewAccommodationVariationPoint;
            action arrayDeploy : PowerGenerationVariationPoint;
            action pcmPrepare : ThermalManagementVariationPoint;
        }
        then action executeSunSynchronousTraverseLoop {
            doc /* Continuous mobility coordinated with rotating lunar terminator to stay in sunlight. */
            action sunTrackingDrive : ProvideTractionAndLocomotion;
            action solarHarvest : PowerGenerationVariationPoint;
            action radiatorRejection : ThermalManagementVariationPoint;
            action cabinSupport : CrewAccommodationVariationPoint;
        }
        then action completeMissionSortie {
            doc /* Rendezvous with base camp and downlink continuous heliophysics observations. */
            action returnBase : ProvideTractionAndLocomotion;
            action downlinkData : ManageCommunicationsAndData;
        }
    }

    // -------------------------------------------------------------------------
    // 7. ISRU Demo Functional Architecture
    // -------------------------------------------------------------------------
    action def ISRUDemoFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::isruDemo.
               Functional architecture for crewed deployment, setup, and servicing of pilot-scale
               ISRU demonstration reactors and volatile extraction test units. */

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
        then action deployPilotISRUHardware {
            doc /* Unpack and transport pilot volatile reactor and extraction instrumentation. */
            action driveToSite : ProvideTractionAndLocomotion;
            action positionReactor : MissionPayloadVariationPoint;
        }
        then action executeServiceAndTestLoop {
            doc /* Connect test umbilicals, monitor volatile yield telemetry, and replace reactor filters. */
            action connectLines : MissionPayloadVariationPoint;
            action monitorSensors : ManageCommunicationsAndData;
        }
        then action returnToHabitat {
            doc /* Return crew to base habitat upon completion of demonstration run. */
            action returnDrive : ProvideTractionAndLocomotion;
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
        then action alignAndLoadPlantFromLander {
            doc /* Autonomous precision docking with lander cargo deck, offloading heavy ISRU plant. */
            action approachLander : NavigationVariationPoint;
            action transferPlant : MissionPayloadVariationPoint;
        }
        then action transitToProductionZone {
            doc /* Heavy payload transit across terrain with active center-of-gravity stabilization. */
            action heavyTransit : ProvideTractionAndLocomotion;
            action stateEst : EstimateVehicleState;
        }
        then action unloadAndConnectPlant {
            doc /* Deploy ISRU module onto pad, connect high-voltage power umbilicals, and verify interface. */
            action unloadAsset : MissionPayloadVariationPoint;
            action verifyHookup : MissionPayloadVariationPoint;
        }
    }

    // -------------------------------------------------------------------------
    // 9. Moon Base Cargo Movement Functional Architecture
    // -------------------------------------------------------------------------
    action def MoonBaseCargoMovementFunctionalArchitecture {
        doc /* Realizes SubArchitectureOps::mobilitySubArchectureOperation::moonBaseCargoMovement.
               Functional architecture for autonomous surface logistics hauling cargo pallets,
               consumables, and infrastructure elements between landers, depots, and habitats. */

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
        then action navigateToCargoLander {
            doc /* Transit autonomously from staging depot to cargo lander landing zone. */
            action autoDrive : NavigationVariationPoint;
            action driveMobility : ProvideTractionAndLocomotion;
        }
        then action loadAndSecureCargoPallet {
            doc /* Transfer palletized logistics containers to platform and lock tie-downs. */
            action loadCargo : MissionPayloadVariationPoint;
        }
        then action transportCargoToDepot {
            doc /* Execute autonomous haulage transit to Artemis Base Camp storage depot. */
            action haulCargo : ProvideTractionAndLocomotion;
            action avoidHazards : EstimateVehicleState;
        }
        then action unloadAtDepotAndStage {
            doc /* Release restraints, offload cargo containers, and confirm staging inventory. */
            action offloadCargo : MissionPayloadVariationPoint;
            action reportStatus : ManageCommunicationsAndData;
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

