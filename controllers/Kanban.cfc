component extends="forgecf.Controller"
{

  property name="kanbanService" inject="true";

  function index(required req)
  {
    return view("kanban/index", variables.kanbanService.getBoard(), "Kanban Board");
  }

}
