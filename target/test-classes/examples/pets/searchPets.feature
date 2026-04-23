Feature: Search pets

  Background:
    * url 'https://petstore.swagger.io'

  @search_successful_pet
  Scenario: Search a pet
   * call read('createNewPets.feature@create_successful_pet')

    Given path '/v2/pet/', petId
    When method get
    Then status 200
    And match response.id == petId


