<!--- Shared success page. Expects `submission` with heading, message, reference, submittedAt, summary, againUrl, againLabel. --->
<cfoutput>
<div class="py-4">

  <section class="forge-hero rounded-4 text-center px-4 py-5 mb-4" aria-labelledby="confirmation-heading">
    <span class="forge-icon detail-avatar rounded-circle bg-success-subtle text-success-emphasis mb-3">
      <i aria-hidden="true" class="bi bi-check-lg"></i>
    </span>
    <h1 id="confirmation-heading" class="display-6 fw-bold mb-2">#encodeForHTML(submission.heading)#</h1>
    <p class="lead text-body-secondary mb-3">
      #encodeForHTML(submission.message)#
    </p>
    <span class="badge rounded-pill text-bg-primary fs-6">Reference #encodeForHTML(submission.reference)#</span>
  </section>

  <div class="row justify-content-center">
    <div class="col-lg-8">
      <section class="card forge-card forge-card-static mb-4" aria-labelledby="summary-heading">
        <div class="card-body p-4">
          <h2 id="summary-heading" class="h5 mb-1">Summary</h2>
          <small class="text-body-secondary d-block mb-3">
            Submitted #dateFormat(submission.submittedAt, "mmm d, yyyy")# at #timeFormat(submission.submittedAt, "h:mm tt")#
          </small>
          <dl class="detail-list mb-0">
            <cfloop array="#submission.summary#" item="row">
              <div>
                <dt>#encodeForHTML(row.label)#</dt>
                <dd>#encodeForHTML(row.value)#</dd>
              </div>
            </cfloop>
          </dl>
        </div>
      </section>

      <div class="d-flex flex-wrap justify-content-center gap-2">
        <a href="#encodeForHTMLAttribute(submission.againUrl)#" class="btn btn-primary">
          <i aria-hidden="true" class="bi bi-plus-lg me-1"></i>#encodeForHTML(submission.againLabel)#
        </a>
        <a href="/index.cfm" class="btn btn-outline-secondary">
          <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
        </a>
      </div>
    </div>
  </div>

</div>
</cfoutput>
