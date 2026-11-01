package SubArchitecturePhysical {
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;
    private import PLEML::*;
    private import PhysicalFeatureModel::*;
    private import PhysicalDefinitions::*;

    doc /* SubArchitecturePhysical Package.
           Contains the physical variation points, variant parts bound to physical PLEML features,
           and platform assembly definitions realizing the Surface Mobility Vehicle Family Architecture. */

    // =========================================================================
    // Physical Variation Points
    // =========================================================================

    variation part def NavigationSystemVariationPoint {
        doc /* Variation point defining available physical navigation and guidance hardware assemblies. */

        @FB { featureName = "autonomousNavComputerFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part autonomousNavComputer : VisionLidarAutoNavComputer;

        @FB { featureName = "teleoperationTransceiverFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part teleoperationTransceiver : LowLatencyTeleoperationTransceiver;

        @FB { featureName = "cockpitHandControllerFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part cockpitHandController : CockpitHandControllerAndDashboard;
    }

    variation part def HabitationSystemVariationPoint {
        doc /* Variation point defining the physical accommodation and human life support hardware assemblies. */

        @FB { featureName = "unpressurizedCrewStationFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part unpressurizedCrewStation : UnpressurizedCrewStationAndRestraints;

        @FB { featureName = "pressurizedCabinModuleFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part pressurizedCabinModule : PressurizedCabinECLSSModule;

        @FB { featureName = "roboticAvionicsDeckFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part roboticAvionicsDeck : RoboticMissionManagementAvionics;
    }

    variation part def PowerSystemVariationPoint {
        doc /* Variation point defining physical power generation and external charging assemblies. */

        @FB { featureName = "articulatedSolarArrayFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part articulatedSolarArray : ArticulatedTrackingSolarArray;

        @FB { featureName = "conductiveChargeInterfaceFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part conductiveChargeInterface : SurfaceGridConductiveChargeInterface;

        @FB { featureName = "radioisotopePowerSourceFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part radioisotopePowerSource : RadioisotopeThermoelectricGenerator;
    }

    variation part def ThermalSpecializationVariationPoint {
        doc /* Variation point defining physical thermal specialization hardware assemblies. */

        @FB { featureName = "cryogenicThermalSwitchFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part cryogenicThermalSwitch : CryogenicThermalSwitchAndRHUAssembly;

        @FB { featureName = "deployableRadiatorPCMFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part deployableRadiatorPCM : DeployableSpaceRadiatorAndPCMHeatSink;

        @FB { featureName = "passiveMLILouverFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part passiveMLILouver : MLIInsulationAndLouverThermalSubsystem;
    }

    variation part def PayloadSystemVariationPoint {
        doc /* Variation point defining physical mission work tools and surface manipulation mechanisms. */

        @FB { featureName = "geologyFieldToolKitFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part geologyFieldToolKit : GeologicalFieldToolKitAndScoop;

        @FB { featureName = "articulatedCargoCraneFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part articulatedCargoCrane : ArticulatedCargoCraneAndTieDownDeck;

        @FB { featureName = "regolithDozerBladeFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part regolithDozerBlade : RegolithDozerBladeAndDrumCompactor;

        @FB { featureName = "rotaryPercussiveDrillMastFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part rotaryPercussiveDrillMast : RotaryPercussiveCryoDrillMast;

        @FB { featureName = "utilityCableSpoolerFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part utilityCableSpooler : UtilityCableSpoolerAndFluidRack;
    }

    variation part def SamplePreservationVariationPoint {
        doc /* Variation point defining physical sample preservation enclosures and thermal conditioning hardware. */

        @FB { featureName = "ambientSampleReturnContainerFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part ambientSampleReturnContainer : DustTightSampleReturnContainer;

        @FB { featureName = "chilledSampleChamberFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part chilledSampleChamber : ThermoelectricChilledSampleChamber;

        @FB { featureName = "cryogenicVolatileDewarFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part cryogenicVolatileDewar : VacuumCryogenicKnifeEdgeDewar;
    }

    // =========================================================================
    // Generic Surface Mobility Platform Assembly
    // =========================================================================

    part def SurfaceMobilityPlatform {
        doc /* Physical integration assembly for the Surface Mobility Vehicle Family,
               incorporating core physical subsystems and all 6 physical variation points. */

        // Core Subsystems
        part chassis : RockerBogieSuspensionMobilityChassis;
        part powerDistribution : SolidStatePowerDistributionUnit;
        part thermalLoop : PumpedFluidLoopThermalController;
        part stateEstimator : IntegratedInertialOdometryStateEstimator;
        part commsSystem : HighGainDirectToEarthAntennaAvionics;
        part dustProtection : DynamicLabyrinthDustSealingHousing;
        part fdirSupervisory : DualRedundantFDIRSupervisoryComputer;

        // Selected Variation Points
        part navigationSystem : NavigationSystemVariationPoint;
        part habitationSystem : HabitationSystemVariationPoint;
        part powerSystem : PowerSystemVariationPoint;
        part thermalSystem : ThermalSpecializationVariationPoint;
        part payloadSystem : PayloadSystemVariationPoint;
        part preservationSystem : SamplePreservationVariationPoint;
    }

}

