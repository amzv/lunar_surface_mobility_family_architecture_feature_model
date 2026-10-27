package FunctionalFeatures {
    private import PLEML::*;
    private import CoSMAPackage::*;
    
    // Canonical PLEML Feature Model for Functional Variability
    #featureModel occurrence def NutritionFunctionalFeatureModel {
        doc /* Feature Model organizing functional variability for nutrition acquisition. */
        
        #featureTree occurrence functionalFeatureTree :> featureTrees {
            // Mandatory core functional feature
            #feature occurrence targetDetectionFeature;
            
            // Functional variability point for mobility
            #feature occurrence locomotionFunctionKind[1];
            #feature occurrence terrestrialMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence aquaticMobility[0..1] :> locomotionFunctionKind default null;
            
            // Functional variability point for food handling
            #feature occurrence foodHandlingKind[1];
            #feature occurrence masticationHandling[0..1] :> foodHandlingKind default null;
            #feature occurrence raptorialHandling[0..1] :> foodHandlingKind default null;
        }
    }
    
    // Lightweight Functional Action Definitions
    action def DetectTargetFood :> Function;
    
    action def TerrestrialPursuit :> Function;
    action def AquaticPursuit :> Function;
    
    action def MasticateFood :> Function;
    action def TearAndGulpFood :> Function;

    // 150% Functional Architecture with Variation Points
    action def IngestNutritionFunction :> Function {
        action detectTargetFood : DetectTargetFood;
        
        variation action mobilizeTowardTarget {
            variant action terrestrialPursuit : TerrestrialPursuit;
            variant action aquaticPursuit : AquaticPursuit;
        }
        
        variation action chopAndIngestFood {
            variant action masticateFood : MasticateFood;
            variant action tearAndGulpFood : TearAndGulpFood;
        }
    }
    
    // Feature Bindings linking functional variants to features
    #FeatureBinding dependency from IngestNutritionFunction::detectTargetFood to NutritionFunctionalFeatureModel::functionalFeatureTree::targetDetectionFeature;
    #FeatureBinding dependency from IngestNutritionFunction::mobilizeTowardTarget::terrestrialPursuit to NutritionFunctionalFeatureModel::functionalFeatureTree::terrestrialMobility;
    #FeatureBinding dependency from IngestNutritionFunction::mobilizeTowardTarget::aquaticPursuit to NutritionFunctionalFeatureModel::functionalFeatureTree::aquaticMobility;
    #FeatureBinding dependency from IngestNutritionFunction::chopAndIngestFood::masticateFood to NutritionFunctionalFeatureModel::functionalFeatureTree::masticationHandling;
    #FeatureBinding dependency from IngestNutritionFunction::chopAndIngestFood::tearAndGulpFood to NutritionFunctionalFeatureModel::functionalFeatureTree::raptorialHandling;
}
