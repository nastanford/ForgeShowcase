component
{

  variables.VERSION = "0.2.0";

  variables.DEFAULTS = {
    debug = false,
    csrfKey = "forgecf",
    controllerPath = "controllers",
    viewRoot = "/views"
  };

  /**
   * Built once in Application.cfc and kept in the application scope.
   * settings: struct merged over DEFAULTS
   * services: object with register(container)
   * routes:   object with register(router)
   */
  function init(required struct settings, required any services, required any routes)
  {
    var config = duplicate(variables.DEFAULTS);

    structAppend(config, arguments.settings, true);
    variables.config = config;

    variables.container = new forgecf.di.Container();
    variables.container.instance("config", config);
    variables.container.instance("ui", new forgeui.UI());

    variables.renderer = new forgecf.view.ViewRenderer(
      viewRoot = config.viewRoot,
      helpers = { ui = variables.container.get("ui"), csrfKey = config.csrfKey }
    );
    variables.router = new forgecf.http.Router();
    variables.errorHandler = new forgecf.errors.ErrorHandler(renderer = variables.renderer, debug = config.debug);

    arguments.services.register(variables.container);
    arguments.routes.register(variables.router);
    variables.container.resolveAll();

    variables.dispatcher = new forgecf.http.Dispatcher(
      container = variables.container,
      controllerPath = config.controllerPath,
      renderer = variables.renderer
    );
    variables.pipeline = new forgecf.http.Pipeline([
      new forgecf.middleware.FlashMiddleware(),
      new forgecf.middleware.CsrfMiddleware(tokenKey = config.csrfKey)
    ]);

    return this;
  }

  // Turns the current request into a response. Never throws: errors become error pages.
  function handle()
  {
    var req = javaCast("null", "");

    try
    {
      req = new forgecf.http.HttpRequest(
        method = cgi.request_method,
        path = cgi.path_info,
        query = url,
        form = form,
        headers = getHTTPRequestData(false).headers
      );

      // Route first, so unknown pages are 404 and wrong methods 405 before any middleware runs.
      var route = variables.router.match(req.getMethod(), req.getPath());
      var dispatcher = variables.dispatcher;

      req.setRouteParams(route.params);

      return variables.pipeline.process(req, function (current)
      {
        return dispatcher.dispatch(route, current);
      });
    }
    catch (any exception)
    {
      return isNull(req)
        ? variables.errorHandler.handle(exception = exception)
        : variables.errorHandler.handle(exception = exception, req = req);
    }
  }

  boolean function isDebug()
  {
    return variables.config.debug;
  }

  string function getVersion()
  {
    return variables.VERSION;
  }

  function getContainer()
  {
    return variables.container;
  }

  function getRouter()
  {
    return variables.router;
  }

}
