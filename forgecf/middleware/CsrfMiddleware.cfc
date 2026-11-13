component
{

  variables.UNSAFE_METHODS = ["POST", "PUT", "PATCH", "DELETE"];

  /**
   * Rejects any state-changing request without a valid token. Views add the token with
   * #csrfField()#; HTMX and fetch calls can send it in an X-CSRF-Token header instead.
   */
  function init(required string tokenKey)
  {
    variables.tokenKey = arguments.tokenKey;
    return this;
  }

  function handle(required any req, required any next)
  {
    if (arrayFind(variables.UNSAFE_METHODS, arguments.req.getMethod()))
    {
      var token = arguments.req.input("csrfToken", arguments.req.header("X-CSRF-Token"));

      if (!len(token) || !csrfVerifyToken(token, variables.tokenKey))
      {
        throw(type = "ForgeCF.TokenMismatch", message = "This form expired. Go back, reload the page, and try again.");
      }
    }

    return arguments.next(arguments.req);
  }

}
