<cfscript>
  // Same avatar color rule as the data grid, so a record keeps its color across pages.
  avatarTones = ["primary", "info", "success", "warning", "danger"];
  tone = avatarTones[(record.id mod arrayLen(avatarTones)) + 1];

  fields = [
    { label = "Vendor", value = record.vendor },
    { label = "Business area", value = record.category },
    { label = "Business owner", value = record.owner },
    { label = "Hosting", value = record.hosting },
    { label = "Authentication", value = record.authentication },
    { label = "Data classification", value = record.classification },
    { label = "Go-live date", value = dateFormat(record.goLive, "mmm d, yyyy") },
    { label = "Contract renewal", value = dateFormat(contract.finish, "mmm d, yyyy") },
    { label = "Last updated", value = dateFormat(record.updated, "mmm d, yyyy") }
  ];
</cfscript>
<cfoutput>
<div class="py-4">

  <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-3">
    <nav aria-label="Breadcrumb">
      <ol class="breadcrumb mb-0">
        <li class="breadcrumb-item"><a href="/index.cfm">Showcase</a></li>
        <li class="breadcrumb-item"><a href="/index.cfm/datagrid">Application Inventory</a></li>
        <li class="breadcrumb-item active" aria-current="page">#encodeForHTML(record.name)#</li>
      </ol>
    </nav>

    <nav class="detail-pager d-flex gap-2" aria-label="Browse records">
      <cfif structIsEmpty(neighbors.previous)>
        <span class="btn btn-sm btn-outline-secondary disabled" aria-disabled="true">
          <i aria-hidden="true" class="bi bi-chevron-left me-1"></i>Previous
        </span>
      <cfelse>
        <a class="btn btn-sm btn-outline-secondary" href="/index.cfm/detail/#neighbors.previous.id#">
          <i aria-hidden="true" class="bi bi-chevron-left me-1"></i>Previous<span class="visually-hidden"> record: #encodeForHTML(neighbors.previous.name)#</span>
        </a>
      </cfif>
      <cfif structIsEmpty(neighbors.next)>
        <span class="btn btn-sm btn-outline-secondary disabled" aria-disabled="true">
          Next<i aria-hidden="true" class="bi bi-chevron-right ms-1"></i>
        </span>
      <cfelse>
        <a class="btn btn-sm btn-outline-secondary" href="/index.cfm/detail/#neighbors.next.id#">
          Next<span class="visually-hidden"> record: #encodeForHTML(neighbors.next.name)#</span><i aria-hidden="true" class="bi bi-chevron-right ms-1"></i>
        </a>
      </cfif>
    </nav>
  </div>

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-start gap-4">
      <div class="d-flex flex-wrap align-items-center gap-4">
        <span aria-hidden="true" class="forge-icon detail-avatar rounded-4 fw-bold bg-#tone#-subtle text-#tone#-emphasis">#encodeForHTML(left(record.name, 1))#</span>
        <div>
          <div class="d-flex flex-wrap gap-2 mb-2">
            <span class="badge rounded-pill text-bg-primary">
              <i aria-hidden="true" class="bi bi-card-text me-1"></i>#encodeForHTML(record.code)#
            </span>
            <span class="badge rounded-pill bg-#record.statusTone#-subtle text-#record.statusTone#-emphasis">
              <span class="visually-hidden">Status: </span>#encodeForHTML(record.status)#
            </span>
            <span class="badge rounded-pill bg-#record.riskTone#-subtle text-#record.riskTone#-emphasis">
              #encodeForHTML(record.risk)# risk
            </span>
          </div>
          <h1 class="display-5 fw-bold mb-1">#encodeForHTML(record.name)#</h1>
          <p class="text-body-secondary mb-0">
            #encodeForHTML(record.vendor)# &middot; #encodeForHTML(record.category)# &middot; Owned by #encodeForHTML(record.owner)#
          </p>
        </div>
      </div>

      <div class="detail-actions d-flex flex-wrap gap-2">
        <button type="button" class="btn btn-outline-secondary" data-detail-action="share">
          <i aria-hidden="true" class="bi bi-link-45deg me-1"></i>Copy link
        </button>
        <button type="button" class="btn btn-outline-secondary" data-detail-action="print">
          <i aria-hidden="true" class="bi bi-printer me-1"></i>Print
        </button>
        <button type="button" class="btn btn-primary" data-detail-action="notify"
          data-message="Editing opens in the Forms pattern, which is coming soon.">
          <i aria-hidden="true" class="bi bi-pencil-square me-1"></i>Edit record
        </button>
      </div>
    </div>

    <dl class="detail-meta d-flex flex-wrap gap-4 mt-4 pt-4 mb-0">
      <div>
        <dt>Business area</dt>
        <dd>#encodeForHTML(record.category)#</dd>
      </div>
      <div>
        <dt>Hosting</dt>
        <dd>#encodeForHTML(record.hosting)#</dd>
      </div>
      <div>
        <dt>Data classification</dt>
        <dd><i aria-hidden="true" class="bi bi-lock me-1"></i>#encodeForHTML(record.classification)#</dd>
      </div>
      <div>
        <dt>Last updated</dt>
        <dd>#dateFormat(record.updated, "mmm d, yyyy")#</dd>
      </div>
    </dl>
  </header>

  <section class="row g-4 mb-4" aria-label="Key metrics">
    <cfloop array="#metrics#" item="metric" index="i">
      <div class="col-md-6 col-xl-3">
        <div class="card forge-card h-100">
          <div class="card-body p-4">
            <span class="forge-icon rounded-3 bg-#metric.tone#-subtle text-#metric.tone#-emphasis mb-3">
              <i aria-hidden="true" class="bi bi-#metric.icon#"></i>
            </span>
            <div class="dashboard-stat-value fw-bold">#encodeForHTML(metric.value)#</div>
            <div id="metric-#i#" class="text-body-secondary">#encodeForHTML(metric.label)#</div>
            <small class="text-body-secondary">#encodeForHTML(metric.detail)#</small>
            <cfif structKeyExists(metric, "meter")>
              <progress class="forge-meter forge-meter-#metric.meter.tone# mt-3" value="#metric.meter.value#" max="100"
                aria-labelledby="metric-#i#">#metric.meter.value#%</progress>
            </cfif>
          </div>
        </div>
      </div>
    </cfloop>
  </section>

  <div class="row g-4">

    <div class="col-xl-8">
      <section class="card forge-card forge-card-static" aria-label="Record information">
        <div class="card-header bg-transparent px-4 pt-3 pb-0">
          <ul class="nav nav-underline forge-tabs" role="tablist">
            <li class="nav-item" role="presentation">
              <button class="nav-link active" id="tab-overview" data-bs-toggle="tab" data-bs-target="##pane-overview"
                type="button" role="tab" aria-controls="pane-overview" aria-selected="true">
                <i aria-hidden="true" class="bi bi-info-circle me-1"></i>Overview
              </button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link" id="tab-compliance" data-bs-toggle="tab" data-bs-target="##pane-compliance"
                type="button" role="tab" aria-controls="pane-compliance" aria-selected="false" tabindex="-1">
                <i aria-hidden="true" class="bi bi-shield-check me-1"></i>Compliance
                <span class="badge rounded-pill bg-#compliance.tone#-subtle text-#compliance.tone#-emphasis ms-1">
                  #compliance.complete#/#compliance.total#<span class="visually-hidden"> controls complete</span>
                </span>
              </button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link" id="tab-activity" data-bs-toggle="tab" data-bs-target="##pane-activity"
                type="button" role="tab" aria-controls="pane-activity" aria-selected="false" tabindex="-1">
                <i aria-hidden="true" class="bi bi-clock-history me-1"></i>Activity
              </button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link" id="tab-documents" data-bs-toggle="tab" data-bs-target="##pane-documents"
                type="button" role="tab" aria-controls="pane-documents" aria-selected="false" tabindex="-1">
                <i aria-hidden="true" class="bi bi-folder2-open me-1"></i>Documents
                <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis ms-1">#arrayLen(documents)#</span>
              </button>
            </li>
          </ul>
        </div>

        <div class="tab-content">

          <div class="tab-pane fade show active p-4" id="pane-overview" role="tabpanel" aria-labelledby="tab-overview" tabindex="0">
            <h2 class="h5 mb-2">About this application</h2>
            <p class="text-body-secondary mb-4">#encodeForHTML(record.description)#</p>

            <dl class="detail-fields mb-4">
              <cfloop array="#fields#" item="field">
                <div class="detail-field rounded-3">
                  <dt>#encodeForHTML(field.label)#</dt>
                  <dd>#encodeForHTML(field.value)#</dd>
                </div>
              </cfloop>
            </dl>

            <h3 class="h6 mb-2" id="utilization-label">License utilization</h3>
            <div class="d-flex align-items-center gap-3">
              <progress class="forge-meter forge-meter-primary" value="#usage.utilization#" max="100"
                aria-labelledby="utilization-label" aria-describedby="utilization-detail">#usage.utilization#%</progress>
              <span id="utilization-detail" class="small text-body-secondary text-nowrap">
                #usage.utilization#% &middot; #numberFormat(usage.users)# of #numberFormat(usage.seats)# seats
              </span>
            </div>
          </div>

          <div class="tab-pane fade p-4" id="pane-compliance" role="tabpanel" aria-labelledby="tab-compliance" tabindex="0">
            <div class="d-flex flex-wrap align-items-center gap-4 mb-4">
              <div>
                <div class="dashboard-stat-value fw-bold">#compliance.score#%</div>
                <h2 id="compliance-score-label" class="h6 fw-normal text-body-secondary mb-0">Compliance score</h2>
              </div>
              <div class="flex-grow-1">
                <progress class="forge-meter forge-meter-#compliance.tone#" value="#compliance.score#" max="100"
                  aria-labelledby="compliance-score-label">#compliance.score#%</progress>
                <ul class="list-inline small text-body-secondary mt-2 mb-0">
                  <li class="list-inline-item me-3"><i aria-hidden="true" class="bi bi-check-circle-fill text-success-emphasis me-1"></i>#compliance.complete# complete</li>
                  <li class="list-inline-item me-3"><i aria-hidden="true" class="bi bi-hourglass-split text-warning-emphasis me-1"></i>#compliance.inProgress# in progress</li>
                  <li class="list-inline-item"><i aria-hidden="true" class="bi bi-circle me-1"></i>#compliance.pending# not started</li>
                </ul>
              </div>
            </div>

            <ul class="list-unstyled mb-0" aria-label="Compliance controls">
              <cfloop array="#compliance.items#" item="control">
                <li class="dashboard-action d-flex align-items-center gap-3 rounded-3 p-3">
                  <span class="forge-icon forge-icon-sm rounded-circle bg-#control.tone#-subtle text-#control.tone#-emphasis">
                    <i aria-hidden="true" class="bi bi-#control.icon#"></i>
                  </span>
                  <div class="flex-grow-1">
                    <div class="fw-semibold">#encodeForHTML(control.title)#</div>
                    <small class="text-body-secondary">
                      #encodeForHTML(control.detail)# &middot; #control.dateLabel# #dateFormat(control.date, "mmm d, yyyy")#
                    </small>
                  </div>
                  <span class="badge rounded-pill bg-#control.tone#-subtle text-#control.tone#-emphasis">#encodeForHTML(control.label)#</span>
                </li>
              </cfloop>
            </ul>
          </div>

          <div class="tab-pane fade p-4" id="pane-activity" role="tabpanel" aria-labelledby="tab-activity" tabindex="0">
            <h2 class="h5 mb-4">Record history</h2>
            <ul class="dashboard-timeline list-unstyled mb-0">
              <cfloop array="#activity#" item="entry">
                <li class="d-flex gap-3">
                  <span class="forge-icon forge-icon-sm rounded-circle bg-#entry.tone#-subtle text-#entry.tone#-emphasis">
                    <i aria-hidden="true" class="bi bi-#entry.icon#"></i>
                  </span>
                  <div class="flex-grow-1">
                    <div class="fw-semibold">#encodeForHTML(entry.text)#</div>
                    <small class="text-body-secondary">
                      #encodeForHTML(entry.detail)# &middot; #dateFormat(entry.date, "mmm d, yyyy")#
                    </small>
                  </div>
                </li>
              </cfloop>
            </ul>
          </div>

          <div class="tab-pane fade" id="pane-documents" role="tabpanel" aria-labelledby="tab-documents" tabindex="0">
            <h2 class="h5 px-4 pt-4 mb-3">Supporting documents</h2>
            <div class="table-responsive">
              <table class="table align-middle forge-grid mb-0">
                <caption class="visually-hidden">Documents attached to #encodeForHTML(record.name)#</caption>
                <thead>
                  <tr>
                    <th scope="col" class="ps-4">Document</th>
                    <th scope="col">Type</th>
                    <th scope="col" class="text-end">Size</th>
                    <th scope="col" class="pe-4">Updated</th>
                  </tr>
                </thead>
                <tbody>
                  <cfloop array="#documents#" item="doc">
                    <tr>
                      <th scope="row" class="fw-semibold ps-4">
                        <i aria-hidden="true" class="bi bi-#doc.icon# text-primary-emphasis me-2"></i>#encodeForHTML(doc.name)#
                      </th>
                      <td><span class="badge bg-secondary-subtle text-secondary-emphasis">#encodeForHTML(doc.type)#</span></td>
                      <td class="text-end text-nowrap">#encodeForHTML(doc.size)#</td>
                      <td class="pe-4 text-nowrap">#dateFormat(doc.date, "mmm d, yyyy")#</td>
                    </tr>
                  </cfloop>
                </tbody>
              </table>
            </div>
          </div>

        </div>
      </section>
    </div>

    <div class="col-xl-4 d-flex flex-column gap-4">

      <section class="card forge-card forge-card-static" aria-labelledby="contract-heading">
        <div class="card-body p-4">
          <div class="d-flex justify-content-between align-items-start gap-3 mb-3">
            <div>
              <h2 id="contract-heading" class="h5 mb-1">Contract &amp; Renewal</h2>
              <small class="text-body-secondary">#encodeForHTML(contract.number)#</small>
            </div>
            <span class="forge-icon rounded-3 bg-primary-subtle text-primary-emphasis">
              <i aria-hidden="true" class="bi bi-calendar-check"></i>
            </span>
          </div>

          <div class="small text-body-secondary">Renews on</div>
          <div class="h3 fw-bold mb-2">#dateFormat(contract.finish, "mmm d, yyyy")#</div>
          <span class="badge rounded-pill bg-#contract.tone#-subtle text-#contract.tone#-emphasis">
            <i aria-hidden="true" class="bi bi-clock me-1"></i>#numberFormat(contract.daysRemaining)# days remaining
          </span>

          <div class="d-flex justify-content-between small mt-4 mb-1">
            <span id="contract-term-label">Term elapsed</span>
            <span class="text-body-secondary">#contract.elapsed#%</span>
          </div>
          <progress class="forge-meter forge-meter-primary" value="#contract.elapsed#" max="100"
            aria-labelledby="contract-term-label">#contract.elapsed#%</progress>

          <dl class="detail-list mt-3 mb-0">
            <div>
              <dt>Annual value</dt>
              <dd>$#numberFormat(usage.annualCost)#</dd>
            </div>
            <div>
              <dt>Term start</dt>
              <dd>#dateFormat(contract.start, "mmm d, yyyy")#</dd>
            </div>
            <div>
              <dt>Term length</dt>
              <dd>#contract.months# months</dd>
            </div>
            <div>
              <dt>Auto-renew</dt>
              <dd>#contract.autoRenew ? "Yes" : "No"#</dd>
            </div>
          </dl>
        </div>
      </section>

      <section class="card forge-card forge-card-static" aria-labelledby="people-heading">
        <div class="card-body p-4">
          <h2 id="people-heading" class="h5 mb-3">People</h2>
          <ul class="list-unstyled mb-0">
            <cfloop array="#contacts#" item="contact" index="i">
              <cfset contactTone = avatarTones[((record.id + i) mod arrayLen(avatarTones)) + 1]>
              <li class="detail-contact d-flex align-items-center gap-3">
                <span aria-hidden="true" class="forge-icon forge-icon-sm rounded-circle small fw-semibold bg-#contactTone#-subtle text-#contactTone#-emphasis">#encodeForHTML(contact.initials)#</span>
                <div class="min-w-0">
                  <div class="fw-semibold">#encodeForHTML(contact.name)#</div>
                  <small class="text-body-secondary d-block">#encodeForHTML(contact.role)#</small>
                  <a class="small text-break" href="mailto:#encodeForHTMLAttribute(contact.email)#">#encodeForHTML(contact.email)#</a>
                </div>
              </li>
            </cfloop>
          </ul>
        </div>
      </section>

      <section class="card forge-card forge-card-static" aria-labelledby="related-heading">
        <div class="card-body p-4">
          <h2 id="related-heading" class="h5 mb-1">Related Applications</h2>
          <small class="text-body-secondary d-block mb-3">Also provided by #encodeForHTML(record.vendor)#</small>

          <cfif arrayLen(related)>
            <ul class="list-unstyled mb-0">
              <cfloop array="#related#" item="peer">
                <li class="dashboard-action d-flex justify-content-between align-items-center gap-3 rounded-3 p-3">
                  <a class="fw-semibold" href="/index.cfm/detail/#peer.id#">#encodeForHTML(peer.name)#</a>
                  <span class="badge rounded-pill bg-#peer.statusTone#-subtle text-#peer.statusTone#-emphasis">
                    <span class="visually-hidden">Status: </span>#encodeForHTML(peer.status)#
                  </span>
                </li>
              </cfloop>
            </ul>
          <cfelse>
            <p class="text-body-secondary mb-0">No other applications from this vendor.</p>
          </cfif>
        </div>
      </section>

    </div>

  </div>

</div>

<div class="toast-container position-fixed bottom-0 end-0 p-3">
  <div id="detailToast" class="toast" role="status" aria-live="polite" aria-atomic="true">
    <div class="d-flex">
      <div class="toast-body" data-toast-message></div>
      <button type="button" class="btn-close me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="#assetUrl('/assets/js/detail.js')#"></script>
</cfoutput>
