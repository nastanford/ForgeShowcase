component
{

  // Every shared service, built once at application start. Controllers ask for them by name:
  //   property name="inventoryService" inject="true";
  function register(required any container)
  {
    arguments.container
      .singleton("taskRepository", function (c)
      {
        return new models.TaskRepository(datasource = "forgetask");
      })
      .singleton("formValidator", function (c)
      {
        return new models.FormValidator();
      })
      .singleton("dashboardService", function (c)
      {
        return new models.DashboardService();
      })
      .singleton("inventoryService", function (c)
      {
        return new models.InventoryService();
      })
      .singleton("recordDetailService", function (c)
      {
        return new models.RecordDetailService(inventoryService = c.get("inventoryService"));
      })
      .singleton("softwareRequestService", function (c)
      {
        return new models.SoftwareRequestService();
      })
      .singleton("onboardingService", function (c)
      {
        return new models.OnboardingService();
      })
      .singleton("kanbanService", function (c)
      {
        return new models.KanbanService();
      })
      .singleton("adminService", function (c)
      {
        return new models.AdminService();
      });
  }

}
