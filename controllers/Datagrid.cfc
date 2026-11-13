component
{

  variables.BASE_PATH = "/index.cfm/datagrid";
  variables.DEFAULTS = { q = "", status = "", sort = "name", dir = "asc", page = 1 };

  function init(required struct services)
  {
    variables.inventoryService = arguments.services.inventoryService;
    return this;
  }

  function index()
  {
    var grid = variables.inventoryService.search(argumentCollection = getCriteria());

    return new forgecf.Layout().renderView(
      title = "Data Grid",
      view = "datagrid/index",
      data = {
        grid = grid,
        link = buildLinker(grid),
        vendors = variables.inventoryService.getTopVendors()
      }
    );
  }

  // The router only forwards form data, so grid state (kept in the URL) is read here.
  // The service validates and clamps every value; this only guards the numeric page.
  private struct function getCriteria()
  {
    param name="url.q" default="";
    param name="url.status" default="";
    param name="url.sort" default="name";
    param name="url.dir" default="asc";
    param name="url.page" default="1";

    return {
      q = url.q,
      status = url.status,
      sort = url.sort,
      dir = url.dir,
      page = reFind("^\d{1,6}$", url.page) ? int(url.page) : 1
    };
  }

  // Returns a function that builds a grid URL from the current state plus overrides,
  // leaving out default values so links stay short and shareable.
  private function buildLinker(required struct grid)
  {
    var current = {
      q = arguments.grid.q,
      status = arguments.grid.status,
      sort = arguments.grid.sort,
      dir = arguments.grid.dir,
      page = arguments.grid.page
    };
    var defaults = variables.DEFAULTS;
    var basePath = variables.BASE_PATH;

    return function (struct overrides = {})
    {
      var params = duplicate(current);
      var pairs = [];

      structAppend(params, overrides, true);

      for (var key in ["q", "status", "sort", "dir", "page"])
      {
        if (params[key] != defaults[key])
        {
          arrayAppend(pairs, key & "=" & encodeForURL(params[key]));
        }
      }

      return basePath & (arrayLen(pairs) ? "?" & arrayToList(pairs, "&") : "");
    };
  }

}
