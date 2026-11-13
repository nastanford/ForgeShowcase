component
{

  variables.BASE_CONTROLLER = "forgecf.Controller";

  function init(required any container, required string controllerPath, required any renderer)
  {
    variables.container = arguments.container;
    variables.controllerPath = arguments.controllerPath;
    variables.renderer = arguments.renderer;
    variables.descriptions = {};
    return this;
  }

  /**
   * Creates the controller for this request, injects its declared services, and runs the action.
   * Only public methods declared below forgecf.Controller can run, so framework helpers never
   * become URLs.
   */
  function dispatch(required struct route, required any req)
  {
    var componentName = variables.controllerPath & "." & uCase(left(arguments.route.controller, 1)) & mid(arguments.route.controller, 2, len(arguments.route.controller));
    var description = describe(componentName);

    if (!structKeyExists(description.actions, arguments.route.action))
    {
      throw(type = "ForgeCF.ConfigurationError", message = "#componentName# has no public action '#arguments.route.action#'.");
    }

    var dependencies = {};

    for (var property in description.injections)
    {
      dependencies[property] = variables.container.get(description.injections[property]);
    }

    var controller = createObject("component", componentName);

    controller.forgeConfigure(dependencies, variables.renderer, arguments.req);

    var result = invoke(controller, arguments.route.action, { req = arguments.req });

    if (isNull(result))
    {
      throw(type = "ForgeCF.ConfigurationError", message = "#componentName#.#arguments.route.action# returned nothing.");
    }

    if (isSimpleValue(result))
    {
      return new forgecf.http.HttpResponse(result);
    }

    return result;
  }

  // Reads the component's actions and `property name="x" inject="true"` lines once, then caches them.
  private struct function describe(required string componentName)
  {
    if (structKeyExists(variables.descriptions, arguments.componentName))
    {
      return variables.descriptions[arguments.componentName];
    }

    var metadata = getComponentMetadata(arguments.componentName);
    var description = { actions = {}, injections = {} };
    var extendsBase = false;

    while (isStruct(metadata) && structKeyExists(metadata, "name"))
    {
      if (metadata.name == variables.BASE_CONTROLLER)
      {
        extendsBase = true;
        break;
      }

      for (var fn in structKeyExists(metadata, "functions") ? metadata.functions : [])
      {
        var access = structKeyExists(fn, "access") ? fn.access : "public";

        if (access == "public" && fn.name != "init" && !structKeyExists(description.actions, fn.name))
        {
          description.actions[fn.name] = true;
        }
      }

      for (var property in structKeyExists(metadata, "properties") ? metadata.properties : [])
      {
        if (structKeyExists(property, "inject") && !structKeyExists(description.injections, property.name))
        {
          description.injections[property.name] = listFindNoCase("true,yes", property.inject) || !len(property.inject)
            ? property.name
            : property.inject;
        }
      }

      if (!structKeyExists(metadata, "extends") || !isStruct(metadata.extends))
      {
        break;
      }

      metadata = metadata.extends;
    }

    if (!extendsBase)
    {
      throw(type = "ForgeCF.ConfigurationError", message = "#arguments.componentName# must extend #variables.BASE_CONTROLLER#.");
    }

    variables.descriptions[arguments.componentName] = description;

    return description;
  }

}
