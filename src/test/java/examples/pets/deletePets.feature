Feature: Delete pet

  Background:
    * url 'https://petstore.swagger.io'

  Scenario: Delete a  pet
       * call read('searchPets.feature@search_successful_pet')
       Given path '/v2/pet/', petId
       When method delete
        Then status 200
         * print response

