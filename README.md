# 🚀 Proyecto de Automatización de API con Karate

Este proyecto contiene pruebas automatizadas de API para el recurso **Producto**, utilizando el framework **Karate**.  
La suite cubre operaciones CRUD (Create, Read, Update, Delete) y validaciones de negocio.

---

## 📦 Requisitos previos

- **Java JDK 8+** instalado y configurado en el `PATH`.
- **Maven 3.6+** instalado.
- **IntelliJ IDEA** (opcional, para ejecución desde IDE).
- Dependencias definidas en `pom.xml`:

<dependencies>
  <dependency>
    <groupId>com.intuit.karate</groupId>
    <artifactId>karate-junit5</artifactId>
    <version>1.3.0</version>
    <scope>test</scope>
  </dependency>
   <dependency>
        <groupId>net.masterthought</groupId>
        <artifactId>cucumber-reporting</artifactId>
        <version>5.7.0</version>
    </dependency>
</dependencies>

<configuration>
  <includes>
    <include>*/Runner.java</include>
  </includes>
    <argLine>-Dfile.encoding=UTF-8</argLine>
 </configuration>

---
## 🌐 API bajo prueba

Este proyecto automatiza pruebas sobre la API de productos:

- **Base URL (dev/cert):**
    - https://apiqa-production.up.railway.app/api/v1/product

### Endpoints principales
- `POST /api/v1/product` → Crear producto
- `GET /api/v1/product/` → Consultar producto
- `GET /api/v1/product/{id}` → Consultar producto por ID
- `PUT /api/v1/product/{id}` → Actualizar producto
- `DELETE /api/v1/product/{id}` → Eliminar producto

## ⚙️ Configuración de ambientes

El archivo `karate-config.js` define los ambientes disponibles:

function fn(){
var env = karate.env;
karate.log('karate.env system property was:', env);
var urlBase = '';
if(!env){env = 'dev';}
if(env == 'dev'){
urlBase = 'https://apiqa-production.up.railway.app'
}
else if(env == 'cert'){
urlBase = 'https://apiqa-production.up.railway.app'
}
var config = {
env: env,
urlBase: urlBase
}
return config;
}

Ambientes disponibles:
- **dev** → pruebas en entorno de desarrollo.
- **cert** → pruebas en entorno de certificación.

---

## 📂 Estructura del proyecto

ApiProducto/
├── pom.xml
├── src
│   └── test
│       ├── java
│       │   ├── dataProducto
│       │   │   └── data.csv
│       │   ├── productos
│       │   │   ├── producto-post
│       │   │   │   └── productos-post.feature
│       │   │   ├── producto-get
│       │   │   │   └── productos-get.feature
│       │   │   ├── producto-put
│       │   │   │   └── productos-put.feature
│       │   │   └── producto-delete
│       │   │       └── productos-delete.feature
│       │   ├── request
│       │   │   └── request-productos.json
│       │   ├── ReporteTest.java
│       │   ├── karate-config.js
│       │   ├── utils.js
│       │   └── logback-test.xml
└── target
└── karate-reports

---

## ▶️ Ejecución de pruebas

### 1. Desde IntelliJ IDEA
- Ejecutar directamente los `.feature` desde el IDE.
- Configurar en **Run → Edit Configurations…** el parámetro de ambiente en **VM options**:
  -Dkarate.env=dev
  o
  -Dkarate.env=cert

### 2. Desde ReporteTest
El archivo `ReporteTest.java` permite ejecutar todos los escenarios en paralelo y generar reportes automáticos.

Ejemplo de ejecución:
desde la clase ReporteTest `Run`

Esto dispara `ReporteTest` y genera los reportes en `target/karate-reports`.

---

## 📊 Reportes

- Al finalizar la ejecución, Karate genera reportes en:
  target/cucumber-html-reports/overview-features.html

- Ábrelo en tu navegador para ver resultados detallados.

---

## 📑 Datos de prueba

- **data.csv**: contiene datos parametrizados para escenarios de prueba.
- **request-productos.json**: define la estructura de payloads para creación de productos.
- **utils.js**: funciones auxiliares para generar valores dinámicos (ej. nombres aleatorios).

---

## 🏷️ Filtrar escenarios con tags (opcional)

Si agregas tags en tus `.feature`:

@registro
Scenario: CP001 - Registro de producto

Puedes ejecutar solo esos escenarios:

"tags @registro"

---

## ✅ Buenas prácticas

- Usa nombres aleatorios (`utils.js`) para evitar conflictos en pruebas de creación.
- Define escenarios separados para casos exitosos (`201 Created`) y casos de error (`409 Conflict`, `400 Bad Request`).
- Mantén tu `karate-config.js` actualizado con los ambientes disponibles (`dev`, `cert`).
- Centraliza la ejecución con `ReporteTest` para obtener reportes completos y ejecución paralela.
