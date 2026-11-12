component extends="testbox.system.BaseSpec" {

  function run() {
    describe("Dispatcher", function() {
        
      it("runs the action on the matching controller", function() {
        var dispatcher = new forgecf.Dispatcher(controllerPath = "tests.fixtures.controllers");
        var result = dispatcher.dispatch({ controller: "tasks", action: "index" });

        expect(result).toBe("task list");
        });

      it("throws a not-found error when the controller does not exist", function() {
        var dispatcher = new forgecf.Dispatcher(controllerPath = "tests.fixtures.controllers");

        expect(function() {
          dispatcher.dispatch({ controller: "nothere", action: "index" });
        }).toThrow("ForgeCF.NotFound");
        });

      it("throws a not-found error when the action does not exist", function() {
        var dispatcher = new forgecf.Dispatcher(controllerPath = "tests.fixtures.controllers");
            expect(function() {
            dispatcher.dispatch({ controller: "tasks", action: "nothere" });
            }).toThrow("ForgeCF.NotFound");
          });

      it("refuses to run a private action", function() {
        var dispatcher = new forgecf.Dispatcher(controllerPath = "tests.fixtures.controllers");

        expect(function() {
          dispatcher.dispatch({ controller: "tasks", action: "secret" });
        }).toThrow("ForgeCF.NotFound");
        });

      it("hands shared services to the controller it creates", function() {
        var dispatcher = new forgecf.Dispatcher(
          controllerPath = "tests.fixtures.controllers",
          services = { greeting = "hello from services" }
        );
        var result = dispatcher.dispatch({ controller: "greeter", action: "hello" });

        expect(result).toBe("hello from services");
      });

      it("refuses to run init as an action", function() {
        var dispatcher = new forgecf.Dispatcher(
          controllerPath = "tests.fixtures.controllers",
          services = { greeting = "hello from services" }
        );

        expect(function() {
          dispatcher.dispatch({ controller: "greeter", action: "init" });
        }).toThrow("ForgeCF.NotFound");
      });

      it("passes route parameters to the action", function() {
        var dispatcher = new forgecf.Dispatcher(
          controllerPath = "tests.fixtures.controllers"
        );

        var result = dispatcher.dispatch({
          controller = "tasks",
          action = "show",
          params = { id = 123 }
        });

        expect(result).toBe("task 123");
      });

      it("passes supplied data to the action", function() {
        var dispatcher = new forgecf.Dispatcher(
          controllerPath = "tests.fixtures.controllers"
        );

        var result = dispatcher.dispatch(
          route = {
            controller = "tasks",
            action = "save"
          },
          data = {
            title = "Write ForgeCF"
          }
        );

        expect(result).toBe("Write ForgeCF");
      });


    });

  }

}
