package physical_features {

    private import PLEML::*;
    private import CoSMAPackage::*;
    private import functional_features::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Physical Realization Alternatives
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityPhysicalFeatureModel {
        doc /* Canonical PLEML Feature Model defining 150% physical realization alternatives for the Surface Mobility Product Line. */

        #featureTree occurrence physicalRealizationTree :> featureTrees {
            // Running Gear & Traction Hardware Variability Point
            #feature occurrence runningGearKind[1] : Feature;
            #feature occurrence compliantWireMeshWheels[0..1] :> runningGearKind default null {
                doc /* Compliant shape memory alloy / wire mesh spring tire for non-pneumatic surface traction in regolith. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Asnani et al., 2009, NASA/TM-2009-215798, 'The Development of Wheels for the Lunar Roving Vehicle', https://ntrs.nasa.gov/citations/20100000019";
            }
            #feature occurrence rigidGrouserWheels[0..1] :> runningGearKind default null {
                doc /* Rigid metallic wheels with transverse chevron grousers for planetary exploration rovers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Skonieczny, Moreland, Wettergreen, 2012, IEEE/RSJ IROS, 'A Grouser Spacing Equation for Determining Appropriate Geometry of Planetary Rover Wheels', https://www.ri.cmu.edu/publications/a-grouser-spacing-equation-for-determining-appropriate-geometry-of-planetary-rover-wheels/";
            }
            #feature occurrence heavyDutyTracks[0..1] :> runningGearKind default null {
                doc /* Continuous crawler tracks evaluated for polar cold trap traversing, challenged by abrasive regolith ingestion. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                attribute applicabilityGrade : ScalarValues::Integer = 2;
                attribute citationEvidence : ScalarValues::String = "Bartlett, Wettergreen, Whittaker, 2008, iSAIRAS, 'Design of the Scarab Rover for Mobility and Drilling in the Lunar Cold Traps', https://www.ri.cmu.edu/publications/design-of-the-scarab-rover-for-mobility-and-drilling-in-the-lunar-cold-traps/";
            }

            // Suspension Mechanism Variability Point
            #feature occurrence suspensionSystemKind[1];
            #feature occurrence passiveRockerBogie[0..1] :> suspensionSystemKind default null {
                doc /* Passive articulation rocker-bogie mechanism with differential bar for obstacle climbing and load equalization. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Harrington and Voorhees, 2004, 37th Aerospace Mechanisms Symposium, 'The Challenges of Designing the Rocker-Bogie Suspension for the Mars Exploration Rover', https://ntrs.nasa.gov/citations/20040084284";
            }
            #feature occurrence activeHydropneumaticSuspension[0..1] :> suspensionSystemKind default null {
                doc /* Active multi-degree-of-freedom articulated leg/suspension for chassis leveling, payload offloading, and walking. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Wilcox, 2013, IEEE Aerospace Conf, 'ATHLETE: Trading Complexity for Mass in Roving Vehicles', https://ntrs.nasa.gov/citations/20150008728";
            }
            #feature occurrence trailingArmSuspension[0..1] :> suspensionSystemKind default null {
                doc /* Independent trailing arm suspension with torsion bars and dampers for high-speed crewed lunar surface traverse. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, Farmer, George, 1972, NASA-TR-R-401, 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', https://ntrs.nasa.gov/citations/19730008090";
            }

            // Steering Kinematics Variability Point
            #feature occurrence steeringMechanismKind[1];
            #feature occurrence independentFourWheelSteering[0..1] :> steeringMechanismKind default null {
                doc /* Independent steer-by-wire actuators at each wheel enabling double-Ackermann, crab steer, and turn-on-spot motions. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Francis et al., 2025, NASA JSC, 'Design and Test of the VIPER Mobility Actuators', https://ntrs.nasa.gov/citations/20250000568";
            }
            #feature occurrence skidSteeringMechanism[0..1] :> steeringMechanismKind default null {
                doc /* Differential velocity steering via differential traction torque on left and right wheel sets without steering linkages. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Gerdts, Breckenridge, Johnson, 2021, NASA GRC, 'Lunar Rover Optimization Platform for Wheel Traction Studies', https://ntrs.nasa.gov/citations/20210011452";
            }
            #feature occurrence articulatedChassisSteering[0..1] :> steeringMechanismKind default null {
                doc /* Central pivot articulation joint with rotary pitch/yaw actuators connecting chassis modules for heavy payload transport. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Bauman and Lewicki, 2010, 40th Aerospace Mechanisms Symposium, 'Refined Gearbox Design for the Chariot Lunar Rover', https://ntrs.nasa.gov/citations/20100021914";
            }

            // Power Generation Source Hardware Variability Point
            #feature occurrence powerSourceHardwareKind[1];
            #feature occurrence deployableSolarArrayWing[0..1] :> powerSourceHardwareKind default null {
                doc /* Multi-junction deployable photovoltaic solar array wings providing surface electrical power during sunlit operations. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Stella, 2009, NASA JPL, 'Multijunction Solar Cell Technology for Mars Surface Applications', https://ntrs.nasa.gov/citations/20090018995";
            }
            #feature occurrence regenerativeFuelCellUnit[0..1] :> powerSourceHardwareKind default null {
                doc /* Closed-loop hydrogen-oxygen regenerative fuel cell system for high specific energy storage during extended lunar nights. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Guzik et al., 2017, NASA GRC, 'Regenerative Fuel Cell Power Systems for Lunar and Martian Surface Exploration', https://ntrs.nasa.gov/citations/20170009088";
            }
            #feature occurrence surfaceNuclearInterfaceModule[0..1] :> powerSourceHardwareKind default null {
                doc /* Stirling or thermoelectric surface fission power system interface module (Kilopower / KRUSTY) for continuous megawatt-class energy. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Gibson et al., 2018, NASA/TM-2018-219941, 'Kilopower Reactor Using Stirling TechnologY (KRUSTY) Nuclear Ground Test Results and Lessons Learned', https://ntrs.nasa.gov/citations/20180007389";
            }

            // Thermal Control & Cryogenic Rejection Hardware Variability Point
            #feature occurrence thermalHardwareKind[1];
            #feature occurrence multiLayerInsulationBlanket[0..1] :> thermalHardwareKind default null {
                doc /* Passive multi-layer insulation (MLI) radiation barrier blankets protecting avionics and crew modules in vacuum. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Fesmire, 2013, NASA KSC, 'Robust Multilayer Insulation for Cryogenic Systems', https://ntrs.nasa.gov/citations/20130012851";
            }
            #feature occurrence activeRadiatorFluidLoop[0..1] :> thermalHardwareKind default null {
                doc /* Mechanically pumped single-phase fluid loop rejected through deployable or body-mounted heat-pipe radiator panels. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Bhandari, 2012, NASA JPL, 'Mechanically Pumped Fluid Loops for Spacecraft Thermal Control', https://ntrs.nasa.gov/citations/20150004624";
            }
            #feature occurrence radioisotopeHeaterUnit[0..1] :> thermalHardwareKind default null {
                doc /* Decaying plutonium dioxide Light Weight Radioisotope Heater Units (LWRHU) providing continuous 1-watt thermal dissipation. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Tate, 1982, Los Alamos National Laboratory LA-9078-MS, 'Light weight radioisotope heater unit (LWRHU): a technical description of the reference design', https://www.osti.gov/biblio/5253319";
            }

            // Crew Cabin & Platform Structure Variability Point
            #feature occurrence crewCabinApparatusKind[1];
            #feature occurrence unpressurizedCockpitAndSeats[0..1] :> crewCabinApparatusKind default null {
                doc /* Open tubular spaceframe seating and hand controls for suited astronauts operating in external vacuum conditions. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, Farmer, George, 1972, NASA-TR-R-401, 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', https://ntrs.nasa.gov/citations/19730008090";
            }
            #feature occurrence pressurizedHabitationModule[0..1] :> crewCabinApparatusKind default null {
                doc /* Hermetically sealed pressure vessel cabin with ECLSS enabling shirtsleeve environment and multi-day crew sortie stays. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Howard and Litaker, 2020, NASA JSC, 'Habitability Lessons Learned from Field Testing of a Small Pressurized Rover', https://ntrs.nasa.gov/citations/20205007271";
            }
            #feature occurrence uncrewedAvionicsDeck[0..1] :> crewCabinApparatusKind default null {
                doc /* Uncrewed equipment mounting deck with thermal enclosure and rad-hard computer architecture for autonomous exploration. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Francis et al., 2025, NASA JSC, 'Design and Test of the VIPER Mobility Actuators', https://ntrs.nasa.gov/citations/20250000568";
            }

            // Airlock & Ingress/Egress Hardware Variability Point
            #feature occurrence airlockApparatusKind[1];
            #feature occurrence dualChamberCrewAirlock[0..1] :> airlockApparatusKind default null {
                doc /* Dual-chamber vacuum airlock for suit pump-down, volume equalization, and planetary dust mitigation during crew egress. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Cohen, 2008, NASA ARC, 'Lunar Habitat Airlock/Suitlock', https://ntrs.nasa.gov/citations/20080018968";
            }
            #feature occurrence suitportInterfaceModule[0..1] :> airlockApparatusKind default null {
                doc /* Rear-entry suitport bulkhead interface allowing astronauts to don/doff suits mounted outside the cabin, mitigating cabin dust. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Boyle et al., 2013, NASA JSC, 'Suitport Feasibility - Human Pressurized Space Suit Donning Tests with the Marman Clamp and Pneumatic Flipper Suitport Concepts', https://ntrs.nasa.gov/citations/20130013652";
            }
            #feature occurrence noAirlockModule[0..1] :> airlockApparatusKind default null {
                doc /* Architectural baseline indicating absence of airlock module in uncrewed or unpressurized rover configurations. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, Farmer, George, 1972, NASA-TR-R-401, 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', https://ntrs.nasa.gov/citations/19730008090";
            }

            // Surface Handling Implements & Tooling Variability Point
            #feature occurrence surfaceImplementKind[1];
            #feature occurrence articulatedDexterousRoboticArm[0..1] :> surfaceImplementKind default null {
                doc /* 5-to-6 DOF robotic manipulator arm equipped with end-effector coring drill, abrading tool, and turret sensor package. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Edgett, Kennedy et al., 2022, NASA JPL, 'Perseverance Rover Robotic Arm and Turret Mounted Instruments Surface Commissioning', https://ntrs.nasa.gov/citations/20230007002";
            }
            #feature occurrence cargoTiltBedAndCrane[0..1] :> surfaceImplementKind default null {
                doc /* Tilting bed mechanism and articulated hoist crane for offloading and securing surface habitat modules and logistics cargo. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Wilcox, 2010, AIAA Space 2010, 'ATHLETE: Lunar Cargo Handling for International Lunar Exploration', https://ntrs.nasa.gov/citations/20150008942";
            }
            #feature occurrence civilDozerBladeAndBucket[0..1] :> surfaceImplementKind default null {
                doc /* Dual counter-rotating bucket drum or blade excavator for autonomous regolith mining and civil berm construction. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Schuler et al., 2024, AIAA ASCEND, 'ISRU Pilot Excavator (IPEx) Technology Readiness Level 5 Design Overview', https://ntrs.nasa.gov/citations/20240008162";
            }
            #feature occurrence noSurfaceImplement[0..1] :> surfaceImplementKind default null {
                doc /* Architectural baseline indicating absence of surface manipulators or civil implements on pure scout rovers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, Farmer, George, 1972, NASA-TR-R-401, 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', https://ntrs.nasa.gov/citations/19730008090";
            }

            // Scientific Payload Suite Variability Point
            #feature occurrence scientificPayloadKind[1];
            #feature occurrence mastMountedSurveyCamera[0..1] :> scientificPayloadKind default null {
                doc /* Mast-mounted multispectral stereoscopic panoramic zoom camera head for terrain reconnaissance and geological context. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Bell et al., 2022, Science Advances / NASA JSC, 'Geological, Multispectral, and Meteorological Imaging Results from the Mars 2020 Perseverance Rover in Jezero Crater', https://ntrs.nasa.gov/citations/20230016428";
            }
            #feature occurrence percussiveVolatilesDrill[0..1] :> scientificPayloadKind default null {
                doc /* Rotary-percussive 1-meter sub-surface drill (TRIDENT) for deep regolith volatile sampling in lunar cold traps. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Glass et al., 2024, 55th Lunar and Planetary Science Conference (LPSC), 'TRIDENT Drill Validation at Mars and Lunar Analog Field Sites', https://ntrs.nasa.gov/citations/20240000585";
            }
            #feature occurrence onboardAnalyticalLaboratory[0..1] :> scientificPayloadKind default null {
                doc /* Miniaturized geochemical analytical suite (Sample Analysis at Mars) with mass spectrometer, laser spectrometer, and GC. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Mahaffy et al., 2012, Space Science Reviews, 'The Sample Analysis at Mars Investigation and Instrument Suite', https://ntrs.nasa.gov/citations/20140010169";
            }
            #feature occurrence noSciencePayload[0..1] :> scientificPayloadKind default null {
                doc /* Architectural baseline indicating absence of onboard laboratory instruments on dedicated transport and utility rovers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, Farmer, George, 1972, NASA-TR-R-401, 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', https://ntrs.nasa.gov/citations/19730008090";
            }

            // Sample Storage & Caching Vault Variability Point
            #feature occurrence sampleStorageVaultKind[1];
            #feature occurrence ambientSealedContainerBox[0..1] :> sampleStorageVaultKind default null {
                doc /* Hermetic vacuum-sealed sample containment vault (ALSRC heritage) preserving regolith core tubes from ambient contamination. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Krysher, Mosie, Zeigler, 2020, AGU Fall Meeting, 'From Apollo to Artemis: Opening and Processing Lunar Core 73002 for the ANGSA Program', https://ntrs.nasa.gov/citations/20205005336";
            }
            #feature occurrence refrigeratedSampleVault[0..1] :> sampleStorageVaultKind default null {
                doc /* Thermoelectrically cooled storage vault maintaining acquired sample temperatures below ambient sublimation thresholds. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mitchell et al., 2019, Meteoritical Society, 'Recent Developments in the Curation of Cold, Volatile-Rich Extraterrestrial Samples', https://ntrs.nasa.gov/citations/20190027333";
            }
            #feature occurrence activeCryogenicSampleFreezer[0..1] :> sampleStorageVaultKind default null {
                doc /* Actively cooled cryogenic storage chamber maintaining deep cold (<40-90 K) for pristine preservation of volatile ice cores. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Calaway and Allen, 2013, Meteoritical Society, 'Cryogenic Curation: Isolated Technology and Mission Operational Requirements for Sample Return', https://ntrs.nasa.gov/citations/20140000781";
            }
            #feature occurrence noStorageVault[0..1] :> sampleStorageVaultKind default null {
                doc /* Architectural baseline indicating absence of sample storage vaults on scout, crew transit, or civil construction rovers. */
                attribute :>> bindingTime = LifeCycleKind::Production;
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Costes, Farmer, George, 1972, NASA-TR-R-401, 'Mobility performance of the lunar roving vehicle: Terrestrial studies: Apollo 15 results', https://ntrs.nasa.gov/citations/19730008090";
            }
        }
    }

    // =========================================================================
    // Abstract Technical Components
    // =========================================================================
    abstract part def LocomotionApparatus :> TechnicalComponent;
    abstract part def SuspensionApparatus :> TechnicalComponent;
    abstract part def SteeringApparatus :> TechnicalComponent;
    abstract part def PowerSourceApparatus :> TechnicalComponent;
    abstract part def ThermalControlApparatus :> TechnicalComponent;
    abstract part def CrewCabinApparatus :> TechnicalComponent;
    abstract part def AirlockApparatus :> TechnicalComponent;
    abstract part def SurfaceImplementApparatus :> TechnicalComponent;
    abstract part def SciencePayloadApparatus :> TechnicalComponent;
    abstract part def SampleStorageApparatus :> TechnicalComponent;

    // Core Platform Fixed Components
    part def PowerDistributionUnit :> TechnicalComponent {
        perform action distributePower : functional_features::ManagePowerDistribution;
    }

    part def RadiationHardenedFlightComputer :> TechnicalComponent {
        perform action runAvionics : functional_features::ProcessAvionicsAndFDIR;
    }

    part def SurfaceTelecomAndTrackingUnit :> TechnicalComponent {
        perform action manageComms : functional_features::ManageCommunicationsAndTelemetry;
    }

    part def SpaceframeChassisStructure :> TechnicalComponent;

    // =========================================================================
    // Concrete Physical Part Definitions with Functional Allocations
    // =========================================================================

    // Locomotion & Running Gear Realizations
    part def CompliantWireMeshWheels :> LocomotionApparatus {
        perform action wheelDrive : functional_features::PerformWheelDriveLocomotion;
    }

    part def RigidGrouserWheels :> LocomotionApparatus {
        perform action wheelDrive : functional_features::PerformWheelDriveLocomotion;
    }

    part def HeavyDutyTracks :> LocomotionApparatus {
        perform action trackDrive : functional_features::PerformTrackedDriveLocomotion;
    }

    // Suspension Realizations
    part def PassiveRockerBogieSuspension :> SuspensionApparatus;
    part def ActiveHydropneumaticSuspension :> SuspensionApparatus;
    part def TrailingArmSuspension :> SuspensionApparatus;

    // Steering Realizations
    part def IndependentFourWheelSteeringMechanism :> SteeringApparatus;
    part def SkidSteerMechanism :> SteeringApparatus;
    part def ArticulatedChassisSteeringMechanism :> SteeringApparatus;

    // Power Generation Source Realizations
    part def DeployableSolarArrayWing :> PowerSourceApparatus {
        perform action solarPower : functional_features::GenerateSolarPower;
    }

    part def RegenerativeFuelCellUnit :> PowerSourceApparatus {
        perform action fuelCellPower : functional_features::GenerateFuelCellPower;
    }

    part def SurfaceNuclearInterfaceModule :> PowerSourceApparatus {
        perform action nuclearPower : functional_features::InterfaceSurfaceNuclearPower;
    }

    // Thermal Control & Survival Realizations
    part def MultiLayerInsulationBlanket :> ThermalControlApparatus {
        perform action passiveInsulation : functional_features::ProvidePassiveThermalInsulation;
    }

    part def ActiveRadiatorFluidLoop :> ThermalControlApparatus {
        perform action activeCooling : functional_features::RejectHeatViaActiveLoops;
    }

    part def RadioisotopeHeaterUnit :> ThermalControlApparatus {
        perform action survivalHeat : functional_features::ProvideCryogenicSurvivalHeating;
    }

    // Crew Cabin & Platform Structure Realizations
    part def UnpressurizedCockpitAndSeats :> CrewCabinApparatus {
        perform action unpressurizedCrew : functional_features::AccommodateUnpressurizedCrew;
        perform action manualDriving : functional_features::NavigateAstronautPiloted;
    }

    part def PressurizedHabitationModule :> CrewCabinApparatus {
        perform action mobileHabitation : functional_features::SupportMobileHabitationECLSS;
        perform action atmosphereControl : functional_features::ManageCabinAtmosphere;
        perform action hydrationAndWaste : functional_features::ManageCabinHydrationAndWaste;
    }

    part def UncrewedAvionicsDeck :> CrewCabinApparatus {
        perform action roboticOps : functional_features::OperateUncrewedPlatform;
        perform action autonomousNav : functional_features::NavigateAutonomous;
    }

    // Airlock & Ingress/Egress Realizations
    part def DualChamberCrewAirlock :> AirlockApparatus {
        perform action airlockIngressEgress : functional_features::ExecuteAirlockIngressEgress;
    }

    part def SuitportInterfaceModule :> AirlockApparatus {
        perform action suitportIngressEgress : functional_features::ExecuteAirlockIngressEgress;
    }

    part def NoAirlockModule :> AirlockApparatus;

    // Surface Handling Implement Realizations
    part def ArticulatedDexterousRoboticArm :> SurfaceImplementApparatus {
        perform action armManipulation : functional_features::ManipulateRoboticArm;
    }

    part def CargoTiltBedAndCrane :> SurfaceImplementApparatus {
        perform action loadCargo : functional_features::EngageAndLoadCargo;
        perform action offloadCargo : functional_features::OffloadAndDeployCargo;
        perform action umbilicalHookup : functional_features::ConnectInfrastructureUmbilical;
    }

    part def CivilDozerBladeAndBucket :> SurfaceImplementApparatus {
        perform action gradeRegolith : functional_features::GradeAndBermRegolith;
        perform action excavateRegolith : functional_features::ExcavateAndHaulRegolith;
        perform action compactSurface : functional_features::CompactAndStabilizeSurface;
    }

    part def NoSurfaceImplement :> SurfaceImplementApparatus {
        perform action idleManipulation : functional_features::IdleSurfaceManipulation;
    }

    // Scientific Payload Suite Realizations
    part def MastMountedSurveyCamera :> SciencePayloadApparatus {
        perform action surveyTerrain : functional_features::SurveySurfaceTerrain;
    }

    part def PercussiveVolatilesDrill :> SciencePayloadApparatus {
        perform action drillSubsurface : functional_features::ExecutePercussiveDrilling;
        perform action inSituSpectrometry : functional_features::ExecuteInSituSpectrometry;
    }

    part def OnboardAnalyticalLaboratory :> SciencePayloadApparatus {
        perform action processLabSamples : functional_features::ProcessOnboardLaboratorySamples;
    }

    part def NoSciencePayload :> SciencePayloadApparatus {
        perform action idleScience : functional_features::IdleScientificInvestigation;
    }

    // Sample Storage Vault Realizations
    part def AmbientSealedContainerBox :> SampleStorageApparatus {
        perform action ambientStorage : functional_features::PreserveAmbientSamples;
    }

    part def RefrigeratedSampleVault :> SampleStorageApparatus {
        perform action refrigeratedStorage : functional_features::PreserveRefrigeratedSamples;
    }

    part def ActiveCryogenicSampleFreezer :> SampleStorageApparatus {
        perform action cryogenicStorage : functional_features::PreserveCryogenicVolatiles;
    }

    part def NoStorageVault :> SampleStorageApparatus {
        perform action idleStorage : functional_features::IdleSamplePreservation;
    }

    // =========================================================================
    // 150% Reference Physical Architecture with SysML v2 Variation Points
    // =========================================================================
    part def SurfaceMobilityPlatform :> MassedComponent {
        // Mandatory Core Bus Subsystems
        part powerDistributionUnit : PowerDistributionUnit;
        part flightComputer : RadiationHardenedFlightComputer;
        part telecomUnit : SurfaceTelecomAndTrackingUnit;
        part chassisStructure : SpaceframeChassisStructure;

        // Running Gear Variation Point
        variation part runningGear {
            variant part wireMeshWheels : CompliantWireMeshWheels;
            variant part grouserWheels : RigidGrouserWheels;
            variant part dutyTracks : HeavyDutyTracks;
        }

        // Suspension System Variation Point
        variation part suspension {
            variant part rockerBogie : PassiveRockerBogieSuspension;
            variant part activeSuspension : ActiveHydropneumaticSuspension;
            variant part trailingArm : TrailingArmSuspension;
        }

        // Steering Mechanism Variation Point
        variation part steering {
            variant part fourWheelSteer : IndependentFourWheelSteeringMechanism;
            variant part skidSteer : SkidSteerMechanism;
            variant part articulatedSteer : ArticulatedChassisSteeringMechanism;
        }

        // Power Generation Source Variation Point
        variation part powerGenerationSource {
            variant part solarArray : DeployableSolarArrayWing;
            variant part fuelCell : RegenerativeFuelCellUnit;
            variant part nuclearInterface : SurfaceNuclearInterfaceModule;
        }

        // Thermal Control Hardware Variation Point
        variation part thermalControlHardware {
            variant part mliBlanket : MultiLayerInsulationBlanket;
            variant part activeRadiators : ActiveRadiatorFluidLoop;
            variant part rhuHeaters : RadioisotopeHeaterUnit;
        }

        // Crew Cabin Apparatus Variation Point
        variation part crewCabinModule {
            variant part unpressurizedCockpit : UnpressurizedCockpitAndSeats;
            variant part pressurizedHabitation : PressurizedHabitationModule;
            variant part uncrewedDeck : UncrewedAvionicsDeck;
        }

        // Airlock Apparatus Variation Point
        variation part airlockMechanism {
            variant part crewAirlock : DualChamberCrewAirlock;
            variant part suitportModule : SuitportInterfaceModule;
            variant part noAirlock : NoAirlockModule;
        }

        // Surface Handling Implement Variation Point
        variation part surfaceImplementModule {
            variant part roboticArm : ArticulatedDexterousRoboticArm;
            variant part cargoHandling : CargoTiltBedAndCrane;
            variant part civilImplement : CivilDozerBladeAndBucket;
            variant part noImplement : NoSurfaceImplement;
        }

        // Scientific Payload Suite Variation Point
        variation part sciencePayloadSuite {
            variant part surveyCamera : MastMountedSurveyCamera;
            variant part percussiveDrill : PercussiveVolatilesDrill;
            variant part analyticalLab : OnboardAnalyticalLaboratory;
            variant part noScienceSuite : NoSciencePayload;
        }

        // Sample Storage Vault Variation Point
        variation part sampleStorageVault {
            variant part ambientBox : AmbientSealedContainerBox;
            variant part refrigeratedVault : RefrigeratedSampleVault;
            variant part cryogenicFreezer : ActiveCryogenicSampleFreezer;
            variant part noVault : NoStorageVault;
        }
    }

    // =========================================================================
    // Mandatory Feature Bindings (#FeatureBinding)
    // =========================================================================

    // Running Gear Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGear::wireMeshWheels to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::compliantWireMeshWheels;
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGear::grouserWheels to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::rigidGrouserWheels;
    #FeatureBinding dependency from SurfaceMobilityPlatform::runningGear::dutyTracks to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::heavyDutyTracks;

    // Suspension Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspension::rockerBogie to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::passiveRockerBogie;
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspension::activeSuspension to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeHydropneumaticSuspension;
    #FeatureBinding dependency from SurfaceMobilityPlatform::suspension::trailingArm to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::trailingArmSuspension;

    // Steering Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::steering::fourWheelSteer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::independentFourWheelSteering;
    #FeatureBinding dependency from SurfaceMobilityPlatform::steering::skidSteer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::skidSteeringMechanism;
    #FeatureBinding dependency from SurfaceMobilityPlatform::steering::articulatedSteer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::articulatedChassisSteering;

    // Power Generation Source Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationSource::solarArray to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::deployableSolarArrayWing;
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationSource::fuelCell to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::regenerativeFuelCellUnit;
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerGenerationSource::nuclearInterface to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::surfaceNuclearInterfaceModule;

    // Thermal Control Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlHardware::mliBlanket to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::multiLayerInsulationBlanket;
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlHardware::activeRadiators to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeRadiatorFluidLoop;
    #FeatureBinding dependency from SurfaceMobilityPlatform::thermalControlHardware::rhuHeaters to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::radioisotopeHeaterUnit;

    // Crew Cabin Module Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewCabinModule::unpressurizedCockpit to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::unpressurizedCockpitAndSeats;
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewCabinModule::pressurizedHabitation to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::pressurizedHabitationModule;
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewCabinModule::uncrewedDeck to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::uncrewedAvionicsDeck;

    // Airlock Mechanism Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::airlockMechanism::crewAirlock to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::dualChamberCrewAirlock;
    #FeatureBinding dependency from SurfaceMobilityPlatform::airlockMechanism::suitportModule to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::suitportInterfaceModule;
    #FeatureBinding dependency from SurfaceMobilityPlatform::airlockMechanism::noAirlock to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noAirlockModule;

    // Surface Implement Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::roboticArm to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::articulatedDexterousRoboticArm;
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::cargoHandling to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::cargoTiltBedAndCrane;
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::civilImplement to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::civilDozerBladeAndBucket;
    #FeatureBinding dependency from SurfaceMobilityPlatform::surfaceImplementModule::noImplement to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noSurfaceImplement;

    // Science Payload Suite Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::surveyCamera to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::mastMountedSurveyCamera;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::percussiveDrill to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::percussiveVolatilesDrill;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::analyticalLab to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::onboardAnalyticalLaboratory;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayloadSuite::noScienceSuite to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noSciencePayload;

    // Sample Storage Vault Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::ambientBox to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::ambientSealedContainerBox;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::refrigeratedVault to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::refrigeratedSampleVault;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::cryogenicFreezer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::activeCryogenicSampleFreezer;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sampleStorageVault::noVault to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::noStorageVault;
}
