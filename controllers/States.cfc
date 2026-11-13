component
{

  // A static gallery of UI states; it needs no service.
  function index()
  {
    return new forgecf.Layout().renderView(
      title = "States and Alerts",
      view = "states/index",
      data = {
        sections = [
          { id = "alerts", label = "Alerts" },
          { id = "notifications", label = "Notifications" },
          { id = "loading", label = "Loading" },
          { id = "empty", label = "Empty States" },
          { id = "validation", label = "Validation" },
          { id = "errors", label = "Error Pages" },
          { id = "dialogs", label = "Dialogs" }
        ]
      }
    );
  }

}
