package OperationsDefinitions {

    private import CoSMAPackage::*;
    private import CoSMAQuantitiesAndUnitsPackage::*;
    private import MoonToMarsUseCases::*;
    private import MoonToMarsCapabilities::*;
    private import MoonToMarsObjectives::*;
    private import SubArchitecturePurpose::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    item def ExplorationSite {
        doc /* Designated scientific exploration site on the lunar surface. */
        attribute walkBackPossible : Boolean;
    }

    item def LogisticsSite {
        doc /* Designated surface location for logistics operations, such as lander landing zones and asset deployment sites. */
    }

    item def SurfaceCargoPayload {
        doc /* Cargo or infrastructure asset to be transported and deployed across the lunar surface. */
    }


    use case def BasicCrewedScientificTraverse :> OperationalScenario {        
        subject crewedVehicle : VehicleMember;
        actor astronaut : Controller;
  

        requirement ScienceCharacterization :> SubArchitecturePurpose::MobilitySubArchitecture.'AS-01 LM' :> goals {
            doc /* Leverage astronauts to conduct scientific exploration of the lunar surface for lunar environmental effects */
        }

        requirement GeologicCharacterization :> SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' :> goals {
            doc /* Leverage astronauts to conduct scientific exploration of the lunar surface for geological studies */
        }

        requirement LocalMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' :> goals {
            doc /* Demonstrate the capabilities of the lunar surface mobility system locally */
        }

        use case excursionInSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::excursionsInSouthPole :> referredUses;



        // Traverse configuration and state parameters
        attribute isAutonomousNavigation : Boolean;
        attribute safetyMarginsCrossed : Boolean;
        ref item designatedSites : ExplorationSite[*];

        // =========================================================================
        // Action Flow: Basic Crewed Scientific Traverse
        // =========================================================================

        first start;

        then action selectPositioningMode if isAutonomousNavigation {
            action positionVehicleAutonomously {
                doc /* Position the vehicle close to the astronauts autonomously. */
            }
        } else {
            action positionVehicleViaTeleoperation {
                doc /* Position the vehicle close to the astronauts through teleoperation. */
            }
        }

        then action ingressVehicleInSpacesuits {
            doc /* Astronauts get on the vehicle in their spacesuits. */
        }

        then action siteExplorationLoop for site in designatedSites {
            action travelToDesignatedSite {
                doc /* Astronauts travel to a designated site where they can walk-back. */
            }

            then action retrieveSamples {
                doc /* Retrieve lunar geological samples at the designated site. */
            }

            then action conductScientificExperiments {
                doc /* Conduct scientific experiments at the designated site. */
            }

            then action checkSafetyLimits if safetyMarginsCrossed {
                action ceaseSiteVisits {
                    doc /* Life support system safety margins crossed; exit site exploration loop early. */
                }
            }
        }

        then action returnToHabitat {
            doc /* Vehicle returns the astronauts to their habitat (either lunar lander or established habitat). */
        }

    } 

    use case def BasicCrewedUtilityTraverse :> OperationalScenario{

        subject crewedVehicle : VehicleMember;
        actor astronaut : Controller;

        requirement HabitationDevelopment :> SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' :> goals {
            doc /* Leverage astronauts to support the depleoyment of habitation and infrastructure assets */
        }

        use case assetDeployment :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::setupUtilization :> referredUses;
        use case repairDeployment :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::deploymentRepairAssets :> referredUses;

        // Traverse configuration and state parameters
        attribute isAutonomousNavigation : Boolean;
        attribute safetyMarginsCrossed : Boolean;
        ref item designatedSites : ExplorationSite[*];

        // =========================================================================
        // Action Flow: Basic Crewed Utility Traverse
        // =========================================================================

        first start;

        then action selectPositioningMode if isAutonomousNavigation {
            action positionVehicleAutonomously {
                doc /* Position the vehicle close to the astronauts autonomously. */
            }
        } else {
            action positionVehicleViaTeleoperation {
                doc /* Position the vehicle close to the astronauts through teleoperation. */
            }
        }

        then action deployEquipment {
            doc /* Astronauts deploy their equipment. */
        }

        then action ingressVehicleInSpacesuits {
            doc /* Astronauts get on the vehicle in their spacesuits. */
        }

        then action utilityServiceLoop for site in designatedSites {
            action travelToDesignatedSite {
                doc /* Astronauts travel to a designated site where they can walk-back. */
            }

            then action deployConfigureRepairInfrastructure {
                doc /* Deploy, configure and setup repair or other infrastructure elements. */
            }

            then action checkSafetyLimits if safetyMarginsCrossed {
                action ceaseSiteVisits {
                    doc /* Life support system safety margins crossed; exit site visits early. */
                }
            }
        }

        then action returnToHabitat {
            doc /* Vehicle returns the astronauts to their habitat (either lunar lander or established habitat). */
        }
    }

    use case def ExtendedCrewedScientificTraverse :> OperationalScenario {

        subject crewedVehicle : VehicleMember;
        actor astronaut : Controller;

        requirement <'AS-01 LM'> ScienceCharacterization :> SubArchitecturePurpose::MobilitySubArchitecture.'AS-01 LM' :> goals {
            doc /* Leverage astronauts to conduct scientific exploration and characterization of the lunar surface environment. */
        }

        requirement <'LPS-02 LM'> GeologicCharacterization :> SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' :> goals {
            doc /* Conduct geological field studies and in-situ sample investigations across varied lunar terrains. */
        }

        requirement <'LI-06 L'> GlobalMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' :> goals {
            doc /* Demonstrate extended-duration multi-day mobility and habitation capabilities on the lunar surface. */
        }

        requirement <'TH-03 L'> HabitabilityAndExploration :> SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' :> goals {
            doc /* Allow crew to live, operate, and conduct sustained scientific exploration on the lunar surface. */
        }

        use case mobileHabitation :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::mobileHabitation :> referredUses;
        use case regionalExcursion :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::excursionsOutofSouthPole :> referredUses;

        // Traverse configuration and state parameters
        attribute isAutonomousNavigation : Boolean;
        attribute safetyMarginsCrossed : Boolean;
        ref item designatedSites : ExplorationSite[*];

        // =========================================================================
        // Action Flow: Extended Crewed Scientific Traverse (Multi-Day Exploration)
        // =========================================================================

        first start;

        // Phase 1: Pre-Traverse Expedition Preparation & Crew Ingress
        then action prepareExpeditionAndIngress {
            doc /* Pre-departure outfitting and crew ingress into the pressurized mobility platform. */

            action configureVehicleSystems {
                doc /* Initialize cabin life support (ECLSS), power storage, communications, and science payload bays. */
            }

            then action selectPositioningMode if isAutonomousNavigation {
                action positionVehicleAutonomously {
                    doc /* Position the vehicle close to the departure airlock autonomously. */
                }
            } else {
                action positionVehicleViaTeleoperation {
                    doc /* Position the vehicle close to the departure airlock through teleoperation. */
                }
            }

            then action ingressVehicle {
                doc /* Astronauts ingress the pressurized vehicle cabin in shirt-sleeves or via suitport docking. */
            }

            then action sealCabinAndVerifyPressure {
                doc /* Close and seal hatches, verify cabin atmospheric integrity and environmental health. */
            }
        }

        // Phase 2: Multi-Day Exploration Traverse across Designated Science Sites
        then action multiDayExplorationLoop for site in designatedSites {
            doc /* Daily operational cycle covering intravehicular living, transit, surface EVA, and onboard science. */

            // Intravehicular Habitation: Morning Routine
            action conductMorningHabitationRoutine {
                doc /* Daily crew morning wake-up, personal hygiene, and biological sustenance inside the vehicle. */

                action crewAwakeningAndHygiene {
                    doc /* Astronauts awaken, perform personal grooming, and use the hygiene / waste management (bathroom) facility. */
                }

                then action prepareAndConsumeBreakfast {
                    doc /* Astronauts prepare rehydrated food and consume breakfast with required daily caloric and hydration intake. */
                }

                then action verifyECLSSAndVehicleStatus {
                    doc /* Verify cabin O2/CO2 levels, potable water reserves, battery state of charge, and thermal control. */
                }

                then action conductDailyPlanningBriefing {
                    doc /* Coordinate traverse waypoints, daily science goals, and EVA timelines with Earth / ground control. */
                }
            }

            // Surface Transit between Exploration Sites
            then action travelToDesignatedSite {
                doc /* Drive or autonomously navigate the mobility platform across lunar terrain to the next designated site. */

                action navigateTraverseSegment if isAutonomousNavigation {
                    action autonomousPathNavigation {
                        doc /* Vehicle executes autonomous path planning, hazard avoidance, and terrain navigation. */
                    }
                } else {
                    action crewPilotedNavigation {
                        doc /* Astronaut manually drives the rover through forward-looking cameras and cockpit controls. */
                    }
                }
            }

            // Site Arrival & Extravehicular Activity (Disembark)
            then action executeSurfaceExplorationEVA {
                doc /* Crew disembarks the mobility platform to conduct extravehicular field exploration and sampling. */

                action donSpacesuitsAndPrebreathe {
                    doc /* Don extravehicular spacesuits, initiate suit prebreathe protocol, and verify suit telemetry. */
                }

                then action depressurizeAirlockAndEgress {
                    doc /* Depressurize the airlock or suitlock and disembark vehicle onto the lunar surface. */
                }

                then action retrieveGeologicalSamples {
                    doc /* Collect regolith cores, rock fragments, and volatile-bearing samples using geology tools. */
                }

                then action deploySurfaceScientificInstruments {
                    doc /* Set up field monitoring instruments, seismic sensors, and geophysical experiment stations. */
                }

                then action ingressVehicleAndRepressurize {
                    doc /* Astronauts re-embark the vehicle via airlock/suitport, perform dust mitigation/vacuuming, and repressurize. */
                }

                then action doffSpacesuitsAndStow {
                    doc /* Doff spacesuits, connect to charging/drying umbilicals, and transition back to shirt-sleeve environment. */
                }
            }

            // Intravehicular Science and Sample Processing
            then action conductOnboardScientificProcessing {
                doc /* Perform experiments and process geological samples within the vehicle's onboard laboratory work area. */

                action triageAndCatalogSamples {
                    doc /* Photograph, weigh, visually inspect, and catalog collected geological samples in the glovebox. */
                }

                then action processAndAnalyzeSamplesOnboard {
                    doc /* Perform preliminary spectrometry, petrology, volatile extraction, or microscopy using onboard analytical equipment. */
                }

                then action preserveAndStowSamples {
                    doc /* Hermetically seal, label, and securely stow processed samples into dedicated temperature-controlled containment. */
                }

                then action conductOnboardEquipmentExperiments {
                    doc /* Execute ongoing environmental monitoring, human physiology measurements, or physical science experiments on onboard payload racks. */
                }
            }

            // Intravehicular Habitation: Evening Routine & Vehicle Maintenance
            then action conductEveningHabitationRoutine {
                doc /* Evening intravehicular living activities, systems maintenance, and crew rest. */

                action prepareAndConsumeDinner {
                    doc /* Astronauts prepare and consume evening meal, record dietary intake, and socialize. */
                }

                then action eveningHygieneAndWasteManagement {
                    doc /* Astronauts use the onboard waste management / bathroom facility and perform personal hygiene routines. */
                }

                then action downlinkScienceDataAndTelemetry {
                    doc /* Transmit high-bandwidth scientific findings, analytical data, imagery, and engineering telemetry to Earth ground control. */
                }

                then action rechargeVehicleAndLifeSupportMaintenance {
                    doc /* Connect vehicle to solar/fission surface power or battery recharge mode; regenerate CO2 scrubbers and water recycling loops. */
                }

                then action crewSleepPeriod {
                    doc /* Crew enters rest/sleep quarters while vehicle maintains automated cabin environmental control and fault management. */
                }
            }

            // Safety and Consumable Health Check
            then action checkSafetyLimits if safetyMarginsCrossed {
                action ceaseExplorationAndInitiateReturn {
                    doc /* Life support, battery power, or thermal safety margins crossed; terminate remaining site exploration and return immediately. */
                }
            }
        }

        // Phase 3: Expedition Return and Demobilization
        then action returnToPrimaryHabitat {
            doc /* Vehicle returns the astronauts to their primary habitat (lunar lander or established surface base). */
        }

        then action finalExpeditionDebarkAndTransfer {
            doc /* Crew disembarks vehicle into base habitat and transfers curated samples and research datasets. */
        }
    }

    use case def BasicLogisticsTransport :> OperationalScenario {
        subject uncrewedVehicle : VehicleMember;
        actor autonomousOps : Controller;
        
        requirement <'TH-03 L'> HabitabilityAndExploration :> SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' :> goals {
            doc /* Allow crew to live, operate, and conduct sustained scientific exploration on the lunar surface. */
        }

        requirement <'LI-08 L'> AutonomousConstruction :> SubArchitecturePurpose::MobilitySubArchitecture.'LI-08 L' :> goals {
            doc /* Moving resources on the lunar surface supports the construction of artifacts that support sustained presence */    
        }


        requirement <'LI-09 L'> EnvironmentalMonitoringDeployment :> SubArchitecturePurpose::MobilitySubArchitecture.'LI-09 L' :> goals {
            doc /* Supports the deployment of assets that support the monitoring capability */    
        }

        use case SmallCargoUnloading :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::smallCargoUnloading :> referredUses;
        use case LargeCargoUnloading :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::largeCargoUnloading :> referredUses;
        use case relocationinSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::relocationinSouthPole :> referredUses;
        use case setupUtilization :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::setupUtilization :> referredUses;
        use case deploymentRepairAssets :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::deploymentRepairAssets :> referredUses;

        // Operational parameters and state configuration
        attribute supportInfrastructureSetup : Boolean;
        attribute isAutonomousNavigation : Boolean;
        ref item landerSite : LogisticsSite;
        ref item destinationSite : LogisticsSite;
        ref item cargoAsset : SurfaceCargoPayload;

        // =========================================================================
        // Action Flow: Basic Logistics Transport Operations
        // =========================================================================

        first start;

        // Phase 1: Transit to Lander and Positioning
        then action reachLander {
            doc /* Autonomous mobility platform transits across the surface to reach the cargo lander. */

            action navigateToLanderSite {
                doc /* Platform autonomously navigates across lunar terrain from initial staging point to the lander vicinity. */
            }

            then action approachAndAlignWithLander {
                doc /* Platform conducts precision approach and aligns its loading deck with the lander cargo interface. */
            }
        }

        // Phase 2: Cargo Interface Engagement and Loading
        then action engageAndLoadCargo {
            doc /* Engage loading mechanisms to acquire, transfer, and secure the cargo from the lander. */

            action engageLoadingMechanism {
                doc /* Actuate and couple mechanical, lifting, or handling mechanisms with the lander cargo payload. */
            }

            then action transferCargoToPlatform {
                doc /* Offload cargo payload from the lander and transfer it onto the mobility platform payload bed. */
            }

            then action securePayloadAndVerifyRestraints {
                doc /* Lock payload tie-downs and restraints, and verify center of mass and load stability for transit. */
            }
        }

        // Phase 3: Cargo Transit to Target Destination
        then action moveCargoToDestination {
            doc /* Transport the secured cargo across lunar terrain to the specified deployment location. */

            action transitToTargetLocation {
                doc /* Execute surface transit with cargo payload, performing autonomous obstacle avoidance and path tracking. */
            }

            then action positionAtDeploymentLocation {
                doc /* Maneuver into designated deployment position and orientation at the target site. */
            }
        }

        // Phase 4: Asset Unloading and Surface Deployment
        then action unloadAndDeployAsset {
            doc /* Engage unloading mechanism and deploy the asset onto the lunar surface. */

            action prepareDeploymentSurface {
                doc /* Inspect surface topography and verify clear area for asset footprint and stability. */
            }

            then action engageUnloadingMechanism {
                doc /* Actuate unloading mechanism (e.g., tilt bed, offloading crane, or deployment ramp) to lower the asset. */
            }

            then action releaseAndDeployAsset {
                doc /* Place asset onto the surface and disengage retention mechanisms and mechanical couplings. */
            }

            then action verifyDeploymentIntegrity {
                doc /* Confirm asset stability, level orientation, and post-deployment structural integrity. */
            }
        }

        // Phase 5: Post-Deployment Operations (Infrastructure Setup Support or Area Departure)
        then action postDeploymentDecisions if supportInfrastructureSetup {
            action supportSetupActivities {
                doc /* Support subsequent setup activities such as asset orientation and infrastructure connections. */

                action orientAssetAndArrays {
                    doc /* Assist in aligning and orienting asset solar arrays, radiators, or antennas toward required directions. */
                }

                then action connectToSurfaceInfrastructure {
                    doc /* Establish physical, electrical power, or data umbilical connections to adjacent lunar infrastructure. */
                }

                then action verifyInfrastructureConnections {
                    doc /* Perform health and telemetry verification of the asset's interface with the infrastructure network. */
                }

                then action egressToStagingZone {
                    doc /* Clear the asset deployment perimeter and relocate to designated staging location or recharge station. */
                }
            }
        } else {
            action leaveDeploymentArea {
                doc /* Autonomous mobility platform departs the deployment area to clear the operational zone. */
            }
        }
    }

    enum def ConstructionActivityKind {
        enum siteGrading;
        enum excavation;
        enum bermBuilding;
        enum landingPadConstruction;
        enum pathConstruction;
        enum dustMitigation;
    }

    item def ConstructionWorkZone {
        doc /* Surface area designated for construction or site-preparation work. */
        attribute activity : ConstructionActivityKind;
    }

    item def ConstructionImplement {
        doc /* Tool or attachment used for construction work (blade, bucket, compactor, sintering head, etc.). */
    }

    use case def ConstructionActivity :> OperationalScenario {
        doc /* Surface construction and site-preparation activities that modify lunar terrain
               to enable sustained presence infrastructure. */
        subject constructionVehicle : VehicleMember;
        actor constructionOps : Controller;

        requirement <'LI-04 L'> AdvancedConstruction :> SubArchitecturePurpose::MobilitySubArchitecture.'LI-04 L' :> goals {
            doc /* Demonstrate autonomous construction capabilities that modify the lunar surface for infrastructure. */
        }

        use case pathErosionControl :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::pathErosionControl :> referredUses;
        use case dustControl :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::dustControl :> referredUses;

        attribute isAutonomousNavigation : Boolean;
        attribute workLimitsReached : Boolean;
        ref item workZones : ConstructionWorkZone[*];
        ref item implement : ConstructionImplement;

        first start;

        then action prepareForConstruction {
            action surveyAndPlanWorksite {
                doc /* Map terrain and plan work sequence for each zone. */
            }
            then action attachImplement {
                doc /* Attach and calibrate the required construction implement. */
            }
        }

        then action constructionWorkLoop for zone in workZones {
            action travelToWorkZone {
                doc /* Navigate to the designated work zone. */
            }
            then action excavateOrCollectRegolith {
                doc /* Excavate, collect, or scrape lunar regolith. */
            }
            then action haulAndPlaceMaterial {
                doc /* Haul and place material at designated berm or foundation site. */
            }
            then action compactAndShapeSurface {
                doc /* Compact, grade, or shape the surface to target engineering specifications. */
            }
            then action verifyWorkQuality {
                doc /* Inspect and verify surface topography against design tolerances. */
            }
            then action checkWorkLimits if workLimitsReached {
                action ceaseWork {
                    doc /* Thermal, battery, or tool wear limits reached; suspend operations. */
                }
            }
        }

        then action returnToStagingArea {
            doc /* Return to base staging, recharge, or tool-depot area. */
        }
    }

}