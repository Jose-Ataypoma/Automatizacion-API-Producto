Feature: Listar productos registrados

  Background:
    Given url urlBase

  Scenario: CP01 - Consulta de una lista de productos
    And path '/api/v1/product'
    When method get
    Then status 200
    * print response

  Scenario: CP01 - Consulta de producto por ID
    And path '/api/v1/product/' + 4874
    When method get
    Then status 200
    * print response

