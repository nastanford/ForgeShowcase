component
{

  function init(required struct services)
  {
    variables.dashboardService = arguments.services.dashboardService;
    return this;
  }

  function index()
  {
    return new forgecf.Layout().renderView(
      title = "Executive Dashboard",
      view = "dashboard/index",
      data = variables.dashboardService.getSummary()
    );
  }

}
