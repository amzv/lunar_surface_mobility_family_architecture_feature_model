package physical_features {

    private import PLEML::*;
    private import CoSMAPackage::*;
    private import functional_features::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Physical Realization Alternatives
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityPhysicalFeatureModel {
        doc /* Canonical PLEML Feature Model defining 150% physical realization alternatives for the Surface Mobility Product Line. */

        #featureTree occurrence physicalRealizationTree :> featureTrees {
            // Running Gear & Traction Hardware Variability Point
            #feature occurrence runningGearKind[1];
            #feature occurrence compliantWireMeshWheels[0..1] :> runningGearKind default null;
            #feature occurrence rigidGrouserWheels[0..1] :> runningGearKind default null;
            #feature occurrence heavyDutyTracks[0..1] :> runningGearKind default null;

            // Suspension Mechanism Variability Point
            #feature occurrence suspensionSystemKind[1];
            #feature occurrence passiveRockerBogie[0..1] :> suspensionSystemKind default null;
            #feature occurrence activeHydropneumaticSuspension[0..1] :> suspensionSystemKind default null;
            #feature occurrence trailingArmSuspension[0..1] :> suspensionSystemKind default null;

            // Steering Kinematics Variability Point
            #feature occurrence steeringMechanismKind[1];
            #feature occurrence independentFourWheelSteering[0..1] :> steeringMechanismKind default null;
            #feature occurrence skidSteeringMechanism[0..1] :> steeringMechanismKind default null;
            #feature occurrence articulatedChassisSteering[0..1] :> steeringMechanismKind default null;

            // Power Generation Source Hardware Variability Point
            #feature occurrence powerSourceHardwareKind[1];
            #feature occurrence deployableSolarArrayWing[0..1] :> powerSourceHardwareKind default null;
            #feature occurrence regenerativeFuelCellUnit[0..1] :> powerSourceHardwareKind default null;
            #feature occurrence surfaceNuclearInterfaceModule[0..1] :> powerSourceHardwareKind default null;

            // Thermal Control & Cryogenic Rejection Hardware Variability Point
            #feature occurrence thermalHardwareKind[1];
            #feature occurrence multiLayerInsulationBlanket[0..1] :> thermalHardwareKind default null;
            #feature occurrence activeRadiatorFluidLoop[0..1] :> thermalHardwareKind default null;
            #feature occurrence radioisotopeHeaterUnit[0..1] :> thermalHardwareKind default null;

            // Crew Cabin & Platform Structure Variability Point
            #feature occurrence crewCabinApparatusKind[1];
            #feature occurrence unpressurizedCockpitAndSeats[0..1] :> crewCabinApparatusKind default null;
            #feature occurrence pressurizedHabitationModule[0..1] :> crewCabinApparatusKind default null;
            #feature occurrence uncrewedAvionicsDeck[0..1] :> crewCabinApparatusKind default null;

            // Airlock & Ingress/Egress Hardware Variability Point
            #feature occurrence airlockApparatusKind[1];
            #feature occurrence dualChamberCrewAirlock[0..1] :> airlockApparatusKind default null;
            #feature occurrence suitportInterfaceModule[0..1] :> airlockApparatusKind default null;
            #feature occurrence noAirlockModule[0..1] :> airlockApparatusKind default null;

            // Surface Handling Implements & Tooling Variability Point
            #feature occurrence surfaceImplementKind[1];
            #feature occurrence articulatedDexterousRoboticArm[0..1] :> surfaceImplementKind default null;
            #feature occurrence cargoTiltBedAndCrane[0..1] :> surfaceImplementKind default null;
            #feature occurrence civilDozerBladeAndBucket[0..1] :> surfaceImplementKind default null;
            #feature occurrence noSurfaceImplement[0..1] :> surfaceImplementKind default null;

            // Scientific Payload Suite Variability Point
            #feature occurrence scientificPayloadKind[1];
            #feature occurrence mastMountedSurveyCamera[0..1] :> scientificPayloadKind default null;
            #feature occurrence percussiveVolatilesDrill[0..1] :> scientificPayloadKind default null;
            #feature occurrence onboardAnalyticalLaboratory[0..1] :> scientificPayloadKind default null;
            #feature occurrence noSciencePayload[0..1] :> scientificPayloadKind default null;

            // Sample Storage & Caching Vault Variability Point
            #feature occurrence sampleStorageVaultKind[1];
            #feature occurrence ambientSealedContainerBox[0..1] :> sampleStorageVaultKind default null;
            #feature occurrence refrigeratedSampleVault[0..1] :> sampleStorageVaultKind default null;
            #feature occurrence activeCryogenicSampleFreezer[0..1] :> sampleStorageVaultKind default null;
            #feature occurrence noStorageVault[0..1] :> sampleStorageVaultKind default null;
        }
    }

    // =========================================================================
    // Abstract Technical Components
    // =========================================================================
    abstract part def LocomotionApparatus :> TechnicalComponent;
    abstract part def SuspensionApparatus :> TechnicalComponent;
    abstract part def SteeringApparatus :> TechnicalComponent;
    abstract part def PowerSourceApparatus :> TechnicalComponent;
    abstract part def ThermalControlApparatus :> TechnicalComponent;
    abstract part def CrewCabinApparatus :> TechnicalComponent;
    abstract part def AirlockApparatus :> TechnicalComponent;
    abstract part def SurfaceImplementApparatus :> TechnicalComponent;
    abstract part def SciencePayloadApparatus :> TechnicalComponent;
    abstract part def SampleStorageApparatus :> TechnicalComponent;

    // Core Platform Fixed Components
    part def PowerDistributionUnit :> TechnicalComponent {
        perform action distributePower : functional_features::ManagePowerDistribution;
    }

    part def RadiationHardenedFlightComputer :> TechnicalComponent {
        perform action runAvionics : functional_features::ProcessAvionicsAndFDIR;
    }

    part def SurfaceTelecomAndTrackingUnit :> TechnicalComponent {
        perform action manageComms : functional_features::ManageCommunicationsAndTelemetry;
    }

    part def SpaceframeChassisStructure :> TechnicalComponent;

    // =========================================================================
    // Concrete Physical Part Definitions with Functional Allocations
    // =========================================================================

    // Locomotion & Running Gear Realizations
    part def CompliantWireMeshWheels :> LocomotionApparatus {
        perform action wheelDrive : functional_features::PerformWheelDriveLocomotion;
    }

    part def RigidGrouserWheels :> LocomotionApparatus {
        perform action wheelDrive : functional_features::PerformWheelDriveLocomotion;
    }

    part def HeavyDutyTracks :> LocomotionApparatus {
        perform action trackDrive : functional_features::PerformTrackedDriveLocomotion;
    }

    // Suspension Realizations
    part def PassiveRockerBogieSuspension :> SuspensionApparatus;
    part def ActiveHydropneumaticSuspension :> SuspensionApparatus;
    part def TrailingArmSuspension :> SuspensionApparatus;

    // Steering Realizations
    part def IndependentFourWheelSteeringMechanism :> SteeringApparatus;
    part def SkidSteerMechanism :> SteeringApparatus;
    part def ArticulatedChassisSteeringMechanism :> SteeringApparatus;

    // Power Generation Source Realizations
    part def DeployableSolarArrayWing :> PowerSourceApparatus {
        perform action solarPower : functional_features::GenerateSolarPower;
    }

    part def RegenerativeFuelCellUnit :> PowerSourceApparatus {
        perform action fuelCellPower : functional_features::GenerateFuelCellPower;
    }

    part def SurfaceNuclearInterfaceModule :> PowerSourceApparatus {
        perform action nuclearPower : functional_features::InterfaceSurfaceNuclearPower;
    }

    // Thermal Control & Survival Realizations
    part def MultiLayerInsulationBlanket :> ThermalControlApparatus {
        perform action passiveInsulation : functional_features::ProvidePassiveThermalInsulation;
    }

    part def ActiveRadiatorFluidLoop :> ThermalControlApparatus {
        perform action activeCooling : functional_features::RejectHeatViaActiveLoops;
    }

    part def RadioisotopeHeaterUnit :> ThermalControlApparatus {
        perform action survivalHeat : functional_features::ProvideCryogenicSurvivalHeating;
    }

    // Crew Cabin & Platform Structure Realizations
    part def UnpressurizedCockpitAndSeats :> CrewCabinApparatus {
        perform action unpressurizedCrew : functional_features::AccommodateUnpressurizedCrew;
        perform action manualDriving : functional_features::NavigateAstronautPiloted;
    }

    part def PressurizedHabitationModule :> CrewCabinApparatus {
        perform action mobileHabitation : functional_features::SupportMobileHabitationECLSS;
        perform action atmosphereControl : functional_features::ManageCabinAtmosphere;
        perform action hydrationAndWaste : functional_features::ManageCabinHydrationAndWaste;
    }

    part def UncrewedAvionicsDeck :> CrewCabinApparatus {
        perform action roboticOps : functional_features::OperateUncrewedPlatform;
        perform action autonomousNav : functional_features::NavigateAutonomous;
    }

    // Airlock & Ingress/Egress Realizations
    part def DualChamberCrewAirlock :> AirlockApparatus {
        perform action airlockIngressEgress : functional_features::ExecuteAirlockIngressEgress;
    }

    part def SuitportInterfaceModule :> AirlockApparatus {
        perform action suitportIngressEgress : functional_features::ExecuteAirlockIngressEgress;
    }

    part def NoAirlockModule :> AirlockApparatus;

    // Surface Handling Implement Realizations
    part def ArticulatedDexterousRoboticArm :> SurfaceImplementApparatus {
        perform action armManipulation : functional_features::ManipulateRoboticArm;
    }

    part def CargoTiltBedAndCrane :> SurfaceImplementApparatus {
        perform action loadCargo : functional_features::EngageAndLoadCargo;
        perform action offloadCargo : functional_features::OffloadAndDeployCargo;
        perform action umbilicalHookup : functional_features::ConnectInfrastructureUmbilical;
    }

    part def CivilDozerBladeAndBucket :> SurfaceImplementApparatus {
        perform action gradeRegolith : functional_features::GradeAndBermRegolith;
        perform action excavateRegolith : functional_features::ExcavateAndHaulRegolith;
        perform action compactSurface : functional_features::CompactAndStabilizeSurface;
    }

    part def NoSurfaceImplement :> SurfaceImplementApparatus {
        perform action idleManipulation : functional_features::IdleSurfaceManipulation;
    }

    // Scientific Payload Suite Realizations
    part def MastMountedSurveyCamera :> SciencePayloadApparatus {
        perform action surveyTerrain : functional_features::SurveySurfaceTerrain;
    }

    part def PercussiveVolatilesDrill :> SciencePayloadApparatus {
        perform action drillSubsurface : functional_features::ExecutePercussiveDrilling;
        perform action inSituSpectrometry : functional_features::ExecuteInSituSpectrometry;
    }

    part def OnboardAnalyticalLaboratory :> SciencePayloadApparatus {
        perform action processLabSamples : functional_features::ProcessOnboardLaboratorySamples;
    }

    part def NoSciencePayload :> SciencePayloadApparatus {
        perform action idleScience : functional_features::IdleScientificInvestigation;
    }

    // Sample Storage Vault Realizations
    part def AmbientSealedContainerBox :> SampleStorageApparatus {
        perform action ambientStorage : functional_features::PreserveAmbientSamples;
    }

    part def RefrigeratedSampleVault :> SampleStorageApparatus {
        perform action refrigeratedStorage : functional_features::PreserveRefrigeratedSamples;
    }

    part def ActiveCryogenicSampleFreezer :> SampleStorageApparatus {
        perform action cryogenicStorage : functional_features::PreserveCryogenicVolatiles;
    }

    part def NoStorageVault :> SampleStorageApparatus {
        perform action idleStorage : functional_features::IdleSamplePreservation;
    }

    // =========================================================================
    // 150% Reference Physical Architecture with SysML v2 Variation Points
    // =========================================================================
    part def SurfaceMobilityPlatform :> MassedComponent {
        // Mandatory Core Bus Subsystems
        part powerDistributionUnit : PowerDistributionUnit;
        part flightComputer : RadiationHardenedFlightComputer;
        part telecomUnit : SurfaceTelecomAndTrackingUnit;
        part chassisStructure : SpaceframeChassisStructure;

        // Running Gear Variation Point
        variation part runningGear {
            variant part wireMeshWheels : CompliantWireMeshWheels;
            variant part grouserWheels : RigidGrouserWheels;
            variant part dutyTracks : HeavyDutyTracks;
        }

        // Suspension System Variation Point
        variation part suspension {
            variant part rockerBogie : PassiveRockerBogieSuspension;
            variant part activeSuspension : ActiveHydropneumaticSuspension;
            variant part trailingArm : TrailingArmSuspension;
        }

        // Steering Mechanism Variation Point
        variation part steering {
            variant part fourWheelSteer : IndependentFourWheelSteeringMechanism;
            variant part skidSteer : SkidSteerMechanism;
            variant part articulatedSteer : ArticulatedChassisSteeringMechanism;
        }

        // Power Generation Source Variation Point
        variation part powerGenerationSource {
            variant part solarArray : DeployableSolarArrayWing;
            variant part fuelCell : RegenerativeFuelCellUnit;
            variant part nuclearInterface : SurfaceNuclearInterfaceModule;
        }

        // Thermal Control Hardware Variation Point
        variation part thermalControlHardware {
            variant part mliBlanket : MultiLayerInsulationBlanket;
            variant part activeRadiators : ActiveRadiatorFluidLoop;
            variant part rhuHeaters : RadioisotopeHeaterUnit;
        }

        // Crew Cabin Apparatus Variation Point
        variation part crewCabinModule {
            variant part unpressurizedCockpit : UnpressurizedCockpitAndSeats;
            variant part pressurizedHabitation : PressurizedHabitationModule;
            variant part uncrewedDeck : UncrewedAvionicsDeck;
        }

        // Airlock Apparatus Variation Point
        variation part airlockMechanism {
            variant part crewAirlock : DualChamberCrewAirlock;
            variant part suitportModule : SuitportInterfaceModule;
            variant part noAirlock : NoAirlockModule;
        }

        // Surface Handling Implement Variation Point
        variation part surfaceImplementModule {
            variant part roboticArm : ArticulatedDexterousRoboticArm;
            variant part cargoHandling : CargoTiltBedAndCrane;
            variant part civilImplement : CivilDozerBladeAndBucket;
            variant part noImplement : NoSurfaceImplement;
        }

        // Scientific Payload Suite Variation Point
        variation part sciencePayloadSuite {
            variant part surveyCamera : MastMountedSurveyCamera;
            variant part percussiveDrill : PercussiveVolatilesDrill;
            variant part analyticalLab : OnboardAnalyticalLaboratory;
            variant part noScienceSuite : NoSciencePayload;
        }

        // Sample Storage Vault Variation Point
        variation part sampleStorageVault {
            variant part ambientBox : AmbientSealedContainerBox;
            variant part refrigeratedVault : RefrigeratedSampleVault;
            variant part cryogenicFreezer : ActiveCryogenicSampleFreezer;
            variant part noVault : NoStorageVault;
        }
    }

    // =========================================================================
    // Mandatory Feature Bindings (#FeatureBinding)
    // =========================================================================

    // Running Gear Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGear::wireMeshWheels to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::compliantWireMeshWheels;
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGear::grouserWheels to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::rigidGrouserWheels;
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGear::dutyTracks to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::heavyDutyTracks;

    // Suspension Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspension::rockerBogie to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::passiveRockerBogie;
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspension::activeSuspension to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeHydropneumaticSuspension;
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspension::trailingArm to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::trailingArmSuspension;

    // Steering Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::steering::fourWheelSteer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::independentFourWheelSteering;
    #FeatureBinding dependency from SurfaceMobilityPlatform::steering::skidSteer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::skidSteeringMechanism;
    #FeatureBinding dependency from SurfaceMobilityPlatform::steering::articulatedSteer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::articulatedChassisSteering;

    // Power Generation Source Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationSource::solarArray to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::deployableSolarArrayWing;
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationSource::fuelCell to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::regenerativeFuelCellUnit;
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationSource::nuclearInterface to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::surfaceNuclearInterfaceModule;

    // Thermal Control Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlHardware::mliBlanket to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::multiLayerInsulationBlanket;
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlHardware::activeRadiators to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeRadiatorFluidLoop;
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlHardware::rhuHeaters to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::radioisotopeHeaterUnit;

    // Crew Cabin Module Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewCabinModule::unpressurizedCockpit to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::unpressurizedCockpitAndSeats;
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewCabinModule::pressurizedHabitation to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::pressurizedHabitationModule;
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewCabinModule::uncrewedDeck to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::uncrewedAvionicsDeck;

    // Airlock Mechanism Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::airlockMechanism::crewAirlock to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::dualChamberCrewAirlock;
    #FeatureBinding dependency from SurfaceMobilityPlatform::airlockMechanism::suitportModule to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::suitportInterfaceModule;
    #FeatureBinding dependency from SurfaceMobilityPlatform::airlockMechanism::noAirlock to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noAirlockModule;

    // Surface Implement Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::roboticArm to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::articulatedDexterousRoboticArm;
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::cargoHandling to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::cargoTiltBedAndCrane;
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::civilImplement to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::civilDozerBladeAndBucket;
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::noImplement to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noSurfaceImplement;

    // Science Payload Suite Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::surveyCamera to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::mastMountedSurveyCamera;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::percussiveDrill to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::percussiveVolatilesDrill;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::analyticalLab to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::onboardAnalyticalLaboratory;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::noScienceSuite to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noSciencePayload;

    // Sample Storage Vault Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::ambientBox to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::ambientSealedContainerBox;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::refrigeratedVault to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::refrigeratedSampleVault;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::cryogenicFreezer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeCryogenicSampleFreezer;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::noVault to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noStorageVault;
}
