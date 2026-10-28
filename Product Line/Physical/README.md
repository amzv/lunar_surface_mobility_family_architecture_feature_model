# Physical Architecture & Variability Models: Surface Mobility Family

This directory contains the formal **SysML v2** and **PLEML** physical models for the **Surface Mobility Family**. It establishes the physical realization layer (Level 4) of the product line, transitioning from the Level 3 functional architecture into concrete physical mechanisms, structural assemblies, and variation points that implement system functions.

---

## 1. Architectural Scope & Abstraction Hierarchy

The physical architecture realizes the internal vehicle functions (Level 3) through anatomical mechanisms and hardware components:

```
┌────────────────────────────────────────────────────────────────────────┐
│ Level 1: Campaign Context (Objectives, Capabilities, Use Cases)       │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ satisfies & requires
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 2: Operational Architecture (Product Line/Operational/)          │
│ • OperationsDefinitions.sysml (6 Base Scenarios)                       │
│ • SubArchitectureOps.sysml (11 Concrete Mission Variants)              │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ realized by
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 3: Functional Architecture (Product Line/Functional/)            │
│ • FunctionalFeatureModel.sysml (Core & Variable Functions)             │
│ • FunctionalDefinitions.sysml (Transformations of Energy/Info/Matter)  │
│ • SubArchitectureFunctional.sysml (Functional Variation Points)        │
└───────────────────────────────────▲────────────────────────────────────┘
                                    │ physically realized by
┌───────────────────────────────────┴────────────────────────────────────┐
│ Level 4: Physical Architecture (Product Line/Physical/)                │
│                                                                        │
│  ┌──────────────────────────────────────────────────────────────────┐  │
│  │ FEATURE TREE: PhysicalFeatureModel.sysml                         │  │
│  │ • #featureTree occurrence surfaceMobilityPhysicalFeatureTree     │  │
│  │ • Physical Subsystem Feature Groups & XOR Realization Alterns    │  │
│  └──────────────────────────────────┬───────────────────────────────┘  │
│                                     │ typed / bound by @FB             │
│  ┌──────────────────────────────────▼───────────────────────────────┐  │
│  │ DEFINITIONS: PhysicalDefinitions.sysml                           │  │
│  │ • Lean part def elements allocating functions via perform action │  │
│  │ • Locomotion, Sensing, Power, Thermal, Habitation, Payloads      │  │
│  └──────────────────────────────────┬───────────────────────────────┘  │
│                                     │ instantiated in variation points │
│  ┌──────────────────────────────────▼───────────────────────────────┐  │
│  │ VARIABILITY: SubArchitecturePhysical.sysml                       │  │
│  │ • variation part def LocomotionPhysicalVariationPoint            │  │
│  │ • variation part def NavigationGuidancePhysicalVariationPoint    │  │
│  │ • variation part def PowerGenerationPhysicalVariationPoint       │  │
│  │ • variation part def ThermalPhysicalVariationPoint               │  │
│  │ • variation part def CrewAccommodationsPhysicalVariationPoint    │  │
│  │ • variation part def Science / Cargo / Civil Variation Points    │  │
│  │ • 5 Concrete Vehicle Physical Platform Architectures             │  │
│  └──────────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────────────────┘
```

---

## 2. Functional-to-Physical Realization Mapping

Following the core methodology of the **Physical Feature Realization and Variability Modeling** skill, each delineated system function can be physically implemented via alternative morphological structures:

| Subsystem Domain | Functional Demand (`FunctionalDefinitions`) | Physical Realization Alternatives (`PhysicalDefinitions`) | Architectural Trade-offs & Role |
|---|---|---|---|
| **Locomotion** | `ExecuteWheeledLocomotion` / `ProvideSurfaceLocomotion` | • `WheeledRockerBogieSuspension`<br>• `MultiAxleActiveSuspension`<br>• `ContinuousTrackDriveAssembly` | • Rocker-bogie: passive kinematic obstacle climbing for robotic exploration.<br>• Multi-axle active: high-speed crew ride quality and active chassis leveling.<br>• Track drive: maximum drawbar pull for heavy civil earthmoving. |
| **Guidance & Piloting** | `ExecuteAutonomousNavigation`<br>`ExecuteTeleoperatedNavigation`<br>`ExecuteCrewPilotedNavigation` | • `AutonomousPerceptionSuite`<br>• `TeleoperationAvionicsSuite`<br>• `CrewCockpitControlConsole` | • Perception suite: 3D flash LiDAR & stereo hazard cameras for autonomy.<br>• Teleoperation: PTZ video link with latency buffers for Earth/orbit control.<br>• Cockpit console: dual 3-axis hand controllers and displays for suited crew. |
| **Primary Power** | `HarvestSolarEnergy`<br>`GenerateNuclearThermalEnergy`<br>`RechargeFromSurfaceGrid` | • `ArticulatingSolarArrayWing`<br>• `RadioisotopeThermoelectricGenerator`<br>• `SurfaceGridRechargeInterface` | • Solar wing: lightweight deployable PV arrays for sunlit polar peaks.<br>• RTG: continuous baseload power in dark PSRs and lunar night.<br>• Grid recharge: umbilical / inductive coupling to landers and base microgrids. |
| **Thermal Regime** | `ManageThermalBalance`<br>`PreserveSamplesCryogenically`<br>`ProvideDeepPSRSurvivalHeating`<br>`RejectHighFluxSolarHeat` | • `PassiveLoopThermalRadiator`<br>• `CryogenicStirlingDewarSystem`<br>• `RadioisotopeHeaterLoopAssembly`<br>• `SteerableRadiatorPCMSystem` | • Passive loop: baseline pumped fluid loops and louvers.<br>• Stirling dewar: active refrigeration for volatile core preservation (<40 K).<br>• RHU loops: isotope decay heat routing for surviving cryogenic PSRs.<br>• Steerable PCM: phase-change buffers for continuous illuminated sprint traverses. |
| **Crew Accommodations** | `StandaloneUncrewedOperation`<br>`SupportUnpressurizedCrewAccommodations`<br>`ProvidePressurizedECLSSAndHabitation` | • `UncrewedEquipmentDeck`<br>• `OpenCockpitSuitedCrewStation`<br>• `PressurizedMonocoqueCabin` | • Uncrewed deck: minimal mass payload carrier for autonomous robots.<br>• Open suited cockpit: ergonomic seats and suit PLSS umbilicals for short sorties.<br>• Pressurized cabin: hermetic hull with regenerative ECLSS and airlock. |
| **Science Payloads** | `DrillAndAnalyzeVolatilesInSitu`<br>`CollectManualEVASamplesWithCrew`<br>`ConductOnboardLaboratoryProcessing` | • `RoboticArmAndDrillRig`<br>• `EVASampleToolRackAndCanisters`<br>• `IntravehicularAnalyticalGlovebox` | • Drill rig: 1-meter rotary-percussive coring and downhole spectrometer.<br>• EVA tool rack: quick-release racks for hammers, scoops, and core tubes.<br>• Glovebox: pressurized analytical triage station with petrographic microscope. |
| **Logistics Cargo** | `HoistAndOffloadCargoPayload`<br>`SecureCargoRestraintsAndMonitorStability`<br>`EstablishSurfaceInfrastructureUmbilicals` | • `ArticulatedCargoCraneAndWinch`<br>• `AutomatedCargoTieDownBed`<br>• `RoboticUmbilicalMatingArm` | • Cargo crane: heavy lifting crane and spreader bar for lander offloading.<br>• Cargo tie-down bed: motorized twist-latches and axle load cells.<br>• Umbilical arm: vision-guided compliant fluid/power robotic coupling. |
| **Civil Construction** | `ExcavateAndHaulRegolith`<br>`GradeAndCompactSurface`<br>`BuildAndStabilizeProtectiveBerm` | • `ExcavatorBladeAndHaulBed`<br>• `GradingBladeAndCompactorRoller`<br>• `BermStackerAndMicrowaveSinterer` | • Excavator blade: dozer blade, ripper tines, and tipping dump bed.<br>• Grading roller: laser-guided grader blade and vibratory compaction roller.<br>• Berm stacker: conveyor stacking arm and microwave ceramic sintering horn. |

---

## 3. PLEML Physical Feature Tree: `PhysicalFeatureModel.sysml`

The product line physical variability is formally declared using **PLEML** constructs:

```sysml
#featureTree occurrence surfaceMobilityPhysicalFeatureTree : FeatureTree {
    #feature occurrence locomotionPhysicalFeature : Feature { ... XOR ... }
    #feature occurrence navigationGuidancePhysicalFeature : Feature { ... XOR ... }
    #feature occurrence powerGenerationPhysicalFeature : Feature { ... XOR ... }
    #feature occurrence thermalPhysicalFeature : Feature { ... XOR ... }
    #feature occurrence crewAccommodationsPhysicalFeature : Feature { ... XOR ... }
    #feature occurrence missionPayloadPhysicalFeature : Feature {
        #feature occurrence scienceExplorationPhysicalFeature : Feature { ... }
        #feature occurrence logisticsCargoPhysicalFeature : Feature { ... }
        #feature occurrence civilConstructionPhysicalFeature : Feature { ... }
    }
}
```

---

## 4. SysML v2 Physical Definitions: `PhysicalDefinitions.sysml`

Encodes lean physical components with strict functional allocations using SysML v2 `perform action`:

```sysml
part def WheeledRockerBogieSuspension {
    perform action locomotion : ExecuteWheeledLocomotion;
}

part def AutonomousPerceptionSuite {
    perform action guideMotion : ExecuteAutonomousNavigation;
}

part def PressurizedMonocoqueCabin {
    perform action supportCrew : ProvidePressurizedECLSSAndHabitation;
}
```

---

## 5. Variability Mappings & Vehicle Architectures: `SubArchitecturePhysical.sysml`

Declares `variation part def` elements bound to PLEML features via `@FB FeatureBinding` metadata, and composes them into five concrete physical vehicle platform architectures:

| Vehicle Class Platform | Target Operational Scenarios | Primary Bound Physical Mechanisms |
|---|---|---|
| `LunarTerrainVehiclePhysicalPlatform` | Artemis Base Camp Sorties, Landing Site Exploration | `OpenCockpitSuitedCrewStation`, `MultiAxleActiveSuspension`, `CrewCockpitControlConsole`, `EVASampleToolRackAndCanisters`, `SurfaceGridRechargeInterface` |
| `PressurizedRoverPhysicalPlatform` | Multi-Week Traverses, PSR Exploration, Light-Chasing | `PressurizedMonocoqueCabin`, `MultiAxleActiveSuspension`, `IntravehicularAnalyticalGlovebox`, `SteerableRadiatorPCMSystem` / `CryogenicStirlingDewarSystem`, `ArticulatingSolarArrayWing` |
| `AutonomousCargoHaulerPhysicalPlatform` | ISRU Deployment, Surface Logistics Movement | `UncrewedEquipmentDeck`, `AutonomousPerceptionSuite`, `MultiAxleActiveSuspension`, `ArticulatedCargoCraneAndWinch`, `AutomatedCargoTieDownBed`, `RoboticUmbilicalMatingArm` |
| `CivilConstructionVehiclePhysicalPlatform` | Site Preparation, Landing Pad Grading, Berm Building | `UncrewedEquipmentDeck`, `ContinuousTrackDriveAssembly`, `AutonomousPerceptionSuite`, `ExcavatorBladeAndHaulBed`, `GradingBladeAndCompactorRoller`, `BermStackerAndMicrowaveSinterer` |
| `RoboticProspectorRoverPhysicalPlatform` | Polar Volatiles Prospecting, Cold Trap Exploration | `UncrewedEquipmentDeck`, `WheeledRockerBogieSuspension`, `AutonomousPerceptionSuite`, `RoboticArmAndDrillRig`, `RadioisotopeHeaterLoopAssembly`, `RadioisotopeThermoelectricGenerator` |

---

## 6. Verification & Consistency Validation

All physical models are verified using the automated Jupyter SysML v2 Kernel validator:

```powershell
& 'C:\Users\amzv3\AppData\Local\anaconda3\envs\chrono_test\python.exe' UTILITY/scripts/validate_model.py --repo-path .
```
