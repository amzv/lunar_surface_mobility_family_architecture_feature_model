package AnimalPhysicalFeatureModel {
    private import PLEML::*;

    #featureTree occurrence physicalFeatureTree : FeatureTree {

        #feature occurrence locomotionOrganFeature : Feature {
            #feature occurrence legsRealization : Feature;
            #feature occurrence finsRealization : Feature;
            #feature occurrence wingsRealization : Feature;

            assert constraint locomotionOrganXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (legsRealization, finsRealization, wingsRealization);
            }
        }

        #feature occurrence foodProcessingOrganFeature : Feature {
            #feature occurrence teethRealization : Feature;
            #feature occurrence beakRealization : Feature;

            assert constraint foodProcessingOrganXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (teethRealization, beakRealization);
            }
        }
    }
}
