<cfoutput>
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h1 class="mb-0">Tasks</h1>

    <a
      href="/index.cfm/tasks/create"
      class="btn btn-primary"
    >
      Add Task
    </a>
  </div>

  <ul class="list-group">
    <cfloop array="#tasks#" item="task">
      <li class="list-group-item d-flex justify-content-between align-items-center">
        <span>#encodeForHTML(task.title)#</span>
          <div class="d-flex align-items-center gap-2">

            <a
              href="/index.cfm/tasks/#task.id#/edit"
              class="btn btn-sm btn-secondary"
            >
              Edit
            </a>

            <form
              method="post"
              action="/index.cfm/tasks/#task.id#"
              class="mb-0"
            >
              #csrfField()#
              <input type="hidden" name="_method" value="DELETE">
              <button
                type="submit"
                class="btn btn-sm btn-danger"
              >
                Delete
              </button>
            </form>

          </div>
      </li>
    </cfloop>
  </ul>
</cfoutput>