package examples.pets;

import com.intuit.karate.junit5.Karate;

public class ejemploPetsRunner {

        @Karate.Test
        Karate ejemploPet() {
            return Karate.run("ejemploPets").relativeTo(getClass());
    }
}


