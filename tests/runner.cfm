<cfscript>
  param name="url.reporter" default="simple";
  testbox = new testbox.system.TestBox(directory = "tests.specs");
  writeOutput(testbox.run(reporter = url.reporter));
</cfscript>