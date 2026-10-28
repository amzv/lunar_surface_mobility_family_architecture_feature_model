package PhysicalFeatureModel {
    doc
    /*
     * Physical Feature Model for the Surface Mobility Family Architecture.
     * 
     * Establishes the product line physical variability model using PLEML.
     * Captures alternative morphological and physical realization structures
     * that implement the functional architecture across the surface mobility family.
     * Includes Correctness Evaluation Rubric metadata attributes (TRL evidence,
     * environmental applicability, and verified literature citations) for each physical feature.
     */
    private import PLEML::*;
    private import ScalarValues::*;

    #featureTree occurrence surfaceMobilityPhysicalFeatureTree : FeatureTree {

        // =========================================================================
        // 1. Locomotion & Chassis Physical Subsystem Feature Group (XOR)
        // =========================================================================

        #feature occurrence locomotionPhysicalFeature : Feature {
            doc /* Physical chassis and suspension mechanisms providing planetary surface locomotion. */

            #feature occurrence wheeledRockerBogieFeature : Feature {
                doc /* Passive kinematic rocker-bogie articulated mechanism with compliant mesh wheels for extreme obstacle negotiation. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Bickler, D. B. (1993). The new family of JPL planetary surface vehicles. Missions, Technologies, and Design of Planetary Mobile Vehicles, NASA NTRS ID: 19940018925, https://ntrs.nasa.gov/citations/19940018925";
            }

            #feature occurrence multiAxleActiveSuspensionFeature : Feature {
                doc /* Multi-axle active hydro-pneumatic suspension with independent wheel steer-by-wire and drive-by-wire units. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Bluethmann, B., et al. (2010). An active suspension system for lunar crew mobility. IEEE Aerospace Conference, https://doi.org/10.1109/AERO.2010.5446895";
            }

            #feature occurrence continuousTrackDriveFeature : Feature {
                doc /* Continuous high-traction crawler track assembly optimized for high drawbar pull and heavy civil earthmoving. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                attribute applicabilityGrade : ScalarValues::Integer = 2;
                attribute citationEvidence : ScalarValues::String = "Greer, L. C., et al. (2013). Cratos: The Evolution of a Robotic Vehicle. NASA/TM-2013-216491, NASA NTRS ID: 20130010983, https://ntrs.nasa.gov/citations/20130010983";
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
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Maki, J. N., et al. (2020). The Mars 2020 Engineering Cameras and Microphone on the Perseverance Rover. Space Science Reviews, 216(8), 137, https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7686239/";
            }

            #feature occurrence teleoperationAvionicsFeature : Feature {
                doc /* Pan-tilt high-definition cameras, low-latency telecommand transceivers, and supervisory watchdog units. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Soltoff, B. M. (1972). Apollo 15 and 16 ground-commanded television assembly. RCA Engineer, NASA NTRS ID: 19730034573, https://ntrs.nasa.gov/citations/19730034573";
            }

            #feature occurrence crewCockpitConsoleFeature : Feature {
                doc /* Dual 3-axis astronaut hand controllers, ruggedized cockpit instrument displays, and manual emergency brakes. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Litaker, H. L., et al. (2024). NASA's Ground Test Unit (GTU) Lunar Terrain Vehicle (LTV) Conceptual Hand Controllers Studies. IEEE Aerospace Conference, https://doi.org/10.1109/AERO58975.2024.10521054";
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
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Fong, T., et al. (2015). Development of the Resource Prospector Planetary Rover. NASA NTRS ID: 20190000455, https://ntrs.nasa.gov/citations/20190000455";
            }

            #feature occurrence radioisotopeThermoelectricGeneratorFeature : Feature {
                doc /* Next-generation radioisotope thermoelectric generator (RTG) or dynamic radioisotope power system (RPS). */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Fleurial, J.-P., et al. (2023). The Next Generation Radioisotope Thermoelectric Generator Project - Overview and Progress Status. NASA NTRS ID: 20230004342, https://ntrs.nasa.gov/citations/20230004342";
            }

            #feature occurrence surfaceGridRechargeUmbilicalFeature : Feature {
                doc /* Automated conductive high-current recharge umbilical interface and inductive wireless receiver pad. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Vazquez Ramos, G., & Yuan, J.-S. (2011). Wireless Power Transfer for Space Applications. NASA NTRS ID: 20110015860, https://ntrs.nasa.gov/citations/20110015860";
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
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Swanson, T. D., & Birur, G. C. (2003). NASA Thermal Control Technologies for Robotic Spacecraft. NASA NTRS ID: 20030031332, https://ntrs.nasa.gov/citations/20030031332";
            }

            #feature occurrence cryogenicStirlingDewarFeature : Feature {
                doc /* Active Stirling / pulse-tube cryocooler loop coupled to multi-layer vacuum-insulated dewar for sub-40K volatile sample containment. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA FROSTE Team (2025). FROSTE: Designing a Thermal Control System for Cryogenic Lunar Sample Return. NASA NTRS ID: 20250007120, https://ntrs.nasa.gov/citations/20250007120";
            }

            #feature occurrence radioisotopeHeaterLoopFeature : Feature {
                doc /* Embedded Radioisotope Heater Units (RHUs) with pumped thermal conduits and actuator joint heaters for deep PSR survival. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Wilson, S. D., et al. (2018). Radioisotope Heater Unit-Based Stirling Power Convertor Development at NASA Glenn Research Center. NASA/TM-2018-219704, NASA NTRS ID: 20180003522, https://ntrs.nasa.gov/citations/20180003522";
            }

            #feature occurrence steerableRadiatorPCMFeature : Feature {
                doc /* Dual-axis steerable space-facing radiators and paraffin phase-change material (PCM) heat capacitor heat exchangers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Humphries, W. R., & Griggs, E. I. (1977). A Design Handbook for Phase Change Thermal Control and Energy Storage Devices. NASA-TP-1074, NASA NTRS ID: 19780007491, https://ntrs.nasa.gov/citations/19780007491";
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
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Francis, P. L., et al. (2025). Design and Test of the VIPER Mobility Actuators. NASA NTRS ID: 20250000568, https://ntrs.nasa.gov/citations/20250000568";
            }

            #feature occurrence openSuitedCockpitStationFeature : Feature {
                doc /* Open cockpit with suited astronaut seating, four-point harness restraints, and spacesuit PLSS umbilical utility ports. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Manned Spacecraft Center (1971). Apollo 15 Mission Report. NASA-TM-X-68394, NASA NTRS ID: 19720021182, https://ntrs.nasa.gov/citations/19720021182";
            }

            #feature occurrence pressurizedMonocoqueCabinFeature : Feature {
                doc /* Hermetic metallic/composite pressure vessel, dual-suitport airlock with scavenging compressors, and closed-loop ECLSS racks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Howard, R. L., & Litaker, H. L. (2020). Habitability Lessons Learned from Field Testing of a Small Pressurized Rover. NASA NTRS ID: 20205007271, https://ntrs.nasa.gov/citations/20205007271";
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
                    attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                    attribute applicabilityGrade : ScalarValues::Integer = 4;
                    attribute citationEvidence : ScalarValues::String = "Boelter, S., et al. (2026). TRIDENT Drill Performance and Subsurface Fault and Anomaly Detection in Antarctic Environments. NASA NTRS ID: 20260007172, https://ntrs.nasa.gov/citations/20260007172";
                }

                #feature occurrence evaSampleToolCarrierFeature : Feature {
                    doc /* Exterior quick-release mounting racks for astronaut geology hand tools, core sample tubes, and barcoded transfer canisters. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                    attribute applicabilityGrade : ScalarValues::Integer = 4;
                    attribute citationEvidence : ScalarValues::String = "Allton, J. H. (1989). Catalog of Apollo Lunar Surface Geological Sampling Tools and Containers. NASA JSC-23454, https://repository.hou.usra.edu/items/248277c6-b1f2-4d3d-bcc2-839a913c8ffc";
                }

                #feature occurrence intravehicularAnalyticalGloveboxFeature : Feature {
                    doc /* Pressurized nitrogen-purged science glovebox workstation with petrographic microscope and spectrometers. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                    attribute applicabilityGrade : ScalarValues::Integer = 3;
                    attribute citationEvidence : ScalarValues::String = "Baugher, C. R., & Primm, L. (2002). The Microgravity Science Glovebox. NASA Marshall Space Flight Center, NASA NTRS ID: 20020024988, https://ntrs.nasa.gov/citations/20020024988";
                }
            }

            // Logistics & Cargo Sub-tree
            #feature occurrence logisticsCargoPhysicalFeature : Feature {
                #feature occurrence articulatedCargoCraneFeature : Feature {
                    doc /* Articulated hydraulic/electric hoisting crane arm with winch hoist and kinematic payload spreader. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                    attribute applicabilityGrade : ScalarValues::Integer = 4;
                    attribute citationEvidence : ScalarValues::String = "Wong, I. M., & Cline, J. E. (2022). LSMS-L35, Miniature Crane for Payload Offloading and Manipulation: Development, and Application. NASA Langley Research Center, NASA NTRS ID: 20220013968, https://ntrs.nasa.gov/citations/20220013968";
                }

                #feature occurrence automatedCargoLockingBedFeature : Feature {
                    doc /* Modular payload bed with motorized twist-locks, automated clamping latches, and integrated axle scale load cells. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                    attribute applicabilityGrade : ScalarValues::Integer = 4;
                    attribute citationEvidence : ScalarValues::String = "Wilcox, B. H. (2010). ATHLETE: Lunar Cargo Unloading from a High Deck. IEEE Aerospace Conference, NASA NTRS ID: 20150008467, https://ntrs.nasa.gov/citations/20150008467";
                }

                #feature occurrence roboticUmbilicalMatingArmFeature : Feature {
                    doc /* Vision-guided compliant robotic end-effector arm with fluid quick-disconnect and high-voltage couplers. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                    attribute applicabilityGrade : ScalarValues::Integer = 3;
                    attribute citationEvidence : ScalarValues::String = "NASA Kennedy Space Center (2001). Mars Umbilical Technology Demonstrator. NASA NTRS ID: 20010068369, https://ntrs.nasa.gov/citations/20010068369";
                }
            }

            // Civil Construction Sub-tree
            #feature occurrence civilConstructionPhysicalFeature : Feature {
                #feature occurrence excavatorBladeAndHaulBedFeature : Feature {
                    doc /* Multi-axis heavy dozer blade, rear scarifier ripper tines, and high-capacity hydraulic tilt haul bed. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                    attribute applicabilityGrade : ScalarValues::Integer = 4;
                    attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2021). Design of an Excavation Robot: Regolith Advanced Surface Systems Operations Robot (RASSOR) 2.0. ASCE Earth and Space Conference, NASA NTRS ID: 20210011366, https://ntrs.nasa.gov/citations/20210011366";
                }

                #feature occurrence gradingBladeAndCompactorRollerFeature : Feature {
                    doc /* Laser-guided multi-axis grading scraper and eccentric vibratory compaction roller drum. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                    attribute applicabilityGrade : ScalarValues::Integer = 4;
                    attribute citationEvidence : ScalarValues::String = "Gudino, M. A., Burdess, B. H., & Bell, E. A. (2025). Site Preparation Tooling for Operations on Mobility Platforms (STOMP). NASA NTRS ID: 20250005532, https://ntrs.nasa.gov/citations/20250005532";
                }

                #feature occurrence bermStackerAndMicrowaveSintererFeature : Feature {
                    doc /* Layered regolith conveyor stacker arm and microwave thermal sintering horn for blast deflection berm construction. */
                    attribute :>> bindingTime = LifeCycleKind::Production;
                    attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                    attribute applicabilityGrade : ScalarValues::Integer = 3;
                    attribute citationEvidence : ScalarValues::String = "Meek, T. T. (1991). An investigation of the thermal shock resistance of lunar regolith and the recovery of hydrogen from lunar soil heated using microwave radiation. NASA NTRS ID: 19910015060, https://ntrs.nasa.gov/citations/19910015060";
                }
            }
        }
    }
}
