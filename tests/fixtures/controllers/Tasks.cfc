component {

  function index() {
    return "task list";
  }

  function show(required numeric id) {
    return "task #arguments.id#";
  }

  private function secret() {
    return "hidden";
  }

  function save(required string title) {
    return arguments.title;
  }

}