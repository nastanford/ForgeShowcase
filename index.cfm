<cfscript>
  taskRepository = new models.TaskRepository(datasource = "forgetask");
  dashboardService = new models.DashboardService();
  inventoryService = new models.InventoryService();
  frontController = new forgecf.FrontController(
    controllerPath = "controllers",
    services = {
      taskRepository = taskRepository,
      dashboardService = dashboardService,
      inventoryService = inventoryService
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
