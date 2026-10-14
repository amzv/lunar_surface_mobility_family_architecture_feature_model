//
// NASA Moon to Mars Architecture Capabilities Model
// Auto-generated from MoonToMarsCapabilities.sysml
//
// Architectural Rationale:
// In NASA's Moon to Mars Architecture Definition Document (ADD), these elements are
// designated as 'Functions' (FN ID). In this product line architecture, they are modeled
// as Capabilities specializing CoSMAPackage::Capability because they describe high-level,
// campaign/System-of-Systems abilities rather than component-level functional flows.
// Surface mobility vehicle functions (CoSMAPackage::Function) will be decomposed and
// allocated to realize these capabilities.
//

package MoonToMarsCapabilities {
	private import CoSMAPackage::*;
	private import MoonToMarsUseCases::*;

	doc
	/*
	 * NASA Moon to Mars Architecture Capabilities
	 * Total Capabilities: 208
	 * Modeled as parts specializing CoSMAPackage::Capability (NASA ADD 'Functions').
	 * Traceability to Use Cases established via SysML v2 dependency relationships.
	 */

	part def 'FN-A-101 L' :> Capability {
		doc /* Provide robotic systems to assist crew in sunlit areas and non-PSRs on the lunar surface */
	}
	dependency from 'FN-A-101 L' to 'UC-A-104 L';

	part def 'FN-A-102 L' :> Capability {
		doc /* Provide robotic systems to assist crew in PSRs on the lunar surface */
	}
	dependency from 'FN-A-102 L' to 'UC-A-101 L';

	part def 'FN-A-103 L' :> Capability {
		doc /* Provide a robotic system capable of conducting reconnaissance */
	}
	dependency from 'FN-A-103 L' to 'UC-U-102 L', 'UC-U-105 L', 'UC-U-106 L';

	part def 'FN-A-104 L' :> Capability {
		doc /* Perform robotic manipulation of payloads, logistics, and/or equipment on the lunar surface */
	}
	dependency from 'FN-A-104 L' to 'UC-A-103 L', 'UC-A-104 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-704 L', 'UC-U-705 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-712 L', 'UC-U-717 L', 'UC-U-718 L', 'UC-U-719 L', 'UC-U-720 L';

	part def 'FN-A-105 L' :> Capability {
		doc /* Interface robotic system(s) with logistics carriers on the lunar surface */
	}
	dependency from 'FN-A-105 L' to 'UC-A-103 L';

	part def 'FN-A-106 L' :> Capability {
		doc /* Enable repositioning of externally mounted utilization payloads in cislunar space */
	}
	dependency from 'FN-A-106 L' to 'UC-U-202 L', 'UC-U-601 L', 'UC-U-706 L', 'UC-U-707 L', 'UC-U-713 L', 'UC-U-715 L', 'UC-U-721 L', 'UC-U-722 L';

	part def 'FN-A-201 L' :> Capability {
		doc /* Control robotic system(s) in sunlit areas and non-PSRs on the lunar surface from Earth and/or cislunar space */
	}
	dependency from 'FN-A-201 L' to 'UC-A-103 L', 'UC-A-104 L', 'UC-A-105 L', 'UC-A-201 L', 'UC-U-102 L', 'UC-U-105 L', 'UC-U-106 L', 'UC-U-705 L';

	part def 'FN-A-202 L' :> Capability {
		doc /* Control robotic system(s) in PSRs on the lunar surface from Earth and/or cislunar space */
	}
	dependency from 'FN-A-202 L' to 'UC-A-101 L', 'UC-A-106 L', 'UC-A-201 L';

	part def 'FN-A-203 L' :> Capability {
		doc /* Control robotic system(s) in cislunar space from Earth and/or cislunar space */
	}
	dependency from 'FN-A-203 L' to 'UC-A-102 L', 'UC-A-107 L', 'UC-A-202 L';

	part def 'FN-A-204 L' :> Capability {
		doc /* Control robotic system(s) in cislunar space by in-situ crew */
	}
	dependency from 'FN-A-204 L' to 'UC-A-107 L';

	part def 'FN-A-301 L' :> Capability {
		doc /* Monitor robotic system(s) performance and health */
	}
	dependency from 'FN-A-301 L' to 'UC-A-201 L', 'UC-A-202 L';

	part def 'FN-A-302 L' :> Capability {
		doc /* Provide safeguards for automated asset(s) operating near crew */
	}
	dependency from 'FN-A-302 L' to 'UC-A-301 L';

	part def 'FN-A-401 L' :> Capability {
		doc /* Command and control asset(s) from Earth on the lunar surface during uncrewed periods */
	}
	dependency from 'FN-A-401 L' to 'UC-A-402 L';

	part def 'FN-A-402 L' :> Capability {
		doc /* Command and control asset(s) from Earth in cislunar space during uncrewed periods */
	}
	dependency from 'FN-A-402 L' to 'UC-A-401 L';

	part def 'FN-A-403 L' :> Capability {
		doc /* Transition assets between crewed and uncrewed mode on the lunar surface */
	}
	dependency from 'FN-A-403 L' to 'UC-A-402 L';

	part def 'FN-A-404 L' :> Capability {
		doc /* Transition assets between crewed and uncrewed mode in cislunar space */
	}
	dependency from 'FN-A-404 L' to 'UC-A-401 L';

	part def 'FN-C-101 L' :> Capability {
		doc /* Provide communications and data exchange between the lunar surface and Earth */
	}
	dependency from 'FN-C-101 L' to 'UC-A-101 L', 'UC-A-104 L', 'UC-A-106 L', 'UC-I-101 L', 'UC-I-102 L', 'UC-I-103 L', 'UC-I-106 L', 'UC-I-201 L', 'UC-I-202 L', 'UC-I-203 L', 'UC-I-204 L', 'UC-M-301 L', 'UC-M-302 L', 'UC-M-303 L', 'UC-M-601 L', 'UC-M-602 L', 'UC-U-102 L', 'UC-U-103 L', 'UC-U-104 L', 'UC-U-105 L', 'UC-U-106 L', 'UC-U-107 L', 'UC-U-108 L', 'UC-U-201 L', 'UC-U-204 L', 'UC-U-501 L', 'UC-U-504 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-704 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-711 L', 'UC-U-712 L', 'UC-U-716 L', 'UC-U-717 L', 'UC-U-718 L', 'UC-U-719 L', 'UC-U-720 L';

	part def 'FN-C-102 L' :> Capability {
		doc /* Provide communications and data exchange between Earth and cislunar space */
	}
	dependency from 'FN-C-102 L' to 'UC-U-202 L', 'UC-U-203 L', 'UC-U-706 L', 'UC-U-707 L', 'UC-U-713 L', 'UC-U-715 L', 'UC-U-721 L', 'UC-U-722 L', 'UC-U-724 L', 'UC-U-725 L';

	part def 'FN-C-103 L' :> Capability {
		doc /* Provide communications and data exchange between assets on the lunar surface */
	}
	dependency from 'FN-C-103 L' to 'UC-M-301 L', 'UC-M-302 L', 'UC-M-303 L', 'UC-T-103 L', 'UC-U-204 L';

	part def 'FN-C-104 L' :> Capability {
		doc /* Provide communications and data exchange between Earth and deep space */
	}
	dependency from 'FN-C-104 L' to 'UC-U-708 L';

	part def 'FN-C-105 L' :> Capability {
		doc /* Provide high bandwidth, high availability communications and data exchange between the lunar surface and Earth */
	}
	dependency from 'FN-C-105 L' to 'UC-C-101 L', 'UC-U-201 L', 'UC-U-705 L', 'UC-X-203 L';

	part def 'FN-C-106 L' :> Capability {
		doc /* Provide high bandwidth, high availability communications and data exchange between cislunar space and the Earth */
	}
	dependency from 'FN-C-106 L' to 'UC-C-103 L';

	part def 'FN-C-107 L' :> Capability {
		doc /* Provide high bandwidth, high availability communications and data exchange between assets on the lunar surface */
	}
	dependency from 'FN-C-107 L' to 'UC-C-102 L';

	part def 'FN-C-108 L' :> Capability {
		doc /* Provide high bandwidth, high availability communications and data exchange between cislunar space and the lunar surface */
	}
	dependency from 'FN-C-108 L' to 'UC-C-104 L';

	part def 'FN-C-201 L' :> Capability {
		doc /* Provide position, navigation, and timing services at the south pole region on the lunar surface */
	}
	dependency from 'FN-C-201 L' to 'UC-C-202 L', 'UC-C-203 L', 'UC-M-302 L', 'UC-M-303 L', 'UC-M-601 L', 'UC-U-102 L', 'UC-U-103 L', 'UC-U-104 L', 'UC-U-301 L', 'UC-U-302 L', 'UC-U-303 L', 'UC-U-304 L';

	part def 'FN-C-202 L' :> Capability {
		doc /* Provide position, navigation, and timing services at distributed sites on the near side and outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-C-202 L' to 'UC-C-204 L', 'UC-C-205 L', 'UC-M-301 L', 'UC-M-602 L', 'UC-U-105 L', 'UC-U-107 L', 'UC-U-305 L', 'UC-U-307 L';

	part def 'FN-C-203 L' :> Capability {
		doc /* Provide position, navigation, and timing services at the far side and outside the south pole region on the lunar surface */
	}
	dependency from 'FN-C-203 L' to 'UC-C-206 L', 'UC-C-207 L', 'UC-U-106 L', 'UC-U-108 L', 'UC-U-306 L', 'UC-U-308 L';

	part def 'FN-C-204 L' :> Capability {
		doc /* Provide position, navigation, and timing services in cislunar space */
	}
	dependency from 'FN-C-204 L' to 'UC-C-201 L', 'UC-T-102 L', 'UC-U-203 L';

	part def 'FN-C-205 L' :> Capability {
		doc /* Provide a coordinated lunar time scale */
	}
	dependency from 'FN-C-205 L' to 'UC-C-202 L', 'UC-C-203 L', 'UC-C-204 L', 'UC-C-205 L', 'UC-C-206 L', 'UC-C-207 L', 'UC-M-301 L', 'UC-M-302 L', 'UC-M-303 L', 'UC-M-601 L', 'UC-M-602 L', 'UC-U-102 L', 'UC-U-103 L', 'UC-U-104 L', 'UC-U-105 L', 'UC-U-106 L', 'UC-U-107 L', 'UC-U-108 L', 'UC-U-301 L', 'UC-U-302 L', 'UC-U-303 L', 'UC-U-304 L', 'UC-U-305 L', 'UC-U-306 L', 'UC-U-307 L', 'UC-U-308 L';

	part def 'FN-D-101 L' :> Capability {
		doc /* Collect, store, and locally distribute data on the lunar surface */
	}
	dependency from 'FN-D-101 L' to 'UC-D-101 L';

	part def 'FN-D-102 L' :> Capability {
		doc /* Collect, store, and locally distribute data in cislunar space */
	}
	dependency from 'FN-D-102 L' to 'UC-D-102 L';

	part def 'FN-D-103 L' :> Capability {
		doc /* Collect, store, and locally distribute large volumes of data on the lunar surface sufficient to perform real time analysis for in situ decision making */
	}
	dependency from 'FN-D-103 L' to 'UC-D-201 L';

	part def 'FN-D-104 L' :> Capability {
		doc /* Collect, store, and locally distribute large volumes of data in cislunar space sufficient to perform real time analysis for in situ decision making */
	}
	dependency from 'FN-D-104 L' to 'UC-D-201 L';

	part def 'FN-D-105 L' :> Capability {
		doc /* Provide data capabilities, including protection for communication, and interface to support crew medical care on the lunar surface */
	}
	dependency from 'FN-D-105 L' to 'UC-U-602 L', 'UC-X-101 L';

	part def 'FN-D-106 L' :> Capability {
		doc /* Provide data capabilities, including protection for communication, and interface to support crew medical care in cislunar space */
	}
	dependency from 'FN-D-106 L' to 'UC-U-601 L', 'UC-X-102 L';

	part def 'FN-D-201 L' :> Capability {
		doc /* Process data locally on the lunar surface */
	}
	dependency from 'FN-D-201 L' to 'UC-D-101 L';

	part def 'FN-D-202 L' :> Capability {
		doc /* Process data locally in cislunar space */
	}
	dependency from 'FN-D-202 L' to 'UC-D-102 L';

	part def 'FN-D-203 L' :> Capability {
		doc /* Process large volumes of data locally on the lunar surface sufficient to perform real time analysis for in situ decision making */
	}
	dependency from 'FN-D-203 L' to 'UC-D-201 L';

	part def 'FN-D-204 L' :> Capability {
		doc /* Process large volumes of data locally in cislunar space sufficient to perform real time analysis for in situ decision making */
	}
	dependency from 'FN-D-204 L' to 'UC-D-201 L';

	part def 'FN-G-101 L' :> Capability {
		doc /* Provide ground services on Earth */
	}
	dependency from 'FN-G-101 L' to 'UC-T-101 L';

	part def 'FN-G-102 L' :> Capability {
		doc /* Stack and integrate system(s) on Earth */
	}
	dependency from 'FN-G-102 L' to 'UC-T-101 L';

	part def 'FN-G-103 L' :> Capability {
		doc /* Manage consumables and propellant */
	}
	dependency from 'FN-G-103 L' to 'UC-T-101 L';

	part def 'FN-G-104 L' :> Capability {
		doc /* Enable vehicle launch(es) */
	}
	dependency from 'FN-G-104 L' to 'UC-T-101 L';

	part def 'FN-G-105 L' :> Capability {
		doc /* Enable multiple launch attempts for vehicle(s) */
	}
	dependency from 'FN-G-105 L' to 'UC-T-101 L';

	part def 'FN-G-106 L' :> Capability {
		doc /* Provide ground services on Earth to support large nuclear assets */
	}
	dependency from 'FN-G-106 L' to 'UC-G-101 L';

	part def 'FN-G-107 L' :> Capability {
		doc /* Enable vehicle launch(es)   to support large nuclear assets */
	}
	dependency from 'FN-G-107 L' to 'UC-G-101 L';

	part def 'FN-G-201 L' :> Capability {
		doc /* Recover crew after Earth landing */
	}
	dependency from 'FN-G-201 L' to 'UC-T-108 L';

	part def 'FN-G-202 L' :> Capability {
		doc /* Recover cargo after Earth landing */
	}
	dependency from 'FN-G-202 L' to 'UC-T-203 L';

	part def 'FN-H-101 L' :> Capability {
		doc /* Enable a pressurized, habitable environment on the lunar surface for short durations (days to weeks) */
	}
	dependency from 'FN-H-101 L' to 'UC-H-101 L';

	part def 'FN-H-102 L' :> Capability {
		doc /* Enable a pressurized, habitable environment on the lunar surface for mid-duration (month+) use */
	}
	dependency from 'FN-H-102 L' to 'UC-H-102 L';

	part def 'FN-H-103 L' :> Capability {
		doc /* Enable a pressurized, habitable environment in cislunar space */
	}
	dependency from 'FN-H-103 L' to 'UC-T-102 L';

	part def 'FN-H-104 L' :> Capability {
		doc /* Enable a pressurized, habitable environment in cislunar space for mid-durations (month+) */
	}
	dependency from 'FN-H-104 L' to 'UC-H-103 L';

	part def 'FN-H-105 L' :> Capability {
		doc /* Enable a pressurized, habitable environment in cislunar space for long-durations (year+) */
	}
	dependency from 'FN-H-105 L' to 'UC-H-104 L';

	part def 'FN-H-201 L' :> Capability {
		doc /* Operate habitation system(s) in uncrewed mode between crewed missions on the lunar surface */
	}
	dependency from 'FN-H-201 L' to 'UC-H-101 L', 'UC-H-102 L', 'UC-H-105 L';

	part def 'FN-H-202 L' :> Capability {
		doc /* Operate habitation system(s) in uncrewed mode between crewed missions in cislunar space */
	}
	dependency from 'FN-H-202 L' to 'UC-H-103 L', 'UC-H-104 L', 'UC-H-106 L';

	part def 'FN-I-101 L' :> Capability {
		doc /* Collect water/ice from the south pole region of the lunar surface */
	}
	dependency from 'FN-I-101 L' to 'UC-I-103 L';

	part def 'FN-I-102 L' :> Capability {
		doc /* Produce scalable quantities of oxygen from lunar regolith */
	}
	dependency from 'FN-I-102 L' to 'UC-I-102 L';

	part def 'FN-I-103 L' :> Capability {
		doc /* Produce scalable quantities of water from in-situ materials on the lunar surface */
	}
	dependency from 'FN-I-103 L' to 'UC-I-103 L';

	part def 'FN-I-104 L' :> Capability {
		doc /* Conduct ISRU utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-I-104 L' to 'UC-I-101 L';

	part def 'FN-I-105 L' :> Capability {
		doc /* Store oxygen on the lunar surface */
	}
	dependency from 'FN-I-105 L' to 'UC-I-102 L';

	part def 'FN-I-106 L' :> Capability {
		doc /* Store collected water/ice on the lunar surface */
	}
	dependency from 'FN-I-106 L' to 'UC-I-103 L';

	part def 'FN-I-107 L' :> Capability {
		doc /* Transport scalable quantities of oxygen produced to exploration elements */
	}
	dependency from 'FN-I-107 L' to 'UC-I-102 L';

	part def 'FN-I-108 L' :> Capability {
		doc /* Transport scalable quantities of water produced to exploration elements */
	}
	dependency from 'FN-I-108 L' to 'UC-I-103 L';

	part def 'FN-I-201 L' :> Capability {
		doc /* Collect regolith at sub-scale to support demonstration using scalable capability */
	}
	dependency from 'FN-I-201 L' to 'UC-I-102 L', 'UC-I-106 L', 'UC-I-202 L', 'UC-I-203 L';

	part def 'FN-I-202 L' :> Capability {
		doc /* Conduct regolith recovery demonstration utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-I-202 L' to 'UC-I-106 L';

	part def 'FN-I-203 L' :> Capability {
		doc /* Provide storage for collected regolith */
	}
	dependency from 'FN-I-203 L' to 'UC-I-102 L';

	part def 'FN-I-204 L' :> Capability {
		doc /* Process and refine scalable quantities of in-situ feedstock resources on the lunar surface */
	}
	dependency from 'FN-I-204 L' to 'UC-I-106 L', 'UC-I-201 L', 'UC-I-202 L', 'UC-I-203 L';

	part def 'FN-I-205 L' :> Capability {
		doc /* Conduct autonomous construction utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-I-205 L' to 'UC-I-201 L', 'UC-I-202 L';

	part def 'FN-I-206 L' :> Capability {
		doc /* Conduct advanced manufacturing utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-I-206 L' to 'UC-I-204 L';

	part def 'FN-I-207 L' :> Capability {
		doc /* Conduct regolith-based additive/subtractive manufacturing utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-I-207 L' to 'UC-I-203 L';

	part def 'FN-L-101 L' :> Capability {
		doc /* Provide mating between pressurized assets on the lunar surface */
	}
	dependency from 'FN-L-101 L' to 'UC-L-201 L';

	part def 'FN-L-201 L' :> Capability {
		doc /* Transfer pressurized cargo into habitable assets on the lunar surface */
	}
	dependency from 'FN-L-201 L' to 'UC-L-201 L';

	part def 'FN-L-202 L' :> Capability {
		doc /* Transfer pressurized cargo into habitable assets in cislunar space */
	}
	dependency from 'FN-L-202 L' to 'UC-L-202 L';

	part def 'FN-L-203 L' :> Capability {
		doc /* Transfer water to habitable assets on the lunar surface */
	}
	dependency from 'FN-L-203 L' to 'UC-I-104 L', 'UC-L-201 L';

	part def 'FN-L-204 L' :> Capability {
		doc /* Transfer water to habitable assets in cislunar space */
	}
	dependency from 'FN-L-204 L' to 'UC-L-202 L';

	part def 'FN-L-205 L' :> Capability {
		doc /* Transfer gases to habitable assets on the lunar surface */
	}
	dependency from 'FN-L-205 L' to 'UC-I-105 L', 'UC-L-201 L';

	part def 'FN-L-206 L' :> Capability {
		doc /* Transfer gases to habitable assets in cislunar space */
	}
	dependency from 'FN-L-206 L' to 'UC-L-202 L';

	part def 'FN-L-301 L' :> Capability {
		doc /* Manage waste from habitable asset(s) on the lunar surface */
	}
	dependency from 'FN-L-301 L' to 'UC-H-101 L', 'UC-H-102 L', 'UC-L-201 L';

	part def 'FN-L-302 L' :> Capability {
		doc /* Manage waste from habitable asset(s) in cislunar space */
	}
	dependency from 'FN-L-302 L' to 'UC-L-202 L';

	part def 'FN-M-101 L' :> Capability {
		doc /* Enable crew lunar surface extravehicular activity in sunlit areas and non-PSRs */
	}
	dependency from 'FN-M-101 L' to 'UC-I-101 L', 'UC-I-102 L', 'UC-I-103 L', 'UC-I-106 L', 'UC-M-101 L', 'UC-M-301 L', 'UC-M-302 L', 'UC-U-103 L', 'UC-U-107 L', 'UC-U-108 L', 'UC-U-204 L', 'UC-U-301 L', 'UC-U-302 L', 'UC-U-305 L', 'UC-U-306 L', 'UC-U-307 L', 'UC-U-308 L', 'UC-U-501 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-704 L', 'UC-U-705 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-712 L', 'UC-U-716 L', 'UC-U-717 L', 'UC-U-718 L', 'UC-U-720 L';

	part def 'FN-M-102 L' :> Capability {
		doc /* Enable crew lunar surface extravehicular activity in PSRs */
	}
	dependency from 'FN-M-102 L' to 'UC-M-101 L', 'UC-M-303 L', 'UC-U-104 L', 'UC-U-303 L', 'UC-U-304 L', 'UC-U-703 L', 'UC-U-716 L', 'UC-U-717 L';

	part def 'FN-M-103 L' :> Capability {
		doc /* Enable crew lunar surface extravehicular activities at the lunar far side region */
	}
	dependency from 'FN-M-103 L' to 'UC-U-711 L';

	part def 'FN-M-104 L' :> Capability {
		doc /* Enable crew extravehicular activity in cislunar space */
	}
	dependency from 'FN-M-104 L' to 'UC-M-102 L';

	part def 'FN-M-201 L' :> Capability {
		doc /* Enable the cleaning of EVA equipment and tools */
	}
	dependency from 'FN-M-201 L' to 'UC-M-103 L';

	part def 'FN-M-202 L' :> Capability {
		doc /* Enable maintaining and servicing of the EVA system in a habitable environment */
	}
	dependency from 'FN-M-202 L' to 'UC-M-101 L';

	part def 'FN-M-203 L' :> Capability {
		doc /* Ingress/egress from habitable asset(s) to lunar surface vacuum */
	}
	dependency from 'FN-M-203 L' to 'UC-M-101 L';

	part def 'FN-M-301 L' :> Capability {
		doc /* Ingress/egress from habitable asset(s) to cislunar vacuum */
	}
	dependency from 'FN-M-301 L' to 'UC-M-102 L';

	part def 'FN-M-302 L' :> Capability {
		doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs in the south pole region on the lunar surface */
	}
	dependency from 'FN-M-302 L' to 'UC-M-302 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-717 L';

	part def 'FN-M-303 L' :> Capability {
		doc /* Enable local unpressurized surface mobility in sunlit areas and non-PSRs at distributed sites on the lunar surface */
	}
	dependency from 'FN-M-303 L' to 'UC-M-301 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-704 L', 'UC-U-718 L';

	part def 'FN-M-304 L' :> Capability {
		doc /* Enable local unpressurized surface mobility in PSRs at the south pole region of the lunar surface */
	}
	dependency from 'FN-M-304 L' to 'UC-M-303 L', 'UC-U-703 L', 'UC-U-717 L';

	part def 'FN-M-305 L' :> Capability {
		doc /* Enable pressurized surface mobility in sunlit areas and non-PSRs */
	}
	dependency from 'FN-M-305 L' to 'UC-M-302 L';

	part def 'FN-M-401 L' :> Capability {
		doc /* Unload a limited amount of cargo (100s of kg) on the lunar surface */
	}
	dependency from 'FN-M-401 L' to 'UC-I-203 L', 'UC-I-204 L', 'UC-L-201 L', 'UC-M-402 L', 'UC-U-204 L', 'UC-U-501 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-711 L', 'UC-U-716 L', 'UC-U-717 L', 'UC-U-728 L';

	part def 'FN-M-402 L' :> Capability {
		doc /* Unload a moderate amount of cargo (1000s of kg) on the lunar surface */
	}
	dependency from 'FN-M-402 L' to 'UC-I-101 L', 'UC-I-102 L', 'UC-I-103 L', 'UC-I-106 L', 'UC-I-201 L', 'UC-I-202 L', 'UC-L-201 L', 'UC-M-402 L', 'UC-U-204 L', 'UC-U-504 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-704 L', 'UC-U-705 L', 'UC-U-717 L', 'UC-U-718 L';

	part def 'FN-M-403 L' :> Capability {
		doc /* Unload large assets on the lunar surface */
	}
	dependency from 'FN-M-403 L' to 'UC-M-401 L';

	part def 'FN-M-501 L' :> Capability {
		doc /* Reposition a limited amount of cargo (100s of kg) in the south pole region on the lunar surface */
	}
	dependency from 'FN-M-501 L' to 'UC-I-203 L', 'UC-I-204 L', 'UC-L-201 L', 'UC-U-501 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-711 L', 'UC-U-716 L', 'UC-U-717 L', 'UC-U-728 L';

	part def 'FN-M-502 L' :> Capability {
		doc /* Reposition a limited amount of cargo (100s of kg) at distributed sites on the lunar surface */
	}
	dependency from 'FN-M-502 L' to 'UC-U-701 L', 'UC-U-702 L', 'UC-U-704 L', 'UC-U-709 L', 'UC-U-718 L';

	part def 'FN-M-503 L' :> Capability {
		doc /* Reposition a moderate amount of cargo (1000s of kg) at the south pole region on the lunar surface */
	}
	dependency from 'FN-M-503 L' to 'UC-I-101 L', 'UC-I-102 L', 'UC-I-103 L', 'UC-I-106 L', 'UC-I-201 L', 'UC-I-202 L', 'UC-L-201 L', 'UC-U-703 L', 'UC-U-717 L';

	part def 'FN-M-504 L' :> Capability {
		doc /* Reposition a small amount of unconditioned samples and containers (10s of kg) on the lunar surface */
	}
	dependency from 'FN-M-504 L' to 'UC-T-301 L', 'UC-U-602 L';

	part def 'FN-M-505 L' :> Capability {
		doc /* Reposition a large amount of unconditioned samples and containers (100s of kg) on the lunar surface */
	}
	dependency from 'FN-M-505 L' to 'UC-T-302 L';

	part def 'FN-M-506 L' :> Capability {
		doc /* Reposition a small amount of refrigerated samples and containers (10s of kg) on the lunar surface */
	}
	dependency from 'FN-M-506 L' to 'UC-T-303 L', 'UC-U-602 L';

	part def 'FN-M-507 L' :> Capability {
		doc /* Reposition a large amount of refrigerated samples and containers (100s of kg) on the lunar surface */
	}
	dependency from 'FN-M-507 L' to 'UC-T-304 L';

	part def 'FN-M-508 L' :> Capability {
		doc /* Reposition a small amount of frozen samples and containers (10s of kg) on the lunar surface */
	}
	dependency from 'FN-M-508 L' to 'UC-T-305 L', 'UC-U-602 L';

	part def 'FN-M-509 L' :> Capability {
		doc /* Reposition a large amount of frozen samples and containers (100s of kg) on the lunar surface */
	}
	dependency from 'FN-M-509 L' to 'UC-T-306 L';

	part def 'FN-M-510 L' :> Capability {
		doc /* Reposition a large amount of cryogenic samples and containers (100s of kg) on the lunar surface */
	}
	dependency from 'FN-M-510 L' to 'UC-T-307 L';

	part def 'FN-M-601 L' :> Capability {
		doc /* Relocate exploration assets at the south pole region of the lunar surface */
	}
	dependency from 'FN-M-601 L' to 'UC-M-601 L';

	part def 'FN-M-602 L' :> Capability {
		doc /* Relocate exploration assets at distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-M-602 L' to 'UC-M-602 L';

	part def 'FN-M-701 L' :> Capability {
		doc /* Operate mobility system(s) in uncrewed mode between crew surface missions */
	}
	dependency from 'FN-M-701 L' to 'UC-M-601 L', 'UC-M-602 L';

	part def 'FN-P-101 L' :> Capability {
		doc /* Generate power in the south pole region on the lunar surface */
	}
	dependency from 'FN-P-101 L' to 'UC-P-101 L';

	part def 'FN-P-102 L' :> Capability {
		doc /* Generate power at multiple distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-P-102 L' to 'UC-P-102 L';

	part def 'FN-P-201 L' :> Capability {
		doc /* Store energy at multiple distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-P-201 L' to 'UC-P-102 L';

	part def 'FN-P-202 L' :> Capability {
		doc /* Store energy in the south pole region on the lunar surface */
	}
	dependency from 'FN-P-202 L' to 'UC-P-101 L';

	part def 'FN-P-301 L' :> Capability {
		doc /* Distribute power in the south pole region on the lunar surface */
	}
	dependency from 'FN-P-301 L' to 'UC-P-301 L', 'UC-U-201 L';

	part def 'FN-P-302 L' :> Capability {
		doc /* Distribute power at multiple distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-P-302 L' to 'UC-P-302 L', 'UC-U-201 L';

	part def 'FN-P-303 L' :> Capability {
		doc /* Distribute power to utilization payloads and/or equipment in cislunar space */
	}
	dependency from 'FN-P-303 L' to 'UC-U-723 L', 'UC-U-724 L', 'UC-U-725 L';

	part def 'FN-P-304 L' :> Capability {
		doc /* Distribute power to utilization payloads and/or equipment in deep space */
	}
	dependency from 'FN-P-304 L' to 'UC-U-708 L';

	part def 'FN-P-305 L' :> Capability {
		doc /* Provide bi-directional power exchange capability */
	}
	dependency from 'FN-P-305 L' to 'UC-P-301 L', 'UC-P-302 L';

	part def 'FN-P-401 L' :> Capability {
		doc /* Provide power for deployed surface utilization payloads(s) and/or equipment */
	}
	dependency from 'FN-P-401 L' to 'UC-I-102 L', 'UC-I-103 L', 'UC-I-106 L', 'UC-I-202 L', 'UC-I-203 L', 'UC-U-501 L', 'UC-U-728 L';

	part def 'FN-P-402 L' :> Capability {
		doc /* Provide power for deployed external surface utilization payloads(s) and/or equipment for mid- (month+) to long-durations (year+) */
	}
	dependency from 'FN-P-402 L' to 'UC-I-101 L', 'UC-I-201 L', 'UC-I-204 L', 'UC-U-204 L', 'UC-U-504 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-704 L', 'UC-U-705 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-711 L', 'UC-U-716 L', 'UC-U-717 L', 'UC-U-718 L';

	part def 'FN-T-101 L' :> Capability {
		doc /* Transport crew from Earth to cislunar space */
	}
	dependency from 'FN-T-101 L' to 'UC-T-101 L';

	part def 'FN-T-102 L' :> Capability {
		doc /* Transport crew from cislunar space to lunar surface sites in the south pole region */
	}
	dependency from 'FN-T-102 L' to 'UC-T-104 L', 'UC-T-105 L';

	part def 'FN-T-103 L' :> Capability {
		doc /* Transport crew from cislunar space to distributed sites outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-T-103 L' to 'UC-T-104 L', 'UC-T-106 L';

	part def 'FN-T-104 L' :> Capability {
		doc /* Transport crew from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-104 L' to 'UC-T-104 L', 'UC-T-105 L', 'UC-T-107 L';

	part def 'FN-T-105 L' :> Capability {
		doc /* Transport crew from cislunar space to Earth */
	}
	dependency from 'FN-T-105 L' to 'UC-T-108 L';

	part def 'FN-T-106 L' :> Capability {
		doc /* Rendezvous, proximity operations, mating and unmating of assets in cislunar space */
	}
	dependency from 'FN-T-106 L' to 'UC-L-202 L', 'UC-T-102 L', 'UC-T-103 L';

	part def 'FN-T-107 L' :> Capability {
		doc /* Enable crew habitation during transit from Earth to cislunar space */
	}
	dependency from 'FN-T-107 L' to 'UC-T-101 L';

	part def 'FN-T-108 L' :> Capability {
		doc /* Enable crew habitation during transit from cislunar space to lunar surface sites in the south pole region */
	}
	dependency from 'FN-T-108 L' to 'UC-T-104 L', 'UC-T-105 L';

	part def 'FN-T-109 L' :> Capability {
		doc /* Enable crew habitation during transit from cislunar space to distributed sites outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-T-109 L' to 'UC-T-104 L', 'UC-T-106 L';

	part def 'FN-T-110 L' :> Capability {
		doc /* Enable crew habitation during transit from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-110 L' to 'UC-T-104 L', 'UC-T-105 L', 'UC-T-107 L';

	part def 'FN-T-111 L' :> Capability {
		doc /* Enable crew habitation during transit from cislunar space to Earth */
	}
	dependency from 'FN-T-111 L' to 'UC-T-108 L';

	part def 'FN-T-112 L' :> Capability {
		doc /* Enable abort(s) to safety */
	}
	dependency from 'FN-T-112 L' to 'UC-T-101 L';

	part def 'FN-T-201 L' :> Capability {
		doc /* Transport a limited amount of cargo (100s of kg) from Earth to south pole region sites on the lunar surface */
	}
	dependency from 'FN-T-201 L' to 'UC-I-203 L', 'UC-I-204 L', 'UC-L-201 L', 'UC-U-204 L', 'UC-U-501 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-703 L', 'UC-U-709 L', 'UC-U-710 L', 'UC-U-712 L', 'UC-U-717 L', 'UC-U-719 L', 'UC-U-720 L', 'UC-U-728 L';

	part def 'FN-T-202 L' :> Capability {
		doc /* Transport a moderate amount of cargo (1000s of kg) from Earth to south pole region sites on the lunar surface */
	}
	dependency from 'FN-T-202 L' to 'UC-I-101 L', 'UC-I-102 L', 'UC-I-103 L', 'UC-I-104 L', 'UC-I-105 L', 'UC-I-106 L', 'UC-I-201 L', 'UC-I-202 L', 'UC-L-201 L', 'UC-U-204 L', 'UC-U-504 L', 'UC-U-703 L', 'UC-U-705 L', 'UC-U-717 L';

	part def 'FN-T-203 L' :> Capability {
		doc /* Transport a limited amount of cargo (100s of kg) from Earth to distributed sites outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-T-203 L' to 'UC-T-201 L', 'UC-U-204 L', 'UC-U-704 L', 'UC-U-709 L', 'UC-U-712 L', 'UC-U-716 L', 'UC-U-718 L', 'UC-U-719 L', 'UC-U-720 L';

	part def 'FN-T-204 L' :> Capability {
		doc /* Transport a moderate amount of cargo (1000s of kg) from Earth to distributed sites outside of the south pole region on the lunar surface */
	}
	dependency from 'FN-T-204 L' to 'UC-T-201 L', 'UC-U-204 L', 'UC-U-701 L', 'UC-U-702 L', 'UC-U-704 L', 'UC-U-705 L', 'UC-U-718 L';

	part def 'FN-T-205 L' :> Capability {
		doc /* Transport a limited amount of cargo (100s of kg) from Earth to the far side of the lunar surface */
	}
	dependency from 'FN-T-205 L' to 'UC-U-711 L';

	part def 'FN-T-206 L' :> Capability {
		doc /* Transport large asset(s) from Earth to the lunar surface */
	}
	dependency from 'FN-T-206 L' to 'UC-T-202 L';

	part def 'FN-T-207 L' :> Capability {
		doc /* Transport a small amount of cargo (10s of kg) from the lunar surface to Earth */
	}
	dependency from 'FN-T-207 L' to 'UC-T-301 L', 'UC-T-303 L', 'UC-T-305 L';

	part def 'FN-T-208 L' :> Capability {
		doc /* Transport a large amount of cargo (100s of kg) from the lunar surface to Earth */
	}
	dependency from 'FN-T-208 L' to 'UC-T-302 L', 'UC-T-304 L', 'UC-T-306 L', 'UC-T-307 L';

	part def 'FN-T-209 L' :> Capability {
		doc /* Transport a small amount of cargo (10s of kg) from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-209 L' to 'UC-T-204 L', 'UC-T-301 L', 'UC-T-303 L', 'UC-T-305 L';

	part def 'FN-T-210 L' :> Capability {
		doc /* Transport a large amount of cargo (100s of kg) from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-210 L' to 'UC-T-204 L', 'UC-T-302 L', 'UC-T-304 L', 'UC-T-306 L', 'UC-T-307 L';

	part def 'FN-T-211 L' :> Capability {
		doc /* Transport a small amount of cargo (10s of kg) from cislunar space to Earth */
	}
	dependency from 'FN-T-211 L' to 'UC-T-203 L', 'UC-T-301 L', 'UC-T-303 L', 'UC-T-305 L', 'UC-T-308 L', 'UC-T-310 L', 'UC-T-312 L';

	part def 'FN-T-212 L' :> Capability {
		doc /* Transport a large amount of cargo (100s of kg) from cislunar space to Earth */
	}
	dependency from 'FN-T-212 L' to 'UC-T-203 L', 'UC-T-302 L', 'UC-T-304 L', 'UC-T-306 L', 'UC-T-307 L', 'UC-T-309 L', 'UC-T-311 L', 'UC-T-313 L';

	part def 'FN-T-213 L' :> Capability {
		doc /* Transport cargo from Earth to cislunar space */
	}
	dependency from 'FN-T-213 L' to 'UC-L-202 L', 'UC-U-202 L', 'UC-U-502 L', 'UC-U-503 L', 'UC-U-706 L', 'UC-U-707 L', 'UC-U-713 L', 'UC-U-715 L', 'UC-U-721 L', 'UC-U-722 L', 'UC-U-723 L', 'UC-U-724 L', 'UC-U-725 L';

	part def 'FN-T-214 L' :> Capability {
		doc /* Provide delivery of live, actively growing biological specimens to cislunar space, including late load of cargo prior to launch */
	}
	dependency from 'FN-T-214 L' to 'UC-U-601 L';

	part def 'FN-T-215 L' :> Capability {
		doc /* Transport cargo from Earth to assets in deep space */
	}
	dependency from 'FN-T-215 L' to 'UC-U-708 L';

	part def 'FN-T-216 L' :> Capability {
		doc /* Deliver free flying asset(s) from Earth to cislunar space */
	}
	dependency from 'FN-T-216 L' to 'UC-U-203 L', 'UC-U-715 L';

	part def 'FN-T-217 L' :> Capability {
		doc /* Transport exploration asset(s) from Earth to cislunar space */
	}
	dependency from 'FN-T-217 L' to 'UC-T-103 L';

	part def 'FN-T-301 L' :> Capability {
		doc /* Provide resources to condition refrigerated sample containers during transit from the lunar surface to Earth */
	}
	dependency from 'FN-T-301 L' to 'UC-T-303 L', 'UC-T-304 L';

	part def 'FN-T-302 L' :> Capability {
		doc /* Provide resources to condition frozen sample containers during transit from the lunar surface to Earth */
	}
	dependency from 'FN-T-302 L' to 'UC-T-305 L', 'UC-T-306 L';

	part def 'FN-T-303 L' :> Capability {
		doc /* Provide resources to condition cryogenic sample containers during transit from the lunar surface to Earth */
	}
	dependency from 'FN-T-303 L' to 'UC-T-307 L';

	part def 'FN-T-304 L' :> Capability {
		doc /* Provide resources to condition refrigerated sample containers during transit from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-304 L' to 'UC-T-303 L', 'UC-T-304 L';

	part def 'FN-T-305 L' :> Capability {
		doc /* Provide resources to condition frozen sample containers during transit from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-305 L' to 'UC-T-305 L', 'UC-T-306 L';

	part def 'FN-T-306 L' :> Capability {
		doc /* Provide resources to condition cryogenic sample containers during transit from the lunar surface to cislunar space */
	}
	dependency from 'FN-T-306 L' to 'UC-T-307 L';

	part def 'FN-T-307 L' :> Capability {
		doc /* Provide resources to condition refrigerated sample containers during transit from cislunar space to Earth */
	}
	dependency from 'FN-T-307 L' to 'UC-T-303 L', 'UC-T-304 L', 'UC-T-310 L', 'UC-T-311 L';

	part def 'FN-T-308 L' :> Capability {
		doc /* Provide resources to condition frozen sample containers during transit from cislunar space to Earth */
	}
	dependency from 'FN-T-308 L' to 'UC-T-305 L', 'UC-T-306 L', 'UC-T-312 L', 'UC-T-313 L';

	part def 'FN-T-309 L' :> Capability {
		doc /* Provide resources to condition cryogenic sample containers during transit from cislunar space to Earth */
	}
	dependency from 'FN-T-309 L' to 'UC-T-307 L';

	part def 'FN-T-401 L' :> Capability {
		doc /* Provide precision landing for crew transport to the lunar surface */
	}
	dependency from 'FN-T-401 L' to 'UC-T-401 L';

	part def 'FN-T-402 L' :> Capability {
		doc /* Provide precision landing for cargo transport to the lunar surface */
	}
	dependency from 'FN-T-402 L' to 'UC-T-201 L', 'UC-T-202 L', 'UC-T-402 L';

	part def 'FN-T-403 L' :> Capability {
		doc /* Enable landing on the lunar surface under all lighting conditions */
	}
	dependency from 'FN-T-403 L' to 'UC-T-201 L', 'UC-T-202 L', 'UC-T-401 L', 'UC-T-402 L';

	part def 'FN-U-101 L' :> Capability {
		doc /* Observe and sense the lunar surface from lunar orbit */
	}
	dependency from 'FN-U-101 L' to 'UC-U-101 L';

	part def 'FN-U-102 L' :> Capability {
		doc /* Capture imagery on the lunar surface */
	}
	dependency from 'FN-U-102 L' to 'UC-U-103 L', 'UC-U-104 L', 'UC-U-107 L', 'UC-U-108 L', 'UC-U-301 L', 'UC-U-302 L', 'UC-U-303 L', 'UC-U-304 L', 'UC-U-305 L', 'UC-U-306 L', 'UC-U-307 L', 'UC-U-308 L';

	part def 'FN-U-103 L' :> Capability {
		doc /* Conduct resource identification utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-U-103 L' to 'UC-I-101 L', 'UC-I-102 L', 'UC-I-103 L', 'UC-I-106 L', 'UC-U-717 L', 'UC-U-718 L';

	part def 'FN-U-201 L' :> Capability {
		doc /* Provide locations to host utilization payload(s) and/or equipment in deep space */
	}
	dependency from 'FN-U-201 L' to 'UC-U-708 L';

	part def 'FN-U-202 L' :> Capability {
		doc /* Provide extravehicular utilization accommodation, interfaces, and resources, operable during crewed and uncrewed increments, in cislunar space */
	}
	dependency from 'FN-U-202 L' to 'UC-U-202 L', 'UC-U-601 L', 'UC-U-706 L', 'UC-U-707 L', 'UC-U-713 L', 'UC-U-715 L', 'UC-U-721 L', 'UC-U-722 L';

	part def 'FN-U-203 L' :> Capability {
		doc /* Provide extravehicular utilization accommodation, interfaces, and resources, operable during crewed and uncrewed increments, on the lunar surface */
	}
	dependency from 'FN-U-203 L' to 'UC-U-602 L', 'UC-U-712 L', 'UC-U-719 L', 'UC-U-720 L';

	part def 'FN-U-204 L' :> Capability {
		doc /* Provide intravehicular activity facilities, utilization accommodation, and resources, operable during crewed and uncrewed increments, on the lunar surface */
	}
	dependency from 'FN-U-204 L' to 'UC-U-201 L', 'UC-U-602 L';

	part def 'FN-U-205 L' :> Capability {
		doc /* Provide intravehicular activity facilities, utilization accommodation, and resources, operable during crewed and uncrewed increments, in cislunar space */
	}
	dependency from 'FN-U-205 L' to 'UC-U-601 L', 'UC-U-723 L', 'UC-U-724 L', 'UC-U-725 L';

	part def 'FN-U-206 L' :> Capability {
		doc /* Provide intravehicular utilization accommodation and resources during crew transit between Earth and cislunar space */
	}
	dependency from 'FN-U-206 L' to 'UC-U-603 L', 'UC-U-714 L';

	part def 'FN-U-301 L' :> Capability {
		doc /* Provide capability to recover and package subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
	}
	dependency from 'FN-U-301 L' to 'UC-M-103 L';

	part def 'FN-U-302 L' :> Capability {
		doc /* Provide capability to recover and package subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
	}
	dependency from 'FN-U-302 L' to 'UC-M-103 L';

	part def 'FN-U-303 L' :> Capability {
		doc /* Provide capability to recover and package surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
	}
	dependency from 'FN-U-303 L' to 'UC-M-103 L', 'UC-U-301 L', 'UC-U-305 L', 'UC-U-306 L';

	part def 'FN-U-304 L' :> Capability {
		doc /* Provide capability to recover and package surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
	}
	dependency from 'FN-U-304 L' to 'UC-M-103 L', 'UC-U-303 L';

	part def 'FN-U-305 L' :> Capability {
		doc /* Provide capability to recover and package deep subsurface samples, including drill cores, maintaining scientific integrity of the samples, from non-PSRs and sunlit regions on the lunar surface */
	}
	dependency from 'FN-U-305 L' to 'UC-M-103 L', 'UC-U-302 L', 'UC-U-307 L', 'UC-U-308 L';

	part def 'FN-U-306 L' :> Capability {
		doc /* Provide capability to recover and package deep subsurface samples, including drill cores, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
	}
	dependency from 'FN-U-306 L' to 'UC-M-103 L', 'UC-U-304 L';

	part def 'FN-U-401 L' :> Capability {
		doc /* Stow collected unconditioned samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
	}
	dependency from 'FN-U-401 L' to 'UC-T-301 L', 'UC-T-302 L', 'UC-U-602 L';

	part def 'FN-U-402 L' :> Capability {
		doc /* Stow refrigerated samples during transport from the Lunar Surface to Earth, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-402 L' to 'UC-T-303 L', 'UC-T-304 L';

	part def 'FN-U-403 L' :> Capability {
		doc /* Stow frozen samples during transport from the Lunar Surface to Earth, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-403 L' to 'UC-T-305 L', 'UC-T-306 L';

	part def 'FN-U-404 L' :> Capability {
		doc /* Stow cryogenic samples during transport from the Lunar Surface to Earth, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-404 L' to 'UC-T-307 L';

	part def 'FN-U-405 L' :> Capability {
		doc /* Stow refrigerated samples during transport from the Lunar Surface to cislunar space, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-405 L' to 'UC-T-303 L', 'UC-T-304 L';

	part def 'FN-U-406 L' :> Capability {
		doc /* Stow frozen samples during transport from the Lunar Surface to cislunar space, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-406 L' to 'UC-T-305 L', 'UC-T-306 L';

	part def 'FN-U-407 L' :> Capability {
		doc /* Stow cryogenic samples during transport from the Lunar Surface to cislunar space, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-407 L' to 'UC-T-307 L';

	part def 'FN-U-408 L' :> Capability {
		doc /* Stow refrigerated samples during transport from cislunar space to Earth, while maintaining scientific integrity of samples */
	}
	dependency from 'FN-U-408 L' to 'UC-T-303 L', 'UC-T-304 L', 'UC-T-310 L', 'UC-T-311 L';

	part def 'FN-U-409 L' :> Capability {
		doc /* Stow frozen samples during transport from cislunar space to Earth, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-409 L' to 'UC-T-305 L', 'UC-T-306 L', 'UC-T-312 L', 'UC-T-313 L';

	part def 'FN-U-410 L' :> Capability {
		doc /* Stow cryogenic samples during transport from cislunar space to Earth, while maintaing scientific integrity of samples */
	}
	dependency from 'FN-U-410 L' to 'UC-T-307 L';

	part def 'FN-U-411 L' :> Capability {
		doc /* Stow collected refrigerated samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
	}
	dependency from 'FN-U-411 L' to 'UC-T-303 L', 'UC-T-304 L', 'UC-U-602 L';

	part def 'FN-U-412 L' :> Capability {
		doc /* Stow collected frozen samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
	}
	dependency from 'FN-U-412 L' to 'UC-T-305 L', 'UC-T-306 L', 'UC-U-602 L';

	part def 'FN-U-413 L' :> Capability {
		doc /* Stow collected cryogenic samples on exploration assets while on the lunar surface, while maintaining scientific integrity of the samples */
	}
	dependency from 'FN-U-413 L' to 'UC-T-307 L';

	part def 'FN-U-414 L' :> Capability {
		doc /* Provide resources to condition refrigerated sample containers on the lunar surface */
	}
	dependency from 'FN-U-414 L' to 'UC-T-303 L', 'UC-T-304 L';

	part def 'FN-U-415 L' :> Capability {
		doc /* Provide resources to condition frozen sample containers on the lunar surface */
	}
	dependency from 'FN-U-415 L' to 'UC-T-305 L', 'UC-T-306 L';

	part def 'FN-U-416 L' :> Capability {
		doc /* Provide resources to condition cryogenic sample containers on the lunar surface */
	}
	dependency from 'FN-U-416 L' to 'UC-T-307 L';

	part def 'FN-U-501 L' :> Capability {
		doc /* Provide capability to access residual propellant from surface assets */
	}
	dependency from 'FN-U-501 L' to 'UC-U-728 L';

	part def 'FN-U-502 L' :> Capability {
		doc /* Transfer propellant between assets on the lunar surface */
	}
	dependency from 'FN-U-502 L' to 'UC-U-728 L';

	part def 'FN-U-503 L' :> Capability {
		doc /* Provide storage of cryogenic propellant on the lunar surface */
	}
	dependency from 'FN-U-503 L' to 'UC-U-504 L';

	part def 'FN-U-504 L' :> Capability {
		doc /* Provide storage of cryogenic propellant in space */
	}
	dependency from 'FN-U-504 L' to 'UC-U-503 L';

	part def 'FN-U-505 L' :> Capability {
		doc /* Provide storage of non-cryogenic propellant in space */
	}
	dependency from 'FN-U-505 L' to 'UC-U-503 L';

	part def 'FN-U-506 L' :> Capability {
		doc /* Provide storage of non-cryogenic propellant on the lunar surface */
	}
	dependency from 'FN-U-506 L' to 'UC-U-504 L';

	part def 'FN-U-507 L' :> Capability {
		doc /* Conduct fluid and propellant transfer utilization payload and/or equipment operations on the lunar surface */
	}
	dependency from 'FN-U-507 L' to 'UC-U-501 L';

	part def 'FN-U-508 L' :> Capability {
		doc /* Transfer propellant/fluids between assets in space */
	}
	dependency from 'FN-U-508 L' to 'UC-U-502 L';

	part def 'FN-U-509 L' :> Capability {
		doc /* Provide propellant management system(s) in partial gravity environment */
	}
	dependency from 'FN-U-509 L' to 'UC-U-504 L';

	part def 'FN-U-510 L' :> Capability {
		doc /* Provide propellant management system(s) in microgravity environment */
	}
	dependency from 'FN-U-510 L' to 'UC-U-503 L';

	part def 'FN-U-601 L' :> Capability {
		doc /* Conduct bioregenerative ECLSS utilization payload and/or equipment operations in space */
	}
	dependency from 'FN-U-601 L' to 'UC-U-723 L';

	part def 'FN-U-602 L' :> Capability {
		doc /* Conduct plant growth utilization payload and/or equipment operations in space */
	}
	dependency from 'FN-U-602 L' to 'UC-U-725 L';

	part def 'FN-X-101 L' :> Capability {
		doc /* Provide hardware for crew medical care on the lunar surface */
	}
	dependency from 'FN-X-101 L' to 'UC-X-101 L';

	part def 'FN-X-102 L' :> Capability {
		doc /* Provide hardware for crew medical care in cislunar space */
	}
	dependency from 'FN-X-102 L' to 'UC-X-102 L';

	part def 'FN-X-103 L' :> Capability {
		doc /* Provide crew countermeasure system(s) to support the crew for mid-durations (month+) on the lunar surface */
	}
	dependency from 'FN-X-103 L' to 'UC-X-103 L';

	part def 'FN-X-104 L' :> Capability {
		doc /* Provide crew countermeasure system(s) to support the crew for mid-(month+) to long-durations (year+) in cislunar space */
	}
	dependency from 'FN-X-104 L' to 'UC-X-104 L';

	part def 'FN-X-201 L' :> Capability {
		doc /* Provide in-mission crew training on the lunar surface */
	}
	dependency from 'FN-X-201 L' to 'UC-X-201 L', 'UC-X-203 L';

	part def 'FN-X-202 L' :> Capability {
		doc /* Provide in-mission crew training in cislunar space */
	}
	dependency from 'FN-X-202 L' to 'UC-X-202 L';

}
