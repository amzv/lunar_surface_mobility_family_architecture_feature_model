package SubArchitectureOps {

	private import CoSMAPackage::*;
    private import CoSMAQuantitiesAndUnitsPackage::*;
    private import MoonToMarsUseCases::*;
    private import MoonToMarsCapabilities::*;
    private import MoonToMarsObjectives::*;
    private import SubArchitecturePurpose::*;
    private import OperationsDefinitions::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    variation use case mobilitySubArchitectureOperation {

        // =========================================================================
        // 1. artemisBaseExploration (BasicCrewedScientificTraverse)
        // =========================================================================
        variant use case artemisBaseExploration : BasicCrewedScientificTraverse { 
            doc /* Unpressurized crewed scientific sorties originating from an established Artemis Base Camp. */
            
            // Operational parameters & state
            ref item :>> designatedSites {
                attribute :>> walkBackPossible = true;
            }

            // Action redefinitions
            action :>> siteExplorationLoop {
                doc /* Astronauts navigate from Artemis Base Camp to designated exploration stations within walk-back range and collect samples. */
            }
            action :>> returnToHabitat {
                doc /* Vehicle returns astronauts to the established surface habitat base. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-01 LM' {
                doc /* AS-01 LM: Characterize lunar environmental effects on humans and systems in the local region surrounding Artemis Base Camp. 
                Its scope regarding mobility is satisfied through this use case. 
                 */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
                doc /* LPS-02 LM: Conduct field geological investigations and in-situ sampling within walk-back contours of the base.
                Its scope regarding mobility is satisfied through this use case. 
                 */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HS-04 LM' {
                doc /* Characterize the solar wind interaction with the lunar surface and local crustal magnetic fields. 
                Its scope regarding mobility is satisfied through this use case. 
                */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-06 L' {
                doc /* Evaluate and validate partial-gravity crew adaptation and operations during surface sorties.
                Its scope regarding mobility is satisfied through this use case. 
                 */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'SE-06 LM' {
                doc /* Integrate surface science operations with crew work-rest cycles and base maintenance timelines. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-09 L' {
                doc /* Provides an initial proof of concept towards the satisfaction of this goal */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-05 LM' {
                doc /* Early vehicle mobility demonstrations */
            }


            // Allocated Capabilities
            part <'FN-M-101 L'> eVAinSunlitAreas :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-101 L' :> requiredCapabilities;
            part <'FN-M-201 L'> cleaningEVATools :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-201 L' :> requiredCapabilities;
            part <'FN-M-202 L'> maintainEVASystems :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-202 L' :> requiredCapabilities;
            part <'FN-M-203 L'> surfaceIngressEgress :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-203 L' :> requiredCapabilities;
            part <'FN-M-302 L'> localSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-302 L' :> requiredCapabilities;
            part <'FN-M-304 L'> localPSRSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-304 L' :> requiredCapabilities;
            part <'FN-M-504 L'> smallUnconditionedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-504 L' :> requiredCapabilities;
            part <'FN-M-505 L'> largeUnconditionedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-505 L' :> requiredCapabilities;
            part <'FN-M-506 L'> smallRefrigeratedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-506 L' :> requiredCapabilities;
            part <'FN-M-701 L'> autonomousReposition :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-701 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> excursionInSouthPole {
                doc /* Local unpressurized excursions conducted in the South Pole region. */
            }
            use case eVAonLunarSurface :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::eVAonLunarSurface :> referredUses;
            use case crewToolUse :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::crewToolUse :> referredUses;
            use case roboticSurveySouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::roboticSurveySouthPole :> referredUses;
        }

        // =========================================================================
        // 2. landingSiteExploration (BasicCrewedScientificTraverse)
        // =========================================================================
        variant use case landingSiteExploration : BasicCrewedScientificTraverse {        
            doc /* Early-Artemis sortie missions confined to the immediate vicinity of the Human Landing System (HLS). */
            
            // Operational parameters & state
            ref item :>> designatedSites {
                attribute :>> walkBackPossible = true;
            }

            // Action redefinitions
            action :>> ingressVehicleInSpacesuits {
                doc /* Astronauts ingress the vehicle directly from the HLS descent stage ladder. */
            }
            action :>> siteExplorationLoop {
                doc /* Sorties to initial exploration stations within immediate radius of the landing site. */
            }
            action :>> returnToHabitat {
                doc /* Vehicle returns astronauts to the lunar lander (HLS). */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
                doc /* LI-06 L: Validate local surface mobility operational readiness locally at the initial touchdown site. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
                doc /* LPS-02 LM: Conduct first-look geological sampling and field observations at the landing site. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-03 LM' {
                doc /* Perform preliminary surface scientific field observations and initial regolith characterization. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-05 LM' {
                doc /* Early vehicle mobility demonstrations */
            }

            // Allocated Capabilities
            part <'FN-M-101 L'> eVAinSunlitAreas :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-101 L' :> requiredCapabilities;
            part <'FN-M-201 L'> cleaningEVATools :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-201 L' :> requiredCapabilities;
            part <'FN-M-203 L'> surfaceIngressEgress :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-203 L' :> requiredCapabilities;
            part <'FN-M-303 L'> localDistributedMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-303 L' :> requiredCapabilities;
            part <'FN-M-504 L'> smallUnconditionedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-504 L' :> requiredCapabilities;
            part <'FN-M-701 L'> emergencyCrewTransfer :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-701 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> excursionInSouthPole {
                doc /* Sortie excursions conducted in the local vicinity of the HLS. */
            }
            use case eVAonLunarSurface :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::eVAonLunarSurface :> referredUses;
            use case crewToolUse :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::crewToolUse :> referredUses;
            use case roboticSurveyDistributed :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::roboticSurveyDistributed :> referredUses;
        }

        // =========================================================================
        // 3. basicBaseBuilding (BasicCrewedUtilityTraverse)
        // =========================================================================
        variant use case basicBaseBuilding : BasicCrewedUtilityTraverse {
            doc /* Crew-assisted assembly, placement, and utility integration for Artemis Base Camp infrastructure. */
            
            // Action redefinitions
            action :>> deployEquipment {
                doc /* Unload and stage specialized construction, leveling, and handling tools. */
            }
            action :>> utilityServiceLoop {
                doc /* Traverse to infrastructure build sites to deploy and connect surface assets. */
            }
            action :>> returnToHabitat {
                doc /* Crew returns to the base habitat or staging facility. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' {
                doc /* TH-03 L: Build up and expand the surface habitation and infrastructure footprint. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-03 LM' {
                doc /* Establish standard mechanical, power, and data interfaces across lunar base infrastructure assets. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-02 L' {
                doc /* Support deployment, connection, and activation of surface habitat life support and shelter systems. */
            }

            // Allocated Capabilities
            part <'FN-M-101 L'> eVAinSunlitAreas :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-101 L' :> requiredCapabilities;
            part <'FN-M-104 L'> eVAinCislunar :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-104 L' :> requiredCapabilities;
            part <'FN-M-301 L'> ingressEgressCislunar :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-301 L' :> requiredCapabilities;
            part <'FN-M-302 L'> localSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-302 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> assetDeployment {
                doc /* Deploy base infrastructure, power cables, and habitat interface components. */
            }
            use case :>> repairDeployment {
                doc /* Position maintenance, repair, and replacement gear for habitat utility lines. */
            }
            use case eVAinSpace :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::eVAinSpace :> referredUses;
            use case crewToolUse :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::crewToolUse :> referredUses;
        }

        // =========================================================================
        // 4. permanentlyShadowedRegionExploration (ExtendedCrewedScientificTraverse)
        // =========================================================================
        variant use case permanentlyShadowedRegionExploration : ExtendedCrewedScientificTraverse {
            doc /* Pressurized multi-day expedition into Permanently Shadowed Regions (PSRs) to investigate water ice and volatile traps. */
            
            // Action redefinitions
            action :>> multiDayExplorationLoop {
                doc /* Multi-day operations in extreme cold and permanent darkness, performing volatile and ice sampling under LIDAR/radar illumination. */
            }
            action :>> returnToPrimaryHabitat {
                doc /* Return crew and cryogenically preserved volatile samples to base habitat. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-01 LM' {
                doc /* AS-01 LM: Prioritize cryogenic sample characterization and volatile identification in PSR traps. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
                doc /* LPS-02 LM: Stratigraphic and volatile core geology in permanently shadowed craters. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' {
                doc /* TH-03 L: Sustained crew survival and life support integrity in extreme cryogenic thermal environments. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HS-03 LM' {
                doc /* Characterize lunar plasma interactions and volatile retention in shadowed topography. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-03 LM' {
                doc /* Assess the distribution, abundance, and physical state of lunar polar volatile deposits. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'PPS-01 L' {
                doc /* Maintain strict planetary protection and prevent contamination of pristine ice deposits. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'PPS-02 LM' {
                doc /* Implement controls to minimize biological contamination of sensitive volatile traps. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'SE-04 LM' {
                doc /* Execute rapid onboard laboratory triage and analytical processing of frozen samples. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-11 L' {
                doc /* Validate active heating and thermal isolation systems during extended operations in sub-40 K regions. */
            }

            // Allocated Capabilities
            part <'FN-M-102 L'> eVAinPSRs :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-102 L' :> requiredCapabilities;
            part <'FN-M-201 L'> cleaningEVATools :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-201 L' :> requiredCapabilities;
            part <'FN-M-202 L'> maintainEVASystems :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-202 L' :> requiredCapabilities;
            part <'FN-M-203 L'> surfaceIngressEgress :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-203 L' :> requiredCapabilities;
            part <'FN-M-304 L'> localPSRSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-304 L' :> requiredCapabilities;
            part <'FN-M-508 L'> smallFrozenSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-508 L' :> requiredCapabilities;
            part <'FN-M-509 L'> largeFrozenSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-509 L' :> requiredCapabilities;
            part <'FN-M-510 L'> largeCryogenicSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-510 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> mobileHabitation;
            use case :>> regionalExcursion {
                doc /* Long-range approach traverse to the crater rim of the permanently shadowed region. */
            }
            use case psrExcursion :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::excursionsinPSR :> referredUses;
        }

        // =========================================================================
        // 5. longTraverse (ExtendedCrewedScientificTraverse)
        // =========================================================================
        variant use case longTraverse : ExtendedCrewedScientificTraverse {
            doc /* Extended regional scientific exploration traversing hundreds of kilometers across diverse geological units outside the South Pole. */
            
            // Action redefinitions
            action :>> prepareExpeditionAndIngress {
                doc /* Outfit and configure vehicle systems with maximum consumable loads for multi-week autonomous operations. */
            }
            action :>> multiDayExplorationLoop {
                doc /* Daily science and traverse cycle covering wide-ranging geological stations. */
            }
            action :>> returnToPrimaryHabitat {
                doc /* Long-range return and point-to-point recovery at base outpost or departure staging site. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
                doc /* LI-06 L: Demonstrate long-range multi-day crewed mobility and endurance across diverse lunar terrains. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
                doc /* LPS-02 LM: Regional geological field studies and geochemical sampling across extensive traverse transects. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-03 LM' {
                doc /* Conduct systematic sampling and field investigations across varied regional geological formations. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-06 LM' {
                doc /* Conduct biological, radiation exposure, and human physiological research during multi-week surface isolation. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HBS-01 LM' {
                doc /* Validate crew exercise, ergonomic, and health countermeasure systems during prolonged rover confinement. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HBS-02 LM' {
                doc /* Evaluate progressive Earth-independent operations and medical self-sufficiency on long traverses. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HBS-03 LM' {
                doc /* Characterize human factors, workload, and psychological dynamics during extended multi-crew expedition. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-01 L' {
                doc /* Perform human research and technology demonstrations under planetary surface analog conditions for Mars. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-05 LM' {
                doc /* Exercise complete tactical crew autonomy in traverse route planning and science replanning. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-04 LM' {
                doc /* Validate closed-loop mobile ECLSS atmospheric, water recovery, and waste management systems. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-09 L' {
                doc /* Execute emergency medical evacuation or system-fault return protocols from regional exploration ranges assisted by robots. */
            }

            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-01 LM' {
                doc /* Gather evidence to understand the origins of the solar system */
            }

            // Allocated Capabilities
            part <'FN-M-101 L'> eVAinSunlitAreas :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-101 L' :> requiredCapabilities;
            part <'FN-M-103 L'> eVAatFarSide :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-103 L' :> requiredCapabilities;
            part <'FN-M-202 L'> maintainEVASystems :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-202 L' :> requiredCapabilities;
            part <'FN-M-203 L'> surfaceIngressEgress :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-203 L' :> requiredCapabilities;
            part <'FN-M-305 L'> pressurizedSurfaceMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-305 L' :> requiredCapabilities;
            part <'FN-M-505 L'> largeUnconditionedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-505 L' :> requiredCapabilities;
            part <'FN-M-507 L'> largeRefrigeratedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-507 L' :> requiredCapabilities;
            part <'FN-M-602 L'> relocateAssetsOutsideSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-602 L' :> requiredCapabilities;
            part <'FN-M-701 L'> emergencyCrewTransfer :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-701 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> mobileHabitation;
            use case :>> regionalExcursion {
                doc /* Multi-week long-distance traverse operations far beyond the South Pole operations zone. */
            }
            use case relocationoutSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::relocationoutSouthPole :> referredUses;
            use case roboticSurveyFarSide :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::roboticSurveyFarSide :> referredUses;
        }

        // =========================================================================
        // 6. lightChasing (ExtendedCrewedScientificTraverse)
        // =========================================================================
        variant use case lightChasing : ExtendedCrewedScientificTraverse {
            doc /* Multi-day traverse following illuminated ridges and peaks of eternal light to maintain continuous solar power. */
            
            // Action redefinitions
            action :>> prepareExpeditionAndIngress {
                doc /* Configure power storage and verify solar tracking subsystems for illumination-synchronized traverse. */
            }
            action :>> multiDayExplorationLoop {
                doc /* Execute continuous traverse timed with rotating lunar terminator to stay in sunlit corridors. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
                doc /* LI-06 L: Demonstrate circum-polar mobility sustained by terrain illumination tracking. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HS-01 LM' {
                doc /* Conduct continuous solar and heliophysics observations from unshadowed elevated topographic vantage points. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'HS-02 LM' {
                doc /* Monitor real-time solar particle events and space weather conditions along sunlit transit routes. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-11 L' {
                doc /* Manage sustained vehicle thermal rejection and solar heating while remaining continuously in sunlight. */
            }

            // Allocated Capabilities
            part <'FN-M-101 L'> eVAinSunlitAreas :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-101 L' :> requiredCapabilities;
            part <'FN-M-203 L'> surfaceIngressEgress :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-203 L' :> requiredCapabilities;
            part <'FN-M-305 L'> pressurizedSurfaceMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-305 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> mobileHabitation;
            use case :>> regionalExcursion;
        }

        // =========================================================================
        // 7. isruDemo (BasicCrewedUtilityTraverse)
        // =========================================================================
        variant use case isruDemo : BasicCrewedUtilityTraverse {
            doc /* Crewed setup, deployment, and commissioning of pilot-scale In-Situ Resource Utilization demonstration plants. */
            
            // Action redefinitions
            action :>> deployEquipment {
                doc /* Unpack and position the pilot ISRU reactor and volatiles extraction instrumentation. */
            }
            action :>> utilityServiceLoop {
                doc /* Visit regolith processing and volatile prospect sites to deploy and test extraction units. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'TH-03 L' {
                doc /* TH-03 L: Advance base sustainability and consumables self-sufficiency through pilot in-situ resource extraction. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-07 L' {
                doc /* Demonstrate precursor ISRU extraction capabilities and validate chemical production cycles. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-08 L' {
                doc /* Support production, purification, and storage of volatile commodities from lunar regolith. */
            }

            // Allocated Capabilities
            part <'FN-M-101 L'> eVAinSunlitAreas :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-101 L' :> requiredCapabilities;
            part <'FN-M-302 L'> localSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-302 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> assetDeployment {
                doc /* Deploy pilot ISRU demonstration equipment and test reactors. */
            }
            use case :>> repairDeployment {
                doc /* Perform maintenance, filter replacement, and servicing on the pilot ISRU hardware. */
            }
            use case crewToolUse :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::crewToolUse :> referredUses;
        }

        // =========================================================================
        // 8. isruDeployment (BasicLogisticsTransport)
        // =========================================================================
        variant use case isruDeployment : BasicLogisticsTransport {
            doc /* Autonomous transport, positioning, and infrastructure hookup of full-scale ISRU production plants from cargo landers. */
            
            // Operational parameters & state
            attribute :>> supportInfrastructureSetup = true;
            ref item :>> cargoAsset {
                doc /* Industrial ISRU processing unit or volatiles extraction plant module. */
            }

            // Action redefinitions
            action :>> postDeploymentDecisions {
                doc /* Connect and verify electrical power and fluid umbilicals to the ISRU plant. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-08 L' {
                doc /* LI-08 L: Deliver and position industrial-scale infrastructure for autonomous in-situ resource production. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-07 L' {
                doc /* Demonstrate industrial-scale ISRU capabilities through heavy-class extraction asset delivery. */
            }

            // Allocated Capabilities
            part <'FN-M-402 L'> unloadModerateCargo :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-402 L' :> requiredCapabilities;
            part <'FN-M-403 L'> unloadLargeAssets :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-403 L' :> requiredCapabilities;
            part <'FN-M-503 L'> repositionModerateCargo :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-503 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> LargeCargoUnloading {
                doc /* Offload heavy ISRU plant module from lander. */
            }
            use case :>> setupUtilization {
                doc /* Position and commission the ISRU facility at the volatile production site. */
            }
        }

        // =========================================================================
        // 9. moonBaseCargoMovement (BasicLogisticsTransport)
        // =========================================================================
        variant use case moonBaseCargoMovement : BasicLogisticsTransport {
            doc /* Uncrewed surface logistics hauling consumables, spares, and payload containers between landers, depots, and habitats. */
            
            // Operational parameters & state
            attribute :>> supportInfrastructureSetup = false;
            ref item :>> cargoAsset {
                doc /* Standard logistics containers, spares, and consumables. */
            }

            // Action redefinitions
            action :>> engageAndLoadCargo {
                doc /* Acquire and secure cargo pallets onto the transport deck. */
            }
            action :>> unloadAndDeployAsset {
                doc /* Transfer and stage cargo at the base logistics depot. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-08 L' {
                doc /* LI-08 L: Maintain sustained surface presence through continuous depot and habitat resupply. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-09 L' {
                doc /* LI-09 L: Deliver and position environmental monitoring instrument packages across base zones. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-10 LM' {
                doc /* Implement autonomous cargo tracking, offloading, transport, and inventory replenishment. */
            }

            // Allocated Capabilities
            part <'FN-M-401 L'> unloadLimitedCargo :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-401 L' :> requiredCapabilities;
            part <'FN-M-402 L'> unloadModerateCargo :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-402 L' :> requiredCapabilities;
            part <'FN-M-501 L'> repositionLimitedCargoSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-501 L' :> requiredCapabilities;
            part <'FN-M-502 L'> repositionLimitedCargoDistributed :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-502 L' :> requiredCapabilities;
            part <'FN-M-503 L'> repositionModerateCargoSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-503 L' :> requiredCapabilities;
            part <'FN-M-601 L'> relocateAssetsSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-601 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> SmallCargoUnloading {
                doc /* Offload cargo pallets and logistics containers from delivery lander. */
            }
            use case :>> relocationinSouthPole {
                doc /* Relocate cargo between landing zone, surface depots, and Artemis Base Camp. */
            }
        }

        // =========================================================================
        // 10. terrainPreparation (ConstructionActivity)
        // =========================================================================
        variant use case terrainPreparation : ConstructionActivity {
            doc /* Autonomous and teleoperated terrain modification, including site clearing, grading, berm construction, and landing pad stabilization. */
            
            // Operational parameters & state
            ref item :>> workZones {
                attribute :>> activity = ConstructionActivityKind::siteGrading;
            }
            ref item :>> implement {
                doc /* Heavy grading blade, ripper, or surface compactor. */
            }

            // Action redefinitions
            action :>> prepareForConstruction {
                doc /* Survey work zone topography and attach grading implement. */
            }
            action :>> constructionWorkLoop {
                doc /* Execute repetitive excavation, hauling, leveling, and compaction across work zones. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-04 L' {
                doc /* LI-04 L: Demonstrate autonomous surface civil engineering and terrain preparation for base infrastructure. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-09 L' {
                doc /* Protect environmental monitoring stations by building protective ejecta berms and stabilized access corridors. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-12 LM' {
                doc /* Utilize processed lunar regolith to construct enduring surface protective berms and roads. */
            }

            // Allocated Capabilities
            part <'FN-M-502 L'> repositionLimitedCargoDistributed :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-502 L' :> requiredCapabilities;
            part <'FN-M-601 L'> relocateAssetsSouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-601 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> pathErosionControl {
                doc /* Stabilize traffic corridors to prevent terrain wear and reduce dust lofting. */
            }
            use case :>> dustControl {
                doc /* Mitigate dust dispersion during pad construction and surface grading. */
            }
            use case roboticSurveySouthPole :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::roboticSurveySouthPole :> referredUses;
        }

        // =========================================================================
        // 11. polarVolatilesProspecting 
        // =========================================================================
        variant use case polarVolatilesProspecting : UncrewedScientificTraverse {
            doc /* Robotic field-prospecting and in-situ volatile characterization platform in the lunar polar region. 
                   Deployed from a lander, the rover surveys the terrain, navigates sunlit ridges and shadowed cold traps, 
                   and drills into cryogenic, ice-cemented regolith to characterize volatiles and map resources until end of life. */

            // Operational parameters & state
            attribute :>> isAutonomousNavigation = true;
            attribute :>> endOfLifeReached = false;
            ref item :>> landerSite {
                doc /* Polar delivery lander touchdown location serving as initial staging and egress base. */
            }
            ref item :>> designatedSites {
                doc /* High-priority polar prospecting stations, crater rim vantage points, and permanently shadowed cold traps. */
            }
            ref part :>> scientificPayload {
                doc /* Surface prospecting and volatile analytical suite, including a 1-meter rotary-percussive cryogenic drill, neutron spectrometer, near-infrared spectrometer, and mass spectrometer. */
            }

            // Action redefinitions
            action :>> deployFromLander {
                doc /* Deploy prospecting rover from the polar lander via ramps to the surface, initialize communications, and perform functional checkout and calibration of the drill and volatile spectrometers. */
            }
            action :>> scientificTraverseLoop {
                doc /* Navigate polar terrain to prospect for volatiles, conduct surface imaging and neutron spectroscopy, and drill into cryogenic, ice-cemented regolith to extract and analyze volatile concentrations in-situ. */
            }
            action :>> endOfLifeDisposition {
                doc /* Transmit comprehensive subsurface volatile database and geochemical maps, then safe and transition platform to permanent polar monitoring monument. */
            }

            // Allocated Objectives / Goals Satisfied by this Scenario
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-03 LM' {
                doc /* Reveal inner solar system volatile origin and delivery processes by determining the distribution, abundance, and physical state of polar volatiles and ice-cemented regolith. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'SE-03 LM' {
                doc /* Locate, drill, and characterize core samples of frozen volatiles and ice-cemented regolith from polar regions and permanently shadowed cold traps. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-07 L' {
                doc /* Perform precursor field-prospecting and resource mapping of lunar volatile deposits to establish resource potential for future industrial-scale ISRU. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'AS-03 LM' {
                doc /* Conduct in-situ surface scientific field observations and initial polar regolith characterization. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LPS-02 LM' {
                doc /* Advance understanding of geological processes and volatile retention mechanisms modifying lunar polar surfaces. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'LI-06 L' {
                doc /* Demonstrate uncrewed surface mobility, polar terrain navigation, and deep subsurface drilling endurance in lunar polar environments. */
            }
            satisfy SubArchitecturePurpose::MobilitySubArchitecture.'OP-05 LM' {
                doc /* Validate tactical autonomous path planning and ground-commanded teleoperated driving across extreme polar lighting and shadows. */
            }

            // Allocated Capabilities
            part <'FN-M-302 L'> localSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-302 L' :> requiredCapabilities;
            part <'FN-M-304 L'> localPSRSouthPoleMobility :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-304 L' :> requiredCapabilities;
            part <'FN-M-504 L'> smallUnconditionedSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-504 L' :> requiredCapabilities;
            part <'FN-M-508 L'> smallFrozenSamples :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-508 L' :> requiredCapabilities;
            part <'FN-M-701 L'> autonomousReposition :> SubArchitecturePurpose::MobilitySubArchitecture.'FN-M-701 L' :> requiredCapabilities;

            // Allocated Referred Use Cases
            use case :>> roboticSurvey {
                doc /* Robotic surveillance, prospecting, and volatile mapping in the lunar south pole region. */
            }
            use case psrExcursion :> SubArchitecturePurpose::MobilitySubArchitecture.mobilityUses::excursionsinPSR :> referredUses;
        }

    }

}

