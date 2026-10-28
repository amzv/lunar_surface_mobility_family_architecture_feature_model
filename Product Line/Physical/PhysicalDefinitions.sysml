package PhysicalDefinitions {
    doc
    /*
     * Physical Architecture Definitions for the Surface Mobility Family.
     * 
     * Defines lean physical part definitions representing the anatomical structures,
     * mechanisms, and hardware components that physically realize the functions
     * allocated from FunctionalDefinitions and SubArchitectureFunctional.
     */
    private import FunctionalDefinitions::*;
    private import SubArchitectureFunctional::*;

    // =========================================================================
    // 1. Locomotion & Chassis Physical Realizations
    // =========================================================================

    part def WheeledRockerBogieSuspension {
        doc /* Articulated passive kinematic rocker-bogie mechanism with high-compliance mesh wheels. */
        perform action locomotion : ExecuteWheeledLocomotion;
    }

    part def MultiAxleActiveSuspension {
        doc /* Multi-axle active hydro-pneumatic suspension with independent wheel steer-by-wire and drive motors. */
        perform action locomotion : ExecuteWheeledLocomotion;
    }

    part def ContinuousTrackDriveAssembly {
        doc /* Heavy crawler drive with continuous reinforced tracks for extreme drawbar pull. */
        perform action locomotion : ProvideSurfaceLocomotion;
    }

    // =========================================================================
    // 2. Navigation, Guidance & Piloting Sensor Suites
    // =========================================================================

    part def AutonomousPerceptionSuite {
        doc /* Multi-modal sensor mast with stereo hazard cameras, flash LiDAR, and perception computing unit. */
        perform action guideMotion : ExecuteAutonomousNavigation;
    }

    part def TeleoperationAvionicsSuite {
        doc /* Pan-tilt zoom cameras, low-latency command receiver, and supervisory keep-out watchdog unit. */
        perform action guideMotion : ExecuteTeleoperatedNavigation;
    }

    part def CrewCockpitControlConsole {
        doc /* Dual 3-axis astronaut hand controllers, ruggedized displays, and manual emergency brake controls. */
        perform action guideMotion : ExecuteCrewPilotedNavigation;
    }

    // =========================================================================
    // 3. Primary Power Generation & Harvesting Hardware
    // =========================================================================

    part def ArticulatingSolarArrayWing {
        doc /* Deployable multi-junction photovoltaic panels with dual-axis sun-tracking gimbals. */
        perform action harvestEnergy : HarvestSolarEnergy;
    }

    part def RadioisotopeThermoelectricGenerator {
        doc /* Uninterrupted baseline radioisotope power source converting isotope decay heat into electricity. */
        perform action harvestEnergy : GenerateNuclearThermalEnergy;
    }

    part def SurfaceGridRechargeInterface {
        doc /* High-capacity conductive umbilical receptacle and wireless resonant inductive charging receiver. */
        perform action harvestEnergy : RechargeFromSurfaceGrid;
    }

    // =========================================================================
    // 4. Thermal Control & Cryogenic Preservation Hardware
    // =========================================================================

    part def PassiveLoopThermalRadiator {
        doc /* Single-phase pumped fluid cold plates, MLI blankets, and passive body-mounted radiator panels. */
        perform action thermalControl : ManageThermalBalance;
    }

    part def CryogenicStirlingDewarSystem {
        doc /* Active Stirling/pulse-tube cryocooler coupled to multi-layer vacuum insulated cryogenic dewar (<40 K). */
        perform action thermalControl : PreserveSamplesCryogenically;
    }

    part def RadioisotopeHeaterLoopAssembly {
        doc /* Embedded Radioisotope Heater Units (RHUs) with pumped thermal conduits and actuator joint heaters. */
        perform action thermalControl : ProvideDeepPSRSurvivalHeating;
    }

    part def SteerableRadiatorPCMSystem {
        doc /* Steerable space-facing radiator panels and paraffin phase-change material (PCM) heat capacitor buffers. */
        perform action thermalControl : RejectHighFluxSolarHeat;
    }

    // =========================================================================
    // 5. Crew Accommodations & Habitation Structures
    // =========================================================================

    part def UncrewedEquipmentDeck {
        doc /* Lightweight structural equipment deck with modular payload hardpoints and no crew support provisions. */
        perform action supportCrew : StandaloneUncrewedOperation;
    }

    part def OpenCockpitSuitedCrewStation {
        doc /* Open cockpit with suited astronaut seating, four-point harness restraints, and PLSS umbilical utility ports. */
        perform action supportCrew : SupportUnpressurizedCrewAccommodations;
    }

    part def PressurizedMonocoqueCabin {
        doc /* Hermetic pressure vessel, dual-suitport airlock with scavenging pumps, closed-loop ECLSS racks, bunks, and galley. */
        perform action supportCrew : ProvidePressurizedECLSSAndHabitation;
    }

    // =========================================================================
    // 6. Mission Task & Specialized Payload Equipment
    // =========================================================================

    // Science Exploration Payloads
    part def RoboticArmAndDrillRig {
        doc /* Multi-axis robotic manipulator arm, rotary-percussive core drill, and spectrometer sensor head. */
        perform action executeScience : DrillAndAnalyzeVolatilesInSitu;
    }

    part def EVASampleToolRackAndCanisters {
        doc /* Exterior quick-release mounting racks for astronaut geology hand tools, core tubes, and sample canisters. */
        perform action executeScience : CollectManualEVASamplesWithCrew;
    }

    part def IntravehicularAnalyticalGlovebox {
        doc /* Pressurized nitrogen-purged science glovebox workstation with petrographic microscope and spectrometers. */
        perform action executeScience : ConductOnboardLaboratoryProcessing;
    }

    // Logistics Cargo Payloads
    part def ArticulatedCargoCraneAndWinch {
        doc /* Articulated hydraulic/electric hoisting crane arm with motorized winch hoist and kinematic payload spreader. */
        perform action handleCargo : HoistAndOffloadCargoPayload;
    }

    part def AutomatedCargoTieDownBed {
        doc /* Modular payload bed with motorized twist-locks, automated clamping latches, and integrated axle load cells. */
        perform action handleCargo : SecureCargoRestraintsAndMonitorStability;
    }

    part def RoboticUmbilicalMatingArm {
        doc /* Vision-guided compliant robotic end-effector arm with fluid quick-disconnect and high-voltage couplers. */
        perform action handleCargo : EstablishSurfaceInfrastructureUmbilicals;
    }

    // Civil Construction Payloads
    part def ExcavatorBladeAndHaulBed {
        doc /* Multi-axis heavy dozer blade, rear scarifier ripper tines, and high-capacity hydraulic tilt haul bed. */
        perform action performCivilWork : ExcavateAndHaulRegolith;
    }

    part def GradingBladeAndCompactorRoller {
        doc /* Laser-guided multi-axis grading scraper and eccentric vibratory compaction roller drum. */
        perform action performCivilWork : GradeAndCompactSurface;
    }

    part def BermStackerAndMicrowaveSinterer {
        doc /* Layered regolith conveyor stacker arm and microwave thermal sintering horn for blast deflection berm construction. */
        perform action performCivilWork : BuildAndStabilizeProtectiveBerm;
    }

    // =========================================================================
    // 7. Common Core Support Hardware Components
    // =========================================================================

    part def PowerDistributionAndBatteryUnit {
        doc /* Battery modules, solid-state power controllers, and regulated power buses. */
        perform action managePower : ManageElectricalPower;
    }

    part def AvionicsAndFDIRComputer {
        doc /* Redundant flight computing modules executing real-time FDIR, sensor sampling, and telemetry handling. */
        perform action monitorHealth : MonitorPlatformHealthAndFDIR;
    }

    part def DustProtectionAndPurgeSystem {
        doc /* Electrostatic dust shields, mechanical optical wipers, and gaseous nitrogen purge seals. */
        perform action mitigateDust : ManageSurfaceDustAndSeals;
    }

    part def ProximityAndRelayCommsPackage {
        doc /* Steerable High-Gain Antenna (HGA), lunar relay orbiter transceiver, and local EVA suit wireless mesh nodes. */
        perform action performComms : PerformCommunicationsAndTelemetry;
    }

}
