<!---
  Renders one form field from a definition struct. Expects `field`, `values`, and `errors`.
  Definition keys: name, label, type, required, hint, message, and optionally icon, prefix,
  options, min, max, minLength, maxLength, autocomplete, placeholder, col.
  Types: text, email, tel, number, date, select, textarea, radio, checkbox, switch.
--->
<cfscript>
  fieldId = "field-" & field.name;
  hintId = fieldId & "-hint";
  errorId = fieldId & "-error";
  fieldValue = structKeyExists(values, field.name) ? values[field.name] : "";
  hasError = structKeyExists(errors, field.name);
  errorText = hasError ? errors[field.name] : field.message;
  describedBy = hintId & (hasError ? " " & errorId : "");
  hintText = (field.required ? "required - " : "optional - ") & field.hint;
  invalidClass = hasError ? " is-invalid" : "";

  constraints = (field.required ? " required" : "")
    & (structKeyExists(field, "minLength") ? ' minlength="' & field.minLength & '"' : "")
    & (structKeyExists(field, "maxLength") ? ' maxlength="' & field.maxLength & '"' : "")
    & (structKeyExists(field, "min") ? ' min="' & encodeForHTMLAttribute(field.min) & '"' : "")
    & (structKeyExists(field, "max") ? ' max="' & encodeForHTMLAttribute(field.max) & '"' : "")
    & (structKeyExists(field, "autocomplete") ? ' autocomplete="' & encodeForHTMLAttribute(field.autocomplete) & '"' : "")
    & (structKeyExists(field, "placeholder") ? ' placeholder="' & encodeForHTMLAttribute(field.placeholder) & '"' : "")
    & (hasError ? ' aria-invalid="true"' : "")
    & ' data-error-id="' & errorId & '"';

  hasAddon = structKeyExists(field, "icon") || structKeyExists(field, "prefix");
</cfscript>
<cfoutput>
<div class="#structKeyExists(field, 'col') ? field.col : 'col-12'#">

<cfif field.type == "radio" || field.type == "checkbox">
  <fieldset id="#fieldId#" class="forge-group#invalidClass#" aria-describedby="#describedBy#">
    <legend class="form-label fs-6 mb-2">#encodeForHTML(field.label)#</legend>
    <cfloop array="#field.options#" item="option" index="optionIndex">
      <cfset isChecked = field.type == "radio" ? fieldValue == option : listFind(fieldValue, option)>
      <div class="form-check #field.type == 'radio' ? 'form-check-inline' : ''#">
        <input class="form-check-input#invalidClass#" type="#field.type#" name="#field.name#" id="#fieldId#-#optionIndex#"
          value="#encodeForHTMLAttribute(option)#" #isChecked ? "checked" : ""#
          #field.type == "radio" ? constraints : (hasError ? 'aria-invalid="true"' : "")#>
        <label class="form-check-label" for="#fieldId#-#optionIndex#">#encodeForHTML(option)#</label>
      </div>
    </cfloop>
    <div id="#errorId#" class="invalid-feedback forge-group-feedback">#encodeForHTML(errorText)#</div>
    <div id="#hintId#" class="form-text">#encodeForHTML(hintText)#</div>
  </fieldset>

<cfelseif field.type == "switch">
  <div class="form-check form-switch">
    <input class="form-check-input#invalidClass#" type="checkbox" role="switch" name="#field.name#" id="#fieldId#"
      value="yes" #fieldValue == "yes" ? "checked" : ""# aria-describedby="#describedBy#" #constraints#>
    <label class="form-check-label" for="#fieldId#">#encodeForHTML(field.label)#</label>
    <div id="#errorId#" class="invalid-feedback">#encodeForHTML(errorText)#</div>
  </div>
  <div id="#hintId#" class="form-text">#encodeForHTML(hintText)#</div>

<cfelse>
  <label for="#fieldId#" class="form-label">#encodeForHTML(field.label)#</label>

  <cfif hasAddon><div class="input-group has-validation"></cfif>
  <cfif structKeyExists(field, "icon")>
    <span class="input-group-text"><i aria-hidden="true" class="bi bi-#field.icon#"></i></span>
  <cfelseif structKeyExists(field, "prefix")>
    <span class="input-group-text" aria-hidden="true">#encodeForHTML(field.prefix)#</span>
  </cfif>

  <cfif field.type == "select">
    <select class="form-select#invalidClass#" id="#fieldId#" name="#field.name#" aria-describedby="#describedBy#" #constraints#>
      <option value="">Choose&hellip;</option>
      <cfloop array="#field.options#" item="option">
        <option value="#encodeForHTMLAttribute(option)#" #fieldValue == option ? "selected" : ""#>#encodeForHTML(option)#</option>
      </cfloop>
    </select>
  <cfelseif field.type == "textarea">
    <textarea class="form-control#invalidClass#" id="#fieldId#" name="#field.name#" rows="4"
      aria-describedby="#describedBy#" #constraints#>#encodeForHTML(fieldValue)#</textarea>
  <cfelse>
    <input type="#field.type#" class="form-control#invalidClass#" id="#fieldId#" name="#field.name#"
      value="#encodeForHTMLAttribute(fieldValue)#" aria-describedby="#describedBy#" #constraints#>
  </cfif>

  <div id="#errorId#" class="invalid-feedback">#encodeForHTML(errorText)#</div>
  <cfif hasAddon></div></cfif>

  <div class="form-text d-flex justify-content-between gap-3">
    <span id="#hintId#">#encodeForHTML(hintText)#</span>
    <cfif field.type == "textarea" && structKeyExists(field, "maxLength")>
      <span aria-hidden="true" class="text-nowrap" data-char-count="#fieldId#">#len(fieldValue)# / #field.maxLength#</span>
    </cfif>
  </div>
</cfif>

</div>
</cfoutput>
