component
{

  variables.SESSION_KEY = "forgeFlash";

  /**
   * Post-redirect-get support. Values a response sets with withFlash() are kept in the session
   * and handed to the next request through req.flash(), then removed.
   */
  function handle(required any req, required any next)
  {
    var incoming = {};

    if (structKeyExists(session, variables.SESSION_KEY))
    {
      incoming = session[variables.SESSION_KEY];
      structDelete(session, variables.SESSION_KEY);
    }

    arguments.req.setFlashData(incoming);

    var response = arguments.next(arguments.req);
    var outgoing = response.getFlashData();

    if (!structIsEmpty(outgoing))
    {
      session[variables.SESSION_KEY] = outgoing;
    }

    return response;
  }

}
