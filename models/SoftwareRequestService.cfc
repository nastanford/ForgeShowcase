component
{

  // Sample request form for the showcase. Replace submit() with a DAO insert for a real app.
  function getSections()
  {
    var tomorrow = dateFormat(dateAdd("d", 1, now()), "yyyy-mm-dd");

    return [
      {
        title = "Requester",
        description = "Who is asking for the software",
        icon = "person-badge",
        fields = [
          { name = "fullName", label = "Full name", type = "text", required = true, icon = "person", autocomplete = "name", maxLength = 100, col = "col-md-6", hint = "your first and last name", message = "Enter your full name." },
          { name = "email", label = "Work email", type = "email", required = true, icon = "envelope", autocomplete = "email", maxLength = 120, col = "col-md-6", hint = "status updates are sent here", message = "Enter a valid email address, like name@example.org." },
          { name = "department", label = "Department", type = "select", required = true, col = "col-md-6", hint = "the department that will own the software", message = "Choose your department.", options = ["Finance", "Human Resources", "Information Technology", "Operations", "Procurement", "Research"] },
          { name = "phone", label = "Phone", type = "tel", required = false, icon = "telephone", autocomplete = "tel", maxLength = 30, col = "col-md-6", hint = "for follow-up questions", message = "Enter a phone number." }
        ]
      },
      {
        title = "Application",
        description = "What you need and how it will be used",
        icon = "grid-1x2",
        fields = [
          { name = "appName", label = "Application name", type = "text", required = true, icon = "app", maxLength = 100, col = "col-md-6", hint = "the product name", message = "Enter the application name." },
          { name = "vendor", label = "Vendor", type = "text", required = true, icon = "building", maxLength = 100, col = "col-md-6", hint = "the company that sells it", message = "Enter the vendor name." },
          { name = "users", label = "Expected users", type = "number", required = true, icon = "people", min = 1, max = 100000, col = "col-md-4", hint = "between 1 and 100,000", message = "Enter a number of users between 1 and 100,000." },
          { name = "cost", label = "Annual cost (USD)", type = "number", required = false, prefix = "$", min = 0, max = 10000000, col = "col-md-4", hint = "your best estimate", message = "Enter a cost between $0 and $10,000,000." },
          { name = "neededBy", label = "Needed by", type = "date", required = true, min = tomorrow, future = true, col = "col-md-4", hint = "a date after today", message = "Choose a date after today." },
          { name = "classification", label = "Data classification", type = "radio", required = true, hint = "the most sensitive data the application will hold", message = "Choose a data classification.", options = ["Public", "Internal", "Confidential", "Restricted"] },
          { name = "features", label = "Required features", type = "checkbox", required = false, hint = "choose all that apply", message = "Choose from the listed features.", options = ["Single sign-on", "Mobile app", "API access", "Offline use", "Data export"] }
        ]
      },
      {
        title = "Justification",
        description = "Why the organization needs it",
        icon = "chat-left-text",
        fields = [
          { name = "justification", label = "Business justification", type = "textarea", required = true, minLength = 20, maxLength = 1000, hint = "describe the business need in at least 20 characters", message = "Describe the business need in at least 20 characters." },
          { name = "confirm", label = "I confirm this request follows the acceptable use policy", type = "switch", required = true, hint = "required to submit", message = "Confirm the acceptable use policy to submit the request." }
        ]
      }
    ];
  }

  function getFields()
  {
    var fields = [];

    for (var section in getSections())
    {
      arrayAppend(fields, section.fields, true);
    }

    return fields;
  }

  // Records the request and returns what the confirmation page shows.
  function submit(required struct values, required array summary)
  {
    return {
      heading = "Request submitted",
      message = arguments.values.appName & " is in the intake queue. We sent a confirmation to " & arguments.values.email & ".",
      reference = "REQ-" & dateFormat(now(), "yyyymmdd") & "-" & randRange(100, 999),
      submittedAt = now(),
      summary = arguments.summary,
      againUrl = "/index.cfm/forms",
      againLabel = "Submit another request"
    };
  }

}
