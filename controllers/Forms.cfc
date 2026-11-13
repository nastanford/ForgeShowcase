component extends="forgecf.Controller"
{

  property name="softwareRequestService" inject="true";
  property name="formValidator" inject="true";

  variables.BASE_PATH = "/index.cfm/forms";

  function index(required req)
  {
    return renderForm(variables.formValidator.blankValues(variables.softwareRequestService.getFields()));
  }

  // CSRF is checked by middleware before this runs.
  function submit(required req)
  {
    var fields = variables.softwareRequestService.getFields();
    var result = variables.formValidator.validate(fields, arguments.req.all());

    if (!result.valid)
    {
      return renderForm(result.values, result.errors, result.errorList);
    }

    var summary = variables.formValidator.summarize(fields, result.values);

    return redirect(variables.BASE_PATH & "/confirmation", {
      softwareRequest = variables.softwareRequestService.submit(result.values, summary)
    });
  }

  function confirmation(required req)
  {
    var submission = arguments.req.flash("softwareRequest", {});

    if (structIsEmpty(submission))
    {
      return redirect(variables.BASE_PATH);
    }

    return view("shared/confirmation", { submission = submission }, "Request Submitted");
  }

  private function renderForm(required struct values, struct errors = {}, array errorList = [])
  {
    return view("forms/index", {
      sections = variables.softwareRequestService.getSections(),
      values = arguments.values,
      errors = arguments.errors,
      errorList = arguments.errorList
    }, "Forms", arrayLen(arguments.errorList) ? 422 : 200);
  }

}
