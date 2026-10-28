package PhysicalFeatureModel {
    doc
    /*
     * Physical Feature Model for the Surface Mobility Family Architecture.
     * 
     * Establishes the product line physical variability model using PLEML.
     * Captures alternative morphological and physical realization structures
     * that implement the functional architecture across the surface mobility family.
     */
    private import PLEML::*;

    #featureTree occurrence surfaceMobilityPhysicalFeatureTree : FeatureTree {

        // =========================================================================
        // 1. Locomotion & Chassis Physical Subsystem Feature Group (XOR)
        // =========================================================================

        #feature occurrence locomotionPhysicalFeature : Feature {
            doc /* Physical chassis and suspension mechanisms providing planetary surface locomotion. */

            #feature occurrence wheeledRockerBogieFeature : Feature {
                doc /* Passive kinematic rocker-bogie articulated mechanism with compliant mesh wheels for extreme obstacle negotiation. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence multiAxleActiveSuspensionFeature : Feature {
                doc /* Multi-axle active hydro-pneumatic suspension with independent wheel steer-by-wire and drive-by-wire units. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence continuousTrackDriveFeature : Feature {
                doc /* Continuous high-traction crawler track assembly optimized for high drawbar pull and heavy civil earthmoving. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint locomotionPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (wheeledRockerBogieFeature, multiAxleActiveSuspensionFeature, continuousTrackDriveFeature);
            }
        }

        // =========================================================================
        // 2. Navigation & Guidance Sensing / Piloting Interface Feature Group (XOR)
        // =========================================================================

        #feature occurrence navigationGuidancePhysicalFeature : Feature {
            doc /* Physical perception sensors, guidance avionics, and pilot interaction interfaces. */

            #feature occurrence autonomousPerceptionSensorFeature : Feature {
                doc /* Multi-modal autonomous sensor head comprising stereo navigation cameras, solid-state flash LiDAR, and vision processors. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence teleoperationAvionicsFeature : Feature {
                doc /* Pan-tilt high-definition cameras, low-latency telecommand transceivers, and supervisory watchdog units. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence crewCockpitConsoleFeature : Feature {
                doc /* Dual 3-axis astronaut hand controllers, ruggedized cockpit instrument displays, and manual emergency brakes. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint navigationGuidancePhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (autonomousPerceptionSensorFeature, teleoperationAvionicsFeature, crewCockpitConsoleFeature);
            }
        }

        // =========================================================================
        // 3. Primary Power Generation & Harvesting Source Feature Group (XOR)
        // =========================================================================

        #feature occurrence powerGenerationPhysicalFeature : Feature {
            doc /* Physical energy generation and replenishment hardware sources. */

            #feature occurrence articulatingSolarArrayFeature : Feature {
                doc /* Deployable multi-junction photovoltaic solar array wings with dual-axis sun-tracking gimbals. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence radioisotopeThermoelectricGeneratorFeature : Feature {
                doc /* Next-generation radioisotope thermoelectric generator (RTG) or dynamic radioisotope power system (RPS). */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence surfaceGridRechargeUmbilicalFeature : Feature {
                doc /* Automated conductive high-current recharge umbilical interface and inductive wireless receiver pad. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint powerGenerationPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (articulatingSolarArrayFeature, radioisotopeThermoelectricGeneratorFeature, surfaceGridRechargeUmbilicalFeature);
            }
        }

        // =========================================================================
        // 4. Thermal Control & Preservation Subsystem Feature Group (XOR)
        // =========================================================================

        #feature occurrence thermalPhysicalFeature : Feature {
            doc /* Physical thermal control, cryogenic refrigeration, and extreme environment survivability hardware. */

            #feature occurrence passiveLoopThermalRadiatorFeature : Feature {
                doc /* Pumped single-phase fluid cold plates, MLI insulation blankets, and body-mounted passive thermal radiators. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence cryogenicStirlingDewarFeature : Feature {
                doc /* Active Stirling / pulse-tube cryocooler loop coupled to multi-layer vacuum-insulated dewar for sub-40K volatile sample containment. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence radioisotopeHeaterLoopFeature : Feature {
                doc /* Embedded Radioisotope Heater Units (RHUs) with pumped thermal conduits and actuator joint heaters for deep PSR survival. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence steerableRadiatorPCMFeature : Feature {
                doc /* Dual-axis steerable space-facing radiators and paraffin phase-change material (PCM) heat capacitor heat exchangers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint thermalPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (passiveLoopThermalRadiatorFeature, cryogenicStirlingDewarFeature, radioisotopeHeaterLoopFeature, steerableRadiatorPCMFeature);
            }
        }

        // =========================================================================
        // 5. Crew Accommodations & Habitation Structure Feature Group (XOR)
        // =========================================================================

        #feature occurrence crewAccommodationsPhysicalFeature : Feature {
            doc /* Physical crew cabin, seating, suited restraints, or uncrewed payload mounting deck. */

            #feature occurrence uncrewedDeckStructureFeature : Feature {
                doc /* Lightweight structural equipment deck with modular payload hardpoints and zero human life support provision. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence openSuitedCockpitStationFeature : Feature {
                doc /* Open cockpit with suited astronaut seating, four-point harness restraints, and spacesuit PLSS umbilical utility ports. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            #feature occurrence pressurizedMonocoqueCabinFeature : Feature {
                doc /* Hermetic metallic/composite pressure vessel, dual-suitport airlock with scavenging compressors, and closed-loop ECLSS racks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
            }

            assert constraint crewAccommodationsPhysicalXOR : XORConstraint {
                in owningFeature = that;
                in excluded = (uncrewedDeckStructureFeature, openSuitedCockpitStationFeature, pressurizedMonocoqueCabinFeature);
            }
        }

        // =========================================================================
        // 6. Mission Payload Tooling & Manipulator Equipment Feature Group
        // =========================================================================

        #feature occurrence missionPayloadPhysicalFeature : Feature {
            doc /* Specialized operational tool, instrument, and cargo manipulation hardware. */

            // Science Exploration Sub-tree
            #feature occurrence scienceExplorationPhysicalFeature : Feature {
                #feature occurrence roboticArmAndDrillRigFeature : Feature {
                    doc /* Multi-axis robotic manipulator arm, rotary-percussive core drill, and spectrometer sensor head. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence evaSampleToolCarrierFeature : Feature {
                    doc /* Exterior quick-release mounting racks for astronaut geology hand tools, core sample tubes, and barcoded transfer canisters. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence intravehicularAnalyticalGloveboxFeature : Feature {
                    doc /* Pressurized nitrogen-purged science glovebox workstation with petrographic microscope and spectrometers. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }
            }

            // Logistics & Cargo Sub-tree
            #feature occurrence logisticsCargoPhysicalFeature : Feature {
                #feature occurrence articulatedCargoCraneFeature : Feature {
                    doc /* Articulated hydraulic/electric hoisting crane arm with winch hoist and kinematic payload spreader. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence automatedCargoLockingBedFeature : Feature {
                    doc /* Modular payload bed with motorized twist-locks, automated clamping latches, and integrated axle scale load cells. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence roboticUmbilicalMatingArmFeature : Feature {
                    doc /* Vision-guided compliant robotic end-effector arm with fluid quick-disconnect and high-voltage couplers. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }
            }

            // Civil Construction Sub-tree
            #feature occurrence civilConstructionPhysicalFeature : Feature {
                #feature occurrence excavatorBladeAndHaulBedFeature : Feature {
                    doc /* Multi-axis heavy dozer blade, rear scarifier ripper tines, and high-capacity hydraulic tilt haul bed. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence gradingBladeAndCompactorRollerFeature : Feature {
                    doc /* Laser-guided multi-axis grading scraper and eccentric vibratory compaction roller drum. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }

                #feature occurrence bermStackerAndMicrowaveSintererFeature : Feature {
                    doc /* Layered regolith conveyor stacker arm and microwave thermal sintering horn for blast deflection berm construction. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                }
            }
        }
    }
}
