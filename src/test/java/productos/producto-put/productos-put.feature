Feature: Editar productos

  Background:
    Given url urlBase

    Scenario: CP01 - Editar producto exitosamente
     And path '/api/v1/product/' + 4874
     And header Content-Type = 'application/json'
     And request {"nombre":"sandia1001","precio": 2000,"imagen": "https://sandia.jpg","stock": true,"IdCategoria": 1}
     When method put
     Then status 201
     * print response