package PhysicalDefinitions {

    private import CoSMAPackage::*;
    private import SubArchitectureFunctional::*;
    private import ScalarValues::*;

    // =========================================================================
    // Abstract Technical Component Classifications
    // =========================================================================

    abstract part def SuspensionApparatus :> TechnicalComponent;
    abstract part def RunningGearApparatus :> TechnicalComponent;
    abstract part def PowerGenerationApparatus :> TechnicalComponent;
    abstract part def PowerStorageApparatus :> TechnicalComponent;
    abstract part def ThermalControlApparatus :> TechnicalComponent;
    abstract part def DustMitigationApparatus :> TechnicalComponent;
    abstract part def CommunicationApparatus :> TechnicalComponent;
    abstract part def NavigationApparatus :> TechnicalComponent;
    abstract part def ScienceApparatus :> TechnicalComponent;
    abstract part def CargoConstructionApparatus :> TechnicalComponent;
    abstract part def CrewHabitationApparatus :> TechnicalComponent;

    // =========================================================================
    // Concrete Technical Component Definitions with Functional Allocations
    // =========================================================================

    // 1. Locomotion & Suspension
    part def RockerBogieSuspension :> SuspensionApparatus {
        perform action traverseWheels : SubArchitectureFunctional::TraverseSurfaceViaWheels;
    }

    part def ActiveArticulatedSuspension :> SuspensionApparatus {
        perform action traverseWheels : SubArchitectureFunctional::TraverseSurfaceViaWheels;
    }

    part def TrackedDriveCrawler :> SuspensionApparatus {
        perform action traverseTracks : SubArchitectureFunctional::TraverseSurfaceViaTracks;
    }

    // 2. Wheel & Running Gear
    part def SuperelasticSmaMeshTire :> RunningGearApparatus {
        perform action provideTireContact : SubArchitectureFunctional::ProvideCompliantGroundContact;
    }

    part def ApolloWireMeshWheel :> RunningGearApparatus {
        perform action provideWireContact : SubArchitectureFunctional::ProvideWireMeshGroundContact;
    }

    // 3. Power Generation
    part def TrackingGimbalSolarArray :> PowerGenerationApparatus {
        perform action generateSolarPower : SubArchitectureFunctional::GenerateSolarPhotovoltaicPower;
    }

    // 4. Power Storage
    part def LithiumIonBatteryThermalEnclosure :> PowerStorageApparatus {
        perform action storeBatteryPower : SubArchitectureFunctional::StoreBatteryChemicalEnergy;
    }

    part def RegenerativeFuelCellSystem :> PowerStorageApparatus {
        perform action storeFuelCellPower : SubArchitectureFunctional::StoreRegenerativeFuelCellEnergy;
    }

    // 5. Thermal Control
    part def VariableConductanceHeatPipeRadiator :> ThermalControlApparatus {
        perform action rejectHeatVCHP : SubArchitectureFunctional::RejectHeatViaRadiativeVCHP;
    }

    part def RadioisotopeHeaterUnit :> ThermalControlApparatus {
        perform action sustainThermalRHU : SubArchitectureFunctional::SustainThermalViaRHU;
    }

    part def MechanicallyPumpedFluidLoop :> ThermalControlApparatus {
        perform action circulateFluidCoolant : SubArchitectureFunctional::CirculateCoolantViaPumpedLoop;
    }

    // 6. Dust Mitigation
    part def ElectrodynamicDustShield :> DustMitigationApparatus {
        perform action repelRegolithDust : SubArchitectureFunctional::RepelDustViaElectrodynamicShield;
    }

    part def LabyrinthRotaryLipSeal :> DustMitigationApparatus {
        perform action sealDustJoints : SubArchitectureFunctional::SealJointsAgainstAbrasiveDust;
    }

    part def MechanicalWiperCleaningSystem :> DustMitigationApparatus {
        perform action wipeDustMechanically : SubArchitectureFunctional::WipeDustViaMechanicalBrushing;
    }

    // 7. Communication & Relay
    part def DirectToEarthSteerableParabolicAntenna :> CommunicationApparatus {
        perform action commDirectToEarth : SubArchitectureFunctional::CommunicateDirectToEarth;
    }

    part def OrbitalRelayLowGainPatchAntenna :> CommunicationApparatus {
        perform action commOrbitalRelay : SubArchitectureFunctional::CommunicateViaOrbitalRelay;
    }

    // 8. Navigation & Guidance
    part def StereoNavcamPolarLidarSuite :> NavigationApparatus {
        perform action navVisionLidar : SubArchitectureFunctional::NavigateAutonomouslyViaVisionLidar;
    }

    part def TeleoperationControlConsole :> NavigationApparatus {
        perform action manualControlConsole : SubArchitectureFunctional::ControlVehicleManuallyInSuit;
    }

    // 9. Science & Prospecting
    part def RotaryPercussiveSubsurfaceDrill :> ScienceApparatus {
        perform action drillSubsurface : SubArchitectureFunctional::ExtractSubsurfaceCoreViaDrill;
    }

    part def CryogenicVolatileSpectrometerSuite :> ScienceApparatus {
        perform action analyzeVolatiles : SubArchitectureFunctional::AnalyzeVolatilesViaSpectrometry;
    }

    part def VacuumInsulatedCryogenicDewar :> ScienceApparatus {
        perform action storeDewarCryo : SubArchitectureFunctional::StoreSamplesCryogenically;
    }

    part def AmbientSampleCarouselBox :> ScienceApparatus {
        perform action storeAmbientBox : SubArchitectureFunctional::StoreSamplesAtAmbient;
    }

    // 10. Cargo Handling & Construction
    part def LightweightCableActuatedCrane :> CargoConstructionApparatus {
        perform action offloadCrane : SubArchitectureFunctional::OffloadPayloadViaRoboticCrane;
    }

    part def CounterRotatingExcavationDrum :> CargoConstructionApparatus {
        perform action excavateRegolith : SubArchitectureFunctional::ExcavateAndGradeRegolith;
    }

    part def ModularCargoFlatbedDeck :> CargoConstructionApparatus {
        perform action securePallets : SubArchitectureFunctional::SecurePalletsOnDeck;
    }

    // 11. Crew Habitation & Support
    part def PressurizedCabinWithECLSS :> CrewHabitationApparatus {
        perform action cabinAtmosphere : SubArchitectureFunctional::MaintainCabinAtmosphereECLSS;
    }

    part def DualAftSuitportModule :> CrewHabitationApparatus {
        perform action suitportEgress : SubArchitectureFunctional::IngressEgressViaSuitport;
    }

    part def UnpressurizedCrewSeatingCockpit :> CrewHabitationApparatus {
        perform action cockpitSeating : SubArchitectureFunctional::ControlVehicleManuallyInSuit;
    }

}

