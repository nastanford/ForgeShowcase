component extends="testbox.system.BaseSpec" {

  function run() {
    describe("FrontController", function() {

      it("returns a 404 response when the controller does not exist", function() {
        var frontController = new forgecf.FrontController(controllerPath = "tests.fixtures.controllers");
        var response = frontController.handle("nothere/index");

        expect(response.status).toBe(404);
        });

      it("returns a 404 response when the path is not valid", function() {
        var frontController = new forgecf.FrontController(controllerPath = "tests.fixtures.controllers");
        var response = frontController.handle("../secret");

        expect(response.status).toBe(404);
        });

      it("returns a 200 response with the action output when the route is valid", function() {
        var frontController = new forgecf.FrontController(controllerPath = "tests.fixtures.controllers");
        var response = frontController.handle("tasks/index");

        expect(response.status).toBe(200);
        expect(response.body).toBe("task list");
        });

      it("returns a not-found page as the body of a 404 response", function() {
        var frontController = new forgecf.FrontController(controllerPath = "tests.fixtures.controllers");
        var response = frontController.handle("nothere/index");

        expect(response.body).toInclude("Page not found");
        expect(response.body).notToInclude("nothere");
        });

      it("passes shared services to the controller it runs", function() {
        var frontController = new forgecf.FrontController(
          controllerPath = "tests.fixtures.controllers",
          services = { greeting = "hello from services" }
        );
        var response = frontController.handle("greeter/hello");

        expect(response.status).toBe(200);
        expect(response.body).toBe("hello from services");
      });

      it("routes a delete request to the tasks controller", function() {
        var deletedId = 0;

        var taskRepository = {
          delete: function(id) {
            deletedId = arguments.id;
          }
        };

        var frontController = new forgecf.FrontController(
          controllerPath = "controllers",
          services = {
            taskRepository = taskRepository
          }
        );

        var response = frontController.handle(
          path = "/tasks/delete/123",
          method = "POST"
        );

        expect(deletedId).toBe("123");
      });
    
      it("routes an update request to the tasks controller", function() {
        var updatedId = 0;
        var updatedTitle = "";

        var taskRepository = {
          update: function(id, title) {
            updatedId = id;
            updatedTitle = title;
          }
        };

        var frontController = new forgecf.FrontController(
          controllerPath = "controllers",
          services = {
            taskRepository = taskRepository
          }
        );

        form.title = "Updated Title";

        var response = frontController.handle(
          path = "/tasks/update/123",
          method = "POST"
        );

        expect(updatedId).toBe("123");
        expect(updatedTitle).toBe("Updated Title");
        expect(response.redirectTo).toBe("/index.cfm/tasks");
      });


    });
  }

} 