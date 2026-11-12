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

}
