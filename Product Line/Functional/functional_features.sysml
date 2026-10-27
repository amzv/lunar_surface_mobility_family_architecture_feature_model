package functional_features {

    private import PLEML::*;
    private import CoSMAPackage::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Functional Variability
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityFunctionalFeatureModel {
        doc /* Canonical PLEML Feature Model organizing the 150% functional variability for the Surface Mobility Product Line. */

        #featureTree occurrence functionalFeatureTree :> featureTrees {
            // Mandatory Core Functional Features (Essential platform functions)
            #feature occurrence powerDistributionFeature;
            #feature occurrence thermalRegulationFeature;
            #feature occurrence communicationsFeature;
            #feature occurrence avionicsAndCommandFeature;
            #feature occurrence locomotionFeature;

            // Power Generation Variability Point
            #feature occurrence powerGenerationKind[1];
            #feature occurrence solarPowerGeneration[0..1] :> powerGenerationKind default null;
            #feature occurrence fuelCellPowerGeneration[0..1] :> powerGenerationKind default null;
            #feature occurrence surfaceNuclearInterface[0..1] :> powerGenerationKind default null;

            // Thermal Management Variability Point
            #feature occurrence thermalManagementKind[1];
            #feature occurrence passiveThermalInsulation[0..1] :> thermalManagementKind default null;
            #feature occurrence activeFluidLoopCooling[0..1] :> thermalManagementKind default null;
            #feature occurrence cryogenicSurvivalHeating[0..1] :> thermalManagementKind default null;

            // Navigation & Control Autonomy Variability Point
            #feature occurrence navigationAutonomyKind[1];
            #feature occurrence astronautPilotedNavigation[0..1] :> navigationAutonomyKind default null;
            #feature occurrence teleoperatedNavigation[0..1] :> navigationAutonomyKind default null;
            #feature occurrence autonomousNavigation[0..1] :> navigationAutonomyKind default null;

            // Crew Accommodation & Life Support Variability Point
            #feature occurrence crewAccommodationKind[1];
            #feature occurrence unpressurizedCrewAccommodation[0..1] :> crewAccommodationKind default null;
            #feature occurrence pressurizedHabitationECLSS[0..1] :> crewAccommodationKind default null;
            #feature occurrence uncrewedRoboticAccommodation[0..1] :> crewAccommodationKind default null;

            // Surface Manipulation & Implements Variability Point
            #feature occurrence surfaceManipulationKind[1];
            #feature occurrence roboticArmManipulation[0..1] :> surfaceManipulationKind default null;
            #feature occurrence heavyCargoHandling[0..1] :> surfaceManipulationKind default null;
            #feature occurrence civilRegolithExcavation[0..1] :> surfaceManipulationKind default null;
            #feature occurrence noSurfaceManipulation[0..1] :> surfaceManipulationKind default null;

            // Scientific Investigation Variability Point
            #feature occurrence scientificInvestigationKind[1];
            #feature occurrence surfaceSurveyAndSpectrometry[0..1] :> scientificInvestigationKind default null;
            #feature occurrence deepPercussiveDrilling[0..1] :> scientificInvestigationKind default null;
            #feature occurrence onboardLaboratoryAnalysis[0..1] :> scientificInvestigationKind default null;
            #feature occurrence noScienceInvestigation[0..1] :> scientificInvestigationKind default null;

            // Sample Preservation Variability Point
            #feature occurrence samplePreservationKind[1];
            #feature occurrence ambientSamplePreservation[0..1] :> samplePreservationKind default null;
            #feature occurrence refrigeratedSamplePreservation[0..1] :> samplePreservationKind default null;
            #feature occurrence cryogenicVolatilePreservation[0..1] :> samplePreservationKind default null;
            #feature occurrence noSamplePreservation[0..1] :> samplePreservationKind default null;

            // Logistics & Cargo Transport Variability Point
            #feature occurrence cargoLogisticsKind[1];
            #feature occurrence standardCargoPalletTransport[0..1] :> cargoLogisticsKind default null;
            #feature occurrence heavyInfrastructureDeployment[0..1] :> cargoLogisticsKind default null;
            #feature occurrence noCargoLogistics[0..1] :> cargoLogisticsKind default null;

            // Civil Construction Variability Point
            #feature occurrence civilConstructionKind[1];
            #feature occurrence regolithGradingAndBermBuilding[0..1] :> civilConstructionKind default null;
            #feature occurrence surfaceCompactionAndStabilization[0..1] :> civilConstructionKind default null;
            #feature occurrence noCivilConstruction[0..1] :> civilConstructionKind default null;
        }
    }

    // =========================================================================
    // Lightweight Functional Action Definitions
    // =========================================================================

    // Core Platform Electrical Power & Thermal Functions
    action def ManagePowerDistribution :> Function;
    action def GenerateSolarPower :> Function;
    action def GenerateFuelCellPower :> Function;
    action def InterfaceSurfaceNuclearPower :> Function;

    action def RegulateThermalEnvironment :> Function;
    action def ProvidePassiveThermalInsulation :> Function;
    action def RejectHeatViaActiveLoops :> Function;
    action def ProvideCryogenicSurvivalHeating :> Function;

    // Avionics, Communications & Telemetry Functions
    action def ProcessAvionicsAndFDIR :> Function;
    action def ManageCommunicationsAndTelemetry :> Function;

    // Locomotion & Guidance Functions
    action def ExecuteSurfaceLocomotion :> Function;
    action def PerformWheelDriveLocomotion :> Function;
    action def PerformTrackedDriveLocomotion :> Function;

    action def NavigateAstronautPiloted :> Function;
    action def NavigateTeleoperated :> Function;
    action def NavigateAutonomous :> Function;

    // Crew Accommodation & Mobile Habitation (ECLSS) Functions
    action def AccommodateUnpressurizedCrew :> Function;
    action def SupportMobileHabitationECLSS :> Function;
    action def OperateUncrewedPlatform :> Function;
    action def ExecuteAirlockIngressEgress :> Function;
    action def ManageCabinAtmosphere :> Function;
    action def ManageCabinHydrationAndWaste :> Function;

    // Surface Manipulation Functions
    action def ManipulateRoboticArm :> Function;
    action def TransferAndSecureCargo :> Function;
    action def ExcavateAndHaulRegolith :> Function;
    action def IdleSurfaceManipulation :> Function;

    // Scientific Exploration & In-Situ Analysis Functions
    action def SurveySurfaceTerrain :> Function;
    action def ExecutePercussiveDrilling :> Function;
    action def ExecuteInSituSpectrometry :> Function;
    action def ProcessOnboardLaboratorySamples :> Function;
    action def IdleScientificInvestigation :> Function;

    // Sample Preservation & Caching Functions
    action def PreserveAmbientSamples :> Function;
    action def PreserveRefrigeratedSamples :> Function;
    action def PreserveCryogenicVolatiles :> Function;
    action def IdleSamplePreservation :> Function;

    // Logistics & Cargo Transport Functions
    action def EngageAndLoadCargo :> Function;
    action def OffloadAndDeployCargo :> Function;
    action def ConnectInfrastructureUmbilical :> Function;
    action def IdleCargoTransport :> Function;

    // Civil Construction & Site Preparation Functions
    action def GradeAndBermRegolith :> Function;
    action def CompactAndStabilizeSurface :> Function;
    action def IdleCivilConstruction :> Function;

    // =========================================================================
    // 150% Functional Reference Architecture with Variation Points
    // =========================================================================
    action def SurfaceMobilityFunctionalArchitecture :> Function {
        // Core Mandatory Platform Actions
        action powerDistribution : ManagePowerDistribution;
        action thermalRegulation : RegulateThermalEnvironment;
        action avionicsAndControl : ProcessAvionicsAndFDIR;
        action telecomAndTracking : ManageCommunicationsAndTelemetry;
        action platformLocomotion : ExecuteSurfaceLocomotion;

        // Energy Generation Variation Point
        variation action powerGeneration {
            variant action solarPower : GenerateSolarPower;
            variant action fuelCellPower : GenerateFuelCellPower;
            variant action nuclearInterface : InterfaceSurfaceNuclearPower;
        }

        // Thermal Control Variation Point
        variation action thermalControl {
            variant action passiveInsulation : ProvidePassiveThermalInsulation;
            variant action activeCooling : RejectHeatViaActiveLoops;
            variant action cryogenicHeating : ProvideCryogenicSurvivalHeating;
        }

        // Terrain Navigation & Guidance Variation Point
        variation action terrainNavigation {
            variant action pilotedNav : NavigateAstronautPiloted;
            variant action teleoperatedNav : NavigateTeleoperated;
            variant action autonomousNav : NavigateAutonomous;
        }

        // Crew Accommodations & Habitation Variation Point
        variation action crewAccommodations {
            variant action unpressurizedCockpit : AccommodateUnpressurizedCrew;
            variant action pressurizedHabitation : SupportMobileHabitationECLSS;
            variant action uncrewedOperation : OperateUncrewedPlatform;
        }

        // Surface Manipulation Variation Point
        variation action surfaceManipulation {
            variant action roboticArm : ManipulateRoboticArm;
            variant action cargoTransfer : TransferAndSecureCargo;
            variant action regolithExcavation : ExcavateAndHaulRegolith;
            variant action noManipulation : IdleSurfaceManipulation;
        }

        // Scientific Investigation Variation Point
        variation action scienceInvestigation {
            variant action surfaceSurvey : SurveySurfaceTerrain;
            variant action percussiveDrilling : ExecutePercussiveDrilling;
            variant action onboardLab : ProcessOnboardLaboratorySamples;
            variant action noScience : IdleScientificInvestigation;
        }

        // Sample Preservation Variation Point
        variation action samplePreservation {
            variant action ambientStorage : PreserveAmbientSamples;
            variant action refrigeratedStorage : PreserveRefrigeratedSamples;
            variant action cryogenicStorage : PreserveCryogenicVolatiles;
            variant action noStorage : IdleSamplePreservation;
        }

        // Cargo Transport & Logistics Variation Point
        variation action cargoTransport {
            variant action loadAndOffloadCargo : OffloadAndDeployCargo;
            variant action infrastructureHookup : ConnectInfrastructureUmbilical;
            variant action noCargo : IdleCargoTransport;
        }

        // Civil Construction & Ground Modification Variation Point
        variation action civilConstruction {
            variant action regolithGrading : GradeAndBermRegolith;
            variant action surfaceCompacting : CompactAndStabilizeSurface;
            variant action noConstruction : IdleCivilConstruction;
        }
    }

    // =========================================================================
    // Mandatory Feature Bindings (#FeatureBinding)
    // =========================================================================

    // Core Platform Feature Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerDistribution to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::powerDistributionFeature;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalRegulation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::thermalRegulationFeature;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::avionicsAndControl to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::avionicsAndCommandFeature;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::telecomAndTracking to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::communicationsFeature;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::platformLocomotion to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::locomotionFeature;

    // Power Generation Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerGeneration::solarPower to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::solarPowerGeneration;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerGeneration::fuelCellPower to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::fuelCellPowerGeneration;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerGeneration::nuclearInterface to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::surfaceNuclearInterface;

    // Thermal Control Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalControl::passiveInsulation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::passiveThermalInsulation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalControl::activeCooling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::activeFluidLoopCooling;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalControl::cryogenicHeating to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::cryogenicSurvivalHeating;

    // Navigation Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::terrainNavigation::pilotedNav to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::astronautPilotedNavigation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::terrainNavigation::teleoperatedNav to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::teleoperatedNavigation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::terrainNavigation::autonomousNav to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::autonomousNavigation;

    // Crew Accommodation Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::crewAccommodations::unpressurizedCockpit to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::unpressurizedCrewAccommodation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::crewAccommodations::pressurizedHabitation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::pressurizedHabitationECLSS;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::crewAccommodations::uncrewedOperation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::uncrewedRoboticAccommodation;

    // Surface Manipulation Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::surfaceManipulation::roboticArm to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::roboticArmManipulation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::surfaceManipulation::cargoTransfer to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heavyCargoHandling;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::surfaceManipulation::regolithExcavation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::civilRegolithExcavation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::surfaceManipulation::noManipulation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::noSurfaceManipulation;

    // Science Investigation Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceInvestigation::surfaceSurvey to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::surfaceSurveyAndSpectrometry;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceInvestigation::percussiveDrilling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::deepPercussiveDrilling;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceInvestigation::onboardLab to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::onboardLaboratoryAnalysis;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceInvestigation::noScience to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::noScienceInvestigation;

    // Sample Preservation Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::samplePreservation::ambientStorage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::ambientSamplePreservation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::samplePreservation::refrigeratedStorage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::refrigeratedSamplePreservation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::samplePreservation::cryogenicStorage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::cryogenicVolatilePreservation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::samplePreservation::noStorage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::noSamplePreservation;

    // Cargo Logistics Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::cargoTransport::loadAndOffloadCargo to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::standardCargoPalletTransport;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::cargoTransport::infrastructureHookup to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heavyInfrastructureDeployment;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::cargoTransport::noCargo to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::noCargoLogistics;

    // Civil Construction Bindings
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::civilConstruction::regolithGrading to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::regolithGradingAndBermBuilding;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::civilConstruction::surfaceCompacting to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::surfaceCompactionAndStabilization;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::civilConstruction::noConstruction to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::noCivilConstruction;
}
