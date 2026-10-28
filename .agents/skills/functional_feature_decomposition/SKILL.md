---
name: Functional Feature Decomposition & Variability Modeling
description: Guides the decomposition of operational scenarios into SysML v2 functional architectures, classifying commonality and variability using PLEML feature trees and SysML v2 variation actions, exemplified via functional biological/engineering analogies.
---

# Functional Feature Decomposition & Variability Modeling

## Purpose
This skill establishes the standard methodology for translating operational scenarios (Level 2) into functional architectures (Level 3) using **PLEML** ([PLEML.sysml](file:///c:/Users/amzv3/Documents/Github/surface_mobility_family_architecture/Auxiliary_Models/PLEML.sysml)) and **SysML v2** variability language constructs.

---

## Core Conceptual Model: The Animal Analogy
Functional decomposition is the process through which an operation is delineated into specific internal and external actions that make that operation physically possible:

- **Operational Goal**: An animal must *eat to survive*.
- **Functional Realization**:
  1. **Environmental Sensing**: Detecting and locating food in the environment (vision, olfaction, echolocation).
  2. **Mobility / Locomotion**: Traveling to, stalking, or pursuing food (mechanical motive power).
  3. **Food Chopping / Handling**: Mechanically reducing food items into swallowable portions (shearing, crushing, filtering).
  4. **Metabolic Digestion**: Breaking down organic matter chemically for nutrient absorption.
- **Variability Across Profiles / Species ("Product Line Variants")**:
  - Different variants require different mobility mechanisms (*terrestrial running* vs. *aquatic swimming* vs. *aerial flight*).
  - Different food types require different chopping/handling mechanisms (*carnassial shearing* vs. *herbivore molar grinding* vs. *baleen filtration*).
  - Inter-feature dependencies exist: *Ruminant fermentation* **requires** *herbivore molar grinding* for pre-processing plant fibers.

---

## Methodology & Toolchain Steps

### Step 1: Ingest Operational Scenario & Inspect Action Flow
1. Identify the target operational scenario in `Product Line/Operational/OperationsDefinitions.sysml`.
2. Trace the action flow:
   - Initial states and preconditions (`first start;`)
   - Sequential steps (`then action ...`)
   - Branching conditions (`if ... else ...`)
   - Iteration loops (`for item in collection ...`)
3. Review corresponding variant usages in `Product Line/Operational/SubArchitectureOps.sysml` to observe which parameters and steps vary across specific missions.

### Step 2: Delineate Actions into System Functions
For each operational action, identify the internal transformations that the system must perform to bring about the operational outcome:
- **Transformation of Energy**: Mechanical motive force, power conversion/storage, thermal regulation, metabolic work.
- **Transformation of Information/Signal**: Sensing, state estimation, local mapping, path planning, remote teleoperation telemetry, coordination.
- **Transformation of Material/Matter**: Physical manipulation, grasping, cutting/chopping, containment, environmental sealing, dust clearing.

*Guiding Question*: What internal actions must the system execute (autonomously or in coordination with an actor) to achieve this operational step?

### Step 3: Classify Commonality and Variability
Assess whether each delineated function is:
- **Mandatory (Core)**: Present across all family variants (e.g., providing locomotion, monitoring health).
- **Alternative (XOR)**: Mutually exclusive mechanisms realizing the same operational intent (e.g., autonomous local path planning vs. manual teleoperation).
- **Optional / Conditional (Requires)**: Needed only under specific mission contexts or when coupled with companion features (e.g., cryogenic sample preservation, night-time illumination).

### Step 4: Model the PLEML Feature Tree & Constraints
Using the constructs defined in `Auxiliary_Models/PLEML.sysml`:
1. Define a `#featureTree` occurrence (typed by `FeatureTree`) or extend existing functional feature trees.
2. Group related functions under feature nodes prefixed by `#feature` (typed by `Feature`).
3. Apply `assert constraint : XORConstraint` to declare mutually exclusive functional options.
4. Apply `assert constraint : RequiresConstraint` to declare functional prerequisites.
5. Set `bindingTime` (`LifeCycleKind::Development`, `LifeCycleKind::Production`, or `LifeCycleKind::Operation`).

### Step 5: Synthesize the SysML v2 Functional Architecture
Organize functional models under `Product Line/Functional/`:
1. **`FunctionalDefinitions.sysml`**: Define reusable `action def` elements specifying input/output parameters and internal action flows.
2. **`SubArchitectureFunctional.sysml`**:
   - Define `variation action def` variation points and `variant action` alternatives.
   - Annotate functional elements with `@FB FeatureBinding` metadata referencing corresponding PLEML features.

### Step 6: Validation
Validate all created or modified SysML v2 files with the project validator using the configured Python environment:
```powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/validate_model.py --repo-path . --target-package <PackageNameOrPath>
```
Verify that validation passes with zero errors before concluding.

---

## Reference Patterns

### Pattern A: PLEML Feature Tree with Constraints
```sysml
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
```

### Pattern B: SysML v2 Functional Variation Points with Feature Bindings
```sysml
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
```
