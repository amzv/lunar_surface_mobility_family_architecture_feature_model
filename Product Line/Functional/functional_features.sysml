package SubArchitectureFunctional {
    private import PLEML::*;
    private import CoSMAPackage::*;
    private import ScalarValues::*;
    private import SubArchitectureOps::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Functional Variability
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityFunctionalFeatureModel {
        doc /* Canonical PLEML Feature Model organizing the 150% functional feature tree
               for the Surface Mobility Family Architecture across lunar operational envelopes. */

        #featureTree occurrence functionalFeatureTree :> FeatureModel::featureTrees {
            // 1. Locomotion Function Variations
            #feature occurrence locomotionFunctionKind[1];
            #feature occurrence localSortieMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence regionalHabitationMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence extremeColdPSRMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence heavyCargoHaulageMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence civilTerrainManipulationMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence roboticProspectingMobility[0..1] :> locomotionFunctionKind default null;

            // 2. Ground Contact Function Variations
            #feature occurrence groundContactFunctionKind[1];
            #feature occurrence compliantTireContact[0..1] :> groundContactFunctionKind default null;
            #feature occurrence wireMeshWheelContact[0..1] :> groundContactFunctionKind default null;
            #feature occurrence continuousTrackContact[0..1] :> groundContactFunctionKind default null;

            // 3. Navigation & Tactical Control Variations
            #feature occurrence navigationControlKind[1];
            #feature occurrence manualCrewPilotedDriving[0..1] :> navigationControlKind default null;
            #feature occurrence autonomousWayfinding[0..1] :> navigationControlKind default null;
            #feature occurrence remoteTeleoperation[0..1] :> navigationControlKind default null;

            // 4. Power Generation Function Variations (Lunar Environment)
            #feature occurrence powerGenerationKind[1];
            #feature occurrence solarPowerGeneration[0..1] :> powerGenerationKind default null;

            // 5. Power Storage Function Variations (Lunar Environment & Night Survival)
            #feature occurrence powerStorageKind[1];
            #feature occurrence batteryPowerStorage[0..1] :> powerStorageKind default null;
            #feature occurrence fuelCellPowerStorage[0..1] :> powerStorageKind default null;

            // 6. Thermal Control Function Variations (Lunar Environment: Noon Rejection & Cold Survival)
            #feature occurrence thermalControlKind[1];
            #feature occurrence heatPipeRadiativeRejection[0..1] :> thermalControlKind default null;
            #feature occurrence radioisotopeHeatingSurvival[0..1] :> thermalControlKind default null;
            #feature occurrence pumpedFluidLoopCooling[0..1] :> thermalControlKind default null;

            // 7. Dust Mitigation Function Variations (Lunar Regolith Environment)
            #feature occurrence dustMitigationKind[1];
            #feature occurrence electrodynamicDustShielding[0..1] :> dustMitigationKind default null;
            #feature occurrence abrasiveDustMechanicalSealing[0..1] :> dustMitigationKind default null;
            #feature occurrence mechanicalDustBrushing[0..1] :> dustMitigationKind default null;

            // 8. Communication Function Variations (Direct-to-Earth and Lunar Far-Side/Crater Relay)
            #feature occurrence communicationKind[1];
            #feature occurrence directToEarthComm[0..1] :> communicationKind default null;
            #feature occurrence orbitalRelayComm[0..1] :> communicationKind default null;

            // 9. Payload Handling Function Variations
            #feature occurrence payloadHandlingKind[0..1];
            #feature occurrence lightToolAndSampleCarriage[0..1] :> payloadHandlingKind default null;
            #feature occurrence automatedPalletHandling[0..1] :> payloadHandlingKind default null;
            #feature occurrence heavyAssetOffloadingAndUmbilical[0..1] :> payloadHandlingKind default null;
            #feature occurrence regolithEarthmovingAndGrading[0..1] :> payloadHandlingKind default null;

            // 10. Science & Prospecting Function Variations
            #feature occurrence scienceExplorationKind[0..1];
            #feature occurrence surfaceSampleCollection[0..1] :> scienceExplorationKind default null;
            #feature occurrence deepSubsurfaceCryoDrilling[0..1] :> scienceExplorationKind default null;
            #feature occurrence cryogenicVolatilePreservation[0..1] :> scienceExplorationKind default null;
            #feature occurrence inSituAnalyticalSpectrometry[0..1] :> scienceExplorationKind default null;

            // 11. Habitation & Life Support Function Variations
            #feature occurrence habitationFunctionKind[0..1];
            #feature occurrence openAmbientCrewSupport[0..1] :> habitationFunctionKind default null;
            #feature occurrence closedCabinECLSS[0..1] :> habitationFunctionKind default null;
        }
    }

    // =========================================================================
    // Lightweight Functional Action Definitions
    // =========================================================================
    action def TraverseSurfaceViaWheels :> Function;
    action def TraverseSurfaceViaTracks :> Function;

    action def ProvideCompliantGroundContact :> Function;
    action def ProvideWireMeshGroundContact :> Function;
    action def ProvideTrackedGroundContact :> Function;

    action def NavigateAutonomouslyViaVisionLidar :> Function;
    action def ControlVehicleManuallyInSuit :> Function;
    action def TeleoperateFromRemoteConsole :> Function;

    action def GenerateSolarPhotovoltaicPower :> Function;
    action def StoreBatteryChemicalEnergy :> Function;
    action def StoreRegenerativeFuelCellEnergy :> Function;

    action def RejectHeatViaRadiativeVCHP :> Function;
    action def SustainThermalViaRHU :> Function;
    action def CirculateCoolantViaPumpedLoop :> Function;

    action def RepelDustViaElectrodynamicShield :> Function;
    action def SealJointsAgainstAbrasiveDust :> Function;
    action def WipeDustViaMechanicalBrushing :> Function;

    action def CommunicateDirectToEarth :> Function;
    action def CommunicateViaOrbitalRelay :> Function;

    action def CarryLightToolsAndSamples :> Function;
    action def SecurePalletsOnDeck :> Function;
    action def OffloadPayloadViaRoboticCrane :> Function;
    action def ExcavateAndGradeRegolith :> Function;

    action def RetrieveSurfaceGeologicalSamples :> Function;
    action def ExtractSubsurfaceCoreViaDrill :> Function;
    action def StoreSamplesCryogenically :> Function;
    action def AnalyzeVolatilesViaSpectrometry :> Function;

    action def SupportSuitedCrewInAmbient :> Function;
    action def MaintainCabinAtmosphereECLSS :> Function;

    // =========================================================================
    // 150% Reference Functional Architecture with Variation Points
    // =========================================================================
    action def SurfaceMobilityFunctionalArchitecture :> Function {
        doc /* 150% Reference Functional Architecture establishing the family variation points
               and member functions for surface mobility platforms operating in the lunar environment. */

        // 1. Locomotion Function Variation Point
        variation action locomotionVariationPoint {
            @FB { featureName = "localSortieMobility"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action localSortieMobility : TraverseSurfaceViaWheels;

            @FB { featureName = "regionalHabitationMobility"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action regionalHabitationMobility : TraverseSurfaceViaWheels;

            @FB { featureName = "extremeColdPSRMobility"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action extremeColdPSRMobility : TraverseSurfaceViaWheels;

            @FB { featureName = "heavyCargoHaulageMobility"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action heavyCargoHaulageMobility : TraverseSurfaceViaWheels;

            @FB { featureName = "civilTerrainManipulationMobility"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action civilTerrainManipulationMobility : TraverseSurfaceViaTracks;

            @FB { featureName = "roboticProspectingMobility"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action roboticProspectingMobility : TraverseSurfaceViaWheels;
        }

        // 2. Ground Contact Variation Point
        variation action groundContactVariationPoint {
            @FB { featureName = "compliantTireContact"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action compliantTireContact : ProvideCompliantGroundContact;

            @FB { featureName = "wireMeshWheelContact"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action wireMeshWheelContact : ProvideWireMeshGroundContact;

            @FB { featureName = "continuousTrackContact"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action continuousTrackContact : ProvideTrackedGroundContact;
        }

        // 3. Navigation & Driving Control Variation Point
        variation action navigationControlVariationPoint {
            @FB { featureName = "manualCrewPilotedDriving"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action manualCrewPilotedDriving : ControlVehicleManuallyInSuit;

            @FB { featureName = "autonomousWayfinding"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action autonomousWayfinding : NavigateAutonomouslyViaVisionLidar;

            @FB { featureName = "remoteTeleoperation"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action remoteTeleoperation : TeleoperateFromRemoteConsole;
        }

        // 4. Power Generation Variation Point (Lunar Environment)
        variation action powerGenerationVariationPoint {
            @FB { featureName = "solarPowerGeneration"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action solarPowerGeneration : GenerateSolarPhotovoltaicPower;
        }

        // 5. Power Storage Variation Point (Lunar Night & Multi-Day Traverse)
        variation action powerStorageVariationPoint {
            @FB { featureName = "batteryPowerStorage"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action batteryPowerStorage : StoreBatteryChemicalEnergy;

            @FB { featureName = "fuelCellPowerStorage"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action fuelCellPowerStorage : StoreRegenerativeFuelCellEnergy;
        }

        // 6. Thermal Control Variation Point (Extreme Heat & Cryogenic Survival)
        variation action thermalControlVariationPoint {
            @FB { featureName = "heatPipeRadiativeRejection"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action heatPipeRadiativeRejection : RejectHeatViaRadiativeVCHP;

            @FB { featureName = "radioisotopeHeatingSurvival"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action radioisotopeHeatingSurvival : SustainThermalViaRHU;

            @FB { featureName = "pumpedFluidLoopCooling"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action pumpedFluidLoopCooling : CirculateCoolantViaPumpedLoop;
        }

        // 7. Dust Mitigation Variation Point (Abrasive Regolith Protection)
        variation action dustMitigationVariationPoint {
            @FB { featureName = "electrodynamicDustShielding"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action electrodynamicDustShielding : RepelDustViaElectrodynamicShield;

            @FB { featureName = "abrasiveDustMechanicalSealing"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action abrasiveDustMechanicalSealing : SealJointsAgainstAbrasiveDust;

            @FB { featureName = "mechanicalDustBrushing"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action mechanicalDustBrushing : WipeDustViaMechanicalBrushing;
        }

        // 8. Communication Variation Point (Direct-to-Earth & Far-Side/Crater Relay)
        variation action communicationVariationPoint {
            @FB { featureName = "directToEarthComm"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action directToEarthComm : CommunicateDirectToEarth;

            @FB { featureName = "orbitalRelayComm"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action orbitalRelayComm : CommunicateViaOrbitalRelay;
        }

        // 9. Payload Handling Variation Point
        variation action payloadHandlingVariationPoint {
            @FB { featureName = "lightToolAndSampleCarriage"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action lightToolAndSampleCarriage : CarryLightToolsAndSamples;

            @FB { featureName = "automatedPalletHandling"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action automatedPalletHandling : SecurePalletsOnDeck;

            @FB { featureName = "heavyAssetOffloadingAndUmbilical"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action heavyAssetOffloadingAndUmbilical : OffloadPayloadViaRoboticCrane;

            @FB { featureName = "regolithEarthmovingAndGrading"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action regolithEarthmovingAndGrading : ExcavateAndGradeRegolith;
        }

        // 10. Science & Prospecting Variation Point
        variation action scienceExplorationVariationPoint {
            @FB { featureName = "surfaceSampleCollection"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action surfaceSampleCollection : RetrieveSurfaceGeologicalSamples;

            @FB { featureName = "deepSubsurfaceCryoDrilling"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action deepSubsurfaceCryoDrilling : ExtractSubsurfaceCoreViaDrill;

            @FB { featureName = "cryogenicVolatilePreservation"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action cryogenicVolatilePreservation : StoreSamplesCryogenically;

            @FB { featureName = "inSituAnalyticalSpectrometry"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action inSituAnalyticalSpectrometry : AnalyzeVolatilesViaSpectrometry;
        }

        // 11. Habitation & Life Support Variation Point
        variation action habitationVariationPoint {
            @FB { featureName = "openAmbientCrewSupport"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action openAmbientCrewSupport : SupportSuitedCrewInAmbient;

            @FB { featureName = "closedCabinECLSS"; featureModel = "SurfaceMobilityFunctionalFeatureModel"; }
            variant action closedCabinECLSS : MaintainCabinAtmosphereECLSS;
        }
    }

    // =========================================================================
    // Canonical Feature Bindings (#FeatureBinding dependencies)
    // =========================================================================
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::locomotionVariationPoint::localSortieMobility to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::localSortieMobility;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::locomotionVariationPoint::regionalHabitationMobility to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::regionalHabitationMobility;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::locomotionVariationPoint::extremeColdPSRMobility to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::extremeColdPSRMobility;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::locomotionVariationPoint::heavyCargoHaulageMobility to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heavyCargoHaulageMobility;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::locomotionVariationPoint::civilTerrainManipulationMobility to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::civilTerrainManipulationMobility;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::locomotionVariationPoint::roboticProspectingMobility to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::roboticProspectingMobility;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::groundContactVariationPoint::compliantTireContact to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::compliantTireContact;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::groundContactVariationPoint::wireMeshWheelContact to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::wireMeshWheelContact;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::groundContactVariationPoint::continuousTrackContact to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::continuousTrackContact;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::navigationControlVariationPoint::manualCrewPilotedDriving to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::manualCrewPilotedDriving;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::navigationControlVariationPoint::autonomousWayfinding to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::autonomousWayfinding;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::navigationControlVariationPoint::remoteTeleoperation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::remoteTeleoperation;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerGenerationVariationPoint::solarPowerGeneration to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::solarPowerGeneration;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerStorageVariationPoint::batteryPowerStorage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::batteryPowerStorage;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::powerStorageVariationPoint::fuelCellPowerStorage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::fuelCellPowerStorage;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalControlVariationPoint::heatPipeRadiativeRejection to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heatPipeRadiativeRejection;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalControlVariationPoint::radioisotopeHeatingSurvival to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::radioisotopeHeatingSurvival;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::thermalControlVariationPoint::pumpedFluidLoopCooling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::pumpedFluidLoopCooling;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::dustMitigationVariationPoint::electrodynamicDustShielding to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::electrodynamicDustShielding;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::dustMitigationVariationPoint::abrasiveDustMechanicalSealing to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::abrasiveDustMechanicalSealing;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::dustMitigationVariationPoint::mechanicalDustBrushing to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::mechanicalDustBrushing;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::communicationVariationPoint::directToEarthComm to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::directToEarthComm;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::communicationVariationPoint::orbitalRelayComm to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::orbitalRelayComm;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::payloadHandlingVariationPoint::lightToolAndSampleCarriage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::lightToolAndSampleCarriage;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::payloadHandlingVariationPoint::automatedPalletHandling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::automatedPalletHandling;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::payloadHandlingVariationPoint::heavyAssetOffloadingAndUmbilical to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heavyAssetOffloadingAndUmbilical;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::payloadHandlingVariationPoint::regolithEarthmovingAndGrading to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::regolithEarthmovingAndGrading;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceExplorationVariationPoint::surfaceSampleCollection to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::surfaceSampleCollection;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceExplorationVariationPoint::deepSubsurfaceCryoDrilling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::deepSubsurfaceCryoDrilling;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceExplorationVariationPoint::cryogenicVolatilePreservation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::cryogenicVolatilePreservation;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::scienceExplorationVariationPoint::inSituAnalyticalSpectrometry to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::inSituAnalyticalSpectrometry;

    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::habitationVariationPoint::openAmbientCrewSupport to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::openAmbientCrewSupport;
    #FeatureBinding dependency from SurfaceMobilityFunctionalArchitecture::habitationVariationPoint::closedCabinECLSS to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::closedCabinECLSS;

    // =========================================================================
    // 11 Composite Functional Architectures realizing Operational Scenarios
    // =========================================================================
    action def ArtemisBaseExplorationFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration. */
    }

    action def LandingSiteExplorationFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::landingSiteExploration. */
    }

    action def BasicBaseBuildingFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::basicBaseBuilding. */
    }

    action def PermanentlyShadowedRegionExplorationFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::permanentlyShadowedRegionExploration. */
    }

    action def LongTraverseFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::longTraverse. */
    }

    action def LightChasingFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::lightChasing. */
    }

    action def IsruDemoFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::isruDemo. */
    }

    action def IsruDeploymentFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::isruDeployment. */
    }

    action def MoonBaseCargoMovementFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::moonBaseCargoMovement. */
    }

    action def TerrainPreparationFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::terrainPreparation. */
    }

    action def PolarVolatilesProspectingFunctionalArchitecture :> SurfaceMobilityFunctionalArchitecture {
        doc /* Composite functional architecture realizing operational scenario:
               SubArchitectureOps::mobilitySubArchectureOperation::polarVolatilesProspecting. */
    }

    // =========================================================================
    // Formal Traceability: Composite Functional Architectures -> Operational Scenarios
    // =========================================================================
    dependency from ArtemisBaseExplorationFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::artemisBaseExploration;
    dependency from LandingSiteExplorationFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::landingSiteExploration;
    dependency from BasicBaseBuildingFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::basicBaseBuilding;
    dependency from PermanentlyShadowedRegionExplorationFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::permanentlyShadowedRegionExploration;
    dependency from LongTraverseFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::longTraverse;
    dependency from LightChasingFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::lightChasing;
    dependency from IsruDemoFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::isruDemo;
    dependency from IsruDeploymentFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::isruDeployment;
    dependency from MoonBaseCargoMovementFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::moonBaseCargoMovement;
    dependency from TerrainPreparationFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::terrainPreparation;
    dependency from PolarVolatilesProspectingFunctionalArchitecture to SubArchitectureOps::mobilitySubArchectureOperation::polarVolatilesProspecting;
}
