component
{

  // Every URL the app answers. Paths are relative to /index.cfm.
  function register(required any router)
  {
    arguments.router
      .get("/", "home.index")
      .get("/dashboard", "dashboard.index")
      .get("/datagrid", "datagrid.index")
      .get("/detail", "detail.index")
      .get("/detail/:id", "detail.show", { id = "\d{1,9}" })
      .get("/forms", "forms.index")
      .post("/forms/submit", "forms.submit")
      .get("/forms/confirmation", "forms.confirmation")
      .get("/wizard", "wizard.index")
      .post("/wizard/submit", "wizard.submit")
      .get("/wizard/complete", "wizard.complete")
      .get("/kanban", "kanban.index")
      .get("/admin", "admin.index")
      .post("/admin/settings", "admin.settings")
      .get("/states", "states.index")
      .resources("tasks");
  }

}
