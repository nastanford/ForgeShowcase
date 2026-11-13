component extends="forgecf.Controller"
{

  property name="dashboardService" inject="true";

  function index(required req)
  {
    return view("dashboard/index", variables.dashboardService.getSummary(), "Executive Dashboard");
  }

}
