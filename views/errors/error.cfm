<cfoutput>
<div class="py-5">
  <section class="forge-hero rounded-4 text-center px-4 py-5 mx-auto error-panel" aria-labelledby="error-heading">
    <span class="forge-icon detail-avatar rounded-circle bg-#error.tone#-subtle text-#error.tone#-emphasis mb-3">
      #ui.icon(error.icon)#
    </span>
    <div class="states-code fw-bold forge-gradient-text" aria-hidden="true">#error.status#</div>
    <h1 id="error-heading" class="h3 mb-2">#e(error.title)#</h1>
    <p class="text-body-secondary mb-4">#e(error.message)#</p>

    <cfif len(error.detail)>
      <pre class="error-detail text-start small rounded-3 p-3 mb-4"><code>#e(error.detail)#</code></pre>
    </cfif>

    #ui.button("Go to the showcase", "primary", "/index.cfm", "house")#
  </section>
</div>
</cfoutput>
