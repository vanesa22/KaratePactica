Feature: Users

  Background:
    * url 'https://reqres.in/'
    * header x-api-key = "reqres_a511401f63e64e49bd04cccf1af9a8ae"


  Scenario: Get All user
    Given path 'api/users?page=2'
    When method get
    Then status 200




  Scenario: Create a user
    * def create_user_request =
  """
  {
   "email": "eve.holt@reqres.in",
   "password": "pistol"

  }

  """
    Given path 'api/register'
    And request create_user_request
    When method post
    Then status 200
    And print response
    And match response.id == 4
    And match response.token == '#string'

