<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-ui-checks me-1"></i>Input Pattern
        </span>
        <h1 class="display-5 fw-bold mb-1">New Software Request</h1>
        <p class="text-body-secondary mb-0">
          Labeled fields, hints, live validation, and a server-side check that lists every problem.
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <div class="row g-4">

    <div class="col-lg-8">
      <form method="post" action="/index.cfm/forms/submit" novalidate data-forge-validate>
        <input type="hidden" name="csrfToken" value="#encodeForHTMLAttribute(csrfToken)#">

        <cfinclude template="/views/partials/error-summary.cfm">

        <cfloop array="#sections#" item="section" index="sectionIndex">
          <section class="card forge-card forge-card-static mb-4" aria-labelledby="section-#sectionIndex#">
            <div class="card-body p-4">
              <div class="d-flex align-items-center gap-3 mb-4">
                <span class="forge-icon rounded-3 bg-primary-subtle text-primary-emphasis">
                  <i aria-hidden="true" class="bi bi-#section.icon#"></i>
                </span>
                <div>
                  <h2 id="section-#sectionIndex#" class="h5 mb-0">
                    <span class="text-body-secondary fw-normal">#sectionIndex#.</span> #encodeForHTML(section.title)#
                  </h2>
                  <small class="text-body-secondary">#encodeForHTML(section.description)#</small>
                </div>
              </div>

              <div class="row g-4">
                <cfloop array="#section.fields#" item="field">
                  <cfinclude template="/views/partials/field.cfm">
                </cfloop>
              </div>
            </div>
          </section>
        </cfloop>

        <div class="d-flex flex-wrap justify-content-end gap-2">
          <button type="reset" class="btn btn-outline-secondary">
            <i aria-hidden="true" class="bi bi-arrow-counterclockwise me-1"></i>Reset
          </button>
          <button type="submit" class="btn btn-primary px-4">
            <i aria-hidden="true" class="bi bi-send me-1"></i>Submit request
          </button>
        </div>
      </form>
    </div>

    <aside class="col-lg-4" aria-label="About this request">
      <div class="forge-sticky d-flex flex-column gap-4">
        <section class="card forge-card forge-card-static" aria-labelledby="next-heading">
          <div class="card-body p-4">
            <h2 id="next-heading" class="h5 mb-3">What happens next</h2>
            <ol class="forge-steps list-unstyled mb-0">
              <li>
                <span class="forge-icon forge-icon-sm rounded-circle bg-primary-subtle text-primary-emphasis" aria-hidden="true">1</span>
                <div><div class="fw-semibold">Intake review</div><small class="text-body-secondary">Within 2 business days</small></div>
              </li>
              <li>
                <span class="forge-icon forge-icon-sm rounded-circle bg-info-subtle text-info-emphasis" aria-hidden="true">2</span>
                <div><div class="fw-semibold">Security and 508 assessment</div><small class="text-body-secondary">About 2 weeks</small></div>
              </li>
              <li>
                <span class="forge-icon forge-icon-sm rounded-circle bg-warning-subtle text-warning-emphasis" aria-hidden="true">3</span>
                <div><div class="fw-semibold">Procurement approval</div><small class="text-body-secondary">About 1 week</small></div>
              </li>
              <li>
                <span class="forge-icon forge-icon-sm rounded-circle bg-success-subtle text-success-emphasis" aria-hidden="true">4</span>
                <div><div class="fw-semibold">Provisioning</div><small class="text-body-secondary">Accounts and single sign-on</small></div>
              </li>
            </ol>
          </div>
        </section>

        <section class="card forge-card forge-card-static" aria-labelledby="tips-heading">
          <div class="card-body p-4">
            <h2 id="tips-heading" class="h5 mb-3">
              <i aria-hidden="true" class="bi bi-lightbulb text-warning-emphasis me-1"></i>Tips
            </h2>
            <ul class="small text-body-secondary mb-0 ps-3">
              <li class="mb-2">Fields are required unless the hint says optional.</li>
              <li class="mb-2">Choose the most sensitive data classification the application will hold.</li>
              <li>Ask the vendor for an Accessibility Conformance Report (VPAT) early.</li>
            </ul>
          </div>
        </section>
      </div>
    </aside>

  </div>

</div>

<script src="#assetUrl('/assets/js/forms.js')#"></script>
</cfoutput>
