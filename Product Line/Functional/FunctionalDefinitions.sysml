package FunctionalDefinitions {
    doc
    /*
     * Functional Architecture Definitions for the Surface Mobility Family.
     * 
     * Defines reusable action definitions with input/output parameters and internal
     * execution flows covering locomotion, guidance/piloting, power, thermal,
     * avionics/FDIR, environmental/dust protection, crew habitation/ECLSS,
     * and specialized payload mission execution.
     */
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;
    private import PLEML::*;
    private import FunctionalFeatureModel::*;
    private import OperationsDefinitions::*;

    // =========================================================================
    // 1. Locomotion & Chassis Mobility Functions
    // =========================================================================

    action def ProvideSurfaceLocomotion {
        doc /* Root functional definition for generating ground traction and movement across planetary terrain. */
        in targetLocation : String;
        in commandedSpeed : Real;
        out actualTraverseDistance : Real;
    }

    action def ExecuteWheeledLocomotion :> ProvideSurfaceLocomotion {
        doc /* Generates tractive torque across motorized wheel assemblies and manages mechanical wheel-ground contact. */
        
        action generateDriveTorque {
            doc /* Convert electrical power into mechanical torque delivered to individual wheel hubs. */
        }
        then action steerMobilityChassis {
            doc /* Modulate wheel angles for Ackermann, all-wheel, or skid steering articulation. */
        }
        then action monitorWheelSlipAndRegulateTraction {
            doc /* Detect wheel slip against soft regolith and dynamically redistribute torque. */
        }
        then action applyBrakingForce {
            doc /* Dissipate kinetic energy via regenerative electric retarding and mechanical friction locks. */
        }
    }

    // =========================================================================
    // 2. Navigation, Guidance & Piloting Control Functions
    // =========================================================================

    action def GuideVehicleMotion {
        doc /* Base guidance, navigation, and control action determining traverse paths and steering commands. */
        in destinationWaypoint : String;
        out pathExecutionStatus : Boolean;
    }

    action def ExecuteAutonomousNavigation :> GuideVehicleMotion {
        doc /* Autonomous path planning, obstacle avoidance, and hazard evaluation without human intervention. */
        
        action acquireLocalTerrainMap {
            doc /* Process stereo vision point clouds and LiDAR scans to create a 3D digital elevation map. */
        }
        then action detectTerrainHazardsAndObstacles {
            doc /* Identify excessive slopes, boulders, craters, and non-traversable slip zones. */
        }
        then action computeOptimalSafeTraversePath {
            doc /* Plan energy-optimal and obstacle-free trajectory to destination waypoint. */
        }
        then action dispatchLocomotionActuatorCommands {
            doc /* Issue closed-loop throttle and steering setpoints to chassis drive controllers. */
        }
    }

    action def ExecuteTeleoperatedNavigation :> GuideVehicleMotion {
        doc /* Executes traverse waypoints commanded remotely from Earth or orbital station with latency buffering. */
        
        action receiveSupervisoryGroundCommands {
            doc /* Decode and validate ground-commanded motion vectors and waypoint queues. */
        }
        then action verifyLocalSafetyEnvelope {
            doc /* Check commanded moves against onboard proximity sensors to prevent drive-off hazards. */
        }
        then action dispatchLocomotionActuatorCommands {
            doc /* Execute validated remote commands. */
        }
        then action streamTraverseTelemetryAndPanoramas {
            doc /* Downlink hazard camera imagery and wheel drive telemetry to remote operators. */
        }
    }

    action def ExecuteCrewPilotedNavigation :> GuideVehicleMotion {
        doc /* Direct astronaut manual driving from the vehicle cockpit with electronic stability assistance. */
        
        action readCrewHandControllerInputs {
            doc /* Sample astronaut throttle, braking, and steering hand-controller inputs. */
        }
        then action applyDynamicStabilityAssistance {
            doc /* Prevent vehicle rollover, high-speed spinouts, and wheel stall on steep slopes. */
        }
        then action displayCockpitSituationalAwareness {
            doc /* Render heading, pitch, roll, terrain slope warnings, and navigation waypoints to crew displays. */
        }
        then action dispatchLocomotionActuatorCommands {
            doc /* Issue drive setpoints to wheel motor controllers. */
        }
    }

    // =========================================================================
    // 3. Electrical Power Generation & Energy Management Functions
    // =========================================================================

    action def ManageElectricalPower {
        doc /* Manages energy storage, power conditioning, distribution, and circuit protection across all subsystems. */
        in powerDemandKW : Real;
        out powerBusVoltageV : Real;

        action monitorBatteryStateOfCharge {
            doc /* Continually calculate state-of-charge, battery cell temperatures, and health. */
        }
        then action regulateMainPowerBuses {
            doc /* Step up/down voltages to regulate high-voltage motor bus and low-voltage avionics bus. */
        }
        then action distributePowerToSubsystems {
            doc /* Route electrical power to locomotion, thermal, life support, and payload circuits. */
        }
        then action isolateElectricalFaults {
            doc /* Trip solid-state power controllers upon detecting short circuits or over-current events. */
        }
    }

    action def HarvestPrimaryEnergy {
        doc /* Base energy generation and replenishment action. */
        out energyGeneratedKWh : Real;
    }

    action def HarvestSolarEnergy :> HarvestPrimaryEnergy {
        doc /* Deploys and articulates photovoltaic arrays to track the sun and generate electrical power. */
        action orientSolarArraysToSun {
            doc /* Articulate multi-axis array gimbals to maximize solar normal incidence angle. */
        }
        then action convertPhotonsToDirectCurrent {
            doc /* Generate DC electrical power through high-efficiency multi-junction solar cells. */
        }
    }

    action def GenerateNuclearThermalEnergy :> HarvestPrimaryEnergy {
        doc /* Continuously converts radioisotope decay heat or small surface reactor heat into electricity. */
        action convertIsotopeDecayHeatToElectricity {
            doc /* Utilize thermoelectric or Stirling convertors to provide uninterrupted baseline electric power. */
        }
    }

    action def RechargeFromSurfaceGrid :> HarvestPrimaryEnergy {
        doc /* Connects to base camp microgrid or lander power depot to recharge onboard battery banks. */
        action matePowerRechargeInterface {
            doc /* Couple electrical umbilical or align inductive resonant coils with external power station. */
        }
        then action executeFastBatteryRecharge {
            doc /* Draw bulk electrical energy to recharge vehicle storage reservoirs to full capacity. */
        }
    }

    // =========================================================================
    // 4. Thermal Control & Cryogenic Preservation Functions
    // =========================================================================

    action def ManageThermalBalance {
        doc /* Basal thermal management action maintaining all subsystems within allowable flight temperatures. */
        in ambientTemperatureK : Real;
        out internalCoreTemperatureK : Real;

        action circulateHeatTransportFluid {
            doc /* Pump thermal fluid through cold plates to collect excess heat from electronics and batteries. */
        }
        then action modulateRadiatorHeatRejection {
            doc /* Actuate bypass valves and position thermal radiators to radiate excess heat into space. */
        }
        then action engageSurvivalHeatersAsNeeded {
            doc /* Activate resistive heating elements when temperatures approach minimum operational limits. */
        }
    }

    action def PreserveSamplesCryogenically {
        doc /* Active cryogenic refrigeration maintaining lunar volatile samples below 40 Kelvin cold trap temperatures. */
        in rawSampleContainer : String;
        out cryoPreservedStatus : Boolean;

        action isolateSampleInCryoDewar {
            doc /* Place volatile sample into multi-layer vacuum-insulated dewar. */
        }
        then action driveStirlingCryocoolerLoop {
            doc /* Actuate high-frequency Stirling or pulse-tube cooler to extract heat down to <40 K. */
        }
        then action logCryoSampleThermalIntegrity {
            doc /* Continuously verify sample temperature history to prevent sublimation or phase loss. */
        }
    }

    action def ProvideDeepPSRSurvivalHeating {
        doc /* Provides sustained auxiliary thermal heating to survive prolonged exploration in permanently shadowed craters. */
        action routeRadioisotopeHeaterLoops {
            doc /* Circulate heat from RHUs through insulated thermal conduits to critical mobility components. */
        }
        then action insulateMechanicalJointsAndActuators {
            doc /* Thermal blanketing and seal heaters preventing grease freezing and joint binding at cryogenic temperatures. */
        }
    }

    action def RejectHighFluxSolarHeat {
        doc /* Provides maximum heat rejection during circum-polar traverses under continuous unshaded solar illumination. */
        action trackRadiatorPanelToColdSky {
            doc /* Articulate steerable radiator panel edges parallel to solar rays, facing deep space cold sink. */
        }
        then action cyclePhaseChangeThermalStorage {
            doc /* Absorb peak heat loads in paraffin/PCM heat exchangers during high-power mobility sprints. */
        }
    }

    // =========================================================================
    // 5. Avionics, Health Monitoring, FDIR & Communications Functions
    // =========================================================================

    action def MonitorPlatformHealthAndFDIR {
        doc /* Fault Detection, Isolation, and Recovery (FDIR) ensuring autonomous survivability under anomalies. */
        out systemHealthStatus : Boolean;

        action sampleSubsystemTelemetrySensors {
            doc /* Query current draw, bus voltage, motor winding temperatures, pressure transducers, and bit rates. */
        }
        then action assessFaultSignaturesAgainstThresholds {
            doc /* Compare telemetry streams against safe operational limits and detect latent degradation. */
        }
        then action executeAutonomousFaultRecovery {
            doc /* Isolate failed components, switch to redundant avionics strings, or safe compromised actuators. */
        }
        then action transitionToSafeModeIfUnrecoverable {
            doc /* Safe critical systems, orient solar/thermal surfaces, point high-gain antenna to Earth, and await ground commands. */
        }
    }

    action def ManageSurfaceDustAndSeals {
        doc /* Actively prevents abrasive, jagged lunar regolith from compromising optical, thermal, and docking interfaces. */
        action energizeElectrostaticDustShields {
            doc /* Apply high-voltage standing waves across front solar arrays and camera lenses to repel regolith dust. */
        }
        then action clearOpticalSensorSurfaces {
            doc /* Actuate mechanical wipers and gas-puff nozzles to clear obscuring dust from LiDAR and navigation optics. */
        }
        then action purgeMechanicalHatchAndPortSeals {
            doc /* Wipe and gas-purge docking collars, suitport seals, and wheel hub labyrinths prior to mating. */
        }
    }

    action def PerformCommunicationsAndTelemetry {
        doc /* Routes telemetry, command uplinks, science datasets, and inter-crew voice/video communications. */
        in telemetryPayload : String;
        out transmissionAcknowledge : Boolean;

        action transmitDirectToEarthLink {
            doc /* Point High-Gain Antenna (HGA) to Earth ground stations for high-bandwidth science downlinks. */
        }
        then action maintainLunarRelayOrbiterLink {
            doc /* Link with lunar communications constellation (e.g. Lunar Pathfinder) when Earth is occluded. */
        }
        then action provideLocalProximityWirelessNetwork {
            doc /* Provide ultra-reliable local mesh Wi-Fi/UWB communications for suited astronauts and deployed field sensors. */
        }
    }

    // =========================================================================
    // 6. Crew Accommodations & ECLSS Functions
    // =========================================================================

    action def SupportUnpressurizedCrewAccommodations {
        doc /* Supports suited astronauts during short sorties on an open-cockpit mobility platform. */
        action provideErgonomicSuitedSeating {
            doc /* Restrain suited astronauts securely against lunar vehicle jolts, vibration, and slopes. */
        }
        then action provideSuitRechargeAndPowerUmbilicals {
            doc /* Supply auxiliary power to spacesuit portable life support systems (PLSS) to extend EVA sortie endurance. */
        }
        then action displayVehicleTelemetryToAstronauts {
            doc /* Present speed, battery margin, walk-back distance envelope, and site waypoints to crew dashboard. */
        }
    }

    action def ProvidePressurizedECLSSAndHabitation {
        doc /* Provides complete closed-loop Environmental Control and Life Support System (ECLSS) and shirt-sleeve habitat. */
        in cabinOccupancyCount : Integer;
        out atmosphericPressureKPa : Real;

        action regulateCabinPressureAndOxygenLevels {
            doc /* Inject gaseous O2 and N2 buffer gas to maintain nominal 56-101 kPa cabin pressure with 21-34% O2 concentration. */
        }
        then action scrubCarbonDioxideAndTraceContaminants {
            doc /* Remove human metabolic CO2 via regenerative amine absorption beds and catalytic activated carbon filters. */
        }
        then action conditionCabinTemperatureAndHumidity {
            doc /* Extract moisture via condensing heat exchangers and maintain cabin temperature at a comfortable 21 deg C. */
        }
        then action recyclePotableWaterAndManageWaste {
            doc /* Purify greywater/urine condensate for drinking hydration and manage solid metabolic waste containment. */
        }
        then action operateAirlockWithGasScavenging {
            doc /* Pump 90%+ of airlock atmospheric gases back into the cabin volume prior to venting for EVA egress, conserving consumables. */
        }
        then action supportGalleyAndCrewRestHabitation {
            doc /* Provide food rehydration, private sleep compartments, personal hygiene facilities, and ergonomic workstations. */
        }
    }

    // =========================================================================
    // 7. Mission Task & Specialized Payload Execution Functions
    // =========================================================================

    action def DrillAndAnalyzeVolatilesInSitu {
        doc /* Precursor robotic subsurface prospecting and spectroscopic assay of volatiles. */
        in targetDrillDepthMeters : Real;
        out volatileConcentrationPPM : Real;

        action positionRoboticArmAndSensors {
            doc /* Articulate multi-DOF robotic arm to place contact instruments and align spectrometers against the surface. */
        }
        then action drivePercussiveSubsurfaceDrill {
            doc /* Execute rotary-percussive coring down to 1-meter depth to retrieve icy regolith cuttings. */
        }
        then action executeSpectrometricAssay {
            doc /* Analyze cuttings via Near-Infrared (NIR), Neutron Spectrometer, and Mass Spectrometer for H2O and volatile species. */
        }
        then action packageAndTransmitAssayTelemetry {
            doc /* Compile volatile concentration profiles and stream findings to science teams. */
        }
    }

    action def CollectManualEVASamplesWithCrew {
        doc /* Supports suited astronauts collecting geological field specimens during EVA sorties. */
        action deployAstronautGeologyToolCarrier {
            doc /* Present scoops, tongs, hammers, and sample bags within easy reach of suited astronauts. */
        }
        then action secureCollectedSampleContainers {
            doc /* Lock sealed sample tubes and bags into sample return racks on the vehicle exterior. */
        }
    }

    action def ConductOnboardLaboratoryProcessing {
        doc /* Pressurized intravehicular scientific investigation and sample triage. */
        in rawGeologicalSample : String;
        out catalogedSampleMetadata : String;

        action transferSampleIntoSealedGlovebox {
            doc /* Ingress sample into sealed nitrogen-purged glovebox workstation without exposing crew to dust. */
        }
        then action examinePetrologyAndMineralogy {
            doc /* Perform microscopic imaging, X-ray fluorescence, and Raman spectroscopy on unweathered lunar specimens. */
        }
        then action packageSampleInHermeticContainer {
            doc /* Vacuum-seal pristine specimens in barcoded return canisters for transport back to Earth. */
        }
    }

    action def HoistAndOffloadCargoPayload {
        doc /* Autonomous or teleoperated transfer of heavy cargo assets between landers and the surface. */
        in cargoMassKg : Real;
        out cargoDeployedStatus : Boolean;

        action alignCargoHandlingMechanismWithLander {
            doc /* Position vehicle hoisting crane, winch cables, or deployment ramp flush with lander cargo deck. */
        }
        then action liftAndTransferCargoToPlatformBed {
            doc /* Hoist modular cargo asset from lander and lower onto vehicle chassis payload bed. */
        }
        then action lowerAndDeployCargoOntoSurface {
            doc /* Tilt payload bed or articulate offloading crane to set cargo asset gently onto surface foundation. */
        }
    }

    action def SecureCargoRestraintsAndMonitorStability {
        doc /* Retains cargo securely during surface transit across rugged terrain. */
        action engageAutomatedLockingLatches {
            doc /* Clamp mechanical tie-downs and lock kinematic mount interfaces to secure cargo pallet. */
        }
        then action verifyCenterOfMassAndAxleLoads {
            doc /* Query load cell sensors to confirm balanced center-of-gravity and stability margins prior to transit. */
        }
    }

    action def EstablishSurfaceInfrastructureUmbilicals {
        doc /* Autonomous connection of electrical and fluid utility interfaces between deployed plants and surface grids. */
        action alignRoboticUmbilicalConnector {
            doc /* Use machine vision to guide robotic mating arm toward asset umbilical receptacle. */
        }
        then action matePowerAndFluidCouplers {
            doc /* Mechanically lock high-voltage electrical contacts and hermetic fluid transfer umbilicals. */
        }
        then action verifyInterfaceContinuityAndSealIntegrity {
            doc /* Run diagnostic loopback test to verify zero electrical leakage and hermetic seal pressure retention. */
        }
    }

    action def ExcavateAndHaulRegolith {
        doc /* Heavy regolith excavation, ripping, and bulk transport for civil infrastructure preparation. */
        in excavatedVolumeM3 : Real;
        out hauledVolumeM3 : Real;

        action penetrateAndRipCompactedRegolith {
            doc /* Lower heavy ripper tines to fracture consolidated lunar regolith and ice-cemented soil. */
        }
        then action scoopAndLoadRegolithIntoHaulBed {
            doc /* Articulate excavation bucket or scraper blade to fill onboard haul bin with bulk material. */
        }
        then action transportBulkRegolithToPlacementSite {
            doc /* Haul high-density regolith cargo to perimeter berm or landing pad fill zone. */
        }
        then action dumpAndDisperseMaterialAtTargetZone {
            doc /* Actuate dump bed or ejector blade to disperse regolith in controlled-thickness layers. */
        }
    }

    action def GradeAndCompactSurface {
        doc /* Precision leveling and civil stabilization for landing pads and surface roadways. */
        action executeLaserGuidedSurfaceGrading {
            doc /* Articulate multi-axis dozer blade guided by laser level beacons to achieve strict flat grade tolerances. */
        }
        then action executeVibratoryRegolithCompaction {
            doc /* Run heavy vibratory compaction rollers over placed regolith to eliminate voids and achieve structural bearing capacity. */
        }
        then action inspectFinishedTopographyWithLiDAR {
            doc /* Generate millimeter-resolution LiDAR elevation scan to verify finished surface compliance with engineering standards. */
        }
    }

    action def BuildAndStabilizeProtectiveBerm {
        doc /* Civil construction of blast deflection berms around rocket landing pads and habitats. */
        action stackLayeredRegolithEmbankment {
            doc /* Shape steep-slope trapezoidal embankment walls around critical infrastructure perimeters. */
        }
        then action sinterSurfaceWithThermalMicrowaveHead {
            doc /* Traverse microwave or concentrated solar sintering beam over berm face to fuse regolith into a hardened ceramic crust. */
        }
    }

}
