component
{

  // Sample data for the showcase. Each value is derived from the inventory record so every
  // record looks different but stays the same between requests. Replace with DAO calls.
  variables.CATEGORIES = [
    "Human Resources", "Fleet Operations", "Records Management", "Business Intelligence",
    "Customer Service", "Asset Management", "Human Resources", "Training",
    "Procurement", "IT Service Management", "Procurement", "Finance",
    "Governance", "Facilities", "Finance", "Facilities",
    "Communications", "Business Intelligence", "Information Security", "Information Security",
    "Procurement", "Field Operations", "Records Management", "Governance",
    "Asset Management", "Communications", "IT Service Management", "Finance"
  ];

  variables.HOSTING = ["Vendor SaaS", "Cloud (agency tenant)", "On-premises"];
  variables.AUTHENTICATION = ["Single sign-on (SAML)", "Single sign-on (OIDC)", "Agency directory (LDAP)"];
  variables.CLASSIFICATIONS = { "Low": "Internal", "Medium": "Confidential", "High": "Restricted (PII)" };

  variables.PEOPLE = [
    "Avery Chen", "Jordan Patel", "Maria Gonzalez", "Devon Brooks", "Priya Raman",
    "Samir Haddad", "Tessa Nguyen", "Liam O'Connor", "Hannah Weiss", "Marcus Reed"
  ];

  variables.CONTROLS = [
    { title = "Authority to Operate (ATO)", detail = "Security authorization package" },
    { title = "Section 508 conformance", detail = "VPAT and accessibility test results" },
    { title = "Privacy impact assessment", detail = "PII inventory and handling review" },
    { title = "Vendor risk questionnaire", detail = "Third-party security attestation" },
    { title = "Disaster recovery test", detail = "Backup restore and failover exercise" },
    { title = "Annual access review", detail = "Account and role recertification" }
  ];

  // Higher risk records have more open controls.
  variables.CONTROL_PATTERNS = {
    "Low": ["complete", "complete", "complete", "complete", "complete", "progress"],
    "Medium": ["complete", "complete", "complete", "complete", "progress", "pending"],
    "High": ["complete", "complete", "progress", "progress", "pending", "pending"]
  };

  variables.CONTROL_STATES = {
    complete = { label = "Complete", icon = "check-circle-fill", tone = "success", dateLabel = "Completed" },
    progress = { label = "In progress", icon = "hourglass-split", tone = "warning", dateLabel = "Due" },
    pending = { label = "Not started", icon = "circle", tone = "secondary", dateLabel = "Due" }
  };

  variables.CONTRACT_MONTHS = 36;

  function init(required inventoryService)
  {
    variables.inventoryService = arguments.inventoryService;
    return this;
  }

  // Returns everything the detail page shows, or an empty struct when the record is unknown.
  function getDetail(required numeric id)
  {
    var item = variables.inventoryService.findById(arguments.id);

    if (structIsEmpty(item))
    {
      return {};
    }

    var contacts = getContacts(item);
    var contract = getContract(item);
    var record = getRecord(item, contract);
    var compliance = getCompliance(item);
    var usage = getUsage(item);

    return {
      record = record,
      usage = usage,
      metrics = getMetrics(item, usage, compliance),
      compliance = compliance,
      contract = contract,
      contacts = contacts,
      activity = getActivity(item, contacts, usage, contract),
      documents = getDocuments(item, contract),
      related = variables.inventoryService.findByVendor(item.vendor, item.id),
      neighbors = variables.inventoryService.getNeighbors(item.id)
    };
  }

  private struct function getRecord(required struct item, required struct contract)
  {
    var record = duplicate(arguments.item);
    var categoryCount = arrayLen(variables.CATEGORIES);

    record.code = "APP-" & numberFormat(record.id, "0000");
    record.category = record.id <= categoryCount ? variables.CATEGORIES[record.id] : "General";
    record.hosting = variables.HOSTING[(record.id mod 3) + 1];
    record.authentication = variables.AUTHENTICATION[((record.id + 1) mod 3) + 1];
    record.classification = variables.CLASSIFICATIONS[record.risk];
    record.goLive = arguments.contract.start;
    record.description = record.name & " is the " & record.category & " system provided by " & record.vendor
      & ". It serves " & numberFormat(record.users) & " active users, and " & record.owner
      & " is the business owner accountable for access, data quality, and renewal decisions.";

    return record;
  }

  private struct function getUsage(required struct item)
  {
    var seats = ceiling(arguments.item.users * 1.2 / 10) * 10;
    var annualCost = round((arguments.item.users * 36 + 15000 + arguments.item.id * 1250) / 100) * 100;

    return {
      users = arguments.item.users,
      seats = seats,
      utilization = round(arguments.item.users / seats * 100),
      annualCost = annualCost,
      costPerUser = round(annualCost / max(1, arguments.item.users)),
      // Kept in tenths so the display never shows floating point noise.
      uptimeTenths = 995 + ((arguments.item.id * 7) mod 5)
    };
  }

  private array function getMetrics(required struct item, required struct usage, required struct compliance)
  {
    var uptime = int(arguments.usage.uptimeTenths / 10) & "." & (arguments.usage.uptimeTenths mod 10);

    return [
      {
        label = "Active Users",
        value = numberFormat(arguments.usage.users),
        detail = "of " & numberFormat(arguments.usage.seats) & " licensed seats",
        icon = "people",
        tone = "info",
        meter = { value = arguments.usage.utilization, tone = "info" }
      },
      {
        label = "Annual Cost",
        value = "$" & numberFormat(arguments.usage.annualCost),
        detail = "$" & numberFormat(arguments.usage.costPerUser) & " per user each year",
        icon = "cash-stack",
        tone = "primary"
      },
      {
        label = "Uptime",
        value = uptime & "%",
        detail = "Last 90 days, target 99.5%",
        icon = "activity",
        tone = "success"
      },
      {
        label = "Compliance Score",
        value = arguments.compliance.score & "%",
        detail = arguments.compliance.complete & " of " & arguments.compliance.total & " controls complete",
        icon = "shield-check",
        tone = arguments.compliance.tone,
        meter = { value = arguments.compliance.score, tone = arguments.compliance.tone }
      }
    ];
  }

  private struct function getCompliance(required struct item)
  {
    var pattern = variables.CONTROL_PATTERNS[arguments.item.risk];
    var total = arrayLen(variables.CONTROLS);
    var counts = { complete = 0, progress = 0, pending = 0 };
    var items = [];

    for (var i = 1; i <= total; i++)
    {
      // Rotating by id spreads the open controls across different records.
      var stateKey = pattern[((i - 1 + arguments.item.id) mod total) + 1];
      var state = variables.CONTROL_STATES[stateKey];
      var control = duplicate(variables.CONTROLS[i]);

      counts[stateKey]++;
      structAppend(control, state, true);
      control.date = stateKey == "complete"
        ? dateAdd("d", -(i * 23 + arguments.item.id), arguments.item.updated)
        : dateAdd("d", (stateKey == "progress" ? 10 : 30) + i * 4, now());

      arrayAppend(items, control);
    }

    // In-progress controls earn half credit.
    var score = round((counts.complete + counts.progress / 2) / total * 100);

    return {
      items = items,
      total = total,
      complete = counts.complete,
      inProgress = counts.progress,
      pending = counts.pending,
      score = score,
      tone = score >= 90 ? "success" : (score >= 70 ? "warning" : "danger")
    };
  }

  private struct function getContract(required struct item)
  {
    var startDay = dateAdd("d", -(150 + (arguments.item.id * 89) mod 900), now());
    var start = createDate(year(startDay), month(startDay), day(startDay));
    var finish = dateAdd("m", variables.CONTRACT_MONTHS, start);
    var daysRemaining = dateDiff("d", now(), finish);

    return {
      number = "CN-" & year(start) & "-" & numberFormat(arguments.item.id * 137, "00000"),
      start = start,
      finish = finish,
      months = variables.CONTRACT_MONTHS,
      daysRemaining = daysRemaining,
      elapsed = round(dateDiff("d", start, now()) / dateDiff("d", start, finish) * 100),
      autoRenew = arguments.item.id mod 3 != 0,
      tone = daysRemaining < 120 ? "danger" : (daysRemaining < 365 ? "warning" : "success")
    };
  }

  private array function getContacts(required struct item)
  {
    var owner = arguments.item.owner;
    var others = arrayFilter(variables.PEOPLE, function (name)
    {
      return name != owner;
    });
    var count = arrayLen(others);
    var id = arguments.item.id;

    return [
      newContact(owner, "Business Owner"),
      newContact(others[(id mod count) + 1], "Technical Lead"),
      newContact(others[((id + 3) mod count) + 1], "Security Officer"),
      newContact(others[((id + 6) mod count) + 1], "Contracting Officer")
    ];
  }

  private struct function newContact(required string name, required string role)
  {
    var handle = replace(reReplace(lCase(arguments.name), "[^a-z ]", "", "all"), " ", ".", "all");

    return {
      name = arguments.name,
      role = arguments.role,
      initials = left(listFirst(arguments.name, " "), 1) & left(listLast(arguments.name, " "), 1),
      email = handle & "@example.org"
    };
  }

  private array function getActivity(
    required struct item,
    required array contacts,
    required struct usage,
    required struct contract
  )
  {
    var updated = arguments.item.updated;

    return [
      { text = "Record updated", detail = arguments.contacts[1].name, date = updated, icon = "pencil-square", tone = "primary" },
      { text = "Compliance control reviewed", detail = arguments.contacts[3].name, date = dateAdd("d", -4, updated), icon = "shield-check", tone = "success" },
      { text = "License count set to " & numberFormat(arguments.usage.seats) & " seats", detail = arguments.contacts[4].name, date = dateAdd("d", -11, updated), icon = "people", tone = "info" },
      { text = "Vendor questionnaire received", detail = arguments.item.vendor, date = dateAdd("d", -26, updated), icon = "envelope-paper", tone = "warning" },
      { text = "Record created", detail = "Imported from the application inventory", date = arguments.contract.start, icon = "plus-circle", tone = "secondary" }
    ];
  }

  private array function getDocuments(required struct item, required struct contract)
  {
    var updated = arguments.item.updated;

    return [
      { name = "System Security Plan", type = "PDF", size = "2.4 MB", icon = "file-earmark-pdf", date = dateAdd("d", -4, updated) },
      { name = arguments.item.vendor & " Master Agreement", type = "PDF", size = "860 KB", icon = "file-earmark-pdf", date = arguments.contract.start },
      { name = "Accessibility Conformance Report (VPAT)", type = "DOCX", size = "312 KB", icon = "file-earmark-word", date = dateAdd("d", -38, updated) },
      { name = "Data Flow Diagram", type = "PNG", size = "1.1 MB", icon = "file-earmark-image", date = dateAdd("d", -61, updated) },
      { name = "Privacy Impact Assessment", type = "PDF", size = "740 KB", icon = "file-earmark-pdf", date = dateAdd("d", -75, updated) }
    ];
  }

}
