package FunctionalFeatureModel {

    private import PLEML::*;
    private import ScalarValues::*;

    // Canonical PLEML Feature Model for Lunar Mobility Functional Features
    #featureModel occurrence def LunarFunctionalFeatureModel {
        doc /* Feature Model organizing 150% functional variability for lunar surface mobility systems.
               Encompasses surface locomotion, ground contact, power generation and storage,
               extreme environment thermal control, electrostatic regolith dust mitigation,
               communications, navigation, science prospecting, logistics handling,
               civil construction, and crew habitation. */

        #featureTree occurrence functionalFeatureTree :> featureTrees {

            // --- Locomotion & Mobility Variability ---
            #feature occurrence locomotionFunctionKind[1];
            #feature occurrence wheeledMobility[0..1] :> locomotionFunctionKind default null;
            #feature occurrence trackedMobility[0..1] :> locomotionFunctionKind default null;

            // --- Ground Contact Variability ---
            #feature occurrence groundContactFunctionKind[1];
            #feature occurrence compliantTireContact[0..1] :> groundContactFunctionKind default null;
            #feature occurrence wireMeshContact[0..1] :> groundContactFunctionKind default null;

            // --- Power Generation Variability ---
            #feature occurrence powerGenerationFunctionKind[1];
            #feature occurrence solarPowerGeneration[0..1] :> powerGenerationFunctionKind default null;

            // --- Power Storage Variability ---
            #feature occurrence powerStorageFunctionKind[1];
            #feature occurrence batteryPowerStorage[0..1] :> powerStorageFunctionKind default null;
            #feature occurrence fuelCellPowerStorage[0..1] :> powerStorageFunctionKind default null;

            // --- Thermal Management Variability ---
            #feature occurrence thermalManagementFunctionKind[1];
            #feature occurrence heatPipeRadiativeRejection[0..1] :> thermalManagementFunctionKind default null;
            #feature occurrence radioisotopeThermalSurvival[0..1] :> thermalManagementFunctionKind default null;
            #feature occurrence activePumpedLoopCooling[0..1] :> thermalManagementFunctionKind default null;

            // --- Environmental & Regolith Dust Mitigation Variability ---
            #feature occurrence dustMitigationFunctionKind[1];
            #feature occurrence electrodynamicDustRepulsion[0..1] :> dustMitigationFunctionKind default null;
            #feature occurrence hermeticDustExclusion[0..1] :> dustMitigationFunctionKind default null;
            #feature occurrence mechanicalDustWiping[0..1] :> dustMitigationFunctionKind default null;

            // --- Communication & Data Relay Variability ---
            #feature occurrence communicationFunctionKind[1];
            #feature occurrence directToEarthComms[0..1] :> communicationFunctionKind default null;
            #feature occurrence orbitalMeshRelayComms[0..1] :> communicationFunctionKind default null;

            // --- Navigation & Guidance Variability ---
            #feature occurrence navigationFunctionKind[1];
            #feature occurrence autonomousVisionLidarNav[0..1] :> navigationFunctionKind default null;
            #feature occurrence suitedCrewManualControl[0..1] :> navigationFunctionKind default null;

            // --- Science & Volatiles Prospecting Variability ---
            #feature occurrence scienceSamplingFunctionKind[1];
            #feature occurrence rotaryPercussiveDrilling[0..1] :> scienceSamplingFunctionKind default null;
            #feature occurrence volatileSpectrometry[0..1] :> scienceSamplingFunctionKind default null;
            #feature occurrence cryogenicSampleStorage[0..1] :> scienceSamplingFunctionKind default null;
            #feature occurrence ambientSampleStorage[0..1] :> scienceSamplingFunctionKind default null;

            // --- Logistics & Cargo Handling Variability ---
            #feature occurrence cargoHandlingFunctionKind[1];
            #feature occurrence roboticCraneOffloading[0..1] :> cargoHandlingFunctionKind default null;
            #feature occurrence palletTransportSecuring[0..1] :> cargoHandlingFunctionKind default null;

            // --- Civil Works & Construction Variability ---
            #feature occurrence constructionFunctionKind[1];
            #feature occurrence regolithExcavationAndGrading[0..1] :> constructionFunctionKind default null;

            // --- Crew Habitation & Support Variability ---
            #feature occurrence crewHabitationFunctionKind[1];
            #feature occurrence pressurizedCabinECLSS[0..1] :> crewHabitationFunctionKind default null;
            #feature occurrence suitportDirectIngressEgress[0..1] :> crewHabitationFunctionKind default null;
        }
    }

}

