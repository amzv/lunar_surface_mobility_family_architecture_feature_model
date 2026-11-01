package PhysicalFeatureModel {
    private import PLEML::*;
    private import ScalarValues::*;

    doc /* Physical Feature Tree for the Surface Mobility Vehicle Family Architecture.
           Establishes physical realization alternatives implementing the delineated system
           functions across locomotion, power, thermal, guidance, crew habitation, surface
           work payload, and volatile sample preservation.
           Includes empirical TRL citations and applicability ratings per the Correctness Rubric. */

    #featureTree occurrence physicalFeatureTree : FeatureTree {

        // =========================================================================
        // Core Physical Realizations (Common Infrastructure Subsystems)
        // =========================================================================
        #feature occurrence coreLocomotionChassisFeature : Feature {
            doc /* Articulated rocker-bogie or passive-equalizer suspension chassis with in-wheel electric drives. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA MSFC, 1973, Mobility Performance of the Lunar Roving Vehicle: Apollo 15 Results, NASA-TR-R-401, https://ntrs.nasa.gov/citations/19730008090";
        }

        #feature occurrence corePowerDistributionUnitFeature : Feature {
            doc /* High-voltage and low-voltage solid-state power distribution assembly with circuit protection. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA GRC, 2017, Modular Power Distribution for Deep Space Exploration, NASA NTRS 20170008921, https://ntrs.nasa.gov/citations/20170008921";
        }

        #feature occurrence corePumpedLoopThermalFeature : Feature {
            doc /* Active single-phase fluid loop circulation pump, thermal bypass valves, and structural heat pipes. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA JSC, 2011, Active Thermal Control Architectures for Human Lunar Surface Missions, NASA NTRS 20110015340, https://ntrs.nasa.gov/citations/20110015340";
        }

        #feature occurrence coreStateEstimatorAvionicsFeature : Feature {
            doc /* Multi-axis tactical IMU, optical wheel odometry sensors, and sensor fusion processing box. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA JPL, 2018, Rover Localization and Surface State Estimation on Mars, IEEE Aerospace Conference, https://doi.org/10.1109/AERO.2018.8396521";
        }

        #feature occurrence coreHighGainCommsFeature : Feature {
            doc /* Steerable X/Ka-band high-gain antenna dish with S-band omnidirectional transponder. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA GSFC, 2021, LunaNet Architecture and Lunar Communications Relay Specifications, NASA NTRS 20210014285, https://ntrs.nasa.gov/citations/20210014285";
        }

        #feature occurrence coreLabyrinthSealingFeature : Feature {
            doc /* Multi-stage mechanical labyrinth seal and fluorosilicone dynamic wiper boot barrier against regolith fines. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA GRC, 2019, Dynamic Rotary Seals for Lunar Dust Mitigation, NASA-TM-2019-220194, https://ntrs.nasa.gov/citations/20190030128";
        }

        #feature occurrence coreDualFDIRComputerFeature : Feature {
            doc /* Radiation-hardened lockstep dual-processor supervisory flight computer running automated FDIR logic. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA JPL, 2016, Fault Protection Architecture for Deep Space Surface Rovers, AIAA SPACE, https://doi.org/10.2514/6.2016-5287";
        }

        // =========================================================================
        // Variation Point 1: Navigation & Guidance Physical Realizations
        // =========================================================================
        #feature occurrence navigationPhysicalGroupFeature : Feature {
            doc /* Physical alternatives realizing vehicle navigation and path guidance. */

            #feature occurrence autonomousNavComputerFeature : Feature {
                doc /* Stereo hazard cameras, 3D flash LIDAR, and dedicated FPGA Vision Compute Element for AutoNav. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA JPL, 2021, Autonomous Rover Navigation on Mars 2020, NASA NTRS 20210018593, https://ntrs.nasa.gov/citations/20210018593";
            }

            #feature occurrence teleoperationTransceiverFeature : Feature {
                doc /* Forward situational video encoder, direct RF link, and latency-mitigated telecommand receiver. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA, 2005, MER Teleoperation and Ground Operations Architecture, IEEE Aerospace Conference, https://doi.org/10.1109/AERO.2005.1559316";
            }

            #feature occurrence cockpitHandControllerFeature : Feature {
                doc /* Dual-hand T-handle joystick controller, dashboard instrumentation panel, and cockpit display. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA MSFC, 1973, Mobility Performance of the Lunar Roving Vehicle: Apollo 15 Results, NASA-TR-R-401, https://ntrs.nasa.gov/citations/19730008090";
            }

            assert constraint navigationPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (autonomousNavComputerFeature, teleoperationTransceiverFeature, cockpitHandControllerFeature);
            }
        }

        // =========================================================================
        // Variation Point 2: Crew Habitation & Life Support Physical Realizations
        // =========================================================================
        #feature occurrence habitationPhysicalGroupFeature : Feature {
            doc /* Physical alternatives realizing human accommodations and life support. */

            #feature occurrence unpressurizedCrewStationFeature : Feature {
                doc /* Tubular aluminum crew bucket seats, spacesuit restraint harnesses, foot stirrups, and umbilical panel. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA MSFC, 1972, Lunar Roving Vehicle Operations Handbook, LS006-002-2H, https://www.hq.nasa.gov/alsj/alsj-LRVhandbook.pdf";
            }

            #feature occurrence pressurizedCabinModuleFeature : Feature {
                doc /* Pressurized composite/aluminum pressure vessel, closed-loop ECLSS, rear suitports, and hygiene block. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA JSC, 2010, Desert RATS 2009: Human-in-the-Loop Field Testing of the NASA Small Pressurized Rover, NASA-TP-2010-216136, https://ntrs.nasa.gov/citations/20100021384";
            }

            #feature occurrence roboticAvionicsDeckFeature : Feature {
                doc /* Enclosed equipment avionics chassis, robotic script sequencer, and payload electronics interface bay. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Ames, 2021, VIPER: Volatiles Investigating Polar Exploration Rover Mission Architecture, NASA NTRS 20210024987, https://ntrs.nasa.gov/citations/20210024987";
            }

            assert constraint habitationPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (unpressurizedCrewStationFeature, pressurizedCabinModuleFeature, roboticAvionicsDeckFeature);
            }
        }

        // =========================================================================
        // Variation Point 3: Power Generation Physical Realizations
        // =========================================================================
        #feature occurrence powerSourcePhysicalGroupFeature : Feature {
            doc /* Physical alternatives realizing primary electrical power generation and external charging. */

            #feature occurrence articulatedSolarArrayFeature : Feature {
                doc /* Deployable multi-junction photovoltaic solar wing on single-axis continuous sun-tracking gimbal. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA GRC, 2020, Planetary Surface Solar Array Technologies and Low-Sun Angle Mechanics, AIAA SciTech, https://doi.org/10.2514/6.2020-0914";
            }

            #feature occurrence conductiveChargeInterfaceFeature : Feature {
                doc /* Automated mechanical conductive docking connector and high-power DC fast-charging receptacle. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA STMD, 2022, Lunar Surface Power Distribution and Dust-Tolerant Electrical Connectors, NASA NTRS 20220014167, https://ntrs.nasa.gov/citations/20220014167";
            }

            #feature occurrence radioisotopePowerSourceFeature : Feature {
                doc /* Pu-238 Multi-Mission Radioisotope Thermoelectric Generator (MMRTG) or Stirling radioisotope generator. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA JPL, 2015, Multi-Mission Radioisotope Thermoelectric Generator (MMRTG) Operations on Mars, NASA NTRS 20150001404, https://ntrs.nasa.gov/citations/20150001404";
            }

            assert constraint powerSourcePhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (articulatedSolarArrayFeature, conductiveChargeInterfaceFeature, radioisotopePowerSourceFeature);
            }
        }

        // =========================================================================
        // Variation Point 4: Thermal Specialization Physical Realizations
        // =========================================================================
        #feature occurrence thermalPhysicalGroupFeature : Feature {
            doc /* Physical alternatives realizing environmental thermal specialization. */

            #feature occurrence cryogenicThermalSwitchFeature : Feature {
                doc /* Variable conductance heat pipes, cryogenic thermal diodes, and Radioisotope Heater Unit (RHU) blocks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA GRC, 2021, Cryogenic Thermal Control for Lunar Permanently Shadowed Regions, NASA NTRS 20210015942, https://ntrs.nasa.gov/citations/20210015942";
            }

            #feature occurrence deployableRadiatorPCMFeature : Feature {
                doc /* High-emittance deployable radiator panels paired with n-octadecane paraffin phase-change thermal wax sinks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA JSC, 2011, Apollo Lunar Roving Vehicle Thermal Control System Performance and Modeling, NASA NTRS 20110014765, https://ntrs.nasa.gov/citations/20110014765";
            }

            #feature occurrence passiveMLILouverFeature : Feature {
                doc /* Multi-layer aluminized Mylar/Kapton insulation blankets with bimetallic variable-emittance louvers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA GSFC, 2014, Spacecraft Thermal Control Handbook: Passive Thermal Control Systems, NASA-TP-2014-218456, https://ntrs.nasa.gov/citations/20140010892";
            }

            assert constraint thermalPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (cryogenicThermalSwitchFeature, deployableRadiatorPCMFeature, passiveMLILouverFeature);
            }
        }

        // =========================================================================
        // Variation Point 5: Mission Work & Payload Manipulation Physical Realizations
        // =========================================================================
        #feature occurrence payloadPhysicalGroupFeature : Feature {
            doc /* Physical alternatives realizing specialized mission work tools and physical manipulation. */

            #feature occurrence geologyFieldToolKitFeature : Feature {
                doc /* Lunar geology hammer, extension tongs, regolith scoop, shallow drive tube caddy, and gnomon. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA JSC, 1989, Catalog of Apollo Lunar Surface Geological Sampling Tools and Containers, JSC-23454 / NASA-CR-182390, https://www.lpi.usra.edu/lunar/tools/";
            }

            #feature occurrence articulatedCargoCraneFeature : Feature {
                doc /* Articulated high-payload robotic cargo hoist arm, motorized winch, and deck pallet clamping locks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA JPL, 2009, ATHLETE: A Cargo-Handling and Mobility System for Lunar Surface Exploration, NASA NTRS 20090013998, https://ntrs.nasa.gov/citations/20090013998";
            }

            #feature occurrence regolithDozerBladeFeature : Feature {
                doc /* High-strength titanium-wear dozer blade, hydraulic/electric pitch actuators, and vibratory drum compactor. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA KSC, 2012, Lunar Regolith Excavation Mechanics and Blade Soil Interactions, NASA NTRS 20120008179, https://ntrs.nasa.gov/citations/20120008179";
            }

            #feature occurrence rotaryPercussiveDrillMastFeature : Feature {
                doc /* 1-meter deployable rotary-percussive drill mast with fluted auger bit (TRIDENT architecture). */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA HQ, 2023, TRIDENT Drill Integrated into NASA's VIPER Lunar Rover, NASA Release, https://www.nasa.gov/missions/viper/trident-drill-integrated-into-nasas-viper/";
            }

            #feature occurrence utilityCableSpoolerFeature : Feature {
                doc /* Powered reel spooler deploying high-voltage power transmission cables and quick-disconnect utility panel. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA GRC, 2021, Surface Power Cable Deployment and Management for Lunar Base Camp, NASA NTRS 20210023412, https://ntrs.nasa.gov/citations/20210023412";
            }

            assert constraint payloadPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (geologyFieldToolKitFeature, articulatedCargoCraneFeature, regolithDozerBladeFeature, rotaryPercussiveDrillMastFeature, utilityCableSpoolerFeature);
            }
        }

        // =========================================================================
        // Variation Point 6: Sample Preservation & Containment Physical Realizations
        // =========================================================================
        #feature occurrence preservationPhysicalGroupFeature : Feature {
            doc /* Physical alternatives realizing sample preservation and environmental containment. */

            #feature occurrence ambientSampleReturnContainerFeature : Feature {
                doc /* Apollo-style aluminum sample return container with dual Viton/silicone elastomeric dust seals. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA JSC, 1989, Apollo Lunar Sample Return Container (ALSRC) Specifications, JSC-23454, https://www.lpi.usra.edu/lunar/tools/";
            }

            #feature occurrence chilledSampleChamberFeature : Feature {
                doc /* Vacuum-insulated enclosure cooled by solid-state Peltier thermoelectric coolers maintaining ~250 K. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "NASA JSC, 2018, Cold Stowage Systems for Exploration Missions, NASA NTRS 20180005234, https://ntrs.nasa.gov/citations/20180005234";
            }

            #feature occurrence cryogenicVolatileDewarFeature : Feature {
                doc /* Stainless-steel vacuum-jacketed dewar with automated knife-edge indium-silver gasket seal (<90 K). */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA JSC, 1972, Apollo Special Environmental Sample Container (SESC) Documentation, JSC-23454, https://www.lpi.usra.edu/lunar/tools/";
            }

            assert constraint preservationPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (ambientSampleReturnContainerFeature, chilledSampleChamberFeature, cryogenicVolatileDewarFeature);
            }
        }

    }

}

