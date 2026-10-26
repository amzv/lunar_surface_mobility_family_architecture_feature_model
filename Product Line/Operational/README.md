# Operational Modules: Surface Mobility Operations Architecture

This directory contains the formal **SysML v2** operational architecture models for the **Surface Mobility Family**. It defines the operational layer of the product line, establishing how surface mobility assets execute lunar and planetary missions across crewed exploration, long-range habitation traverses, logistics replenishment, civil construction, and robotic volatile prospecting.

The operational architecture strictly implements the **SysML v2 Definition vs. Usage pattern** and builds upon the **Airbus CoSMA** (Complex Systems Modeling Architecture) ontology and the NASA **Moon to Mars Architecture Definition Document (ADD)** campaign context.

---

## 1. Architectural Scope & Abstraction Hierarchy

The operational models sit at **Level 2** of the repository architecture, serving as the operational execution bridge between high-level campaign demands (Level 1) and downstream vehicle-level functional and physical allocations (Level 3):

```
┌────────────────────────────────────────────────────────────────────────┐
│ Level 0: Ontological Foundation (Auxiliary_Models/CoSMAPackage)        │
│ • OperationalScenario :> Uses, VehicleMember, Controller, Goal, Capa   │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ specializes & types
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 1: Campaign Context (Product Line Context/ & Purpose/)           │
│ • MoonToMarsObjectives (52 Goals)                                      │
│ • MoonToMarsCapabilities (208 Capabilities)                            │
│ • MoonToMarsUseCases (163 Use Cases)                                   │
│ • SubArchitecturePurpose::MobilitySubArchitecture (33 Goals, 28 Caps)  │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ satisfies, requires & refers
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 2: Operational Architecture (Product Line/Operational/)          │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │ DEFINITIONS: OperationsDefinitions.sysml                         │  │
│  │ • Domain Items: ExplorationSite, LogisticsSite, CargoPayload     │  │
│  │ • Domain Parts: ConstructionImplement, ScientificInstrument      │  │
│  │ • 6 Base Operational Scenario Use Case Definitions with Flows    │  │
│  └──────────────────────────────────┬───────────────────────────────┘  │
│                                     │ typed / specialized by           │
│  ┌──────────────────────────────────▼───────────────────────────────┐  │
│  │ USAGES: SubArchitectureOps.sysml                                 │  │
│  │ • variation use case mobilitySubArchectureOperation              │  │
│  │ • 11 Concrete Variant Operational Scenario Usages                │  │
│  │ • Traceability bindings to Goals, Capabilities & Uses            │  │
│  └──────────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────────────────┘
```

### Module Organization
The operational layer is partitioned into two complementary SysML v2 packages:

1. **[OperationsDefinitions.sysml](file:///c:/Users/amzv3/Documents/Github/surface_mobility_family_architecture/Product%20Line/Operational/OperationsDefinitions.sysml)** (`package OperationsDefinitions`):
   Defines reusable, domain-level entities, enumerations, physical payload/implement items, and **6 parameterized base operational scenario use case definitions** containing sequential action flows, decision logic, and control loops.
2. **[SubArchitectureOps.sysml](file:///c:/Users/amzv3/Documents/Github/surface_mobility_family_architecture/Product%20Line/Operational/SubArchitectureOps.sysml)** (`package SubArchitectureOps`):
   Defines the product line variation point `variation use case mobilitySubArchectureOperation` and its **11 concrete variant operational scenario usages**. Each usage binds operational parameters, redefines action steps for specific surface locales, and formally allocates satisfied NASA exploration goals, required capabilities, and referred sub-architecture use cases.

---

## 2. Definitions: `OperationsDefinitions.sysml`

`OperationsDefinitions.sysml` establishes the reusable domain vocabulary and generic operational templates.

### 2.1 Domain Items, Parts & Enumerations

| Element | Kind | Description | Properties / Attributes |
|---|---|---|---|
| `ExplorationSite` | `item def` | Designated scientific exploration site on the planetary surface. | `walkBackPossible : Boolean` (indicates whether crew can walk back to safety if vehicle fails) |
| `LogisticsSite` | `item def` | Designated surface location for logistics operations, lander landing zones, or asset deployment sites. | Base spatial reference for landing, transfer, and depots |
| `SurfaceCargoPayload` | `item def` | Cargo, modular payloads, or infrastructure hardware transported across the surface. | Represents freight, reactor modules, habitats, or utility elements |
| `ConstructionActivityKind` | `enum def` | Types of surface civil engineering activities. | `siteGrading`, `excavation`, `bermBuilding`, `landingPadConstruction`, `pathConstruction`, `dustMitigation` |
| `ConstructionWorkZone` | `item def` | Surface region designated for site-preparation or civil construction work. | `activity : ConstructionActivityKind` |
| `ConstructionImplement` | `part def` | Tooling attachment mounted to a vehicle for surface modification. | Dozer blades, backhoes, excavators, compaction rollers, microwave sintering heads |
| `ScientificInstrument` | `part def` | Analytical payload package mounted on robotic or crewed platforms. | Spectrometers (NIR, mass, neutron), regolith coring drills, stereo cameras, Alpha-Particle X-Ray Spectrometers |

---

### 2.2 Base Operational Scenario Definitions

All operational scenario definitions specialize `CoSMAPackage::OperationalScenario`, inheriting standard architectural roles:
* `subject vehicle : VehicleMember`: The platform executing the traverse or operation.
* `actor controller : Controller`: The piloting agent (crew member or autonomous system).
* `satisfy requirement goals[0..*] : Goal`: Exploration objectives satisfied by the operational scenario.
* `part requiredCapabilities[0..*]`: Campaign capabilities demanded by the scenario.
* `use case referredUses[0..*] : Uses`: References to high-level sub-architecture use cases.

#### Summary of Base Scenario Definitions

```
OperationalScenario (CoSMAPackage)
├── BasicCrewedScientificTraverse      (Unpressurized, local sortie, EVA sampling, walk-back envelope)
├── BasicCrewedUtilityTraverse         (Unpressurized/crew-assisted, infrastructure setup & tool repair)
├── ExtendedCrewedScientificTraverse   (Pressurized multi-day expedition, ECLSS, onboard lab, EVA airlock)
├── BasicLogisticsTransport            (Autonomous uncrewed, lander docking, cargo transit, offloading & hookup)
├── ConstructionActivity               (Autonomous/teleoperated, civil engineering, regolith moving, berms)
└── UncrewedScientificTraverse         (Robotic prospecting, lander egress, instrument ops, end-of-life)
```

---

### 2.3 Detailed Scenario Definitions & Action Flows

#### 1. `BasicCrewedScientificTraverse`
* **Operational Scope**: Short-duration, unpressurized crewed sortie originating from a surface base or lander, restricted to the walk-back safety envelope.
* **Roles**: `subject crewedVehicle : VehicleMember`, `actor astronaut : Controller`.
* **State / Parameters**: `isAutonomousNavigation : Boolean`, `safetyMarginsCrossed : Boolean`, `designatedSites : ExplorationSite[*]`.
* **Default Goal Allocations**: Satisfies `'AS-01 LM'`, `'LPS-02 LM'`, `'LI-06 L'`.
* **Referred Uses**: `excursionInSouthPole`.
* **Action Flow**:
  1. `selectPositioningMode`: Positions vehicle via `positionVehicleAutonomously` or `positionVehicleViaTeleoperation`.
  2. `ingressVehicleInSpacesuits`: Suited astronauts mount the vehicle.
  3. `siteExplorationLoop` (iterates over `designatedSites`):
     * `travelToDesignatedSite`: Transit within walk-back range.
     * `retrieveSamples`: Collect surface geological specimens.
     * `conductScientificExperiments`: Field experiments at the site.
     * `checkSafetyLimits`: If `safetyMarginsCrossed`, invoke `ceaseSiteVisits` to exit loop early.
  4. `returnToHabitat`: Returns crew to habitat or lander.

#### 2. `BasicCrewedUtilityTraverse`
* **Operational Scope**: Unpressurized crew-assisted utility mission to deploy, configure, inspect, and service infrastructure elements around base installations.
* **Roles**: `subject crewedVehicle : VehicleMember`, `actor astronaut : Controller`.
* **State / Parameters**: `isAutonomousNavigation : Boolean`, `safetyMarginsCrossed : Boolean`, `designatedSites : ExplorationSite[*]`.
* **Default Goal Allocations**: Satisfies `'TH-03 L'`.
* **Referred Uses**: `setupUtilization`, `deploymentRepairAssets`.
* **Action Flow**:
  1. `selectPositioningMode`: Vehicle approaches crew autonomously or via teleoperation.
  2. `deployEquipment`: Crew unpacks tools and servicing kits.
  3. `ingressVehicleInSpacesuits`: Crew mounts vehicle in EVA spacesuits.
  4. `utilityServiceLoop` (iterates over `designatedSites`):
     * `travelToDesignatedSite`: Drive to infrastructure site.
     * `deployConfigureRepairInfrastructure`: Install, connect, or service assets.
     * `checkSafetyLimits`: Monitor suit consumables; invoke `ceaseSiteVisits` if margins are exceeded.
  5. `returnToHabitat`: Safely return crew to base.

#### 3. `ExtendedCrewedScientificTraverse`
* **Operational Scope**: Multi-day to multi-week pressurized mobile expedition across hundreds of kilometers. Crew lives in a shirt-sleeve intravehicular environment with an integrated science lab and executes repeated EVAs via suitlocks or airlocks.
* **Roles**: `subject crewedVehicle : VehicleMember`, `actor astronaut : Controller`.
* **State / Parameters**: `isAutonomousNavigation : Boolean`, `safetyMarginsCrossed : Boolean`, `designatedSites : ExplorationSite[*]`.
* **Default Goal Allocations**: Satisfies `'AS-01 LM'`, `'LPS-02 LM'`, `'LI-06 L'`, `'TH-03 L'`.
* **Referred Uses**: `mobileHabitation`, `regionalExcursion`.
* **Phased Action Flow**:
  * **Phase 1: Pre-Traverse Expedition Preparation & Crew Ingress**
    * `configureVehicleSystems`: Initialize ECLSS, power, comms, and science bays.
    * `selectPositioningMode`: Autonomous or teleoperated vehicle approach to airlock.
    * `ingressVehicle`: Shirt-sleeve or suitport docking ingress.
    * `sealCabinAndVerifyPressure`: Environmental and pressure health verification.
  * **Phase 2: Multi-Day Exploration Loop (`for site in designatedSites`)**
    * `conductMorningHabitationRoutine`: Crew wake-up, hygiene/waste management, breakfast prep, ECLSS verification, and ground control planning briefing.
    * `travelToDesignatedSite`: Surface transit with `autonomousPathNavigation` or `crewPilotedNavigation`.
    * `executeSurfaceExplorationEVA`: Suit don & prebreathe, depressurize airlock, retrieve samples, deploy instruments, ingress, repressurize, and suit doff/stow.
    * `conductOnboardScientificProcessing`: Sample triage/cataloging in glovebox, spectrometry/analysis, cold/vacuum stowage, and payload rack experiments.
    * `conductEveningHabitationRoutine`: Dinner prep, personal hygiene, science telemetry downlink to Earth, vehicle recharge, and crew sleep period.
    * `checkSafetyLimits`: Early abort (`ceaseExplorationAndInitiateReturn`) if ECLSS/power margins fail.
  * **Phase 3: Expedition Return and Demobilization**
    * `returnToPrimaryHabitat`: Transit back to base outpost or lander.
    * `finalExpeditionDebarkAndTransfer`: Transfer crew, gathered samples, and research data.

#### 4. `BasicLogisticsTransport`
* **Operational Scope**: Autonomous, uncrewed logistics pipeline hauling cargo, power systems, or ISRU modules between landers, depots, and surface facilities.
* **Roles**: `subject uncrewedVehicle : VehicleMember`, `actor autonomousOps : Controller`.
* **State / Parameters**: `supportInfrastructureSetup : Boolean`, `isAutonomousNavigation : Boolean`, `landerSite : LogisticsSite`, `destinationSite : LogisticsSite`, `cargoAsset : SurfaceCargoPayload`.
* **Default Goal Allocations**: Satisfies `'TH-03 L'`, `'LI-08 L'`, `'LI-09 L'`.
* **Referred Uses**: `SmallCargoUnloading`, `LargeCargoUnloading`, `relocationinSouthPole`, `setupUtilization`, `deploymentRepairAssets`.
* **Phased Action Flow**:
  * **Phase 1: Transit to Lander and Positioning** (`navigateToLanderSite`, `approachAndAlignWithLander`).
  * **Phase 2: Cargo Interface Engagement and Loading** (`engageLoadingMechanism`, `transferCargoToPlatform`, `securePayloadAndVerifyRestraints`).
  * **Phase 3: Cargo Transit to Target Destination** (`transitToTargetLocation`, `positionAtDeploymentLocation`).
  * **Phase 4: Asset Unloading and Surface Deployment** (`prepareDeploymentSurface`, `engageUnloadingMechanism`, `releaseAndDeployAsset`, `verifyDeploymentIntegrity`).
  * **Phase 5: Post-Deployment Operations**:
    * If `supportInfrastructureSetup`: execute `supportSetupActivities` (`orientAssetAndArrays`, `connectToSurfaceInfrastructure`, `verifyInfrastructureConnections`, `egressToStagingZone`).
    * Else: execute `leaveDeploymentArea`.

#### 5. `ConstructionActivity`
* **Operational Scope**: Heavy civil engineering operations using specialized attachments to alter lunar regolith for roads, berms, and landing pads.
* **Roles**: `subject constructionVehicle : VehicleMember`, `actor autonomous : Controller`.
* **State / Parameters**: `isAutonomousNavigation : Boolean`, `workLimitsReached : Boolean`, `workZones : ConstructionWorkZone[*]`, `implement : ConstructionImplement`.
* **Default Goal Allocations**: Satisfies `'LI-04 L'`.
* **Referred Uses**: `pathErosionControl`, `dustControl`.
* **Action Flow**:
  1. `prepareForConstruction`: Topographical site survey and implement attachment/calibration.
  2. `constructionWorkLoop` (iterates over `workZones`):
     * `travelToWorkZone`: Move to designated zone.
     * `manipulateRegolith`: Scrape, rip, or excavate regolith.
     * `haulAndPlaceMaterial`: Haul and deposit material at berm or pad perimeter.
     * `compactAndShapeSurface`: Grade and compact to engineering specs.
     * `verifyWorkQuality`: Inspect grade and tolerances via LiDAR/vision.
     * `checkWorkLimits`: If `workLimitsReached`, invoke `ceaseWork`.
  3. `returnToStagingArea`: Return to depot for recharge or implement exchange.

#### 6. `UncrewedScientificTraverse`
* **Operational Scope**: Long-range robotic precursor mission. Deployed from a commercial or science lander, navigates autonomously or via Earth teleoperation, executes deep field investigations, and operates until end-of-life (EOL).
* **Roles**: `subject uncrewedVehicle : VehicleMember`, `actor autonomousOps : Controller`.
* **State / Parameters**: `isAutonomousNavigation : Boolean`, `endOfLifeReached : Boolean`, `landerSite : LogisticsSite`, `designatedSites : ExplorationSite[*]`, `scientificPayload : ScientificInstrument[*]`.
* **Default Goal Allocations**: Satisfies `'AS-03 LM'`, `'LPS-02 LM'`, `'LI-06 L'`, `'OP-05 LM'`.
* **Referred Uses**: `roboticSurveySouthPole`.
* **Phased Action Flow**:
  * **Phase 1: Deployment from the Lander**
    * Release tiedowns, boot avionics, deploy ramps, egress (autonomous or teleoperated), deploy instrument masts, and calibrate drive actuators.
  * **Phase 2: Scientific Traverse & In-Situ Experiments Loop (`for site in designatedSites`)**
    * `navigateToSite`: Terrain hazard avoidance and waypoint transit.
    * `conductScienceExperiments`: Panoramic imagery, robotic arm / sensor articulation, subsurface drilling/spectrometry, and data downlink.
    * `checkEndOfLife`: Evaluate power/thermal status; cease operations upon mission limit.
  * **Phase 3: End of Life Operations**
    * Downlink final diagnostic and scientific data dump; safe batteries and transmitters to convert the platform into a permanent surface monitoring station.

---

## 3. Usages: `SubArchitectureOps.sysml`

`SubArchitectureOps.sysml` instantiates the definitions into **11 product line operational variants** within the product line variation point `variation use case mobilitySubArchectureOperation`.

Each usage binds operational configurations, redefines scenario action steps to reflect mission-specific realities, and establishes formal traceability to:
* **Goals/Objectives**: Linked via `satisfy SubArchitecturePurpose::MobilitySubArchitecture.'<OBJ ID>'`.
* **Required Capabilities**: Typed via `part <'FN-...'> ... :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-...' :> requiredCapabilities;`.
* **Referred Use Cases**: Linked via `use case ... :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::... :> referredUses;`.

```
variation use case mobilitySubArchectureOperation
│
├── [BasicCrewedScientificTraverse]
│   ├── 1. artemisBaseExploration
│   └── 2. landingSiteExploration
│
├── [BasicCrewedUtilityTraverse]
│   ├── 3. basicBaseBuilding
│   └── 7. isruDemo
│
├── [ExtendedCrewedScientificTraverse]
│   ├── 4. permanentlyShadowedRegionExploration
│   ├── 5. longTraverse
│   └── 6. lightChasing
│
├── [BasicLogisticsTransport]
│   ├── 8. isruDeployment
│   └── 9. moonBaseCargoMovement
│
├── [ConstructionActivity]
│   └── 10. terrainPreparation
│
└── [UncrewedScientificTraverse]
    └── 11. polarVolatilesProspecting
```

---

### 3.1 Variant Operational Usage Catalog

#### 1. `artemisBaseExploration`
* **Base Definition**: `BasicCrewedScientificTraverse`
* **Operational Scope**: Unpressurized sorties originating from an established Artemis Base Camp, exploring terrain within the strict walk-back limit.
* **Key Configuration**: `designatedSites.walkBackPossible = true`.
* **Action Redefinitions**:
  * `siteExplorationLoop`: Sorties to geological stations within walk-back range.
  * `returnToHabitat`: Return to Artemis Base Camp surface habitat.
* **Goals Satisfied**: `AS-01 LM`, `LPS-02 LM`, `HS-04 LM`, `OP-06 L`, `SE-06 LM`, `TH-09 L`, `OP-05 LM`.
* **Capabilities Allocated**: `FN-M-101 L` (EVA sunlit), `FN-M-201 L` (clean tools), `FN-M-202 L` (maintain EVA), `FN-M-203 L` (ingress/egress), `FN-M-302 L` (local SP mobility), `FN-M-304 L` (PSR mobility), `FN-M-504 L` (small unconditioned samples), `FN-M-505 L` (large unconditioned samples), `FN-M-506 L` (small refrigerated samples), `FN-M-701 L` (autonomous reposition).
* **Referred Use Cases**: `excursionInSouthPole`, `eVAonLunarSurface`, `crewToolUse`, `roboticSurveySouthPole`.

#### 2. `landingSiteExploration`
* **Base Definition**: `BasicCrewedScientificTraverse`
* **Operational Scope**: Early Artemis sortie missions confined to the immediate touchdown footprint of the Human Landing System (HLS).
* **Key Configuration**: `designatedSites.walkBackPossible = true`.
* **Action Redefinitions**:
  * `ingressVehicleInSpacesuits`: Ingress vehicle directly from HLS descent ladder.
  * `siteExplorationLoop`: First-look exploration in landing zone perimeter.
  * `returnToHabitat`: Return directly to HLS.
* **Goals Satisfied**: `LI-06 L`, `LPS-02 LM`, `AS-03 LM`, `OP-05 LM`.
* **Capabilities Allocated**: `FN-M-101 L`, `FN-M-201 L`, `FN-M-203 L`, `FN-M-303 L` (distributed mobility), `FN-M-504 L`, `FN-M-701 L`.
* **Referred Use Cases**: `excursionInSouthPole`, `eVAonLunarSurface`, `crewToolUse`, `roboticSurveyDistributed`.

#### 3. `basicBaseBuilding`
* **Base Definition**: `BasicCrewedUtilityTraverse`
* **Operational Scope**: Crew-assisted assembly, cable-laying, placement, and utility integration for base infrastructure.
* **Action Redefinitions**:
  * `deployEquipment`: Unload construction, leveling, and handling tools.
  * `utilityServiceLoop`: Traverse between build sites to interconnect assets.
  * `returnToHabitat`: Return crew to habitat or airlock.
* **Goals Satisfied**: `TH-03 L`, `OP-03 LM`, `TH-02 L`.
* **Capabilities Allocated**: `FN-M-101 L`, `FN-M-104 L` (EVA cislunar), `FN-M-301 L` (ingress/egress cislunar), `FN-M-302 L`.
* **Referred Use Cases**: `assetDeployment`, `repairDeployment`, `eVAinSpace`, `crewToolUse`.

#### 4. `permanentlyShadowedRegionExploration`
* **Base Definition**: `ExtendedCrewedScientificTraverse`
* **Operational Scope**: Pressurized multi-day expedition descending into deep Permanently Shadowed Regions (PSRs) to investigate water ice and volatile cold traps under extreme cryogenic conditions (<40 K).
* **Action Redefinitions**:
  * `multiDayExplorationLoop`: Operations in darkness and extreme cold; ice coring under LiDAR and artificial illumination.
  * `returnToPrimaryHabitat`: Return crew and cryogenically preserved volatiles to base.
* **Goals Satisfied**: `AS-01 LM`, `LPS-02 LM`, `TH-03 L`, `HS-03 LM`, `LPS-03 LM`, `PPS-01 L` (planetary protection), `PPS-02 LM`, `SE-04 LM` (rapid triage), `TH-11 L` (cryogenic thermal systems).
* **Capabilities Allocated**: `FN-M-102 L` (EVA in PSRs), `FN-M-201 L`, `FN-M-202 L`, `FN-M-203 L`, `FN-M-304 L`, `FN-M-508 L` (small frozen samples), `FN-M-509 L` (large frozen samples), `FN-M-510 L` (large cryogenic samples).
* **Referred Use Cases**: `mobileHabitation`, `regionalExcursion`, `excursionsinPSR`.

#### 5. `longTraverse`
* **Base Definition**: `ExtendedCrewedScientificTraverse`
* **Operational Scope**: Regional exploration traversing hundreds of kilometers across varied geological terrain outside the South Pole operations zone over multiple weeks.
* **Action Redefinitions**:
  * `prepareExpeditionAndIngress`: Outfit vehicle with maximum consumables and autonomous ECLSS reserves.
  * `multiDayExplorationLoop`: Daily cycle covering expansive regional transects.
  * `returnToPrimaryHabitat`: Long-range return and point-to-point base recovery.
* **Goals Satisfied**: `LI-06 L`, `LPS-02 LM`, `AS-03 LM`, `AS-06 LM`, `HBS-01 LM` (crew health/exercise), `HBS-02 LM` (medical self-sufficiency), `HBS-03 LM` (human factors/workload), `OP-01 L` (Mars analog operations), `OP-05 LM`, `TH-04 LM` (closed-loop mobile ECLSS), `TH-09 L`, `LPS-01 LM`.
* **Capabilities Allocated**: `FN-M-101 L`, `FN-M-103 L` (EVA far side), `FN-M-202 L`, `FN-M-203 L`, `FN-M-305 L` (pressurized mobility), `FN-M-505 L`, `FN-M-507 L` (large refrigerated samples), `FN-M-602 L` (relocate assets outside South Pole), `FN-M-701 L`.
* **Referred Use Cases**: `mobileHabitation`, `regionalExcursion`, `relocationoutSouthPole`, `roboticSurveyFarSide`.

#### 6. `lightChasing`
* **Base Definition**: `ExtendedCrewedScientificTraverse`
* **Operational Scope**: Continuous multi-day circum-polar traverse synchronized with the rotating lunar terminator along elevated ridges and peaks of eternal light to maintain uninterrupted solar illumination and power.
* **Action Redefinitions**:
  * `prepareExpeditionAndIngress`: Configure solar arrays, thermal radiators, and battery storage for continuous sunlight.
  * `multiDayExplorationLoop`: Dynamic traverse timing with terminator movement.
* **Goals Satisfied**: `LI-06 L`, `HS-01 LM` (solar observations), `HS-02 LM` (space weather monitoring), `TH-11 L` (sustained heat rejection).
* **Capabilities Allocated**: `FN-M-101 L`, `FN-M-203 L`, `FN-M-305 L`.
* **Referred Use Cases**: `mobileHabitation`, `regionalExcursion`.

#### 7. `isruDemo`
* **Base Definition**: `BasicCrewedUtilityTraverse`
* **Operational Scope**: Crewed setup, transport, and commissioning of pilot-scale In-Situ Resource Utilization (ISRU) demonstration plants.
* **Action Redefinitions**:
  * `deployEquipment`: Unpack pilot chemical reactors and volatiles extraction instrumentation.
  * `utilityServiceLoop`: Deploy and service test extraction units at prospect sites.
* **Goals Satisfied**: `TH-03 L`, `LI-07 L` (precursor ISRU), `LI-08 L`.
* **Capabilities Allocated**: `FN-M-101 L`, `FN-M-302 L`.
* **Referred Use Cases**: `assetDeployment`, `repairDeployment`, `crewToolUse`.

#### 8. `isruDeployment`
* **Base Definition**: `BasicLogisticsTransport`
* **Operational Scope**: Autonomous heavy offloading, transit, and infrastructure hookup of full-scale commercial/industrial ISRU production plants from cargo landers.
* **Key Configuration**: `supportInfrastructureSetup = true`, `cargoAsset` typed as industrial ISRU plant module.
* **Action Redefinitions**:
  * `postDeploymentDecisions`: Autonomous connection and verification of electrical power and fluid umbilicals to the plant.
* **Goals Satisfied**: `LI-08 L`, `LI-07 L`.
* **Capabilities Allocated**: `FN-M-402 L` (unload moderate cargo), `FN-M-403 L` (unload large assets), `FN-M-503 L` (reposition moderate cargo).
* **Referred Use Cases**: `LargeCargoUnloading`, `setupUtilization`.

#### 9. `moonBaseCargoMovement`
* **Base Definition**: `BasicLogisticsTransport`
* **Operational Scope**: Uncrewed routine logistics operations hauling consumables, spare parts, and payloads between landing zones, storage depots, and habitat zones.
* **Key Configuration**: `supportInfrastructureSetup = false`, `cargoAsset` typed as standard cargo containers/pallets.
* **Action Redefinitions**:
  * `engageAndLoadCargo`: Acquire and secure standardized cargo pallets.
  * `unloadAndDeployAsset`: Transfer and stage cargo at logistics depots.
* **Goals Satisfied**: `LI-08 L`, `LI-09 L` (monitoring assets), `OP-10 LM` (autonomous logistics).
* **Capabilities Allocated**: `FN-M-401 L` (unload limited cargo), `FN-M-402 L`, `FN-M-501 L` (reposition limited cargo South Pole), `FN-M-502 L` (distributed cargo), `FN-M-503 L`, `FN-M-601 L` (relocate assets South Pole).
* **Referred Use Cases**: `SmallCargoUnloading`, `relocationinSouthPole`.

#### 10. `terrainPreparation`
* **Base Definition**: `ConstructionActivity`
* **Operational Scope**: Autonomous and teleoperated civil engineering including site grading, boulder clearing, protective ejecta berm construction, and landing pad stabilization.
* **Key Configuration**: `workZones.activity = ConstructionActivityKind::siteGrading`, `implement` typed as heavy grading blade/compactor.
* **Action Redefinitions**:
  * `prepareForConstruction`: Topographical LiDAR survey and blade attachment.
  * `constructionWorkLoop`: Excavation, hauling, leveling, and compaction cycles across work zones.
* **Goals Satisfied**: `LI-04 L` (civil engineering), `LI-09 L`, `OP-12 LM` (regolith road/berm construction).
* **Capabilities Allocated**: `FN-M-502 L`, `FN-M-601 L`.
* **Referred Use Cases**: `pathErosionControl`, `dustControl`, `roboticSurveySouthPole`.

#### 11. `polarVolatilesProspecting`
* **Base Definition**: `UncrewedScientificTraverse`
* **Operational Scope**: Robotic prospecting rover equipped with a 1-meter rotary-percussive drill and analytical spectrometers, mapping volatile concentrations across polar cold traps and permanently shadowed craters until end-of-life.
* **Key Configuration**: `isAutonomousNavigation = true`, `endOfLifeReached = false`, `scientificPayload` includes cryogenic drill and spectrometer suite.
* **Action Redefinitions**:
  * `deployFromLander`: Autonomous egress from lander, mast deployment, and instrument calibration.
  * `scientificTraverseLoop`: Traverse polar terrain, drill into ice-cemented regolith, and analyze volatiles in-situ.
  * `endOfLifeDisposition`: Downlink complete subsurface map and transition platform into a permanent surface monitoring monument.
* **Goals Satisfied**: `LPS-03 LM`, `SE-03 LM`, `LI-07 L`, `AS-03 LM`, `LPS-02 LM`, `LI-06 L`, `OP-05 LM`.
* **Capabilities Allocated**: `FN-M-302 L`, `FN-M-304 L`, `FN-M-504 L`, `FN-M-508 L`, `FN-M-701 L`.
* **Referred Use Cases**: `roboticSurveySouthPole`, `excursionsinPSR`.

---

## 4. Traceability & Allocation Matrix

The operational layer establishes bidirectional traceability across the product line hierarchy. The table below summarizes the mapping between the **11 Usages**, their **Base Definitions**, and the **Goals, Capabilities, and Referred Use Cases** they realize:

| Usage (Variant Use Case) | Base Definition | Primary Mission Domain | Crew Mode | Key Goals Satisfied | Key Capabilities Allocated | Key Referred Uses |
|---|---|---|---|---|---|---|
| `artemisBaseExploration` | `BasicCrewedScientificTraverse` | Field Geology & Environment | Crewed | `AS-01 LM`, `LPS-02 LM`, `HS-04 LM`, `OP-06 L` | `FN-M-101 L`, `FN-M-302 L`, `FN-M-504 L` | `excursionsInSouthPole`, `eVAonLunarSurface` |
| `landingSiteExploration` | `BasicCrewedScientificTraverse` | Lander Vicinity Checkout | Crewed | `LI-06 L`, `LPS-02 LM`, `AS-03 LM` | `FN-M-101 L`, `FN-M-303 L`, `FN-M-701 L` | `excursionsInSouthPole`, `roboticSurveyDistributed` |
| `basicBaseBuilding` | `BasicCrewedUtilityTraverse` | Base Infrastructure Outfitting | Crewed | `TH-03 L`, `OP-03 LM`, `TH-02 L` | `FN-M-101 L`, `FN-M-104 L`, `FN-M-301 L` | `setupUtilization`, `deploymentRepairAssets` |
| `permanentlyShadowedRegionExploration` | `ExtendedCrewedScientificTraverse` | Cryogenic Volatiles Science | Crewed | `AS-01 LM`, `LPS-03 LM`, `PPS-01 L`, `TH-11 L` | `FN-M-102 L`, `FN-M-304 L`, `FN-M-510 L` | `mobileHabitation`, `excursionsinPSR` |
| `longTraverse` | `ExtendedCrewedScientificTraverse` | Regional Multi-Week Science | Crewed | `LI-06 L`, `AS-06 LM`, `HBS-01 LM`, `TH-04 LM` | `FN-M-305 L`, `FN-M-507 L`, `FN-M-602 L` | `mobileHabitation`, `excursionsOutofSouthPole` |
| `lightChasing` | `ExtendedCrewedScientificTraverse` | Circum-Polar Solar Sync | Crewed | `LI-06 L`, `HS-01 LM`, `HS-02 LM`, `TH-11 L` | `FN-M-101 L`, `FN-M-305 L` | `mobileHabitation`, `excursionsOutofSouthPole` |
| `isruDemo` | `BasicCrewedUtilityTraverse` | Pilot Extraction Setup | Crewed | `TH-03 L`, `LI-07 L`, `LI-08 L` | `FN-M-101 L`, `FN-M-302 L` | `setupUtilization`, `crewToolUse` |
| `isruDeployment` | `BasicLogisticsTransport` | Industrial Plant Delivery | Uncrewed | `LI-08 L`, `LI-07 L` | `FN-M-402 L`, `FN-M-403 L`, `FN-M-503 L` | `largeCargoUnloading`, `setupUtilization` |
| `moonBaseCargoMovement` | `BasicLogisticsTransport` | Surface Supply Chain | Uncrewed | `LI-08 L`, `LI-09 L`, `OP-10 LM` | `FN-M-401 L`, `FN-M-501 L`, `FN-M-601 L` | `smallCargoUnloading`, `relocationinSouthPole` |
| `terrainPreparation` | `ConstructionActivity` | Civil Site Preparation | Autonomous | `LI-04 L`, `LI-09 L`, `OP-12 LM` | `FN-M-502 L`, `FN-M-601 L` | `pathErosionControl`, `dustControl` |
| `polarVolatilesProspecting` | `UncrewedScientificTraverse` | Precursor Robotic Drilling | Autonomous | `LPS-03 LM`, `SE-03 LM`, `LI-07 L`, `LI-06 L` | `FN-M-302 L`, `FN-M-304 L`, `FN-M-508 L` | `roboticSurveySouthPole`, `excursionsinPSR` |

---

## 5. Verification & Tooling Pipeline

The operational models participate in the repository's continuous MBSE verification and visualization toolchain:

### Model Validation
Validate semantic consistency and syntax across all operational packages using the Jupyter SysML v2 kernel:

### Automated Traceability Report Generation
Extract knowledge-graph relations using the Nomograph CLI (`sysml index`) and build the interactive operations dashboard:

* Generates standalone dashboard: `UTILITY/output/traceability_report.html`.
* Displays interactive scenario cards, full action flow timelines, goal satisfaction mappings, and capability matrices with real-time filtering.
