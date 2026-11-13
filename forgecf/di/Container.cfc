component
{

  /**
   * A small dependency container. Services are registered once at application start
   * as factories, built on first use, and shared for the life of the application.
   * Shared means concurrent: services must keep per-request data out of `variables`.
   */
  function init()
  {
    variables.factories = {};
    variables.instances = {};
    variables.resolving = {};
    return this;
  }

  // Registers a factory: function (container) { return new models.Thing(); }
  function singleton(required string name, required any factory)
  {
    variables.factories[arguments.name] = arguments.factory;
    structDelete(variables.instances, arguments.name);
    return this;
  }

  // Registers an object that already exists.
  function instance(required string name, required any value)
  {
    variables.instances[arguments.name] = arguments.value;
    return this;
  }

  boolean function has(required string name)
  {
    return structKeyExists(variables.instances, arguments.name) || structKeyExists(variables.factories, arguments.name);
  }

  function get(required string name)
  {
    if (structKeyExists(variables.instances, arguments.name))
    {
      return variables.instances[arguments.name];
    }

    if (!structKeyExists(variables.factories, arguments.name))
    {
      throw(type = "ForgeCF.ConfigurationError", message = "No service named '#arguments.name#' is registered.");
    }

    if (structKeyExists(variables.resolving, arguments.name))
    {
      throw(type = "ForgeCF.ConfigurationError", message = "Service '#arguments.name#' depends on itself.");
    }

    variables.resolving[arguments.name] = true;

    try
    {
      var factory = variables.factories[arguments.name];
      variables.instances[arguments.name] = factory(this);
    }
    finally
    {
      structDelete(variables.resolving, arguments.name);
    }

    return variables.instances[arguments.name];
  }

  // Builds every registered service now, so a broken registration fails at startup
  // instead of on some user's request, and no service is built while requests race.
  function resolveAll()
  {
    for (var name in variables.factories)
    {
      get(name);
    }

    return this;
  }

}
