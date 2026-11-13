component
{

  // One-time values that survive a redirect (post-redirect-get), kept in the session.
  function set(required string key, required any value)
  {
    if (!structKeyExists(session, "flash"))
    {
      session.flash = {};
    }

    session.flash[arguments.key] = arguments.value;
  }

  // Returns the value and removes it, or returns the fallback when nothing is stored.
  function pop(required string key, any fallback = "")
  {
    if (!structKeyExists(session, "flash") || !structKeyExists(session.flash, arguments.key))
    {
      return arguments.fallback;
    }

    var value = session.flash[arguments.key];

    structDelete(session.flash, arguments.key);

    return value;
  }

}
