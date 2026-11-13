component
{

  // Names views can call; view data may not reuse them.
  variables.RESERVED = "render,e,attr,assetUrl,csrfToken,csrfField,ui,csrfKey,RESERVED";

  /**
   * The scope a view template runs in. Its variables are the view's data plus these helpers:
   *   e(value)        HTML-encode text
   *   attr(value)     encode an attribute value
   *   assetUrl(path)  cache-busted asset URL
   *   csrfField()     hidden CSRF input for forms
   *   ui              ForgeUI components
   */
  function init(required struct helpers)
  {
    variables.ui = arguments.helpers.ui;
    variables.csrfKey = arguments.helpers.csrfKey;
    return this;
  }

  string function render(required string template, struct data = {})
  {
    var html = "";

    for (var key in arguments.data)
    {
      if (listFindNoCase(variables.RESERVED, key))
      {
        throw(type = "ForgeCF.ConfigurationError", message = "'#key#' is reserved in views. Rename that view variable.");
      }

      variables[key] = arguments.data[key];
    }

    savecontent variable="html"
    {
      include arguments.template;
    }

    return html;
  }

  string function e(any value = "")
  {
    return encodeForHTML(arguments.value);
  }

  string function attr(any value = "")
  {
    return encodeForHTMLAttribute(arguments.value);
  }

  // Appends the file's modified time, so browsers refetch CSS/JS whenever it changes.
  string function assetUrl(required string path)
  {
    var info = getFileInfo(expandPath(arguments.path));

    return arguments.path & "?v=" & dateTimeFormat(info.lastModified, "yyyymmddHHnnss");
  }

  string function csrfToken()
  {
    return csrfGenerateToken(variables.csrfKey);
  }

  string function csrfField()
  {
    return '<input type="hidden" name="csrfToken" value="' & encodeForHTMLAttribute(csrfToken()) & '">';
  }

}
