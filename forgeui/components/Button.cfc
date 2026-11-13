component extends="forgeui.Component"
{

  // Renders <a> when href is given, otherwise <button type="button">.
  string function render(
    required string text,
    string variant = "primary",
    string href = "",
    string icon = "",
    string size = "",
    struct attributes = {}
  )
  {
    var isLink = len(arguments.href) > 0;
    var classList = variables.html.classes("btn", "btn-" & arguments.variant, len(arguments.size) ? "btn-" & arguments.size : "");
    var defaults = isLink ? { class = classList, href = arguments.href } : { class = classList, type = "button" };
    var content = len(arguments.icon) ? variables.ui.icon(arguments.icon, "", { class = "me-1" }) : "";

    content &= variables.html.text(arguments.text);

    return variables.html.tag(isLink ? "a" : "button", variables.html.merge(defaults, arguments.attributes), content);
  }

}
