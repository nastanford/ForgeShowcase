component extends="testbox.system.BaseSpec" {

  function run() {
    describe("Layout", function() {

      it("wraps content in a dark-mode page with the given title", function() {
        var layout = new forgecf.Layout();
        var html = layout.render(title = "Tasks", content = "<h1>Hello</h1>");

        expect(html).toInclude("<title>Tasks</title>");
        expect(html).toInclude("<h1>Hello</h1>");
        expect(html).toInclude('data-bs-theme="dark"');
      });

      it("renders a custom page title", function() {

        var layout = new forgecf.Layout();

        var html = layout.render(
          title = "ForgeShowcase",
          content = ""
        );

        expect(html).toInclude("<title>ForgeTask</title>");
      });

      it("renders empty content", function() {

        var layout = new forgecf.Layout();

        var html = layout.render(
          title = "Test",
          content = ""
        ); 

        expect(html).toInclude("<title>Test</title>");

      });

    });
  }
 
}