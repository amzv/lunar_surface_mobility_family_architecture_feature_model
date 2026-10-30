package SubArchitecturePhysical {
    private import PLEML::*;
    private import CoSMAPackage::*;
    private import ScalarValues::*;
    private import SubArchitectureFunctional::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Physical Realization Alternatives
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityPhysicalFeatureModel {
        doc /* Canonical PLEML Feature Model defining physical realization alternatives
               for surface mobility platforms in the lunar environment.
               Every physical feature is evaluated against the Correctness Evaluation Rubric:
               TRL Evidence Grade (1..4), Mission Applicability Grade (1..4), and empirical citation. */

        #featureTree occurrence physicalRealizationTree :> FeatureModel::featureTrees {
            // 1. Locomotion Suspension Apparatus Variation Point
            #feature occurrence locomotionApparatusKind[1];
            #feature occurrence rockerBogieSuspension[0..1] :> locomotionApparatusKind default null {
                doc /* 6-wheel articulated rocker-bogie passive suspension with differential averaging bar. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Bickler, D. B. (1994), 'The new family of JPL planetary surface vehicles', NASA NTRS ID: 19940018925, https://ntrs.nasa.gov/citations/19940018925";
            }
            #feature occurrence activeArticulatedSuspension[0..1] :> locomotionApparatusKind default null {
                doc /* 4-wheel independent double-wishbone suspension with torsion bars and drive actuators. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence trackedDriveCrawler[0..1] :> locomotionApparatusKind default null {
                doc /* Continuous crawler track drive for heavy regolith excavation and civil works under high tractive load. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }

            // 2. Wheel & Running Gear Apparatus Variation Point
            #feature occurrence wheelApparatusKind[1];
            #feature occurrence superelasticSmaMeshTire[0..1] :> wheelApparatusKind default null {
                doc /* Non-pneumatic compliant tire constructed from stoichiometric NiTi shape memory alloy radial springs. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Padula II, S., Benzing, J., and Asnani, V. (2019), 'Superelastic Tire', US Patent 10,449,804 / NASA GRC NTRS ID: 20230008382, https://ntrs.nasa.gov/citations/20230008382";
            }
            #feature occurrence apolloWireMeshWheel[0..1] :> wheelApparatusKind default null {
                doc /* Zinc-coated woven wire mesh wheel with inner titanium bump stop and outer chevron titanium grousers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence continuousRubberizedSteelTrack[0..1] :> wheelApparatusKind default null {
                doc /* Segmented rubberized steel track belt for extreme traction on steep regolith slopes and excavation berms. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }

            // 3. Power Generation Apparatus Variation Point (Lunar Environment)
            #feature occurrence powerGenerationKind[1];
            #feature occurrence trackingGimbalSolarArray[0..1] :> powerGenerationKind default null {
                doc /* Mast-mounted dual-axis tracking photovoltaic solar array with triple-junction solar cells for low-elevation polar sun. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            // 4. Power Storage Apparatus Variation Point (Lunar Night & Extended Sorties)
            #feature occurrence powerStorageKind[1];
            #feature occurrence lithiumIonBatteryThermalEnclosure[0..1] :> powerStorageKind default null {
                doc /* Space-qualified lithium-ion battery modules housed within a phase-change material (PCM) thermal containment enclosure. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }
            #feature occurrence regenerativeFuelCellSystem[0..1] :> powerStorageKind default null {
                doc /* Closed-loop proton exchange membrane (PEM) regenerative fuel cell with water electrolysis and reactant storage for 14-day lunar night survival. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Burke, K. A. (2006), 'High Energy Density Regenerative Fuel Cell Systems for Lunar Surface Applications', NASA/TM-2006-214488, https://ntrs.nasa.gov/citations/20060056193";
            }

            // 5. Thermal Control Apparatus Variation Point (Extreme Heat Rejection & Cryogenic Survival)
            #feature occurrence thermalControlKind[1];
            #feature occurrence variableConductanceHeatPipeRadiator[0..1] :> thermalControlKind default null {
                doc /* Variable conductance heat pipe (VCHP) radiator system with thermal louvers for solar noon heat rejection. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Kirkpatrick, J. P. and Marcus, B. D. (1972), 'A Variable Conductance Heat Pipe/Radiator for the Lunar Surface Magnetometer', NASA-CR-128532, NTRS ID: 19730007294, https://ntrs.nasa.gov/citations/19730007294";
            }
            #feature occurrence radioisotopeHeaterUnit[0..1] :> thermalControlKind default null {
                doc /* Passive radioisotope heater units (Pu-238 RHUs) providing continuous non-electrical heat in sub-40 K PSRs and lunar night. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA (1969), 'Apollo 11 Mission Report: Early Apollo Scientific Experiments Package (EASEP) RHU', NASA MSC-01855, NTRS ID: 19700020473, https://ntrs.nasa.gov/citations/19700020473";
            }
            #feature occurrence mechanicallyPumpedFluidLoop[0..1] :> thermalControlKind default null {
                doc /* Active single-phase mechanically pumped fluid loop (MPFL) circulating CFC-free coolant to reject internal cabin/payload heat. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Shen, P., et al. (2020), 'Mars 2020 Rover Mechanically Pumped Fluid Loop Active Thermal Control System Flight Acceptance and Delivery', ICES-2020-222, https://hdl.handle.net/2346/86270";
            }

            // 6. Dust Mitigation Apparatus Variation Point (Lunar Regolith Protection)
            #feature occurrence dustMitigationKind[1];
            #feature occurrence electrodynamicDustShield[0..1] :> dustMitigationKind default null {
                doc /* Multi-phase dielectric surface electrodes generating dynamic electric fields to actively loft and sweep charged regolith dust. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Calle, C. I., et al. (2011), 'Active Dust Mitigation for Lunar Exploration', NASA Technical Reports Server, NTRS ID: 20110011244, https://ntrs.nasa.gov/citations/20110011244";
            }
            #feature occurrence labyrinthRotaryLipSeal[0..1] :> dustMitigationKind default null {
                doc /* Multi-barrier mechanical labyrinth seals with fluorosilicone rotary wipers protecting bearing journals from abrasive regolith. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence mechanicalWiperCleaningSystem[0..1] :> dustMitigationKind default null {
                doc /* Motorized mechanical wiper and brush assembly for physical clearance of optical windows, solar glass, and radiator coatings. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA (1970), 'Surveyor Program Results: Surface Mechanical Properties and Optical Degradation from Dust', NASA SP-184, NTRS ID: 19690027073, https://ntrs.nasa.gov/citations/19690027073";
            }

            // 7. Communication Apparatus Variation Point (Direct-to-Earth & Far-Side/Crater Relay)
            #feature occurrence communicationKind[1];
            #feature occurrence directToEarthSteerableParabolicAntenna[0..1] :> communicationKind default null {
                doc /* High-gain gimbaled parabolic dish antenna providing direct high-bandwidth X/Ka-band RF links to the Deep Space Network. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence orbitalRelayLowGainPatchAntenna[0..1] :> communicationKind default null {
                doc /* Low-gain omnidirectional S/UHF-band patch antenna array for communication with lunar orbiters and surface base relays when Earth is occulted. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            // 8. Navigation & Control Sensors Apparatus Variation Point
            #feature occurrence navigationSensorsKind[1];
            #feature occurrence stereoNavcamPolarLidarSuite[0..1] :> navigationSensorsKind default null {
                doc /* Dual stereo mast navigation cameras with high-resolution pulsed flash LiDAR and LED illumination for pitch-black PSRs. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }
            #feature occurrence manualSuitCockpitControls[0..1] :> navigationSensorsKind default null {
                doc /* Pressurized-glove compatible T-handle hand controller, dashboard telemetry screen, and physical circuit breaker switches. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence teleoperationControlConsole[0..1] :> navigationSensorsKind default null {
                doc /* Low-latency command receiver, video compressor, and Earth-assisted waypoint driving controller with fail-safe stop logic. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            // 9. Payload Handling Apparatus Variation Point
            #feature occurrence payloadHandlingKind[0..1];
            #feature occurrence lightSampleCarrierBasket[0..1] :> payloadHandlingKind default null {
                doc /* Modular aft-mounted equipment rack for hand tools, geology scoops, core tubes, and sample collection bags. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence cargoDeckTieDownLatchingSystem[0..1] :> payloadHandlingKind default null {
                doc /* Standardized pallet deck with motorized ISO-compatible twist-locks and winch tie-down brackets for logistics haulage. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }
            #feature occurrence roboticManipulatorCrane[0..1] :> payloadHandlingKind default null {
                doc /* Multi-degree-of-freedom articulating robotic crane arm with heavy-duty grapple end-effector for offloading landers and positioning plants. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }
            #feature occurrence regolithExcavationGradingBlade[0..1] :> payloadHandlingKind default null {
                doc /* Front-mounted reversible civil grading blade and ripper teeth for site preparation, landing pad leveling, and radiation berm erection. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }

            // 10. Science & Prospecting Apparatus Variation Point
            #feature occurrence sciencePayloadKind[0..1];
            #feature occurrence surfaceGeologicalSampleTongsBox[0..1] :> sciencePayloadKind default null {
                doc /* Hermetically sealable Apollo-style rock and soil container box with manual sample collection tongs. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA (1971), 'Apollo 14 Lunar Sample Information Catalog', NASA TM-X-58062, NTRS ID: 19710020822, https://ntrs.nasa.gov/citations/19710020822";
            }
            #feature occurrence rotaryPercussiveSubsurfaceDrill[0..1] :> sciencePayloadKind default null {
                doc /* 1-meter deep rotary-percussive cryogenic sampling drill (TRIDENT) for extracting icy regolith cores from polar cold traps. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Zacny, K., et al. (2020), 'The 1-meter Deep TRIDENT Drill for VIPER and PRIME-1 Missions', IEEE Aerospace Conference, DOI: 10.1109/AERO47225.2020.9172461, https://doi.org/10.1109/AERO47225.2020.9172461";
            }
            #feature occurrence cryogenicVolatileSampleFreezer[0..1] :> sciencePayloadKind default null {
                doc /* Active cryogenic dewar freezer maintaining volatile samples below 40 K to prevent sublimation during transport. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }
            #feature occurrence polarVolatilesSpectrometerSuite[0..1] :> sciencePayloadKind default null {
                doc /* In-situ analytical suite including neutron spectrometer (NSS), near-infrared spectrometer (NIRVSS), and mass spectrometer (MSolo). */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            // 11. Crew Habitation Apparatus Variation Point
            #feature occurrence crewHabitationKind[0..1];
            #feature occurrence unpressurizedCrewSeatAndUmbilical[0..1] :> crewHabitationKind default null {
                doc /* Ergonomic tubular lawn-chair crew seats with spacesuit toe/seat restraints and suit umbilical consumable hookups. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730008090, https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence pressurizedCabinLifeSupportModule[0..1] :> crewHabitationKind default null {
                doc /* Rigid metallic/composite pressurized cabin with suitport airlocks, closed-loop ECLSS, radiation storm shelter, and crew bunks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA (2020), 'NASA Lunar Living: Pressurized Rover Concept and Environmental Control and Life Support Architecture', NASA TM-20205008216, https://ntrs.nasa.gov/citations/20205008216";
            }
        }
    }

    // =========================================================================
    // Abstract Technical Components
    // =========================================================================
    abstract part def SuspensionApparatus :> TechnicalComponent;
    abstract part def RunningGearApparatus :> TechnicalComponent;
    abstract part def PowerGenerationApparatus :> TechnicalComponent;
    abstract part def PowerStorageApparatus :> TechnicalComponent;
    abstract part def ThermalControlApparatus :> TechnicalComponent;
    abstract part def DustMitigationApparatus :> TechnicalComponent;
    abstract part def CommunicationApparatus :> TechnicalComponent;
    abstract part def NavigationApparatus :> TechnicalComponent;
    abstract part def CargoConstructionApparatus :> TechnicalComponent;
    abstract part def ScienceApparatus :> TechnicalComponent;
    abstract part def CrewHabitationApparatus :> TechnicalComponent;

    // =========================================================================
    // Concrete Physical Part Definitions with Functional Allocations (perform)
    // =========================================================================
    // 1. Suspension Parts
    part def RockerBogieSuspension :> SuspensionApparatus {
        perform action traverseWheels : SubArchitectureFunctional::TraverseSurfaceViaWheels;
    }

    part def ActiveArticulatedSuspension :> SuspensionApparatus {
        perform action traverseWheels : SubArchitectureFunctional::TraverseSurfaceViaWheels;
    }

    part def TrackedDriveCrawler :> SuspensionApparatus {
        perform action traverseTracks : SubArchitectureFunctional::TraverseSurfaceViaTracks;
    }

    // 2. Running Gear Parts
    part def SuperelasticSmaMeshTire :> RunningGearApparatus {
        perform action provideTireContact : SubArchitectureFunctional::ProvideCompliantGroundContact;
    }

    part def ApolloWireMeshWheel :> RunningGearApparatus {
        perform action provideWireContact : SubArchitectureFunctional::ProvideWireMeshGroundContact;
    }

    part def ContinuousRubberizedSteelTracks :> RunningGearApparatus {
        perform action provideTrackContact : SubArchitectureFunctional::ProvideTrackedGroundContact;
    }

    // 3. Power Generation Parts
    part def TrackingGimbalSolarArray :> PowerGenerationApparatus {
        perform action generateSolarPower : SubArchitectureFunctional::GenerateSolarPhotovoltaicPower;
    }

    // 4. Power Storage Parts
    part def LithiumIonBatteryThermalEnclosure :> PowerStorageApparatus {
        perform action storeBatteryPower : SubArchitectureFunctional::StoreBatteryChemicalEnergy;
    }

    part def RegenerativeFuelCellSystem :> PowerStorageApparatus {
        perform action storeFuelCellPower : SubArchitectureFunctional::StoreRegenerativeFuelCellEnergy;
    }

    // 5. Thermal Control Parts
    part def VariableConductanceHeatPipeRadiator :> ThermalControlApparatus {
        perform action rejectHeatVCHP : SubArchitectureFunctional::RejectHeatViaRadiativeVCHP;
    }

    part def RadioisotopeHeaterUnit :> ThermalControlApparatus {
        perform action sustainThermalRHU : SubArchitectureFunctional::SustainThermalViaRHU;
    }

    part def MechanicallyPumpedFluidLoop :> ThermalControlApparatus {
        perform action circulateFluidCoolant : SubArchitectureFunctional::CirculateCoolantViaPumpedLoop;
    }

    // 6. Dust Mitigation Parts
    part def ElectrodynamicDustShield :> DustMitigationApparatus {
        perform action repelRegolithDust : SubArchitectureFunctional::RepelDustViaElectrodynamicShield;
    }

    part def LabyrinthRotaryLipSeal :> DustMitigationApparatus {
        perform action sealDustJoints : SubArchitectureFunctional::SealJointsAgainstAbrasiveDust;
    }

    part def MechanicalWiperCleaningSystem :> DustMitigationApparatus {
        perform action wipeDustMechanically : SubArchitectureFunctional::WipeDustViaMechanicalBrushing;
    }

    // 7. Communication Parts
    part def DirectToEarthSteerableParabolicAntenna :> CommunicationApparatus {
        perform action commDirectToEarth : SubArchitectureFunctional::CommunicateDirectToEarth;
    }

    part def OrbitalRelayLowGainPatchAntenna :> CommunicationApparatus {
        perform action commOrbitalRelay : SubArchitectureFunctional::CommunicateViaOrbitalRelay;
    }

    // 8. Navigation Parts
    part def StereoNavcamPolarLidarSuite :> NavigationApparatus {
        perform action navVisionLidar : SubArchitectureFunctional::NavigateAutonomouslyViaVisionLidar;
    }

    part def ManualSuitCockpitControls :> NavigationApparatus {
        perform action manualCrewDriving : SubArchitectureFunctional::ControlVehicleManuallyInSuit;
    }

    part def TeleoperationControlConsole :> NavigationApparatus {
        perform action remoteTeleopConsole : SubArchitectureFunctional::TeleoperateFromRemoteConsole;
    }

    // 9. Cargo & Construction Parts
    part def LightSampleCarrierBasket :> CargoConstructionApparatus {
        perform action carryLightTools : SubArchitectureFunctional::CarryLightToolsAndSamples;
    }

    part def CargoDeckTieDownLatchingSystem :> CargoConstructionApparatus {
        perform action secureCargoPallets : SubArchitectureFunctional::SecurePalletsOnDeck;
    }

    part def RoboticManipulatorCrane :> CargoConstructionApparatus {
        perform action offloadCrane : SubArchitectureFunctional::OffloadPayloadViaRoboticCrane;
    }

    part def RegolithExcavationGradingBlade :> CargoConstructionApparatus {
        perform action excavateGradeBlade : SubArchitectureFunctional::ExcavateAndGradeRegolith;
    }

    // 10. Science & Prospecting Parts
    part def SurfaceGeologicalSampleTongsBox :> ScienceApparatus {
        perform action retrieveSurfaceSamples : SubArchitectureFunctional::RetrieveSurfaceGeologicalSamples;
    }

    part def RotaryPercussiveSubsurfaceDrill :> ScienceApparatus {
        perform action drillCore : SubArchitectureFunctional::ExtractSubsurfaceCoreViaDrill;
    }

    part def CryogenicVolatileSampleFreezer :> ScienceApparatus {
        perform action preserveCryoSamples : SubArchitectureFunctional::StoreSamplesCryogenically;
    }

    part def PolarVolatilesSpectrometerSuite :> ScienceApparatus {
        perform action analyzeVolatiles : SubArchitectureFunctional::AnalyzeVolatilesViaSpectrometry;
    }

    // 11. Crew Habitation Parts
    part def UnpressurizedCrewSeatAndUmbilical :> CrewHabitationApparatus {
        perform action supportSuitedCrew : SubArchitectureFunctional::SupportSuitedCrewInAmbient;
    }

    part def PressurizedCabinLifeSupportModule :> CrewHabitationApparatus {
        perform action maintainCabinECLSS : SubArchitectureFunctional::MaintainCabinAtmosphereECLSS;
    }

    // =========================================================================
    // 150% Reference Physical Architecture Platform with Variation Points
    // =========================================================================
    part def SurfaceMobilityPlatform :> MassedComponent {
        doc /* 150% Reference Physical Platform establishing concrete physical realizations
               and technical components for all functional capabilities in the family. */

        variation part suspensionVariationPoint {
            @FB { featureName = "rockerBogieSuspension"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part rockerBogieSuspension : RockerBogieSuspension;

            @FB { featureName = "activeArticulatedSuspension"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part activeArticulatedSuspension : ActiveArticulatedSuspension;

            @FB { featureName = "trackedDriveCrawler"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part trackedDriveCrawler : TrackedDriveCrawler;
        }

        variation part runningGearVariationPoint {
            @FB { featureName = "superelasticSmaMeshTire"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part superelasticSmaMeshTire : SuperelasticSmaMeshTire;

            @FB { featureName = "apolloWireMeshWheel"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part apolloWireMeshWheel : ApolloWireMeshWheel;

            @FB { featureName = "continuousRubberizedSteelTrack"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part continuousRubberizedSteelTrack : ContinuousRubberizedSteelTracks;
        }

        variation part powerGenerationVariationPoint {
            @FB { featureName = "trackingGimbalSolarArray"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part trackingGimbalSolarArray : TrackingGimbalSolarArray;
        }

        variation part powerStorageVariationPoint {
            @FB { featureName = "lithiumIonBatteryThermalEnclosure"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part lithiumIonBatteryThermalEnclosure : LithiumIonBatteryThermalEnclosure;

            @FB { featureName = "regenerativeFuelCellSystem"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part regenerativeFuelCellSystem : RegenerativeFuelCellSystem;
        }

        variation part thermalControlVariationPoint {
            @FB { featureName = "variableConductanceHeatPipeRadiator"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part variableConductanceHeatPipeRadiator : VariableConductanceHeatPipeRadiator;

            @FB { featureName = "radioisotopeHeaterUnit"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part radioisotopeHeaterUnit : RadioisotopeHeaterUnit;

            @FB { featureName = "mechanicallyPumpedFluidLoop"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part mechanicallyPumpedFluidLoop : MechanicallyPumpedFluidLoop;
        }

        variation part dustMitigationVariationPoint {
            @FB { featureName = "electrodynamicDustShield"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part electrodynamicDustShield : ElectrodynamicDustShield;

            @FB { featureName = "labyrinthRotaryLipSeal"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part labyrinthRotaryLipSeal : LabyrinthRotaryLipSeal;

            @FB { featureName = "mechanicalWiperCleaningSystem"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part mechanicalWiperCleaningSystem : MechanicalWiperCleaningSystem;
        }

        variation part communicationVariationPoint {
            @FB { featureName = "directToEarthSteerableParabolicAntenna"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part directToEarthSteerableParabolicAntenna : DirectToEarthSteerableParabolicAntenna;

            @FB { featureName = "orbitalRelayLowGainPatchAntenna"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part orbitalRelayLowGainPatchAntenna : OrbitalRelayLowGainPatchAntenna;
        }

        variation part navigationSensorsVariationPoint {
            @FB { featureName = "stereoNavcamPolarLidarSuite"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part stereoNavcamPolarLidarSuite : StereoNavcamPolarLidarSuite;

            @FB { featureName = "manualSuitCockpitControls"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part manualSuitCockpitControls : ManualSuitCockpitControls;

            @FB { featureName = "teleoperationControlConsole"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part teleoperationControlConsole : TeleoperationControlConsole;
        }

        variation part payloadHandlingVariationPoint {
            @FB { featureName = "lightSampleCarrierBasket"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part lightSampleCarrierBasket : LightSampleCarrierBasket;

            @FB { featureName = "cargoDeckTieDownLatchingSystem"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part cargoDeckTieDownLatchingSystem : CargoDeckTieDownLatchingSystem;

            @FB { featureName = "roboticManipulatorCrane"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part roboticManipulatorCrane : RoboticManipulatorCrane;

            @FB { featureName = "regolithExcavationGradingBlade"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part regolithExcavationGradingBlade : RegolithExcavationGradingBlade;
        }

        variation part sciencePayloadVariationPoint {
            @FB { featureName = "surfaceGeologicalSampleTongsBox"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part surfaceGeologicalSampleTongsBox : SurfaceGeologicalSampleTongsBox;

            @FB { featureName = "rotaryPercussiveSubsurfaceDrill"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part rotaryPercussiveSubsurfaceDrill : RotaryPercussiveSubsurfaceDrill;

            @FB { featureName = "cryogenicVolatileSampleFreezer"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part cryogenicVolatileSampleFreezer : CryogenicVolatileSampleFreezer;

            @FB { featureName = "polarVolatilesSpectrometerSuite"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part polarVolatilesSpectrometerSuite : PolarVolatilesSpectrometerSuite;
        }

        variation part crewHabitationVariationPoint {
            @FB { featureName = "unpressurizedCrewSeatAndUmbilical"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part unpressurizedCrewSeatAndUmbilical : UnpressurizedCrewSeatAndUmbilical;

            @FB { featureName = "pressurizedCabinLifeSupportModule"; featureModel = "SurfaceMobilityPhysicalFeatureModel"; }
            variant part pressurizedCabinLifeSupportModule : PressurizedCabinLifeSupportModule;
        }
    }

    // =========================================================================
    // Canonical Feature Bindings (#FeatureBinding dependencies)
    // =========================================================================
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspensionVariationPoint::rockerBogieSuspension to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::rockerBogieSuspension;
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspensionVariationPoint::activeArticulatedSuspension to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeArticulatedSuspension;
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspensionVariationPoint::trackedDriveCrawler to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::trackedDriveCrawler;

    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGearVariationPoint::superelasticSmaMeshTire to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::superelasticSmaMeshTire;
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGearVariationPoint::apolloWireMeshWheel to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::apolloWireMeshWheel;
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGearVariationPoint::continuousRubberizedSteelTrack to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::continuousRubberizedSteelTrack;

    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationVariationPoint::trackingGimbalSolarArray to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::trackingGimbalSolarArray;

    #FeatureBinding dependency from SurfaceMobilityPlatform::powerStorageVariationPoint::lithiumIonBatteryThermalEnclosure to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::lithiumIonBatteryThermalEnclosure;
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerStorageVariationPoint::regenerativeFuelCellSystem to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::regenerativeFuelCellSystem;

    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlVariationPoint::variableConductanceHeatPipeRadiator to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::variableConductanceHeatPipeRadiator;
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlVariationPoint::radioisotopeHeaterUnit to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::radioisotopeHeaterUnit;
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlVariationPoint::mechanicallyPumpedFluidLoop to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::mechanicallyPumpedFluidLoop;

    #FeatureBinding dependency from SurfaceMobilityPlatform::dustMitigationVariationPoint::electrodynamicDustShield to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::electrodynamicDustShield;
    #FeatureBinding dependency from SurfaceMobilityPlatform::dustMitigationVariationPoint::labyrinthRotaryLipSeal to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::labyrinthRotaryLipSeal;
    #FeatureBinding dependency from SurfaceMobilityPlatform::dustMitigationVariationPoint::mechanicalWiperCleaningSystem to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::mechanicalWiperCleaningSystem;

    #FeatureBinding dependency from SurfaceMobilityPlatform::communicationVariationPoint::directToEarthSteerableParabolicAntenna to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::directToEarthSteerableParabolicAntenna;
    #FeatureBinding dependency from SurfaceMobilityPlatform::communicationVariationPoint::orbitalRelayLowGainPatchAntenna to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::orbitalRelayLowGainPatchAntenna;

    #FeatureBinding dependency from SurfaceMobilityPlatform::navigationSensorsVariationPoint::stereoNavcamPolarLidarSuite to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::stereoNavcamPolarLidarSuite;
    #FeatureBinding dependency from SurfaceMobilityPlatform::navigationSensorsVariationPoint::manualSuitCockpitControls to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::manualSuitCockpitControls;
    #FeatureBinding dependency from SurfaceMobilityPlatform::navigationSensorsVariationPoint::teleoperationControlConsole to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::teleoperationControlConsole;

    #FeatureBinding dependency from SurfaceMobilityPlatform::payloadHandlingVariationPoint::lightSampleCarrierBasket to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::lightSampleCarrierBasket;
    #FeatureBinding dependency from SurfaceMobilityPlatform::payloadHandlingVariationPoint::cargoDeckTieDownLatchingSystem to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::cargoDeckTieDownLatchingSystem;
    #FeatureBinding dependency from SurfaceMobilityPlatform::payloadHandlingVariationPoint::roboticManipulatorCrane to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::roboticManipulatorCrane;
    #FeatureBinding dependency from SurfaceMobilityPlatform::payloadHandlingVariationPoint::regolithExcavationGradingBlade to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::regolithExcavationGradingBlade;

    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadVariationPoint::surfaceGeologicalSampleTongsBox to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::surfaceGeologicalSampleTongsBox;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadVariationPoint::rotaryPercussiveSubsurfaceDrill to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::rotaryPercussiveSubsurfaceDrill;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadVariationPoint::cryogenicVolatileSampleFreezer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::cryogenicVolatileSampleFreezer;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadVariationPoint::polarVolatilesSpectrometerSuite to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::polarVolatilesSpectrometerSuite;

    #FeatureBinding dependency from SurfaceMobilityPlatform::crewHabitationVariationPoint::unpressurizedCrewSeatAndUmbilical to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::unpressurizedCrewSeatAndUmbilical;
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewHabitationVariationPoint::pressurizedCabinLifeSupportModule to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::pressurizedCabinLifeSupportModule;
}
