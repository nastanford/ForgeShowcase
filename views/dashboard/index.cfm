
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
            <h2 class="mb-0">
              <cfoutput>#openRequests#</cfoutput>
            </h2>
        </div>
        </div>
    </div>

    <div class="col-md-6 col-xl-3">
        <div class="card h-100">
        <div class="card-body">
            <div class="text-body-secondary mb-2">Pending Reviews</div>
            <h2 class="mb-0">
              <cfoutput>#pendingReviews#</cfoutput>
            </h2>
        </div>
        </div>
    </div>

    <div class="col-md-6 col-xl-3">
        <div class="card h-100">
        <div class="card-body">
            <div class="text-body-secondary mb-2">Applications</div>
            <h2 class="mb-0">
              <cfoutput>#applications#</cfoutput>
            </h2>
        </div>
        </div>
    </div>

    <div class="col-md-6 col-xl-3">
        <div class="card h-100">
        <div class="card-body">
            <div class="text-body-secondary mb-2">Active Users</div>
            <h2 class="mb-0">
              <cfoutput>#activeUsers#</cfoutput>
            </h2>
        </div>
        </div>
    </div>

    </div>

    <div class="row g-4">

    <div class="col-lg-6">
        <div class="card h-100">
        <div class="card-body">
            <h4 class="card-title mb-3">Recent Activity</h4>

            <ul class="list-group list-group-flush">
            <li class="list-group-item">
                Risk assessment completed
            </li>
            <li class="list-group-item">
                New application submitted
            </li>
            <li class="list-group-item">
                Owner assigned to software record
            </li>
            <li class="list-group-item">
                Procurement review approved
            </li>
            </ul>

        </div>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="card h-100">
        <div class="card-body">
            <h4 class="card-title mb-3">Pending Actions</h4>

            <ul class="list-group list-group-flush">
            <li class="list-group-item">
                Review SaaS request ##1042
            </li>
            <li class="list-group-item">
                Approve security assessment
            </li>
            <li class="list-group-item">
                Complete vendor questionnaire
            </li>
            <li class="list-group-item">
                Assign application owner
            </li>
            </ul>

        </div>
        </div>
    </div>

    </div>

</div>
