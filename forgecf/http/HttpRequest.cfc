component
{

  // HTML forms can only send GET and POST, so a hidden _method field may ask for these.
  variables.OVERRIDABLE_METHODS = ["PUT", "PATCH", "DELETE"];

  /**
   * One incoming request: method, path, and every input in one place.
   * Built per request by the framework; never store it in a shared service.
   */
  function init(
    required string method,
    required string path,
    struct query = {},
    struct form = {},
    struct headers = {}
  )
  {
    variables.queryFields = duplicate(arguments.query);
    variables.formFields = duplicate(arguments.form);
    variables.headers = duplicate(arguments.headers);
    variables.routeParams = {};
    variables.attributes = {};
    variables.flashData = {};
    variables.path = normalizePath(arguments.path);
    variables.method = uCase(arguments.method);

    structDelete(variables.formFields, "fieldnames");

    if (variables.method == "POST" && structKeyExists(variables.formFields, "_method"))
    {
      var override = uCase(variables.formFields._method);

      if (arrayFind(variables.OVERRIDABLE_METHODS, override))
      {
        variables.method = override;
      }
    }

    structDelete(variables.formFields, "_method");

    return this;
  }

  string function getMethod()
  {
    return variables.method;
  }

  string function getPath()
  {
    return variables.path;
  }

  // Looks in route parameters, then form fields, then the query string.
  any function get(required string name, any fallback = "")
  {
    for (var source in [variables.routeParams, variables.formFields, variables.queryFields])
    {
      if (structKeyExists(source, arguments.name))
      {
        return source[arguments.name];
      }
    }

    return arguments.fallback;
  }

  boolean function has(required string name)
  {
    return structKeyExists(variables.routeParams, arguments.name)
      || structKeyExists(variables.formFields, arguments.name)
      || structKeyExists(variables.queryFields, arguments.name);
  }

  // Every input merged; route parameters win over form fields, which win over the query string.
  struct function all()
  {
    var merged = duplicate(variables.queryFields);

    structAppend(merged, variables.formFields, true);
    structAppend(merged, variables.routeParams, true);

    return merged;
  }

  // A posted form field only.
  any function input(required string name, any fallback = "")
  {
    return structKeyExists(variables.formFields, arguments.name) ? variables.formFields[arguments.name] : arguments.fallback;
  }

  string function header(required string name, string fallback = "")
  {
    return structKeyExists(variables.headers, arguments.name) ? variables.headers[arguments.name] : arguments.fallback;
  }

  // An HTMX request that wants a fragment, not a full page.
  boolean function isHtmx()
  {
    return header("HX-Request") == "true" && header("HX-Boosted") != "true";
  }

  // A one-time value set by the previous request (see FlashMiddleware).
  any function flash(required string name, any fallback = "")
  {
    return structKeyExists(variables.flashData, arguments.name) ? variables.flashData[arguments.name] : arguments.fallback;
  }

  function setFlashData(required struct data)
  {
    variables.flashData = arguments.data;
    return this;
  }

  function setRouteParams(required struct params)
  {
    variables.routeParams = arguments.params;
    return this;
  }

  // Free-form values middleware can attach for later steps, such as the signed-in user.
  function setAttribute(required string name, required any value)
  {
    variables.attributes[arguments.name] = arguments.value;
    return this;
  }

  any function getAttribute(required string name, any fallback = "")
  {
    return structKeyExists(variables.attributes, arguments.name) ? variables.attributes[arguments.name] : arguments.fallback;
  }

  private string function normalizePath(required string path)
  {
    var trimmed = reReplace(trim(arguments.path), "/{2,}", "/", "all");

    if (!len(trimmed) || trimmed == "/")
    {
      return "/";
    }

    trimmed = left(trimmed, 1) == "/" ? trimmed : "/" & trimmed;

    return right(trimmed, 1) == "/" ? left(trimmed, len(trimmed) - 1) : trimmed;
  }

}
