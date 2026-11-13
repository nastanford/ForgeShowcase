<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 text-center px-4 py-5 mb-5">
    <span class="badge rounded-pill text-bg-primary mb-3">
      <i aria-hidden="true" class="bi bi-stars me-1"></i>Design System Showcase
    </span>
    <h1 class="display-3 fw-bold forge-gradient-text mb-3">ForgeShowcase</h1>
    <p class="lead text-body-secondary mx-auto mb-4 home-lead">
      Showcasing ForgeUI application patterns built with ForgeCF.
    </p>

    <div class="d-flex flex-wrap justify-content-center gap-2">
      <span class="badge rounded-pill bg-primary-subtle text-primary-emphasis">ForgeCF</span>
      <span class="badge rounded-pill bg-success-subtle text-success-emphasis">ForgeUI</span>
      <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis">Bootstrap 5</span>
      <span class="badge rounded-pill bg-info-subtle text-info-emphasis">HTMX</span>
      <span class="badge rounded-pill bg-warning-subtle text-warning-emphasis">SortableJS</span>
    </div>
  </header>

  <h2 class="h3 mb-4">Application Patterns</h2>

  <section class="row g-4" aria-label="Application patterns">
    <cfloop array="#patterns#" item="pattern">
      <div class="col-md-6 col-xl-3">
        <div class="card forge-card h-100">
          <div class="card-body p-4 d-flex flex-column">
            <span class="forge-icon rounded-3 bg-#pattern.tone#-subtle text-#pattern.tone#-emphasis mb-3">
              <i aria-hidden="true" class="bi bi-#pattern.icon#"></i>
            </span>
            <h3 class="h5 card-title">#encodeForHTML(pattern.title)#</h3>
            <p class="card-text small text-body-secondary flex-grow-1">
              #encodeForHTML(pattern.description)#
            </p>
            <a href="/index.cfm/#encodeForHTMLAttribute(pattern.slug)#" class="stretched-link fw-semibold text-decoration-none">
              View Pattern<span class="visually-hidden">: #encodeForHTML(pattern.title)#</span>
              <i aria-hidden="true" class="bi bi-arrow-right ms-1"></i>
            </a>
          </div>
        </div>
      </div>
    </cfloop>
  </section>

</div>
</cfoutput>
