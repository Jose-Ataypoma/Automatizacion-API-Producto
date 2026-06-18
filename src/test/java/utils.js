function fn(){
var env = karate.env;
karate.log('karate.env system property was:', env);

function productosAleatorios() {
  var fruits = [
    "Manzana",
    "Plátano",
    "Naranja",
    "Uva",
    "Mango",
    "Fresa",
    "Piña",
    "Papaya",
    "Sandía",
    "Kiwi"
  ];
  var index = Math.floor(Math.random() * fruits.length);
  return fruits[index];
  }
function numeroAleatorios() {
   return Math.floor(Math.random() * 9000) + 1000;
  }

function precioAleatorio() {
  return Math.floor(Math.random() * (100 - 10 + 1)) + 10;
    }

  var config = {
  env:env,
  productosAleatorios: productosAleatorios,
  numeroAleatorios: numeroAleatorios,
  precioAleatorio: precioAleatorio
 }
   return config;
}