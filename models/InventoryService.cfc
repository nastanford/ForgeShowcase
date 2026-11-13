component
{

  variables.STATUSES = [
    { label = "Active", tone = "success" },
    { label = "In Review", tone = "warning" },
    { label = "Onboarding", tone = "info" },
    { label = "Retired", tone = "secondary" }
  ];

  variables.RISKS = {
    "Low": { rank = 1, tone = "success" },
    "Medium": { rank = 2, tone = "warning" },
    "High": { rank = 3, tone = "danger" }
  };

  // Maps the sort keys a user may request to the row field and whether it compares as a number.
  variables.SORTABLE = {
    "name": { field = "name", numeric = false },
    "owner": { field = "owner", numeric = false },
    "status": { field = "status", numeric = false },
    "risk": { field = "riskRank", numeric = true },
    "users": { field = "users", numeric = true },
    "updated": { field = "updatedDay", numeric = true }
  };

  // Sample data for the showcase. Replace with a DAO-backed query for a real application.
  function init()
  {
    variables.applications = buildApplications();
    return this;
  }

  function search(
    string q = "",
    string status = "",
    string sort = "name",
    string dir = "asc",
    numeric page = 1,
    numeric pageSize = 8
  )
  {
    var criteria = normalizeCriteria(argumentCollection = arguments);
    var matches = filterByQuery(criteria.q);
    var filtered = filterByStatus(matches, criteria.status);
    var sorted = sortRows(filtered, criteria.sort, criteria.dir);

    var total = arrayLen(sorted);
    var pages = max(1, ceiling(total / criteria.pageSize));
    var currentPage = max(1, min(criteria.page, pages));
    var offset = (currentPage - 1) * criteria.pageSize + 1;
    var count = total ? min(criteria.pageSize, total - offset + 1) : 0;

    return {
      rows = total ? arraySlice(sorted, offset, count) : [],
      q = criteria.q,
      status = criteria.status,
      sort = criteria.sort,
      dir = criteria.dir,
      page = currentPage,
      pages = pages,
      total = total,
      from = total ? offset : 0,
      to = total ? offset + count - 1 : 0,
      searchTotal = arrayLen(matches),
      statusCounts = countByStatus(matches),
      maxUsers = getMaxUsers()
    };
  }

  function getTopVendors()
  {
    var vendors = [
      { name = "Contoso", spend = 1840000 },
      { name = "Fabrikam", spend = 1210000 },
      { name = "Northwind", spend = 960000 },
      { name = "Wingtip", spend = 845000 },
      { name = "Woodgrove", spend = 730000 },
      { name = "Litware", spend = 615000 }
    ];
    var topSpend = vendors[1].spend;

    for (var vendor in vendors)
    {
      vendor.applications = arrayLen(arrayFilter(variables.applications, function (item)
      {
        return item.vendor == vendor.name;
      }));
      vendor.share = round(vendor.spend / topSpend * 100);
    }

    return vendors;
  }

  // Returns a copy of one application, or an empty struct when the id is unknown.
  function findById(required numeric id)
  {
    for (var item in variables.applications)
    {
      if (item.id == arguments.id)
      {
        return duplicate(item);
      }
    }

    return {};
  }

  function findByVendor(required string vendor, numeric excludeId = 0)
  {
    var wanted = arguments.vendor;
    var excluded = arguments.excludeId;

    return duplicate(arrayFilter(variables.applications, function (item)
    {
      return item.vendor == wanted && item.id != excluded;
    }));
  }

  // The records before and after the given one in id order; either is empty at the ends.
  function getNeighbors(required numeric id)
  {
    var neighbors = { previous = {}, next = {} };
    var count = arrayLen(variables.applications);

    for (var i = 1; i <= count; i++)
    {
      if (variables.applications[i].id == arguments.id)
      {
        if (i > 1)
        {
          neighbors.previous = duplicate(variables.applications[i - 1]);
        }

        if (i < count)
        {
          neighbors.next = duplicate(variables.applications[i + 1]);
        }
      }
    }

    return neighbors;
  }

  // Every value arrives from the query string, so anything unexpected falls back to a default.
  private struct function normalizeCriteria(
    string q,
    string status,
    string sort,
    string dir,
    numeric page,
    numeric pageSize
  )
  {
    var criteria = {
      q = left(trim(arguments.q), 100),
      status = "",
      sort = structKeyExists(variables.SORTABLE, arguments.sort) ? lCase(arguments.sort) : "name",
      dir = arguments.dir == "desc" ? "desc" : "asc",
      page = max(1, int(arguments.page)),
      pageSize = max(1, min(int(arguments.pageSize), 50))
    };

    for (var definition in variables.STATUSES)
    {
      if (definition.label == arguments.status)
      {
        criteria.status = definition.label;
      }
    }

    return criteria;
  }

  private array function filterByQuery(required string q)
  {
    if (!len(arguments.q))
    {
      return duplicate(variables.applications);
    }

    var query = arguments.q;

    return arrayFilter(variables.applications, function (item)
    {
      return findNoCase(query, item.name & " " & item.vendor & " " & item.owner) > 0;
    });
  }

  private array function filterByStatus(required array rows, required string status)
  {
    if (!len(arguments.status))
    {
      return arguments.rows;
    }

    var wanted = arguments.status;

    return arrayFilter(arguments.rows, function (item)
    {
      return item.status == wanted;
    });
  }

  private array function sortRows(required array rows, required string sort, required string dir)
  {
    var definition = variables.SORTABLE[arguments.sort];
    var direction = arguments.dir == "desc" ? -1 : 1;
    var sorted = duplicate(arguments.rows);

    arraySort(sorted, function (a, b)
    {
      var result = definition.numeric
        ? sgn(a[definition.field] - b[definition.field])
        : compareNoCase(a[definition.field], b[definition.field]);

      return result == 0 ? compareNoCase(a.name, b.name) : result * direction;
    });

    return sorted;
  }

  private array function countByStatus(required array rows)
  {
    var counts = [];

    for (var definition in variables.STATUSES)
    {
      var label = definition.label;

      arrayAppend(counts, {
        label = label,
        tone = definition.tone,
        count = arrayLen(arrayFilter(arguments.rows, function (item)
        {
          return item.status == label;
        }))
      });
    }

    return counts;
  }

  private numeric function getMaxUsers()
  {
    var highest = 1;

    for (var item in variables.applications)
    {
      highest = max(highest, item.users);
    }

    return highest;
  }

  private struct function newApplication(
    required numeric id,
    required string name,
    required string vendor,
    required string owner,
    required string status,
    required string risk,
    required numeric users,
    required string updated
  )
  {
    var updatedDate = parseDateTime(arguments.updated);
    var statusTone = "secondary";

    for (var definition in variables.STATUSES)
    {
      if (definition.label == arguments.status)
      {
        statusTone = definition.tone;
      }
    }

    return {
      id = arguments.id,
      name = arguments.name,
      vendor = arguments.vendor,
      owner = arguments.owner,
      ownerInitials = left(listFirst(arguments.owner, " "), 1) & left(listLast(arguments.owner, " "), 1),
      status = arguments.status,
      statusTone = statusTone,
      risk = arguments.risk,
      riskRank = variables.RISKS[arguments.risk].rank,
      riskTone = variables.RISKS[arguments.risk].tone,
      users = arguments.users,
      updated = updatedDate,
      updatedDay = int(updatedDate)
    };
  }

  private array function buildApplications()
  {
    return [
      newApplication(1, "Payroll Portal", "Contoso", "Avery Chen", "Active", "Low", 1240, "2026-11-09"),
      newApplication(2, "Fleet Tracker", "Northwind", "Jordan Patel", "Active", "Medium", 320, "2026-11-07"),
      newApplication(3, "Document Vault", "Fabrikam", "Maria Gonzalez", "Active", "Low", 860, "2026-11-10"),
      newApplication(4, "Analytics Suite", "Tailspin", "Devon Brooks", "In Review", "Medium", 145, "2026-11-11"),
      newApplication(5, "Customer CRM", "Litware", "Priya Raman", "Active", "Medium", 530, "2026-11-05"),
      newApplication(6, "Asset Register", "Contoso", "Samir Haddad", "Active", "Low", 275, "2026-10-29"),
      newApplication(7, "Time & Attendance", "Woodgrove", "Tessa Nguyen", "Active", "Low", 1105, "2026-11-08"),
      newApplication(8, "Learning Hub", "Proseware", "Liam O'Connor", "Onboarding", "Low", 90, "2026-11-11"),
      newApplication(9, "Contract Manager", "Fabrikam", "Hannah Weiss", "In Review", "High", 64, "2026-11-06"),
      newApplication(10, "Help Desk", "Northwind", "Marcus Reed", "Active", "Low", 740, "2026-11-02"),
      newApplication(11, "Procurement Gateway", "Wingtip", "Avery Chen", "In Review", "Medium", 118, "2026-11-10"),
      newApplication(12, "Budget Planner", "Adventure Works", "Jordan Patel", "Active", "Medium", 210, "2026-10-24"),
      newApplication(13, "Policy Library", "Lucerne", "Maria Gonzalez", "Retired", "Low", 12, "2026-09-18"),
      newApplication(14, "Visitor Check-in", "Tailspin", "Devon Brooks", "Active", "Low", 96, "2026-10-30"),
      newApplication(15, "Grants Tracker", "Litware", "Priya Raman", "Onboarding", "Medium", 38, "2026-11-12"),
      newApplication(16, "Facilities Booking", "Contoso", "Samir Haddad", "Active", "Low", 402, "2026-10-21"),
      newApplication(17, "Survey Studio", "Proseware", "Tessa Nguyen", "Retired", "Medium", 7, "2026-08-14"),
      newApplication(18, "Data Warehouse", "Woodgrove", "Liam O'Connor", "Active", "High", 85, "2026-11-04"),
      newApplication(19, "Identity Gateway", "Wingtip", "Hannah Weiss", "Active", "High", 1480, "2026-11-11"),
      newApplication(20, "Incident Reporter", "Northwind", "Marcus Reed", "In Review", "Medium", 156, "2026-11-09"),
      newApplication(21, "Vendor Scorecard", "Adventure Works", "Avery Chen", "Onboarding", "Low", 41, "2026-11-10"),
      newApplication(22, "Mobile Forms", "Lucerne", "Jordan Patel", "Active", "Medium", 188, "2026-10-17"),
      newApplication(23, "Records Archive", "Fabrikam", "Maria Gonzalez", "Retired", "High", 23, "2026-07-30"),
      newApplication(24, "Compliance Tracker", "Litware", "Devon Brooks", "Active", "Medium", 267, "2026-11-03"),
      newApplication(25, "Inventory Scanner", "Tailspin", "Priya Raman", "Active", "Low", 134, "2026-10-12"),
      newApplication(26, "Email Campaigns", "Contoso", "Samir Haddad", "In Review", "Medium", 72, "2026-11-08"),
      newApplication(27, "Knowledge Base", "Woodgrove", "Tessa Nguyen", "Active", "Low", 925, "2026-11-01"),
      newApplication(28, "Expense Reports", "Wingtip", "Hannah Weiss", "Retired", "Low", 18, "2026-06-22")
    ];
  }

}
