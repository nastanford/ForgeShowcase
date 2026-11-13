component extends="forgecf.Controller"
{

  property name="inventoryService" inject="true";

  variables.BASE_PATH = "/index.cfm/datagrid";
  variables.DEFAULTS = { q = "", status = "", sort = "name", dir = "asc", page = 1 };

  function index(required req)
  {
    var grid = variables.inventoryService.search(argumentCollection = getCriteria(arguments.req));

    return view("datagrid/index", {
      grid = grid,
      link = buildLinker(grid),
      vendors = variables.inventoryService.getTopVendors()
    }, "Data Grid");
  }

  // Grid state lives in the query string. The service validates and clamps every value;
  // this only guards the numeric page.
  private struct function getCriteria(required req)
  {
    var page = arguments.req.get("page", "1");

    return {
      q = arguments.req.get("q", ""),
      status = arguments.req.get("status", ""),
      sort = arguments.req.get("sort", "name"),
      dir = arguments.req.get("dir", "asc"),
      page = reFind("^\d{1,6}$", page) ? int(page) : 1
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
