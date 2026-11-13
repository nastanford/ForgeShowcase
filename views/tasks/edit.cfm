<cfoutput>
  <h1>Edit Task</h1>

  <form
    method="post"
    action="/index.cfm/tasks/#task.id#"
  >
    #csrfField()#
    <input type="hidden" name="_method" value="PUT">
    <div class="mb-3">
      <label
        for="title"
        class="form-label"
      >
        Title
      </label>

      <input
        type="text"
        id="title"
        name="title"
        value="#encodeForHTMLAttribute(task.title)#"
        class="form-control"
      >
    </div>

    <button
      type="submit"
      class="btn btn-primary"
    >
      Save Changes
    </button>
  </form>
</cfoutput>