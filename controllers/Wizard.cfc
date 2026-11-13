component extends="forgecf.Controller"
{

  property name="onboardingService" inject="true";
  property name="formValidator" inject="true";

  variables.BASE_PATH = "/index.cfm/wizard";

  function index(required req)
  {
    return renderWizard(variables.formValidator.blankValues(variables.onboardingService.getFields()));
  }

  // CSRF is checked by middleware before this runs.
  function submit(required req)
  {
    var fields = variables.onboardingService.getFields();
    var result = variables.formValidator.validate(fields, arguments.req.all());

    if (!result.valid)
    {
      return renderWizard(result.values, result.errors, result.errorList);
    }

    var summary = variables.formValidator.summarize(fields, result.values);

    return redirect(variables.BASE_PATH & "/complete", {
      onboarding = variables.onboardingService.submit(result.values, summary)
    });
  }

  function complete(required req)
  {
    var submission = arguments.req.flash("onboarding", {});

    if (structIsEmpty(submission))
    {
      return redirect(variables.BASE_PATH);
    }

    return view("shared/confirmation", { submission = submission }, "Application Onboarded");
  }

  private function renderWizard(required struct values, struct errors = {}, array errorList = [])
  {
    return view("wizard/index", {
      steps = variables.onboardingService.getSteps(),
      startStep = variables.onboardingService.firstErrorStep(arguments.errors),
      values = arguments.values,
      errors = arguments.errors,
      errorList = arguments.errorList
    }, "Wizard", arrayLen(arguments.errorList) ? 422 : 200);
  }

}
