component extends="testbox.system.BaseSpec" {

  function run() {
 
    describe("Home controller", function() {

      it("shows the framework heading", function() {

        var controller = new controllers.Home();

        var html = controller.index();

        expect(html).toInclude("ForgeCF");

      });

      it("shows the application running message", function() {

        var controller = new controllers.Home();

        var html = controller.index();

        expect(html).toInclude("Your application is running.");

      });

    });

  }

}