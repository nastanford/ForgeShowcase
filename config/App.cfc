component
{

  // Framework settings. Secrets and per-machine values come from the environment (.env).
  struct function settings()
  {
    var env = server.system.environment;

    return {
      // Shows error details and enables ?reload=true. Never turn on in production.
      debug = structKeyExists(env, "FORGE_DEBUG") && env.FORGE_DEBUG == "true",
      csrfKey = "forgeshowcase"
    };
  }

}
