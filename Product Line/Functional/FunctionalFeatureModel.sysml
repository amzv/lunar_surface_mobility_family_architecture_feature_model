package FunctionalFeatureModel {
    doc
    /*
     * Functional Feature Model for the Surface Mobility Family Architecture.
     * 
     * Establishes the product line functional variability model using PLEML.
     * Categorizes common core functions and variable functional capabilities across
     * unpressurized crewed sorties, pressurized multi-day expeditions, uncrewed
     * autonomous logistics transport, civil construction, and precursor robotic prospecting.
     */
    private import PLEML::*;

    #featureTree occurrence surfaceMobilityFunctionalFeatureTree : FeatureTree {

        // =========================================================================
        // 1. Mandatory Common Core Features (Present in All Family Variants)
        // =========================================================================

        #feature occurrence coreMobilityPlatformFeature : Feature {
            doc /* Foundational platform capabilities common to all surface mobility assets. */

            #feature occurrence coreLocomotionControlFeature : Feature {
                doc /* Drive torque generation, multi-wheel steering, regenerative/mechanical braking, and slip mitigation. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }

            #feature occurrence corePowerManagementFeature : Feature {
                doc /* Power bus regulation, electrical energy storage, distribution, and circuit fault isolation. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }

            #feature occurrence coreThermalManagementFeature : Feature {
                doc /* Basal thermal management, fluid loops, electronic heat rejection, and survival heating. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }

            #feature occurrence coreHealthAndFDIRFeature : Feature {
                doc /* Fault Detection, Isolation, and Recovery (FDIR), continuous telemetry monitoring, and safe-mode fail-operational states. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }

            #feature occurrence coreLocalSensingFeature : Feature {
                doc /* Local perception, stereo obstacle detection, proximity ranging, and IMU inertial odometry. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }

            #feature occurrence coreDustMitigationFeature : Feature {
                doc /* Bearing/joint hermetic sealing, electrostatic repelling, and optical sensor dust clearing. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }

            #feature occurrence coreCommunicationsFeature : Feature {
                doc /* Proximity RF communication with crew EVA suits, landers, surface assets, and orbital relay / Direct-to-Earth. */
                attribute :>> bindingTime = LifeCycleKind::Development;
            }
        }

        // =========================================================================
        // 2. Navigation & Piloting Control Feature Group (Variability: XOR)
        // =========================================================================

        #feature occurrence navigationControlFeature : Feature {
            doc /* Control authority and guidance execution modes for vehicle transit. */

            #feature occurrence autonomousNavigationFeature : Feature {
                doc /* Autonomous waypoint navigation, real-time hazard avoidance, and path generation without human-in-the-loop. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence teleoperatedNavigationFeature : Feature {
                doc /* Remote ground or orbital teleoperation with latency compensation and supervisory human waypoint control. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence manualCrewPilotedFeature : Feature {
                doc /* Direct astronaut manual steering and throttle control via onboard cockpit displays and hand-controllers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint navigationControlXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (autonomousNavigationFeature, teleoperatedNavigationFeature, manualCrewPilotedFeature);
            }
        }

        // =========================================================================
        // 3. Crew Accommodations & Life Support Feature Group (Variability: XOR)
        // =========================================================================

        #feature occurrence crewAccommodationsFeature : Feature {
            doc /* Vehicle crew support, human interfaces, and environmental control capabilities. */

            #feature occurrence uncrewedAutonomousFeature : Feature {
                doc /* Robotic or uncrewed configuration without human seating or life support systems. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence unpressurizedCrewFeature : Feature {
                doc /* Open cockpit seating, foot restraints, spacesuit umbilicals, and rover-mounted displays for suited astronauts. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence pressurizedHabitationECLSSFeature : Feature {
                doc /* Shirt-sleeve pressurized cabin, closed-loop ECLSS (O2, CO2 scrubbing, water, waste), galley, bunks, and EVA airlock/suitports. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint crewAccommodationsXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (uncrewedAutonomousFeature, unpressurizedCrewFeature, pressurizedHabitationECLSSFeature);
            }
        }

        // =========================================================================
        // 4. Primary Power Generation & Harvesting Feature Group (Variability: XOR)
        // =========================================================================

        #feature occurrence powerGenerationFeature : Feature {
            doc /* Primary energy source and energy harvesting architecture for prolonged planetary operations. */

            #feature occurrence solarArrayGenerationFeature : Feature {
                doc /* Articulating tracking photovoltaic arrays for sunlit surfaces and circum-polar light-chasing trajectories. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence nuclearRTGGenerationFeature : Feature {
                doc /* Radioisotope Thermoelectric Generator (RTG) or fission power interface for continuous power in darkness or deep PSRs. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence surfaceGridRechargeFeature : Feature {
                doc /* High-capacity umbilical or wireless induction interface to recharge from base/lander microgrids during sorties. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint powerGenerationXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (solarArrayGenerationFeature, nuclearRTGGenerationFeature, surfaceGridRechargeFeature);
            }
        }

        // =========================================================================
        // 5. Thermal Extremes & Environmental Resilience Feature Group (Variability: XOR)
        // =========================================================================

        #feature occurrence thermalRegimeFeature : Feature {
            doc /* Specialized thermal control adaptations for specific lunar surface environments and sample states. */

            #feature occurrence standardThermalFeature : Feature {
                doc /* Standard diurnal thermal control for temperate South Pole sunlit plateaus and base camp corridors. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence cryogenicColdTrapPreservationFeature : Feature {
                doc /* Active Stirling/cryocooler refrigeration and vacuum dewars for storing cryogenic volatile samples (<40 K). */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence deepPSRHeatingFeature : Feature {
                doc /* Radioisotope Heater Units (RHUs) and active loop heating for surviving multi-day cold trap immersion. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence continuousHighHeatRejectionFeature : Feature {
                doc /* High-capacity steerable radiators and phase-change thermal capacitors for continuous illuminated traverse. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint thermalRegimeXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (standardThermalFeature, cryogenicColdTrapPreservationFeature, deepPSRHeatingFeature, continuousHighHeatRejectionFeature);
            }
        }

        // =========================================================================
        // 6. Mission Task & Payload Execution Feature Group
        // =========================================================================

        #feature occurrence missionPayloadFeature : Feature {
            doc /* Specialized operational tool, instrument, and cargo manipulation capabilities. */

            // Science Exploration Sub-tree
            #feature occurrence scienceExplorationPayloadFeature : Feature {
                #feature occurrence roboticDrillAndSpectrometryFeature : Feature {
                    doc /* Multi-meter subsurface percussive drilling, robotic arm articulation, and in-situ spectrometry suite. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence manualEVASamplingToolsFeature : Feature {
                    doc /* Racks and carriers for astronaut hand tools, core tubes, sample bags, and field monitoring instruments. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence onboardLaboratoryProcessingFeature : Feature {
                    doc /* Pressurized analytical glovebox, mineralogical microscope, triage station, and hermetic sample packaging. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }
            }

            // Logistics & Cargo Sub-tree
            #feature occurrence logisticsCargoPayloadFeature : Feature {
                #feature occurrence cargoHoistingAndOffloadingFeature : Feature {
                    doc /* Mechanical crane, hoist winch, ramp deployment, or tilt-bed for transferring modular cargo to/from landers. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence cargoRestraintAndSecuringFeature : Feature {
                    doc /* Automated locking latches, tie-down tensioners, and center-of-mass balance verification for surface transit. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence infrastructureUmbilicalFeature : Feature {
                    doc /* Autonomous electrical power and fluid umbilical alignment, connection, and health verification. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }
            }

            // Civil Construction Sub-tree
            #feature occurrence civilConstructionPayloadFeature : Feature {
                #feature occurrence regolithExcavationAndHaulingFeature : Feature {
                    doc /* High-torque blade/bucket articulation, regolith ripping, scraping, and high-capacity bed hauling. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence surfaceGradingAndCompactingFeature : Feature {
                    doc /* Vibratory compaction, high-precision laser-guided grade leveling for landing pads, berms, and roadways. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence bermBuildingAndStabilizingFeature : Feature {
                    doc /* Protective ejecta berm stacking, civil placement, and optional microwave surface sintering. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }
            }
        }

        // =========================================================================
        // 7. Cross-Tree Architectural Dependency Constraints (Requires)
        // =========================================================================

        assert constraint onboardLabRequiresPressurizedHabitation : RequiresConstraint {
            doc /* Onboard analytical science laboratory requires a shirt-sleeve pressurized environment. */
            in owningFeature = missionPayloadFeature.scienceExplorationPayloadFeature.onboardLaboratoryProcessingFeature;
            in requiredFeatures = (crewAccommodationsFeature.pressurizedHabitationECLSSFeature);
        }

        assert constraint umbilicalRequiresCargoSecuring : RequiresConstraint {
            doc /* Connecting surface infrastructure umbilicals requires cargo retention and platform stability. */
            in owningFeature = missionPayloadFeature.logisticsCargoPayloadFeature.infrastructureUmbilicalFeature;
            in requiredFeatures = (missionPayloadFeature.logisticsCargoPayloadFeature.cargoRestraintAndSecuringFeature);
        }

        assert constraint bermBuildingRequiresExcavation : RequiresConstraint {
            doc /* Berm construction requires regolith excavation and hauling capability to supply bulk materials. */
            in owningFeature = missionPayloadFeature.civilConstructionPayloadFeature.bermBuildingAndStabilizingFeature;
            in requiredFeatures = (missionPayloadFeature.civilConstructionPayloadFeature.regolithExcavationAndHaulingFeature);
        }

    }

}
