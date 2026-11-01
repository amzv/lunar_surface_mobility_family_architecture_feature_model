package FunctionalFeatureModel {
    private import PLEML::*;

    doc /* Functional Feature Tree for the Surface Mobility Vehicle Family Architecture.
           Establishes the functional commonality and variability across all family variants,
           spanning crewed exploration, heavy cargo logistics, civil surface construction,
           and robotic science prospecting. */

    #featureTree occurrence functionalFeatureTree : FeatureTree {

        // =========================================================================
        // Core Functional Capabilities (Mandatory across all family vehicles)
        // =========================================================================
        #feature occurrence coreMobilityLocomotionFeature : Feature {
            doc /* Foundational mobility: tractive torque generation, wheel/track drive, 
                   chassis articulation, and mechanical/regenerative braking. */
        }

        #feature occurrence corePowerManagementFeature : Feature {
            doc /* Foundational electrical power: energy storage, voltage conditioning, 
                   multi-bus distribution, and operating power mode regulation. */
        }

        #feature occurrence coreThermalRegulationFeature : Feature {
            doc /* Foundational thermal control: internal conductive/fluid heat transport, 
                   temperature monitoring, and passive insulation barriers. */
        }

        #feature occurrence coreVehicleStateEstimationFeature : Feature {
            doc /* Foundational navigation sensing: multi-sensor odometry fusion, 
                   inertial state estimation, and terrain hazard evaluation. */
        }

        #feature occurrence coreCommunicationsFeature : Feature {
            doc /* Foundational command and data handling: uplink command dispatch, 
                   health telemetry buffering, and proximity communications. */
        }

        #feature occurrence coreEnvironmentalProtectionFeature : Feature {
            doc /* Foundational protection: structural load reaction, abrasive regolith 
                   dust sealing, and micrometeorite shielding. */
        }

        #feature occurrence coreFaultManagementFeature : Feature {
            doc /* Foundational safety & FDIR: subsystem threshold monitoring, 
                   fault isolation, and autonomous safe-mode hold transition. */
        }

        // =========================================================================
        // Variation Point 1: Navigation & Guidance Mode
        // =========================================================================
        #feature occurrence navigationModeFeature : Feature {
            doc /* Primary control and guidance mechanism governing vehicle trajectory. */

            #feature occurrence autonomousNavigationFeature : Feature {
                doc /* Autonomous 3D hazard mapping, terrain traversability scoring, 
                       and local obstacle-avoidance path planning. */
            }

            #feature occurrence teleoperatedNavigationFeature : Feature {
                doc /* Earth-based or lunar base remote teleoperation with forward video 
                       streaming and latency-compensated waypoint control. */
            }

            #feature occurrence crewedManualPilotingFeature : Feature {
                doc /* Direct astronaut piloting via cockpit hand-controllers, instrument 
                       dashboards, and line-of-sight visual feedback. */
            }

            assert constraint navigationModeXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (autonomousNavigationFeature, teleoperatedNavigationFeature, crewedManualPilotingFeature);
            }
        }

        // =========================================================================
        // Variation Point 2: Crew Habitation & Life Support Mode
        // =========================================================================
        #feature occurrence crewHabitationModeFeature : Feature {
            doc /* Life support, cabin pressure, and crew accommodation level. */

            #feature occurrence unpressurizedCrewSortieFeature : Feature {
                doc /* Open-cockpit crew seating, spacesuit foot restraints, suit umbilical 
                       cooling/power support, and walk-back safety limit monitoring. */
            }

            #feature occurrence pressurizedCabinHabitationFeature : Feature {
                doc /* Pressurized shirt-sleeve habitat with closed-loop ECLSS, CO2 scrubbing, 
                       potable water recycling, hygiene/waste management, and suitports. */
            }

            #feature occurrence uncrewedAutonomousFeature : Feature {
                doc /* Fully robotic platform operation devoid of human life support systems, 
                       tailored for uncrewed science, logistics, or civil engineering. */
            }

            assert constraint crewHabitationXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (unpressurizedCrewSortieFeature, pressurizedCabinHabitationFeature, uncrewedAutonomousFeature);
            }
        }

        // =========================================================================
        // Variation Point 3: Power Generation & Sourcing
        // =========================================================================
        #feature occurrence powerGenerationModeFeature : Feature {
            doc /* Primary energy conversion and external energy intake method. */

            #feature occurrence solarPhotovoltaicGenerationFeature : Feature {
                doc /* Articulated solar arrays with sun-tracking algorithms optimized 
                       for circum-polar and light-chasing traverses. */
            }

            #feature occurrence surfaceInfrastructureGridFeature : Feature {
                doc /* Conductive umbilical or inductive wireless interface receiving power 
                       from base camp or cargo lander fission/solar surface grids. */
            }

            #feature occurrence radioisotopeEndurancePowerFeature : Feature {
                doc /* Radioisotope thermoelectric or Stirling power generation delivering 
                       uninterrupted base electrical power in PSR cold traps and lunar night. */
            }

            assert constraint powerGenerationXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (solarPhotovoltaicGenerationFeature, surfaceInfrastructureGridFeature, radioisotopeEndurancePowerFeature);
            }
        }

        // =========================================================================
        // Variation Point 4: Thermal Specialization Mode
        // =========================================================================
        #feature occurrence thermalSpecializationModeFeature : Feature {
            doc /* Specialized thermal control architecture for extreme environments. */

            #feature occurrence extremeCryogenicHeatingFeature : Feature {
                doc /* Active survival heating loops, radioisotope heater units (RHUs), 
                       and cryogenic thermal switches for sub-40 K permanently shadowed regions. */
            }

            #feature occurrence continuousSolarRejectionFeature : Feature {
                doc /* High-capacity radiator loops, thermal louvers, and phase change material (PCM) 
                       heat sinks engineered for continuous high-flux solar exposure. */
            }

            #feature occurrence balancedSortieThermalFeature : Feature {
                doc /* Balanced radiative heat rejection and electrical survival heaters 
                       dimensioned for localized diurnal surface sorties. */
            }

            assert constraint thermalSpecializationXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (extremeCryogenicHeatingFeature, continuousSolarRejectionFeature, balancedSortieThermalFeature);
            }
        }

        // =========================================================================
        // Variation Point 5: Mission Work & Payload Manipulation
        // =========================================================================
        #feature occurrence missionWorkPayloadFeature : Feature {
            doc /* Primary mission work tools and physical surface manipulation capabilities. */

            #feature occurrence fieldGeologySamplingFeature : Feature {
                doc /* Astronaut field geology tools, surface scoops, sample tongs, rock hammers, 
                       and shallow core drilling tubes. */
            }

            #feature occurrence heavyCargoHandlingFeature : Feature {
                doc /* High-payload cargo bed, pallet tie-down locks, center-of-mass sensors, 
                       and articulated unloading crane / tilt-bed mechanisms. */
            }

            #feature occurrence terrainModificationCivilFeature : Feature {
                doc /* Earthmoving blade, regolith excavation bucket, soil compactor, and grading 
                       rippers for landing pads, protective berms, and road stabilization. */
            }

            #feature occurrence deepVolatilesProspectingFeature : Feature {
                doc /* 1-meter rotary-percussive cryogenic drill, volatile cuttings containment, 
                       neutron spectrometer, and mass spectrometer suite. */
            }

            #feature occurrence infrastructureDeploymentFeature : Feature {
                doc /* Utility cable reel, pipe spooler, tool rack, and alignment winches 
                       for establishing surface base infrastructure and pilot ISRU plants. */
            }

            assert constraint missionWorkPayloadXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (fieldGeologySamplingFeature, heavyCargoHandlingFeature, terrainModificationCivilFeature, deepVolatilesProspectingFeature, infrastructureDeploymentFeature);
            }
        }

        // =========================================================================
        // Variation Point 6: Sample Preservation & Containment
        // =========================================================================
        #feature occurrence samplePreservationModeFeature : Feature {
            doc /* Preservation conditioning for collected scientific regolith and rock samples. */

            #feature occurrence unconditionedSampleStowageFeature : Feature {
                doc /* Ambient-temperature, dust-sealed dry sample bags and storage canisters. */
            }

            #feature occurrence refrigeratedSamplePreservationFeature : Feature {
                doc /* Actively chilled sample chambers (down to 250 K) preserving thermal-sensitive 
                       mineral structures and hydrate chemistry. */
            }

            #feature occurrence cryogenicVolatileContainmentFeature : Feature {
                doc /* Hermetically sealed, vacuum-insulated cryo-dewar containers (sub-90 K) 
                       preventing volatile sublimation of water ice, CO2, and organics. */
            }

            assert constraint samplePreservationXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (unconditionedSampleStowageFeature, refrigeratedSamplePreservationFeature, cryogenicVolatileContainmentFeature);
            }
        }

        // =========================================================================
        // Inter-Feature Dependencies (Requires Constraints)
        // =========================================================================
        #feature occurrence interFeatureRules : Feature {
            doc /* Cross-tree dependencies enforcing physical and mission consistency. */

            assert constraint deepDrillRequiresCryoPreservation : RequiresConstraint {
                in owningFeature = missionWorkPayloadFeature.deepVolatilesProspectingFeature;
                in requiredFeatures = (samplePreservationModeFeature.cryogenicVolatileContainmentFeature);
            }

            assert constraint deepDrillRequiresCryoThermal : RequiresConstraint {
                in owningFeature = missionWorkPayloadFeature.deepVolatilesProspectingFeature;
                in requiredFeatures = (thermalSpecializationModeFeature.extremeCryogenicHeatingFeature);
            }
        }

    }

}

