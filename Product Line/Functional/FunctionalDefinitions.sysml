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
            doc /* Point high-gain or omni antennas toward Earth direct line-of-sight or relay orbiters. */
        }
        then action decodeCommandUplink {
            doc /* Validate cryptographic authentication, parse command packets, and dispatch to vehicle subsystems. */
        }
        then action packageTelemetryAndScienceData {
            doc /* Aggregate engineering health logs, scientific instrument measurements, and situational imagery. */
        }
        then action transmitDownlinkStream {
            doc /* Modulate RF or optical communications carrier to stream buffered data packets. */
        }
    }

    action def ProtectAgainstEnvironmentalHazards {
        doc /* Transformation of Material: Shields sensitive mechanisms against abrasive regolith dust,
               vacuum cold-welding, radiation exposure, and mechanical impacts. */
        first start;
        then action sealRotaryBearingsAndJoints {
            doc /* Maintain dynamic labyrinth seals and magnetic fluid barriers across wheel hubs and joints. */
        }
        then action mitigateElectrostaticDustAccumulation {
            doc /* Deploy active electrostatic dust repulsion waves or mechanical sweepers across radiators and optics. */
        }
        then action absorbMechanicalShockAndVibration {
            doc /* Damp terrain impact energy through compliance linkages and suspension dampers. */
        }
    }

    action def ManageFaultsAndSafety {
        doc /* Transformation of Information: Continuous system-level FDIR (Fault Detection, Isolation, and Recovery)
               enforcing safe operating limits and autonomous safe-mode hold. */
        first start;
        then action monitorSafetyThresholds {
            doc /* Check battery temperature/voltage, life support gas pressures, motor currents, and tilt angles. */
        }
        then action isolateAnomalousSubsystems {
            doc /* Disconnect faulty electrical buses, switch to redundant avionics strings, or safe compromised actuators. */
        }
        then action executeSafeModeHold {
            doc /* Inhibit hazardous traverse motions, orient solar arrays for survival power, and establish beacon downlink. */
        }
    }

    // =========================================================================
    // Navigation & Guidance Actions (Variation Point)
    // =========================================================================

    action def ExecuteNavigation {
        doc /* Base abstract navigation action defining traversal path execution. */
    }

    action def AutonomousNavigationAction :> ExecuteNavigation {
        doc /* Vehicle autonomously plans trajectories, evaluates slopes, and navigates obstacles. */
        first start;
        then action evaluateTraversabilityCostmap {
            doc /* Compute slope, roughness, and geometric risk across local elevation grid. */
        }
        then action planPathWaypoints {
            doc /* Generate collision-free spline trajectories toward goal coordinates. */
        }
        then action trackPathCurvature {
            doc /* Command steering angles and drive motor velocities to track planned trajectory. */
        }
    }

    action def TeleoperatedNavigationAction :> ExecuteNavigation {
        doc /* Vehicle executes remote commands received from ground control or orbital operator. */
        first start;
        then action bufferTeleoperationCommands {
            doc /* Ingest drive vectors, waypoints, and keep-out zone constraints from remote uplink. */
        }
        then action executeSafeCommandedMotion {
            doc /* Execute motion within latency safety horizons, stopping automatically if link drops. */
        }
        then action streamSituationalAwarenessVideo {
            doc /* Compress forward and panorama camera video feeds for teleoperator display. */
        }
    }

    action def CrewPilotedNavigationAction :> ExecuteNavigation {
        doc /* Manual driving commanded directly by astronauts seated in the vehicle cockpit. */
        first start;
        then action readCrewControlInputs {
            doc /* Ingest joystick displacement, throttle pedals, and steering hand-controller inputs. */
        }
        then action applyDriveAssistLimits {
            doc /* Filter crew commands through rollover prevention and traction control bounds. */
        }
        then action displayTacticalNavigationHUD {
            doc /* Render heading, pitch/roll margins, and waypoint vectors on cockpit displays. */
        }
    }

    // =========================================================================
    // Crew Accommodation & Life Support Actions (Variation Point)
    // =========================================================================

    action def AccommodateCrewAndPayload {
        doc /* Base abstract action defining human presence and payload interfaces. */
    }

    action def SupportUnpressurizedSortieAction :> AccommodateCrewAndPayload {
        doc /* Accommodates space-suited astronauts on an open-cockpit mobility platform. */
        first start;
        then action secureSuitedCrewRestraints {
            doc /* Latch spacesuit boots into foot restraints and secure multi-point seat harnesses. */
        }
        then action provideSuitUmbilicalSupport {
            doc /* Provide supplemental cooling water, electrical power, and communications to suit backpacks. */
        }
        then action trackCrewWalkBackMargin {
            doc /* Continuously monitor vehicle distance to habitat against suit consumable walk-back limits. */
        }
    }

    action def SupportPressurizedHabitationAction :> AccommodateCrewAndPayload {
        doc /* Provides pressurized shirt-sleeve habitat with closed-loop environmental life support. */
        first start;
        then action maintainCabinAtmosphere {
            doc /* Regulate cabin total pressure, oxygen partial pressure (ppO2), and nitrogen diluent balance. */
        }
        then action scrubCarbonDioxideAndContaminants {
            doc /* Remove CO2 using regenerable amine beds; filter trace volatile organics and particulates. */
        }
        then action manageCabinTemperatureAndHumidity {
            doc /* Condense excess water vapor from crew respiration and modulate cabin air thermal comfort. */
        }
        then action supportHygieneAndWasteManagement {
            doc /* Provide private hygiene facilities, vacuum urine collection, and solid waste compaction/isolation. */
        }
        then action operateSuitportAirlock {
            doc /* Interface spacesuits at rear suitports for egress/ingress without introducing regolith into cabin. */
        }
    }

    action def ManageUncrewedAutonomousPlatformAction :> AccommodateCrewAndPayload {
        doc /* Manages fully robotic operations without human life support systems. */
        first start;
        then action routePayloadPowerAndData {
            doc /* Power science instruments and cargo sensors through dedicated payload interfaces. */
        }
        then action executeAutonomousTimeline {
            doc /* Coordinate robotic task schedules, instrument calibrations, and transit sequences. */
        }
    }

    // =========================================================================
    // Power Generation & Acquisition Actions (Variation Point)
    // =========================================================================

    action def GenerateAndAcquirePower {
        doc /* Base abstract action generating or receiving electrical energy. */
    }

    action def GenerateSolarPowerAction :> GenerateAndAcquirePower {
        doc /* Converts solar irradiance into electrical power via photovoltaic arrays. */
        first start;
        then action articulateArrayToSunVector {
            doc /* Drive array tracking gimbal to align solar panels perpendicular to incident sunlight. */
        }
        then action executeMPPTRegulation {
            doc /* Run Maximum Power Point Tracking (MPPT) DC-DC conversion to maximize energy harvest. */
        }
    }

    action def ReceiveSurfaceGridPowerAction :> GenerateAndAcquirePower {
        doc /* Receives power from surface habitat power plants or local utility grids. */
        first start;
        then action coupleGridUmbilicalInterface {
            doc /* Mate high-power automated electrical connector or wireless inductive receiver. */
        }
        then action rectifyAndRegulateGridPower {
            doc /* Convert microgrid AC or high-voltage DC to vehicle internal bus charging standards. */
        }
    }

    action def GenerateRadioisotopePowerAction :> GenerateAndAcquirePower {
        doc /* Generates continuous electrical power from radioisotope decay heat. */
        first start;
        then action harvestRadioisotopeThermalEnergy {
            doc /* Thermoelectric or dynamic Stirling conversion of Pu-238 heat source into steady electricity. */
        }
        then action bufferContinuousBasePower {
            doc /* Feed continuous trickle power into main battery storage buffer for peak drive loads. */
        }
    }

    // =========================================================================
    // Thermal Specialization Actions (Variation Point)
    // =========================================================================

    action def SpecializeThermalEnvironment {
        doc /* Base abstract action tailoring thermal balance to specific surface microclimates. */
    }

    action def RegulateExtremeCryogenicThermalAction :> SpecializeThermalEnvironment {
        doc /* Thermal control for deep cold traps and PSRs down to 30-40 K. */
        first start;
        then action insulateCryogenicBoundaries {
            doc /* Minimize conductive and radiative heat leaks via multi-layer insulation (MLI) blankets and aerogels. */
        }
        then action injectHighCapacitySurvivalHeat {
            doc /* Channel radioisotope heater unit (RHU) fluid loops and electric heaters to critical chassis nodes. */
        }
        then action preventDriveActuatorFreezing {
            doc /* Maintain gearboxes, lubricants, and wheel bearings above minimum glass-transition thresholds. */
        }
    }

    action def RejectHighSolarThermalAction :> SpecializeThermalEnvironment {
        doc /* Thermal control for continuous high-flux solar illumination along polar ridges of eternal light. */
        first start;
        then action orientRadiatorsToColdSpace {
            doc /* Articulate high-emittance radiators to point toward deep space sink away from direct sun. */
        }
        then action bypassThermalStorageBuffers {
            doc /* Route excess heat into Phase Change Material (PCM) heat sinks during peak solar elevation. */
        }
    }

    action def RegulateStandardThermalAction :> SpecializeThermalEnvironment {
        doc /* Standard balanced thermal control for localized diurnal surface sortie operations. */
        first start;
        then action modulateVariableLouvers {
            doc /* Open louvers during driving heat generation; close louvers during stationary cold soak. */
        }
    }

    // =========================================================================
    // Mission Work & Payload Manipulation Actions (Variation Point)
    // =========================================================================

    action def ExecuteMissionWorkPayload {
        doc /* Base abstract action executing specialized surface work tasks. */
    }

    action def SampleSurfaceGeologyAction :> ExecuteMissionWorkPayload {
        doc /* Executes surface geological sampling and instrument deployment. */
        first start;
        then action deployFieldGeologyTools {
            doc /* Stage rock hammers, scoops, tongs, and sample extension tubes for astronaut or robotic arm. */
        }
        then action acquireRegolithAndRockSamples {
            doc /* Collect regolith cores, rock chip samples, and surface dust into numbered collection bags. */
        }
        then action deploySurfaceSensors {
            doc /* Emplace seismic nodes, environmental monitoring stations, or corner-cube retroreflectors. */
        }
    }

    action def TransferAndSecureCargoAction :> ExecuteMissionWorkPayload {
        doc /* Offloads, transfers, and secures heavy cargo payloads and logistics containers. */
        first start;
        then action engageCargoInterfaceLatch {
            doc /* Mate platform mechanical latches with standardized cargo pallet fixtures. */
        }
        then action hoistAndTransferPayload {
            doc /* Actuate cargo crane, winch, or articulated ramp to move payload onto vehicle bed. */
        }
        then action secureRestraintsAndVerifyCG {
            doc /* Lock down active tie-down restraints; verify payload mass distribution and center-of-gravity. */
        }
        then action offloadAndPositionPayload {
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

