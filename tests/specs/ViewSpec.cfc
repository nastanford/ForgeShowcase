component extends="testbox.system.BaseSpec" {

  function run() {

    describe("View", function() {

      it("renders a view file", function() {

        var view = new forgecf.View();

        var html = view.render(
          "tests.fixtures.views.hello"
        );

        expect(html).toInclude("Hello World");
      });

      it("passes data into a view", function() {
        var view = new forgecf.View();

        var html = view.render(
          viewPath = "tests.fixtures.views.helloName",
          data = {
            name = "Nathan"
          }
        );

        expect(html).toInclude("Hello Nathan");
      });

    });

  }

}