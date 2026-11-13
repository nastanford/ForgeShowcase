component
{

  variables.CSRF_KEY = "admin-settings";
  variables.BASE_PATH = "/index.cfm/admin";

  function init(required struct services)
  {
    variables.adminService = arguments.services.adminService;
    variables.validator = arguments.services.formValidator;
    variables.flash = arguments.services.flashService;
    return this;
  }

  function index()
  {
    var saved = variables.flash.pop("settingsSaved", false);

    return renderPage(
      values = variables.adminService.getSettings(),
      startTab = saved ? "settings" : "users",
      saved = saved
    );
  }

  // The showcase has no sign-in, so no role check happens here. A real app must confirm
  // the current user holds "Change system settings" before saving.
  function settings()
  {
    if (cgi.request_method != "POST")
    {
      return { redirectTo = variables.BASE_PATH };
    }

    if (!structKeyExists(arguments, "csrfToken") || !csrfVerifyToken(arguments.csrfToken, variables.CSRF_KEY))
    {
      return renderPage(
        values = variables.adminService.getSettings(),
        errorList = [{ name = "", label = "", message = "Your session expired. Please save your changes again." }],
        startTab = "settings"
      );
    }

    var result = variables.validator.validate(variables.adminService.getSettingsFields(), arguments);

    if (!result.valid)
    {
      return renderPage(result.values, result.errors, result.errorList, "settings");
    }

    variables.adminService.saveSettings(result.values);
    variables.flash.set("settingsSaved", true);

    return { redirectTo = variables.BASE_PATH };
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
      saved = arguments.saved,
      csrfToken = csrfGenerateToken(variables.CSRF_KEY)
    });

    return new forgecf.Layout().renderView(title = "Administration", view = "admin/index", data = data);
  }

}
