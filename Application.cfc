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
}
