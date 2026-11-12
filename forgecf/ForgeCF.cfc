component {

  function getVersion() {
    return "0.1.0";
  }

  function renderView(
    required string title,
    required string viewPath,
    struct data = {}
  ) {

    var content = new forgecf.View().render(
      viewPath = arguments.viewPath,
      data = arguments.data
    );

    return new forgecf.Layout().render(
      title = arguments.title,
      content = content
    );

  }

}