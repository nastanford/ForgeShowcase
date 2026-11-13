<cfscript>
  taskRepository = new models.TaskRepository(datasource = "forgetask");
  dashboardService = new models.DashboardService();
  inventoryService = new models.InventoryService();
  recordDetailService = new models.RecordDetailService(inventoryService = inventoryService);
  formValidator = new models.FormValidator();
  flashService = new models.FlashService();
  softwareRequestService = new models.SoftwareRequestService();
  onboardingService = new models.OnboardingService();
  kanbanService = new models.KanbanService();
  adminService = new models.AdminService();
  frontController = new forgecf.FrontController(
    controllerPath = "controllers",
    services = {
      taskRepository = taskRepository,
      dashboardService = dashboardService,
      inventoryService = inventoryService,
      recordDetailService = recordDetailService,
      formValidator = formValidator,
      flashService = flashService,
      softwareRequestService = softwareRequestService,
      onboardingService = onboardingService,
      kanbanService = kanbanService,
      adminService = adminService
    }
  );
  
  response = frontController.handle(
    path = cgi.path_info,
    method = cgi.request_method
  );


</cfscript>
 
<cfif structKeyExists(response, "redirectTo")>

  <cflocation
    url="#response.redirectTo#"
    addtoken="false"
  >

<cfelse>

  <cfheader statuscode="#response.status#">
  <cfcontent type="text/html; charset=utf-8" reset="true">
  <cfoutput>#response.body#</cfoutput>

</cfif>
