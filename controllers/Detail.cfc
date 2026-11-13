component extends="forgecf.Controller"
{

  property name="recordDetailService" inject="true";

  // The showcase card links to /detail, so open this record first.
  variables.FEATURED_ID = 1;

  function index(required req)
  {
    return redirect("/index.cfm/detail/" & variables.FEATURED_ID);
  }

  function show(required req)
  {
    var detail = variables.recordDetailService.getDetail(arguments.req.get("id"));

    if (structIsEmpty(detail))
    {
      notFound("The requested record was not found.");
    }

    return view("detail/show", detail, detail.record.name & " | Record Detail");
  }

}
