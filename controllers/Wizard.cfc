component
{

  variables.CSRF_KEY = "wizard";
  variables.BASE_PATH = "/index.cfm/wizard";

  function init(required struct services)
  {
    variables.onboardingService = arguments.services.onboardingService;
    variables.validator = arguments.services.formValidator;
    variables.flash = arguments.services.flashService;
    return this;
  }

  function index()
  {
    return renderWizard(variables.validator.blankValues(variables.onboardingService.getFields()));
  }

  // The router forwards form fields as arguments.
  function submit()
  {
    if (cgi.request_method != "POST")
    {
      return { redirectTo = variables.BASE_PATH };
    }

    var fields = variables.onboardingService.getFields();

    if (!structKeyExists(arguments, "csrfToken") || !csrfVerifyToken(arguments.csrfToken, variables.CSRF_KEY))
    {
      return renderWizard(
        values = variables.validator.blankValues(fields),
        errorList = [{ name = "", label = "", message = "Your session expired. Please start again." }]
      );
    }

    var result = variables.validator.validate(fields, arguments);

    if (!result.valid)
    {
      return renderWizard(result.values, result.errors, result.errorList);
    }

    var summary = variables.validator.summarize(fields, result.values);

    variables.flash.set("onboarding", variables.onboardingService.submit(result.values, summary));

    return { redirectTo = variables.BASE_PATH & "/complete" };
  }

  function complete()
  {
    var submission = variables.flash.pop("onboarding", {});

    if (structIsEmpty(submission))
    {
      return { redirectTo = variables.BASE_PATH };
    }

    return new forgecf.Layout().renderView(
      title = "Application Onboarded",
      view = "shared/confirmation",
      data = { submission = submission }
    );
  }

  private function renderWizard(required struct values, struct errors = {}, array errorList = [])
  {
    return new forgecf.Layout().renderView(
      title = "Wizard",
      view = "wizard/index",
      data = {
        steps = variables.onboardingService.getSteps(),
        startStep = variables.onboardingService.firstErrorStep(arguments.errors),
        values = arguments.values,
        errors = arguments.errors,
        errorList = arguments.errorList,
        csrfToken = csrfGenerateToken(variables.CSRF_KEY)
      }
    );
  }

}
