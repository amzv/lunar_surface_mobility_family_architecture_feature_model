//
// NASA Moon to Mars Use Cases Model
// Auto-generated from MoonToMarsUseCases.sysml
// Defines each use case and establishes traceability dependencies to objectives
//

package MoonToMarsUseCases {
	private import CoSMAPackage::*;
	private import MoonToMarsObjectives::*;

	doc
	/*
	 * NASA Moon to Mars Architecture Use Cases
	 * Total Use Cases: 163
	 * Traceability to objectives established via SysML v2 dependency relationships.
	 */

	use case def 'UC-A-101 L' :> Uses {
		doc /* Robotic assistance of crew exploration, site surveying, sample and resource locating, documentation, and sample retrieval from PSRs */
	}
	dependency from 'UC-A-101 L' to 'OP-09 LM', 'SE-05 LM', 'TH-09 L';

	use case def 'UC-A-102 L' :> Uses {
		doc /* Maintenance and repair operations using robotic system(s) in cislunar space as appropriate */
	}
	dependency from 'UC-A-102 L' to 'OP-09 LM';

	use case def 'UC-A-103 L' :> Uses {
		doc /* Robotic support of logistic operations on the lunar surface as necessary */
	}
	dependency from 'UC-A-103 L' to 'OP-09 LM';

	use case def 'UC-A-104 L' :> Uses {
		doc /* Robotic assistance of crew exploration, site surveying, sample and resource locating, documentation, and sample retrieval from sunlit areas and non-PSRs */
	}
	dependency from 'UC-A-104 L' to 'OP-09 LM', 'SE-05 LM', 'TH-09 L';

	use case def 'UC-A-105 L' :> Uses {
		doc /* Maintenance and repair operations using robotic system(s) on the lunar surface as appropriate */
	}
	dependency from 'UC-A-105 L' to 'OP-09 LM';

	use case def 'UC-A-106 L' :> Uses {
		doc /* Robotic surveillance of PSRs near potential crewed landing and exploration sites to identify locations of interest */
	}
	dependency from 'UC-A-106 L' to 'AS-03 LM', 'LI-07 L', 'LPS-03 LM', 'OP-03 LM', 'OP-09 LM', 'SE-03 LM', 'SE-04 LM', 'SE-05 LM', 'TH-09 L';

	use case def 'UC-A-107 L' :> Uses {
		doc /* Robotic assistance of activities in space */
	}
	dependency from 'UC-A-107 L' to 'TH-09 L';

	use case def 'UC-A-201 L' :> Uses {
		doc /* Remote management of robotic system(s) during surface operation as necessary */
	}
	dependency from 'UC-A-201 L' to 'SE-05 LM';

	use case def 'UC-A-202 L' :> Uses {
		doc /* Remote management of robotic system(s) during in space operation as necessary */
	}
	dependency from 'UC-A-202 L' to 'TH-09 L';

	use case def 'UC-A-301 L' :> Uses {
		doc /* Safe and effective interaction between crew and autonomous asset(s) */
	}
	dependency from 'UC-A-301 L' to 'OP-02 LM';

	use case def 'UC-A-401 L' :> Uses {
		doc /* Operation of transportation assets(s) in cislunar space from Earth during uncrewed segments */
	}
	dependency from 'UC-A-401 L' to 'TH-01 L';

	use case def 'UC-A-402 L' :> Uses {
		doc /* Operation of transportation assets(s) on the lunar surface from Earth during uncrewed segments */
	}
	dependency from 'UC-A-402 L' to 'TH-01 L';

	use case def 'UC-C-101 L' :> Uses {
		doc /* Communications and data exchange with high bandwidth and high availability between assets on the lunar surface and the Earth */
	}
	dependency from 'UC-C-101 L' to 'LI-02 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'SE-02 LM';

	use case def 'UC-C-102 L' :> Uses {
		doc /* Communications and data exchange with high bandwidth and high availability between assets at a variety of different locations on the lunar surface */
	}
	dependency from 'UC-C-102 L' to 'LI-02 L';

	use case def 'UC-C-103 L' :> Uses {
		doc /* Communications and data exchange with high bandwidth and high availability between assets in cislunar space and the Earth */
	}
	dependency from 'UC-C-103 L' to 'LI-02 L', 'SE-02 LM';

	use case def 'UC-C-104 L' :> Uses {
		doc /* Communications and data exchange with high bandwidth and high availability between assets in cislunar space and the lunar surface */
	}
	dependency from 'UC-C-104 L' to 'LI-02 L';

	use case def 'UC-C-201 L' :> Uses {
		doc /* Determination of position, navigation, and timing by crew and assets in cislunar space */
	}
	dependency from 'UC-C-201 L' to 'LI-03 L';

	use case def 'UC-C-202 L' :> Uses {
		doc /* Determination of position, navigation, and timing by crew and assets at the south pole region on the lunar surface */
	}
	dependency from 'UC-C-202 L' to 'LI-03 L', 'LI-05 L';

	use case def 'UC-C-203 L' :> Uses {
		doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at the south pole region on the lunar surface */
	}
	dependency from 'UC-C-203 L' to 'LI-03 L';

	use case def 'UC-C-204 L' :> Uses {
		doc /* Determination of position, navigation, and timing by crew and assets at distributed sites on the lunar surface */
	}
	dependency from 'UC-C-204 L' to 'LI-03 L', 'LI-05 L';

	use case def 'UC-C-205 L' :> Uses {
		doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at distributed sites on the lunar surface */
	}
	dependency from 'UC-C-205 L' to 'LI-03 L';

	use case def 'UC-C-206 L' :> Uses {
		doc /* Determination of position, navigation, and timing by crew and assets at the far side of the lunar surface */
	}
	dependency from 'UC-C-206 L' to 'LI-03 L', 'LI-05 L';

	use case def 'UC-C-207 L' :> Uses {
		doc /* Crew or robotics utilization of position, navigation, and timing for accurate sample tracking at the far side on the lunar surface */
	}
	dependency from 'UC-C-207 L' to 'LI-03 L';

	use case def 'UC-D-101 L' :> Uses {
		doc /* Aggregation and storage of data on the lunar surface until it is able to be transmitted and confirmed received */
	}
	dependency from 'UC-D-101 L' to 'LI-02 L', 'OP-04 LM', 'SE-02 LM';

	use case def 'UC-D-102 L' :> Uses {
		doc /* Aggregation and storage of data in cislunar space until it is able to be transmitted and confirmed received */
	}
	dependency from 'UC-D-102 L' to 'LI-02 L', 'OP-04 LM', 'SE-02 LM';

	use case def 'UC-D-201 L' :> Uses {
		doc /* Storage and local processing of space weather data */
	}
	dependency from 'UC-D-201 L' to 'AS-01 LM', 'HS-01 LM';

	use case def 'UC-G-101 L' :> Uses {
		doc /* Ground support on Earth for the launch of large nuclear assets */
	}
	dependency from 'UC-G-101 L' to 'LI-01 L';

	use case def 'UC-G-201 L' :> Uses {
		doc /* Delivery of conditioned cargo to curation facilities or other appropriate facilities on Earth after landing, while maintaining scientific integrity of the samples */
	}
	dependency from 'UC-G-201 L' to 'AS-03 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-03 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-G-202 L' :> Uses {
		doc /* Delivery of collected samples to curation facilities or other appropriate facilities on Earth, while maintaining scientific integrity of the samples */
	}
	dependency from 'UC-G-202 L' to 'AS-03 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'OP-03 LM', 'PPS-02 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-G-301 L' :> Uses {
		doc /* Provision of advanced geology training, integrated geology and EVA ops training, as well as detailed objective-specific training to astronauts for science activities */
	}
	dependency from 'UC-G-301 L' to 'SE-01 LM';

	use case def 'UC-H-101 L' :> Uses {
		doc /* Crew habitation of assets on the lunar surface for short-durations (days to weeks) */
	}
	dependency from 'UC-H-101 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-H-102 L' :> Uses {
		doc /* Crew habitation of assets on the lunar surface for mid-durations (month+) */
	}
	dependency from 'UC-H-102 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-H-103 L' :> Uses {
		doc /* Crew habitation of assets for mid-duration (month+) mission(s) in cislunar space */
	}
	dependency from 'UC-H-103 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-H-104 L' :> Uses {
		doc /* Crew habitation of assets for long-duration (year+) mission(s) in cislunar space */
	}
	dependency from 'UC-H-104 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-H-105 L' :> Uses {
		doc /* Reuse of habitation system(s) on the lunar surface */
	}
	dependency from 'UC-H-105 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-H-106 L' :> Uses {
		doc /* Reuse of habitation system(s) in cislunar space */
	}
	dependency from 'UC-H-106 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-H-201 L' :> Uses {
		doc /* Monitoring of system performance and failures during crewed and uncrewed increments in habitats on the lunar surface */
	}
	dependency from 'UC-H-201 L' to 'OP-01 L', 'OP-07 LM';

	use case def 'UC-H-202 L' :> Uses {
		doc /* Monitoring of system performance and failures during crewed and uncrewed increments in habitats in cislunar space */
	}
	dependency from 'UC-H-202 L' to 'OP-01 L', 'OP-07 LM';

	use case def 'UC-I-101 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of ISRU on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-I-101 L' to 'LI-07 L';

	use case def 'UC-I-102 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of oxygen recovery from lunar regolith */
	}
	dependency from 'UC-I-102 L' to 'LI-07 L', 'OP-11 LM';

	use case def 'UC-I-103 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of water recovery from the lunar regolith in the polar regions */
	}
	dependency from 'UC-I-103 L' to 'LI-07 L', 'OP-11 LM';

	use case def 'UC-I-104 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of water transfer from ISRU production assets to other exploration assets */
	}
	dependency from 'UC-I-104 L' to 'LI-07 L', 'OP-11 LM';

	use case def 'UC-I-105 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of gas transfer from ISRU production assets to other exploration assets */
	}
	dependency from 'UC-I-105 L' to 'LI-07 L', 'OP-11 LM';

	use case def 'UC-I-106 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of operational techniques to recover and refine metals from the lunar regolith */
	}
	dependency from 'UC-I-106 L' to 'LI-07 L', 'OP-11 LM';

	use case def 'UC-I-201 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to autonomous construction demonstration utilization payload(s) on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-I-201 L' to 'LI-04 L';

	use case def 'UC-I-202 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of autonomous construction techniques, e.g., collection of regolith, processing regolith into feedstock, and regolith construction */
	}
	dependency from 'UC-I-202 L' to 'LI-08 L', 'OP-11 LM';

	use case def 'UC-I-203 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of regolith based additive/subtractive manufacturing techniques */
	}
	dependency from 'UC-I-203 L' to 'LI-08 L', 'OP-11 LM';

	use case def 'UC-I-204 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to advanced manufacturing demonstration on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-I-204 L' to 'LI-04 L';

	use case def 'UC-L-201 L' :> Uses {
		doc /* Resupply of cargo and management of waste to/from habitable assets on the lunar surface */
	}
	dependency from 'UC-L-201 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'LI-09 L', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-L-202 L' :> Uses {
		doc /* Resupply of cargo and management of waste to/from habitable assets in cislunar space */
	}
	dependency from 'UC-L-202 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-M-101 L' :> Uses {
		doc /* Conduct of crew extravehicular operations on the lunar surface */
	}
	dependency from 'UC-M-101 L' to 'AS-03 LM', 'LI-06 L', 'OP-05 LM', 'TH-03 L';

	use case def 'UC-M-102 L' :> Uses {
		doc /* Conduct of crew extravehicular operations in cislunar space */
	}
	dependency from 'UC-M-102 L' to 'TH-03 L';

	use case def 'UC-M-103 L' :> Uses {
		doc /* Crew use of tools to assist in performing extravehicular activities, sample collection and suit cleaning */
	}
	dependency from 'UC-M-103 L' to 'OP-05 LM';

	use case def 'UC-M-301 L' :> Uses {
		doc /* Conduct of crew excursions to locations in sunlit areas and non-PSRs at distributed locations outside of the south pole region around landing site */
	}
	dependency from 'UC-M-301 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LI-06 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'OP-05 LM', 'SE-04 LM';

	use case def 'UC-M-302 L' :> Uses {
		doc /* Conduct of crew excursions to locations around landing site in sunlit areas and non-PSRs in the south pole region */
	}
	dependency from 'UC-M-302 L' to 'AS-03 LM', 'LI-06 L', 'OP-05 LM';

	use case def 'UC-M-303 L' :> Uses {
		doc /* Conduct of crew excursions in PSRs around landing site at the south pole region */
	}
	dependency from 'UC-M-303 L' to 'AS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-03 LM', 'SE-04 LM';

	use case def 'UC-M-401 L' :> Uses {
		doc /* Unloading of large cargo on the lunar surface */
	}
	dependency from 'UC-M-401 L' to 'TH-02 L';

	use case def 'UC-M-402 L' :> Uses {
		doc /* Unloading of small cargo on the lunar surface */
	}
	dependency from 'UC-M-402 L' to 'TH-02 L';

	use case def 'UC-M-601 L' :> Uses {
		doc /* Demonstration of uncrewed relocation of exploration assets to sites around the lunar south pole region */
	}
	dependency from 'UC-M-601 L' to 'LI-06 L';

	use case def 'UC-M-602 L' :> Uses {
		doc /* Demonstration of uncrewed relocation of exploration assets to sites at distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'UC-M-602 L' to 'LI-06 L';

	use case def 'UC-P-101 L' :> Uses {
		doc /* Power generation and energy storage at south pole region on the lunar surface */
	}
	dependency from 'UC-P-101 L' to 'LI-01 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-P-102 L' :> Uses {
		doc /* Power generation and energy storage at multiple distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'UC-P-102 L' to 'LI-01 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-P-301 L' :> Uses {
		doc /* Power distribution around power generation and energy storage system(s) in the south pole region on the lunar surface */
	}
	dependency from 'UC-P-301 L' to 'LI-01 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-P-302 L' :> Uses {
		doc /* Power distribution from power generation and energy storage system(s) at multiple distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'UC-P-302 L' to 'LI-01 L', 'TH-03 L', 'TH-04 LM';

	use case def 'UC-P-501 L' :> Uses {
		doc /* Continuous power provision to assets during mission critical activities */
	}
	dependency from 'UC-P-501 L' to 'LI-01 L';

	use case def 'UC-P-502 L' :> Uses {
		doc /* Continuous power provision to assets in off-nominal conditions */
	}
	dependency from 'UC-P-502 L' to 'LI-01 L';

	use case def 'UC-T-101 L' :> Uses {
		doc /* Transportation of crew from Earth to cislunar space */
	}
	dependency from 'UC-T-101 L' to 'TH-01 L';

	use case def 'UC-T-102 L' :> Uses {
		doc /* Staging of crewed lunar surface missions from cislunar space */
	}
	dependency from 'UC-T-102 L' to 'TH-01 L', 'TH-04 LM';

	use case def 'UC-T-103 L' :> Uses {
		doc /* Aggregation and physical assembly of spacecraft components in cislunar space */
	}
	dependency from 'UC-T-103 L' to 'LI-08 L', 'TH-01 L', 'TH-04 LM';

	use case def 'UC-T-104 L' :> Uses {
		doc /* Transportation of crew between cislunar space and the lunar surface */
	}
	dependency from 'UC-T-104 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'OP-01 L', 'OP-06 L', 'TH-01 L';

	use case def 'UC-T-105 L' :> Uses {
		doc /* Transportation of crew between cislunar space and lunar south pole region landing sites */
	}
	dependency from 'UC-T-105 L' to 'AS-03 LM', 'HS-02 LM', 'LI-06 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM', 'SE-06 LM';

	use case def 'UC-T-106 L' :> Uses {
		doc /* Transportation of crew from cislunar space to distributed landing sites outside of the south pole region on the lunar surface */
	}
	dependency from 'UC-T-106 L' to 'AS-03 LM', 'HS-02 LM', 'LI-06 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM', 'SE-06 LM';

	use case def 'UC-T-107 L' :> Uses {
		doc /* Transportation of crew from the lunar surface to cislunar space */
	}
	dependency from 'UC-T-107 L' to 'TH-01 L';

	use case def 'UC-T-108 L' :> Uses {
		doc /* Transportation of crew from cislunar space to Earth */
	}
	dependency from 'UC-T-108 L' to 'TH-01 L';

	use case def 'UC-T-201 L' :> Uses {
		doc /* Transportation of small cargo from Earth to distributed locations outside of the south pole region on the lunar surface */
	}
	dependency from 'UC-T-201 L' to 'LI-05 L', 'TH-02 L';

	use case def 'UC-T-202 L' :> Uses {
		doc /* Transportation of large cargo from Earth to the lunar surface */
	}
	dependency from 'UC-T-202 L' to 'LI-05 L', 'TH-02 L';

	use case def 'UC-T-203 L' :> Uses {
		doc /* Transportation of cargo from cislunar space to Earth */
	}
	dependency from 'UC-T-203 L' to 'TH-11 L';

	use case def 'UC-T-204 L' :> Uses {
		doc /* Transportation of cargo from the lunar surface to cislunar space */
	}
	dependency from 'UC-T-204 L' to 'TH-11 L';

	use case def 'UC-T-301 L' :> Uses {
		doc /* Return of a small amount of unconditioned samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed sample containers */
	}
	dependency from 'UC-T-301 L' to 'AS-03 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'OP-03 LM', 'PPS-02 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-T-302 L' :> Uses {
		doc /* Return of a large amount of unconditioned samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed sample containers */
	}
	dependency from 'UC-T-302 L' to 'AS-03 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'OP-03 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-T-303 L' :> Uses {
		doc /* Return of a small amount of refrigerated samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-303 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'TH-11 L';

	use case def 'UC-T-304 L' :> Uses {
		doc /* Return of a large amount of refrigerated samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-304 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'TH-11 L';

	use case def 'UC-T-305 L' :> Uses {
		doc /* Return of a small amount of frozen samples and containers (10s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-305 L' to 'AS-03 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-T-306 L' :> Uses {
		doc /* Return of a large amount of frozen samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-306 L' to 'AS-03 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-T-307 L' :> Uses {
		doc /* Return of a large amount of cryogenic samples and containers (100s of kg) from the lunar surface to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-307 L' to 'LPS-03 LM', 'SE-03 LM', 'SE-04 LM', 'TH-11 L';

	use case def 'UC-T-308 L' :> Uses {
		doc /* Return of a small amount of unconditioned samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed sample containers */
	}
	dependency from 'UC-T-308 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'PPS-02 LM';

	use case def 'UC-T-309 L' :> Uses {
		doc /* Return of a large amount of unconditioned samples and containers (100s of kg) from cislunar space to Earth with the samples in sealed sample containers */
	}
	dependency from 'UC-T-309 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-T-310 L' :> Uses {
		doc /* Return of a small amount of refrigerated samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-310 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-T-311 L' :> Uses {
		doc /* Return of a large amount of refrigerated samples and containers (100s of kg) from cislunar space to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-311 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-T-312 L' :> Uses {
		doc /* Return of a small amount of frozen samples and containers (10s of kg) from cislunar space to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-312 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-T-313 L' :> Uses {
		doc /* Return of a large amount of frozen samples and containers (100s of kg) from cislunar space to Earth with the samples in sealed conditioned sample containers */
	}
	dependency from 'UC-T-313 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-T-401 L' :> Uses {
		doc /* Landing of crew lander(s) at specific pre-defined locations */
	}
	dependency from 'UC-T-401 L' to 'LI-05 L', 'LI-06 L', 'TH-01 L';

	use case def 'UC-T-402 L' :> Uses {
		doc /* Landing of cargo lander(s) at specific pre-defined locations */
	}
	dependency from 'UC-T-402 L' to 'LI-05 L';

	use case def 'UC-T-501 L' :> Uses {
		doc /* Testing, contingency planning, and edge-case analyses of in-space systems */
	}
	dependency from 'UC-T-501 L' to 'OP-02 LM';

	use case def 'UC-U-101 L' :> Uses {
		doc /* Orbital survey(s) of lunar surface before, during, and after crew mission */
	}
	dependency from 'UC-U-101 L' to 'TH-01 L';

	use case def 'UC-U-102 L' :> Uses {
		doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs in the south pole region on the lunar surface to identify locations of interest */
	}
	dependency from 'UC-U-102 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LI-07 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'OP-09 LM', 'SE-04 LM', 'SE-05 LM', 'TH-09 L';

	use case def 'UC-U-103 L' :> Uses {
		doc /* Crew identification of surface samples in sunlit areas and non-PSRs in the south pole region on the lunar surface */
	}
	dependency from 'UC-U-103 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM';

	use case def 'UC-U-104 L' :> Uses {
		doc /* Crew identification of surface samples in PSRs */
	}
	dependency from 'UC-U-104 L' to 'AS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-03 LM', 'SE-04 LM';

	use case def 'UC-U-105 L' :> Uses {
		doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs in distributed sites on the lunar surface to identify locations of interest */
	}
	dependency from 'UC-U-105 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LI-07 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'OP-09 LM', 'SE-03 LM', 'SE-04 LM', 'SE-05 LM', 'TH-09 L';

	use case def 'UC-U-106 L' :> Uses {
		doc /* Robotic surveillance of potential crewed landing and exploration sites in sunlit areas and non-PSRs on the far side on the lunar surface to identify locations of interest */
	}
	dependency from 'UC-U-106 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LI-07 L', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'OP-09 LM', 'SE-03 LM', 'SE-04 LM', 'SE-05 LM', 'TH-09 L';

	use case def 'UC-U-107 L' :> Uses {
		doc /* Crew identification of surface samples in sunlit areas and non-PSRs in distributed sites on the lunar surface */
	}
	dependency from 'UC-U-107 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-03 LM', 'SE-04 LM';

	use case def 'UC-U-108 L' :> Uses {
		doc /* Crew identification of surface samples in sunlit areas and non-PSRs in the far side on the lunar surface */
	}
	dependency from 'UC-U-108 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-03 LM', 'SE-04 LM';

	use case def 'UC-U-201 L' :> Uses {
		doc /* Intravehicular science and utilization activities on the lunar surface */
	}
	dependency from 'UC-U-201 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-U-202 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment at cislunar asset(s) */
	}
	dependency from 'UC-U-202 L' to 'HS-03 LM', 'SE-06 LM';

	use case def 'UC-U-203 L' :> Uses {
		doc /* Deployment and operation of free-flying assets long-term in a variety of lunar orbits */
	}
	dependency from 'UC-U-203 L' to 'AS-01 LM', 'HS-01 LM', 'HS-03 LM', 'HS-04 LM', 'SE-06 LM';

	use case def 'UC-U-204 L' :> Uses {
		doc /* Setup of utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-204 L' to 'SE-06 LM';

	use case def 'UC-U-301 L' :> Uses {
		doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in the south pole region on the lunar surface */
	}
	dependency from 'UC-U-301 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM';

	use case def 'UC-U-302 L' :> Uses {
		doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in the south pole region on the lunar surface */
	}
	dependency from 'UC-U-302 L' to 'AS-03 LM', 'HS-02 LM', 'LPS-03 LM', 'OP-03 LM';

	use case def 'UC-U-303 L' :> Uses {
		doc /* Collection, recovery, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
	}
	dependency from 'UC-U-303 L' to 'AS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM';

	use case def 'UC-U-304 L' :> Uses {
		doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from PSRs on the lunar surface */
	}
	dependency from 'UC-U-304 L' to 'AS-03 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-03 LM', 'SE-04 LM';

	use case def 'UC-U-305 L' :> Uses {
		doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in distributed locations on the lunar surface */
	}
	dependency from 'UC-U-305 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM';

	use case def 'UC-U-306 L' :> Uses {
		doc /* Collection, documentation, and packaging of surface and/or shallow subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and sunlit areas in the far side on the lunar surface */
	}
	dependency from 'UC-U-306 L' to 'AS-03 LM', 'HS-02 LM', 'HS-03 LM', 'LPS-01 LM', 'LPS-02 LM', 'LPS-03 LM', 'OP-03 LM', 'SE-04 LM';

	use case def 'UC-U-307 L' :> Uses {
		doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in distributed sites on the lunar surface */
	}
	dependency from 'UC-U-307 L' to 'AS-03 LM', 'HS-02 LM', 'LPS-03 LM', 'OP-03 LM';

	use case def 'UC-U-308 L' :> Uses {
		doc /* Collection, recovery, and packaging of deep subsurface samples, maintaining scientific integrity of the samples, from non-PSRs and other sunlit areas in the far side on the lunar surface */
	}
	dependency from 'UC-U-308 L' to 'AS-03 LM', 'HS-02 LM', 'LPS-03 LM', 'OP-03 LM';

	use case def 'UC-U-501 L' :> Uses {
		doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of operational techniques to transfer fluid and/or propellant on the lunar surface */
	}
	dependency from 'UC-U-501 L' to 'LI-08 L';

	use case def 'UC-U-502 L' :> Uses {
		doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of transfer fluid and/or propellant in space */
	}
	dependency from 'UC-U-502 L' to 'LI-08 L';

	use case def 'UC-U-503 L' :> Uses {
		doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of propellant storage for long-durations (year+) in space */
	}
	dependency from 'UC-U-503 L' to 'LI-08 L';

	use case def 'UC-U-504 L' :> Uses {
		doc /* Deployment and operation of exploration assets, including utilization payload(s) and/or equipment, related to demonstration of propellant storage for long-durations (year+) on the lunar surface */
	}
	dependency from 'UC-U-504 L' to 'LI-08 L';

	use case def 'UC-U-601 L' :> Uses {
		doc /* Crew conduct of biological science and human research activities in cislunar space */
	}
	dependency from 'UC-U-601 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-U-602 L' :> Uses {
		doc /* Crew conduct of biological science and human research activities on the lunar surface */
	}
	dependency from 'UC-U-602 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-U-603 L' :> Uses {
		doc /* Crew conduct of biological science and human research activities during crew transit between Earth and cislunar space */
	}
	dependency from 'UC-U-603 L' to 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM';

	use case def 'UC-U-701 L' :> Uses {
		doc /* Deployment and operation of utilization payloads and/or equipment related to Impact Chronology on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-701 L' to 'LPS-01 LM';

	use case def 'UC-U-702 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to Geologic Processes on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-702 L' to 'AS-01 LM', 'LPS-02 LM';

	use case def 'UC-U-703 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to Solar System Volatiles on the lunar surface at the south pole region with long-term remote operation */
	}
	dependency from 'UC-U-703 L' to 'LPS-03 LM';

	use case def 'UC-U-704 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to Solar System Volatiles at distributed locations on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-704 L' to 'LPS-03 LM';

	use case def 'UC-U-705 L' :> Uses {
		doc /* Deployment and operation of Heliophysics utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-705 L' to 'AS-01 LM', 'HS-01 LM';

	use case def 'UC-U-706 L' :> Uses {
		doc /* Deployment and operation of Heliophysics utilization payload(s) and/or equipment at cislunar asset(s) with long term remote operation */
	}
	dependency from 'UC-U-706 L' to 'HS-04 LM';

	use case def 'UC-U-707 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to space weather, including the ability to conduct long looks at the Sun, at assets in cislunar space */
	}
	dependency from 'UC-U-707 L' to 'AS-01 LM', 'HS-01 LM', 'HS-03 LM';

	use case def 'UC-U-708 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to space weather at assets in deep space */
	}
	dependency from 'UC-U-708 L' to 'AS-01 LM', 'HS-01 LM';

	use case def 'UC-U-709 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to Magnetotail and Solar Wind on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-709 L' to 'HS-04 LM';

	use case def 'UC-U-710 L' :> Uses {
		doc /* Deployment and operation of plasma utilization payload(s) on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-710 L' to 'HS-03 LM';

	use case def 'UC-U-711 L' :> Uses {
		doc /* Deployment and operation of astrophysics and fundamental physics utilization payload(s) and/or equipment on the far side of the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-711 L' to 'PPS-01 L';

	use case def 'UC-U-712 L' :> Uses {
		doc /* Conduct of fundamental physics and astrophysics experiments on the lunar surface */
	}
	dependency from 'UC-U-712 L' to 'PPS-02 LM';

	use case def 'UC-U-713 L' :> Uses {
		doc /* Conduct of fundamental physics and astrophysics experiments in cislunar space */
	}
	dependency from 'UC-U-713 L' to 'PPS-02 LM';

	use case def 'UC-U-714 L' :> Uses {
		doc /* Crew conduct of fundamental physics and astrophysics experiments during crew transit between Earth and cislunar space */
	}
	dependency from 'UC-U-714 L' to 'PPS-02 LM';

	use case def 'UC-U-715 L' :> Uses {
		doc /* Deployment and operation of physical systems and fundamental physics utilization payload(s) and/or equipment at asset(s) or as freeflyers in cislunar space with long-term remote operation */
	}
	dependency from 'UC-U-715 L' to 'AS-06 LM', 'PPS-02 LM';

	use case def 'UC-U-716 L' :> Uses {
		doc /* Deployment and operation of physical systems and fundamental physics utilization payload(s) and/or equipment on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-716 L' to 'AS-06 LM', 'PPS-02 LM';

	use case def 'UC-U-717 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to available resources on the lunar surface at the south pole region with long-term remote operation */
	}
	dependency from 'UC-U-717 L' to 'AS-03 LM', 'OP-03 LM';

	use case def 'UC-U-718 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to available resources at distributed locations on the lunar surface with long-term remote operation */
	}
	dependency from 'UC-U-718 L' to 'AS-03 LM', 'OP-03 LM';

	use case def 'UC-U-719 L' :> Uses {
		doc /* Monitoring, characterization, and advance warning for natural environmental threats on the lunar surface, e.g., high energy debris, natural radiation level, thermal conditions, plasma environments, and electrostatic charges */
	}
	dependency from 'UC-U-719 L' to 'AS-01 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'LI-09 L', 'TH-08 LM';

	use case def 'UC-U-720 L' :> Uses {
		doc /* Monitoring, characterization, and advance warning for induced environmental threats on the lunar surface, e.g., induced radiation level, thermal conditions, high-energy debris, contamination, electrostatic, and acoustics */
	}
	dependency from 'UC-U-720 L' to 'AS-01 LM', 'HBS-01 LM', 'HBS-02 LM', 'HBS-03 LM', 'LI-09 L';

	use case def 'UC-U-721 L' :> Uses {
		doc /* Monitoring, characterization, and advance warning for natural environmental threats in cislunar space, e.g., high energy debris, natural radiation level, thermal conditions, plasma environments, and electrostatic charges */
	}
	dependency from 'UC-U-721 L' to 'AS-01 LM', 'LI-09 L', 'TH-08 LM';

	use case def 'UC-U-722 L' :> Uses {
		doc /* Monitoring, characterization, and advance warning for induced environmental threats in cislunar space, e.g., induced radiation level, thermal conditions, high-energy debris, contamination, electrostatic, and acoustics */
	}
	dependency from 'UC-U-722 L' to 'LI-09 L';

	use case def 'UC-U-723 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to bio-regenerative oxygen and water recovery at assets in cislunar space */
	}
	dependency from 'UC-U-723 L' to 'AS-04 LM';

	use case def 'UC-U-724 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to reduced gravity materials and processes science experiments, other extreme environments-related research, and associated modeling to support in-space technologies related to support bioregenerative ECLSS */
	}
	dependency from 'UC-U-724 L' to 'AS-04 LM';

	use case def 'UC-U-725 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to plant growth at assets in cislunar asset(s) */
	}
	dependency from 'UC-U-725 L' to 'AS-05 LM';

	use case def 'UC-U-726 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of maintenance and repair of asset(s) */
	}
	dependency from 'UC-U-726 L' to 'LI-09 L', 'OP-08 LM';

	use case def 'UC-U-727 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of equipment recovery from surface asset(s) */
	}
	dependency from 'UC-U-727 L' to 'OP-08 LM', 'OP-12 LM';

	use case def 'UC-U-728 L' :> Uses {
		doc /* Deployment and operation of utilization payload(s) and/or equipment related to demonstration of recovery of excess propellant from surface asset(s) */
	}
	dependency from 'UC-U-728 L' to 'OP-12 LM';

	use case def 'UC-U-801 L' :> Uses {
		doc /* Preservation of lunar far side environment to ensure scientific data integrity */
	}
	dependency from 'UC-U-801 L' to 'OP-12 LM', 'PPS-01 L', 'SE-07 LM';

	use case def 'UC-U-802 L' :> Uses {
		doc /* Reduction of blast ejecta to limit the migration of ejecta across the lunar surface */
	}
	dependency from 'UC-U-802 L' to 'LI-07 L', 'OP-12 LM', 'SE-07 LM';

	use case def 'UC-U-803 L' :> Uses {
		doc /* Reduction of path erosion, dust lofting, and sample contamination */
	}
	dependency from 'UC-U-803 L' to 'LI-07 L', 'OP-12 LM', 'SE-07 LM';

	use case def 'UC-U-804 L' :> Uses {
		doc /* Limitation of the spread of dust raised by lunar surface operations */
	}
	dependency from 'UC-U-804 L' to 'LI-07 L', 'OP-12 LM', 'SE-07 LM';

	use case def 'UC-U-805 L' :> Uses {
		doc /* Landing of exploration missions at sites removed from sites of historic significance */
	}
	dependency from 'UC-U-805 L' to 'SE-07 LM';

	use case def 'UC-U-806 L' :> Uses {
		doc /* Repurposing of hardware and materials brought to the surface for subsequent missions */
	}
	dependency from 'UC-U-806 L' to 'OP-12 LM';

	use case def 'UC-U-807 L' :> Uses {
		doc /* Conduct of end-of-life operations */
	}
	dependency from 'UC-U-807 L' to 'TH-02 L';

	use case def 'UC-X-101 L' :> Uses {
		doc /* Medical capabilities on the lunar surface */
	}
	dependency from 'UC-X-101 L' to 'OP-07 LM', 'TH-08 LM';

	use case def 'UC-X-102 L' :> Uses {
		doc /* Medical capabilities in cislunar space */
	}
	dependency from 'UC-X-102 L' to 'OP-07 LM', 'TH-08 LM';

	use case def 'UC-X-103 L' :> Uses {
		doc /* Crew countermeasure capabilities to support the crew for mid-durations (month+) on the lunar surface */
	}
	dependency from 'UC-X-103 L' to 'OP-07 LM', 'TH-08 LM';

	use case def 'UC-X-104 L' :> Uses {
		doc /* Crew countermeasure capabilities to support the crew for mid- (month+) to long-durations (year+) in cislunar space */
	}
	dependency from 'UC-X-104 L' to 'OP-07 LM', 'TH-08 LM';

	use case def 'UC-X-201 L' :> Uses {
		doc /* In-situ crew training on the lunar surface */
	}
	dependency from 'UC-X-201 L' to 'OP-02 LM';

	use case def 'UC-X-202 L' :> Uses {
		doc /* In-situ crew training in cislunar space */
	}
	dependency from 'UC-X-202 L' to 'OP-02 LM';

	use case def 'UC-X-203 L' :> Uses {
		doc /* Provision of in-situ training to astronauts for science tasks during mission(s) on the lunar surface */
	}
	dependency from 'UC-X-203 L' to 'SE-01 LM';

}
