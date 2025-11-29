Feature: Practica 2

  Scenario: Caso 2 - Logeo de usuario
    Given url "https://petstore.swagger.io/v2"
    And path "user/login"
    And param username = "Martin"
    And param password = "12345678"
    When method get
    Then status 200
    * print response


  Scenario: Mostrar informacion del usuario
    * def username = "MARTIN"
    Given url  "https://petstore.swagger.io/v2"
    And path "user/" + username
    When method get
    Then status 200
    * print response
    And match response.username == username



  Scenario: Validar información de varios usuarios
    * def users =
    """
    [
      { "username": "MARTIN", "firstName": "Alexander", "lastName": "Chavez", "email": "alex@gmail.com" },
      { "username": "ALEKEY", "firstName": "Jhonny", "lastName": "Bravo", "email": "alekey@mail.com" }
    ]
    """
    * karate.forEach(users, function(user){
    Given url  "https://petstore.swagger.io/v2"
    And path "user/" + username
    When method get
    Then status 200
    And match response.username == user.username
    And match response.firstName == user.firstName
    And match response.lastName == user.lastName
    And match response.email == user.email
  })


