package AnimalPhysicalVariability {
    private import PLEML::*;
    private import AnimalPhysicalDefinitions::*;
    private import AnimalPhysicalFeatureModel::*;

    variation part def LocomotionOrganVariationPoint {
        @FB { featureName = "legsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part legs : Leg;

        @FB { featureName = "finsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part fins : Fin;

        @FB { featureName = "wingsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part wings : Wing;
    }

    variation part def FoodProcessingOrganVariationPoint {
        @FB { featureName = "teethRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part teeth : Teeth;

        @FB { featureName = "beakRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part beak : Beak;
    }

    part def AnimalBody {
        part locomotionOrgan : LocomotionOrganVariationPoint;
        part feedingOrgan : FoodProcessingOrganVariationPoint;
    }
}
