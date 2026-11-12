component {

  function init(required struct services) {
    variables.services = arguments.services;
    return this;
  }

  function hello() {
    return variables.services.greeting;
  }

}