Feature: Gestión de productos en la API
  Como un administrador del sistema,
  Quiero poder gestionar producto de frutas a través de la API,
  Para administrar la base de datos de los distintas frutas
  Y mantener actualizado el catálago.

  Background:
    Given url urlBase
    * def data = read('classpath:dataProducto/data.csv')
    * def body = read('classpath:request/request-productos.json')
    * def utils = karate.callSingle('classpath:utils.js')

  Scenario Outline: Subcaso <CP> - Registro de productos
    And path '/api/v1/product'
    And header Content-type = 'application/json'
    And request body
    And set body.nombre = utils.productosAleatorios() + utils.numeroAleatorios()
    And set body.precio = utils.precioAleatorio()
    When method post
    Then status 201
    * print response
    * match response.data.IdProducto == '#number'
    * match response.data.IdProducto != '#null'
    * def codigo = response.data.IdProducto
    * print 'El código capturado es: ' + codigo
    Examples: Data de los productos
      |karate.read('classpath:dataProducto/data.csv')|


    @RegistroFail
  Scenario: CP001 - Registro de producto con precio negativo
    And path '/api/v1/product'
    And header Content-Type = 'application/json'
    And request { nombre: "papaya", precio: -500, stock: true, IdCategoria: 1, imagen: "https://dummy.jpg" }
    When method post
    Then status 400
    * print response
    * match response.header.message contains 'El precio no puede ser 0 o negativo.'

  Scenario: CP002 - Registro de producto con nombre vacío
    And path '/api/v1/product'
    And header Content-Type = 'application/json'
    And request { nombre: "", precio: 100, stock: true, IdCategoria: 1, imagen: "https://dummy.jpg" }
    When method post
    Then status 400
    * print response
    * match response.header.message contains 'El nombre es un campo obligatorio.'


  Scenario: CP003 - Registro de producto duplicado
    And path '/api/v1/product'
    And header Content-Type = 'application/json'
    And request { nombre: "Plátano3037", precio: 98, stock: true, IdCategoria: 1, imagen: "https://platano3037.jpg" }
    When method post
    Then status 409
    * print response
    * match response.header.message == "El producto ya ha sido creado!"










