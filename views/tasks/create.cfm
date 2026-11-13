<cfoutput>
  <h1>Create Task</h1>

  <form method="post" action="/index.cfm/tasks">
    #csrfField()#

    <div class="mb-3">
      <label for="title" class="form-label" >
        Title
      </label>

      <input type="text" id="title" name="title" class="form-control" >
    </div>

    <button type="submit" class="btn btn-primary">
      Save Task
    </button>

  </form>
</cfoutput>