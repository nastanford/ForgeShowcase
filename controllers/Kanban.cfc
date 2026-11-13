component
{

  function init(required struct services)
  {
    variables.kanbanService = arguments.services.kanbanService;
    return this;
  }

  function index()
  {
    return new forgecf.Layout().renderView(
      title = "Kanban Board",
      view = "kanban/index",
      data = variables.kanbanService.getBoard()
    );
  }

}
