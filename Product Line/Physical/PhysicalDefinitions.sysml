package PhysicalDefinitions {
    private import ScalarValues::*;
    private import PLEML::*;
    private import FunctionalDefinitions::*;

    doc /* Reusable Physical Component Definitions for the Surface Mobility Vehicle Family.
           Specifies lean physical structural and electro-mechanical parts allocating and realizing
           the corresponding functional action definitions via SysML v2 perform action relationships. */

    // =========================================================================
    // Core Physical Subsystem Part Definitions
    // =========================================================================

    part def RockerBogieSuspensionWheelDriveAssembly {
        doc /* Articulated multi-axle suspension with independent brushless DC in-wheel drive motors,
               harmonic reduction drives, and compliant regolith traction wheels. */
        perform action locomotion : ProvideTractionAndLocomotion;
    }

    part def BatteryStorageAndPowerDistributionUnit {
        doc /* Main battery energy storage system with solid-state power switches, multi-bus DC-DC
               converters, and active battery thermal runaway protection. */
        perform action powerManagement : ManageElectricalPower;
    }

    part def ActiveThermalFluidLoopAndInsulationAssembly {
        doc /* Pumped single-phase fluid loop heat exchanger array, multi-layer insulation blankets,
               and embedded high-conductivity heat pipes. */
        perform action thermalRegulation : RegulateThermalEnvironment;
    }

    part def IntegratedStateEstimationSensorSuite {
        doc /* Space-qualified tactical IMU, optical wheel odometry encoders, downward optical flow
               cameras, and sun/star tracking attitude sensors. */
        perform action stateEstimation : EstimateVehicleState;
    }

    part def LunarSurfaceCommunicationsTerminal {
        doc /* Steerable high-gain parabolic/patch antenna and omnidirectional S/Ka-band RF terminal
               interfacing with LunaNet orbital relays and surface base camp. */
        perform action communications : ManageCommunicationsAndData;
    }

    part def EnvironmentalShieldingAndDynamicDustSealAssembly {
        doc /* Multi-stage labyrinth wheel seals, ferrofluid magnetic barrier rings, micrometeorite
               Whipple shields, and protective Kapton gaiters. */
        perform action environmentalProtection : ProtectAgainstEnvironmentalHazards;
    }

    part def DualFaultTolerantVehicleManagementComputer {
        doc /* Dual-redundant radiation-hardened flight computing units executing real-time FDIR,
               subsystem health telemetry monitoring, and autonomous safe-hold triggers. */
        perform action faultManagement : ManageFaultsAndSafety;
    }

    // =========================================================================
    // Navigation & Guidance Physical Realization Part Definitions
    // =========================================================================

    part def AutonomousStereoVisionLidarGuidanceUnit {
        doc /* Mast-mounted wide-baseline stereo cameras and flash LIDAR sensor unit with FPGA-accelerated
               autonomous hazard detection, 3D terrain mapping, and local path planning. */
        perform action autonomousNavigation : AutonomousNavigationAction;
    }

    part def TeleoperationCommunicationsVideoTransceiverUnit {
        doc /* Low-latency video compression engine, high-bandwidth RF video link, and command buffer
               unit with safety-horizon deadman stop for remote driving. */
        perform action teleoperatedNavigation : TeleoperatedNavigationAction;
    }

    part def CrewCockpitHandControllerAndHudUnit {
        doc /* Dual-axis ergonomic T-handle driving controller, physical console switches, foot pedals,
               and collimated heads-up tactical navigation display. */
        perform action crewPilotedNavigation : CrewPilotedNavigationAction;
    }

    // =========================================================================
    // Crew Accommodation & Life Support Physical Realization Part Definitions
    // =========================================================================

    part def UnpressurizedCrewSeatingAndUmbilicalMast {
        doc /* Welded tubular spaceframe crew seats, suit boot heel-latches, multi-point lap restraints,
               and dual EVA umbilical masts providing cooling water, oxygen, and power to suit backpacks. */
        perform action unpressurizedSortie : SupportUnpressurizedSortieAction;
    }

    part def PressurizedCabinAndClosedLoopEclssAssembly {
        doc /* Hermetic Al-Li pressure vessel cabin with dual rear suitport docking airlocks, regenerable amine
               CO2 swing-beds, trace contaminant control, condensing heat exchanger, and hygiene compartment. */
        perform action pressurizedHabitation : SupportPressurizedHabitationAction;
    }

    part def UncrewedRoboticPayloadDeckAssembly {
        doc /* Flat structural payload mounting deck with standardized mechanical hardpoints, power/data
               distribution hubs, and robotic task coordination flight avionics. */
        perform action uncrewedRoboticPlatform : ManageUncrewedAutonomousPlatformAction;
    }

    // =========================================================================
    // Power Generation Physical Realization Part Definitions
    // =========================================================================

    part def ArticulatedSolarPhotovoltaicArray {
        doc /* Deployable multi-junction solar panel wings mounted on motorized two-axis elevation/azimuth
               tracking gimbals with integrated MPPT DC-DC conversion units. */
        perform action solarGeneration : GenerateSolarPowerAction;
    }

    part def SurfaceGridAutomatedUmbilicalAndInductiveCoupler {
        doc /* Compliant robotic electrical connector arm with pin-and-socket mating interface and high-frequency
               resonant inductive wireless power transfer receiver. */
        perform action gridPowerInterface : ReceiveSurfaceGridPowerAction;
    }

    part def RadioisotopePowerSourceAssembly {
        doc /* Multi-Mission Radioisotope Thermoelectric Generator (MMRTG) housing Pu-238 heat source modules,
               solid-state thermoelectric converter couples, and external heat rejection fins. */
        perform action radioisotopePower : GenerateRadioisotopePowerAction;
    }

    // =========================================================================
    // Thermal Specialization Physical Realization Part Definitions
    // =========================================================================

    part def CryogenicSurvivalHeaterAndMultiLayerInsulationSystem {
        doc /* High-capacity survival system featuring distributed 1-Watt Radioisotope Heater Units (RHUs),
               active fluid thermosiphons, and 40-layer aluminized Kapton MLI thermal blankets. */
        perform action extremeCryogenicHeating : RegulateExtremeCryogenicThermalAction;
    }

    part def HighCapacitySpaceRadiatorAndPcmThermalSink {
        doc /* Articulated silver-Teflon heat pipe radiator wings combined with paraffin wax Phase Change
               Material (PCM) thermal capacitors to reject continuous direct solar heat flux. */
        perform action continuousSolarRejection : RejectHighSolarThermalAction;
    }

    part def PassiveBimetallicLouverAndHeatPipeArray {
        doc /* Thermally actuated bimetallic louvers with variable-conductance grooved ammonia heat pipes
               and electric survival patch heaters for diurnal sortie thermal balance. */
        perform action balancedSortieThermal : RegulateStandardThermalAction;
    }

    // =========================================================================
    // Mission Work & Payload Manipulation Physical Realization Part Definitions
    // =========================================================================

    part def GeologicalToolStowageAndRoboticSamplingArm {
        doc /* 5-DOF articulated robotic arm equipped with core sampling bit, surface scoop, sample tongs,
               and Apollo-type exterior geological tool carrier rack. */
        perform action fieldGeologySampling : SampleSurfaceGeologyAction;
    }

    part def ArticulatedCargoCraneAndTieDownDeck {
        doc /* Motorized articulated cargo boom crane with cable winch, dynamic load cells, tilt-bed ramp,
               and automated mechanical tie-down latches for ISO surface pallets. */
        perform action heavyCargoHandling : TransferAndSecureCargoAction;
    }

    part def CivilEarthmovingBladeAndVibratoryCompactor {
        doc /* Front-mounted abrasion-resistant dozer blade with electric linear push-actuators, scarifier teeth,
               and rear vibratory soil compaction roller drum. */
        perform action terrainModificationCivil : ModifyTerrainAndRegolithAction;
    }

    part def RotaryPercussiveSubsurfaceDrillMastAndSpectrometers {
        doc /* 1-meter rotary-percussive drill mast (TRIDENT class) with fluted auger paired with Near-Infrared
               Volatiles Spectrometer (NIRVSS) and Ion-Trap Mass Spectrometer (MSolo). */
        perform action deepVolatilesProspecting : ProspectDeepVolatilesAction;
    }

    part def SurfaceInfrastructureServiceToolAndSpoolerRig {
        doc /* Utility cable reel carousel, fluid line coupling arm, tool rack, and precision alignment
               winch for deploying base microgrid lines and pilot ISRU plants. */
        perform action infrastructureDeployment : ServiceSurfaceInfrastructureAction;
    }

    // =========================================================================
    // Sample Preservation Physical Realization Part Definitions
    // =========================================================================

    part def AmbientDustTightSampleCanisterCarrier {
        doc /* Dust-tight aluminum sample return containers (ALSRC) featuring dual Viton O-ring seals,
               toggle latch mechanisms, and RFID sample barcode cataloging. */
        perform action unconditionedStowage : StowUnconditionedSamplesAction;
    }

    part def ThermoelectricChilledSamplePreservationChamber {
        doc /* Solid-state Peltier thermoelectric refrigeration compartment surrounded by vacuum aerogel
               insulation maintaining sealed sample containers at 250 K (-23 degC). */
        perform action refrigeratedPreservation : PreserveRefrigeratedSamplesAction;
    }

    part def CryogenicVacuumDewarWithKnifeEdgeSeal {
        doc /* Vacuum-insulated double-wall cryogenic dewar with automated knife-edge Indium metal gasket
               seal and cold-space cryo-radiator maintaining volatile ice cores at <90 K. */
        perform action cryogenicContainment : ContainCryogenicVolatilesAction;
    }

}

