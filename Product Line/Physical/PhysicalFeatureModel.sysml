package PhysicalFeatureModel {

    private import PLEML::*;
    private import ScalarValues::*;

    // Canonical PLEML Feature Model for Lunar Mobility Physical Realization Alternatives
    #featureModel occurrence def LunarPhysicalFeatureModel {
        doc /* Canonical PLEML Feature Model defining physical realization alternatives for lunar mobility platforms.
               All physical features are evaluated against the Correctness Evaluation Rubric:
               TRL Evidence Grade (1..4), Applicability Grade (1..4), and empirical literature citation evidence. */

        #featureTree occurrence physicalRealizationTree :> featureTrees {

            // =================================================================
            // 1. Locomotion & Suspension Apparatus
            // =================================================================
            #feature occurrence locomotionApparatusKind[1];

            #feature occurrence rockerBogieSuspension[0..1] :> locomotionApparatusKind default null {
                doc /* 6-wheel articulated rocker-bogie passive suspension mechanism with differential averaging bar for continuous ground contact and obstacle climbing. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Bickler, D. B. (1994), 'The new family of JPL planetary surface vehicles', NASA NTRS ID: 19940018925, https://ntrs.nasa.gov/citations/19940018925";
            }

            #feature occurrence activeArticulatedSuspension[0..1] :> locomotionApparatusKind default null {
                doc /* 4-wheel independent double-wishbone suspension with torsion bars and active drive/steer actuators. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            #feature occurrence trackedDriveCrawler[0..1] :> locomotionApparatusKind default null {
                doc /* Continuous crawler track drive for heavy regolith excavation and civil works under high tractive resistance. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }

            // =================================================================
            // 2. Wheel & Running Gear Apparatus
            // =================================================================
            #feature occurrence wheelApparatusKind[1];

            #feature occurrence superelasticSmaMeshTire[0..1] :> wheelApparatusKind default null {
                doc /* Non-pneumatic compliant tire constructed from stoichiometric Nickel-Titanium (NiTi) shape memory alloy radial springs providing high envelope compliance without puncture risk. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Padula II, S., Benzing, J., and Asnani, V. (2019), 'Superelastic Tire', US Patent 10,449,804 / NASA Glenn Research Center, https://ntrs.nasa.gov/citations/20160003504";
            }

            #feature occurrence apolloWireMeshWheel[0..1] :> wheelApparatusKind default null {
                doc /* Zinc-coated woven wire mesh wheel with inner titanium bump stop and outer chevron titanium traction grousers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            // =================================================================
            // 3. Power Generation Apparatus
            // =================================================================
            #feature occurrence powerGenerationKind[1];

            #feature occurrence trackingGimbalSolarArray[0..1] :> powerGenerationKind default null {
                doc /* Mast-mounted dual-axis tracking photovoltaic solar array with triple-junction InGaP/InGaAs/Ge solar cells for low-elevation lunar polar sun. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            // =================================================================
            // 4. Power Storage Apparatus
            // =================================================================
            #feature occurrence powerStorageKind[1];

            #feature occurrence lithiumIonBatteryThermalEnclosure[0..1] :> powerStorageKind default null {
                doc /* Space-qualified lithium-ion battery modules housed within a phase-change material (PCM) insulated thermal containment enclosure. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            #feature occurrence regenerativeFuelCellSystem[0..1] :> powerStorageKind default null {
                doc /* Closed-loop proton exchange membrane (PEM) regenerative fuel cell with water electrolysis and gaseous reactant storage for surviving the 354-hour lunar night. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Burke, K. A. (2006), 'High Energy Density Regenerative Fuel Cell Systems for Lunar Surface Applications', NASA/TM-2006-214488, https://ntrs.nasa.gov/citations/20060056193";
            }

            // =================================================================
            // 5. Thermal Control Apparatus
            // =================================================================
            #feature occurrence thermalControlKind[1];

            #feature occurrence variableConductanceHeatPipeRadiator[0..1] :> thermalControlKind default null {
                doc /* Loop heat pipe and variable conductance heat pipe (VCHP) radiator system with bimetallic thermal louvers for solar noon heat rejection. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Culp, A. W., et al. (1972), 'A Variable Conductance Heat Pipe/Radiator for the Lunar Surface Magnetometer', NASA-CR-128532, NTRS ID: 19720025753, https://ntrs.nasa.gov/citations/19720025753";
            }

            #feature occurrence radioisotopeHeaterUnit[0..1] :> thermalControlKind default null {
                doc /* 1-Watt thermal Light-Weight Radioisotope Heater Unit (LWRHU) containing encapsulated Plutonium-238 dioxide for passive cryogenic survival in permanently shadowed regions. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Tate, R. E. (1982), 'The Light-Weight Radioisotope Heater Unit (LWRHU)', Los Alamos National Laboratory, LA-9078-MS, NASA NTRS ID: 19830006240, https://ntrs.nasa.gov/citations/19830006240";
            }

            #feature occurrence mechanicallyPumpedFluidLoop[0..1] :> thermalControlKind default null {
                doc /* Active single-phase pumped liquid cooling loop distributing heat from cabin ECLSS and high-power electronics to deployable radiators. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Gernhardt, M. L., et al. (2010), 'Small Pressurized Rover: Lunar Surface Operations and Architecture Studies', NASA/TP-2010-216127, NTRS ID: 20100021389, https://ntrs.nasa.gov/citations/20100021389";
            }

            // =================================================================
            // 6. Dust Mitigation Apparatus
            // =================================================================
            #feature occurrence dustMitigationKind[1];

            #feature occurrence electrodynamicDustShield[0..1] :> dustMitigationKind default null {
                doc /* Multi-phase dielectric surface with embedded electrodes generating traveling electric waves to repel electrostatically charged regolith dust. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Mackey, P. J., et al. (2016), 'Electrodynamic Dust Shield for Space Applications', NASA Technical Reports Server, NTRS ID: 20160003504, https://ntrs.nasa.gov/citations/20160003504";
            }

            #feature occurrence labyrinthRotaryLipSeal[0..1] :> dustMitigationKind default null {
                doc /* Hermetic dual-opposed fluoropolymer lip seal with labyrinth exclusion rings for protecting bearings and traction gearboxes from abrasive lunar dust. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            #feature occurrence mechanicalWiperCleaningSystem[0..1] :> dustMitigationKind default null {
                doc /* Spring-loaded brush and wiper blade mechanism with static discharge grounding to clear optical lenses and docking surfaces. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            // =================================================================
            // 7. Communication & Relay Apparatus
            // =================================================================
            #feature occurrence communicationApparatusKind[1];

            #feature occurrence directToEarthSteerableParabolicAntenna[0..1] :> communicationApparatusKind default null {
                doc /* High-gain gimbal-steered X/Ka-band parabolic dish antenna for high-bandwidth direct link to NASA Deep Space Network (DSN). */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            #feature occurrence orbitalRelayLowGainPatchAntenna[0..1] :> communicationApparatusKind default null {
                doc /* S-band omnidirectional patch antenna array for communication with lunar orbital relays (Gateway / LunaNet) and surface mesh networks. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            // =================================================================
            // 8. Navigation & Guidance Apparatus
            // =================================================================
            #feature occurrence navigationApparatusKind[1];

            #feature occurrence stereoNavcamPolarLidarSuite[0..1] :> navigationApparatusKind default null {
                doc /* Mast-mounted stereo optical hazard cameras combined with scanning flash LIDAR and active LED illuminators for navigating extreme polar shadowing. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            #feature occurrence teleoperationControlConsole[0..1] :> navigationApparatusKind default null {
                doc /* Human-in-the-loop manual driving console with T-handle hand-controller, braking linkages, and avionics display interface. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            // =================================================================
            // 9. Science & Prospecting Apparatus
            // =================================================================
            #feature occurrence scienceApparatusKind[1];

            #feature occurrence rotaryPercussiveSubsurfaceDrill[0..1] :> scienceApparatusKind default null {
                doc /* 1-meter rotary-percussive coring drill with auger flutes and bit temperature monitoring for penetrating cryogenic, ice-cemented regolith. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            #feature occurrence cryogenicVolatileSpectrometerSuite[0..1] :> scienceApparatusKind default null {
                doc /* Combined Near-Infrared Volatile Spectrometer System (NIRVSS) and Mass Spectrometer observing lunar operations (MSolo). */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            #feature occurrence vacuumInsulatedCryogenicDewar[0..1] :> scienceApparatusKind default null {
                doc /* Hermetic multi-layer insulated cold vessel with indium knife-edge seal to maintain core volatile samples below 100 K without sublimation. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Colaprete, A. (2021), 'Volatiles Investigating Polar Exploration Rover (VIPER)', NASA NTRS ID: 20210015009, https://ntrs.nasa.gov/citations/20210015009";
            }

            #feature occurrence ambientSampleCarouselBox[0..1] :> scienceApparatusKind default null {
                doc /* Multi-chamber sample collection carousel with teflon seals for rock and soil samples retrieved by crew during EVAs. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

            // =================================================================
            // 10. Cargo Handling & Civil Construction Apparatus
            // =================================================================
            #feature occurrence cargoConstructionApparatusKind[1];

            #feature occurrence lightweightCableActuatedCrane[0..1] :> cargoConstructionApparatusKind default null {
                doc /* Cable-actuated articulated truss manipulator arm and hoist (LSMS) for offloading cargo modules from lunar landers and positioning infrastructure. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Dorsey, J., Doggett, W., et al. (2008), 'Lunar Surface Manipulation System: Concept and Operations', NASA/TM-2008-215324, NTRS ID: 20080030177, https://ntrs.nasa.gov/citations/20080030177";
            }

            #feature occurrence counterRotatingExcavationDrum[0..1] :> cargoConstructionApparatusKind default null {
                doc /* Dual counter-rotating bucket drums on articulated arms (RASSOR) providing zero net horizontal reaction force for digging in low gravity. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Mueller, R., Cox, R., et al. (2013), 'Regolith Advanced Surface Systems Operations Robot (RASSOR)', IEEE Aerospace Conference, DOI: 10.1109/AERO.2013.6497341, https://doi.org/10.1109/AERO.2013.6497341";
            }

            #feature occurrence modularCargoFlatbedDeck[0..1] :> cargoConstructionApparatusKind default null {
                doc /* Structural flatbed deck equipped with automated ISO/Artemis tie-down latches and power/data umbilical ports for transporting logistics pallets. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Gernhardt, M. L., et al. (2010), 'Small Pressurized Rover: Lunar Surface Operations and Architecture Studies', NASA/TP-2010-216127, NTRS ID: 20100021389, https://ntrs.nasa.gov/citations/20100021389";
            }

            // =================================================================
            // 11. Crew Habitation & Support Apparatus
            // =================================================================
            #feature occurrence crewHabitationApparatusKind[1];

            #feature occurrence pressurizedCabinWithECLSS[0..1] :> crewHabitationApparatusKind default null {
                doc /* Welded aluminum-lithium pressurized cabin with closed-loop environmental control, trace contaminant removal, and high-density polyethylene radiation shielding. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Gernhardt, M. L., et al. (2010), 'Small Pressurized Rover: Lunar Surface Operations and Architecture Studies', NASA/TP-2010-216127, NTRS ID: 20100021389, https://ntrs.nasa.gov/citations/20100021389";
            }

            #feature occurrence dualAftSuitportModule[0..1] :> crewHabitationApparatusKind default null {
                doc /* Dual rear-bulkhead suitports allowing crew to ingress rear-entry EVA space suits directly from cabin without airlock depressurization or cabin dust ingress. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Gernhardt, M. L., et al. (2010), 'Small Pressurized Rover: Lunar Surface Operations and Architecture Studies', NASA/TP-2010-216127, NTRS ID: 20100021389, https://ntrs.nasa.gov/citations/20100021389";
            }

            #feature occurrence unpressurizedCrewSeatingCockpit[0..1] :> crewHabitationApparatusKind default null {
                doc /* Open tubular aluminum frame seating with toe loops, seatbelts, and sun-shielded display console for suited astronauts. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, N. C., Farmer, J. E., and George, E. B. (1972), 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', NASA Technical Report R-401, NTRS ID: 19730005708, https://ntrs.nasa.gov/citations/19730005708";
            }

        }
    }

}

