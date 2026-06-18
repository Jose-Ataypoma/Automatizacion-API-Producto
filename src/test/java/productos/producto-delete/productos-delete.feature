Feature: Eliminar productos

  Background:
    Given url urlBase

  Scenario: CP01 - Eliminar mascota exitosamente
    And path '/api/v1/product/' + 4789
    When method delete
    Then status 201
    * print response