---
name: Functional Decomposition and Feature Modeling
description: Standardizes the systems engineering process of delineating operations into functions, identifying feasible functions via traceability (perform/allocate), and structuring 150% functional and physical feature models into functional_features.sysml and physical_features.sysml using canonical PLEML syntax, mandatory #FB feature bindings, and SysML v2 variability.
---

# Functional Decomposition & Feature Modeling Protocol

This skill standardizes the engineering progression from high-level operations to decomposed functions, mission-feasible functions via traceability, and 150% reference feature models in SysML v2 using `Auxiliary_Models/PLEML.sysml`.

> [!IMPORTANT]
> - **Process Only**: Do not perform quantitative performance, thermal, or mass trade evaluations.
> - **150% Reference Models Only**: Creating concrete 100% feature configurations (`FeatureConfiguration` / vehicle instance binding) is out of scope.
> - **No Feature Constraints**: Constraints between features (`requiresFeatures`, `xorFeatures`, etc.) are out of scope.
> - **Mandatory Feature Binding (`#FB`)**: All functional actions and physical variants must explicitly link to their corresponding features via `#FB` dependencies for automated machine traceability.
> - **Lightweight Abstraction**: Do **not** create detailed internal action flows, low-level logic, or intricate part internal parameters. Focus strictly on **clear architectural naming** and **traceability**.
> - **Validation**: All model syntax and consistency checks must adhere to the `sysml_validation` skill (`python UTILITY/scripts/validate_model.py --repo-path .`).

---

## 1. The Core Progression

The modeling methodology follows three sequential stages:

```
+-------------------------------------------------------------------------------+
| Step 1: Operational Reasoning & Functional Decomposition                      |
|   - Analyze the operational scenario (CoSMAPackage::OperationalScenario)      |
|   - Delineate operations into necessary constituent actions/functions         |
|   - Keep actions lightweight: focus on concise naming and high-level role      |
|   - Exemplar: Nutrition Ingestion Operation requires:                         |
|       * Target Detection (sense food)                                         |
|       * Locomotion / Mobility (reach/catch food)                              |
|       * Food Ingestion / Chopping / Handling (process food)                   |
+-------------------------------------------------------------------------------+
                                        |
                                        v
+-------------------------------------------------------------------------------+
| Step 2: Feasible Function Identification via Traceability                     |
|   - Establish feasibility through SysML v2 / CoSMA constructs:                |
|       * `perform`: Operational performer / subject performs candidate function|
|       * `allocate`: Allocate scenario activities / capabilities to functions  |
|   - Trace which functional variants are feasible for a given operating        |
|     envelope (e.g., aquatic pursuit in water vs. terrestrial running on land) |
+-------------------------------------------------------------------------------+
                                        |
                                        v
+-------------------------------------------------------------------------------+
| Step 3: 150% Feature Modeling & Mandatory Feature Binding (#FB)               |
|                                                                               |
|   [Target 1: Product Line/Functional/functional_features.sysml]               |
|     - Canonical PLEML #featureModel with #featureTree :> featureTrees         |
|     - Multiplicities, specialization (:>), default null                       |
|     - Action definitions with SysML v2 `variation action` / `variant action`  |
|     - Link actions to features via `#FeatureBinding dependency from ... to ...`|
|                                                                               |
|   [Target 2: Product Line/Physical/physical_features.sysml]                   |
|     - Canonical PLEML #featureModel organizing physical realizations          |
|       (Legs vs. Fins vs. Wings; Canine Teeth vs. Beaks vs. Molars)            |
|     - 150% platform `part def` with `variation part` / `variant part` usages  |
|     - Link parts to features via `#FeatureBinding dependency from ... to ...`  |
|     - Allocate physical variants to functional actions via `perform action`   |
+-------------------------------------------------------------------------------+
```

---

## 2. Step-by-Step Modeling Guide

### Step 1: Operational Reasoning & Functional Decomposition
1. **Analyze the Operational Scenario**: Start from the operational concept (defined in `Product Line/Operational`), examining what the system of interest and actors must accomplish.
2. **Delineate Constituent Functions**: Break down the operation into discrete actions required for execution.
   - *Archetype*: For an organism to ingest food, it must detect target food, mobilize toward it, capture/restrain it, and mechanically chop/process it.
3. **Formulate Lightweight Functional Actions**: Model these using `CoSMAPackage::Function` or SysML v2 `action def`.
   - Do **not** model detailed internal state machines or subaction flow diagrams.
   - Focus on clear names that reflect the functional capability.

### Step 2: Feasible Function Identification via Traceability
1. Different operational environments demand different functional capabilities.
2. **Establish Feasibility via SysML v2 / CoSMA Traceability Constructs**:
   - **`perform`**: The operational subject (e.g., `subject vehicle : VehicleMember`) performs the candidate function (`perform action <name> : <ActionDef>;`).
   - **`allocate`**: Allocate operational actions or required capabilities (`part requiredCapabilities : Capability`) to functional actions.
3. Traceability explicitly identifies which functional variants are **feasible** for the specific operational context.

### Step 3: Generating 150% Feature Models (Target Files)

#### Target File 1: `Product Line/Functional/functional_features.sysml`
- Encapsulates the complete functional feature space of the system family.
- Uses canonical PLEML syntax (`#featureModel`, `#featureTree`, `#feature`, specialization `:>`, `default null`).
- Declares lightweight SysML v2 action definitions and variation points (`variation action` / `variant action`).
- **Mandatory Feature Binding**: Each action variant is bound to its corresponding feature in the tree via a `#FeatureBinding` (or `#FB`) dependency:
  ```sysml
  #FeatureBinding dependency from IngestNutritionFunction::mobilizeTowardTarget::terrestrialPursuit to NutritionFunctionalFeatureModel::functionalFeatureTree::terrestrialMobility;
  ```

#### Target File 2: `Product Line/Physical/physical_features.sysml`
- Encapsulates the 150% physical reference architecture and realization alternatives.
- Structures physical features using canonical PLEML syntax:
  - *Mobility Apparatus*: Legs vs. Fins vs. Wings.
  - *Food Ingestion Apparatus*: Canine Teeth vs. Horned Beak vs. Grinding Molars.
- Declares lightweight SysML v2 platform parts with variation points (`variation part` / `variant part`).
- **Mandatory Feature Binding**: Each physical part variant declares a `#FeatureBinding` (or `#FB`) dependency to its corresponding physical feature:
  ```sysml
  #FeatureBinding dependency from OrganismPlatform::locomotionOrgan::quadrupedLegs to OrganismPhysicalFeatureModel::physicalRealizationTree::quadrupedLegs;
  ```
- **Functional Allocation**: Each physical part variant allocates the realized function via `perform action <name> : FunctionalFeatures::<ActionDef>;`.

---

## 3. SysML v2 & PLEML Modeling Patterns (Domain-Agnostic Archetype)

### 3.1 Traceability of Feasibility from Operational Scenarios
```sysml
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
```

### 3.2 Target 1: `Product Line/Functional/functional_features.sysml`
```sysml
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
```

### 3.3 Target 2: `Product Line/Physical/physical_features.sysml`
```sysml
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
```

---

## 4. Verification Workflow
Whenever SysML v2 code is written or modified following this process:
1. Run the local validator script:
   ```powershell
   python UTILITY/scripts/validate_model.py --repo-path .
   ```
2. Verify that:
   - `Product Line/Functional/functional_features.sysml` and `Product Line/Physical/physical_features.sysml` parse cleanly in the SysML v2 kernel.
   - All `PLEML` `#featureModel`, `#featureTree`, `#feature`, and `#FB` bindings resolve without syntax errors.
   - All `perform` allocations link valid action and part definitions.
