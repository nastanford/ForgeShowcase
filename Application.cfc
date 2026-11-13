component {
  this.name = "ForgeShowcase";

  // Sessions back the CSRF tokens and the post-redirect-get flash messages.
  this.sessionManagement = true;
  this.sessionTimeout = createTimeSpan(0, 0, 30, 0);
  this.sessionCookie = { httpOnly: true, sameSite: "Lax" };

  env = server.system.environment;

  // Lucee reads connectionString and Adobe ColdFusion reads url, so both are set.
  private struct function buildDatasource(required string database) {
    var jdbcUrl = "jdbc:mysql://" & env.DB_HOST & ":" & env.DB_PORT & "/" & arguments.database
      & "?characterEncoding=UTF-8&serverTimezone=UTC";

    return {
      class: "com.mysql.cj.jdbc.Driver",
      bundleName: "com.mysql.cj",
      connectionString: jdbcUrl,
      url: jdbcUrl,
      username: env.DB_USER,
      password: env.DB_PASSWORD
    };
  }

  this.datasources["forgetask"] = buildDatasource(env.DB_NAME);
  this.datasources["forgetask_test"] = buildDatasource(env.DB_TEST_NAME);

  this.datasource = "forgetask";

  // Builds the framework once; every request reuses it from the application scope.
  function onApplicationStart()
  {
    startFramework();
    return true;
  }

  function onRequestStart(string targetPage)
  {
    // Also covers an application that was already running before this code existed.
    // ?reload=true rebuilds after editing a service, but only when FORGE_DEBUG=true.
    var wantsReload = structKeyExists(url, "reload") && structKeyExists(application, "forge") && application.forge.isDebug();

    if (!structKeyExists(application, "forge") || wantsReload)
    {
      lock scope="application" type="exclusive" timeout="30"
      {
        if (!structKeyExists(application, "forge") || wantsReload)
        {
          startFramework();
        }
      }
    }

    return true;
  }

  // Last resort for errors the framework could not turn into a page, such as a failed startup.
  function onError(required any exception, string eventName = "")
  {
    writeLog(type = "error", file = "forgecf", text = "Unhandled error in #arguments.eventName#: " & arguments.exception.message);

    cfheader(statusCode = 500);
    writeOutput('<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Something went wrong</title></head>'
      & '<body><h1>Something went wrong</h1><p>An unexpected error occurred. Please try again in a moment.</p></body></html>');
  }

  private function startFramework()
  {
    // Built in full before it is assigned, so other requests never see a half-built framework.
    application.forge = new forgecf.Framework(
      settings = new config.App().settings(),
      services = new config.Services(),
      routes = new config.Routes()
    );
  }
}
