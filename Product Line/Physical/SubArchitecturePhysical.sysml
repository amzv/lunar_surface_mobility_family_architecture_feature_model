package SubArchitecturePhysical {
    doc
    /*
     * Physical Sub-Architecture and Variability Mappings for the Surface Mobility Family.
     * 
     * Declares physical variation points using SysML v2 'variation part def',
     * binds them to PLEML features in 'PhysicalFeatureModel' via '@FB FeatureBinding'
     * annotations, and constructs composite physical vehicle platform architectures
     * that realize the functional and operational variants of the product line.
     */
    private import PLEML::*;
    private import PhysicalDefinitions::*;
    private import PhysicalFeatureModel::*;

    // =========================================================================
    // 1. Locomotion & Chassis Physical Variation Point
    // =========================================================================

    variation part def LocomotionPhysicalVariationPoint {
        doc /* Variation point for planetary surface chassis and suspension mobility realization. */

        @FB { featureName = "wheeledRockerBogieFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part wheeledRockerBogie : WheeledRockerBogieSuspension;

        @FB { featureName = "multiAxleActiveSuspensionFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part multiAxleActiveSuspension : MultiAxleActiveSuspension;

        @FB { featureName = "continuousTrackDriveFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part continuousTrackDrive : ContinuousTrackDriveAssembly;
    }

    // =========================================================================
    // 2. Navigation, Guidance & Piloting Physical Variation Point
    // =========================================================================

    variation part def NavigationGuidancePhysicalVariationPoint {
        doc /* Variation point for perception sensing, teleoperation avionics, and cockpit driving controls. */

        @FB { featureName = "autonomousPerceptionSensorFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part autonomousPerception : AutonomousPerceptionSuite;

        @FB { featureName = "teleoperationAvionicsFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part teleoperationAvionics : TeleoperationAvionicsSuite;

        @FB { featureName = "crewCockpitConsoleFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part crewCockpitConsole : CrewCockpitControlConsole;
    }

    // =========================================================================
    // 3. Primary Power Generation Physical Variation Point
    // =========================================================================

    variation part def PowerGenerationPhysicalVariationPoint {
        doc /* Variation point for primary power generation and external energy replenishment. */

        @FB { featureName = "articulatingSolarArrayFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part articulatingSolarArray : ArticulatingSolarArrayWing;

        @FB { featureName = "radioisotopeThermoelectricGeneratorFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part rtgPowerUnit : RadioisotopeThermoelectricGenerator;

        @FB { featureName = "surfaceGridRechargeUmbilicalFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part surfaceGridRecharge : SurfaceGridRechargeInterface;
    }

    // =========================================================================
    // 4. Thermal Control & Preservation Physical Variation Point
    // =========================================================================

    variation part def ThermalPhysicalVariationPoint {
        doc /* Variation point for thermal balance, cryogenic sample preservation, and PSR survival heating. */

        @FB { featureName = "passiveLoopThermalRadiatorFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part passiveLoopRadiator : PassiveLoopThermalRadiator;

        @FB { featureName = "cryogenicStirlingDewarFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part cryogenicDewarSystem : CryogenicStirlingDewarSystem;

        @FB { featureName = "radioisotopeHeaterLoopFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part rhuHeaterLoop : RadioisotopeHeaterLoopAssembly;

        @FB { featureName = "steerableRadiatorPCMFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part steerableRadiatorPCM : SteerableRadiatorPCMSystem;
    }

    // =========================================================================
    // 5. Crew Accommodations & Habitation Physical Variation Point
    // =========================================================================

    variation part def CrewAccommodationsPhysicalVariationPoint {
        doc /* Variation point for crew seating, uncrewed mounting deck, or pressurized habitat monocoque. */

        @FB { featureName = "uncrewedDeckStructureFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part uncrewedDeck : UncrewedEquipmentDeck;

        @FB { featureName = "openSuitedCockpitStationFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part openSuitedCockpit : OpenCockpitSuitedCrewStation;

        @FB { featureName = "pressurizedMonocoqueCabinFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part pressurizedCabin : PressurizedMonocoqueCabin;
    }

    // =========================================================================
    // 6. Scientific Exploration Payload Physical Variation Point
    // =========================================================================

    variation part def SciencePayloadPhysicalVariationPoint {
        doc /* Variation point for robotic drills, geology hand tool racks, and analytical gloveboxes. */

        @FB { featureName = "roboticArmAndDrillRigFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part roboticDrillRig : RoboticArmAndDrillRig;

        @FB { featureName = "evaSampleToolCarrierFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part evaSampleToolCarrier : EVASampleToolRackAndCanisters;

        @FB { featureName = "intravehicularAnalyticalGloveboxFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part analyticalGlovebox : IntravehicularAnalyticalGlovebox;
    }

    // =========================================================================
    // 7. Logistics Cargo Physical Variation Point
    // =========================================================================

    variation part def LogisticsCargoPhysicalVariationPoint {
        doc /* Variation point for cargo cranes, tie-down flatbeds, and robotic umbilical connectors. */

        @FB { featureName = "articulatedCargoCraneFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part articulatedCargoCrane : ArticulatedCargoCraneAndWinch;

        @FB { featureName = "automatedCargoLockingBedFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part automatedCargoBed : AutomatedCargoTieDownBed;

        @FB { featureName = "roboticUmbilicalMatingArmFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part roboticUmbilicalArm : RoboticUmbilicalMatingArm;
    }

    // =========================================================================
    // 8. Civil Construction Physical Variation Point
    // =========================================================================

    variation part def CivilConstructionPhysicalVariationPoint {
        doc /* Variation point for regolith dozer blades, vibratory compactors, and microwave sintering heads. */

        @FB { featureName = "excavatorBladeAndHaulBedFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part excavatorBladeHauler : ExcavatorBladeAndHaulBed;

        @FB { featureName = "gradingBladeAndCompactorRollerFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part gradingBladeCompactor : GradingBladeAndCompactorRoller;

        @FB { featureName = "bermStackerAndMicrowaveSintererFeature"; featureModel = "PhysicalFeatureModel"; }
        variant part bermStackerSinterer : BermStackerAndMicrowaveSinterer;
    }

    // =========================================================================
    // 9. Generic Surface Mobility Reference Physical Platform
    // =========================================================================

    part def SurfaceMobilityPhysicalPlatform {
        doc /* Foundational physical platform aggregating common core components and subsystem variation points. */

        // Common core platform hardware
        part powerDistribution : PowerDistributionAndBatteryUnit;
        part avionicsFDIR : AvionicsAndFDIRComputer;
        part dustProtection : DustProtectionAndPurgeSystem;
        part commsPackage : ProximityAndRelayCommsPackage;

        // Subsystem variation points
        part locomotion : LocomotionPhysicalVariationPoint;
        part navigationSuite : NavigationGuidancePhysicalVariationPoint;
        part primaryPower : PowerGenerationPhysicalVariationPoint;
        part thermalSystem : ThermalPhysicalVariationPoint;
        part crewAccommodations : CrewAccommodationsPhysicalVariationPoint;
    }

    // =========================================================================
    // 10. Concrete Vehicle Class Physical Architectures
    // =========================================================================

    part def LunarTerrainVehiclePhysicalPlatform {
        doc /* Physical architecture for unpressurized crewed sortie rovers (LTV). */

        // Common core hardware
        part powerDistribution : PowerDistributionAndBatteryUnit;
        part avionicsFDIR : AvionicsAndFDIRComputer;
        part dustProtection : DustProtectionAndPurgeSystem;
        part commsPackage : ProximityAndRelayCommsPackage;

        // Subsystem variation points
        part locomotion : LocomotionPhysicalVariationPoint;
        part navigationSuite : NavigationGuidancePhysicalVariationPoint;
        part crewAccommodations : CrewAccommodationsPhysicalVariationPoint;
        part scienceToolCarrier : SciencePayloadPhysicalVariationPoint;
        part primaryPower : PowerGenerationPhysicalVariationPoint;
    }

    part def PressurizedRoverPhysicalPlatform {
        doc /* Physical architecture for multi-day pressurized exploration rovers (PR). */

        // Common core hardware
        part powerDistribution : PowerDistributionAndBatteryUnit;
        part avionicsFDIR : AvionicsAndFDIRComputer;
        part dustProtection : DustProtectionAndPurgeSystem;
        part commsPackage : ProximityAndRelayCommsPackage;

        // Subsystem variation points
        part locomotion : LocomotionPhysicalVariationPoint;
        part navigationSuite : NavigationGuidancePhysicalVariationPoint;
        part crewHabitationCabin : CrewAccommodationsPhysicalVariationPoint;
        part scienceLaboratory : SciencePayloadPhysicalVariationPoint;
        part thermalControl : ThermalPhysicalVariationPoint;
        part primaryPower : PowerGenerationPhysicalVariationPoint;
    }

    part def AutonomousCargoHaulerPhysicalPlatform {
        doc /* Physical architecture for autonomous uncrewed logistics transport rovers. */

        // Common core hardware
        part powerDistribution : PowerDistributionAndBatteryUnit;
        part avionicsFDIR : AvionicsAndFDIRComputer;
        part dustProtection : DustProtectionAndPurgeSystem;
        part commsPackage : ProximityAndRelayCommsPackage;

        // Subsystem variation points
        part locomotion : LocomotionPhysicalVariationPoint;
        part navigationSuite : NavigationGuidancePhysicalVariationPoint;
        part uncrewedDeck : CrewAccommodationsPhysicalVariationPoint;
        part cargoHandlingSystem : LogisticsCargoPhysicalVariationPoint;
        part primaryPower : PowerGenerationPhysicalVariationPoint;
    }

    part def CivilConstructionVehiclePhysicalPlatform {
        doc /* Physical architecture for heavy civil engineering, grading, and berm construction rovers. */

        // Common core hardware
        part powerDistribution : PowerDistributionAndBatteryUnit;
        part avionicsFDIR : AvionicsAndFDIRComputer;
        part dustProtection : DustProtectionAndPurgeSystem;
        part commsPackage : ProximityAndRelayCommsPackage;

        // Subsystem variation points
        part locomotion : LocomotionPhysicalVariationPoint;
        part navigationSuite : NavigationGuidancePhysicalVariationPoint;
        part uncrewedDeck : CrewAccommodationsPhysicalVariationPoint;
        part earthmovingSystem : CivilConstructionPhysicalVariationPoint;
        part primaryPower : PowerGenerationPhysicalVariationPoint;
    }

    part def RoboticProspectorRoverPhysicalPlatform {
        doc /* Physical architecture for precursor volatiles prospecting and subsurface drilling rovers. */

        // Common core hardware
        part powerDistribution : PowerDistributionAndBatteryUnit;
        part avionicsFDIR : AvionicsAndFDIRComputer;
        part dustProtection : DustProtectionAndPurgeSystem;
        part commsPackage : ProximityAndRelayCommsPackage;

        // Subsystem variation points
        part locomotion : LocomotionPhysicalVariationPoint;
        part navigationSuite : NavigationGuidancePhysicalVariationPoint;
        part uncrewedDeck : CrewAccommodationsPhysicalVariationPoint;
        part drillAndSpectrometer : SciencePayloadPhysicalVariationPoint;
        part thermalPreservation : ThermalPhysicalVariationPoint;
        part primaryPower : PowerGenerationPhysicalVariationPoint;
    }

}
