component {

  function resolve(
    required string path,
    string method = "GET"
  ) {    

    var segments = listToArray(arguments.path, "/");

    for (var segment in segments) {
      if (!reFind("^[A-Za-z0-9]+$", segment)) {
        throw(
          type = "ForgeCF.InvalidRoute",
          message = "The requested route is not valid."
        );
      }
    }

    var route = {
      controller = arrayLen(segments) >= 1 ? segments[1] : "home",
      action = "index",
      params = {}
    };

    if (
      uCase(arguments.method) == "POST"
      && route.controller == "tasks"
      && arrayLen(segments) == 1
    ) {
      route.action = "save";
    }

    if (arrayLen(segments) == 2) {

      if (isNumeric(segments[2])) {
        route.action = "show";
        route.params.id = segments[2];
      } else {
        route.action = segments[2];
      }

    } else if (arrayLen(segments) == 3) {

      if (isNumeric(segments[2])) {
        route.params.id = segments[2];
        route.action = segments[3];
      } else {
        route.action = segments[2];
        
        if (isNumeric(segments[3])) {
          route.params.id = segments[3];
        }


      }

    }

    return route;
  }

}