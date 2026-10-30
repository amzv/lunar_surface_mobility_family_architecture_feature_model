package SubArchitecturePhysical {

    private import PLEML::*;
    private import CoSMAPackage::*;
    private import PhysicalFeatureModel::*;
    private import PhysicalDefinitions::*;
    private import SubArchitectureFunctional::*;
    private import ScalarValues::*;

    // =========================================================================
    // 1. Physical Variation Points
    // =========================================================================

    variation part locomotionVariationPoint {
        @FB { featureName = "rockerBogieSuspension"; featureModel = "PhysicalFeatureModel"; }
        variant part rockerBogieSuspension : RockerBogieSuspension;

        @FB { featureName = "activeArticulatedSuspension"; featureModel = "PhysicalFeatureModel"; }
        variant part activeArticulatedSuspension : ActiveArticulatedSuspension;

        @FB { featureName = "trackedDriveCrawler"; featureModel = "PhysicalFeatureModel"; }
        variant part trackedDriveCrawler : TrackedDriveCrawler;
    }

    variation part runningGearVariationPoint {
        @FB { featureName = "superelasticSmaMeshTire"; featureModel = "PhysicalFeatureModel"; }
        variant part superelasticSmaMeshTire : SuperelasticSmaMeshTire;

        @FB { featureName = "apolloWireMeshWheel"; featureModel = "PhysicalFeatureModel"; }
        variant part apolloWireMeshWheel : ApolloWireMeshWheel;
    }

    variation part powerGenerationVariationPoint {
        @FB { featureName = "trackingGimbalSolarArray"; featureModel = "PhysicalFeatureModel"; }
        variant part trackingGimbalSolarArray : TrackingGimbalSolarArray;
    }

    variation part powerStorageVariationPoint {
        @FB { featureName = "lithiumIonBatteryThermalEnclosure"; featureModel = "PhysicalFeatureModel"; }
        variant part lithiumIonBatteryThermalEnclosure : LithiumIonBatteryThermalEnclosure;

        @FB { featureName = "regenerativeFuelCellSystem"; featureModel = "PhysicalFeatureModel"; }
        variant part regenerativeFuelCellSystem : RegenerativeFuelCellSystem;
    }

    variation part thermalControlVariationPoint {
        @FB { featureName = "variableConductanceHeatPipeRadiator"; featureModel = "PhysicalFeatureModel"; }
        variant part variableConductanceHeatPipeRadiator : VariableConductanceHeatPipeRadiator;

        @FB { featureName = "radioisotopeHeaterUnit"; featureModel = "PhysicalFeatureModel"; }
        variant part radioisotopeHeaterUnit : RadioisotopeHeaterUnit;

        @FB { featureName = "mechanicallyPumpedFluidLoop"; featureModel = "PhysicalFeatureModel"; }
        variant part mechanicallyPumpedFluidLoop : MechanicallyPumpedFluidLoop;
    }

    variation part dustMitigationVariationPoint {
        @FB { featureName = "electrodynamicDustShield"; featureModel = "PhysicalFeatureModel"; }
        variant part electrodynamicDustShield : ElectrodynamicDustShield;

        @FB { featureName = "labyrinthRotaryLipSeal"; featureModel = "PhysicalFeatureModel"; }
        variant part labyrinthRotaryLipSeal : LabyrinthRotaryLipSeal;

        @FB { featureName = "mechanicalWiperCleaningSystem"; featureModel = "PhysicalFeatureModel"; }
        variant part mechanicalWiperCleaningSystem : MechanicalWiperCleaningSystem;
    }

    variation part communicationVariationPoint {
        @FB { featureName = "directToEarthSteerableParabolicAntenna"; featureModel = "PhysicalFeatureModel"; }
        variant part directToEarthSteerableParabolicAntenna : DirectToEarthSteerableParabolicAntenna;

        @FB { featureName = "orbitalRelayLowGainPatchAntenna"; featureModel = "PhysicalFeatureModel"; }
        variant part orbitalRelayLowGainPatchAntenna : OrbitalRelayLowGainPatchAntenna;
    }

    variation part navigationVariationPoint {
        @FB { featureName = "stereoNavcamPolarLidarSuite"; featureModel = "PhysicalFeatureModel"; }
        variant part stereoNavcamPolarLidarSuite : StereoNavcamPolarLidarSuite;

        @FB { featureName = "teleoperationControlConsole"; featureModel = "PhysicalFeatureModel"; }
        variant part teleoperationControlConsole : TeleoperationControlConsole;
    }

    variation part scienceSamplingVariationPoint {
        @FB { featureName = "rotaryPercussiveSubsurfaceDrill"; featureModel = "PhysicalFeatureModel"; }
        variant part rotaryPercussiveSubsurfaceDrill : RotaryPercussiveSubsurfaceDrill;

        @FB { featureName = "cryogenicVolatileSpectrometerSuite"; featureModel = "PhysicalFeatureModel"; }
        variant part cryogenicVolatileSpectrometerSuite : CryogenicVolatileSpectrometerSuite;

        @FB { featureName = "vacuumInsulatedCryogenicDewar"; featureModel = "PhysicalFeatureModel"; }
        variant part vacuumInsulatedCryogenicDewar : VacuumInsulatedCryogenicDewar;

        @FB { featureName = "ambientSampleCarouselBox"; featureModel = "PhysicalFeatureModel"; }
        variant part ambientSampleCarouselBox : AmbientSampleCarouselBox;
    }

    variation part cargoConstructionVariationPoint {
        @FB { featureName = "lightweightCableActuatedCrane"; featureModel = "PhysicalFeatureModel"; }
        variant part lightweightCableActuatedCrane : LightweightCableActuatedCrane;

        @FB { featureName = "counterRotatingExcavationDrum"; featureModel = "PhysicalFeatureModel"; }
        variant part counterRotatingExcavationDrum : CounterRotatingExcavationDrum;

        @FB { featureName = "modularCargoFlatbedDeck"; featureModel = "PhysicalFeatureModel"; }
        variant part modularCargoFlatbedDeck : ModularCargoFlatbedDeck;
    }

    variation part crewHabitationVariationPoint {
        @FB { featureName = "pressurizedCabinWithECLSS"; featureModel = "PhysicalFeatureModel"; }
        variant part pressurizedCabinWithECLSS : PressurizedCabinWithECLSS;

        @FB { featureName = "dualAftSuitportModule"; featureModel = "PhysicalFeatureModel"; }
        variant part dualAftSuitportModule : DualAftSuitportModule;

        @FB { featureName = "unpressurizedCrewSeatingCockpit"; featureModel = "PhysicalFeatureModel"; }
        variant part unpressurizedCrewSeatingCockpit : UnpressurizedCrewSeatingCockpit;
    }

    // =========================================================================
    // 2. 150% Reference Physical Platform
    // =========================================================================

    part def LunarSurfaceMobilityPlatform150 :> MassedComponent {
        doc /* 150% Reference Physical Architecture integrating all physical variation points across the vehicle family. */
        part locomotion :>> locomotionVariationPoint;
        part runningGear :>> runningGearVariationPoint;
        part powerGeneration :>> powerGenerationVariationPoint;
        part powerStorage :>> powerStorageVariationPoint;
        part thermalControl :>> thermalControlVariationPoint;
        part dustMitigation :>> dustMitigationVariationPoint;
        part communication :>> communicationVariationPoint;
        part navigation :>> navigationVariationPoint;
        part scienceSampling :>> scienceSamplingVariationPoint;
        part cargoConstruction :>> cargoConstructionVariationPoint;
        part crewHabitation :>> crewHabitationVariationPoint;
    }

    // =========================================================================
    // 3. Canonical Feature Bindings (#FeatureBinding dependencies)
    // =========================================================================

    #FeatureBinding dependency from locomotionVariationPoint::rockerBogieSuspension to LunarPhysicalFeatureModel::physicalRealizationTree::rockerBogieSuspension;
    #FeatureBinding dependency from locomotionVariationPoint::activeArticulatedSuspension to LunarPhysicalFeatureModel::physicalRealizationTree::activeArticulatedSuspension;
    #FeatureBinding dependency from locomotionVariationPoint::trackedDriveCrawler to LunarPhysicalFeatureModel::physicalRealizationTree::trackedDriveCrawler;

    #FeatureBinding dependency from runningGearVariationPoint::superelasticSmaMeshTire to LunarPhysicalFeatureModel::physicalRealizationTree::superelasticSmaMeshTire;
    #FeatureBinding dependency from runningGearVariationPoint::apolloWireMeshWheel to LunarPhysicalFeatureModel::physicalRealizationTree::apolloWireMeshWheel;

    #FeatureBinding dependency from powerGenerationVariationPoint::trackingGimbalSolarArray to LunarPhysicalFeatureModel::physicalRealizationTree::trackingGimbalSolarArray;

    #FeatureBinding dependency from powerStorageVariationPoint::lithiumIonBatteryThermalEnclosure to LunarPhysicalFeatureModel::physicalRealizationTree::lithiumIonBatteryThermalEnclosure;
    #FeatureBinding dependency from powerStorageVariationPoint::regenerativeFuelCellSystem to LunarPhysicalFeatureModel::physicalRealizationTree::regenerativeFuelCellSystem;

    #FeatureBinding dependency from thermalControlVariationPoint::variableConductanceHeatPipeRadiator to LunarPhysicalFeatureModel::physicalRealizationTree::variableConductanceHeatPipeRadiator;
    #FeatureBinding dependency from thermalControlVariationPoint::radioisotopeHeaterUnit to LunarPhysicalFeatureModel::physicalRealizationTree::radioisotopeHeaterUnit;
    #FeatureBinding dependency from thermalControlVariationPoint::mechanicallyPumpedFluidLoop to LunarPhysicalFeatureModel::physicalRealizationTree::mechanicallyPumpedFluidLoop;

    #FeatureBinding dependency from dustMitigationVariationPoint::electrodynamicDustShield to LunarPhysicalFeatureModel::physicalRealizationTree::electrodynamicDustShield;
    #FeatureBinding dependency from dustMitigationVariationPoint::labyrinthRotaryLipSeal to LunarPhysicalFeatureModel::physicalRealizationTree::labyrinthRotaryLipSeal;
    #FeatureBinding dependency from dustMitigationVariationPoint::mechanicalWiperCleaningSystem to LunarPhysicalFeatureModel::physicalRealizationTree::mechanicalWiperCleaningSystem;

    #FeatureBinding dependency from communicationVariationPoint::directToEarthSteerableParabolicAntenna to LunarPhysicalFeatureModel::physicalRealizationTree::directToEarthSteerableParabolicAntenna;
    #FeatureBinding dependency from communicationVariationPoint::orbitalRelayLowGainPatchAntenna to LunarPhysicalFeatureModel::physicalRealizationTree::orbitalRelayLowGainPatchAntenna;

    #FeatureBinding dependency from navigationVariationPoint::stereoNavcamPolarLidarSuite to LunarPhysicalFeatureModel::physicalRealizationTree::stereoNavcamPolarLidarSuite;
    #FeatureBinding dependency from navigationVariationPoint::teleoperationControlConsole to LunarPhysicalFeatureModel::physicalRealizationTree::teleoperationControlConsole;

    #FeatureBinding dependency from scienceSamplingVariationPoint::rotaryPercussiveSubsurfaceDrill to LunarPhysicalFeatureModel::physicalRealizationTree::rotaryPercussiveSubsurfaceDrill;
    #FeatureBinding dependency from scienceSamplingVariationPoint::cryogenicVolatileSpectrometerSuite to LunarPhysicalFeatureModel::physicalRealizationTree::cryogenicVolatileSpectrometerSuite;
    #FeatureBinding dependency from scienceSamplingVariationPoint::vacuumInsulatedCryogenicDewar to LunarPhysicalFeatureModel::physicalRealizationTree::vacuumInsulatedCryogenicDewar;
    #FeatureBinding dependency from scienceSamplingVariationPoint::ambientSampleCarouselBox to LunarPhysicalFeatureModel::physicalRealizationTree::ambientSampleCarouselBox;

    #FeatureBinding dependency from cargoConstructionVariationPoint::lightweightCableActuatedCrane to LunarPhysicalFeatureModel::physicalRealizationTree::lightweightCableActuatedCrane;
    #FeatureBinding dependency from cargoConstructionVariationPoint::counterRotatingExcavationDrum to LunarPhysicalFeatureModel::physicalRealizationTree::counterRotatingExcavationDrum;
    #FeatureBinding dependency from cargoConstructionVariationPoint::modularCargoFlatbedDeck to LunarPhysicalFeatureModel::physicalRealizationTree::modularCargoFlatbedDeck;

    #FeatureBinding dependency from crewHabitationVariationPoint::pressurizedCabinWithECLSS to LunarPhysicalFeatureModel::physicalRealizationTree::pressurizedCabinWithECLSS;
    #FeatureBinding dependency from crewHabitationVariationPoint::dualAftSuitportModule to LunarPhysicalFeatureModel::physicalRealizationTree::dualAftSuitportModule;
    #FeatureBinding dependency from crewHabitationVariationPoint::unpressurizedCrewSeatingCockpit to LunarPhysicalFeatureModel::physicalRealizationTree::unpressurizedCrewSeatingCockpit;

}
