component extends="testbox.system.BaseSpec" {

  function run() {
    describe("TaskRepository", function() {

      beforeEach(function() {
        queryExecute("DELETE FROM tasks", {}, { datasource = "forgetask_test" });
      });

      it("returns an empty array when there are no tasks", function() {
        var repository = new models.TaskRepository(datasource = "forgetask_test");
        var tasks = repository.findAll();

        expect(tasks).toBeArray();
        expect(arrayLen(tasks)).toBe(0);
      });

      it("adds a task that findAll then returns", function() {
        var repository = new models.TaskRepository(datasource = "forgetask_test");

        repository.add(title = "Write the first test");
        var tasks = repository.findAll();

        expect(arrayLen(tasks)).toBe(1);
        expect(tasks[1].title).toBe("Write the first test");
        expect(tasks[1].is_done).toBe(0);
      });

      it("stores a title with quotes and SQL characters exactly as typed", function() {
        var repository = new models.TaskRepository(datasource = "forgetask_test");
        var awkwardTitle = "It's ""quoted""; DROP TABLE tasks; --";

        repository.add(title = awkwardTitle);
        var tasks = repository.findAll();

        expect(arrayLen(tasks)).toBe(1);
        expect(tasks[1].title).toBe(awkwardTitle);
      });


      it("deletes a task", function() {
        var repository = new models.TaskRepository(datasource = "forgetask_test");

        repository.add(title = "Delete Me");

        var tasks = repository.findAll();
        var taskId = tasks[1].id;

        repository.delete(taskId);

        var results = repository.findAll();

        expect(arrayLen(results)).toBe(0);
      });

      it("finds a task by id", function() {
        var repository = new models.TaskRepository(datasource = "forgetask_test");

        repository.add(title = "Find Me");

        var taskId = repository.findAll()[1].id;
        var task = repository.findById(taskId);

        expect(task.id).toBe(taskId);
        expect(task.title).toBe("Find Me");
      });

      it("updates a task title", function() {
        var repository = new models.TaskRepository(datasource = "forgetask_test");

        repository.add(title = "Old Title");

        var taskId = repository.findAll()[1].id;

        repository.update(
          id = taskId,
          title = "New Title"
        );

        var task = repository.findById(taskId);

        expect(task.title).toBe("New Title");
      });

    });
  }

}