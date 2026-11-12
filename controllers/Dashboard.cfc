component {

  function index() {

    return new forgecf.Layout().render(
      title = "Executive Dashboard",
      content = '
        <div class="py-4">

          <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
              <h1 class="display-5 fw-bold mb-1">Executive Dashboard</h1>
              <p class="text-body-secondary mb-0">
                KPI cards, metrics, and activity feeds.
              </p>
            </div>

            <a href="/index.cfm" class="btn btn-outline-secondary">
              Back to Showcase
            </a>
          </div>

          <div class="row g-4 mb-4">

            <div class="col-md-6 col-xl-3">
              <div class="card h-100">
                <div class="card-body">
                  <div class="text-body-secondary mb-2">Open Requests</div>
                  <h2 class="mb-0">147</h2>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-xl-3">
              <div class="card h-100">
                <div class="card-body">
                  <div class="text-body-secondary mb-2">Pending Reviews</div>
                  <h2 class="mb-0">23</h2>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-xl-3">
              <div class="card h-100">
                <div class="card-body">
                  <div class="text-body-secondary mb-2">Applications</div>
                  <h2 class="mb-0">58</h2>
                </div>
              </div>
            </div>

            <div class="col-md-6 col-xl-3">
              <div class="card h-100">
                <div class="card-body">
                  <div class="text-body-secondary mb-2">Active Users</div>
                  <h2 class="mb-0">412</h2>
                </div>
              </div>
            </div>

          </div>

        </div>
      '
    );

  }

}