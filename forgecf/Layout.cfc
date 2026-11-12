component {

  function render(
    required string title,
    required string content
    ) {

    variables.title = arguments.title;
    variables.content = arguments.content;

    savecontent variable="html" {
      include "/views/layouts/default.cfm";
    }

    return html;

  }

  function renderView(
    required string title,
    required string view,
    struct data = {}
    ) {

    variables.title = arguments.title;

    for (var key in arguments.data) {
      variables[key] = arguments.data[key];
    }

    savecontent variable="content" {
      include "/views/#arguments.view#.cfm";
    }

    variables.content = content;

    savecontent variable="html" {
      include "/views/layouts/default.cfm";
    }

    return html;

  }

}
