package SubArchitecturePurpose {

    private import CoSMAPackage::*;
    private import CoSMAQuantitiesAndUnitsPackage::*;
    private import MoonToMarsUseCases::*;
    private import MoonToMarsCapabilities::*;
    private import MoonToMarsObjectives::*;
    private import ScalarValues::*;
    private import ISQ::*;
    private import SI::*;

    part MobilitySubArchitecture : SubArchitecture {
        doc /*
        This sub-architecture comprises capabilities that convey crew and/or cargo on and around a destination,including EVA systems. 
        */

        // ==========================================================================
        // 1. Objectives / Goals derived for the Mobility Sub-Architecture (Total: 33)
        // ==========================================================================
        requirement 'AS-01 LM' : MoonToMarsObjectives::'AS-01 LM' :> goals;
        requirement 'AS-03 LM' : MoonToMarsObjectives::'AS-03 LM' :> goals;
        requirement 'AS-06 LM' : MoonToMarsObjectives::'AS-06 LM' :> goals;
        requirement 'HBS-01 LM' : MoonToMarsObjectives::'HBS-01 LM' :> goals;
        requirement 'HBS-02 LM' : MoonToMarsObjectives::'HBS-02 LM' :> goals;
        requirement 'HBS-03 LM' : MoonToMarsObjectives::'HBS-03 LM' :> goals;
        requirement 'HS-01 LM' : MoonToMarsObjectives::'HS-01 LM' :> goals;
        requirement 'HS-02 LM' : MoonToMarsObjectives::'HS-02 LM' :> goals;
        requirement 'HS-03 LM' : MoonToMarsObjectives::'HS-03 LM' :> goals;
        requirement 'HS-04 LM' : MoonToMarsObjectives::'HS-04 LM' :> goals;
        requirement 'LI-04 L' : MoonToMarsObjectives::'LI-04 L' :> goals;
        requirement 'LI-06 L' : MoonToMarsObjectives::'LI-06 L' :> goals;
        requirement 'LI-07 L' : MoonToMarsObjectives::'LI-07 L' :> goals;
        requirement 'LI-08 L' : MoonToMarsObjectives::'LI-08 L' :> goals;
        requirement 'LI-09 L' : MoonToMarsObjectives::'LI-09 L' :> goals;
        requirement 'LPS-01 LM' : MoonToMarsObjectives::'LPS-01 LM' :> goals;
        requirement 'LPS-02 LM' : MoonToMarsObjectives::'LPS-02 LM' :> goals;
        requirement 'LPS-03 LM' : MoonToMarsObjectives::'LPS-03 LM' :> goals;
        requirement 'OP-01 L' : MoonToMarsObjectives::'OP-01 L' :> goals;
        requirement 'OP-03 LM' : MoonToMarsObjectives::'OP-03 LM' :> goals;
        requirement 'OP-05 LM' : MoonToMarsObjectives::'OP-05 LM' :> goals;
        requirement 'OP-06 L' : MoonToMarsObjectives::'OP-06 L' :> goals;
        requirement 'OP-11 LM' : MoonToMarsObjectives::'OP-11 LM' :> goals;
        requirement 'OP-12 LM' : MoonToMarsObjectives::'OP-12 LM' :> goals;
        requirement 'PPS-01 L' : MoonToMarsObjectives::'PPS-01 L' :> goals;
        requirement 'PPS-02 LM' : MoonToMarsObjectives::'PPS-02 LM' :> goals;
        requirement 'SE-03 LM' : MoonToMarsObjectives::'SE-03 LM' :> goals;
        requirement 'SE-04 LM' : MoonToMarsObjectives::'SE-04 LM' :> goals;
        requirement 'SE-06 LM' : MoonToMarsObjectives::'SE-06 LM' :> goals;
        requirement 'TH-02 L' : MoonToMarsObjectives::'TH-02 L' :> goals;
        requirement 'TH-03 L' : MoonToMarsObjectives::'TH-03 L' :> goals;
        requirement 'TH-04 LM' : MoonToMarsObjectives::'TH-04 LM' :> goals;
        requirement 'TH-11 L' : MoonToMarsObjectives::'TH-11 L' :> goals;

        // ==========================================================================
        // 2. Capabilities of the Mobility Sub-Architecture (Total: 28)
        // ==========================================================================
        part 'FN-M-101 L' : MoonToMarsCapabilities::'FN-M-101 L' :> requiredCapabilities;
        part 'FN-M-102 L' : MoonToMarsCapabilities::'FN-M-102 L' :> requiredCapabilities;
        part 'FN-M-103 L' : MoonToMarsCapabilities::'FN-M-103 L' :> requiredCapabilities;
        part 'FN-M-104 L' : MoonToMarsCapabilities::'FN-M-104 L' :> requiredCapabilities;
        part 'FN-M-201 L' : MoonToMarsCapabilities::'FN-M-201 L' :> requiredCapabilities;
        part 'FN-M-202 L' : MoonToMarsCapabilities::'FN-M-202 L' :> requiredCapabilities;
        part 'FN-M-203 L' : MoonToMarsCapabilities::'FN-M-203 L' :> requiredCapabilities;
        part 'FN-M-301 L' : MoonToMarsCapabilities::'FN-M-301 L' :> requiredCapabilities;
        part 'FN-M-302 L' : MoonToMarsCapabilities::'FN-M-302 L' :> requiredCapabilities;
        part 'FN-M-303 L' : MoonToMarsCapabilities::'FN-M-303 L' :> requiredCapabilities;
        part 'FN-M-304 L' : MoonToMarsCapabilities::'FN-M-304 L' :> requiredCapabilities;
        part 'FN-M-305 L' : MoonToMarsCapabilities::'FN-M-305 L' :> requiredCapabilities;
        part 'FN-M-401 L' : MoonToMarsCapabilities::'FN-M-401 L' :> requiredCapabilities;
        part 'FN-M-402 L' : MoonToMarsCapabilities::'FN-M-402 L' :> requiredCapabilities;
        part 'FN-M-403 L' : MoonToMarsCapabilities::'FN-M-403 L' :> requiredCapabilities;
        part 'FN-M-501 L' : MoonToMarsCapabilities::'FN-M-501 L' :> requiredCapabilities;
        part 'FN-M-502 L' : MoonToMarsCapabilities::'FN-M-502 L' :> requiredCapabilities;
        part 'FN-M-503 L' : MoonToMarsCapabilities::'FN-M-503 L' :> requiredCapabilities;
        part 'FN-M-504 L' : MoonToMarsCapabilities::'FN-M-504 L' :> requiredCapabilities;
        part 'FN-M-505 L' : MoonToMarsCapabilities::'FN-M-505 L' :> requiredCapabilities;
        part 'FN-M-506 L' : MoonToMarsCapabilities::'FN-M-506 L' :> requiredCapabilities;
        part 'FN-M-507 L' : MoonToMarsCapabilities::'FN-M-507 L' :> requiredCapabilities;
        part 'FN-M-508 L' : MoonToMarsCapabilities::'FN-M-508 L' :> requiredCapabilities;
        part 'FN-M-509 L' : MoonToMarsCapabilities::'FN-M-509 L' :> requiredCapabilities;
        part 'FN-M-510 L' : MoonToMarsCapabilities::'FN-M-510 L' :> requiredCapabilities;
        part 'FN-M-601 L' : MoonToMarsCapabilities::'FN-M-601 L' :> requiredCapabilities;
        part 'FN-M-602 L' : MoonToMarsCapabilities::'FN-M-602 L' :> requiredCapabilities;
        part 'FN-M-701 L' : MoonToMarsCapabilities::'FN-M-701 L' :> requiredCapabilities;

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
        // 4. Mobility Use Cases as variants of SubArchitectureUses (Total: 10)
        // ==========================================================================
        variation use case mobilityUses : Uses :> SubArchitectureUses {
            doc /*
             * This sub-architecture comprises capabilities that convey crew and/or cargo on and around a destination,including EVA systems. 
             * It spans robotic and crewed systems with both pressurized and unpressurized capabilities that extend exploration and utilization ranges.
             */
            variant use case <'UC-M-101L'> eVAonLunarSurface : MoonToMarsUseCases::'UC-M-101 L' {
                attribute :>> mode = OperationModeKind::crewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-M-102L'> eVAinSpace : MoonToMarsUseCases::'UC-M-102 L' {
                attribute :>> mode = OperationModeKind::crewed;
                attribute :>> range = RangeKind::inSpace;
            }
            variant use case <'UC-M-103L'> crewToolUse : MoonToMarsUseCases::'UC-M-103 L' {
                attribute :>> mode = OperationModeKind::crewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-M-301L'> excursionsOutofSouthPole  : MoonToMarsUseCases::'UC-M-301 L' {
                attribute :>> mode = OperationModeKind::crewed;
                attribute :>> range = RangeKind::regional;
            }
            variant use case <'UC-M-302L'>  excursionsInSouthPole : MoonToMarsUseCases::'UC-M-302 L' {
                attribute :>> mode = OperationModeKind::crewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-M-303L'> excursionsinPSR : MoonToMarsUseCases::'UC-M-303 L' {
                attribute :>> mode = OperationModeKind::crewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-M-401L'> LargeCargoUnloading : MoonToMarsUseCases::'UC-M-401 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-M-402L'> SmallCargoUnloading : MoonToMarsUseCases::'UC-M-402 L' {
                attribute :>> mode = OperationModeKind::crewAssisted;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-M-601L'> RelocationinSouthPole : MoonToMarsUseCases::'UC-M-601 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::regional;
            }
            variant use case <'UC-M-602L'> RelocationoutSouthPole : MoonToMarsUseCases::'UC-M-602 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::global;
            }
            variant use case <'UC-U-102L'> RoboticSurveySouthPole : MoonToMarsUseCases::'UC-U-102 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-U-105L'> RoboticSurveyDistributed : MoonToMarsUseCases::'UC-U-105 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-U-106L'> RoboticSurveyFarSide : MoonToMarsUseCases::'UC-U-106 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-U-204L'> SetupUtilization : MoonToMarsUseCases::'UC-U-204 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
                doc /* 
                There are similar use cases that are related that define a specific type of payload that needs to be deployed.
                For mobility purposes all these are grouped in this use case. 
                 */
            }
            variant use case <'UC-U-726L'> DeploymentRepairAssets : MoonToMarsUseCases::'UC-U-726 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-U-803L'> PathErosionControl : MoonToMarsUseCases::'UC-U-803 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-U-804L'> DustControl : MoonToMarsUseCases::'UC-U-804 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }
            variant use case <'UC-U-805L'> TraversePlanning : MoonToMarsUseCases::'UC-U-805 L' {
                attribute :>> mode = OperationModeKind::uncrewed;
                attribute :>> range = RangeKind::local;
            }

            variant use case <'UC-H-101L'> ShortMobileHabitation : MoonToMarsUseCases::'UC-H-101 L' {
                attribute :>> mode = OperationModeKind::crewAssisted;
                attribute :>> range = RangeKind::local;
            }
            

        }

    }

    


}
