component extends="forgecf.ForgeCF" {

  function init(required struct services) {
    variables.taskRepository = arguments.services.taskRepository;
    return this;
  }

  function index() {

    var tasks = variables.taskRepository.findAll();

    return renderView(
      title = "Tasks",
      viewPath = "views.tasks.index",
      data = {
        tasks = tasks
      }
    );
  }
  
  function create() {

    return renderView(
      title = "Create Task",
      viewPath = "views.tasks.create"
    );
  }
 
  function show(required numeric id) {
    return renderView(
      title = "View Task",
      viewPath = "views.tasks.show",
      data = {
        id = arguments.id
      }
    );  
  }

  function edit(required numeric id) {
    var task = variables.taskRepository.findById(arguments.id);

    return renderView(
      title = "Edit Task",
      viewPath = "views.tasks.edit",
      data = {
        task = task
      }
    );
  }

  function save(required string title) {
    variables.taskRepository.add(
      title = arguments.title
    );
    
    return {
      redirectTo = "/index.cfm/tasks"
    };
  }

  function delete(required numeric id) {
    variables.taskRepository.delete(arguments.id);

    return {
      redirectTo = "/index.cfm/tasks"
    };
  }

  function update(required numeric id,required string title) {
    variables.taskRepository.update(
      id = arguments.id,
      title = arguments.title
    );

    return {
      redirectTo = "/index.cfm/tasks"
    };
  }

}