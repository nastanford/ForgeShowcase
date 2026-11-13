component
{

  variables.VIEW_NAME = "^[A-Za-z0-9_-]+(/[A-Za-z0-9_-]+)*$";

  /**
   * Renders a view, then wraps it in a layout. Each render gets a fresh ViewContext,
   * so view data can never overwrite layout variables or leak between requests.
   */
  function init(required string viewRoot, required struct helpers)
  {
    variables.viewRoot = arguments.viewRoot;
    variables.helpers = arguments.helpers;
    return this;
  }

  // Pass layout = "" for a fragment, such as an HTMX response.
  string function render(required string view, struct data = {}, string title = "", string layout = "default")
  {
    var content = new forgecf.view.ViewContext(variables.helpers).render(templatePath(arguments.view), arguments.data);

    if (!len(arguments.layout))
    {
      return content;
    }

    return new forgecf.view.ViewContext(variables.helpers).render(
      templatePath("layouts/" & arguments.layout),
      { title = arguments.title, content = content }
    );
  }

  private string function templatePath(required string view)
  {
    if (!reFind(variables.VIEW_NAME, arguments.view))
    {
      throw(type = "ForgeCF.ConfigurationError", message = "View name '#arguments.view#' is not valid.");
    }

    return variables.viewRoot & "/" & arguments.view & ".cfm";
  }

}
