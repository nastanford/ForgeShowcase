<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-signpost-split me-1"></i>Workflow Pattern
        </span>
        <h1 class="display-5 fw-bold mb-1">Onboard an Application</h1>
        <p class="text-body-secondary mb-0">
          A guided, multi-step workflow with progress tracking, per-step validation, and a final review.
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <div class="row justify-content-center">
    <div class="col-xl-10">

      <nav class="card forge-card forge-card-static mb-4" aria-label="Wizard progress">
        <div class="card-body p-4">
          <ol class="forge-stepper list-unstyled mb-3">
            <cfloop array="#steps#" item="step" index="stepIndex">
              <li class="forge-stepper-item" data-stepper-item="#stepIndex#">
                <span class="forge-stepper-marker" aria-hidden="true">
                  <span class="forge-stepper-number">#stepIndex#</span>
                  <i class="bi bi-check-lg forge-stepper-check"></i>
                </span>
                <span class="forge-stepper-label">
                  <span class="fw-semibold d-block">#encodeForHTML(step.title)#</span>
                  <small class="text-body-secondary d-none d-md-block">#encodeForHTML(step.description)#</small>
                  <span class="visually-hidden" data-stepper-state></span>
                </span>
              </li>
            </cfloop>
          </ol>
          <div class="d-flex justify-content-between small text-body-secondary mb-1">
            <span id="wizard-progress-label" data-wizard-progress-text>Step 1 of #arrayLen(steps)#</span>
            <span data-wizard-progress-percent aria-hidden="true">25%</span>
          </div>
          <progress class="forge-meter forge-meter-primary" value="1" max="#arrayLen(steps)#"
            aria-labelledby="wizard-progress-label" data-wizard-progress></progress>
        </div>
      </nav>

      <form method="post" action="/index.cfm/wizard/submit" novalidate data-forge-validate data-wizard data-start-step="#startStep#">
        <input type="hidden" name="csrfToken" value="#encodeForHTMLAttribute(csrfToken)#">

        <cfinclude template="/views/partials/error-summary.cfm">

        <cfloop array="#steps#" item="step" index="stepIndex">
          <section class="card forge-card forge-card-static mb-4" data-wizard-step="#stepIndex#" aria-labelledby="step-#stepIndex#-heading">
            <div class="card-body p-4 p-lg-5">
              <div class="d-flex align-items-center gap-3 mb-4">
                <span class="forge-icon rounded-3 bg-primary-subtle text-primary-emphasis">
                  <i aria-hidden="true" class="bi bi-#step.icon#"></i>
                </span>
                <div>
                  <h2 id="step-#stepIndex#-heading" class="h4 mb-0" tabindex="-1">
                    <span class="text-body-secondary fw-normal">Step #stepIndex#:</span> #encodeForHTML(step.title)#
                  </h2>
                  <small class="text-body-secondary">#encodeForHTML(step.description)#</small>
                </div>
              </div>

              <cfif structKeyExists(step, "review")>
                <div class="row g-3 mb-4" data-wizard-review>
                  <p class="text-body-secondary mb-0">Your answers appear here when you reach this step.</p>
                </div>
              </cfif>

              <div class="row g-4">
                <cfloop array="#step.fields#" item="field">
                  <cfinclude template="/views/partials/field.cfm">
                </cfloop>
              </div>
            </div>

            <div class="card-footer bg-transparent d-flex justify-content-between gap-2 px-4 py-3" data-wizard-nav hidden>
              <cfif stepIndex GT 1>
                <button type="button" class="btn btn-outline-secondary" data-wizard-back>
                  <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back
                </button>
              <cfelse>
                <span></span>
              </cfif>
              <cfif stepIndex LT arrayLen(steps)>
                <button type="button" class="btn btn-primary" data-wizard-next>
                  Continue to #encodeForHTML(steps[stepIndex + 1].title)#<i aria-hidden="true" class="bi bi-arrow-right ms-1"></i>
                </button>
              <cfelse>
                <button type="submit" class="btn btn-success px-4">
                  <i aria-hidden="true" class="bi bi-check2-circle me-1"></i>Submit
                </button>
              </cfif>
            </div>
          </section>
        </cfloop>

        <noscript>
          <div class="d-flex justify-content-end">
            <button type="submit" class="btn btn-success px-4">Submit</button>
          </div>
        </noscript>
      </form>

      <p class="visually-hidden" aria-live="polite" data-wizard-announcer></p>
    </div>
  </div>

</div>

<script src="#assetUrl('/assets/js/forms.js')#"></script>
<script src="#assetUrl('/assets/js/wizard.js')#"></script>
</cfoutput>
