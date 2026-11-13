component
{

  // Sample onboarding workflow for the showcase. Replace submit() with a DAO insert for a real app.
  function getSteps()
  {
    return [
      {
        title = "Basics",
        description = "Name the application and say what it does.",
        icon = "app-indicator",
        fields = [
          { name = "appName", label = "Application name", type = "text", required = true, icon = "app", maxLength = 100, col = "col-md-6", hint = "the product name", message = "Enter the application name." },
          { name = "vendor", label = "Vendor", type = "text", required = true, icon = "building", maxLength = 100, col = "col-md-6", hint = "the company that provides it", message = "Enter the vendor name." },
          { name = "category", label = "Business area", type = "select", required = true, col = "col-md-6", hint = "the main business area it supports", message = "Choose a business area.", options = ["Finance", "Human Resources", "Information Security", "Operations", "Procurement", "Records Management"] },
          { name = "purpose", label = "Purpose", type = "textarea", required = true, minLength = 20, maxLength = 500, hint = "what the application does, in at least 20 characters", message = "Describe the purpose in at least 20 characters." }
        ]
      },
      {
        title = "Ownership",
        description = "Name the people accountable for the application.",
        icon = "people",
        fields = [
          { name = "owner", label = "Business owner", type = "text", required = true, icon = "person", autocomplete = "name", maxLength = 100, col = "col-md-6", hint = "the person accountable for the application", message = "Enter the business owner." },
          { name = "ownerEmail", label = "Owner email", type = "email", required = true, icon = "envelope", autocomplete = "email", maxLength = 120, col = "col-md-6", hint = "where approval requests are sent", message = "Enter a valid email address, like name@example.org." },
          { name = "department", label = "Department", type = "select", required = true, col = "col-md-6", hint = "the department that pays for it", message = "Choose a department.", options = ["Finance", "Human Resources", "Information Technology", "Operations", "Procurement", "Research"] },
          { name = "technicalLead", label = "Technical lead", type = "text", required = false, icon = "person-gear", maxLength = 100, col = "col-md-6", hint = "the person who supports it day to day", message = "Enter the technical lead." }
        ]
      },
      {
        title = "Security",
        description = "Describe the data and how people sign in.",
        icon = "shield-lock",
        fields = [
          { name = "classification", label = "Data classification", type = "radio", required = true, hint = "the most sensitive data it holds", message = "Choose a data classification.", options = ["Public", "Internal", "Confidential", "Restricted"] },
          { name = "authentication", label = "Sign-in method", type = "select", required = true, col = "col-md-6", hint = "how users authenticate", message = "Choose a sign-in method.", options = ["Single sign-on (SAML)", "Single sign-on (OIDC)", "Agency directory (LDAP)", "Local accounts"] },
          { name = "storesPii", label = "Stores personal information (PII)", type = "radio", required = true, hint = "names, SSNs, addresses, or similar", message = "Say whether it stores personal information.", options = ["Yes", "No"] },
          { name = "accessibility", label = "Accessibility conformance report", type = "radio", required = true, hint = "the vendor's VPAT status", message = "Choose the VPAT status.", options = ["Provided", "Requested", "Not available"] }
        ]
      },
      {
        title = "Review",
        description = "Check your answers, then submit.",
        icon = "clipboard-check",
        review = true,
        fields = [
          { name = "confirm", label = "I confirm this information is accurate", type = "switch", required = true, hint = "required to submit", message = "Confirm the information is accurate to submit." }
        ]
      }
    ];
  }

  function getFields()
  {
    var fields = [];

    for (var step in getSteps())
    {
      arrayAppend(fields, step.fields, true);
    }

    return fields;
  }

  // The first step with an error, so the wizard reopens where the user needs to fix something.
  numeric function firstErrorStep(required struct errors)
  {
    var steps = getSteps();

    for (var i = 1; i <= arrayLen(steps); i++)
    {
      for (var field in steps[i].fields)
      {
        if (structKeyExists(arguments.errors, field.name))
        {
          return i;
        }
      }
    }

    return 1;
  }

  function submit(required struct values, required array summary)
  {
    return {
      heading = "Application onboarded",
      message = arguments.values.appName & " was added to the inventory. " & arguments.values.owner
        & " will receive the security review request at " & arguments.values.ownerEmail & ".",
      reference = "ONB-" & dateFormat(now(), "yyyymmdd") & "-" & randRange(100, 999),
      submittedAt = now(),
      summary = arguments.summary,
      againUrl = "/index.cfm/wizard",
      againLabel = "Onboard another application"
    };
  }

}
