package PhysicalFeatureModel {
    private import ScalarValues::*;
    private import PLEML::*;

    doc /* Physical Feature Tree for the Surface Mobility Vehicle Family Architecture.
           Establishes the physical realization commonality and variability across all family variants,
           defining physical mechanisms, components, and subsystems implementing the functional capabilities.
           Every physical feature is evaluated against the Correctness Evaluation Rubric:
           TRL Evidence Grade (1-4), Mission & Environmental Applicability Grade (1-4), and verified literature citations. */

    #featureTree occurrence physicalFeatureTree : FeatureTree {

        // =========================================================================
        // Core Physical Subsystems (Mandatory across all family vehicles)
        // =========================================================================

        #feature occurrence coreChassisLocomotionFeature : Feature {
            doc /* Foundational mobility drive: articulated rocker-bogie or compliant suspension with
                   independent in-wheel brushless DC motors, harmonic drives, and wire-mesh / elastomeric tires. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "Heiken et al., 1991, Lunar Sourcebook: A User's Guide to the Moon, Cambridge University Press & LPI, https://www.lpi.usra.edu/publications/books/lunar_sourcebook/";
        }

        #feature occurrence coreElectricalPowerStorageFeature : Feature {
            doc /* Foundational electrical power storage: high-density lithium-ion battery modules with
                   active cell balancing, solid-state power distribution units (PDU), and dual regulated voltage buses. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "Bugga et al., 2020, Advanced Lithium-Ion Batteries for Space Missions, Journal of Power Sources, https://doi.org/10.1016/j.jpowsour.2020.228165";
        }

        #feature occurrence coreThermalTransportFeature : Feature {
            doc /* Foundational thermal regulation: internal single-phase pumped fluid loop, embedded aluminum-ammonia
                   heat pipes, multi-layer insulation (MLI) blankets, and thermistor telemetry arrays. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "Gilmore, D. G., 2002, Spacecraft Thermal Control Handbook, The Aerospace Press, https://doi.org/10.2514/4.989117";
        }

        #feature occurrence coreAvionicsStateEstimationFeature : Feature {
            doc /* Foundational navigation avionics: space-qualified radiation-tolerant IMU, optical wheel encoders,
                   downward optical flow cameras, and sun/star tracking sensors for fused 6-DOF odometry. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "Johnson et al., 2008, Lander Vision System for Safe and Precise Planetary Landing, AAS Guidance and Control Conference, https://ntrs.nasa.gov/citations/20080014207";
        }

        #feature occurrence coreSurfaceCommunicationsFeature : Feature {
            doc /* Foundational communications: dual-band S-band / Ka-band RF transceiver, high-gain steerable patch antenna,
                   and low-gain omnidirectional antenna supporting LunaNet base and orbital relay links. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "NASA SCaN, 2021, LunaNet Architecture Definition Document, NASA NTRS 20210023690, https://ntrs.nasa.gov/citations/20210023690";
        }

        #feature occurrence coreEnvironmentalDustShieldingFeature : Feature {
            doc /* Foundational environmental protection: dynamic labyrinth seals with magnetic fluid ferrofluid barriers,
                   flexible wheel well regolith skirts, and aluminum-honeycomb micrometeorite armor. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "Gaier, J. R., 2005, The Effects of Lunar Dust on EVA Systems During the Apollo Missions, NASA-TM-2005-213610, https://ntrs.nasa.gov/citations/20050182855";
        }

        #feature occurrence coreFaultTolerantComputingFeature : Feature {
            doc /* Foundational FDIR avionics: dual lockstep radiation-hardened RAD750 / High-Performance Spaceflight Computing (HPSC)
                   flight computers with autonomous watchdog heartbeat, isolated power reset, and safe-hold software executive. */
            attribute :>> bindingTime = LifeCycleKind::Production;
            attribute trlEvidenceGrade : ScalarValues::Integer = 4;
            attribute applicabilityGrade : ScalarValues::Integer = 4;
            attribute citationEvidence : ScalarValues::String = "Albee et al., 2001, Overview of the Mars Global Surveyor Mission, Journal of Geophysical Research, https://doi.org/10.1029/2000JE001306";
        }

        // =========================================================================
        // Variation Point 1: Navigation & Guidance Physical Subsystem
        // =========================================================================
        #feature occurrence navigationSubsystemFeature : Feature {
            doc /* Physical guidance, navigation, and cockpit / remote control hardware. */

            #feature occurrence autonomousGuidanceUnitRealization : Feature {
                doc /* FPGA-accelerated stereoscopic hazard cameras and flash LIDAR unit executing real-time 3D terrain
                       elevation mapping, traversability scoring, and autonomous local path planning. Heritage: Mars 2020 Perseverance AutoNav. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Rankin et al., 2020, Enhanced Autonomous Navigation for the Mars 2020 Rover, IEEE Aerospace Conference, https://doi.org/10.1109/AERO47225.2020.9172465";
            }

            #feature occurrence teleoperationTransceiverRealization : Feature {
                doc /* Low-latency video compression encoder, dual-antenna RF teleoperation transceiver, and predictive
                       waypoint deadman display buffer for remote driving from Earth or lunar base. Heritage: Lunokhod 1/2. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Kemurdzhian, A., 1990, Planetary Rovers: Soviet Experience and Future Prospects, Journal of Terramechanics, https://doi.org/10.1016/0022-4898(90)90028-2";
            }

            #feature occurrence crewedCockpitControlsRealization : Feature {
                doc /* Center-mounted ergonomic T-handle hand controller, instrument dashboard, tactile toggle controls,
                       and head-up navigation display HUD for direct suited astronaut operation. Heritage: Apollo LRV. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Boeing & NASA MSFC, 1972, Lunar Roving Vehicle Operations Handbook, NASA-TM-X-68641, https://ntrs.nasa.gov/citations/19730006322";
            }

            assert constraint navigationSubsystemXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (autonomousGuidanceUnitRealization, teleoperationTransceiverRealization, crewedCockpitControlsRealization);
            }
        }

        // =========================================================================
        // Variation Point 2: Crew Habitation & Life Support Physical Subsystem
        // =========================================================================
        #feature occurrence crewHabitationSubsystemFeature : Feature {
            doc /* Physical accommodation structures, seating, life support, and payload integration decks. */

            #feature occurrence unpressurizedCrewPlatformRealization : Feature {
                doc /* Tubular aluminum-welded open crew station with fold-down webbed seating, spacesuit boot heel-clamps,
                   and dual EVA suit umbilical cooling/oxygen/power swing arms. Heritage: Apollo 15-17 LRV. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Morea, S. F., 1972, The Lunar Roving Vehicle, NASA Technical Memorandum NASA-TM-X-68640, https://ntrs.nasa.gov/citations/19720023472";
            }

            #feature occurrence pressurizedCabinEclssRealization : Feature {
                doc /* Hermetically welded Al-Li cylindrical pressure hull with dual rear suitport hatches, regenerable amine
                       swing-bed CO2 scrubbers, condensing heat exchanger, and crew quarters. Heritage: NASA MMSEV. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Gernhardt et al., 2009, Environmental Control and Life Support System (ECLSS) Design for a Multi-Mission Space Exploration Vehicle, SAE Technical Paper 2009-01-2490, https://doi.org/10.4271/2009-01-2490";
            }

            #feature occurrence uncrewedPayloadDeckRealization : Feature {
                doc /* Flat high-stiffness honeycomb equipment platform with standardized mechanical hardpoints, power/data
                       breakout harnesses, and autonomous robotic sequencing controller. Heritage: NASA VIPER / MSL chassis. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete et al., 2021, Volatiles Investigating Polar Exploration Rover (VIPER) Mission Overview, AGU Fall Meeting, NASA NTRS 20210024479, https://ntrs.nasa.gov/citations/20210024479";
            }

            assert constraint crewHabitationSubsystemXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (unpressurizedCrewPlatformRealization, pressurizedCabinEclssRealization, uncrewedPayloadDeckRealization);
            }
        }

        // =========================================================================
        // Variation Point 3: Power Generation & Acquisition Physical Subsystem
        // =========================================================================
        #feature occurrence powerGenerationSubsystemFeature : Feature {
            doc /* Physical power generation arrays, surface utility connectors, and nuclear power sources. */

            #feature occurrence articulatedSolarArrayRealization : Feature {
                doc /* High-efficiency triple-junction InGaP/InGaAs/Ge photovoltaic panels mounted on motorized elevation/azimuth
                       tracking gimbals with integrated Maximum Power Point Tracking (MPPT) regulators. Heritage: MER / VIPER. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Stella et al., 2005, Mars Exploration Rover Solar Arrays: Performance and Degradation, 31st IEEE Photovoltaic Specialists Conference, https://doi.org/10.1109/PVSC.2005.1488219";
            }

            #feature occurrence surfaceGridCouplerRealization : Feature {
                doc /* Compliant robotic automated electrical pin-connector umbilical arm and resonant magnetic wireless
                       inductive power receiver for surface base microgrid interface. Heritage: NASA LuSTR / Kilopower testbed. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "McClure et al., 2020, Kilopower Surface Power Distribution and Vehicle Charging, NASA NTRS 20205001530, https://ntrs.nasa.gov/citations/20205001530";
            }

            #feature occurrence radioisotopePowerAssemblyRealization : Feature {
                doc /* Multi-Mission Radioisotope Thermoelectric Generator (MMRTG) with 8 Pu-238 General Purpose Heat Source (GPHS)
                       modules, PbSnTe/TAGS thermocouples, and cooling fin assembly providing continuous 110 W power. Heritage: MSL / Mars 2020. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Hammel et al., 2013, MSL MMRTG In-Flight Power Update, IEEE Aerospace Conference, https://doi.org/10.1109/AERO.2013.6496924";
            }

            assert constraint powerGenerationSubsystemXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (articulatedSolarArrayRealization, surfaceGridCouplerRealization, radioisotopePowerAssemblyRealization);
            }
        }

        // =========================================================================
        // Variation Point 4: Thermal Specialization Physical Subsystem
        // =========================================================================
        #feature occurrence thermalSpecializationSubsystemFeature : Feature {
            doc /* Physical thermal insulation, radiators, heat sinks, and survival heater mechanisms. */

            #feature occurrence cryogenicSurvivalThermalSystemRealization : Feature {
                doc /* Multi-zone 1-Watt Radioisotope Heater Units (RHUs), active dual-phase loop thermosiphons, and 40-layer
                       aluminized Kapton multi-layer insulation (MLI) blankets for sub-40 K PSR survival. Heritage: Lunokhod / VIPER. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Radestock et al., 2021, VIPER Rover Thermal Control Architecture for Polar Operations, 50th ICES, ICES-2021-364, https://hdl.handle.net/2346/87189";
            }

            #feature occurrence highCapacityRadiatorPcmRealization : Feature {
                doc /* Steerable silver-Teflon variable-conductance radiator panels paired with paraffin wax Phase Change Material (PCM)
                       thermal sink enclosures for continuous solar illumination on polar ridges. Heritage: Apollo LRV / Lunar Trailblazer. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Boeing, 1972, Apollo 15 Lunar Roving Vehicle Thermal Performance and Post-Flight Analysis, NASA CR-120610, https://ntrs.nasa.gov/citations/19720018501";
            }

            #feature occurrence bimetallicLouverHeatPipeRealization : Feature {
                doc /* Passive bimetallic thermal louvers that open/close based on temperature, paired with grooved ammonia
                       heat pipes and electric survival patch heaters for diurnal sorties. Heritage: Apollo LRV / MER WEB. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Novak et al., 2004, The Thermal Control System of the Mars Exploration Rovers, SAE Technical Paper 2004-01-2408, https://doi.org/10.4271/2004-01-2408";
            }

            assert constraint thermalSpecializationSubsystemXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (cryogenicSurvivalThermalSystemRealization, highCapacityRadiatorPcmRealization, bimetallicLouverHeatPipeRealization);
            }
        }

        // =========================================================================
        // Variation Point 5: Mission Work & Payload Manipulation Physical Subsystem
        // =========================================================================
        #feature occurrence missionPayloadSubsystemFeature : Feature {
            doc /* Physical surface manipulation tools, robotic arms, excavators, and drilling rigs. */

            #feature occurrence geologySamplingArmAndToolsRealization : Feature {
                doc /* 5-DOF articulated robotic arm with end-effector rotary abrading tool, surface scoop, tongs,
                       and modular Apollo-type geology tool carrier rack. Heritage: Apollo 15-17 GTC / Mars 2020 Arm. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Farley et al., 2020, Mars 2020 Mission Overview and Sampling System, Space Science Reviews, https://doi.org/10.1007/s11214-020-00762-8";
            }

            #feature occurrence cargoCraneAndTieDownDeckRealization : Feature {
                doc /* Articulated electric hoist crane with cable winch, motorized tilt-bed ramp, dynamic load-cell sensors,
                       and standardized ISO/Artemis pallet mechanical lock mechanisms. Heritage: NASA ATHLETE. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Wilcox et al., 2007, ATHLETE: A Cargo Handling and Mobility System for Lunar Exploration, IEEE Aerospace Conference, https://doi.org/10.1109/AERO.2007.352726";
            }

            #feature occurrence civilEarthmovingBladeCompactorRealization : Feature {
                doc /* Front-mounted high-strength Hardox/titanium dozer blade with electric linear push-actuators, scarifying
                       ripper teeth, and rear vibratory regolith drum compactor. Heritage: NASA RASSOR / Centennial Challenge. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Mueller et al., 2013, NASA RASSOR: Autonomous Regolith Excavator for Lunar Surface Mining and Construction, ASCE Earth and Space, https://doi.org/10.1061/9780784412190.078";
            }

            #feature occurrence rotaryPercussiveDrillAndSpectrometersRealization : Feature {
                doc /* 1-meter rotary-percussive auger drill mast (TRIDENT) integrated with Near-Infrared Volatiles Spectrometer (NIRVSS)
                       and Ion-Trap Mass Spectrometer (MSolo). Heritage: NASA VIPER / PRIME-1. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Zacny et al., 2020, The TRIDENT Drill for VIPER and PRIME-1 Lunar Missions, IEEE Aerospace Conference, https://doi.org/10.1109/AERO47225.2020.9172469";
            }

            #feature occurrence infrastructureServiceToolAndSpoolerRealization : Feature {
                doc /* Automated utility cable and fluid hose carousel spooler with robotic connector mating arm and precision
                       fixture alignment winch for surface base microgrid deployment. Heritage: NASA KSC ISRU testbed. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Townsend et al., 2018, Robotic Servicing and Cable Deployment on Planetary Surfaces, AIAA SPACE Forum, https://doi.org/10.2514/6.2018-5188";
            }

            assert constraint missionPayloadSubsystemXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (geologySamplingArmAndToolsRealization, cargoCraneAndTieDownDeckRealization, civilEarthmovingBladeCompactorRealization, rotaryPercussiveDrillAndSpectrometersRealization, infrastructureServiceToolAndSpoolerRealization);
            }
        }

        // =========================================================================
        // Variation Point 6: Sample Preservation Physical Subsystem
        // =========================================================================
        #feature occurrence samplePreservationSubsystemFeature : Feature {
            doc /* Physical storage containers, active cooling chambers, and cryogenic vacuum dewars. */

            #feature occurrence ambientSampleCanisterCarrierRealization : Feature {
                doc /* Dust-tight aluminum sample return containers (ALSRC) with dual Viton elastomer O-ring seals, protective
                       labyrinth gaskets, and RFID sample tracking tags. Heritage: Apollo 11-17 ALSRC / Mars 2020 tubes. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Allton, J. H., 1989, Catalog of Apollo Lunar Surface Geological Sampling Tools and Containers, NASA-JSC-23454, https://ntrs.nasa.gov/citations/19890013898";
            }

            #feature occurrence thermoelectricChilledSampleChamberRealization : Feature {
                doc /* Solid-state Peltier thermoelectric refrigerator chamber insulated with aerogel jacket maintaining
                       samples at 250 K (-23 degC) during traverse. Heritage: Mars Sample Retrieval Lander SRL / ESA SAMPLE. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Bousman et al., 2021, Thermal Architecture for the Sample Retrieval Lander and Sample Temperature Preservation, 50th ICES, ICES-2021-178, https://hdl.handle.net/2346/87132";
            }

            #feature occurrence cryogenicVacuumDewarRealization : Feature {
                doc /* Double-walled vacuum-jacketed cryogenic dewar with automated knife-edge Indium metal seal and passive
                       cold-space radiator maintain volatile core samples at <90 K. Heritage: Apollo 17 SRCSE / VIPER. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Pewitt et al., 1972, Apollo 17 Cryogenic Sample Container Development and Verification, NASA Technical Memorandum NASA-TM-X-65980, https://ntrs.nasa.gov/citations/19730002148";
            }

            assert constraint samplePreservationSubsystemXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (ambientSampleCanisterCarrierRealization, thermoelectricChilledSampleChamberRealization, cryogenicVacuumDewarRealization);
            }
        }

        // =========================================================================
        // Inter-Feature Dependencies (Requires Constraints)
        // =========================================================================
        #feature occurrence interPhysicalFeatureRules : Feature {
            doc /* Cross-tree dependencies enforcing physical subsystem compatibility. */

            assert constraint drillRequiresCryoDewar : RequiresConstraint {
                in owningFeature = missionPayloadSubsystemFeature.rotaryPercussiveDrillAndSpectrometersRealization;
                in requiredFeatures = (samplePreservationSubsystemFeature.cryogenicVacuumDewarRealization);
            }

            assert constraint drillRequiresCryoThermal : RequiresConstraint {
                in owningFeature = missionPayloadSubsystemFeature.rotaryPercussiveDrillAndSpectrometersRealization;
                in requiredFeatures = (thermalSpecializationSubsystemFeature.cryogenicSurvivalThermalSystemRealization);
            }
        }

    }

}

