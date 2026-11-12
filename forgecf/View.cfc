component {

  function render(
    required string viewPath,
    struct data = {}
  ) {

    var templatePath = "/" &
      replace(arguments.viewPath, ".", "/", "all") &
      ".cfm";

    structAppend(variables, arguments.data, true);

    savecontent variable="html" {
      include templatePath;
    }

    return html;

  }

}