component {

  function init(required string controllerPath, struct services = {}) {
    variables.controllerPath = arguments.controllerPath;
    variables.services = arguments.services;
    return this;
  }

  function dispatch(required struct route, struct data = {}) {
    var name = arguments.route.controller;
    var className = uCase(left(name, 1)) & mid(name, 2, len(name));
    var filePath = expandPath("/" & replace(variables.controllerPath, ".", "/", "all") & "/" & className & ".cfc");

    if (!fileExists(filePath)) {
      throw(type = "ForgeCF.NotFound", message = "The requested page was not found.");
    }

    var controller = createObject("component", "#variables.controllerPath#.#className#");

    if (structKeyExists(controller, "init")) {
      controller = controller.init(services = variables.services);
    }

    if (arguments.route.action == "init" || !structKeyExists(controller, arguments.route.action)) {
      throw(type = "ForgeCF.NotFound", message = "The requested page was not found.");
    }

    var actionArgs = {};

    if (
      structKeyExists(arguments.route, "params")
      && !structIsEmpty(arguments.route.params)
    ) {
      structAppend(actionArgs, arguments.route.params, true);
    }

    if (!structIsEmpty(arguments.data)) {
      structAppend(actionArgs, arguments.data, true);
    }

    if (!structIsEmpty(actionArgs)) {
      return invoke(
        controller,
        arguments.route.action,
        actionArgs
      );
    }

    return invoke(controller, arguments.route.action);
  }

}