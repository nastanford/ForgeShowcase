component extends="testbox.system.BaseSpec" {

  function run() {
    describe("Router", function() {
      it("maps a path to a controller and its default action", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/tasks");

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("index");
      });

      it("sends an empty path to the home controller", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/");

        expect(route.controller).toBe("home");
        expect(route.action).toBe("index");
      });

      it("uses the second part of the path as the action", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/tasks/show");

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("show");
      });

      it("refuses a path with unsafe characters", function() {
        var router = new forgecf.Router();

        expect(function() {
          router.resolve("/../secret");
        }).toThrow("ForgeCF.InvalidRoute");
      });
 
      it("maps /tasks/create to the create action", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/tasks/create");

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("create");
      });

      it("maps /tasks/1 to show with an id", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/tasks/1");

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("show");
        expect(route.params.id).toBe("1");
      });

      it("maps /tasks/1/edit to edit with an id", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/tasks/1/edit");

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("edit");
        expect(route.params.id).toBe("1");
      });
 
      it("maps any numeric resource id to show action", function() {
        var router = new forgecf.Router();
        var route = router.resolve("/users/15");

        expect(route.controller).toBe("users");
        expect(route.action).toBe("show");
        expect(route.params.id).toBe("15");
      });

      it("maps POST /tasks to the save action", function() {
        var router = new forgecf.Router();

        var route = router.resolve(
          path = "/tasks",
          method = "POST"
        );

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("save");
      });

      it("maps POST /tasks/delete/123 to delete action", function() {
        var router = new forgecf.Router();

        var route = router.resolve(
          path = "/tasks/delete/123",
          method = "POST"
        );

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("delete");
        expect(route.params.id).toBe("123");
      });

      it("maps POST /tasks/update/123 to update action", function() {
        var router = new forgecf.Router();

        var route = router.resolve(
          path = "/tasks/update/123",
          method = "POST"
        );

        expect(route.controller).toBe("tasks");
        expect(route.action).toBe("update");
        expect(route.params.id).toBe("123");
      });

    });
  }

}