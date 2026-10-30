package SubArchitectureFunctional {

    private import PLEML::*;
    private import CoSMAPackage::*;
    private import FunctionalFeatureModel::*;
    private import ScalarValues::*;

    // =========================================================================
    // 1. Lightweight Functional Action Definitions
    // =========================================================================
    
    // Locomotion & Mobility
    action def TraverseSurfaceViaWheels :> Function;
    action def TraverseSurfaceViaTracks :> Function;

    // Ground Contact
    action def ProvideCompliantGroundContact :> Function;
    action def ProvideWireMeshGroundContact :> Function;

    // Power Generation
    action def GenerateSolarPhotovoltaicPower :> Function;

    // Power Storage
    action def StoreBatteryChemicalEnergy :> Function;
    action def StoreRegenerativeFuelCellEnergy :> Function;

    // Thermal Management
    action def RejectHeatViaRadiativeVCHP :> Function;
    action def SustainThermalViaRHU :> Function;
    action def CirculateCoolantViaPumpedLoop :> Function;

    // Environmental & Regolith Dust Mitigation
    action def RepelDustViaElectrodynamicShield :> Function;
    action def SealJointsAgainstAbrasiveDust :> Function;
    action def WipeDustViaMechanicalBrushing :> Function;

    // Communication & Data Relay
    action def CommunicateDirectToEarth :> Function;
    action def CommunicateViaOrbitalRelay :> Function;

    // Navigation & Guidance
    action def NavigateAutonomouslyViaVisionLidar :> Function;
    action def ControlVehicleManuallyInSuit :> Function;

    // Science & Volatiles Prospecting
    action def ExtractSubsurfaceCoreViaDrill :> Function;
    action def AnalyzeVolatilesViaSpectrometry :> Function;
    action def StoreSamplesCryogenically :> Function;
    action def StoreSamplesAtAmbient :> Function;

    // Logistics & Cargo Handling
    action def OffloadPayloadViaRoboticCrane :> Function;
    action def SecurePalletsOnDeck :> Function;

    // Civil Construction
    action def ExcavateAndGradeRegolith :> Function;

    // Crew Habitation & Support
    action def MaintainCabinAtmosphereECLSS :> Function;
    action def IngressEgressViaSuitport :> Function;

    // =========================================================================
    // 2. Functional Variation Points
    // =========================================================================

    variation action locomotionVariationPoint {
        @FB { featureName = "wheeledMobility"; featureModel = "FunctionalFeatureModel"; }
        variant action wheeledMobility : TraverseSurfaceViaWheels;

        @FB { featureName = "trackedMobility"; featureModel = "FunctionalFeatureModel"; }
        variant action trackedMobility : TraverseSurfaceViaTracks;
    }

    variation action groundContactVariationPoint {
        @FB { featureName = "compliantTireContact"; featureModel = "FunctionalFeatureModel"; }
        variant action compliantTireContact : ProvideCompliantGroundContact;

        @FB { featureName = "wireMeshContact"; featureModel = "FunctionalFeatureModel"; }
        variant action wireMeshContact : ProvideWireMeshGroundContact;
    }

    variation action powerGenerationVariationPoint {
        @FB { featureName = "solarPowerGeneration"; featureModel = "FunctionalFeatureModel"; }
        variant action solarPowerGeneration : GenerateSolarPhotovoltaicPower;
    }

    variation action powerStorageVariationPoint {
        @FB { featureName = "batteryPowerStorage"; featureModel = "FunctionalFeatureModel"; }
        variant action batteryPowerStorage : StoreBatteryChemicalEnergy;

        @FB { featureName = "fuelCellPowerStorage"; featureModel = "FunctionalFeatureModel"; }
        variant action fuelCellPowerStorage : StoreRegenerativeFuelCellEnergy;
    }

    variation action thermalControlVariationPoint {
        @FB { featureName = "heatPipeRadiativeRejection"; featureModel = "FunctionalFeatureModel"; }
        variant action heatPipeRadiativeRejection : RejectHeatViaRadiativeVCHP;

        @FB { featureName = "radioisotopeThermalSurvival"; featureModel = "FunctionalFeatureModel"; }
        variant action radioisotopeThermalSurvival : SustainThermalViaRHU;

        @FB { featureName = "activePumpedLoopCooling"; featureModel = "FunctionalFeatureModel"; }
        variant action activePumpedLoopCooling : CirculateCoolantViaPumpedLoop;
    }

    variation action dustMitigationVariationPoint {
        @FB { featureName = "electrodynamicDustRepulsion"; featureModel = "FunctionalFeatureModel"; }
        variant action electrodynamicDustRepulsion : RepelDustViaElectrodynamicShield;

        @FB { featureName = "hermeticDustExclusion"; featureModel = "FunctionalFeatureModel"; }
        variant action hermeticDustExclusion : SealJointsAgainstAbrasiveDust;

        @FB { featureName = "mechanicalDustWiping"; featureModel = "FunctionalFeatureModel"; }
        variant action mechanicalDustWiping : WipeDustViaMechanicalBrushing;
    }

    variation action communicationVariationPoint {
        @FB { featureName = "directToEarthComms"; featureModel = "FunctionalFeatureModel"; }
        variant action directToEarthComms : CommunicateDirectToEarth;

        @FB { featureName = "orbitalMeshRelayComms"; featureModel = "FunctionalFeatureModel"; }
        variant action orbitalMeshRelayComms : CommunicateViaOrbitalRelay;
    }

    variation action navigationVariationPoint {
        @FB { featureName = "autonomousVisionLidarNav"; featureModel = "FunctionalFeatureModel"; }
        variant action autonomousVisionLidarNav : NavigateAutonomouslyViaVisionLidar;

        @FB { featureName = "suitedCrewManualControl"; featureModel = "FunctionalFeatureModel"; }
        variant action suitedCrewManualControl : ControlVehicleManuallyInSuit;
    }

    variation action scienceSamplingVariationPoint {
        @FB { featureName = "rotaryPercussiveDrilling"; featureModel = "FunctionalFeatureModel"; }
        variant action rotaryPercussiveDrilling : ExtractSubsurfaceCoreViaDrill;

        @FB { featureName = "volatileSpectrometry"; featureModel = "FunctionalFeatureModel"; }
        variant action volatileSpectrometry : AnalyzeVolatilesViaSpectrometry;

        @FB { featureName = "cryogenicSampleStorage"; featureModel = "FunctionalFeatureModel"; }
        variant action cryogenicSampleStorage : StoreSamplesCryogenically;

        @FB { featureName = "ambientSampleStorage"; featureModel = "FunctionalFeatureModel"; }
        variant action ambientSampleStorage : StoreSamplesAtAmbient;
    }

    variation action cargoHandlingVariationPoint {
        @FB { featureName = "roboticCraneOffloading"; featureModel = "FunctionalFeatureModel"; }
        variant action roboticCraneOffloading : OffloadPayloadViaRoboticCrane;

        @FB { featureName = "palletTransportSecuring"; featureModel = "FunctionalFeatureModel"; }
        variant action palletTransportSecuring : SecurePalletsOnDeck;
    }

    variation action constructionVariationPoint {
        @FB { featureName = "regolithExcavationAndGrading"; featureModel = "FunctionalFeatureModel"; }
        variant action regolithExcavationAndGrading : ExcavateAndGradeRegolith;
    }

    variation action crewHabitationVariationPoint {
        @FB { featureName = "pressurizedCabinECLSS"; featureModel = "FunctionalFeatureModel"; }
        variant action pressurizedCabinECLSS : MaintainCabinAtmosphereECLSS;

        @FB { featureName = "suitportDirectIngressEgress"; featureModel = "FunctionalFeatureModel"; }
        variant action suitportDirectIngressEgress : IngressEgressViaSuitport;
    }

    // =========================================================================
    // 3. Composite Functional Architectures
    // =========================================================================

    // 150% Reference Functional Architecture
    action def SurfaceMobilityFunctionalArchitecture :> Function {
        doc /* 150% Reference Functional Architecture encompassing all functional variation points of the family. */
        action locomotion :>> locomotionVariationPoint;
        action groundContact :>> groundContactVariationPoint;
        action powerGeneration :>> powerGenerationVariationPoint;
        action powerStorage :>> powerStorageVariationPoint;
        action thermalControl :>> thermalControlVariationPoint;
        action dustMitigation :>> dustMitigationVariationPoint;
        action communication :>> communicationVariationPoint;
        action navigation :>> navigationVariationPoint;
        action scienceSampling :>> scienceSamplingVariationPoint;
        action cargoHandling :>> cargoHandlingVariationPoint;
        action construction :>> constructionVariationPoint;
        action crewHabitation :>> crewHabitationVariationPoint;
    }

    // Unpressurized Crewed Sortie Rover Functional Architecture
    action def UnpressurizedCrewRoverFunctionalArchitecture :> Function {
        doc /* Realizes operational scenarios: artemisBaseExploration, landingSiteExploration. */
        action locomotion :>> locomotionVariationPoint;
        action groundContact :>> groundContactVariationPoint;
        action powerStorage :>> powerStorageVariationPoint;
        action thermalControl :>> thermalControlVariationPoint;
        action dustMitigation :>> dustMitigationVariationPoint;
        action communication :>> communicationVariationPoint;
        action navigation :>> navigationVariationPoint;
        action scienceSampling :>> scienceSamplingVariationPoint;
    }

    // Pressurized Long-Traverse Habitation Rover Functional Architecture
    action def PressurizedHabitationRoverFunctionalArchitecture :> Function {
        doc /* Realizes operational scenarios: permanentlyShadowedRegionExploration, longTraverse, lightChasing. */
        action locomotion :>> locomotionVariationPoint;
        action groundContact :>> groundContactVariationPoint;
        action powerGeneration :>> powerGenerationVariationPoint;
        action powerStorage :>> powerStorageVariationPoint;
        action thermalControl :>> thermalControlVariationPoint;
        action dustMitigation :>> dustMitigationVariationPoint;
        action communication :>> communicationVariationPoint;
        action navigation :>> navigationVariationPoint;
        action scienceSampling :>> scienceSamplingVariationPoint;
        action crewHabitation :>> crewHabitationVariationPoint;
    }

    // Robotic Polar Volatiles Prospecting Functional Architecture
    action def PolarVolatilesProspectingRoverFunctionalArchitecture :> Function {
        doc /* Realizes operational scenario: polarVolatilesProspecting. */
        action locomotion :>> locomotionVariationPoint;
        action groundContact :>> groundContactVariationPoint;
        action powerGeneration :>> powerGenerationVariationPoint;
        action powerStorage :>> powerStorageVariationPoint;
        action thermalControl :>> thermalControlVariationPoint;
        action dustMitigation :>> dustMitigationVariationPoint;
        action communication :>> communicationVariationPoint;
        action navigation :>> navigationVariationPoint;
        action scienceSampling :>> scienceSamplingVariationPoint;
    }

    // Heavy Surface Logistics Transport Functional Architecture
    action def LogisticsTransportPlatformFunctionalArchitecture :> Function {
        doc /* Realizes operational scenarios: moonBaseCargoMovement, isruDeployment. */
        action locomotion :>> locomotionVariationPoint;
        action groundContact :>> groundContactVariationPoint;
        action powerGeneration :>> powerGenerationVariationPoint;
        action powerStorage :>> powerStorageVariationPoint;
        action thermalControl :>> thermalControlVariationPoint;
        action dustMitigation :>> dustMitigationVariationPoint;
        action communication :>> communicationVariationPoint;
        action navigation :>> navigationVariationPoint;
        action cargoHandling :>> cargoHandlingVariationPoint;
    }

    // Civil Surface Construction & Site Preparation Functional Architecture
    action def CivilConstructionPlatformFunctionalArchitecture :> Function {
        doc /* Realizes operational scenarios: terrainPreparation, basicBaseBuilding, isruDemo. */
        action locomotion :>> locomotionVariationPoint;
        action powerStorage :>> powerStorageVariationPoint;
        action thermalControl :>> thermalControlVariationPoint;
        action dustMitigation :>> dustMitigationVariationPoint;
        action communication :>> communicationVariationPoint;
        action navigation :>> navigationVariationPoint;
        action cargoHandling :>> cargoHandlingVariationPoint;
        action construction :>> constructionVariationPoint;
    }

    // =========================================================================
    // 4. Canonical Feature Bindings (#FeatureBinding dependencies)
    // =========================================================================

    #FeatureBinding dependency from locomotionVariationPoint::wheeledMobility to LunarFunctionalFeatureModel::functionalFeatureTree::wheeledMobility;
    #FeatureBinding dependency from locomotionVariationPoint::trackedMobility to LunarFunctionalFeatureModel::functionalFeatureTree::trackedMobility;

    #FeatureBinding dependency from groundContactVariationPoint::compliantTireContact to LunarFunctionalFeatureModel::functionalFeatureTree::compliantTireContact;
    #FeatureBinding dependency from groundContactVariationPoint::wireMeshContact to LunarFunctionalFeatureModel::functionalFeatureTree::wireMeshContact;

    #FeatureBinding dependency from powerGenerationVariationPoint::solarPowerGeneration to LunarFunctionalFeatureModel::functionalFeatureTree::solarPowerGeneration;

    #FeatureBinding dependency from powerStorageVariationPoint::batteryPowerStorage to LunarFunctionalFeatureModel::functionalFeatureTree::batteryPowerStorage;
    #FeatureBinding dependency from powerStorageVariationPoint::fuelCellPowerStorage to LunarFunctionalFeatureModel::functionalFeatureTree::fuelCellPowerStorage;

    #FeatureBinding dependency from thermalControlVariationPoint::heatPipeRadiativeRejection to LunarFunctionalFeatureModel::functionalFeatureTree::heatPipeRadiativeRejection;
    #FeatureBinding dependency from thermalControlVariationPoint::radioisotopeThermalSurvival to LunarFunctionalFeatureModel::functionalFeatureTree::radioisotopeThermalSurvival;
    #FeatureBinding dependency from thermalControlVariationPoint::activePumpedLoopCooling to LunarFunctionalFeatureModel::functionalFeatureTree::activePumpedLoopCooling;

    #FeatureBinding dependency from dustMitigationVariationPoint::electrodynamicDustRepulsion to LunarFunctionalFeatureModel::functionalFeatureTree::electrodynamicDustRepulsion;
    #FeatureBinding dependency from dustMitigationVariationPoint::hermeticDustExclusion to LunarFunctionalFeatureModel::functionalFeatureTree::hermeticDustExclusion;
    #FeatureBinding dependency from dustMitigationVariationPoint::mechanicalDustWiping to LunarFunctionalFeatureModel::functionalFeatureTree::mechanicalDustWiping;

    #FeatureBinding dependency from communicationVariationPoint::directToEarthComms to LunarFunctionalFeatureModel::functionalFeatureTree::directToEarthComms;
    #FeatureBinding dependency from communicationVariationPoint::orbitalMeshRelayComms to LunarFunctionalFeatureModel::functionalFeatureTree::orbitalMeshRelayComms;

    #FeatureBinding dependency from navigationVariationPoint::autonomousVisionLidarNav to LunarFunctionalFeatureModel::functionalFeatureTree::autonomousVisionLidarNav;
    #FeatureBinding dependency from navigationVariationPoint::suitedCrewManualControl to LunarFunctionalFeatureModel::functionalFeatureTree::suitedCrewManualControl;

    #FeatureBinding dependency from scienceSamplingVariationPoint::rotaryPercussiveDrilling to LunarFunctionalFeatureModel::functionalFeatureTree::rotaryPercussiveDrilling;
    #FeatureBinding dependency from scienceSamplingVariationPoint::volatileSpectrometry to LunarFunctionalFeatureModel::functionalFeatureTree::volatileSpectrometry;
    #FeatureBinding dependency from scienceSamplingVariationPoint::cryogenicSampleStorage to LunarFunctionalFeatureModel::functionalFeatureTree::cryogenicSampleStorage;
    #FeatureBinding dependency from scienceSamplingVariationPoint::ambientSampleStorage to LunarFunctionalFeatureModel::functionalFeatureTree::ambientSampleStorage;

    #FeatureBinding dependency from cargoHandlingVariationPoint::roboticCraneOffloading to LunarFunctionalFeatureModel::functionalFeatureTree::roboticCraneOffloading;
    #FeatureBinding dependency from cargoHandlingVariationPoint::palletTransportSecuring to LunarFunctionalFeatureModel::functionalFeatureTree::palletTransportSecuring;

    #FeatureBinding dependency from constructionVariationPoint::regolithExcavationAndGrading to LunarFunctionalFeatureModel::functionalFeatureTree::regolithExcavationAndGrading;

    #FeatureBinding dependency from crewHabitationVariationPoint::pressurizedCabinECLSS to LunarFunctionalFeatureModel::functionalFeatureTree::pressurizedCabinECLSS;
    #FeatureBinding dependency from crewHabitationVariationPoint::suitportDirectIngressEgress to LunarFunctionalFeatureModel::functionalFeatureTree::suitportDirectIngressEgress;

}
