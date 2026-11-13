component
{

  variables.ATTRIBUTE_NAME = "^[A-Za-z_:][-A-Za-z0-9_:.]*$";
  variables.TAG_NAME = "^[a-z][a-z0-9]*$";
  variables.VOID_TAGS = "area,base,br,col,embed,hr,img,input,link,meta,source,track,wbr";

  /**
   * Builds an encoded attribute string from a struct. Rules:
   *   true / "true"          -> bare attribute (disabled)
   *   false / "false" / ""   -> left out (except value, which always renders)
   *   arrays                 -> joined with spaces (class)
   *   data = { id = 1 }      -> data-id="1"; aria = {...} -> aria-*
   * Names are lowercased, so use quoted keys for hyphens: { "aria-label" = "Close" }.
   */
  string function attrs(struct values = {})
  {
    var names = structKeyArray(arguments.values);
    var parts = [];

    arraySort(names, "textnocase");

    for (var name in names)
    {
      var value = arguments.values[name];
      var attribute = lCase(name);

      if (isNull(value))
      {
        continue;
      }

      if (isStruct(value) && listFind("data,aria", attribute))
      {
        var nested = {};

        for (var key in value)
        {
          nested[attribute & "-" & key] = value[key];
        }

        arrayAppend(parts, attrs(nested));
        continue;
      }

      if (!reFind(variables.ATTRIBUTE_NAME, attribute))
      {
        throw(type = "ForgeUI.InvalidArgument", message = "'#name#' is not a valid attribute name.");
      }

      if (isArray(value))
      {
        value = arrayToList(value, " ");
      }

      if (attribute != "value" && (isBooleanFlag(value, false) || !len(value)))
      {
        continue;
      }

      arrayAppend(parts, isBooleanFlag(value, true) && attribute != "value"
        ? attribute
        : attribute & '="' & encodeForHTMLAttribute(value) & '"');
    }

    return arrayLen(parts) ? " " & arrayToList(parts, " ") : "";
  }

  // Joins class lists, skipping blanks and duplicates. Accepts strings and arrays.
  string function classes()
  {
    var result = [];

    for (var item in arguments)
    {
      var value = arguments[item];

      for (var name in listToArray(isArray(value) ? arrayToList(value, " ") : value, " "))
      {
        if (!arrayFind(result, name))
        {
          arrayAppend(result, name);
        }
      }
    }

    return arrayToList(result, " ");
  }

  // Builds an element. `content` is trusted HTML; encode user text with text() first.
  string function tag(required string name, struct values = {}, string content = "")
  {
    if (!reFind(variables.TAG_NAME, arguments.name))
    {
      throw(type = "ForgeUI.InvalidArgument", message = "'#arguments.name#' is not a valid tag name.");
    }

    var open = "<" & arguments.name & attrs(arguments.values) & ">";

    return listFind(variables.VOID_TAGS, arguments.name) ? open : open & arguments.content & "</" & arguments.name & ">";
  }

  string function text(any value = "")
  {
    return encodeForHTML(arguments.value);
  }

  // Component defaults overridden by caller attributes; classes are combined, not replaced.
  struct function merge(required struct defaults, struct overrides = {})
  {
    var merged = duplicate(arguments.defaults);

    for (var key in arguments.overrides)
    {
      if (key == "class" && structKeyExists(merged, "class"))
      {
        merged.class = classes(merged.class, arguments.overrides.class);
      }
      else
      {
        merged[key] = arguments.overrides[key];
      }
    }

    return merged;
  }

  private boolean function isBooleanFlag(required any value, required boolean wanted)
  {
    return isSimpleValue(arguments.value) && arguments.value == (arguments.wanted ? "true" : "false")
      && !isNumeric(arguments.value);
  }

}
