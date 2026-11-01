package PhysicalDefinitions {
    private import FunctionalDefinitions::*;
    private import ScalarValues::*;

    doc /* Reusable Physical Component Definitions for the Surface Mobility Vehicle Family Architecture.
           Specifies lean physical part definitions realizing functional actions through 'perform action'
           allocations across mobility chassis, power distribution, thermal control, state estimation,
           communications, life support habitats, work implements, and cryogenic sample canisters. */

    // =========================================================================
    // Core Physical Subsystem Part Definitions
    // =========================================================================

    part def RockerBogieSuspensionMobilityChassis {
        doc /* Structural chassis, articulated rocker-bogie linkages, brushless DC hub motors,
               independent steering actuators, and compliant metallic wire mesh wheels. */
        perform action locomotion : ProvideTractionAndLocomotion;
    }

    part def SolidStatePowerDistributionUnit {
        doc /* Power electronics assembly with high-voltage solid-state power controllers, DC-DC converters,
               lithium-ion battery management unit, and mode control shunts. */
        perform action powerMgmt : ManageElectricalPower;
    }

    part def PumpedFluidLoopThermalController {
        doc /* Active thermal control unit with positive displacement fluid circulation pumps,
               variable bypass valves, thermistors, and internal fluid distribution manifold. */
        perform action thermalReg : RegulateThermalEnvironment;
    }

    part def IntegratedInertialOdometryStateEstimator {
        doc /* Navigation avionics unit containing tactical-grade fiber-optic gyro IMU,
               wheel tick encoders, optical flow camera, and EKF state estimator processor. */
        perform action stateEst : EstimateVehicleState;
    }

    part def HighGainDirectToEarthAntennaAvionics {
        doc /* Gimbaled parabolic high-gain reflector, solid-state power amplifier (SSPA),
               X/Ka-band diplexer, and software-defined baseband transponder. */
        perform action comms : ManageCommunicationsAndData;
    }

    part def DynamicLabyrinthDustSealingHousing {
        doc /* Rotary dynamic seals with alternating multi-chamber labyrinth rings,
               ferrofluidic magnetic barriers, and replaceable fluorosilicone wiper boots. */
        perform action dustProtection : ProtectAgainstEnvironmentalHazards;
    }

    part def DualRedundantFDIRSupervisoryComputer {
        doc /* Lockstep radiation-hardened dual-core supervisory computer enforcing continuous
               threshold checks, command sanity filters, autonomous bus isolation, and safe-hold. */
        perform action fdir : ManageFaultsAndSafety;
    }

    // =========================================================================
    // Navigation & Guidance Physical Components
    // =========================================================================

    part def VisionLidarAutoNavComputer {
        doc /* Autonomous guidance computer featuring high-resolution stereo cameras,
               3D flash LIDAR sensor head, and FPGA Vision Compute Element executing AutoNav. */
        perform action autoNav : AutonomousNavigationAction;
    }

    part def LowLatencyTeleoperationTransceiver {
        doc /* Remote teleoperation avionics module with low-latency H.265 video compression hardware,
               line-of-sight RF transceiver, and supervisory command watchdog timer. */
        perform action teleopNav : TeleoperatedNavigationAction;
    }

    part def CockpitHandControllerAndDashboard {
        doc /* Crew cockpit driving station with dual 3-axis inductive T-handle hand controllers,
               redundant foot pedals, sunlight-readable multi-function flat displays, and toggle switchgear. */
        perform action crewPilotedNav : CrewPilotedNavigationAction;
    }

    // =========================================================================
    // Crew Accommodation & Life Support Physical Components
    // =========================================================================

    part def UnpressurizedCrewStationAndRestraints {
        doc /* Unpressurized open-cockpit seating assembly featuring aluminum tube frame bucket seats,
               spacesuit harness lock mechanisms, adjustable foot stirrups, and suit cooling umbilicals. */
        perform action unpressurizedSortie : SupportUnpressurizedSortieAction;
    }

    part def PressurizedCabinECLSSModule {
        doc /* Pressurized welded aluminum-lithium shell with multi-layer micrometeorite shielding,
               regenerative CO2 amine scrubbers, trace contaminant filters, potable water recycling,
               galley, waste management compartment, and rear suitport docking bulkheads. */
        perform action pressurizedHab : SupportPressurizedHabitationAction;
    }

    part def RoboticMissionManagementAvionics {
        doc /* Robotic platform avionics module running automated command sequence engine,
               payload power switching matrix, and mission health logger without human life support. */
        perform action roboticMissionMgmt : ManageUncrewedAutonomousPlatformAction;
    }

    // =========================================================================
    // Power Generation Physical Components
    // =========================================================================

    part def ArticulatedTrackingSolarArray {
        doc /* Deployable solar array wing equipped with inverted metamorphic multi-junction (IMM) solar cells,
               continuous single-axis elevation/azimuth gimbal drive, and MPPT regulator. */
        perform action solarGen : GenerateSolarPowerAction;
    }

    part def SurfaceGridConductiveChargeInterface {
        doc /* Dust-tolerant automated robotic conductive receptacle, high-current contact pins,
               actuated dust door, and isolated DC-DC fast-charger converter. */
        perform action gridCharge : ReceiveSurfaceGridPowerAction;
    }

    part def RadioisotopeThermoelectricGenerator {
        doc /* Pu-238 General Purpose Heat Source (GPHS) Multi-Mission Radioisotope Thermoelectric Generator (MMRTG)
               or Stirling radioisotope alternator supplying uninterrupted baseload electricity and decay heat. */
        perform action rtgPower : GenerateRadioisotopePowerAction;
    }

    // =========================================================================
    // Thermal Specialization Physical Components
    // =========================================================================

    part def CryogenicThermalSwitchAndRHUAssembly {
        doc /* Cryogenic thermal subsystem consisting of variable-conductance gas-gap thermal switches,
               paraffin thermal diodes, and 1-watt Radioisotope Heater Unit (RHU) canisters. */
        perform action cryoThermal : RegulateExtremeCryogenicThermalAction;
    }

    part def DeployableSpaceRadiatorAndPCMHeatSink {
        doc /* Articulated high-emittance optical solar reflector radiator panels coupled to an
               n-octadecane paraffin phase-change material (PCM) thermal capacitor heat sink. */
        perform action solarHeatRejection : RejectHighSolarThermalAction;
    }

    part def MLIInsulationAndLouverThermalSubsystem {
        doc /* Multi-layer aluminized Mylar/Dacron insulation blankets, bimetallic variable-emittance louvers,
               and thermostatically controlled electrical Kapton strip resistance heaters. */
        perform action standardThermal : RegulateStandardThermalAction;
    }

    // =========================================================================
    // Mission Work & Payload Manipulation Physical Components
    // =========================================================================

    part def GeologicalFieldToolKitAndScoop {
        doc /* Astronaut surface geology equipment suite: stainless steel rock hammer, adjustable spring tongs,
               wide-mouth regolith scoop, graduated gnomon, and Teflon sample collection bag carrier. */
        perform action fieldSampling : SampleSurfaceGeologyAction;
    }

    part def ArticulatedCargoCraneAndTieDownDeck {
        doc /* Articulated 3-DOF cargo handling crane arm, motorized cable hoist winch, pallet guide rails,
               and electromagnetic automated twist-lock tie-down latches on flatbed deck. */
        perform action cargoTransfer : TransferAndSecureCargoAction;
    }

    part def RegolithDozerBladeAndDrumCompactor {
        doc /* Curved titanium-carbide edge grading dozer blade, dual heavy-duty electromechanical lift struts,
               and hydraulically/electrically vibrated smooth drum soil compactor roller. */
        perform action terrainCivilWork : ModifyTerrainAndRegolithAction;
    }

    part def RotaryPercussiveCryoDrillMast {
        doc /* 1-meter deployable drill mast with dual-motor rotary head and percussive hammering mechanism,
               fluted auger sampling stem, bit carrousel, and thermal monitoring sensors (TRIDENT architecture). */
        perform action deepDrilling : ProspectDeepVolatilesAction;
    }

    part def UtilityCableSpoolerAndFluidRack {
        doc /* Motorized umbilical deployment spooler reel for high-voltage surface power cables,
               fluid hose reels, and automated quick-disconnect mating end-effector. */
        perform action infrastructureService : ServiceSurfaceInfrastructureAction;
    }

    // =========================================================================
    // Sample Preservation & Containment Physical Components
    // =========================================================================

    part def DustTightSampleReturnContainer {
        doc /* Apollo-derived aluminum sample return container with dual Viton fluorocarbon elastomeric seals,
               over-center toggle latches, and integrated passive desiccant pack. */
        perform action unconditionedSampleStowage : StowUnconditionedSamplesAction;
    }

    part def ThermoelectricChilledSampleChamber {
        doc /* Aerogel-insulated sample storage container equipped with solid-state bismuth-telluride
               Peltier thermoelectric cooling modules and internal temperature datalogger maintaining ~250 K. */
        perform action refrigeratedSampleStowage : PreserveRefrigeratedSamplesAction;
    }

    part def VacuumCryogenicKnifeEdgeDewar {
        doc /* Double-walled vacuum-jacketed stainless steel cryogenic dewar with circular knife-edge flange,
               indium-silver soft metal gasket seal, automated torque clamping ring, and cryo-vent (<90 K). */
        perform action cryoVolatileContainment : ContainCryogenicVolatilesAction;
    }

}

