<cfscript>
  alerts = [
    { tone = "success", icon = "check-circle-fill", title = "Request approved", text = "Analytics Suite was approved and is ready for provisioning." },
    { tone = "info", icon = "info-circle-fill", title = "Scheduled maintenance", text = "The inventory will be read-only Saturday from 8 to 10 PM." },
    { tone = "warning", icon = "exclamation-triangle-fill", title = "Contract renews soon", text = "Fleet Tracker renews in 30 days. Review the terms before then." },
    { tone = "danger", icon = "x-octagon-fill", title = "Sync failed", text = "We could not reach the vendor directory. Try again in a few minutes." }
  ];
  toasts = [
    { tone = "success", icon = "check-circle-fill", label = "Success", text = "Changes saved." },
    { tone = "info", icon = "info-circle-fill", label = "Info", text = "Your export is being prepared." },
    { tone = "warning", icon = "exclamation-triangle-fill", label = "Warning", text = "Your session ends in 2 minutes." },
    { tone = "danger", icon = "x-octagon-fill", label = "Error", text = "The record could not be saved." }
  ];
  errorPages = [
    { code = "404", title = "Page not found", text = "The page you asked for does not exist or has moved.", icon = "signpost-2", tone = "primary", action = "Go to the showcase" },
    { code = "403", title = "Access denied", text = "Your role does not include this page. Ask an administrator for access.", icon = "lock", tone = "warning", action = "Request access" },
    { code = "500", title = "Something went wrong", text = "An unexpected error occurred. The team has been notified.", icon = "bug", tone = "danger", action = "Try again" }
  ];
</cfscript>
<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-bell me-1"></i>Feedback Pattern
        </span>
        <h1 class="display-5 fw-bold mb-1">States and Alerts</h1>
        <p class="text-body-secondary mb-0">
          Empty states, loading indicators, notifications, validation, and errors. Every interactive example works.
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <nav class="d-flex flex-wrap gap-2 mb-4" aria-label="On this page">
    <cfloop array="#sections#" item="section">
      <a class="btn btn-sm btn-outline-secondary rounded-pill" href="###section.id#">#encodeForHTML(section.label)#</a>
    </cfloop>
  </nav>

  <section id="alerts" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="alerts-heading">
    <div class="card-body p-4">
      <h2 id="alerts-heading" class="h5 mb-1">Alerts</h2>
      <p class="small text-body-secondary mb-4">Inline messages for page-level news. Each pairs color with an icon and a title.</p>
      <div class="row g-3">
        <cfloop array="#alerts#" item="item">
          <div class="col-md-6">
            <div class="alert alert-#item.tone# alert-dismissible fade show d-flex gap-3 mb-0 h-100" role="#item.tone == 'danger' ? 'alert' : 'status'#">
              <i aria-hidden="true" class="bi bi-#item.icon# fs-5"></i>
              <div>
                <div class="fw-semibold">#encodeForHTML(item.title)#</div>
                <div class="small">#encodeForHTML(item.text)#</div>
              </div>
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Dismiss: #encodeForHTMLAttribute(item.title)#"></button>
            </div>
          </div>
        </cfloop>
      </div>
    </div>
  </section>

  <section id="notifications" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="notifications-heading">
    <div class="card-body p-4">
      <h2 id="notifications-heading" class="h5 mb-1">Notifications</h2>
      <p class="small text-body-secondary mb-4">Toasts confirm an action without moving focus. Errors are announced right away.</p>
      <div class="d-flex flex-wrap gap-2">
        <cfloop array="#toasts#" item="item">
          <button type="button" class="btn btn-outline-secondary" data-toast-tone="#item.tone#"
            data-toast-icon="#item.icon#" data-toast-text="#encodeForHTMLAttribute(item.text)#">
            <i aria-hidden="true" class="bi bi-#item.icon# text-#item.tone#-emphasis me-1"></i>Show #encodeForHTML(lCase(item.label))# toast
          </button>
        </cfloop>
      </div>
    </div>
  </section>

  <section id="loading" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="loading-heading">
    <div class="card-body p-4">
      <h2 id="loading-heading" class="h5 mb-1">Loading</h2>
      <p class="small text-body-secondary mb-4">Busy buttons, skeleton placeholders, and determinate progress.</p>

      <div class="row g-4">
        <div class="col-lg-4">
          <div class="detail-field rounded-3 h-100">
            <h3 class="h6">Busy button</h3>
            <p class="small text-body-secondary">Shows a spinner while saving, then confirms.</p>
            <button type="button" class="btn btn-primary" data-busy-button>
              <span class="spinner-border spinner-border-sm me-1" aria-hidden="true" hidden data-busy-spinner></span>
              <span data-busy-label>Save changes</span>
            </button>
            <span class="visually-hidden" aria-live="polite" data-busy-status></span>
          </div>
        </div>

        <div class="col-lg-4">
          <div class="detail-field rounded-3 h-100">
            <div class="d-flex justify-content-between align-items-center mb-2">
              <h3 class="h6 mb-0">Skeleton</h3>
              <button type="button" class="btn btn-sm btn-outline-secondary" data-skeleton-reload>
                <i aria-hidden="true" class="bi bi-arrow-clockwise me-1"></i>Reload
              </button>
            </div>
            <div aria-live="polite" aria-busy="false" data-skeleton-region>
              <div data-skeleton hidden>
                <span class="visually-hidden">Loading application details</span>
                <div class="placeholder-glow" aria-hidden="true">
                  <span class="placeholder col-7 rounded mb-2"></span>
                  <span class="placeholder col-12 rounded mb-1"></span>
                  <span class="placeholder col-10 rounded mb-1"></span>
                  <span class="placeholder col-4 rounded"></span>
                </div>
              </div>
              <div data-skeleton-content>
                <div class="fw-semibold">Payroll Portal</div>
                <p class="small text-body-secondary mb-1">Contoso &middot; 1,240 active users &middot; Low risk</p>
                <span class="badge rounded-pill bg-success-subtle text-success-emphasis">Active</span>
              </div>
            </div>
          </div>
        </div>

        <div class="col-lg-4">
          <div class="detail-field rounded-3 h-100">
            <h3 class="h6" id="upload-label">Upload progress</h3>
            <p class="small text-body-secondary">System Security Plan.pdf &middot; 2.4 MB</p>
            <progress class="forge-meter forge-meter-primary mb-2" value="0" max="100" aria-labelledby="upload-label" data-upload-meter>0%</progress>
            <div class="d-flex justify-content-between align-items-center gap-2">
              <span class="small text-body-secondary" aria-live="polite" data-upload-status>Ready to upload</span>
              <button type="button" class="btn btn-sm btn-outline-secondary" data-upload-start>
                <i aria-hidden="true" class="bi bi-upload me-1"></i>Start
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <section id="empty" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="empty-heading">
    <div class="card-body p-4">
      <h2 id="empty-heading" class="h5 mb-1">Empty States</h2>
      <p class="small text-body-secondary mb-4">Explain why nothing is showing and offer the next step.</p>
      <div class="row g-4">
        <div class="col-md-6">
          <div class="states-empty rounded-4 text-center p-4 h-100">
            <span class="forge-icon rounded-circle bg-secondary-subtle text-secondary-emphasis mb-3">
              <i aria-hidden="true" class="bi bi-search"></i>
            </span>
            <h3 class="h6">No results for "scheduling"</h3>
            <p class="small text-body-secondary">Check the spelling or try a broader search term.</p>
            <a class="btn btn-sm btn-outline-secondary" href="/index.cfm/datagrid">Clear search</a>
          </div>
        </div>
        <div class="col-md-6">
          <div class="states-empty rounded-4 text-center p-4 h-100">
            <span class="forge-icon rounded-circle bg-primary-subtle text-primary-emphasis mb-3">
              <i aria-hidden="true" class="bi bi-folder-plus"></i>
            </span>
            <h3 class="h6">No applications yet</h3>
            <p class="small text-body-secondary">Add your first application to start tracking owners, risk, and renewals.</p>
            <a class="btn btn-sm btn-primary" href="/index.cfm/wizard">
              <i aria-hidden="true" class="bi bi-plus-lg me-1"></i>Onboard an application
            </a>
          </div>
        </div>
      </div>
    </div>
  </section>

  <section id="validation" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="validation-heading">
    <div class="card-body p-4">
      <h2 id="validation-heading" class="h5 mb-1">Validation</h2>
      <p class="small text-body-secondary mb-4">Messages sit next to the field and are tied to it, so screen readers announce them too.</p>
      <div class="row g-4">
        <div class="col-md-6">
          <label for="example-error" class="form-label">Work email</label>
          <div class="input-group has-validation">
            <span class="input-group-text"><i aria-hidden="true" class="bi bi-envelope"></i></span>
            <input type="email" id="example-error" class="form-control is-invalid" value="avery.chen@"
              aria-invalid="true" aria-describedby="example-error-hint example-error-message">
            <div id="example-error-message" class="invalid-feedback">
              <i aria-hidden="true" class="bi bi-exclamation-circle me-1"></i>Enter a valid email address, like name@example.org.
            </div>
          </div>
          <div id="example-error-hint" class="form-text">required - example of an invalid field</div>
        </div>
        <div class="col-md-6">
          <label for="example-valid" class="form-label">Application name</label>
          <div class="input-group has-validation">
            <span class="input-group-text"><i aria-hidden="true" class="bi bi-app"></i></span>
            <input type="text" id="example-valid" class="form-control is-valid" value="Payroll Portal"
              aria-describedby="example-valid-hint example-valid-message">
            <div id="example-valid-message" class="valid-feedback">
              <i aria-hidden="true" class="bi bi-check-circle me-1"></i>This name is available.
            </div>
          </div>
          <div id="example-valid-hint" class="form-text">required - example of a valid field</div>
        </div>
      </div>
      <p class="small text-body-secondary mt-4 mb-0">
        See the full flow, with an error summary and server checks, on the <a href="/index.cfm/forms">Forms</a> page.
      </p>
    </div>
  </section>

  <section id="errors" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="errors-heading">
    <div class="card-body p-4">
      <h2 id="errors-heading" class="h5 mb-1">Error Pages</h2>
      <p class="small text-body-secondary mb-4">Plain language, the likely cause, and a way forward.</p>
      <div class="row g-4">
        <cfloop array="#errorPages#" item="page">
          <div class="col-md-4">
            <div class="states-empty rounded-4 text-center p-4 h-100">
              <span class="forge-icon rounded-circle bg-#page.tone#-subtle text-#page.tone#-emphasis mb-3">
                <i aria-hidden="true" class="bi bi-#page.icon#"></i>
              </span>
              <div class="states-code fw-bold forge-gradient-text">#page.code#</div>
              <h3 class="h6">#encodeForHTML(page.title)#</h3>
              <p class="small text-body-secondary">#encodeForHTML(page.text)#</p>
              <a class="btn btn-sm btn-outline-secondary" href="/index.cfm">#encodeForHTML(page.action)#</a>
            </div>
          </div>
        </cfloop>
      </div>
    </div>
  </section>

  <section id="dialogs" class="card forge-card forge-card-static mb-4 states-section" aria-labelledby="dialogs-heading">
    <div class="card-body p-4">
      <h2 id="dialogs-heading" class="h5 mb-1">Dialogs</h2>
      <p class="small text-body-secondary mb-4">Destructive actions ask first. Focus stays inside the dialog and returns afterward.</p>
      <button type="button" class="btn btn-outline-danger" data-bs-toggle="modal" data-bs-target="##confirmDelete">
        <i aria-hidden="true" class="bi bi-trash me-1"></i>Delete Survey Studio
      </button>
    </div>
  </section>

</div>

<div class="modal fade" id="confirmDelete" tabindex="-1" aria-labelledby="confirmDeleteTitle" aria-describedby="confirmDeleteText" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content forge-card">
      <div class="modal-header border-0 pb-0">
        <h2 class="modal-title h5 d-flex align-items-center gap-2" id="confirmDeleteTitle">
          <span class="forge-icon forge-icon-sm rounded-circle bg-danger-subtle text-danger-emphasis">
            <i aria-hidden="true" class="bi bi-exclamation-triangle"></i>
          </span>
          Delete Survey Studio?
        </h2>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <p id="confirmDeleteText" class="text-body-secondary mb-0">
          This removes the record, its documents, and its history. You cannot undo this.
        </p>
      </div>
      <div class="modal-footer border-0">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-danger" data-confirm-delete>Delete record</button>
      </div>
    </div>
  </div>
</div>

<div class="toast-container position-fixed bottom-0 end-0 p-3" data-toast-stack></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="#assetUrl('/assets/js/states.js')#"></script>
</cfoutput>
