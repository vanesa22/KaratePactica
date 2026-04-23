package examples.pets;

import com.intuit.karate.junit5.Karate;

public class CreateNewPetsRunner {
    @Karate.Test
    Karate createPet() {
    return Karate.run("createNewPets").relativeTo(getClass());
//        return Karate.run("createNewPets", "deletePets").relativeTo(getClass());
//        return Karate.run().relativeTo(getClass());
    }
}
