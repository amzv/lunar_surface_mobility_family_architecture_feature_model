package PhysicalFeatures {
    private import PLEML::*;
    private import CoSMAPackage::*;
    private import FunctionalFeatures::*;
    
    // Canonical PLEML Feature Model for Physical Realization Alternatives
    #featureModel occurrence def OrganismPhysicalFeatureModel {
        doc /* Feature Model defining physical realization alternatives. */
        
        #featureTree occurrence physicalRealizationTree :> featureTrees {
            // Locomotion apparatus variation point
            #feature occurrence locomotionApparatusKind[1];
            #feature occurrence quadrupedLegs[0..1] :> locomotionApparatusKind default null;
            #feature occurrence aquaticFins[0..1] :> locomotionApparatusKind default null;
            #feature occurrence aerialWings[0..1] :> locomotionApparatusKind default null;
            
            // Ingestion apparatus variation point
            #feature occurrence ingestionApparatusKind[1];
            #feature occurrence carnassialJaw[0..1] :> ingestionApparatusKind default null;
            #feature occurrence hornedBeak[0..1] :> ingestionApparatusKind default null;
            #feature occurrence grindingMolars[0..1] :> ingestionApparatusKind default null;
        }
    }
    
    // Abstract Technical Components
    abstract part def LocomotionApparatus :> TechnicalComponent;
    abstract part def FoodProcessingApparatus :> TechnicalComponent;

    // Concrete Physical Part Definitions with Functional Allocations
    part def QuadrupedLegs :> LocomotionApparatus {
        perform action pursuit : FunctionalFeatures::TerrestrialPursuit;
    }
    
    part def AquaticFins :> LocomotionApparatus {
        perform action pursuit : FunctionalFeatures::AquaticPursuit;
    }

    part def AerialWings :> LocomotionApparatus;
    
    part def CarnassialJaw :> FoodProcessingApparatus {
        perform action gulpFood : FunctionalFeatures::TearAndGulpFood;
    }
    
    part def HornedBeak :> FoodProcessingApparatus {
        perform action gulpFood : FunctionalFeatures::TearAndGulpFood;
    }

    part def GrindingMolars :> FoodProcessingApparatus {
        perform action masticate : FunctionalFeatures::MasticateFood;
    }

    // 150% Reference Physical Architecture with SysML v2 Variation Points
    part def OrganismPlatform :> MassedComponent {
        variation part locomotionOrgan {
            variant part quadrupedLegs : QuadrupedLegs;
            variant part aquaticFins : AquaticFins;
            variant part aerialWings : AerialWings;
        }
        variation part ingestionOrgan {
            variant part carnassialJaw : CarnassialJaw;
            variant part hornedBeak : HornedBeak;
            variant part grindingMolars : GrindingMolars;
        }
    }
    
    // Feature Bindings linking physical variant parts to physical features
    #FeatureBinding dependency from OrganismPlatform::locomotionOrgan::quadrupedLegs to OrganismPhysicalFeatureModel::physicalRealizationTree::quadrupedLegs;
    #FeatureBinding dependency from OrganismPlatform::locomotionOrgan::aquaticFins to OrganismPhysicalFeatureModel::physicalRealizationTree::aquaticFins;
    #FeatureBinding dependency from OrganismPlatform::locomotionOrgan::aerialWings to OrganismPhysicalFeatureModel::physicalRealizationTree::aerialWings;

    #FeatureBinding dependency from OrganismPlatform::ingestionOrgan::carnassialJaw to OrganismPhysicalFeatureModel::physicalRealizationTree::carnassialJaw;
    #FeatureBinding dependency from OrganismPlatform::ingestionOrgan::hornedBeak to OrganismPhysicalFeatureModel::physicalRealizationTree::hornedBeak;
    #FeatureBinding dependency from OrganismPlatform::ingestionOrgan::grindingMolars to OrganismPhysicalFeatureModel::physicalRealizationTree::grindingMolars;
}
