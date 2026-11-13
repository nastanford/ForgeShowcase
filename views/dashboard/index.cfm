<cfoutput>
<div class="dashboard py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-lightning-charge-fill me-1"></i>Live Overview
        </span>
        <h1 class="display-5 fw-bold mb-1">Executive Dashboard</h1>
        <p class="text-body-secondary mb-0">
          KPI cards, metrics, and activity feeds &middot;
          Updated #dateFormat(now(), "mmm d, yyyy")# at #timeFormat(now(), "h:mm tt")#
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <section class="row g-4 mb-4" aria-label="Key metrics">
    <cfloop array="#kpis#" item="kpi">
      <cfset trendTone = kpi.favorable ? "success" : "danger">
      <cfset trendIcon = kpi.change GTE 0 ? "arrow-up-right" : "arrow-down-right">

      <div class="col-md-6 col-xl-3">
        <div class="card forge-card h-100">
          <div class="card-body p-4">
            <div class="d-flex justify-content-between align-items-start mb-3">
              <span class="forge-icon rounded-3 bg-#kpi.tone#-subtle text-#kpi.tone#-emphasis">
                <i aria-hidden="true" class="bi bi-#kpi.icon#"></i>
              </span>
              <span class="badge rounded-pill bg-#trendTone#-subtle text-#trendTone#-emphasis">
                <i aria-hidden="true" class="bi bi-#trendIcon#"></i> #abs(kpi.change)#%
                <span class="visually-hidden">
                  #kpi.change GTE 0 ? "increase" : "decrease"#, #kpi.favorable ? "favorable" : "needs attention"#
                </span>
              </span>
            </div>
            <div class="dashboard-stat-value fw-bold">#numberFormat(kpi.value)#</div>
            <div class="text-body-secondary">#encodeForHTML(kpi.label)#</div>
          </div>
        </div>
      </div>
    </cfloop>
  </section>

  <section class="row g-4 mb-4">

    <div class="col-xl-8">
      <div class="card forge-card h-100">
        <div class="card-body p-4">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <div>
              <h2 class="h5 mb-0">Request Volume</h2>
              <small class="text-body-secondary">Submitted vs. completed, last 6 months</small>
            </div>
          </div>
          <div class="dashboard-chart">
            <canvas
              id="requestTrendChart"
              role="img"
              aria-label="Line chart of requests submitted and completed per month"
              aria-describedby="requestTrendData"
              data-chart="#encodeForHTMLAttribute(serializeJSON(requestTrend))#"
            ></canvas>
          </div>

          <table id="requestTrendData" class="visually-hidden">
            <caption>Requests submitted and completed per month</caption>
            <thead>
              <tr>
                <th scope="col">Month</th>
                <th scope="col">Submitted</th>
                <th scope="col">Completed</th>
              </tr>
            </thead>
            <tbody>
              <cfloop from="1" to="#arrayLen(requestTrend.labels)#" index="i">
                <tr>
                  <th scope="row">#encodeForHTML(requestTrend.labels[i])#</th>
                  <td>#requestTrend.submitted[i]#</td>
                  <td>#requestTrend.completed[i]#</td>
                </tr>
              </cfloop>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <div class="col-xl-4">
      <div class="card forge-card h-100">
        <div class="card-body p-4">
          <h2 class="h5 mb-1">Request Status</h2>
          <small class="text-body-secondary d-block mb-4">Share of all requests</small>

          <cfloop array="#requestStatuses#" item="status">
            <div class="mb-3">
              <div class="d-flex justify-content-between small mb-1">
                <span id="status-#status.tone#">#encodeForHTML(status.label)#</span>
                <span class="text-body-secondary">#status.count# &middot; #status.percent#%</span>
              </div>
              <progress class="forge-meter forge-meter-#status.tone#" value="#status.percent#" max="100"
                aria-labelledby="status-#status.tone#">#status.percent#%</progress>
            </div>
          </cfloop>
        </div>
      </div>
    </div>

  </section>

  <section class="row g-4">

    <div class="col-lg-6">
      <div class="card forge-card h-100">
        <div class="card-body p-4">
          <h2 class="h5 mb-4">Recent Activity</h2>

          <ul class="dashboard-timeline list-unstyled mb-0">
            <cfloop array="#activity#" item="entry">
              <li class="d-flex gap-3">
                <span class="forge-icon forge-icon-sm rounded-circle bg-#entry.tone#-subtle text-#entry.tone#-emphasis">
                  <i aria-hidden="true" class="bi bi-#entry.icon#"></i>
                </span>
                <div class="flex-grow-1">
                  <div class="fw-semibold">#encodeForHTML(entry.text)#</div>
                  <small class="text-body-secondary">
                    #encodeForHTML(entry.detail)# &middot; #encodeForHTML(entry.time)#
                  </small>
                </div>
              </li>
            </cfloop>
          </ul>
        </div>
      </div>
    </div>

    <div class="col-lg-6">
      <div class="card forge-card h-100">
        <div class="card-body p-4">
          <h2 class="h5 mb-4">Pending Actions</h2>

          <ul class="list-unstyled mb-0">
            <cfloop array="#pendingActions#" item="action">
              <li class="dashboard-action d-flex justify-content-between align-items-center gap-3 rounded-3 p-3">
                <div>
                  <div class="fw-semibold">#encodeForHTML(action.title)#</div>
                  <small class="text-body-secondary">#encodeForHTML(action.due)#</small>
                </div>
                <span class="badge rounded-pill bg-#action.tone#-subtle text-#action.tone#-emphasis">
                  #encodeForHTML(action.priority)#
                </span>
              </li>
            </cfloop>
          </ul>
        </div>
      </div>
    </div>

  </section>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js"></script>
<script src="#assetUrl('/assets/js/dashboard.js')#"></script>
</cfoutput>
