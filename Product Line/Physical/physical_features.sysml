package physical_features {
    private import PLEML::*;
    private import CoSMAPackage::*;
    private import functional_features::*;

    // =========================================================================
    // Canonical PLEML Feature Model for Physical Realization Alternatives
    // =========================================================================
    #featureModel occurrence def SurfaceMobilityPhysicalFeatureModel {
        doc /* Canonical PLEML Feature Model defining physical realization alternatives
               and hardware architectural variants for the Surface Mobility Product Line. */

        #featureTree occurrence physicalRealizationTree :> featureTrees {
            
            // -----------------------------------------------------------------
            // 1. Running Gear & Chassis Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence runningGearKind[1];
            #feature occurrence lightweightSortieChassis[0..1] :> runningGearKind default null {
                doc /* High-ground-clearance suspension with compliant mesh wheels for agile sortie rover. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Asnani, V., Delap, D., & Creager, C. (2009). The Development of Wheels for the Lunar Roving Vehicle. NASA/TM-2009-215798, NTRS ID: 20100000019. https://ntrs.nasa.gov/api/citations/20100000019/downloads/20100000019.pdf";
            }
            #feature occurrence multiAxleHabitationChassis[0..1] :> runningGearKind default null {
                doc /* Heavy-duty, multi-axle independent suspension for long-range pressurized mobile habitat. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Bluethmann, B., Herrera, E., Hulse, A., et al. (2010). An active suspension system for lunar crew mobility. 2010 IEEE Aerospace Conference. https://doi.org/10.1109/AERO.2010.5446895";
            }
            #feature occurrence heavyCargoHaulerChassis[0..1] :> runningGearKind default null {
                doc /* Multi-wheel all-wheel-drive platform with high tractive effort for modular cargo. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Wilcox, B. H. (2011). ATHLETE: A cargo-handling vehicle for solar system exploration. 2011 IEEE Aerospace Conference. https://doi.org/10.1109/AERO.2011.5747494";
            }
            #feature occurrence highTractionConstructionChassis[0..1] :> runningGearKind default null {
                doc /* Ultra-high tractive flotation chassis optimized for regolith earthmoving and grading. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., Cox, R. E., Ebert, T., Smith, J. D., Schuler, J. M., & Nick, A. J. (2013). Regolith Advanced Surface Systems Operations Robot (RASSOR). 2013 IEEE Aerospace Conference. https://doi.org/10.1109/AERO.2013.6497341";
            }
            #feature occurrence roboticProspectingChassis[0..1] :> runningGearKind default null {
                doc /* Articulated suspension chassis tailored for steep crater descent and robotic prospecting. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Matthews, J., & Nesnas, I. A. D. (2012). On the design of the Axel and DuAxel rovers for extreme terrain exploration. 2012 IEEE Aerospace Conference. https://doi.org/10.1109/AERO.2012.6187039";
            }

            // -----------------------------------------------------------------
            // 2. Navigation, Avionics & Control Suite Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence controlSuiteKind[1];
            #feature occurrence crewManualCockpitSuite[0..1] :> controlSuiteKind default null {
                doc /* Manual cockpit controls, steering yoke, and primary flight/driving displays. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Johnson Space Center (1975). Apollo Program Summary Report. NASA-TM-X-68725 / JSC-09423, Section 4.8.2 Lunar Roving Vehicle. https://ntrs.nasa.gov/api/citations/19750013242/downloads/19750013242.pdf";
            }
            #feature occurrence autonomousGNCSensorSuite[0..1] :> controlSuiteKind default null {
                doc /* Stereo navigation cameras, flash LIDAR, hazard detection, and autonomous compute unit. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Toupet, O., Ono, M., Del Sesto, T. S., Maimone, M. W., & McHenry, M. M. (2025). Enhanced Autonomous Navigation on the Perseverance Mars Rover. IEEE Transactions on Field Robotics. https://doi.org/10.1109/TFR.2025.3636366";
            }
            #feature occurrence teleoperationAvionicsSuite[0..1] :> controlSuiteKind default null {
                doc /* High-gain communication antenna, low-latency video feed, and remote teleoperation receiver. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Walker, M., et al. (2018). Quantifying operational constraints of low-latency telerobotics for planetary surface operations. 2018 IEEE Aerospace Conference. https://doi.org/10.1109/AERO.2018.8396673";
            }

            // -----------------------------------------------------------------
            // 3. Crew Accommodation & Environmental Protection Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence crewAccommodationKind[0..1];
            #feature occurrence unpressurizedCrewStation[0..1] :> crewAccommodationKind default null {
                doc /* Dust-tolerant external seating, restraint harnesses, and spacesuit umbilical connections. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Johnson Space Center (1975). Apollo Program Summary Report. NASA-TM-X-68725 / JSC-09423, Section 4.8.2 Lunar Roving Vehicle. https://ntrs.nasa.gov/api/citations/19750013242/downloads/19750013242.pdf";
            }
            #feature occurrence pressurizedHabitationModule[0..1] :> crewAccommodationKind default null {
                doc /* Atmospheric pressure vessel shell, closed-loop ECLSS, bunks, galley, and hygiene facilities. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Stambaugh, I. C., Baccus, S., Naids, A. J., Borrego, M., et al. (2012). Environmental Controls and Life Support System (ECLSS) Design for a Multi-Mission Space Exploration Vehicle (MMSEV). NASA-TM / JSC-CN-27499, NTRS ID: 20120016969. https://ntrs.nasa.gov/api/citations/20120016969/downloads/20120016969.pdf";
            }

            // -----------------------------------------------------------------
            // 4. Surface Ingress / Egress Mechanism Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence accessMechanismKind[0..1];
            #feature occurrence openBoardingSteps[0..1] :> accessMechanismKind default null {
                doc /* Exterior ladder, boarding stirrups, and grab handles for suited astronauts. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Johnson Space Center (1975). Apollo Program Summary Report. NASA-TM-X-68725 / JSC-09423, Section 4.8.2 Lunar Roving Vehicle. https://ntrs.nasa.gov/api/citations/19750013242/downloads/19750013242.pdf";
            }
            #feature occurrence suitportAirlockModule[0..1] :> accessMechanismKind default null {
                doc /* Dual suitport docking interfaces and compact depressurizable airlock with dust mitigation. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Boyle, R. M., et al. (2012). Human Pressurized Space Suit Donning Tests with the Marman Clamp and Pneumatic Flipper Suitport Concepts. NASA-TM-2012-217361, NTRS ID: 20120011640. https://ntrs.nasa.gov/api/citations/20120011640/downloads/20120011640.pdf";
            }

            // -----------------------------------------------------------------
            // 5. Payload & Logistics Handling Apparatus Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence cargoHandlingToolKind[0..1];
            #feature occurrence sampleRackAndCarrierBracket[0..1] :> cargoHandlingToolKind default null {
                doc /* Exterior sample container racks, EVA hand tool brackets, and sensor mounts. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Johnson Space Center (1975). Apollo Program Summary Report. NASA-TM-X-68725 / JSC-09423, Section 3.3 Lunar Surface Science Equipment. https://ntrs.nasa.gov/api/citations/19750013242/downloads/19750013242.pdf";
            }
            #feature occurrence automatedPalletBed[0..1] :> cargoHandlingToolKind default null {
                doc /* Roller cargo bed with automated tie-down latches and tilt offloading actuator. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Wilcox, B. H. (2011). ATHLETE: A cargo-handling vehicle for solar system exploration. 2011 IEEE Aerospace Conference. https://doi.org/10.1109/AERO.2011.5747494";
            }
            #feature occurrence heavyLanderCraneAndUmbilicalCoupler[0..1] :> cargoHandlingToolKind default null {
                doc /* Articulated boom hoist crane, offloading ramps, and automated utility umbilical coupling. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Jefferies, S. A., Doggett, W. R., Chrone, J., et al. (2010). Lunar Lander Offloading Operations Using a Heavy-Lift Lunar Surface Manipulator System. AIAA SPACE 2010, NASA NTRS ID: 20100033143. https://ntrs.nasa.gov/api/citations/20100033143/downloads/20100033143.pdf";
            }
            #feature occurrence earthmovingBladeAndCompactor[0..1] :> cargoHandlingToolKind default null {
                doc /* Front-mounted dozer grading blade, rear ripper tines, and surface compaction drum. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Mueller, R. P., Wilkinson, R. A., Gallo, C. A., Nick, A. J., Schuler, J. M., & King, R. H. (2013). Lightweight Bulldozer Attachment for Construction and Excavation on the Lunar Surface. NASA-TM, NTRS ID: 20130012987. https://ntrs.nasa.gov/api/citations/20130012987/downloads/20130012987.pdf";
            }

            // -----------------------------------------------------------------
            // 6. Scientific & Analytical Payload Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence sciencePayloadKind[0..1];
            #feature occurrence geologicalHandToolAndSampleBinSuite[0..1] :> sciencePayloadKind default null {
                doc /* Field geology tool set, regolith tongs, core sample tubes, and ambient sample bins. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "NASA Johnson Space Center (1975). Apollo Program Summary Report. NASA-TM-X-68725 / JSC-09423, Section 3.3 Lunar Surface Science Equipment. https://ntrs.nasa.gov/api/citations/19750013242/downloads/19750013242.pdf";
            }
            #feature occurrence rotaryPercussiveCryoDrill[0..1] :> sciencePayloadKind default null {
                doc /* 1-meter rotary-percussive drill assembly with ice-core bit and cuttings transfer. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Zacny, K., Chu, P., Vendiola, V., Paulsen, G., et al. (2025). TRIDENT Ice Mining Drill for Lunar Volatile Prospecting for PRIME-1 and VIPER Missions. The Planetary Science Journal, 6(12), 297. https://doi.org/10.3847/PSJ/ae0b51";
            }
            #feature occurrence cryogenicFreezerContainment[0..1] :> sciencePayloadKind default null {
                doc /* Actively cooled sub-40 K hermetically sealed sample vault for volatile preservation. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 2;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Stewart, E., Silaire, C., Khan, F., & Schunk, G. (2025). FROSTE: Designing a Thermal Control System for Cryogenic Lunar Sample Return. NASA Marshall Space Flight Center, TFAWS 2025. https://tfaws.nasa.gov/tfaws25/proceedings/";
            }
            #feature occurrence inSituAnalyticalSpectrometerSuite[0..1] :> sciencePayloadKind default null {
                doc /* Neutron spectrometer, near-infrared spectrometer, and mass spectrometer sensor package. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 4;
                attribute citationEvidence : ScalarValues::String = "Aguilar Ayala, R., Captain, J. E., Smith, J. T., et al. (2025). VIPER's Mass Spectrometer Observing Lunar Operations (MSolo). The Planetary Science Journal, 6(11), 277. https://doi.org/10.3847/psj/ae0a4e";
            }
            #feature occurrence onboardGloveboxAnalyticalStation[0..1] :> sciencePayloadKind default null {
                doc /* Pressurized cabin glovebox workstation, optical microscope, and sample triage instrumentation. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 4;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Sutliff, T. J., Otero, A. M., & Urban, D. L. (2002). Combustion Research Aboard the ISS Utilizing the Combustion Integrated Rack and Microgravity Science Glovebox. NASA/TM-2002-211998, GovInfo PURL: LPS38883. https://www.govinfo.gov/content/pkg/GOVPUB-NAS1_15-PURL-LPS38883/pdf/GOVPUB-NAS1_15-PURL-LPS38883.pdf";
            }

            // -----------------------------------------------------------------
            // 7. Power & Thermal Management Kind Variation Point
            // -----------------------------------------------------------------
            #feature occurrence powerThermalKind[1];
            #feature occurrence solarTrackingArrayAndRegenerativeFuelCell[0..1] :> powerThermalKind default null {
                doc /* Articulated solar tracking mast with regenerative fuel cell / secondary battery storage. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Bents, D. J. (2009). Lunar Regenerative Fuel Cell (RFC) Reliability Testing for Assured Mission Success. NASA/TM-2009-215502, NTRS ID: 20090013280. https://ntrs.nasa.gov/api/citations/20090013280/downloads/20090013280.pdf";
            }
            #feature occurrence cryogenicBatteryAndActiveThermalControl[0..1] :> powerThermalKind default null {
                doc /* Deep cryogenic battery bank, variable conductance heat pipes, and active loop heaters for PSR survival. */
                attribute :>> bindingTime = LifeCycleKind::Production;

                // Correctness Rubric Metadata (Grades 1 to 4)
                attribute trlEvidenceGrade : ScalarValues::Integer = 3;
                attribute applicabilityGrade : ScalarValues::Integer = 3;
                attribute citationEvidence : ScalarValues::String = "Marcus, B. D. (1972). Theory and design of variable conductance heat pipes. NASA-CR-2018, TRW Systems Group, NTRS ID: 19720016303. https://ntrs.nasa.gov/api/citations/19720016303/downloads/19720016303.pdf";
            }
        }
    }

    // =========================================================================
    // Abstract Technical Components
    // =========================================================================
    abstract part def RunningGearChassis :> TechnicalComponent;
    abstract part def NavigationControlSuite :> TechnicalComponent;
    abstract part def CrewAccommodationModule :> TechnicalComponent;
    abstract part def SurfaceAccessMechanism :> TechnicalComponent;
    abstract part def CargoHandlingApparatus :> TechnicalComponent;
    abstract part def SciencePayloadApparatus :> TechnicalComponent;
    abstract part def PowerThermalSubsystem :> TechnicalComponent;

    // =========================================================================
    // Concrete Physical Part Definitions with Functional Allocations (perform)
    // =========================================================================

    // Running Gear & Chassis Realizations
    part def LightweightSortieChassis :> RunningGearChassis {
        perform action sortieLocomotion : functional_features::ExecuteLocalSortieMobility;
    }

    part def MultiAxleHabitationChassis :> RunningGearChassis {
        perform action habitationLocomotion : functional_features::ExecuteRegionalHabitationMobility;
    }

    part def HeavyCargoHaulerChassis :> RunningGearChassis {
        perform action haulageLocomotion : functional_features::ExecuteHeavyCargoHaulageMobility;
    }

    part def HighTractionConstructionChassis :> RunningGearChassis {
        perform action civilLocomotion : functional_features::ExecuteCivilTerrainManipulationMobility;
    }

    part def RoboticProspectingChassis :> RunningGearChassis {
        perform action prospectingLocomotion : functional_features::ExecuteRoboticProspectingMobility;
    }

    // Navigation, Avionics & Control Realizations
    part def CrewManualCockpitSuite :> NavigationControlSuite {
        perform action directPiloting : functional_features::NavigateViaCrewManualPiloting;
    }

    part def AutonomousGNCSensorSuite :> NavigationControlSuite {
        perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
    }

    part def TeleoperationAvionicsSuite :> NavigationControlSuite {
        perform action teleoperationDriving : functional_features::NavigateViaRemoteTeleoperation;
    }

    // Crew Accommodation Realizations
    part def UnpressurizedCrewStation :> CrewAccommodationModule {
        perform action openEVASupport : functional_features::SupportUnpressurizedCrewEVA;
    }

    part def PressurizedHabitationModule :> CrewAccommodationModule {
        perform action cabinHabitation : functional_features::SustainPressurizedCabinHabitation;
    }

    // Surface Ingress / Egress Realizations
    part def OpenBoardingSteps :> SurfaceAccessMechanism {
        perform action stepMounting : functional_features::IngressEgressUnpressurizedStation;
    }

    part def SuitportAirlockModule :> SurfaceAccessMechanism {
        perform action airlockSuitportAccess : functional_features::IngressEgressPressurizedAirlockSuitport;
    }

    // Cargo & Handling Realizations
    part def SampleRackAndCarrierBracket :> CargoHandlingApparatus {
        perform action lightCarriage : functional_features::TransportLightToolsAndSamples;
    }

    part def AutomatedPalletBed :> CargoHandlingApparatus {
        perform action palletStowage : functional_features::TransferAndStowPalletizedCargo;
    }

    part def HeavyLanderCraneAndUmbilicalCoupler :> CargoHandlingApparatus {
        perform action heavyOffloadAndConnect : functional_features::OffloadHeavyAssetAndConnectUmbilicals;
    }

    part def EarthmovingBladeAndCompactor :> CargoHandlingApparatus {
        perform action regolithModification : functional_features::ExcavateGradeAndCompactRegolith;
    }

    // Science & Analytical Realizations
    part def GeologicalHandToolAndSampleBinSuite :> SciencePayloadApparatus {
        perform action sampleRetrieval : functional_features::CollectSurfaceGeologicalSamples;
    }

    part def RotaryPercussiveCryoDrill :> SciencePayloadApparatus {
        perform action subDrilling : functional_features::DrillDeepSubsurfaceCryogenicCore;
    }

    part def CryogenicFreezerContainment :> SciencePayloadApparatus {
        perform action cryogenicVault : functional_features::PreserveCryogenicVolatileSamples;
    }

    part def InSituAnalyticalSpectrometerSuite :> SciencePayloadApparatus {
        perform action spectrometryAnalysis : functional_features::PerformInSituAnalyticalSpectrometry;
    }

    part def OnboardGloveboxAnalyticalStation :> SciencePayloadApparatus {
        perform action labTriage : functional_features::TriageAndAnalyzeSamplesInOnboardLab;
    }

    // Power & Thermal Realizations
    part def SolarTrackingArrayAndRegenerativeFuelCell :> PowerThermalSubsystem;

    part def CryogenicBatteryAndActiveThermalControl :> PowerThermalSubsystem {
        perform action psrThermalSurvival : functional_features::ExecuteExtremeColdPSRMobility;
    }

    // =========================================================================
    // 150% Reference Physical Architecture with SysML v2 Variation Points
    // =========================================================================
    part def SurfaceMobilityPlatform :> MassedComponent {
        doc /* 150% reference physical platform encapsulating all hardware architectural
               realization alternatives across the surface mobility vehicle family. */

        variation part mobilityRunningGear {
            variant part sortieChassis : LightweightSortieChassis;
            variant part habitationChassis : MultiAxleHabitationChassis;
            variant part haulerChassis : HeavyCargoHaulerChassis;
            variant part constructionChassis : HighTractionConstructionChassis;
            variant part prospectingChassis : RoboticProspectingChassis;
        }

        variation part controlSuite {
            variant part manualCockpit : CrewManualCockpitSuite;
            variant part autonomousGNC : AutonomousGNCSensorSuite;
            variant part teleopAvionics : TeleoperationAvionicsSuite;
        }

        variation part crewAccommodation {
            variant part unpressurizedStation : UnpressurizedCrewStation;
            variant part pressurizedCabin : PressurizedHabitationModule;
        }

        variation part accessMechanism {
            variant part boardingSteps : OpenBoardingSteps;
            variant part suitportAirlock : SuitportAirlockModule;
        }

        variation part cargoHandling {
            variant part lightCarrier : SampleRackAndCarrierBracket;
            variant part palletBed : AutomatedPalletBed;
            variant part heavyCrane : HeavyLanderCraneAndUmbilicalCoupler;
            variant part earthmovingBlade : EarthmovingBladeAndCompactor;
        }

        variation part sciencePayload {
            variant part samplingSuite : GeologicalHandToolAndSampleBinSuite;
            variant part cryoDrill : RotaryPercussiveCryoDrill;
            variant part cryoFreezer : CryogenicFreezerContainment;
            variant part spectrometerSuite : InSituAnalyticalSpectrometerSuite;
            variant part onboardGlovebox : OnboardGloveboxAnalyticalStation;
        }

        variation part powerThermal {
            variant part solarTracking : SolarTrackingArrayAndRegenerativeFuelCell;
            variant part cryoPowerThermal : CryogenicBatteryAndActiveThermalControl;
        }
    }

    // =========================================================================
    // Mandatory Feature Bindings (#FeatureBinding)
    // =========================================================================

    // Running Gear Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::mobilityRunningGear::sortieChassis to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::lightweightSortieChassis;
    #FeatureBinding dependency from SurfaceMobilityPlatform::mobilityRunningGear::habitationChassis to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::multiAxleHabitationChassis;
    #FeatureBinding dependency from SurfaceMobilityPlatform::mobilityRunningGear::haulerChassis to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::heavyCargoHaulerChassis;
    #FeatureBinding dependency from SurfaceMobilityPlatform::mobilityRunningGear::constructionChassis to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::highTractionConstructionChassis;
    #FeatureBinding dependency from SurfaceMobilityPlatform::mobilityRunningGear::prospectingChassis to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::roboticProspectingChassis;

    // Navigation & Control Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::controlSuite::manualCockpit to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::crewManualCockpitSuite;
    #FeatureBinding dependency from SurfaceMobilityPlatform::controlSuite::autonomousGNC to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::autonomousGNCSensorSuite;
    #FeatureBinding dependency from SurfaceMobilityPlatform::controlSuite::teleopAvionics to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::teleoperationAvionicsSuite;

    // Crew Accommodation Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewAccommodation::unpressurizedStation to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::unpressurizedCrewStation;
    #FeatureBinding dependency from SurfaceMobilityPlatform::crewAccommodation::pressurizedCabin to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::pressurizedHabitationModule;

    // Access Mechanism Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::accessMechanism::boardingSteps to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::openBoardingSteps;
    #FeatureBinding dependency from SurfaceMobilityPlatform::accessMechanism::suitportAirlock to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::suitportAirlockModule;

    // Cargo Handling Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::cargoHandling::lightCarrier to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::sampleRackAndCarrierBracket;
    #FeatureBinding dependency from SurfaceMobilityPlatform::cargoHandling::palletBed to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::automatedPalletBed;
    #FeatureBinding dependency from SurfaceMobilityPlatform::cargoHandling::heavyCrane to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::heavyLanderCraneAndUmbilicalCoupler;
    #FeatureBinding dependency from SurfaceMobilityPlatform::cargoHandling::earthmovingBlade to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::earthmovingBladeAndCompactor;

    // Science Payload Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayload::samplingSuite to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::geologicalHandToolAndSampleBinSuite;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayload::cryoDrill to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::rotaryPercussiveCryoDrill;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayload::cryoFreezer to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::cryogenicFreezerContainment;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayload::spectrometerSuite to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::inSituAnalyticalSpectrometerSuite;
    #FeatureBinding dependency from SurfaceMobilityPlatform::sciencePayload::onboardGlovebox to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::onboardGloveboxAnalyticalStation;

    // Power & Thermal Bindings
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerThermal::solarTracking to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::solarTrackingArrayAndRegenerativeFuelCell;
    #FeatureBinding dependency from SurfaceMobilityPlatform::powerThermal::cryoPowerThermal to SurfaceMobilityPhysicalFeatureModel::physicalRealizationTree::cryogenicBatteryAndActiveThermalControl;
}
