component
{

  variables.COLUMNS = [
    { key = "backlog", title = "Backlog", tone = "secondary", limit = 0 },
    { key = "progress", title = "In Progress", tone = "primary", limit = 3 },
    { key = "review", title = "Review", tone = "warning", limit = 3 },
    { key = "done", title = "Done", tone = "success", limit = 0 }
  ];

  variables.PRIORITY_TONES = { "High": "danger", "Medium": "warning", "Low": "secondary" };

  // Sample board for the showcase. Replace with a DAO query, and save moves through an endpoint.
  function getBoard()
  {
    var cards = getCards();
    var columns = duplicate(variables.COLUMNS);

    for (var column in columns)
    {
      var key = column.key;

      column.cards = arrayFilter(cards, function (card)
      {
        return card.column == key;
      });
    }

    return { columns = columns, total = arrayLen(cards) };
  }

  private array function getCards()
  {
    return [
      newCard(1042, "Review SaaS request", "Analytics Suite", "High", "Devon Brooks", 3, "backlog", 0, 4, 2),
      newCard(1047, "Draft vendor questionnaire", "Fleet Tracker", "Medium", "Jordan Patel", 6, "backlog", 1, 5, 0),
      newCard(1051, "Schedule DR test", "Payroll Portal", "Low", "Avery Chen", 14, "backlog", 0, 3, 1),
      newCard(1039, "Security assessment", "Identity Gateway", "High", "Hannah Weiss", 2, "progress", 3, 6, 5),
      newCard(1044, "Assign application owner", "Document Vault", "Medium", "Maria Gonzalez", 5, "progress", 1, 2, 3),
      newCard(1036, "Section 508 testing", "Learning Hub", "High", "Liam O'Connor", 1, "progress", 4, 7, 8),
      newCard(1031, "Procurement approval", "Procurement Gateway", "Medium", "Avery Chen", 4, "review", 3, 3, 4),
      newCard(1029, "Privacy impact assessment", "Contract Manager", "High", "Priya Raman", 2, "review", 5, 6, 6),
      newCard(1022, "Renew license agreement", "Customer CRM", "Low", "Samir Haddad", -3, "done", 4, 4, 2),
      newCard(1018, "Annual access review", "Help Desk", "Medium", "Marcus Reed", -6, "done", 5, 5, 1),
      newCard(1015, "Onboard to single sign-on", "Knowledge Base", "Low", "Tessa Nguyen", -9, "done", 3, 3, 0)
    ];
  }

  private struct function newCard(
    required numeric id,
    required string title,
    required string app,
    required string priority,
    required string assignee,
    required numeric dueInDays,
    required string column,
    required numeric tasksDone,
    required numeric tasksTotal,
    required numeric comments
  )
  {
    return {
      id = arguments.id,
      code = "##" & arguments.id,
      title = arguments.title,
      app = arguments.app,
      priority = arguments.priority,
      priorityTone = variables.PRIORITY_TONES[arguments.priority],
      assignee = arguments.assignee,
      initials = left(listFirst(arguments.assignee, " "), 1) & left(listLast(arguments.assignee, " "), 1),
      due = dateAdd("d", arguments.dueInDays, now()),
      overdue = arguments.dueInDays < 0 && arguments.column != "done",
      column = arguments.column,
      tasksDone = arguments.tasksDone,
      tasksTotal = arguments.tasksTotal,
      comments = arguments.comments
    };
  }

}
