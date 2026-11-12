component {

  function init(required string controllerPath, struct services = {}) {
    variables.router = new Router();
    variables.layout = new Layout();
    variables.dispatcher = new Dispatcher(
      controllerPath = arguments.controllerPath,
      services = arguments.services
    );
    return this;
  }

  function handle(required string path, string method = "GET") {
    try {
      var route = variables.router.resolve(path = arguments.path,method = arguments.method);      
      var output = variables.dispatcher.dispatch(
        route = route,
        data = form
      );

      if (isStruct(output) && structKeyExists(output, "redirectTo")) {
        return {
          status = 302,
          redirectTo = output.redirectTo
        };
      }

      return {
        status = 200,
        body = output
      };



    } catch (ForgeCF.NotFound e) {
      return notFoundResponse();
    } catch (ForgeCF.InvalidRoute e) {
      return notFoundResponse();
    }
  }

  private function notFoundResponse() {
    var html = variables.layout.render(
      title = "Page not found",
      content = "<h1>Page not found</h1><p>The page you asked for does not exist.</p>"
    );

    return { status = 404, body = html };
  }

}