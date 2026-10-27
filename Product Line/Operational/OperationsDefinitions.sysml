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
    private import functional_features::*;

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
        subject crewedVehicle : VehicleMember {
            perform action sortieMobility : functional_features::ExecuteLocalSortieMobility;
            perform action crewPiloting : functional_features::NavigateViaCrewManualPiloting;
            perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
            perform action evaSupport : functional_features::SupportUnpressurizedCrewEVA;
            perform action surfaceSampling : functional_features::CollectSurfaceGeologicalSamples;
            perform action stepAccess : functional_features::IngressEgressUnpressurizedStation;
        }
        actor astronaut : Controller;
  

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-01 LM' {
            doc /* Leverage astronauts to conduct scientific exploration of the lunar surface for lunar environmental effects */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
            doc /* Leverage astronauts to conduct scientific exploration of the lunar surface for geological studies */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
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

        subject crewedVehicle : VehicleMember {
            perform action sortieMobility : functional_features::ExecuteLocalSortieMobility;
            perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
            perform action evaSupport : functional_features::SupportUnpressurizedCrewEVA;
            perform action palletHandling : functional_features::TransferAndStowPalletizedCargo;
            perform action stepAccess : functional_features::IngressEgressUnpressurizedStation;
        }
        actor astronaut : Controller;

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' {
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

        subject crewedVehicle : VehicleMember {
            perform action regionalMobility : functional_features::ExecuteRegionalHabitationMobility;
            perform action psrMobility : functional_features::ExecuteExtremeColdPSRMobility;
            perform action crewPiloting : functional_features::NavigateViaCrewManualPiloting;
            perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
            perform action cabinECLSS : functional_features::SustainPressurizedCabinHabitation;
            perform action surfaceSampling : functional_features::CollectSurfaceGeologicalSamples;
            perform action cryoPreservation : functional_features::PreserveCryogenicVolatileSamples;
            perform action onboardLabTriage : functional_features::TriageAndAnalyzeSamplesInOnboardLab;
            perform action airlockAccess : functional_features::IngressEgressPressurizedAirlockSuitport;
        }
        actor astronaut : Controller;

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-01 LM' {
            doc /* Leverage astronauts to conduct scientific exploration and characterization of the lunar surface environment. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
            doc /* Conduct geological field studies and in-situ sample investigations across varied lunar terrains. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
            doc /* Demonstrate extended-duration multi-day mobility and habitation capabilities on the lunar surface. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' {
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
        subject uncrewedVehicle : VehicleMember {
            perform action haulageMobility : functional_features::ExecuteHeavyCargoHaulageMobility;
            perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
            perform action teleoperation : functional_features::NavigateViaRemoteTeleoperation;
            perform action palletHandling : functional_features::TransferAndStowPalletizedCargo;
            perform action heavyAssetOffloading : functional_features::OffloadHeavyAssetAndConnectUmbilicals;
        }
        actor autonomousOps : Controller;
        
        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' {
            doc /* Allow crew to live, operate, and conduct sustained scientific exploration on the lunar surface. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-08 L' {
            doc /* Moving resources on the lunar surface supports the construction of artifacts that support sustained presence */    
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-09 L' {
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

    part def ConstructionImplement {
        doc /* Tool or attachment used for construction work (blade, bucket, compactor, sintering head, etc.). */
    }

    use case def ConstructionActivity :> OperationalScenario {
        doc /* Surface construction and site-preparation activities that modify lunar terrain
               to enable sustained presence infrastructure. */
        subject constructionVehicle : VehicleMember {
            perform action civilMobility : functional_features::ExecuteCivilTerrainManipulationMobility;
            perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
            perform action teleoperation : functional_features::NavigateViaRemoteTeleoperation;
            perform action regolithModification : functional_features::ExcavateGradeAndCompactRegolith;
        }
        actor autonomous : Controller;

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-04 L' {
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
            then action manipulateRegolith {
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

    part def ScientificInstrument {
        doc /* Science instrument or payload package installed on the rover (e.g., spectrometers, imaging systems, regolith drills, environmental sensors). */
    }

    use case def UncrewedScientificTraverse :> OperationalScenario {
        doc /* Uncrewed robotic scientific traverse scenario where an instrumented vehicle is deployed from a lander, 
               conducts automated or teleoperated exploration and science experiments across designated sites, 
               and operates until reaching its end of life. */

        subject uncrewedVehicle : VehicleMember {
            perform action prospectingMobility : functional_features::ExecuteRoboticProspectingMobility;
            perform action autonomousWayfinding : functional_features::NavigateViaAutonomousWayfinding;
            perform action teleoperation : functional_features::NavigateViaRemoteTeleoperation;
            perform action cryoDrilling : functional_features::DrillDeepSubsurfaceCryogenicCore;
            perform action inSituSpectrometry : functional_features::PerformInSituAnalyticalSpectrometry;
            perform action cryoPreservation : functional_features::PreserveCryogenicVolatileSamples;
        }
        actor autonomousOps : Controller;

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-03 LM' {
            doc /* Perform preliminary surface scientific field observations and initial regolith characterization. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
            doc /* Conduct geological field studies and in-situ analytical experiments across lunar terrains. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
            doc /* Demonstrate robotic lunar surface mobility operational endurance and capabilities locally. */
        }

        satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-05 LM' {
            doc /* Validate autonomous navigation and teleoperated control operations during surface mobility. */
        }

        use case roboticSurvey :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::roboticSurveySouthPole :> referredUses;

        // Operational parameters, navigation mode, and state configuration
        attribute isAutonomousNavigation : Boolean;
        attribute endOfLifeReached : Boolean;
        ref item landerSite : LogisticsSite;
        ref item designatedSites : ExplorationSite[*];
        ref part scientificPayload : ScientificInstrument[*];

        // =========================================================================
        // Action Flow: Uncrewed Scientific Traverse
        // =========================================================================

        first start;

        // Phase 1: Deployment from the Lander
        then action deployFromLander {
            doc /* Vehicle is released, activated, and deployed from the delivery lander onto the lunar surface. */

            action releaseLanderRestraints {
                doc /* Release mechanical launch and landing tiedowns, launch locks, and restraint latches on the lander deck. */
            }

            then action activateRoverSubsystems {
                doc /* Power up rover avionics, boot flight computers, establish communications link, and verify subsystem health. */
            }

            then action deployEgressMechanism {
                doc /* Command lander or rover egress mechanism (ramps, winch, or lowering lift) to establish pathway to surface. */
            }

            then action egressToSurface if isAutonomousNavigation {
                action autonomousEgress {
                    doc /* Rover autonomously maneuvers down the egress ramp onto lunar regolith using hazard detection cameras and wheels. */
                }
            } else {
                action teleoperatedEgress {
                    doc /* Rover egress is driven under ground or orbital teleoperated command down the ramp onto the lunar surface. */
                }
            }

            then action performPostDeploymentCheckouts {
                doc /* Deploy instrument masts, calibrate mobility drive actuators and navigation sensors, and clear lander perimeter. */
            }
        }

        // Phase 2: Scientific Traverse and In-Situ Experiments Loop
        then action scientificTraverseLoop for site in designatedSites {
            doc /* Rover navigates across lunar terrain from site to site, conducting scientific investigations until reaching end of life. */

            action navigateToSite if isAutonomousNavigation {
                action autonomousPathNavigation {
                    doc /* Rover autonomously plans path, avoids obstacles/hazards, and traverses terrain to designated exploration site. */
                }
            } else {
                action teleoperatedPathNavigation {
                    doc /* Rover executes waypoints and drive sequences commanded through teleoperation with human-in-the-loop oversight. */
                }
            }

            then action conductScienceExperiments {
                doc /* Execute the suite of scientific experiments the rover is instrumented to perform at the target site. */

                action surveySiteAndSurroundings {
                    doc /* Capture stereo multispectral imagery, panoramic terrain mapping, and local environmental context observations. */
                }

                then action positionScientificInstruments {
                    doc /* Articulate robotic arm, deploy contact sensors, or align optical spectrometers toward target regolith/rocks. */
                }

                then action executeInSituAnalysis {
                    doc /* Perform subsurface sounding, drilling, active spectroscopy, chemical assays, or volatile detection experiments. */
                }

                then action transmitScienceDataAndTelemetry {
                    doc /* Downlink processed experimental data, high-resolution imagery, and rover health telemetry to Earth or relay orbiter. */
                }
            }

            then action checkEndOfLife if endOfLifeReached {
                action ceaseTraverseOperations {
                    doc /* End of life reached due to consumable depletion, thermal limit, or mission completion; cease traverse loop. */
                }
            }
        }

        // Phase 3: End of Life Operations
        then action endOfLifeDisposition {
            doc /* Vehicle reaches end of life and transitions into permanent terminal configuration on the lunar surface. */

            action transmitFinalDiagnosticDump {
                doc /* Downlink final complete science telemetry archive and engineering health diagnostics. */
            }

            then action safeRoverSystems {
                doc /* Safely discharge or isolate batteries, disable active RF transmitters, and place vehicle in passive permanent state. */
            }
        }
    }

}