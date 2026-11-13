component
{

  function index()
  {
    return new forgecf.Layout().renderView(
      title = "ForgeShowcase",
      view = "home/index",
      data = {
        patterns = getPatterns()
      }
    );
  }

  private array function getPatterns()
  {
    return [
      { title = "Executive Dashboard", slug = "dashboard", icon = "speedometer2", tone = "primary", description = "KPI cards, metrics, and activity feeds." },
      { title = "Data Grid", slug = "datagrid", icon = "table", tone = "info", description = "Search, filtering, sorting, and pagination." },
      { title = "Record Detail", slug = "detail", icon = "card-text", tone = "success", description = "Detail pages with tabs, badges, and actions." },
      { title = "Forms", slug = "forms", icon = "ui-checks", tone = "warning", description = "Modern forms with validation and rich controls." },
      { title = "Wizard", slug = "wizard", icon = "signpost-split", tone = "info", description = "Multi-step workflows with progress tracking and guided user input." },
      { title = "Kanban", slug = "kanban", icon = "kanban", tone = "primary", description = "Drag-and-drop task management using workflow columns and status lanes." },
      { title = "Administration", slug = "admin", icon = "shield-lock", tone = "danger", description = "User management, role assignments, permissions, and system settings." },
      { title = "States and Alerts", slug = "states", icon = "bell", tone = "success", description = "Empty states, loading indicators, notifications, validation, and errors." }
    ];
  }

}
