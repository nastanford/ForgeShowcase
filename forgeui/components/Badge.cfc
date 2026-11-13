component extends="forgeui.Component"
{

  // variant "subtle" (tinted, default) or "solid". Tones meet WCAG AA in both themes.
  string function render(
    required string text,
    string tone = "primary",
    string variant = "subtle",
    string icon = "",
    struct attributes = {}
  )
  {
    var toneName = checkTone(arguments.tone);
    var toneClasses = arguments.variant == "solid" ? "text-bg-" & toneName : "bg-#toneName#-subtle text-#toneName#-emphasis";
    var content = len(arguments.icon) ? variables.ui.icon(arguments.icon, "", { class = "me-1" }) : "";

    content &= variables.html.text(arguments.text);

    return variables.html.tag(
      "span",
      variables.html.merge({ class = "badge rounded-pill " & toneClasses }, arguments.attributes),
      content
    );
  }

}
