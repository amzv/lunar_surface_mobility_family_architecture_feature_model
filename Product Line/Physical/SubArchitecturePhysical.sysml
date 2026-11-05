package SubArchitecturePhysical {
    private import ScalarValues::*;
    private import PLEML::*;
    private import PhysicalFeatureModel::*;
    private import PhysicalDefinitions::*;
    private import FunctionalDefinitions::*;
    private import SubArchitectureFunctional::*;
    private import OperationsDefinitions::*;
    private import SubArchitectureOps::*;

    doc /* SubArchitecturePhysical Package.
           Contains the physical variation points, variant physical parts bound to PLEML physical features via @FB,
           and composite physical vehicle architectures realizing the 11 operational scenarios and composite
           functional architectures of the Surface Mobility Vehicle Family Architecture. */

    // =========================================================================
    // Physical Variation Points & Feature Bindings
    // =========================================================================

    variation part def NavigationSubsystemVariationPoint {
        doc /* Variation point defining available physical navigation and vehicle control hardware. */

        @FB { featureName = "autonomousGuidanceUnitRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part autonomousGuidance : AutonomousStereoVisionLidarGuidanceUnit;

        @FB { featureName = "teleoperationTransceiverRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part teleoperationTransceiver : TeleoperationCommunicationsVideoTransceiverUnit;

        @FB { featureName = "crewedCockpitControlsRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part crewedCockpitControls : CrewCockpitHandControllerAndHudUnit;
    }

    variation part def CrewHabitationSubsystemVariationPoint {
        doc /* Variation point defining physical crew accommodations, seating frames, or uncrewed decks. */

        @FB { featureName = "unpressurizedCrewPlatformRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part unpressurizedPlatform : UnpressurizedCrewSeatingAndUmbilicalMast;

        @FB { featureName = "pressurizedCabinEclssRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part pressurizedCabin : PressurizedCabinAndClosedLoopEclssAssembly;

        @FB { featureName = "uncrewedPayloadDeckRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part uncrewedPayloadDeck : UncrewedRoboticPayloadDeckAssembly;
    }

    variation part def PowerGenerationSubsystemVariationPoint {
        doc /* Variation point defining physical power generation and microgrid interface hardware. */

        @FB { featureName = "articulatedSolarArrayRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part articulatedSolarArray : ArticulatedSolarPhotovoltaicArray;

        @FB { featureName = "surfaceGridCouplerRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part surfaceGridCoupler : SurfaceGridAutomatedUmbilicalAndInductiveCoupler;

        @FB { featureName = "radioisotopePowerAssemblyRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part radioisotopePowerAssembly : RadioisotopePowerSourceAssembly;
    }

    variation part def ThermalSpecializationSubsystemVariationPoint {
        doc /* Variation point defining environmental thermal specialization mechanisms and radiators. */

        @FB { featureName = "cryogenicSurvivalThermalSystemRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part cryogenicSurvivalSystem : CryogenicSurvivalHeaterAndMultiLayerInsulationSystem;

        @FB { featureName = "highCapacityRadiatorPcmRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part highCapacityRadiator : HighCapacitySpaceRadiatorAndPcmThermalSink;

        @FB { featureName = "bimetallicLouverHeatPipeRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part bimetallicLouvers : PassiveBimetallicLouverAndHeatPipeArray;
    }

    variation part def MissionPayloadSubsystemVariationPoint {
        doc /* Variation point defining specialized physical tools, robotic arms, and civil blades. */

        @FB { featureName = "geologySamplingArmAndToolsRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part geologySamplingArm : GeologicalToolStowageAndRoboticSamplingArm;

        @FB { featureName = "cargoCraneAndTieDownDeckRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part cargoCraneDeck : ArticulatedCargoCraneAndTieDownDeck;

        @FB { featureName = "civilEarthmovingBladeCompactorRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part civilEarthmovingTools : CivilEarthmovingBladeAndVibratoryCompactor;

        @FB { featureName = "rotaryPercussiveDrillAndSpectrometersRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part rotaryPercussiveDrillSuite : RotaryPercussiveSubsurfaceDrillMastAndSpectrometers;

        @FB { featureName = "infrastructureServiceToolAndSpoolerRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part infrastructureToolRig : SurfaceInfrastructureServiceToolAndSpoolerRig;
    }

    variation part def SamplePreservationSubsystemVariationPoint {
        doc /* Variation point defining physical sample return containers, chillers, and cryo-dewars. */

        @FB { featureName = "ambientSampleCanisterCarrierRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part ambientSampleCarrier : AmbientDustTightSampleCanisterCarrier;

        @FB { featureName = "thermoelectricChilledSampleChamberRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part thermoelectricChilledChamber : ThermoelectricChilledSamplePreservationChamber;

        @FB { featureName = "cryogenicVacuumDewarRealization"; featureModel = "PhysicalFeatureModel"; }
        variant part cryogenicVacuumDewar : CryogenicVacuumDewarWithKnifeEdgeSeal;
    }

    // =========================================================================
    // Composite Vehicle Physical Architectures Realizing Operational Scenarios
    // =========================================================================

    // -------------------------------------------------------------------------
    // 1. Artemis Base Exploration Physical Architecture (Lunar Terrain Vehicle)
    // -------------------------------------------------------------------------
    part def ArtemisBaseExplorationPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::ArtemisBaseExplorationFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration.
               Physical architecture for open-cockpit unpressurized crewed terrain vehicle (LTV). */

        // Core physical subsystems
        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        // Physical variation points
        part crewStation : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 2. Landing Site Exploration Physical Architecture (LTV Scout)
    // -------------------------------------------------------------------------
    part def LandingSiteExplorationPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::LandingSiteExplorationFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::landingSiteExploration.
               Physical architecture for local landing zone survey and science characterization. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part crewStation : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 3. Basic Base Building Physical Architecture (LTV Work Vehicle)
    // -------------------------------------------------------------------------
    part def BasicBaseBuildingPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::BasicBaseBuildingFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::basicBaseBuilding.
               Physical architecture for light utility construction and equipment positioning. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part crewStation : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 4. Permanently Shadowed Region Exploration Physical Architecture
    // -------------------------------------------------------------------------
    part def PermanentlyShadowedRegionExplorationPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::PermanentlyShadowedRegionExplorationFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::permanentlyShadowedRegionExploration.
               Physical architecture for pressurized deep cryogenic crater exploration. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part crewCabin : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 5. Long Traverse Physical Architecture (Pressurized Rover Long Range)
    // -------------------------------------------------------------------------
    part def LongTraversePhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::LongTraverseFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::longTraverse.
               Physical architecture for multi-week shirt-sleeve crewed exploration traverses. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part crewCabin : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 6. Light Chasing Physical Architecture (Continuous Solar Pressurized Rover)
    // -------------------------------------------------------------------------
    part def LightChasingPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::LightChasingFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::lightChasing.
               Physical architecture tracking continuous sunlight along polar elevated ridges. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part crewCabin : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 7. ISRU Demo Physical Architecture (Robotic Pilot Plant Utility Rover)
    // -------------------------------------------------------------------------
    part def ISRUDemoPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::ISRUDemoFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::isruDemo.
               Physical architecture for piloting in-situ resource extraction reactors. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part equipmentPlatform : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 8. ISRU Deployment Physical Architecture (Heavy Autonomous Plant Transporter)
    // -------------------------------------------------------------------------
    part def ISRUDeploymentPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::ISRUDeploymentFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::isruDeployment.
               Physical architecture for transporting heavy industrial ISRU processing skids. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part equipmentPlatform : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 9. Moon Base Cargo Movement Physical Architecture (Autonomous Logistics Carrier)
    // -------------------------------------------------------------------------
    part def MoonBaseCargoMovementPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::MoonBaseCargoMovementFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::moonBaseCargoMovement.
               Physical architecture for continuous lander-to-base logistics and pallet hauling. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part equipmentPlatform : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 10. Terrain Preparation Physical Architecture (Robotic Civil Earthmover)
    // -------------------------------------------------------------------------
    part def TerrainPreparationPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::TerrainPreparationFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::terrainPreparation.
               Physical architecture for civil construction, blast berms, and landing pad grading. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part equipmentPlatform : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

    // -------------------------------------------------------------------------
    // 11. Polar Volatiles Prospecting Physical Architecture (Deep Drilling Rover)
    // -------------------------------------------------------------------------
    part def PolarVolatilesProspectingPhysicalArchitecture {
        doc /* Realizes SubArchitectureFunctional::PolarVolatilesProspectingFunctionalArchitecture
               and SubArchitectureOps::mobilitySubArchectureOperation::polarVolatilesProspecting.
               Physical architecture for VIPER-class robotic polar volatiles prospecting and core drilling. */

        part chassisDrive : RockerBogieSuspensionWheelDriveAssembly;
        part powerStorage : BatteryStorageAndPowerDistributionUnit;
        part thermalLoop : ActiveThermalFluidLoopAndInsulationAssembly;
        part navigationAvionics : IntegratedStateEstimationSensorSuite;
        part communicationsTerminal : LunarSurfaceCommunicationsTerminal;
        part dustShielding : EnvironmentalShieldingAndDynamicDustSealAssembly;
        part vehicleManagementComputer : DualFaultTolerantVehicleManagementComputer;

        part equipmentPlatform : CrewHabitationSubsystemVariationPoint;
        part guidanceControls : NavigationSubsystemVariationPoint;
        part powerGeneration : PowerGenerationSubsystemVariationPoint;
        part thermalControl : ThermalSpecializationSubsystemVariationPoint;
        part missionTools : MissionPayloadSubsystemVariationPoint;
        part sampleStorage : SamplePreservationSubsystemVariationPoint;
    }

}

