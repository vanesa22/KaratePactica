Feature: Update pets

  Background:
    * url 'https://petstore.swagger.io'

  Scenario: update a  pet
    * def update_a_pet_request =
      """
        {
          "id": 0,
          "category": {
            "id": 0,
            "name": "string"
          },
          "name": "ejemplos",
          "photoUrls": [
            "string"
          ],
          "tags": [
            {
              "id": 0,
              "name": "string"
            }
          ],
          "status": "available"
        }

      """
    Given path 'v2/pet'
    And request update_a_pet_request
    When method post
    Then status 200
    * print response