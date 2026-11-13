component
{

  /**
   * What an action returns: a body with a status, or a redirect. Nothing is written to
   * the client until send() runs, so middleware can still change headers or flash data.
   */
  function init(string body = "", numeric status = 200, string contentType = "text/html; charset=utf-8")
  {
    variables.body = arguments.body;
    variables.status = arguments.status;
    variables.contentType = arguments.contentType;
    variables.headers = {};
    variables.location = "";
    variables.flashData = {};
    return this;
  }

  function redirectTo(required string location, numeric status = 302)
  {
    variables.location = arguments.location;
    variables.status = arguments.status;
    return this;
  }

  function withStatus(required numeric status)
  {
    variables.status = arguments.status;
    return this;
  }

  function withHeader(required string name, required string value)
  {
    variables.headers[arguments.name] = arguments.value;
    return this;
  }

  // Values the next request can read once, through request.flash().
  function withFlash(required struct data)
  {
    structAppend(variables.flashData, arguments.data, true);
    return this;
  }

  string function getBody()
  {
    return variables.body;
  }

  numeric function getStatus()
  {
    return variables.status;
  }

  struct function getHeaders()
  {
    return variables.headers;
  }

  struct function getFlashData()
  {
    return variables.flashData;
  }

  string function getLocation()
  {
    return variables.location;
  }

  boolean function isRedirect()
  {
    return len(variables.location) > 0;
  }

  function send()
  {
    for (var name in variables.headers)
    {
      cfheader(name = name, value = variables.headers[name]);
    }

    if (isRedirect())
    {
      location(variables.location, false, variables.status);
    }

    cfheader(statusCode = variables.status);
    cfcontent(type = variables.contentType, reset = true);
    writeOutput(variables.body);
  }

}
