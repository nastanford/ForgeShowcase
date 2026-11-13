component
{

  // Exception type -> what the user sees. Anything not listed is a 500.
  variables.KNOWN = {
    "ForgeCF.NotFound": { status = 404, title = "Page not found", icon = "signpost-2", tone = "primary" },
    "ForgeCF.MethodNotAllowed": { status = 405, title = "Request not allowed", icon = "slash-circle", tone = "warning" },
    "ForgeCF.Forbidden": { status = 403, title = "Access denied", icon = "lock", tone = "warning" },
    "ForgeCF.TokenMismatch": { status = 403, title = "Page expired", icon = "clock-history", tone = "warning" }
  };

  variables.SERVER_ERROR = { status = 500, title = "Something went wrong", icon = "bug", tone = "danger" };

  function init(required any renderer, boolean debug = false)
  {
    variables.renderer = arguments.renderer;
    variables.debug = arguments.debug;
    return this;
  }

  function handle(required any exception, any req)
  {
    var type = structKeyExists(arguments.exception, "type") ? arguments.exception.type : "";
    var known = structKeyExists(variables.KNOWN, type);
    var page = duplicate(known ? variables.KNOWN[type] : variables.SERVER_ERROR);

    // Framework errors carry user-safe messages; unexpected ones never show their text unless debugging.
    page.message = known ? arguments.exception.message : "An unexpected error occurred. Please try again in a moment.";
    page.detail = variables.debug && !known ? describe(arguments.exception) : "";

    if (!known)
    {
      writeLog(type = "error", file = "forgecf", text = describe(arguments.exception));
    }

    var response = new forgecf.http.HttpResponse(renderPage(page, arguments), page.status);

    if (type == "ForgeCF.MethodNotAllowed" && len(arguments.exception.extendedInfo))
    {
      response.withHeader("Allow", arguments.exception.extendedInfo);
    }

    return response;
  }

  private string function renderPage(required struct page, required struct context)
  {
    try
    {
      var fragment = !isNull(arguments.context.req) && arguments.context.req.isHtmx();

      return variables.renderer.render("errors/error", { error = arguments.page }, arguments.page.title, fragment ? "" : "default");
    }
    catch (any renderFailure)
    {
      writeLog(type = "error", file = "forgecf", text = "Error page failed: " & describe(renderFailure));

      return "<!doctype html><html lang=""en""><head><meta charset=""utf-8""><title>" & encodeForHTML(arguments.page.title)
        & "</title></head><body><h1>" & encodeForHTML(arguments.page.title) & "</h1><p>"
        & encodeForHTML(arguments.page.message) & "</p></body></html>";
    }
  }

  private string function describe(required any exception)
  {
    var text = (structKeyExists(arguments.exception, "type") ? arguments.exception.type & ": " : "") & arguments.exception.message;

    if (structKeyExists(arguments.exception, "detail") && len(arguments.exception.detail))
    {
      text &= " " & arguments.exception.detail;
    }

    if (structKeyExists(arguments.exception, "tagContext") && arrayLen(arguments.exception.tagContext))
    {
      text &= " at " & arguments.exception.tagContext[1].template & ":" & arguments.exception.tagContext[1].line;
    }

    return text;
  }

}
