component extends="forgecf.Controller"
{

  property name="taskRepository" inject="true";

  variables.BASE_PATH = "/index.cfm/tasks";

  function index(required req)
  {
    return view("tasks/index", { tasks = variables.taskRepository.findAll() }, "Tasks");
  }

  function create(required req)
  {
    return view("tasks/create", {}, "Create Task");
  }

  function store(required req)
  {
    variables.taskRepository.add(title = arguments.req.input("title"));

    return redirect(variables.BASE_PATH);
  }

  function show(required req)
  {
    return view("tasks/show", { id = arguments.req.get("id") }, "View Task");
  }

  function edit(required req)
  {
    return view("tasks/edit", { task = variables.taskRepository.findById(arguments.req.get("id")) }, "Edit Task");
  }

  function update(required req)
  {
    variables.taskRepository.update(id = arguments.req.get("id"), title = arguments.req.input("title"));

    return redirect(variables.BASE_PATH);
  }

  function destroy(required req)
  {
    variables.taskRepository.delete(arguments.req.get("id"));

    return redirect(variables.BASE_PATH);
  }

}
