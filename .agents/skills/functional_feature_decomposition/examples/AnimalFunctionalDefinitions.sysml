package AnimalFunctionalDefinitions {
    private import PLEML::*;
    private import AnimalFunctionalFeatureModel::*;

    action def ProvideMobility {
        in targetLocation : ScalarValues::String;
    }

    action def TerrestrialLocomotion :> ProvideMobility;
    action def AerialFlight :> ProvideMobility;
    action def AquaticSwimming :> ProvideMobility;

    variation action def MobilityVariationPoint {
        @FB { featureName = "terrestrialMode"; featureModel = "AnimalFunctionalFeatureModel"; }
        variant action terrestrial : TerrestrialLocomotion;

        @FB { featureName = "aerialMode"; featureModel = "AnimalFunctionalFeatureModel"; }
        variant action aerial : AerialFlight;

        @FB { featureName = "aquaticMode"; featureModel = "AnimalFunctionalFeatureModel"; }
        variant action aquatic : AquaticSwimming;
    }

    action def ProcessFood {
        in rawItem : ScalarValues::String;
    }

    action def ShearingAction :> ProcessFood;
    action def GrindingAction :> ProcessFood;

    variation action def FoodProcessingVariationPoint {
        @FB { featureName = "shearingProcessing"; featureModel = "AnimalFunctionalFeatureModel"; }
        variant action shearing : ShearingAction;

        @FB { featureName = "grindingProcessing"; featureModel = "AnimalFunctionalFeatureModel"; }
        variant action grinding : GrindingAction;
    }

    action def RealizeSurvivalOperation {
        action mobility : MobilityVariationPoint;
        then action process : FoodProcessingVariationPoint;
    }
}
