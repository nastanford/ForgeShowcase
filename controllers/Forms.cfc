component
{

  variables.CSRF_KEY = "forms";
  variables.BASE_PATH = "/index.cfm/forms";

  function init(required struct services)
  {
    variables.requestService = arguments.services.softwareRequestService;
    variables.validator = arguments.services.formValidator;
    variables.flash = arguments.services.flashService;
    return this;
  }

  function index()
  {
    return renderForm(variables.validator.blankValues(variables.requestService.getFields()));
  }

  // The router forwards form fields as arguments.
  function submit()
  {
    if (cgi.request_method != "POST")
    {
      return { redirectTo = variables.BASE_PATH };
    }

    if (!structKeyExists(arguments, "csrfToken") || !csrfVerifyToken(arguments.csrfToken, variables.CSRF_KEY))
    {
      return renderForm(
        values = variables.validator.blankValues(variables.requestService.getFields()),
        errorList = [{ name = "", label = "", message = "Your session expired. Please fill in the form again." }]
      );
    }

    var result = variables.validator.validate(variables.requestService.getFields(), arguments);

    if (!result.valid)
    {
      return renderForm(result.values, result.errors, result.errorList);
    }

    var fields = variables.requestService.getFields();
    var summary = variables.validator.summarize(fields, result.values);

    variables.flash.set("softwareRequest", variables.requestService.submit(result.values, summary));

    return { redirectTo = variables.BASE_PATH & "/confirmation" };
  }

  function confirmation()
  {
    var submission = variables.flash.pop("softwareRequest", {});

    if (structIsEmpty(submission))
    {
      return { redirectTo = variables.BASE_PATH };
    }

    return new forgecf.Layout().renderView(
      title = "Request Submitted",
      view = "shared/confirmation",
      data = { submission = submission }
    );
  }

  private function renderForm(required struct values, struct errors = {}, array errorList = [])
  {
    return new forgecf.Layout().renderView(
      title = "Forms",
      view = "forms/index",
      data = {
        sections = variables.requestService.getSections(),
        values = arguments.values,
        errors = arguments.errors,
        errorList = arguments.errorList,
        csrfToken = csrfGenerateToken(variables.CSRF_KEY)
      }
    );
  }

}
