component
{

  // Sample data for the showcase. Replace the private builders with DAO calls for a real app.
  function getSummary()
  {
    return {
      kpis = getKpis(),
      requestTrend = getRequestTrend(),
      requestStatuses = getRequestStatuses(),
      activity = getActivity(),
      pendingActions = getPendingActions()
    };
  }

  private array function getKpis()
  {
    return [
      { label = "Open Requests", value = 147, change = -8.2, favorable = true, icon = "inbox", tone = "primary" },
      { label = "Pending Reviews", value = 23, change = 12.5, favorable = false, icon = "hourglass-split", tone = "warning" },
      { label = "Applications", value = 58, change = 4.1, favorable = true, icon = "grid-1x2", tone = "success" },
      { label = "Active Users", value = 412, change = 15.3, favorable = true, icon = "people", tone = "info" }
    ];
  }

  private struct function getRequestTrend()
  {
    // Quoted keys keep their case when serialized to JSON for the chart script.
    return {
      "labels": ["Jun", "Jul", "Aug", "Sep", "Oct", "Nov"],
      "submitted": [82, 96, 91, 118, 126, 139],
      "completed": [74, 88, 95, 104, 121, 133]
    };
  }

  private array function getRequestStatuses()
  {
    var statuses = [
      { label = "Approved", count = 64, tone = "success" },
      { label = "In Review", count = 23, tone = "warning" },
      { label = "Submitted", count = 41, tone = "primary" },
      { label = "Rejected", count = 19, tone = "danger" }
    ];
    var total = 0;

    for (var status in statuses)
    {
      total += status.count;
    }

    for (var status in statuses)
    {
      status.percent = round(status.count / total * 100);
    }

    return statuses;
  }

  private array function getActivity()
  {
    return [
      { text = "Risk assessment completed", detail = "Payroll Portal", time = "12 min ago", icon = "shield-check", tone = "success" },
      { text = "New application submitted", detail = "Fleet Tracker", time = "1 hr ago", icon = "plus-circle", tone = "primary" },
      { text = "Owner assigned to software record", detail = "Document Vault", time = "3 hrs ago", icon = "person-check", tone = "info" },
      { text = "Procurement review approved", detail = "Analytics Suite", time = "Yesterday", icon = "check2-circle", tone = "success" }
    ];
  }

  private array function getPendingActions()
  {
    return [
      { title = "Review SaaS request ##1042", due = "Due today", priority = "High", tone = "danger" },
      { title = "Approve security assessment", due = "Due tomorrow", priority = "High", tone = "danger" },
      { title = "Complete vendor questionnaire", due = "Due in 3 days", priority = "Medium", tone = "warning" },
      { title = "Assign application owner", due = "Due in 5 days", priority = "Low", tone = "secondary" }
    ];
  }

}
