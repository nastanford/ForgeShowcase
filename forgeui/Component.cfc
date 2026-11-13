component
{

  variables.TONES = "primary,secondary,success,danger,warning,info,light,dark";
  variables.ICON_NAME = "^[a-z0-9-]+$";

  /**
   * Base class for ForgeUI components. A component turns arguments into Bootstrap 5 markup
   * through render(), and every component accepts an `attributes` struct for overrides.
   */
  function init(required any html, any ui)
  {
    variables.html = arguments.html;
    variables.ui = isNull(arguments.ui) ? javaCast("null", "") : arguments.ui;
    return this;
  }

  private string function checkTone(required string tone)
  {
    if (!listFind(variables.TONES, arguments.tone))
    {
      throw(type = "ForgeUI.InvalidArgument", message = "'#arguments.tone#' is not a Bootstrap tone. Use one of: #variables.TONES#.");
    }

    return arguments.tone;
  }

  private string function checkIcon(required string name)
  {
    if (!reFind(variables.ICON_NAME, arguments.name))
    {
      throw(type = "ForgeUI.InvalidArgument", message = "'#arguments.name#' is not a valid Bootstrap Icons name.");
    }

    return arguments.name;
  }

}
