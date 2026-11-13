<cfscript>
  avatarTones = ["primary", "info", "success", "warning", "danger"];
  tabs = [
    { key = "users", label = "Users", icon = "people", count = arrayLen(users) },
    { key = "roles", label = "Roles & Permissions", icon = "key", count = arrayLen(roles) },
    { key = "audit", label = "Audit Log", icon = "journal-text", count = 0 },
    { key = "settings", label = "Settings", icon = "gear", count = 0 }
  ];
</cfscript>
<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-shield-lock me-1"></i>Admin Pattern
        </span>
        <h1 class="display-5 fw-bold mb-1">Administration</h1>
        <p class="text-body-secondary mb-0">
          User management, role assignments, permissions, and system settings.
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <section class="row g-4 mb-4" aria-label="User summary">
    <cfloop array="#kpis#" item="kpi">
      <div class="col-6 col-xl-3">
        <div class="card forge-card h-100">
          <div class="card-body p-4 d-flex align-items-center gap-3">
            <span class="forge-icon rounded-3 bg-#kpi.tone#-subtle text-#kpi.tone#-emphasis">
              <i aria-hidden="true" class="bi bi-#kpi.icon#"></i>
            </span>
            <div>
              <div class="h3 fw-bold mb-0">#encodeForHTML(kpi.value)#</div>
              <div class="small text-body-secondary">#encodeForHTML(kpi.label)#</div>
            </div>
          </div>
        </div>
      </div>
    </cfloop>
  </section>

  <section class="card forge-card forge-card-static" aria-label="Administration areas">
    <div class="card-header bg-transparent px-4 pt-3 pb-0">
      <ul class="nav nav-underline forge-tabs" role="tablist" data-start-tab="#encodeForHTMLAttribute(startTab)#">
        <cfloop array="#tabs#" item="tab">
          <cfset isActive = tab.key == "users">
          <li class="nav-item" role="presentation">
            <button class="nav-link #isActive ? 'active' : ''#" id="tab-#tab.key#" data-bs-toggle="tab" data-bs-target="##pane-#tab.key#"
              type="button" role="tab" aria-controls="pane-#tab.key#" aria-selected="#isActive#" #isActive ? "" : 'tabindex="-1"'#>
              <i aria-hidden="true" class="bi bi-#tab.icon# me-1"></i>#encodeForHTML(tab.label)#
              <cfif tab.count>
                <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis ms-1">#tab.count#</span>
              </cfif>
            </button>
          </li>
        </cfloop>
      </ul>
    </div>

    <div class="tab-content">

      <div class="tab-pane fade show active" id="pane-users" role="tabpanel" aria-labelledby="tab-users" tabindex="0">
        <div class="d-flex flex-wrap justify-content-between align-items-start gap-3 p-4">
          <div>
            <h2 class="h5 mb-1">Users</h2>
            <small class="text-body-secondary" aria-live="polite" data-user-count>Showing #arrayLen(users)# of #arrayLen(users)# users</small>
          </div>
          <div class="grid-search flex-grow-1">
            <label for="user-filter" class="visually-hidden">Filter users</label>
            <div class="input-group">
              <span class="input-group-text"><i aria-hidden="true" class="bi bi-search"></i></span>
              <input type="search" id="user-filter" class="form-control" placeholder="Filter by name, email, or role"
                autocomplete="off" aria-describedby="user-filter-hint" data-user-filter>
            </div>
            <div id="user-filter-hint" class="form-text">optional - the list updates as you type</div>
          </div>
        </div>

        <div class="table-responsive" tabindex="0" role="region" aria-label="Users table">
          <table class="table table-hover align-middle forge-grid mb-0">
            <caption class="visually-hidden">Users with their role, status, multi-factor authentication, and last sign-in</caption>
            <thead>
              <tr>
                <th scope="col" class="ps-4">User</th>
                <th scope="col">Role</th>
                <th scope="col">Status</th>
                <th scope="col">MFA</th>
                <th scope="col" class="pe-4">Last sign-in</th>
              </tr>
            </thead>
            <tbody>
              <cfloop array="#users#" item="user" index="userIndex">
                <cfset tone = avatarTones[(userIndex mod arrayLen(avatarTones)) + 1]>
                <tr data-user-row="#encodeForHTMLAttribute(lCase(user.name & ' ' & user.email & ' ' & user.role))#">
                  <th scope="row" class="fw-normal ps-4">
                    <div class="d-flex align-items-center gap-3">
                      <span aria-hidden="true" class="forge-icon forge-icon-sm rounded-circle small fw-semibold bg-#tone#-subtle text-#tone#-emphasis">#encodeForHTML(user.initials)#</span>
                      <div>
                        <div class="fw-semibold">#encodeForHTML(user.name)#</div>
                        <small class="text-body-secondary">#encodeForHTML(user.email)#</small>
                      </div>
                    </div>
                  </th>
                  <td><span class="badge rounded-pill bg-#user.roleTone#-subtle text-#user.roleTone#-emphasis">#encodeForHTML(user.role)#</span></td>
                  <td><span aria-hidden="true" class="forge-dot bg-#user.statusTone# me-1"></span>#encodeForHTML(user.status)#</td>
                  <td>
                    <cfif user.mfa>
                      <i aria-hidden="true" class="bi bi-shield-fill-check text-success-emphasis me-1"></i>Enabled
                    <cfelse>
                      <i aria-hidden="true" class="bi bi-shield-x text-body-secondary me-1"></i>Off
                    </cfif>
                  </td>
                  <td class="pe-4 text-nowrap">
                    <cfif isDate(user.lastSeen)>
                      #dateFormat(user.lastSeen, "mmm d, yyyy")#
                    <cfelse>
                      <span class="text-body-secondary">Never signed in</span>
                    </cfif>
                  </td>
                </tr>
              </cfloop>
            </tbody>
          </table>
          <p class="text-center text-body-secondary py-4 mb-0" data-user-empty hidden>No users match that filter.</p>
        </div>
      </div>

      <div class="tab-pane fade p-4" id="pane-roles" role="tabpanel" aria-labelledby="tab-roles" tabindex="0">
        <h2 class="h5 mb-3">Roles</h2>
        <div class="row g-3 mb-4">
          <cfloop array="#roles#" item="role">
            <div class="col-sm-6 col-xl-3">
              <div class="detail-field rounded-3 h-100">
                <span class="forge-icon forge-icon-sm rounded-3 bg-#role.tone#-subtle text-#role.tone#-emphasis mb-2">
                  <i aria-hidden="true" class="bi bi-#role.icon#"></i>
                </span>
                <h3 class="h6 mb-1">#encodeForHTML(role.name)#</h3>
                <p class="small text-body-secondary mb-2">#encodeForHTML(role.description)#</p>
                <small class="fw-semibold">#role.members# #role.members == 1 ? "member" : "members"#</small>
              </div>
            </div>
          </cfloop>
        </div>

        <h2 id="matrix-heading" class="h5 mb-3">Permission matrix</h2>
        <div class="table-responsive" tabindex="0" role="region" aria-labelledby="matrix-heading">
          <table class="table align-middle forge-grid mb-0">
            <caption class="visually-hidden">Which roles hold each permission</caption>
            <thead>
              <tr>
                <th scope="col">Permission</th>
                <cfloop array="#permissions.roles#" item="roleName">
                  <th scope="col" class="text-center">#encodeForHTML(roleName)#</th>
                </cfloop>
              </tr>
            </thead>
            <tbody>
              <cfloop array="#permissions.rows#" item="permission">
                <tr>
                  <th scope="row" class="fw-normal">#encodeForHTML(permission.name)#</th>
                  <cfloop array="#permission.allowed#" item="isAllowed">
                    <td class="text-center">
                      <cfif isAllowed>
                        <i aria-hidden="true" class="bi bi-check-circle-fill text-success-emphasis"></i><span class="visually-hidden">Allowed</span>
                      <cfelse>
                        <i aria-hidden="true" class="bi bi-dash text-body-secondary"></i><span class="visually-hidden">Not allowed</span>
                      </cfif>
                    </td>
                  </cfloop>
                </tr>
              </cfloop>
            </tbody>
          </table>
        </div>
      </div>

      <div class="tab-pane fade p-4" id="pane-audit" role="tabpanel" aria-labelledby="tab-audit" tabindex="0">
        <h2 class="h5 mb-4">Recent administrative changes</h2>
        <ul class="dashboard-timeline list-unstyled mb-0">
          <cfloop array="#audit#" item="entry">
            <li class="d-flex gap-3">
              <span class="forge-icon forge-icon-sm rounded-circle bg-#entry.tone#-subtle text-#entry.tone#-emphasis">
                <i aria-hidden="true" class="bi bi-#entry.icon#"></i>
              </span>
              <div class="flex-grow-1">
                <div class="fw-semibold">#encodeForHTML(entry.text)#</div>
                <small class="text-body-secondary">#encodeForHTML(entry.detail)# &middot; #encodeForHTML(entry.time)#</small>
              </div>
            </li>
          </cfloop>
        </ul>
      </div>

      <div class="tab-pane fade p-4" id="pane-settings" role="tabpanel" aria-labelledby="tab-settings" tabindex="0">
        <h2 class="h5 mb-1">System settings</h2>
        <small class="text-body-secondary d-block mb-4">Changes apply to every user after you save.</small>

        <cfif saved>
          <div class="alert alert-success d-flex align-items-center gap-2" role="status">
            <i aria-hidden="true" class="bi bi-check-circle-fill"></i>Settings saved.
          </div>
        </cfif>

        <form method="post" action="/index.cfm/admin/settings" novalidate data-forge-validate>
          <input type="hidden" name="csrfToken" value="#encodeForHTMLAttribute(csrfToken)#">
          <cfinclude template="/views/partials/error-summary.cfm">

          <div class="row g-4 mb-4">
            <cfloop array="#settingsFields#" item="field">
              <cfinclude template="/views/partials/field.cfm">
            </cfloop>
          </div>

          <div class="d-flex justify-content-end gap-2">
            <button type="reset" class="btn btn-outline-secondary">Discard changes</button>
            <button type="submit" class="btn btn-primary">
              <i aria-hidden="true" class="bi bi-save me-1"></i>Save settings
            </button>
          </div>
        </form>
      </div>

    </div>
  </section>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="#assetUrl('/assets/js/admin.js')#"></script>
<script src="#assetUrl('/assets/js/forms.js')#"></script>
</cfoutput>
