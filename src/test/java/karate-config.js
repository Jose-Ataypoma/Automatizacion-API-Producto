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