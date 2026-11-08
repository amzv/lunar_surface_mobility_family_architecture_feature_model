# Subjective observations of the experiments

## Single shot no judging v1:

### Functional Layer
 The prompt did not include explicit calls to reason through hidden functions. I think the functions closely mimic the operation (like RegionalHabitationMobility) making the functional exercise not useful. Another complaint that I have is that some of the functions already have an assumption of the physical realization (mentions of ECLSS and solar)
 There were 34 functions identified. 
 The cardinalities used were senseless. For functions cardinality doesn't make much sense
 There was a good binding of the functions with the action definitions. 

 ### Physical Layer
 The inclusion of a binding time of production for every feature was not good!
 The running gear and chassis type descriptions were very high level and don't communicate expressly the variability. The correctness papers though do appear relevant. 
 Completeness with the functional is not realized although it passes the completeness check. 
 Similar issues with cardinality as the first, where it makes no sense
 There were 30 functions identified
 Human completeness will catch many missing parts (communications, radiations)

 ## Single-shot-no judging v2
 ### Functional
 It identifies 5 core features that are not evident from the operations. They don't induce any variability. 
 Keeps assuming some physical realization. 
 Maintains the cardinality issues. 
 Produces 55 features.

### Physical
Drops the higher level chassis descriptions to add concrete descriptions that are much more relevant. 
However, these physical descriptions are not appearing on functions. 
All binding times are in production again, which makes no sense. 
 There are negative features (noPayload) which could be handled through cardinality based rules in the feature instead. 
The citations included by the correctness skill are not hallucinate (i.e. the citation document exists), but the content in the paper does not match the feature its providing evidence for.
Everything has 3 features! 
There is no feature binding from physical features to parts. 
It creates 43 features. 

## Single-shot-with-judging v1
The main difference between v1 and v2 is that the skill does not reference any goal with the judging.
### Functional
Similar issues, where the functional description makes an assumption. 
Rules to enforce cardinality make more sense here. 
Proposed modular architecture to bind features and actions. 
Produced 38 features

### Physical
Proposed a modular modeling approach where features, part definitions and bindings are realized in separate packages.
The issue of content of citations not backing up the feature is even more prevalent here! A lot of the citations default to the work of Costes and Farmer for the Apollo LRV
Provides 39 different features.

## Single-shot with judging
The evaluation skills include a goal
### Functional
It did not follow a modular architecture that split the feature model and function definitions.
It proposed a pattern that repaeated operation in locomotion.
It mentions possible physical realizations while detailing the functional features.
Overall, it presented 44 functional features.

### Physical
The physical features were very similar as v1 but citations looked better grounded. 
However, there were still some errors (for instance, the mention of a low gain patch antenna in VIPER).
It proposed 41 possible physical features. 
Very similar structure between the physical and functional. 
Could this have been forced by the traceability goals?

## Multi-shot no judging
Produced a modular architecture for both the functional and the physical layers. 
It also included a readme describing the work.

### Functional
The decomposition of the functions in the functional definition was really thorough.
It contained actual functions but I'm not sure that the flows it proposes with the then statements make any actualy sense. 
Could this be a sign that breaking it down in multiple steps leads to better performance because context rot is avoided? I don't have proof but this seems to be a hint at something like that. 
Proposes a set of 7 core features with no variability. Overall it included 38 features and proposed some constraints. The inclusion of constraints was out of scope of this paper as that requires additional level of reasoning and different class of evidence.
There were some features that were not binded in the subarchitecture. 

### Physical
There is a similar preservation of the functional architecture. 
The XOR constraints don't really make logical sense. It could have been handled by cardinality better. But these instructions were not part of the skills so this is a potential area of improvement.
The correctness citations exhibit better grounding of the evidence.
There were 34 features elicited with a direct mapping between them.

## Multiple shot with judging v1
No definition of a goal within the skills.
### Functional
The definition of actions is detailed and relevant, but the flow in which they try to be arranged is not logical.
The features however, mostly refer to the physical layer and I don't fully agree with it. 
In total, it presented 34 features.

### Physical
There are some core features defined that have alternatives elicited in the description but the model could not reason to split them into separate features.
This is contrary to the principle of variability modeling!
In total, it generated 34 features with similar issues with the binding time. 

## Multiple shot with judging v2
Very similar outputs as v1!
### Physical 
Similar issues where features express variability in the \doc comment but then don't elicit those alternatives as features. 
The physical architecture is not very well connected semantically (by associating the feature names) or structurally (by using the feature bindings) with the feature model. 
Similar issues with unreasonable binding times for the features


## Concluding remarks
Could it be that the "functional feature" thought is steering the model into physical descriptions?
It appears that breaking the tasks significantly in separate tasks tends to lead to better outputs, as in my opinion the best output came from the multiple steps with judging afterwards. 
There is a need to refine skills to describe the modeling patterns that are desired.
The functional feature task does not appear to be particularly useful. This can be related to the heavier semantic meaning of feature as a physical attribute. 
Nonetheless, even smaller models can have the ability to reason good functional decompositions.
The lack of certain functions, like radiation protection, be controlled better by being more explicit about the characteristics of the operational environment in the operational layer. 
