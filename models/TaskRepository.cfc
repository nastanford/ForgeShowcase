component {

  function init(required string datasource) {
    variables.datasource = arguments.datasource;
    return this;
  }

  function findAll() {
    var tasksList = queryExecute(
      "SELECT id, title, is_done, created_at FROM tasks ORDER BY title, id ASC",
      {},
      { datasource = variables.datasource }
    );
    var tasks = [];

    for (var row in tasksList) {
      arrayAppend(tasks, row);
    }

    return tasks;
  }

  function add(required string title) {
    queryExecute(
      "INSERT INTO tasks (title) VALUES (:title)",
      { title = { value = arguments.title, cfsqltype = "cf_sql_varchar" } },
      { datasource = variables.datasource }
    );
  }

  function delete(required numeric id) {
    queryExecute(
      "DELETE FROM tasks WHERE id = ?",
      [
        {
          value = arguments.id,
          cfsqltype = "cf_sql_integer"
        }
      ],
      {
        datasource = variables.datasource
      }
    );
  }

  function findById(required numeric id) {
    var results = queryExecute(
      "
        SELECT id, title, is_done, created_at
        FROM tasks
        WHERE id = ?
      ",
      [
        {
          value = arguments.id,
          cfsqltype = "cf_sql_integer"
        }
      ],
      {
        datasource = variables.datasource
      }
    );

    var tasks = [];

    for (var row in results) {
      arrayAppend(tasks, row);
    }

    return tasks[1];
  }

  function update(required numeric id, required string title ) {
    queryExecute(
      "
        UPDATE tasks
        SET title = ?
        WHERE id = ?
      ",
      [
        {
          value = arguments.title,
          cfsqltype = "cf_sql_varchar"
        },
        {
          value = arguments.id,
          cfsqltype = "cf_sql_integer"
        }
      ],
      {
        datasource = variables.datasource
      }
    );
  }

}