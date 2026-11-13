component
{

  variables.ROLES = [
    { name = "Administrator", description = "Full access, including users and settings", icon = "shield-lock", tone = "danger" },
    { name = "Approver", description = "Approves requests and security reviews", icon = "patch-check", tone = "warning" },
    { name = "Editor", description = "Creates and updates application records", icon = "pencil-square", tone = "primary" },
    { name = "Viewer", description = "Read-only access to the inventory", icon = "eye", tone = "info" }
  ];

  variables.PERMISSIONS = [
    { name = "View application inventory", roles = "Administrator,Approver,Editor,Viewer" },
    { name = "Create and edit records", roles = "Administrator,Editor" },
    { name = "Approve software requests", roles = "Administrator,Approver" },
    { name = "Sign off security reviews", roles = "Administrator,Approver" },
    { name = "Export reports", roles = "Administrator,Approver,Editor" },
    { name = "Manage users and roles", roles = "Administrator" },
    { name = "Change system settings", roles = "Administrator" }
  ];

  variables.STATUS_TONES = { "Active": "success", "Invited": "info", "Suspended": "danger" };

  function getOverview()
  {
    var users = getUsers();
    var active = 0;
    var invited = 0;
    var mfa = 0;

    for (var user in users)
    {
      active += user.status == "Active" ? 1 : 0;
      invited += user.status == "Invited" ? 1 : 0;
      mfa += user.mfa ? 1 : 0;
    }

    return {
      users = users,
      roles = getRoles(users),
      permissions = getPermissionMatrix(),
      audit = getAudit(),
      kpis = [
        { label = "Total Users", value = arrayLen(users), icon = "people", tone = "primary" },
        { label = "Active", value = active, icon = "person-check", tone = "success" },
        { label = "Pending Invites", value = invited, icon = "envelope", tone = "info" },
        { label = "MFA Adoption", value = round(mfa / arrayLen(users) * 100) & "%", icon = "shield-check", tone = "warning" }
      ]
    };
  }

  function getSettingsFields()
  {
    return [
      { name = "orgName", label = "Organization name", type = "text", required = true, icon = "building", maxLength = 100, col = "col-md-6", hint = "shown in the header and emails", message = "Enter the organization name." },
      { name = "supportEmail", label = "Support email", type = "email", required = true, icon = "envelope", maxLength = 120, col = "col-md-6", hint = "where users send access questions", message = "Enter a valid email address, like help@example.org." },
      { name = "sessionTimeout", label = "Session timeout", type = "select", required = true, col = "col-md-6", hint = "signs users out after this much inactivity", message = "Choose a session timeout.", options = ["15 minutes", "30 minutes", "60 minutes"] },
      { name = "retention", label = "Audit log retention (days)", type = "number", required = true, icon = "clock-history", min = 30, max = 3650, col = "col-md-6", hint = "between 30 and 3,650 days", message = "Enter between 30 and 3,650 days." },
      { name = "requireMfa", label = "Require multi-factor authentication", type = "switch", required = false, hint = "users set it up at their next sign-in", message = "" },
      { name = "selfRegistration", label = "Allow self-registration", type = "switch", required = false, hint = "new users can request an account without an invite", message = "" },
      { name = "maintenance", label = "Maintenance mode", type = "switch", required = false, hint = "only administrators can sign in", message = "" }
    ];
  }

  // Settings live in the session so the showcase can save without a database.
  function getSettings()
  {
    if (!structKeyExists(session, "adminSettings"))
    {
      session.adminSettings = {
        orgName = "ForgeShowcase Agency",
        supportEmail = "help@example.org",
        sessionTimeout = "30 minutes",
        retention = "365",
        requireMfa = "yes",
        selfRegistration = "",
        maintenance = ""
      };
    }

    return duplicate(session.adminSettings);
  }

  function saveSettings(required struct values)
  {
    session.adminSettings = duplicate(arguments.values);
  }

  private array function getUsers()
  {
    return [
      newUser("Avery Chen", "Administrator", "Active", true, -0.02),
      newUser("Jordan Patel", "Approver", "Active", true, -0.2),
      newUser("Maria Gonzalez", "Editor", "Active", true, -1),
      newUser("Devon Brooks", "Editor", "Active", false, -2),
      newUser("Priya Raman", "Approver", "Active", true, -0.1),
      newUser("Samir Haddad", "Viewer", "Active", false, -6),
      newUser("Tessa Nguyen", "Editor", "Active", true, -3),
      newUser("Liam O'Connor", "Viewer", "Invited", false, 0),
      newUser("Hannah Weiss", "Administrator", "Active", true, -0.5),
      newUser("Marcus Reed", "Viewer", "Suspended", false, -41),
      newUser("Elena Ruiz", "Viewer", "Invited", false, 0),
      newUser("Omar Farouk", "Editor", "Active", true, -4)
    ];
  }

  private struct function newUser(
    required string name,
    required string role,
    required string status,
    required boolean mfa,
    required numeric lastSeenDays
  )
  {
    var handle = replace(reReplace(lCase(arguments.name), "[^a-z ]", "", "all"), " ", ".", "all");
    var roleTone = "secondary";

    for (var role in variables.ROLES)
    {
      if (role.name == arguments.role)
      {
        roleTone = role.tone;
      }
    }

    return {
      name = arguments.name,
      email = handle & "@example.org",
      initials = left(listFirst(arguments.name, " "), 1) & left(listLast(arguments.name, " "), 1),
      role = arguments.role,
      roleTone = roleTone,
      status = arguments.status,
      statusTone = variables.STATUS_TONES[arguments.status],
      mfa = arguments.mfa,
      lastSeen = arguments.status == "Invited" ? "" : dateAdd("h", arguments.lastSeenDays * 24, now())
    };
  }

  private array function getRoles(required array users)
  {
    var roles = duplicate(variables.ROLES);

    for (var role in roles)
    {
      var name = role.name;

      role.members = arrayLen(arrayFilter(arguments.users, function (user)
      {
        return user.role == name;
      }));
    }

    return roles;
  }

  private struct function getPermissionMatrix()
  {
    var roleNames = [];
    var rows = [];

    for (var role in variables.ROLES)
    {
      arrayAppend(roleNames, role.name);
    }

    for (var permission in variables.PERMISSIONS)
    {
      var allowed = [];

      for (var roleName in roleNames)
      {
        arrayAppend(allowed, listFind(permission.roles, roleName) > 0);
      }

      arrayAppend(rows, { name = permission.name, allowed = allowed });
    }

    return { roles = roleNames, rows = rows };
  }

  private array function getAudit()
  {
    return [
      { text = "Changed role to Approver", detail = "Avery Chen updated Priya Raman", time = "25 min ago", icon = "person-gear", tone = "primary" },
      { text = "Invited new user", detail = "Hannah Weiss invited Elena Ruiz", time = "2 hrs ago", icon = "envelope-plus", tone = "info" },
      { text = "Suspended account", detail = "Avery Chen suspended Marcus Reed", time = "Yesterday", icon = "person-slash", tone = "danger" },
      { text = "Required MFA for all users", detail = "Hannah Weiss changed settings", time = "3 days ago", icon = "shield-check", tone = "success" },
      { text = "Exported user report", detail = "Jordan Patel", time = "Last week", icon = "download", tone = "secondary" }
    ];
  }

}
