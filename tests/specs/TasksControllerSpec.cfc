component extends="testbox.system.BaseSpec" {

  function run() {
    describe("Tasks controller", function() {

      it("shows a heading on the index page", function() {
        var fakeRepository = {
          findAll: function() {
            return [];
          }
        };
        var controller = new controllers.Tasks(services = { taskRepository = fakeRepository });
        var output = controller.index();

        expect(output).toInclude("Tasks");
      });
   
      it("lists the titles of the tasks from the repository", function() {
        var fakeRepository = {
          findAll: function() {
            return [
              { id: 1, title: "Buy milk", is_done: 0 },
              { id: 2, title: "Walk the dog", is_done: 0 }
            ];
          }
        };
        var controller = new controllers.Tasks(services = { taskRepository = fakeRepository });
        var output = controller.index();

        expect(output).toInclude("Buy milk");
        expect(output).toInclude("Walk the dog");
      });

      it("shows a title containing HTML as plain text", function() {
        var fakeRepository = {
          findAll: function() {
            return [
              { id: 1, title: "<b>bold</b>", is_done: 0 }
            ];
          }
        };
        var controller = new controllers.Tasks(services = { taskRepository = fakeRepository });
        var output = controller.index();

        expect(output).toInclude("&lt;b&gt;bold");
        expect(output).notToInclude("<b>bold</b>");
      });

      it("shows a form on the create page", function() {
        var fakeRepository = {
          findAll: function() {
            return [];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var output = controller.create();

        expect(output).toInclude("<form");
        expect(output).toInclude("name=""title""");
        expect(output).toInclude("Save Task");
      });

      it("saves a task and returns a response", function() {
        var savedTitle = "";

        var fakeRepository = {
          add: function(title) {
            savedTitle = arguments.title;
          },
          findAll: function() {
            return [];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var output = controller.save(
          title = "Write ForgeCF"
        );
        
        expect(savedTitle).toBe("Write ForgeCF");
        expect(output.redirectTo).toBe("/index.cfm/tasks");
      });

      it("deletes a task and redirects", function() {
        var deletedId = 0;

        var fakeRepository = {
          delete: function(id) {
            deletedId = arguments.id;
          },
          findAll: function() {
            return [];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var response = controller.delete(id = 123);

        expect(deletedId).toBe(123);
        expect(response.redirectTo).toBe("/index.cfm/tasks");
      });

      it("shows a delete form for each task", function() {
        var fakeRepository = {
          findAll: function() {
            return [
              { id: 1, title: "Delete Me", is_done: 0 }
            ];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var output = controller.index();

        expect(output).toInclude("/index.cfm/tasks/delete/1");
        expect(output).toInclude("Delete");
      });
 
      it("loads a task for editing", function() {
        var fakeRepository = {
          findById: function(id) {
            return {
              id = arguments.id,
              title = "OriginalTitle",
              is_done = 0
            };
          },
          findAll: function() {
            return [];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var output = controller.edit(id = 123);

        expect(output).toInclude("OriginalTitle");
      });

      it("shows an edit form populated with the task title", function() {
        var fakeRepository = {
          findById: function(id) {
            return {
              id = arguments.id,
              title = "OriginalTitle",
              is_done = 0
            };
          },
          findAll: function() {
            return [];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var output = controller.edit(id = 123);

        expect(output).toInclude("<form");
        expect(output).toInclude("OriginalTitle");
      });

      it("updates a task and redirects", function() {
        var updatedId = 0;
        var updatedTitle = "";

        var fakeRepository = {
          update: function(id, title) {
            updatedId = arguments.id;
            updatedTitle = arguments.title;
          },
          findAll: function() {
            return [];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var response = controller.update(
          id = 123,
          title = "Updated Title"
        );

        expect(updatedId).toBe(123);
        expect(updatedTitle).toBe("Updated Title");
        expect(response.redirectTo).toBe("/index.cfm/tasks");
      });

      it("shows an edit link for each task", function() {
        var fakeRepository = {
          findAll: function() {
            return [
              { id = 1, title = "Task A", is_done = 0 }
            ];
          }
        };

        var controller = new controllers.Tasks(
          services = { taskRepository = fakeRepository }
        );

        var output = controller.index();

        expect(output).toInclude("/index.cfm/tasks/1/edit");
        expect(output).toInclude("Edit");
      });



    });
  }

} 