package SubArchitecturePackage {

    private import CoSMAPackage::*;
    private import CoSMAQuantitiesAndUnitsPackage::*;
    private import MoonToMarsUseCases::*;
    private import MoonToMarsCapabilities::*;
    private import MoonToMarsObjectives::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    part def MobilitySubArchitecture :> SubArchitecture {
        doc /*
        This sub-architecture comprises capabilities that convey crew and/or cargo on and around a destination,including EVA systems. 
        It spans robotic and crewed systems with both pressurized and unpressurizedcapabilities that extend exploration and utilization ranges.
        */

        // ==========================================================================
        // 1. Objectives / Goals derived for the Mobility Sub-Architecture (Total: 33)
        // ==========================================================================
        requirement 'AS-01 LM' : MoonToMarsObjectives::'AS-01 LM' :> goals {
            doc /* Characterize and monitor the contemporary environments of the lunar and Martian surfaces and orbits, including investigations of micrometeorite flux, atmospheric weather, space weather, space weathering, and dust, to plan, support, and monitor safety of crewed operations in these locations. */
        }
        requirement 'AS-03 LM' : MoonToMarsObjectives::'AS-03 LM' :> goals {
            doc /* Characterize accessible lunar and Martian resources, gather scientific research data, and analyze potential reserves to satisfy science and technology objectives and enable In-Situ Resource Utilization (ISRU) on successive missions. */
        }
        requirement 'AS-06 LM' : MoonToMarsObjectives::'AS-06 LM' :> goals {
            doc /* Advance understanding of how physical systems and fundamental physical phenomena are affected by partial gravity, microgravity, and general environment of the Moon, Mars, and deep space transit. */
        }
        requirement 'HBS-01 LM' : MoonToMarsObjectives::'HBS-01 LM' :> goals {
            doc /* Understand the effects of short- and long-duration exposure to the environments of the Moon, Mars, and deep space on biological systems and health, using humans, model organisms, systems of human physiology, and plants. */
        }
        requirement 'HBS-02 LM' : MoonToMarsObjectives::'HBS-02 LM' :> goals {
            doc /* Evaluate and validate progressively Earth-independent crew health & performance systems and operations with mission durations representative of Mars-class missions. */
        }
        requirement 'HBS-03 LM' : MoonToMarsObjectives::'HBS-03 LM' :> goals {
            doc /* Characterize and evaluate how the interaction of exploration systems and the deep space environment affect human health, performance, and space human factors to inform future exploration-class missions. */
        }
        requirement 'HS-01 LM' : MoonToMarsObjectives::'HS-01 LM' :> goals {
            doc /* Improve understanding of space weather phenomena to enable enhanced observation and prediction of the dynamic environment from space to the surface at the Moon and Mars. */
        }
        requirement 'HS-02 LM' : MoonToMarsObjectives::'HS-02 LM' :> goals {
            doc /* Determine the history of the Sun and solar system as recorded in the lunar and Martian regolith. */
        }
        requirement 'HS-03 LM' : MoonToMarsObjectives::'HS-03 LM' :> goals {
            doc /* Investigate and characterize fundamental plasma processes, including dust-plasma interactions, using the cislunar, near-Mars, and surface environments as laboratories. */
        }
        requirement 'HS-04 LM' : MoonToMarsObjectives::'HS-04 LM' :> goals {
            doc /* Improve understanding of magnetotail and pristine solar wind dynamics in the vicinity of the Moon and around Mars. */
        }
        requirement 'LI-04 L' : MoonToMarsObjectives::'LI-04 L' :> goals {
            doc /* Demonstrate advanced manufacturing and autonomous construction capabilities in support of continuous human lunar presence and a robust lunar economy. */
        }
        requirement 'LI-06 L' : MoonToMarsObjectives::'LI-06 L' :> goals {
            doc /* Demonstrate local, regional, and global surface transportation and mobility capabilities in support of continuous human lunar presence and a robust lunar economy. */
        }
        requirement 'LI-07 L' : MoonToMarsObjectives::'LI-07 L' :> goals {
            doc /* Demonstrate industrial scale ISRU capabilities in support of continuous human lunar presence and a robust lunar economy. */
        }
        requirement 'LI-08 L' : MoonToMarsObjectives::'LI-08 L' :> goals {
            doc /* Demonstrate technologies supporting cislunar orbital/surface depots, construction and manufacturing maximizing the use of in-situ resources, and support systems needed for continuous human/robotic presence. */
        }
        requirement 'LI-09 L' : MoonToMarsObjectives::'LI-09 L' :> goals {
            doc /* Develop environmental monitoring, situational awareness, and early warning capabilities to support a resilient, continuous human/robotic lunar presence. */
        }
        requirement 'LPS-01 LM' : MoonToMarsObjectives::'LPS-01 LM' :> goals {
            doc /* Uncover the record of solar system origin and early history, by determining how and when planetary bodies formed and differentiated, characterizing the impact chronology of the inner solar system as recorded on the Moon and Mars, and characterize how impact rates in the inner solar system have changed over time as recorded on the Moon and Mars. */
        }
        requirement 'LPS-02 LM' : MoonToMarsObjectives::'LPS-02 LM' :> goals {
            doc /* Advance understanding of the geologic processes that affect planetary bodies by determining the interior structures, characterizing the magmatic histories, characterizing ancient, modern, and evolution of atmospheres/exospheres, and investigating how active processes modify the surfaces of the Moon and Mars. */
        }
        requirement 'LPS-03 LM' : MoonToMarsObjectives::'LPS-03 LM' :> goals {
            doc /* Reveal inner solar system volatile origin and delivery processes by determining the age, origin, distribution, abundance, composition, transport, and sequestration of lunar and Martian volatiles. */
        }
        requirement 'OP-01 L' : MoonToMarsObjectives::'OP-01 L' :> goals {
            doc /* Conduct human research and technology demonstrations on the surface of Earth, low-Earth orbit platforms, cislunar platforms, and on the surface of the moon, to evaluate the effects of extended mission durations on the performance of crew and systems, reduce risk, and shorten the timeframe for system testing and readiness prior to the initial human Mars exploration campaign. */
        }
        requirement 'OP-03 LM' : MoonToMarsObjectives::'OP-03 LM' :> goals {
            doc /* Characterize accessible resources, gather scientific research data, and analyze potential reserves to satisfy science and technology objectives and enable use of resources on successive missions. */
        }
        requirement 'OP-05 LM' : MoonToMarsObjectives::'OP-05 LM' :> goals {
            doc /* Operate surface mobility systems, e.g., extra-vehicular activity (EVA) suits, tools and vehicles. */
        }
        requirement 'OP-06 L' : MoonToMarsObjectives::'OP-06 L' :> goals {
            doc /* Evaluate, understand, and mitigate the impacts on crew health and performance of a long deep space orbital mission, followed by partial gravity surface operations on the Moon. */
        }
        requirement 'OP-11 LM' : MoonToMarsObjectives::'OP-11 LM' :> goals {
            doc /* Demonstrate the capability to use commodities produced from planetary surface or in-space resources to reduce the mass required to be transported from Earth. */
        }
        requirement 'OP-12 LM' : MoonToMarsObjectives::'OP-12 LM' :> goals {
            doc /* Establish procedures and systems that will minimize the disturbance to the local environment, maximize the resources available to future explorers, and allow for reuse/recycling of material transported from Earth (and from the lunar surface in the case of Mars) to be used during exploration. */
        }
        requirement 'PPS-01 L' : MoonToMarsObjectives::'PPS-01 L' :> goals {
            doc /* Conduct astrophysics and fundamental physics investigations of space and time from the radio quiet environment of the lunar far side. */
        }
        requirement 'PPS-02 LM' : MoonToMarsObjectives::'PPS-02 LM' :> goals {
            doc /* Advance understanding of physical systems and fundamental physics by utilizing the unique environments of the Moon, Mars, and deep space. */
        }
        requirement 'SE-03 LM' : MoonToMarsObjectives::'SE-03 LM' :> goals {
            doc /* Develop the capability to retrieve core samples of frozen volatiles from permanently shadowed regions on the Moon and volatile-bearing sites on Mars and to deliver them in pristine states to modern curation facilities on Earth. */
        }
        requirement 'SE-04 LM' : MoonToMarsObjectives::'SE-04 LM' :> goals {
            doc /* Return representative samples from multiple locations across the surface of the Moon and Mars, with sample mass commensurate with mission-specific science priorities. */
        }
        requirement 'SE-06 LM' : MoonToMarsObjectives::'SE-06 LM' :> goals {
            doc /* Enable long-term, planet-wide research by delivering science instruments to multiple science-relevant orbits and surface locations at the Moon and Mars. */
        }
        requirement 'TH-02 L' : MoonToMarsObjectives::'TH-02 L' :> goals {
            doc /* Develop system(s) that can routinely deliver a range of elements to the lunar surface. */
        }
        requirement 'TH-03 L' : MoonToMarsObjectives::'TH-03 L' :> goals {
            doc /* Develop system(s) to allow crew to explore, operate, and live on the lunar surface and in lunar orbit with scalability to continuous presence; conducting scientific and industrial utilization as well as Mars analog activities. */
        }
        requirement 'TH-04 LM' : MoonToMarsObjectives::'TH-04 LM' :> goals {
            doc /* Develop in-space and surface habitation system(s) for crew to live in deep space for extended durations, enabling future missions to Mars. */
        }
        requirement 'TH-11 L' : MoonToMarsObjectives::'TH-11 L' :> goals {
            doc /* Develop systems capable of returning a range of cargo mass from the lunar surface to Earth, including the capabilities necessary to meet scientific and utilization objectives. */
        }

        // ==========================================================================
        // 2. Capabilities of the Mobility Sub-Architecture (Total: 28)
        // ==========================================================================
        part 'FN-M-101 L' : MoonToMarsCapabilities::'FN-M-101 L' :> requiredCapabilities {
            doc /* Enable crew lunar surface extravehicular activity in sunlit areas and non-PSRs */
        }
        part 'FN-M-102 L' : MoonToMarsCapabilities::'FN-M-102 L' :> requiredCapabilities {
            doc /* Enable crew lunar surface extravehicular activity in PSRs */
        }
        part 'FN-M-103 L' : MoonToMarsCapabilities::'FN-M-103 L' :> requiredCapabilities {
            doc /* Enable crew lunar surface extravehicular activities at the lunar far side region */
        }
        part 'FN-M-104 L' : MoonToMarsCapabilities::'FN-M-104 L' :> requiredCapabilities {
            doc /* Enable crew extravehicular activity in cislunar space */
        }
        part 'FN-M-201 L' : MoonToMarsCapabilities::'FN-M-201 L' :> requiredCapabilities {
            doc /* Enable the cleaning of EVA equipment and tools */
        }
        part 'FN-M-202 L' : MoonToMarsCapabilities::'FN-M-202 L' :> requiredCapabilities {
            doc /* Enable maintaining and servicing of the EVA system in a habitable environment */
        }
        part 'FN-M-203 L' : MoonToMarsCapabilities::'FN-M-203 L' :> requiredCapabilities {
            doc /* Ingress/egress from habitable asset(s) to lunar surface vacuum */
        }
        part 'FN-M-301 L' : MoonToMarsCapabilities::'FN-M-301 L' :> requiredCapabilities {
            doc /* Ingress/egress from habitable asset(s) to cislunar vacuum */
        }
        part 'FN-M-302 L' : MoonToMarsCapabilities::'FN-M-302 L' :> requiredCapabilities {
            doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs in the south pole region on the lunar surface */
        }
        part 'FN-M-303 L' : MoonToMarsCapabilities::'FN-M-303 L' :> requiredCapabilities {
            doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs at distributed sites on the lunar surface */
        }
        part 'FN-M-304 L' : MoonToMarsCapabilities::'FN-M-304 L' :> requiredCapabilities {
            doc /* Enable local unpressurized surface mobility in PSRs at the south pole region of the lunar surface */
        }
        part 'FN-M-305 L' : MoonToMarsCapabilities::'FN-M-305 L' :> requiredCapabilities {
            doc /* Enable pressurized surface mobility in sunlit areas and non-PSRs */
        }
        part 'FN-M-401 L' : MoonToMarsCapabilities::'FN-M-401 L' :> requiredCapabilities {
            doc /* Unload a limited amount of cargo (100s of kg) on the lunar surface */
        }
        part 'FN-M-402 L' : MoonToMarsCapabilities::'FN-M-402 L' :> requiredCapabilities {
            doc /* Unload a moderate amount of cargo (1000s of kg) on the lunar surface */
        }
        part 'FN-M-403 L' : MoonToMarsCapabilities::'FN-M-403 L' :> requiredCapabilities {
            doc /* Unload large assets on the lunar surface */
        }
        part 'FN-M-501 L' : MoonToMarsCapabilities::'FN-M-501 L' :> requiredCapabilities {
            doc /* Reposition a limited amount of cargo (100s of kg) in the south pole region on the lunar surface */
        }
        part 'FN-M-502 L' : MoonToMarsCapabilities::'FN-M-502 L' :> requiredCapabilities {
            doc /* Reposition a limited amount of cargo (100s of kg) at distributed sites on the lunar surface */
        }
        part 'FN-M-503 L' : MoonToMarsCapabilities::'FN-M-503 L' :> requiredCapabilities {
            doc /* Reposition a moderate amount of cargo (1000s of kg) at the south pole region on the lunar surface */
        }
        part 'FN-M-504 L' : MoonToMarsCapabilities::'FN-M-504 L' :> requiredCapabilities {
            doc /* Reposition a small amount of unconditioned samples and containers (10s of kg) on the lunar surface */
        }
        part 'FN-M-505 L' : MoonToMarsCapabilities::'FN-M-505 L' :> requiredCapabilities {
            doc /* Reposition a large amount of unconditioned samples and containers (100s of kg) on the lunar surface */
        }
        part 'FN-M-506 L' : MoonToMarsCapabilities::'FN-M-506 L' :> requiredCapabilities {
            doc /* Reposition a small amount of refrigerated samples and containers (10s of kg) on the lunar surface */
        }
        part 'FN-M-507 L' : MoonToMarsCapabilities::'FN-M-507 L' :> requiredCapabilities {
            doc /* Reposition a large amount of refrigerated samples and containers (100s of kg) on the lunar surface */
        }
        part 'FN-M-508 L' : MoonToMarsCapabilities::'FN-M-508 L' :> requiredCapabilities {
            doc /* Reposition a small amount of frozen samples and containers (10s of kg) on the lunar surface */
        }
        part 'FN-M-509 L' : MoonToMarsCapabilities::'FN-M-509 L' :> requiredCapabilities {
            doc /* Reposition a large amount of frozen samples and containers (100s of kg) on the lunar surface */
        }
        part 'FN-M-510 L' : MoonToMarsCapabilities::'FN-M-510 L' :> requiredCapabilities {
            doc /* Reposition a large amount of cryogenic samples and containers (100s of kg) on the lunar surface */
        }
        part 'FN-M-601 L' : MoonToMarsCapabilities::'FN-M-601 L' :> requiredCapabilities {
            doc /* Relocate exploration assets at the south pole region of the lunar surface */
        }
        part 'FN-M-602 L' : MoonToMarsCapabilities::'FN-M-602 L' :> requiredCapabilities {
            doc /* Relocate exploration assets at distributed locations outside of the south pole region on the lunar surface */
        }
        part 'FN-M-701 L' : MoonToMarsCapabilities::'FN-M-701 L' :> requiredCapabilities {
            doc /* Operate mobility system(s) in uncrewed mode between crew surface missions */
        }

        // ==========================================================================
        // 3. Capability to Goal Derivations (Total: 220)
        // ==========================================================================
        // Derivations for FN-M-101 L (25 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'AS-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'HS-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LI-07 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LI-08 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LI-09 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'OP-11 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'PPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'SE-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'SE-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-101 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-102 L (10 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'AS-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'PPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'SE-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-102 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-103 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-103 L';
            end goal ::> 'PPS-01 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-104 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-104 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-201 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-201 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-202 L (4 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-202 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-202 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-202 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-202 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-203 L (4 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-203 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-203 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-203 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-203 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-301 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-301 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-302 L (8 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-302 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-303 L (11 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'HS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'HS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-303 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-304 L (5 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-304 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-304 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-304 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-304 L';
            end goal ::> 'SE-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-304 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-305 L (3 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-305 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-305 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-305 L';
            end goal ::> 'OP-05 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-401 L (25 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'AS-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'HS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'HS-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'LI-04 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'LI-08 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'LI-09 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'OP-01 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'OP-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'OP-11 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'OP-12 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'PPS-01 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'PPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'SE-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'TH-02 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-401 L';
            end goal ::> 'TH-04 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-402 L (21 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'HS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LI-04 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LI-07 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LI-08 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LI-09 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'OP-01 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'OP-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'OP-11 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'SE-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'TH-02 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-402 L';
            end goal ::> 'TH-04 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-403 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-403 L';
            end goal ::> 'TH-02 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-501 L (23 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'AS-06 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'HS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'HS-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'LI-04 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'LI-08 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'LI-09 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'OP-01 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'OP-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'OP-11 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'OP-12 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'PPS-01 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'PPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-501 L';
            end goal ::> 'TH-04 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-502 L (7 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'AS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'HS-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-502 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-503 L (15 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'LI-04 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'LI-07 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'LI-08 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'LI-09 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'OP-01 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'OP-06 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'OP-11 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'TH-03 L';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-503 L';
            end goal ::> 'TH-04 LM';
        } :> capabilityToGoals;

        // Derivations for FN-M-504 L (12 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'HS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'HS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'PPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-504 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-505 L (11 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'HS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'HS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'LPS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'LPS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-505 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-506 L (4 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-506 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-506 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-506 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-506 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-507 L (4 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-507 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-507 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-507 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-507 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-508 L (8 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-508 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-509 L (8 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'AS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'HBS-01 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'HBS-02 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'HBS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'OP-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-509 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-510 L (4 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-510 L';
            end goal ::> 'LPS-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-510 L';
            end goal ::> 'SE-03 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-510 L';
            end goal ::> 'SE-04 LM';
        } :> capabilityToGoals;
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-510 L';
            end goal ::> 'TH-11 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-601 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-601 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-602 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-602 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;

        // Derivations for FN-M-701 L (1 goals)
        connection : CapabilityToGoalDerivation {
            end capa ::> 'FN-M-701 L';
            end goal ::> 'LI-06 L';
        } :> capabilityToGoals;

        // ==========================================================================
        // 4. Mobility Use Cases as variants of SubArchitectureUses (Total: 9)
        // ==========================================================================
        variation use case mobilityUses : Uses :> SubArchitectureUses {
            variant use case 'UC-M-101 L' : MoonToMarsUseCases::'UC-M-101 L';
            variant use case 'UC-M-102 L' : MoonToMarsUseCases::'UC-M-102 L';
            variant use case 'UC-M-103 L' : MoonToMarsUseCases::'UC-M-103 L';
            variant use case 'UC-M-301 L' : MoonToMarsUseCases::'UC-M-301 L';
            variant use case 'UC-M-302 L' : MoonToMarsUseCases::'UC-M-302 L';
            variant use case 'UC-M-303 L' : MoonToMarsUseCases::'UC-M-303 L';
            variant use case 'UC-M-401 L' : MoonToMarsUseCases::'UC-M-401 L';
            variant use case 'UC-M-402 L' : MoonToMarsUseCases::'UC-M-402 L';
            variant use case 'UC-M-601 L' : MoonToMarsUseCases::'UC-M-601 L';
            variant use case 'UC-M-602 L' : MoonToMarsUseCases::'UC-M-602 L';
        }

    }

    


}
