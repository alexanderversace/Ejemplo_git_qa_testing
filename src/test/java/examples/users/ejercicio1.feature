Feature: Practica 1

  Scenario: Caso 1 - Crear usuario petStore
    Given url "https://petstore.swagger.io/v2"
    And path "user"
    And request
    """
    {
      "id": 3,
      "username": "MARTIN",
      "firstName": "ALEXANDER",
      "lastName": "CHAVEZ",
      "email": "ALEXANDER@GMAIL.COM",
      "password": "12345678",
      "phone": "999042013",
      "userStatus": 0
    }
    """
    When method post
    Then status 200


  Scenario: Caso 2 - Logeo de usuario
    Given url "https://petstore.swagger.io/v2"
    And path "user/login"
    And param username = "Martin"
    And param password = "12345678"
    When method get
    Then status 200


  Scenario Outline: Caso 3 - Crear usuario petStore
    Given url "https://petstore.swagger.io/v2"
    And path "user"
    And request
    """
    {
      "id": <id>,
      "username": "<username>",
      "firstName": "ALEXANDER",
      "lastName": "CHAVEZ",
      "email": "ALEXANDER@GMAIL.COM",
      "password": "<password>",
      "phone": "999042013",
      "userStatus": 0
    }
    """
    When method post
    Then status 200
    Examples:
      | id | username | password |
      | 10 | toledo   | 78945    |
      | 12 | JHONY    | 12322    |



