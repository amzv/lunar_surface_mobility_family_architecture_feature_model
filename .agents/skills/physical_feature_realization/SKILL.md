---
name: Physical Feature Realization and Variability Modeling
description: Guides the transition from functional decomposition to the physical domain using PLEML feature trees and SysML v2 physical components, defining physical realization alternatives (e.g., legs vs. fins, teeth vs. beaks) and variation points.
---

# Physical Feature Realization & Variability Modeling Skill

## Purpose
This skill establishes the standard methodology for transitioning from a functional architecture (functions and action flows) to the **physical domain** using **PLEML** ([PLEML.sysml](../../../Auxiliary_Models/PLEML.sysml)) and **SysML v2** physical modeling constructs. It guides the identification of alternative physical realizations that implement delineated functions and models them as a high-level feature model.

---

## Core Conceptual Model: The Animal Analogy

After functions are identified through functional decomposition, systems engineering moves into the physical domain to define **physical realizations**—the anatomical structures, organs, or physical components that implement those functions. A single function can naturally be realized in multiple ways:

### 1. Functional Demand: Locomotion / Mobility
*The animal must move to find food, seek shelter, or evade predators.*
- **Physical Realizations**:
  - **Legs**: Articulated limbs providing traction and locomotion over terrestrial surfaces.
  - **Fins**: Hydrodynamic appendages providing propulsion and maneuvering in aquatic environments.
  - **Wings**: Airfoil surfaces providing lift and flight in aerial environments.

### 2. Functional Demand: Food Processing / Chewing
*The animal must mechanically break down food items into ingestible portions.*
- **Physical Realizations**:
  - **Teeth**: Enamelled anatomical structures embedded in jaws to shear, crush, or grind food.
  - **Beak**: A rigid, keratinous external structure used for pecking, tearing, or crushing food.

---

## Methodology & Toolchain Steps

### Step 1: Identify Functions to Realize
1. Review the delineated system functions in the functional model (e.g., `ProvideMobility`, `ProcessFood`).
2. Identify the core transformations performed by each function (motion, mechanical processing, etc.).

### Step 2: Identify Physical Realization Alternatives
For each function, determine the alternative physical structures that can realize it:
- E.g., for `ProvideMobility`: `Legs`, `Fins`, or `Wings`.
- E.g., for `ProcessFood`: `Teeth` or `Beaks`.

### Step 3: Define the Physical PLEML Feature Tree
Using `PLEML.sysml`:
1. Define a physical `FeatureTree` (e.g., `occurrence physicalFeatureTree : FeatureTree`).
2. Group physical features by physical system / organ category (e.g., `locomotionOrganFeature`, `masticationOrganFeature`).
3. Model realization alternatives as child features annotated with `@<feature>`.
4. Apply `assert constraint : XORConstraint` to declare mutually exclusive physical alternatives when applicable:
   ```sysml
   assert constraint locomotionOrganXOR : XORConstraint {
       in owningFeature = that;
       in excluded = (legsRealization, finsRealization, wingsRealization);
   }
   ```

### Step 4: Define Lean Physical Components in SysML v2
Define lean `part def` components representing each physical structure:
1. Keep the part definitions minimal and focused on structure and function.
2. Allocate the function to the physical part using the SysML v2 `perform action` keyword:
   ```sysml
   part def Leg {
       perform action locomotion : ProvideMobility;
   }
   ```

### Step 5: Define Physical Variation Points & Feature Bindings
1. Define `variation part def` elements representing the variation points in the physical architecture.
2. Declare `variant part` elements for each realization alternative.
3. Bind each variant part to its corresponding PLEML feature using the `@<FB> FeatureBinding` metadata annotation:
   ```sysml
   variation part def LocomotionOrganVariationPoint {
       @<FB> { featureName = "legsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
       variant part legs : Leg;

       @<FB> { featureName = "finsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
       variant part fins : Fin;

       @<FB> { featureName = "wingsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
       variant part wings : Wing;
   }
   ```

### Step 6: Validation
Validate all created or modified SysML v2 files using the configured Python environment:
```powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/validate_model.py <path_to_sysml_file>
```
Verify that validation passes with zero errors before concluding.

---

## Reference Patterns

### Pattern A: PLEML Physical Feature Tree (Animal Example)
```sysml
package AnimalPhysicalFeatureModel {
    private import PLEML::*;

    @<featureTree>
    occurrence physicalFeatureTree : FeatureTree {

        @<feature> occurrence locomotionOrganFeature : Feature {
            @<feature> occurrence legsRealization : Feature;
            @<feature> occurrence finsRealization : Feature;
            @<feature> occurrence wingsRealization : Feature;

            assert constraint locomotionOrganXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (legsRealization, finsRealization, wingsRealization);
            }
        }

        @<feature> occurrence foodProcessingOrganFeature : Feature {
            @<feature> occurrence teethRealization : Feature;
            @<feature> occurrence beakRealization : Feature;

            assert constraint foodProcessingOrganXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (teethRealization, beakRealization);
            }
        }
    }
}
```

### Pattern B: Lean SysML v2 Physical Definitions with Functional Allocation
```sysml
package AnimalPhysicalDefinitions {
    private import AnimalFunctionalDefinitions::*;

    // Physical realizations for mobility
    part def Leg {
        perform action move : ProvideMobility;
    }

    part def Fin {
        perform action move : ProvideMobility;
    }

    part def Wing {
        perform action move : ProvideMobility;
    }

    // Physical realizations for food processing / chewing
    part def Teeth {
        perform action chew : ProcessFood;
    }

    part def Beak {
        perform action chew : ProcessFood;
    }
}
```

### Pattern C: Physical Variation Points with `@<FB>` Feature Bindings
```sysml
package AnimalPhysicalVariability {
    private import PLEML::*;
    private import AnimalPhysicalDefinitions::*;
    private import AnimalPhysicalFeatureModel::*;

    variation part def LocomotionOrganVariationPoint {
        @<FB> { featureName = "legsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part legs : Leg;

        @<FB> { featureName = "finsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part fins : Fin;

        @<FB> { featureName = "wingsRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part wings : Wing;
    }

    variation part def FoodProcessingOrganVariationPoint {
        @<FB> { featureName = "teethRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part teeth : Teeth;

        @<FB> { featureName = "beakRealization"; featureModel = "AnimalPhysicalFeatureModel"; }
        variant part beak : Beak;
    }

    part def AnimalBody {
        variation part locomotionOrgan : LocomotionOrganVariationPoint;
        variation part feedingOrgan : FoodProcessingOrganVariationPoint;
    }
}
```
