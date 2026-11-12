component extends="testbox.system.BaseSpec" {

  function run() {
    describe("ForgeCF", function() {
      it("reports its version", function() {
        var forge = new forgecf.ForgeCF();
        expect(forge.getVersion()).toBe("0.1.0");
      });

      it("renders a view inside a layout", function() {

        var forge = new forgecf.ForgeCF();

        var html = forge.renderView(
          title = "Test",
          viewPath = "tests.fixtures.views.helloName",
          data = {
            name = "Nathan"
          }
        );

        expect(html).toInclude("Hello Nathan");
        expect(html).toInclude("<title>Test</title>");
      });

    });
  }

}