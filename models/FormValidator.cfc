component
{

  variables.EMAIL_PATTERN = "^[^@\s]+@[^@\s]+\.[^@\s]+$";
  variables.DATE_PATTERN = "^\d{4}-\d{2}-\d{2}$";

  /**
   * Validates submitted values against field definitions (see views/partials/field.cfm).
   * The browser checks the same rules first; this is the check that counts.
   */
  function validate(required array fields, required struct input)
  {
    var values = {};
    var errors = {};
    var errorList = [];

    for (var field in arguments.fields)
    {
      var raw = structKeyExists(arguments.input, field.name) ? trim(toString(arguments.input[field.name])) : "";
      var message = checkField(field, raw);

      values[field.name] = raw;

      if (len(message))
      {
        errors[field.name] = message;
        arrayAppend(errorList, { name = field.name, label = field.label, message = message });
      }
    }

    return { values = values, errors = errors, errorList = errorList, valid = !arrayLen(errorList) };
  }

  // Returns a struct with an empty value for every field, for a blank form.
  function blankValues(required array fields)
  {
    var values = {};

    for (var field in arguments.fields)
    {
      values[field.name] = structKeyExists(field, "default") ? field.default : "";
    }

    return values;
  }

  // Label and display value pairs for a confirmation page. Switches are left out.
  function summarize(required array fields, required struct values)
  {
    var summary = [];

    for (var field in arguments.fields)
    {
      if (field.type == "switch")
      {
        continue;
      }

      var value = arguments.values[field.name];

      if (len(value) && structKeyExists(field, "prefix"))
      {
        value = field.prefix & numberFormat(value);
      }
      else if (len(value) && field.type == "date")
      {
        value = dateFormat(value, "mmm d, yyyy");
      }
      else if (field.type == "checkbox")
      {
        value = replace(value, ",", ", ", "all");
      }

      arrayAppend(summary, { label = field.label, value = len(value) ? value : "Not provided" });
    }

    return summary;
  }

  private string function checkField(required struct field, required string input)
  {
    var definition = arguments.field;
    var value = arguments.input;

    if (!len(value) || (definition.type == "switch" && value != "yes"))
    {
      return definition.required ? definition.message : "";
    }

    if (structKeyExists(definition, "maxLength") && len(value) > definition.maxLength)
    {
      return definition.label & " must be " & definition.maxLength & " characters or fewer.";
    }

    if (structKeyExists(definition, "minLength") && len(value) < definition.minLength)
    {
      return definition.label & " must be at least " & definition.minLength & " characters.";
    }

    switch (definition.type)
    {
      case "email":
        return reFind(variables.EMAIL_PATTERN, value) ? "" : "Enter a valid email address, like name@example.org.";

      case "number":
        if (!isValid("numeric", value))
        {
          return definition.label & " must be a number.";
        }
        if (structKeyExists(definition, "min") && val(value) < definition.min)
        {
          return definition.label & " must be " & numberFormat(definition.min) & " or more.";
        }
        if (structKeyExists(definition, "max") && val(value) > definition.max)
        {
          return definition.label & " must be " & numberFormat(definition.max) & " or less.";
        }
        return "";

      case "date":
        if (!reFind(variables.DATE_PATTERN, value) || !isDate(value))
        {
          return "Enter " & lCase(definition.label) & " as a date.";
        }
        if (structKeyExists(definition, "future") && dateCompare(parseDateTime(value), now(), "d") <= 0)
        {
          return definition.label & " must be after today.";
        }
        return "";

      case "select":
      case "radio":
        return arrayFind(definition.options, value) ? "" : "Choose one of the listed options for " & lCase(definition.label) & ".";

      case "checkbox":
        for (var choice in listToArray(value))
        {
          if (!arrayFind(definition.options, trim(choice)))
          {
            return "Choose only the listed options for " & lCase(definition.label) & ".";
          }
        }
        return "";
    }

    return "";
  }

}
