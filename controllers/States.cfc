component extends="forgecf.Controller"
{

  // A static gallery of UI states; it needs no service.
  function index(required req)
  {
    return view("states/index", {
      sections = [
        { id = "alerts", label = "Alerts" },
        { id = "notifications", label = "Notifications" },
        { id = "loading", label = "Loading" },
        { id = "empty", label = "Empty States" },
        { id = "validation", label = "Validation" },
        { id = "errors", label = "Error Pages" },
        { id = "dialogs", label = "Dialogs" }
      ]
    }, "States and Alerts");
  }

}
