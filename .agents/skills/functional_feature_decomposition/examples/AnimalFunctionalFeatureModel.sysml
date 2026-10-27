package AnimalFunctionalFeatureModel {
    private import PLEML::*;

    #featureTree occurrence functionalFeatureTree : FeatureTree {

        #feature occurrence coreMobilityFeature : Feature;

        #feature occurrence mobilityModeFeature : Feature {
            #feature occurrence terrestrialMode : Feature;
            #feature occurrence aerialMode : Feature;
            #feature occurrence aquaticMode : Feature;

            assert constraint mobilityModeXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (terrestrialMode, aerialMode, aquaticMode);
            }
        }

        #feature occurrence foodProcessingFeature : Feature {
            #feature occurrence shearingProcessing : Feature;
            #feature occurrence grindingProcessing : Feature;

            assert constraint processingXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (shearingProcessing, grindingProcessing);
            }
        }

        #feature occurrence specializedAssimilationFeature : Feature {
            #feature occurrence ruminantAssimilation : Feature;

            assert constraint ruminantRequiresGrinding : RequiresConstraint {
                in owningFeature = ruminantAssimilation;
                in requiredFeatures = (foodProcessingFeature.grindingProcessing);
            }
        }
    }
}
