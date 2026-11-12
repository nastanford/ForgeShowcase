component extends="testbox.system.BaseSpec" {

  function run() {

    describe("View helper", function() {

      it("renders a view inside a layout", function() {

        var content = new forgecf.View().render(
          viewPath = "tests.fixtures.views.helloName",
          data = {
            name = "Nathan"
          }
        );

        var html = new forgecf.Layout().render(
          title = "Test",
          content = content
        );

        expect(html).toInclude("Hello Nathan");
        expect(html).toInclude("<title>Test</title>");

      });

    });

  }

}