component {

  function index() {

    return new forgecf.Layout().render(
      title = "ForgeShowcase",
      content = '
        <div class="py-5">

          <div class="mb-5 text-center">
            <h1 class="display-3 fw-bold">ForgeShowcase</h1>

            <p class="lead">
              Showcasing ForgeUI application patterns built with ForgeCF.
            </p>

            <div class="mt-4">
              <span class="badge bg-primary me-2">ForgeCF</span>
              <span class="badge bg-success me-2">ForgeUI</span>
              <span class="badge bg-secondary me-2">Bootstrap 5</span>
              <span class="badge bg-info text-dark me-2">HTMX</span>
              <span class="badge bg-warning text-dark">SortableJS</span>
            </div>
          </div>

          <h2 class="mb-4">Application Patterns</h2>

          <div class="row g-4">

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Executive Dashboard</h5>
                  <p class="card-text small text-body-secondary">
                    KPI cards, metrics, and activity feeds.
                  </p>
                  <a href="index.cfm/dashboard" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Data Grid</h5>
                  <p class="card-text small text-body-secondary">
                    Search, filtering, sorting, and pagination.
                  </p>
                  <a href="index.cfm/datagrid" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Record Detail</h5>
                  <p class="card-text small text-body-secondary">
                    Detail pages with tabs, badges, and actions.
                  </p>
                  <a href="index.cfm/detail" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Forms</h5>
                  <p class="card-text small text-body-secondary">
                    Modern forms with validation and rich controls.
                  </p>
                  <a href="index.cfm/forms" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Wizard</h5>
                  <p class="card-text small text-body-secondary">
                    Multi-step workflows with progress tracking and guided user input.
                  </p>
                  <a href="index.cfm/wizard" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Kaban</h5>
                  <p class="card-text small text-body-secondary">
                    Drag-and-drop task management using workflow columns and status lanes.
                  </p>
                  <a href="index.cfm/kaban" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">Administration</h5>
                  <p class="card-text small text-body-secondary">
                    User management, role assignments, permissions, and system settings.
                  </p>
                  <a href="index.cfm/admin" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-lg-3">
              <div class="card h-100">
                <div class="card-body">
                  <h5 class="card-title">States and Alerts</h5>
                  <p class="card-text small text-body-secondary">
                    Empty states, loading indicators, notifications, validation, and errors.
                  </p>
                  <a href="index.cfm/states" class="btn btn-primary">
                    View Pattern
                  </a>
                </div>
              </div>
            </div>


          </div>

        </div>
      '
    );

  }

}