package AnimalPhysicalDefinitions {
    private import AnimalFunctionalDefinitions::*;

    // Physical realizations for mobility
    part def Leg {
        perform action move : ProvideMobility;
    }

    part def Fin {
        perform action move : ProvideMobility;
    }

    part def Wing {
        perform action move : ProvideMobility;
    }

    // Physical realizations for food processing / chewing
    part def Teeth {
        perform action chew : ProcessFood;
    }

    part def Beak {
        perform action chew : ProcessFood;
    }
}
