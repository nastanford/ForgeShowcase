component extends="forgecf.Controller"
{

  property name="adminService" inject="true";
  property name="formValidator" inject="true";

  variables.BASE_PATH = "/index.cfm/admin";

  function index(required req)
  {
    var saved = arguments.req.flash("settingsSaved", false);

    return renderPage(
      values = variables.adminService.getSettings(),
      startTab = saved ? "settings" : "users",
      saved = saved
    );
  }

  // CSRF is checked by middleware. The showcase has no sign-in, so no role check happens here;
  // a real app would add an authorization middleware that requires "Change system settings".
  function settings(required req)
  {
    var result = variables.formValidator.validate(variables.adminService.getSettingsFields(), arguments.req.all());

    if (!result.valid)
    {
      return renderPage(result.values, result.errors, result.errorList, "settings");
    }

    variables.adminService.saveSettings(result.values);

    return redirect(variables.BASE_PATH, { settingsSaved = true });
  }

  private function renderPage(
    required struct values,
    struct errors = {},
    array errorList = [],
    string startTab = "users",
    boolean saved = false
  )
  {
    var data = variables.adminService.getOverview();

    structAppend(data, {
      settingsFields = variables.adminService.getSettingsFields(),
      values = arguments.values,
      errors = arguments.errors,
      errorList = arguments.errorList,
      startTab = arguments.startTab,
      saved = arguments.saved
    });

    return view("admin/index", data, "Administration", arrayLen(arguments.errorList) ? 422 : 200);
  }

}
