package SubArchitectureFunctional {
    doc
    /*
     * Functional Sub-Architecture and Variability Mappings for the Surface Mobility Family.
     * 
     * Declares functional variation points using SysML v2 'variation action def',
     * binds them to PLEML features in 'FunctionalFeatureModel' via '@FB FeatureBinding'
     * annotations, and constructs composite functional architectures that realize
     * the 11 operational scenario variants.
     */
    private import PLEML::*;
    private import FunctionalFeatureModel::*;
    private import FunctionalDefinitions::*;
    private import OperationsDefinitions::*;
    private import ScalarValues::*;

    // =========================================================================
    // 1. Navigation & Piloting Variation Point
    // =========================================================================

    variation action def NavigationVariationPoint {
        doc /* Variation point arbitrating guidance authority and motion planning. */

        @FB { featureName = "autonomousNavigationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action autonomousNavigation : ExecuteAutonomousNavigation;

        @FB { featureName = "teleoperatedNavigationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action teleoperatedNavigation : ExecuteTeleoperatedNavigation;

        @FB { featureName = "manualCrewPilotedFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action crewPilotedNavigation : ExecuteCrewPilotedNavigation;
    }

    // =========================================================================
    // 2. Crew Accommodations & Life Support Variation Point
    // =========================================================================

    action def StandaloneUncrewedOperation {
        doc /* Autonomous or teleoperated vehicle mode with zero crew life support overhead. */
    }

    variation action def CrewAccommodationsVariationPoint {
        doc /* Variation point configuring vehicle human interfaces and environmental life support. */

        @FB { featureName = "uncrewedAutonomousFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action uncrewedMode : StandaloneUncrewedOperation;

        @FB { featureName = "unpressurizedCrewFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action unpressurizedAccommodations : SupportUnpressurizedCrewAccommodations;

        @FB { featureName = "pressurizedHabitationECLSSFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action pressurizedECLSSHabitation : ProvidePressurizedECLSSAndHabitation;
    }

    // =========================================================================
    // 3. Primary Power Generation Variation Point
    // =========================================================================

    variation action def PrimaryPowerVariationPoint {
        doc /* Variation point providing primary electrical energy generation or replenishment. */

        @FB { featureName = "solarArrayGenerationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action solarPowerGeneration : HarvestSolarEnergy;

        @FB { featureName = "nuclearRTGGenerationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action nuclearRTGPower : GenerateNuclearThermalEnergy;

        @FB { featureName = "surfaceGridRechargeFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action surfaceGridRecharging : RechargeFromSurfaceGrid;
    }

    // =========================================================================
    // 4. Thermal Regime & Environmental Extremes Variation Point
    // =========================================================================

    variation action def ThermalRegimeVariationPoint {
        doc /* Variation point providing specialized thermal control adaptations. */

        @FB { featureName = "standardThermalFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action standardThermalManagement : ManageThermalBalance;

        @FB { featureName = "cryogenicColdTrapPreservationFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action cryogenicSamplePreservation : PreserveSamplesCryogenically;

        @FB { featureName = "deepPSRHeatingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action deepPSRSurvivalHeating : ProvideDeepPSRSurvivalHeating;

        @FB { featureName = "continuousHighHeatRejectionFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action continuousHighHeatRejection : RejectHighFluxSolarHeat;
    }

    // =========================================================================
    // 5. Scientific Exploration Payload Variation Point
    // =========================================================================

    variation action def SciencePayloadVariationPoint {
        doc /* Variation point for scientific sample acquisition, field geology, and analytical chemistry. */

        @FB { featureName = "roboticDrillAndSpectrometryFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action roboticDrillAndSpectrometry : DrillAndAnalyzeVolatilesInSitu;

        @FB { featureName = "manualEVASamplingToolsFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action manualEVASampling : CollectManualEVASamplesWithCrew;

        @FB { featureName = "onboardLaboratoryProcessingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action onboardLabProcessing : ConductOnboardLaboratoryProcessing;
    }

    // =========================================================================
    // 6. Logistics Cargo Handling Variation Point
    // =========================================================================

    variation action def LogisticsCargoVariationPoint {
        doc /* Variation point for cargo transfer, secure transport, and infrastructure umbilical connection. */

        @FB { featureName = "cargoHoistingAndOffloadingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action cargoHoistingAndOffload : HoistAndOffloadCargoPayload;

        @FB { featureName = "cargoRestraintAndSecuringFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action cargoRestraintAndSecuring : SecureCargoRestraintsAndMonitorStability;

        @FB { featureName = "infrastructureUmbilicalFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action infrastructureUmbilicalHookup : EstablishSurfaceInfrastructureUmbilicals;
    }

    // =========================================================================
    // 7. Civil Construction & Earthmoving Variation Point
    // =========================================================================

    variation action def CivilConstructionVariationPoint {
        doc /* Variation point for planetary site preparation, grading, compaction, and berm building. */

        @FB { featureName = "regolithExcavationAndHaulingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action regolithExcavationAndHaul : ExcavateAndHaulRegolith;

        @FB { featureName = "surfaceGradingAndCompactingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action surfaceGradingAndCompaction : GradeAndCompactSurface;

        @FB { featureName = "bermBuildingAndStabilizingFeature"; featureModel = "FunctionalFeatureModel"; }
        variant action bermBuildingAndStabilization : BuildAndStabilizeProtectiveBerm;
    }

    // =========================================================================
    // 8. Composite Functional Architectures Realizing Operational Variants
    // =========================================================================

    action def LunarTerrainVehicleFunctionalArchitecture {
        doc /* Functional architecture for unpressurized crewed sortied rovers (e.g. artemisBaseExploration, landingSiteExploration). */
        
        // Concurrent common core functional infrastructure
        action powerManagement : ManageElectricalPower;
        action thermalManagement : ManageThermalBalance;
        action healthAndFDIR : MonitorPlatformHealthAndFDIR;
        action dustAndSealManagement : ManageSurfaceDustAndSeals;
        action communications : PerformCommunicationsAndTelemetry;

        // Locomotion and guidance
        action navigation : NavigationVariationPoint;
        action locomotion : ExecuteWheeledLocomotion;

        // Crew accommodations and science payload
        action crewSupport : CrewAccommodationsVariationPoint;
        action scienceTools : SciencePayloadVariationPoint;
        action primaryPower : PrimaryPowerVariationPoint;
    }

    action def PressurizedRoverFunctionalArchitecture {
        doc /* Functional architecture for multi-week pressurized mobile habitats (e.g. longTraverse, permanentlyShadowedRegionExploration, lightChasing). */
        
        // Concurrent common core functional infrastructure
        action powerManagement : ManageElectricalPower;
        action thermalManagement : ManageThermalBalance;
        action healthAndFDIR : MonitorPlatformHealthAndFDIR;
        action dustAndSealManagement : ManageSurfaceDustAndSeals;
        action communications : PerformCommunicationsAndTelemetry;

        // High-endurance navigation and wheeled locomotion
        action navigation : NavigationVariationPoint;
        action locomotion : ExecuteWheeledLocomotion;

        // Pressurized ECLSS, intravehicular science laboratory, and environmental extremes
        action lifeSupportAndHabitation : CrewAccommodationsVariationPoint;
        action laboratoryInvestigation : SciencePayloadVariationPoint;
        action environmentalSurvival : ThermalRegimeVariationPoint;
        action primaryPower : PrimaryPowerVariationPoint;
    }

    action def AutonomousCargoHaulerFunctionalArchitecture {
        doc /* Functional architecture for uncrewed logistics transport assets (e.g. isruDeployment, moonBaseCargoMovement). */
        
        // Common core platform functions
        action powerManagement : ManageElectricalPower;
        action thermalManagement : ManageThermalBalance;
        action healthAndFDIR : MonitorPlatformHealthAndFDIR;
        action dustAndSealManagement : ManageSurfaceDustAndSeals;
        action communications : PerformCommunicationsAndTelemetry;

        // Autonomous waypoint navigation and heavy chassis locomotion
        action navigation : NavigationVariationPoint;
        action locomotion : ExecuteWheeledLocomotion;

        // Autonomous cargo handling, tie-down, and umbilical utility connection
        action uncrewedConfiguration : CrewAccommodationsVariationPoint;
        action cargoManipulation : LogisticsCargoVariationPoint;
        action primaryPower : PrimaryPowerVariationPoint;
    }

    action def CivilConstructionVehicleFunctionalArchitecture {
        doc /* Functional architecture for heavy autonomous civil engineering rovers (e.g. terrainPreparation). */
        
        // Common core platform functions
        action powerManagement : ManageElectricalPower;
        action thermalManagement : ManageThermalBalance;
        action healthAndFDIR : MonitorPlatformHealthAndFDIR;
        action dustAndSealManagement : ManageSurfaceDustAndSeals;
        action communications : PerformCommunicationsAndTelemetry;

        // Earthmoving locomotion and terrain navigation
        action navigation : NavigationVariationPoint;
        action locomotion : ExecuteWheeledLocomotion;

        // Civil tooling, grading, compacting, and berm shaping
        action uncrewedConfiguration : CrewAccommodationsVariationPoint;
        action earthmovingTask : CivilConstructionVariationPoint;
        action primaryPower : PrimaryPowerVariationPoint;
    }

    action def RoboticProspectorRoverFunctionalArchitecture {
        doc /* Functional architecture for precursor autonomous volatiles prospecting rovers (e.g. polarVolatilesProspecting). */
        
        // Common core platform functions
        action powerManagement : ManageElectricalPower;
        action thermalManagement : ManageThermalBalance;
        action healthAndFDIR : MonitorPlatformHealthAndFDIR;
        action dustAndSealManagement : ManageSurfaceDustAndSeals;
        action communications : PerformCommunicationsAndTelemetry;

        // Autonomous terrain navigation and locomotion
        action navigation : NavigationVariationPoint;
        action locomotion : ExecuteWheeledLocomotion;

        // Rotary-percussive drill, spectrometer suite, and cryogenic/PSR thermal survival
        action uncrewedConfiguration : CrewAccommodationsVariationPoint;
        action volatilesScience : SciencePayloadVariationPoint;
        action thermalAdaptation : ThermalRegimeVariationPoint;
        action primaryPower : PrimaryPowerVariationPoint;
    }

}
