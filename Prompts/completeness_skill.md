
How would you evaluate completeness of the model? My first guess is by using the functional decomposition as a base and counting the number of realizations per function. A complete model would have at least one physical realization. And the all functions can trace back to a use case
12:55 PM
Your proposal is a good starting point. It's a bidirectional traceability coverage check: every function traces up to a use case and down to at least one physical realization. I'd keep it as the core, but on its own it misses some gaps. Here's how I'd build on it.

1. Core: traceability coverage (your proposal, made precise)
Check	Rule	Catches
Upward	Every functional variant action (and each non-varying action) is performed by at least one operational use case	Functions with no use case behind them (orphans)
Downward	Every functional variant is performed by at least one physical part def	Functions with no physical realization
Use-case coverage	Every use case performs at least one function	Operations with no supporting functions
Physical orphans	Every physical variant performs at least one function	Parts with no purpose, or a function that's missing. In the skill's example, AerialWings performs nothing.
Feature binding	Every variant has a #FB, and every #feature has at least one bound element	Feature trees and the architecture drifting apart
What to count: count leaf variants, not variation points. A variation point counts as complete only when each of its variants is realized, not just one of them.

2. Realization depth, not just ≥1
Count realizations per function and look at the spread:

0: incomplete.
1: complete, but the product line has no choice there. Is that deliberate?
2 or more: real variability.
For a product line, functions with exactly one realization are worth flagging, since variety is the point of a 150% model.

3. Per-scenario coverage (stronger than a global ≥1)
One realization somewhere in the model can hide a gap. If the only part realizing a function doesn't work in a given environment (e.g., regolith or low gravity), that use case can't actually be served. Check instead that for each use case, there is at least one path use case → function → part where every link fits that mission's environment. This ties completeness to dimension 2 of your correctness rubric (mission and environmental applicability).

4. The gap counting can't see: missing functions
All of the above only checks what's already in the model. To check whether the functional decomposition itself is complete, you need an outside reference:

Reference-system replay: for each real vehicle in References/ (e.g., LRV, VIPER, Curiosity), check that the 150% model can express it as a configuration. Anything it can't express is a missing function or feature.
Taxonomy checklist: map functions against a standard set of rover subsystems: mobility, power, thermal, GNC, comms, C&DH, crew accommodation, and so on.
Suggested metrics
Upward coverage = traced functions / all functions
Downward coverage = realized functions / all functions
Orphan counts (functions, parts, use cases, unbound features)
Realization-depth histogram
Scenario feasibility = feasible use cases / all use cases
Reference-system coverage = reference vehicles expressible / all reference vehicles
Implementation: following the Nomograph skill, this would be a script that queries the knowledge graph, not regex over the .sysml files. It would read the perform and #FB edges and output a coverage report. Want me to write it, and possibly a completeness_evaluation skill alongside your correctness rubric?

12:55 PM
1:00 PM
You're right on both counts.

1. What I described was traceability
Orphan checks and up/down links test whether the model is internally connected, not whether it's complete. A model can be perfectly traced and still leave out half the domain.

The usual framing (Lindland, Sindre & Sølvberg, Understanding Quality in Conceptual Modeling, IEEE Software, 1994) gives three properties that don't overlap:

Dimension	Question	What it's compared against	Analogy
Syntactic / structural (traceability goes here)	Is the model well-formed and connected?	The modeling rules	Precondition
Correctness (semantic validity)	Is every statement in the model true and relevant?	Evidence about each element	Precision
Completeness	Is everything that should be there actually there?	An outside reference set	Recall
Correctness looks only at what's in the model. Completeness looks only at what's missing from it. Traceability then works as a gate you pass before scoring, not as a third score.

2. Keeping completeness separate from correctness
Completeness means comparing the model M against a reference set D, built independently, for the same scope:

Completeness = |M ∩ D| / |D|

To keep it separate from correctness, three rules:

Only check presence. If a reference function or realization exists in the model, it counts. Whether it's applicable, mature, or well cited is left to correctness.
Don't filter by applicability. Leaving out a known option (e.g., wheel-legs) counts as incomplete even if it would later score badly on correctness. Otherwise the correctness rubric creeps back in.
Fix scope before you build D. The one real risk of overlap is relevance ("does a boat count?"). Settle it once, up front, with a scope statement (e.g., "crewed and uncrewed planetary surface mobility"). Don't decide it element by element with the rubric.
Anything in M that isn't in D doesn't count for or against completeness. It goes to correctness, or it's novel.

3. Applying it per layer
Layer	Reference set D (independent sources)	Missing items look like
Operational	Use cases from mission ConOps / DRMs	An operation with no use case
Functional	Functions taken from reference vehicles (LRV, VIPER, Curiosity, etc.) and/or a standard subsystem taxonomy	A missing function (e.g., no hazard detection)
Physical	Catalog of known realization types per function (wheels, tracks, legs, wheel-legs, hopping, etc.)	An alternative left out of the design space
4. Open decision
This only works as well as D does. Which reference sources would you accept as authoritative? Options: a hand-curated set of reference vehicles, a published taxonomy (e.g., NASA Technology Taxonomy), mission DRMs, or a combination. Once that's settled, I can draft a completeness rubric that sits next to your correctness one.

1:00 PM
My concern with the ground truth though is that if an operation requires an additional function, it will still be overlooked because those assumptions might be different from the base architecture
1:20 PM
You're right. A reference set built from past vehicles carries those vehicles' assumptions with it. If a new operation needs a function nobody built before (say, far-side ops that need a relay function, or crew ingress under dust), comparing against precedent won't flag it. Precedent only measures how much of the known solution space you cover. It can't tell you whether your functions are sufficient for your own operations.

So completeness should be split into two parts, and the functional layer should rest mainly on the second:

Sub-measure	Question	Reference	Best for
Coverage	Did we include the known alternatives?	Precedent catalog	Physical layer (design space)
Sufficiency	Do the functions, taken together, fully accomplish each operation?	Derived from the operation itself	Functional layer
How to derive sufficiency without precedent
The idea is to make each operation's assumptions explicit and checkable, so a missing function shows up as something left unresolved. Three ways to do it, which complement each other:

Precondition chaining. Write each operation as an initial state and a goal state. Give each function preconditions and effects. The operation is sufficient if the chain reaches the goal and every precondition is met by an earlier function or by a stated environmental assumption. Any precondition left unmet points to a missing function. Example: "Traverse to site" needs "position known". Nothing provides it, so you're missing localize.

Flow closure (Functional Basis, Hirtz et al., 2002, Research in Engineering Design). Trace the energy, material, and signal flows through each operation. Every flow that enters must be transformed, stored, or exported by some function. A flow with no handler, such as dust coming in or waste heat with nowhere to go, points to a missing function. The vocabulary is domain-independent, so it doesn't carry rover-specific assumptions.

Assumption delta. List the base architecture's assumptions explicitly (e.g., direct-to-Earth comms, sunlit operations, no crew). For each operation, mark which of these it breaks. Each broken assumption must be covered by a function or explicitly ruled out of scope. This targets exactly your concern: operations that don't fit the base architecture.

Why this stays independent of the other two
Not traceability: traceability asks whether links exist. Sufficiency asks whether the linked functions are enough.
Not correctness: sufficiency is purely logical and ignores whether any realization works or is mature. A function can be required, present, and still score badly on correctness.
Honest limitation
No method can prove completeness. Unknown unknowns stay unknown. What these methods do is turn hidden assumptions into ones you can audit. Two practical safeguards:

Run the derivation several times independently (different analysts or agent passes).
Track saturation: new functions found per pass. When that drops to zero, you have evidence, not proof, that you're close.
Which derivation would you like as the primary sufficiency check? Precondition chaining maps most naturally onto SysML v2 action pre/post conditions. Flow closure is the most domain-neutral. Assumption delta is the cheapest and goes straight at your concern. It could also be a combination.

1:20 PM
So this one looks very labor intensive then! And I agree that it should be to get fully to that point. What could a good MVP be for this? Should it focus on the traceability?
1:23 PM
Use traceability for the MVP, but as a gate, not as the completeness score. On its own it would score 100% on a model that's missing functions, which is exactly the blind spot you raised. The cheapest way to cover that is to add a lightweight assumption delta.

MVP: two tiers
Tier 1: Traceability gate (automated, essentially free)

A Nomograph script reads the perform and #FB edges.
It reports unrealized functions, functions with no use case, orphan parts, and unbound features.
Pass or fail, run on every model change.
Report it as "structurally connected", never as "complete".
Tier 2: Assumption-delta sufficiency (light, agent-drafted, you review)

List the base architecture's assumptions once, roughly 10–15 of them: power, comms, illumination, terrain, crew presence, thermal environment, autonomy level, and so on.
For each operation, fill in one row against that list:
Operation	Assumption	Status	Resolution
Far-side traverse	Direct-to-Earth comms	Broken	RelayComms function / GAP
PSR excursion	Sunlit operations	Broken	ThermalSurvival function
...	...	Holds	—
Metric: broken assumptions resolved ÷ broken assumptions total. Each GAP is a concrete candidate missing function.
Effort: one table per operation. An agent drafts it and you review it. That's minutes per operation, not days.
Deferred past the MVP
Precondition chaining and flow closure: bring these in for high-risk operations only.
Saturation tracking: an easy upgrade later. Run Tier 2 two or three times with independent agent passes and count new GAPs per pass.
Physical coverage against a precedent catalog.
Why this cut
Separate from correctness: neither tier looks at applicability or TRL.
Targets your actual concern: a new operation that needs a new function shows up as a broken assumption with no resolution.
Low effort: Tier 1 is automated. Tier 2 grows with the number of operations, not the number of functions.
Want me to start with the Tier 1 script? I can also look at the operational package first and draft the base assumption list, so you can see what Tier 2 would look like for your model.

1:23 PM
Can you explain more tier 2? I didn't get it
1:24 PM
The core idea
Every architecture rests on assumptions about the world it operates in, usually unstated. Functions exist to deal with conditions. If a condition was assumed away, nobody wrote a function for it.

Analogy: a city car assumes paved roads, a gas station nearby, and mild weather. Send it on an Arctic expedition and each broken assumption creates a need:

"Gas station nearby" breaks → you need to carry extra fuel.
"Mild weather" breaks → you need to heat the engine.
Checking that every function has a part (Tier 1) would never reveal this. The missing functions aren't in the model at all, so nothing looks broken.

Tier 2 writes those assumptions down and checks each operation against them.

The procedure
List the base assumptions: what the base architecture takes for granted. Do this once.
For each operation, go through the list: does this assumption still hold here?
For each broken assumption, check the model:
A function handles it → ✅ resolved
Deliberately excluded → ⚪ out of scope
Nothing handles it → ❌ GAP, a candidate missing function
Score: resolved ÷ (broken − out of scope).
Worked example (rover)
Base assumptions:

A1: Sunlight is available (solar power works).
A2: Earth is in line of sight (direct comms).
A3: Slopes are under 15°.
A4: No crew on board.
Operation: "Explore a permanently shadowed crater"

Assumption	Holds?	Function in model that handles it?	Result
A1 Sunlight	❌ Broken	StoreEnergy exists	✅ Resolved
A2 Earth visible	❌ Broken (crater walls block it)	None	❌ GAP → "Relay communications"
A3 Gentle slopes	❌ Broken (steep crater walls)	TraverseSteepTerrain exists	✅ Resolved
A4 No crew	✔ Holds	—	—
Result: 2 of 3 broken assumptions resolved (67%), plus one concrete candidate missing function, Relay communications.

Tier 1 would have passed this model, because every function that exists is linked properly. Tier 2 finds what isn't there.

Who does what
Agent: reads the operations, drafts the assumption list, and fills in the tables.
You: review the assumption list once, then skim each table to confirm or reject the GAPs.
The assumption list is the part that needs real thought. Once it's agreed, the per-operation checks are quick. Would it help if I drafted a real assumption list from your operational package?

1:24 PM
I don't agree with this. I think those base assumptions have too many unkown unkowns
1:26 PM
That's a fair objection. The assumption list is open-ended in the same way the function list is, so Tier 2 only moves the unknown unknowns somewhere else. It doesn't remove them.

That points to a cleaner split. Requirements engineering separates two kinds of completeness (e.g., Zowghi & Gervasi, 2003):

Internal completeness	External completeness
Question	Is everything the model refers to actually defined and resolved within the model?	Does the model capture everything the real domain needs?
Reference	The model itself (closed world)	The outside world (open world)
Unknown unknowns	None by construction	Can't be avoided
Automatable	Yes	No
So yes: the MVP should be internal completeness
That's essentially your first instinct. Your pushback still holds, though: this is internal completeness, not completeness in general. With that label it's an honest metric with a clear meaning, and it stays separate from correctness.

Checks (all derivable from the model's own content):

Every use case performs at least one function.
Every function traces to at least one use case.
Every functional variant has at least one physical realization.
Every variation point has at least one variant, and every feature has a #FB binding.
Per-operation realizability: for each use case, every function it needs has a realization. This is a pure graph check with no environmental judgment, so it doesn't overlap with correctness.
Output: coverage ratios plus a list of what's missing, generated by a Nomograph script.

External completeness: deferred, stated as a limitation
When you come back to it, the most defensible approach avoids listing assumptions up front. Capture–recapture estimation comes from software inspection research (Eick et al., 1992). Several independent reviewers, human or agent, each look for missing functions. The overlap between their findings gives a statistical estimate of how many items nobody found yet. It quantifies the unknown unknowns without having to name them.

Want me to build the internal-completeness script? I'd start by querying the model through Nomograph to see which perform and #FB links are actually present.

1:26 PM
Ok. Completeness will be split between two. The first is the internal completeness. And the second part is the human in the loop, where a SME provides a score qualitatively based on the observations. 
learn
 and create a skill for the bidirectional internal consistency that includes a call to a script that can be audited
1:29 PM
I've put the proposal in 
learning_proposal.md
 for your review. Following the /learn process, no skill or script files have been written yet.

It covers a new internal_completeness_evaluation skill, a fix to the Nomograph skill, and a spec for an auditable script. While checking the model I found two problems that change what the script can do:

Nomograph can't see two of the links the check depends on. Version 0.2.0 leaves both perform action inside part defs and @FB {…} annotations out of its index. I confirmed this on AutonomousPerceptionSuite: it comes back with no members, and its perform doesn't appear. The function→part and feature-binding checks need both. So the script needs a small extractor for exactly those two constructs, with every match logged by file and line. Your Nomograph skill forbids regex on .sysml files, so this would be an explicit exception.

The model has no machine-readable link from operations to functions. The composite functional architectures name their operations only in comments (e.g. "e.g. artemisBaseExploration"). The operation↔function checks would currently report 0%. I recommend reporting that as a gap and adding formal links to the model separately. Reading names out of the comments wouldn't be auditable.

Decisions I need from you (D1–D3 in the proposal):

D1: OK to make the logged exception for perform and @FB?
D2: Report the missing operation→function link as a gap, or add formal links to the model first?
D3: Is a 4-level scale right for the SME score? The agent prepares the report but never assigns that grade.
You said "internal consistency"; I've called it internal completeness throughout, to match the split we agreed on. Tell me if you'd prefer the other name.

Explore Index
Explore2
Learning Proposal
1:29 PM
1:38 PM
I've updated 
learning_proposal.md
. D2 and D3 are recorded as decided, and D1 now lists the alternatives. Nothing has been written to the skills or scripts yet.

D1: options for reading perform and @FB. First, a correction: none of Nomograph's commands can see these two constructs, including sysml parse, its raw parser output. So any route that relies only on Nomograph loses them. The options are:

A. Small targeted extractor: matches only those two patterns and logs file:line for every hit. It's fast and works offline, but it reads the text rather than the model's meaning, so it won't resolve imports or aliases.
B. SysML v2 API server: the sysml-v2 MCP is already configured. You publish the model and query its perform and metadata elements. This is exact, but the server has to be running.
C. Jupyter SysML kernel: the same reference engine validate_model.py already uses. Also exact, but slow to start and awkward to script.
D. Syside Automator: a Python library that loads the full model. Fast and exact, but it needs a license.
E. Our own tree-sitter parse: reads the syntax tree rather than raw text. The grammar may not cover these constructs, since Nomograph's own parse drops them.
F. Fix upstream in Nomograph: the right long-term answer, but the timeline isn't ours.
G. Change the model so Nomograph sees the links: not recommended, since it bends the model to fit the tool.
I recommend A by default, with B as an optional cross-check flag that reports any disagreement, plus filing F in parallel. A gives quick results with file:line evidence, and B confirms them against the model's actual semantics.

D2: C1/C2 will report 0% with "no machine-readable trace" and list each operation and architecture affected.

D3: your 5-level rubric is in, graded by the most severe omission found. The script also produces:

an SME review packet in plain language, with no grade and no correctness data;
a blank assessment template for the SME's omissions table, grade, and sign-off. The script won't overwrite it once an SME has filled it in.
The agent never assigns the grade or categorizes omissions.

Which D1 option do you want? Once you pick one and approve the proposal, I'll create the skill, update the Nomograph skill, build the script, and run a baseline report.

Learning Proposal
1:38 PM
Let's use A with the extractor as part of the utility scripts. And proceed with the learning plan
1:41 PM
1:41 PM
Let's use A with the extractor as part of the utility scripts. And proceed with the learning plan
1:42 PM
The learning plan is implemented:

1. New Skill Created


SKILL.md
 (Internal Completeness Evaluation):
Defines the two-part protocol: Part 1 (automated, auditable closed-world bidirectional traceability) and Part 2 (human-in-the-loop qualitative score using your 5-level omission-severity rubric).
Enforces strict independence from the correctness rubric (no applicability/TRL cross-contamination).
2. Known Limitations Documented
Updated 

SKILL.md
 (Nomograph SysML Parsing):
Documented that nomograph-sysml 0.2.0 does not index internal perform action in part defs or @FB metadata attributes, necessitating targeted lexical extraction with file:line audit records until supported upstream.
3. Auditable Evaluation Utility Script


evaluate_internal_completeness.py
:
Uses Nomograph 0.2.0 for the overall knowledge graph and a scoped, line-tracked extractor for perform and @FB links.
Generates the machine-readable JSON metrics, Markdown audit report, SME review packet, and human assessment template.
Initial Baseline Results
The script was executed against the repository:

powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/evaluate_internal_completeness.py --repo-path .
Check ID	Verification Rule	Result	Coverage	Status
C1	Operation → Function Traceability	0 / 11	0.0%	FAIL (Missing formal machine-readable trace)
C2	Function → Operation Traceability	0 / 5	0.0%	FAIL (Referenced only in docstrings)
C3	Function → Physical Realization	22 / 22	100.0%	PASS
C4	Physical → Function Allocation	25 / 25	100.0%	PASS
C5	Element ↔ Feature Binding (@FB)	47 / 47	100.0%	PASS
C6	Variation Point Integrity	62 / 62	100.0%	PASS
C7	Per-Architecture Realizability	5 / 5	100.0%	PASS
Generated Artifacts
Audit Report: 

internal_completeness_report.md
Structured Data: 

internal_completeness_report.json
SME Review Packet: 

sme_review_packet.md
SME Assessment Template: 

sme_assessment.md