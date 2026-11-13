component extends="forgeui.Component"
{

  // Decorative by default. Pass a label when the icon is the only content and carries meaning.
  string function render(required string name, string label = "", struct attributes = {})
  {
    var defaults = { class = "bi bi-" & checkIcon(arguments.name) };

    if (len(arguments.label))
    {
      defaults.role = "img";
      defaults["aria-label"] = arguments.label;
    }
    else
    {
      defaults["aria-hidden"] = "true";
    }

    return variables.html.tag("i", variables.html.merge(defaults, arguments.attributes));
  }

}
