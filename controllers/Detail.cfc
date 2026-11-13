component
{

  // The showcase card links to /detail, so open this record first.
  variables.FEATURED_ID = 1;

  function init(required struct services)
  {
    variables.recordDetailService = arguments.services.recordDetailService;
    return this;
  }

  function index()
  {
    return { redirectTo = "/index.cfm/detail/" & variables.FEATURED_ID };
  }

  function show(required numeric id)
  {
    var detail = variables.recordDetailService.getDetail(arguments.id);

    if (structIsEmpty(detail))
    {
      throw(type = "ForgeCF.NotFound", message = "The requested record was not found.");
    }

    return new forgecf.Layout().renderView(
      title = detail.record.name & " | Record Detail",
      view = "detail/show",
      data = detail
    );
  }

}
