package BiologicalOperations {
    private import CoSMAPackage::*;
    private import FunctionalFeatures::*;
    
    // Operational Scenario tracing feasibility via perform
    abstract use case def IngestNutritionScenario :> OperationalScenario {
        subject organism : VehicleMember {
            // Feasibility established: operational subject performs the functional actions
            perform action detectTargetFood : DetectTargetFood;
            perform action terrestrialPursuit : TerrestrialPursuit;
            perform action masticateFood : MasticateFood;
        }
    }
}
