package functional_features {
    private import PLEML::*;
    private import CoSMAPackage::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Functional Variability
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityFunctionalFeatureModel {
        doc /* Canonical PLEML Feature Model organizing the 150% functional feature tree
               for the Surface Mobility Family Architecture across lunar and planetary operations. */

        #featureTree occurrence functionalFeatureTree :> featureTrees {
            
            // -----------------------------------------------------------------
            // 1. Locomotion Functional Feature Variation Point
            // -----------------------------------------------------------------
            #feature occurrence locomotionFunctionKind[1];
            #feature occurrence localSortieMobility[0..1] :> locomotionFunctionKind default null {
                doc /* Short-range surface traversal within crew walk-back limits. */
            }
            #feature occurrence regionalHabitationMobility[0..1] :> locomotionFunctionKind default null {
                doc /* Long-range, multi-day excursions spanning regional exploration transects. */
            }
            #feature occurrence extremeColdPSRMobility[0..1] :> locomotionFunctionKind default null {
                doc /* Deep cryogenic crater mobility in permanently shadowed regions. */
            }
            #feature occurrence heavyCargoHaulageMobility[0..1] :> locomotionFunctionKind default null {
                doc /* High-traction transport and haulage of modular lander cargo and plants. */
            }
            #feature occurrence civilTerrainManipulationMobility[0..1] :> locomotionFunctionKind default null {
                doc /* Earthmoving, scraping, hauling, and compacting regolith for civil works. */
            }
            #feature occurrence roboticProspectingMobility[0..1] :> locomotionFunctionKind default null {
                doc /* Uncrewed robotic surface mobility for polar volatile prospecting. */
            }

            // -----------------------------------------------------------------
            // 2. Navigation & Guidance Functional Feature Variation Point
            // -----------------------------------------------------------------
            #feature occurrence navigationControlKind[1];
            #feature occurrence manualCrewPilotedDriving[0..1] :> navigationControlKind default null {
                doc /* Astronaut direct manual driving via cockpit controls. */
            }
            #feature occurrence autonomousWayfinding[0..1] :> navigationControlKind default null {
                doc /* Autonomous waypoint navigation with onboard hazard detection and avoidance. */
            }
            #feature occurrence remoteTeleoperation[0..1] :> navigationControlKind default null {
                doc /* Remote driving via ground control or orbital station teleoperation. */
            }

            // -----------------------------------------------------------------
            // 3. Life Support & Habitation Functional Feature Variation Point
            // -----------------------------------------------------------------
            #feature occurrence habitationFunctionKind[0..1];
            #feature occurrence openAmbientCrewSupport[0..1] :> habitationFunctionKind default null {
                doc /* Support for suited crew on unpressurized platforms with suit umbilicals. */
            }
            #feature occurrence closedCabinECLSS[0..1] :> habitationFunctionKind default null {
                doc /* Pressurized shirt-sleeve environmental control, life support, and living quarters. */
            }

            // -----------------------------------------------------------------
            // 4. Payload Handling & Logistics Functional Feature Variation Point
            // -----------------------------------------------------------------
            #feature occurrence payloadHandlingKind[0..1];
            #feature occurrence lightToolAndSampleCarriage[0..1] :> payloadHandlingKind default null {
                doc /* Transport of hand tools, small geological containers, and deployable sensors. */
            }
            #feature occurrence automatedPalletHandling[0..1] :> payloadHandlingKind default null {
                doc /* Autonomous loading, securing, transit, and offloading of standard logistics pallets. */
            }
            #feature occurrence heavyAssetOffloadingAndUmbilical[0..1] :> payloadHandlingKind default null {
                doc /* Offloading heavy industrial assets from landers and connecting utility umbilicals. */
            }
            #feature occurrence regolithEarthmovingAndGrading[0..1] :> payloadHandlingKind default null {
                doc /* Excavation, grading, leveling, and berm construction using civil implements. */
            }

            // -----------------------------------------------------------------
            // 5. Scientific Exploration & In-Situ Analysis Feature Variation Point
            // -----------------------------------------------------------------
            #feature occurrence scienceExplorationKind[0..1];
            #feature occurrence surfaceSampleCollection[0..1] :> scienceExplorationKind default null {
                doc /* Collection and ambient containment of surface rocks and regolith samples. */
            }
            #feature occurrence deepSubsurfaceCryoDrilling[0..1] :> scienceExplorationKind default null {
                doc /* Rotary-percussive drilling to 1-meter depth for cryogenic ice cores. */
            }
            #feature occurrence cryogenicVolatilePreservation[0..1] :> scienceExplorationKind default null {
                doc /* Hermetic storage and sub-40 K thermal preservation of frozen volatile samples. */
            }
            #feature occurrence inSituAnalyticalSpectrometry[0..1] :> scienceExplorationKind default null {
                doc /* In-situ elemental and mineralogical analysis via neutron, NIR, and mass spectrometers. */
            }
            #feature occurrence onboardLaboratoryTriage[0..1] :> scienceExplorationKind default null {
                doc /* Internal glovebox sample triage, petrographic examination, and preliminary assay. */
            }

            // -----------------------------------------------------------------
            // 6. Crew Surface Ingress & Egress Feature Variation Point
            // -----------------------------------------------------------------
            #feature occurrence crewAccessKind[0..1];
            #feature occurrence unpressurizedStepAccess[0..1] :> crewAccessKind default null {
                doc /* Direct walk-up step and harness mounting for suited crew. */
            }
            #feature occurrence pressurizedAirlockSuitportAccess[0..1] :> crewAccessKind default null {
                doc /* Suitport docking and depressurizable airlock transit with dust mitigation. */
            }
        }
    }

    // =========================================================================
    // Lightweight Functional Action Definitions
    // =========================================================================

    // Locomotion Actions
    action def ExecuteLocalSortieMobility :> Function;
    action def ExecuteRegionalHabitationMobility :> Function;
    action def ExecuteExtremeColdPSRMobility :> Function;
    action def ExecuteHeavyCargoHaulageMobility :> Function;
    action def ExecuteCivilTerrainManipulationMobility :> Function;
    action def ExecuteRoboticProspectingMobility :> Function;

    // Navigation & Guidance Actions
    action def NavigateViaCrewManualPiloting :> Function;
    action def NavigateViaAutonomousWayfinding :> Function;
    action def NavigateViaRemoteTeleoperation :> Function;

    // Habitation & Life Support Actions
    action def SupportUnpressurizedCrewEVA :> Function;
    action def SustainPressurizedCabinHabitation :> Function;

    // Payload Handling & Logistics Actions
    action def TransportLightToolsAndSamples :> Function;
    action def TransferAndStowPalletizedCargo :> Function;
    action def OffloadHeavyAssetAndConnectUmbilicals :> Function;
    action def ExcavateGradeAndCompactRegolith :> Function;

    // Science & Prospecting Actions
    action def CollectSurfaceGeologicalSamples :> Function;
    action def DrillDeepSubsurfaceCryogenicCore :> Function;
    action def PreserveCryogenicVolatileSamples :> Function;
    action def PerformInSituAnalyticalSpectrometry :> Function;
    action def TriageAndAnalyzeSamplesInOnboardLab :> Function;

    // Crew Access Actions
    action def IngressEgressUnpressurizedStation :> Function;
    action def IngressEgressPressurizedAirlockSuitport :> Function;

    // =========================================================================
    // 150% Functional Architecture with Variation Points
    // =========================================================================
    action def SurfaceMobilityFunction :> Function {
        doc /* 150% reference functional architecture encapsulating all functional
               capabilities and variation points across the surface mobility product line. */

        variation action executeLocomotion {
            variant action localSortie : ExecuteLocalSortieMobility;
            variant action regionalHabitation : ExecuteRegionalHabitationMobility;
            variant action extremeColdPSR : ExecuteExtremeColdPSRMobility;
            variant action heavyCargoHaulage : ExecuteHeavyCargoHaulageMobility;
            variant action civilTerrainManipulation : ExecuteCivilTerrainManipulationMobility;
            variant action roboticProspecting : ExecuteRoboticProspectingMobility;
        }

        variation action guideAndNavigate {
            variant action crewPiloted : NavigateViaCrewManualPiloting;
            variant action autonomous : NavigateViaAutonomousWayfinding;
            variant action teleoperated : NavigateViaRemoteTeleoperation;
        }

        variation action provideLifeSupportAndHabitation {
            variant action unpressurizedSupport : SupportUnpressurizedCrewEVA;
            variant action pressurizedCabinECLSS : SustainPressurizedCabinHabitation;
        }

        variation action handlePayloadAndLogistics {
            variant action lightToolCarriage : TransportLightToolsAndSamples;
            variant action palletHandling : TransferAndStowPalletizedCargo;
            variant action heavyAssetOffloading : OffloadHeavyAssetAndConnectUmbilicals;
            variant action regolithModification : ExcavateGradeAndCompactRegolith;
        }

        variation action conductScienceAndProspecting {
            variant action surfaceSampling : CollectSurfaceGeologicalSamples;
            variant action cryoDrilling : DrillDeepSubsurfaceCryogenicCore;
            variant action cryoPreservation : PreserveCryogenicVolatileSamples;
            variant action inSituSpectrometry : PerformInSituAnalyticalSpectrometry;
            variant action onboardLabTriage : TriageAndAnalyzeSamplesInOnboardLab;
        }

        variation action accommodateCrewAccess {
            variant action unpressurizedSeatAccess : IngressEgressUnpressurizedStation;
            variant action airlockSuitportAccess : IngressEgressPressurizedAirlockSuitport;
        }
    }

    // =========================================================================
    // Mandatory Feature Bindings (#FeatureBinding)
    // =========================================================================

    // Locomotion Bindings
    #FeatureBinding dependency from SurfaceMobilityFunction::executeLocomotion::localSortie to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::localSortieMobility;
    #FeatureBinding dependency from SurfaceMobilityFunction::executeLocomotion::regionalHabitation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::regionalHabitationMobility;
    #FeatureBinding dependency from SurfaceMobilityFunction::executeLocomotion::extremeColdPSR to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::extremeColdPSRMobility;
    #FeatureBinding dependency from SurfaceMobilityFunction::executeLocomotion::heavyCargoHaulage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heavyCargoHaulageMobility;
    #FeatureBinding dependency from SurfaceMobilityFunction::executeLocomotion::civilTerrainManipulation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::civilTerrainManipulationMobility;
    #FeatureBinding dependency from SurfaceMobilityFunction::executeLocomotion::roboticProspecting to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::roboticProspectingMobility;

    // Navigation & Guidance Bindings
    #FeatureBinding dependency from SurfaceMobilityFunction::guideAndNavigate::crewPiloted to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::manualCrewPilotedDriving;
    #FeatureBinding dependency from SurfaceMobilityFunction::guideAndNavigate::autonomous to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::autonomousWayfinding;
    #FeatureBinding dependency from SurfaceMobilityFunction::guideAndNavigate::teleoperated to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::remoteTeleoperation;

    // Habitation & Life Support Bindings
    #FeatureBinding dependency from SurfaceMobilityFunction::provideLifeSupportAndHabitation::unpressurizedSupport to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::openAmbientCrewSupport;
    #FeatureBinding dependency from SurfaceMobilityFunction::provideLifeSupportAndHabitation::pressurizedCabinECLSS to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::closedCabinECLSS;

    // Payload Handling & Logistics Bindings
    #FeatureBinding dependency from SurfaceMobilityFunction::handlePayloadAndLogistics::lightToolCarriage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::lightToolAndSampleCarriage;
    #FeatureBinding dependency from SurfaceMobilityFunction::handlePayloadAndLogistics::palletHandling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::automatedPalletHandling;
    #FeatureBinding dependency from SurfaceMobilityFunction::handlePayloadAndLogistics::heavyAssetOffloading to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::heavyAssetOffloadingAndUmbilical;
    #FeatureBinding dependency from SurfaceMobilityFunction::handlePayloadAndLogistics::regolithModification to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::regolithEarthmovingAndGrading;

    // Science & Prospecting Bindings
    #FeatureBinding dependency from SurfaceMobilityFunction::conductScienceAndProspecting::surfaceSampling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::surfaceSampleCollection;
    #FeatureBinding dependency from SurfaceMobilityFunction::conductScienceAndProspecting::cryoDrilling to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::deepSubsurfaceCryoDrilling;
    #FeatureBinding dependency from SurfaceMobilityFunction::conductScienceAndProspecting::cryoPreservation to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::cryogenicVolatilePreservation;
    #FeatureBinding dependency from SurfaceMobilityFunction::conductScienceAndProspecting::inSituSpectrometry to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::inSituAnalyticalSpectrometry;
    #FeatureBinding dependency from SurfaceMobilityFunction::conductScienceAndProspecting::onboardLabTriage to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::onboardLaboratoryTriage;

    // Crew Access Bindings
    #FeatureBinding dependency from SurfaceMobilityFunction::accommodateCrewAccess::unpressurizedSeatAccess to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::unpressurizedStepAccess;
    #FeatureBinding dependency from SurfaceMobilityFunction::accommodateCrewAccess::airlockSuitportAccess to SurfaceMobilityFunctionalFeatureModel::functionalFeatureTree::pressurizedAirlockSuitportAccess;
}
