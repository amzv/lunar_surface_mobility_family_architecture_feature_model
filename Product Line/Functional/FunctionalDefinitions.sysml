package FunctionalDefinitions {
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;
    private import PLEML::*;
    private import FunctionalFeatureModel::*;

    doc /* Reusable Functional Action Definitions for the Surface Mobility Vehicle Family.
           Specifies the behavioral transformations of Energy, Information, and Material
           realizing surface operations and underlying survival/support functions. */

    // =========================================================================
    // Core Functions (Mandatory Background / Infrastructure Functions)
    // =========================================================================

    action def ProvideTractionAndLocomotion {
        doc /* Transformation of Energy: Converts stored electrical energy into mechanical tractive force,
               steering torque, and braking retardation across variable lunar regolith terrains. */
        in commandedSpeed : Real;
        in commandedHeading : Real;
        out actualChassisVelocity : Real;

        first start;
        then action modulateDriveTorque {
            doc /* Modulate individual motor drive torques and wheel traction slip control. */
        }
        then action coordinateSteeringAngles {
            doc /* Actuate independent steering linkages or skid-steer kinematics to align heading. */
        }
        then action applyBrakingForces {
            doc /* Blend regenerative deceleration and electromechanical friction holding brakes. */
        }
    }

    action def ManageElectricalPower {
        doc /* Transformation of Energy: Manages energy storage, power conditioning, multi-voltage bus distribution,
               and system operating modes across daylight, night, and shadowed conditions. */
        in requestedPowerLoad : Real;
        out regulatedBusVoltage : Real;
        out batteryStateOfCharge : Real;

        first start;
        then action monitorStateOfCharge {
            doc /* Continuous coulomb counting, battery cell voltage balancing, and health diagnostics. */
        }
        then action conditionBusPower {
            doc /* Regulate main high-voltage drive bus and low-voltage avionics/payload buses. */
        }
        then action distributePowerToSubsystems {
            doc /* Switch and protect power circuits with solid-state power controllers. */
        }
        then action managePowerOperatingModes {
            doc /* Govern transitions between peak traverse, science, low-power hibernation, and survival modes. */
        }
    }

    action def RegulateThermalEnvironment {
        doc /* Transformation of Energy: Transports internal waste heat, rejects excess thermal energy to space,
               and provides survival heating to maintain all vehicle subsystems within operational limits. */
        in ambientSinkTemperature : Real;
        out internalCoreTemperature : Real;

        first start;
        then action senseSubsystemTemperatures {
            doc /* Read thermistors distributed across battery packs, avionics boxes, actuators, and cabin. */
        }
        then action transportInternalHeat {
            doc /* Circulate heat transfer fluid through active pumped loops and heat pipes. */
        }
        then action modulateHeatRejection {
            doc /* Radiate heat to cold space via variable-emittance louvers and radiator panels. */
        }
        then action provideAuxiliaryHeating {
            doc /* Energize electrical patch heaters or route RHU thermal energy to prevent freeze damage. */
        }
    }

    action def EstimateVehicleState {
        doc /* Transformation of Information: Fuses multi-modal sensory inputs to estimate 6-DOF pose,
               chassis kinematic state, and local terrain traversability hazards. */
        out estimatedVehiclePose : String;
        out traversabilityIndex : Real;

        first start;
        then action fuseOdometryAndInertialData {
            doc /* Combine IMU angular rates, wheel encoders, visual odometry, and celestial star/sun observations. */
        }
        then action scanLocalTerrainElevation {
            doc /* Acquire 3D range data via stereo cameras, flash LIDAR, or structured light sensors to build DEM. */
        }
        then action detectObstaclesAndHazards {
            doc /* Identify boulder geometry, negative crater drop-offs, excessive slopes, and soft regolith slip. */
        }
    }

    action def ManageCommunicationsAndData {
        doc /* Transformation of Information: Interfaces vehicle avionics with Earth ground control,
               lunar communication relay satellites (LunaNet), base camp, and co-operating surface assets. */
        in incomingSignalStream : String;
        out telemetryStream : String;

        first start;
        then action trackCommunicationsLink {
            doc /* Point steerable high-gain antenna toward Earth, relay orbiter, or local base station. */
        }
        then action decodeAndDispatchCommands {
            doc /* Validate cryptographic authentication, decode telecommands, and route to target subsystems. */
        }
        then action bufferAndCompressTelemetry {
            doc /* Prioritize, compress, timestamp, and store onboard engineering and science datasets. */
        }
        then action transmitDownlinkTelemetry {
            doc /* Modulate and amplify RF / optical laser carriers for downlink transmission. */
        }
    }

    action def ProtectAgainstEnvironmentalHazards {
        doc /* Transformation of Material: Shields internal mechanics and optics against abrasive lunar dust,
               vacuum cold-welding, radiation events, and mechanical terrain impacts. */
        first start;
        then action sealActuatorBearingsAgainstRegolith {
            doc /* Provide barrier sealing via dynamic labyrinth seals, magnetic fluid, and wiper boots. */
        }
        then action mitigateElectrostaticDust {
            doc /* Repel or clear adhering dust particles using electrostatic waves and mechanical wipers. */
        }
        then action reactChassisDynamicLoads {
            doc /* Absorb terrain shock loads and vibration through passive/active structural suspension dampers. */
        }
    }

    action def ManageFaultsAndSafety {
        doc /* Transformation of Information: Enforces system-level fault detection, isolation, and recovery (FDIR)
               and safeguards vehicle survival and crew safety margins. */
        in subsystemHealthStatus : String;
        out vehicleSafetyState : String;

        first start;
        then action monitorCriticalSafetyLimits {
            doc /* Verify battery depth-of-discharge, bus voltage integrity, thermal safety margins, and comms heartbeat. */
        }
        then action isolateAnomalousSubsystem {
            doc /* Open solid-state circuit breakers and switch to redundant avionics or sensor channels. */
        }
        then action executeEmergencySafeHold {
            doc /* Halt mobility motors, orient antenna to communication relay, configure thermal safe state. */
        }
    }

    // =========================================================================
    // Navigation & Guidance Actions (Variation Point)
    // =========================================================================

    action def ExecuteNavigation {
        doc /* Base abstract navigation action determining and executing traverse routes. */
        in destinationLocation : String;
    }

    action def AutonomousNavigationAction :> ExecuteNavigation {
        doc /* Autonomous guidance, hazard detection, local path replanning, and waypoint navigation. */
        first start;
        then action perceiveTerrainFeatures {
            doc /* Process stereo images and point clouds to generate real-time local hazard maps. */
        }
        then action planCollisionFreeTrajectory {
            doc /* Evaluate terrain cost maps and compute kinematically feasible vehicle motion paths. */
        }
        then action trackPlannedPathAutonomously {
            doc /* Command steering and drive actuators with closed-loop cross-track and along-track error tracking. */
        }
    }

    action def TeleoperatedNavigationAction :> ExecuteNavigation {
        doc /* Remote teleoperation from Earth ground control or lunar orbital habitat with latency compensation. */
        first start;
        then action streamOperatorVideoFeed {
            doc /* Compress and downlink real-time stereoscopic navigation camera video and situational imagery. */
        }
        then action receiveTeleoperationCommands {
            doc /* Receive ground-commanded motion corridors, drive waypoints, or direct supervisory inputs. */
        }
        then action executeLatencySafeguardedDrive {
            doc /* Execute commanded step sequences with autonomous emergency stop upon unexpected hazard detection. */
        }
    }

    action def CrewPilotedNavigationAction :> ExecuteNavigation {
        doc /* Direct manual piloting by onboard astronaut via cockpit hand controllers and head-up instrumentation. */
        first start;
        then action readCrewHandControllers {
            doc /* Sample joystick throttle, steering yaw, and brake inputs from astronaut hand controls. */
        }
        then action displayNavigationFeedbackToCrew {
            doc /* Render pitch/roll horizons, speed, range-to-go, and terrain warnings on cockpit dashboard. */
        }
        then action executePilotedDriveCommands {
            doc /* Translate crew control inputs into coordinated traction and wheel steering commands. */
        }
    }

    // =========================================================================
    // Crew Habitation & Life Support Actions (Variation Point)
    // =========================================================================

    action def AccommodateCrewAndMission {
        doc /* Base abstract action providing human accommodation and mission environment support. */
    }

    action def SupportUnpressurizedSortieAction :> AccommodateCrewAndMission {
        doc /* Accommodates suited astronauts on an open-cockpit mobility platform. */
        first start;
        then action provideSuitedSeatingAndRestraint {
            doc /* Secure suited astronauts via adjustable foot restraints, harness latches, and tool caddies. */
        }
        then action monitorAstronautWalkBackMargin {
            doc /* Calculate real-time traverse radius against astronaut spacesuit oxygen/battery walk-back limit. */
        }
        then action interfaceSuitPowerAndComms {
            doc /* Provide vehicle-to-suit auxiliary umbilical charging, biomedical data relay, and intercom audio. */
        }
    }

    action def SupportPressurizedHabitationAction :> AccommodateCrewAndMission {
        doc /* Provides a full shirt-sleeve habitat with closed-loop ECLSS for sustained multi-day exploration. */
        first start;
        then action regulateCabinAtmosphere {
            doc /* Maintain total cabin pressure (e.g. 56.5 kPa / 8.2 psi), 34% O2 partial pressure, and N2 balance. */
        }
        then action scrubCarbonDioxideAndContaminants {
            doc /* Remove CO2 using regenerable amine scrubbers and eliminate volatile trace organics with HEPA/charcoal filters. */
        }
        then action recyclePotableWaterAndHumidity {
            doc /* Condense cabin atmospheric humidity, filter, and supply purified potable water for crew hydration. */
        }
        then action manageCrewHygieneAndWaste {
            doc /* Provide private hygiene facility, vacuum-assisted urine collection, and solid fecal waste containment. */
        }
        then action manageSuitportIngressEgress {
            doc /* Dock and seal rear-entry spacesuits to suitports, minimizing cabin air loss and preventing dust entry. */
        }
        then action supportIntravehicularLiving {
            doc /* Provide galley meal rehydration, private crew sleeping bunks, and ergonomic workstations. */
        }
    }

    action def ManageUncrewedAutonomousPlatformAction :> AccommodateCrewAndMission {
        doc /* Governs fully robotic platform operations without human life support systems. */
        first start;
        then action executeAutomatedMissionScript {
            doc /* Step through timed autonomous science, logistics, or earthmoving mission command sequences. */
        }
        then action scheduleLowPowerStandby {
            doc /* Enter deep power-conservation sleep state during eclipse or thermal survival holds. */
        }
        then action reportAutonomousEnduranceStatus {
            doc /* Transmit autonomous system health, consumable reserves, and task completion state to ground. */
        }
    }

    // =========================================================================
    // Power Generation Actions (Variation Point)
    // =========================================================================

    action def GenerateElectricalPower {
        doc /* Base abstract action generating or acquiring electrical energy. */
        out generatedPowerKW : Real;
    }

    action def GenerateSolarPowerAction :> GenerateElectricalPower {
        doc /* Generates power using deployable/tracking solar photovoltaic arrays. */
        first start;
        then action trackSunVector {
            doc /* Articulate solar array gimbal drive to maintain normal incidence angle with the low lunar sun. */
        }
        then action convertPhotovoltaicEnergy {
            doc /* Convert incoming solar irradiance into DC electrical power through multi-junction solar cells. */
        }
        then action regulateSolarPowerOutput {
            doc /* Maximum power point tracking (MPPT) voltage conversion into main energy storage bus. */
        }
    }

    action def ReceiveSurfaceGridPowerAction :> GenerateElectricalPower {
        doc /* Acquires high-power electrical charging from surface base camp or lander power grid. */
        first start;
        then action coupleInfrastructureInterface {
            doc /* Mate physical conductive charging umbilical or align close-proximity wireless inductive receiver. */
        }
        then action rectifyAndRegulateGridPower {
            doc /* Condition incoming grid power and route high-current fast charging to onboard energy storage. */
        }
        then action monitorRechargeSafety {
            doc /* Monitor connector contact temperature, isolation resistance, and battery charging temperature. */
        }
    }

    action def GenerateRadioisotopePowerAction :> GenerateElectricalPower {
        doc /* Provides continuous baseload electrical power from radioisotope decay heat. */
        first start;
        then action convertRadioisotopeThermalDecay {
            doc /* Convert Pu-238 alpha decay heat into electricity via thermoelectric couples or Stirling alternators. */
        }
        then action provideContinuousBaseloadPower {
            doc /* Supply continuous 100-300 W baseload power independent of solar illumination in cold traps and lunar night. */
        }
    }

    // =========================================================================
    // Thermal Specialization Actions (Variation Point)
    // =========================================================================

    action def SpecializeThermalEnvironment {
        doc /* Base abstract action providing environmental thermal specialization. */
    }

    action def RegulateExtremeCryogenicThermalAction :> SpecializeThermalEnvironment {
        doc /* Sustains system survival and operations in extreme cryogenic temperatures (<40 K in PSRs). */
        first start;
        then action energizeActiveSurvivalHeatingLoops {
            doc /* Route active heating fluid or switch on electrical strip heaters across mobility actuators and batteries. */
        }
        then action isolateInternalConductiveLeaking {
            doc /* Decouple structural thermal shorts using variable-conductance heat pipes and thermal switches. */
        }
        then action preserveMobilityLubricantViscosity {
            doc /* Maintain drive wheel gearbox and steering pivot temperatures above lubricant pour points. */
        }
    }

    action def RejectHighSolarThermalAction :> SpecializeThermalEnvironment {
        doc /* Maximizes heat rejection during continuous solar exposure and high-speed traverse. */
        first start;
        then action modulateRadiatorDeployablePanels {
            doc /* Orient shade panels and articulate heat-rejection radiators toward deep cold space. */
        }
        then action circulateHighCapacityCoolantLoop {
            doc /* Pump high-flow thermal fluid to extract metabolic crew heat and high-power electronics dissipation. */
        }
        then action storeTransientPeakHeatInPCM {
            doc /* Absorb peak heat transients into paraffin/water phase change material (PCM) heat sinks. */
        }
    }

    action def RegulateStandardThermalAction :> SpecializeThermalEnvironment {
        doc /* Standard balanced thermal control tailored for diurnal surface sorties. */
        first start;
        then action balanceConductiveAndRadiativePaths {
            doc /* Passive thermal control via multi-layer insulation (MLI) blankets and body-mounted radiators. */
        }
        then action cycleThermostaticMaintenanceHeaters {
            doc /* Cycle thermostatic trim heaters to hold avionics boxes within -20 degC to +50 degC. */
        }
    }

    // =========================================================================
    // Mission Work & Payload Manipulation Actions (Variation Point)
    // =========================================================================

    action def ExecuteMissionWorkPayload {
        doc /* Base abstract action executing specialized surface work tasks. */
    }

    action def SampleSurfaceGeologyAction :> ExecuteMissionWorkPayload {
        doc /* Field sampling of lunar regolith, impact ejecta, and rock fragments. */
        first start;
        then action deployGeologicalSamplingTools {
            doc /* Unlatch and present scoop, rock hammer, sample tongs, or shallow core tube to crew or robotic arm. */
        }
        then action collectSurfaceRockAndSoil {
            doc /* Scoop regolith fines, chip rock specimens, or extract shallow regolith core drive tubes. */
        }
        then action packageSampleIntoCarrier {
            doc /* Insert collected sample into individual teflon bags, label sample ID, and place in carrier caddy. */
        }
    }

    action def TransferAndSecureCargoAction :> ExecuteMissionWorkPayload {
        doc /* Transfers, loads, secures, and offloads cargo packages and infrastructure modules. */
        first start;
        then action alignCargoTransferInterface {
            doc /* Precision-dock mobility platform cargo deck with lander offloading ramp or logistics depot dock. */
        }
        then action hoistAndTransferPayload {
            doc /* Actuate pallet lift mechanism, articulated cargo crane, or powered winch to move cargo module. */
        }
        then action engageRestraintsAndVerifyCenterOfMass {
            doc /* Lock mechanical tie-down latches and verify payload mass balance against chassis stability limits. */
        }
        then action releaseAndOffloadAsset {
            doc /* Lower asset onto surface at target destination, release couplings, and verify clear perimeter. */
        }
    }

    action def ModifyTerrainAndRegolithAction :> ExecuteMissionWorkPayload {
        doc /* Executes surface civil engineering, excavation, berm building, and site grading. */
        first start;
        then action excavateAndScrapeRegolith {
            doc /* Drive dozer blade, scraper apron, or excavation bucket into lunar regolith to cut surface terrain. */
        }
        then action haulAndDepositFillMaterial {
            doc /* Transport excavated bulk regolith and deposit material to construct protective blast berms or roadbeds. */
        }
        then action gradeAndCompactSurface {
            doc /* Level surface to millimeter tolerances and compact soil with vibratory drum or rolling compactor. */
        }
    }

    action def ProspectDeepVolatilesAction :> ExecuteMissionWorkPayload {
        doc /* Prospects, drills, and analyzes deep subsurface volatiles and ice-cemented regolith. */
        first start;
        then action positionDrillMastAndStabilizers {
            doc /* Deploy vehicle outriggers and position 1-meter rotary-percussive drill mast over target drilling site. */
        }
        then action executeRotaryPercussiveDrilling {
            doc /* Drill in 10-cm bites through cryogenic ice-cemented regolith with percussive hammer and auger rotation. */
        }
        then action extractSubsurfaceVolatileCore {
            doc /* Bring drill cuttings and core segments to surface without thermal sublimation. */
        }
        then action analyzeVolatilesInSitu {
            doc /* Interrogate cuttings via near-infrared spectrometer, neutron spectrometer, and ion trap mass spectrometer. */
        }
    }

    action def ServiceSurfaceInfrastructureAction :> ExecuteMissionWorkPayload {
        doc /* Deploys, connects, configures, and maintains surface utilities and pilot ISRU plants. */
        first start;
        then action stageInfrastructureHardware {
            doc /* Position utility spools, power distribution boxes, and pilot reactor modules at work location. */
        }
        then action connectUtilityUmbilicals {
            doc /* Deploy and couple high-voltage power cables, fluid lines, and fiber-optic data umbilicals. */
        }
        then action verifyInterfaceContinuity {
            doc /* Perform electrical continuity, pressure decay leak checks, and data communication loopback tests. */
        }
    }

    // =========================================================================
    // Sample Preservation Actions (Variation Point)
    // =========================================================================

    action def PreserveCollectedSamples {
        doc /* Base abstract action preserving the geochemical and volatile integrity of samples. */
    }

    action def StowUnconditionedSamplesAction :> PreserveCollectedSamples {
        doc /* Ambient storage of dry regolith and rock samples protected from dust and contamination. */
        first start;
        then action sealSampleInDryContainer {
            doc /* Seal sample bags inside ambient-temperature, dust-tight sample return container (SRC). */
        }
        then action catalogSampleBarcodeMetadata {
            doc /* Record RFID/barcode identifier, collection timestamp, GPS waypoint coordinates, and sample weight. */
        }
    }

    action def PreserveRefrigeratedSamplesAction :> PreserveCollectedSamples {
        doc /* Chilled storage preserving mineral hydrate bonds and volatile-bearing sediments. */
        first start;
        then action insertSampleIntoCoolerChamber {
            doc /* Transfer sealed sample vessel into active thermoelectric refrigeration chamber. */
        }
        then action maintainRefrigeratedTemperature {
            doc /* Regulate chamber interior temperature at sub-freezing conditions (~250 K / -23 degC). */
        }
        then action monitorChamberThermalLog {
            doc /* Continuously log sample canister temperature history to certify scientific integrity. */
        }
    }

    action def ContainCryogenicVolatilesAction :> PreserveCollectedSamples {
        doc /* Cryogenic containment (<90 K) preventing sublimation of water ice, CO2, methane, and volatile organics. */
        first start;
        then action insertIntoCryogenicDewar {
            doc /* Place sample core canister into vacuum-jacketed, cryogenically conditioned dewar enclosure. */
        }
        then action hermeticallySealCryoVessel {
            doc /* Engage metal-knife-edge hermetic seal with automated torquing mechanism to hold volatile vapor pressure. */
        }
        then action maintainCryogenicConditioning {
            doc /* Dissipate parasitic heat leak via passive cryo-radiator or active pulse-tube cryocooler (<90 K). */
        }
    }

}

