<cfscript>
  columns = [
    { key = "name", label = "Application", align = "start" },
    { key = "owner", label = "Owner", align = "start" },
    { key = "status", label = "Status", align = "start" },
    { key = "risk", label = "Risk", align = "start" },
    { key = "users", label = "Users", align = "end" },
    { key = "updated", label = "Updated", align = "start" }
  ];
  avatarTones = ["primary", "info", "success", "warning", "danger"];
  sortLabel = "";

  for (column in columns)
  {
    if (column.key == grid.sort)
    {
      sortLabel = column.label;
    }
  }

  pageStart = max(1, min(grid.page - 2, grid.pages - 4));
  pageEnd = min(grid.pages, pageStart + 4);
</cfscript>
<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-table me-1"></i>Data Pattern
        </span>
        <h1 class="display-5 fw-bold mb-1">Data Grid</h1>
        <p class="text-body-secondary mb-0">
          Search, filtering, sorting, and pagination. The state lives in the URL, so every view can be shared or bookmarked.
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <section class="card forge-card forge-card-static mb-4" aria-labelledby="inventory-heading">

    <div class="card-body p-4">
      <div class="d-flex flex-wrap justify-content-between align-items-start gap-3 mb-4">
        <div>
          <h2 id="inventory-heading" class="h5 mb-1">Application Inventory</h2>
          <small class="text-body-secondary">Software owned across the organization</small>
        </div>

        <form method="get" action="/index.cfm/datagrid" role="search" class="flex-grow-1 grid-search">
          <cfif len(grid.status)>
            <input type="hidden" name="status" value="#encodeForHTMLAttribute(grid.status)#">
          </cfif>
          <cfif grid.sort != "name" || grid.dir != "asc">
            <input type="hidden" name="sort" value="#encodeForHTMLAttribute(grid.sort)#">
            <input type="hidden" name="dir" value="#encodeForHTMLAttribute(grid.dir)#">
          </cfif>

          <label for="grid-search" class="visually-hidden">Search applications</label>
          <div class="input-group">
            <span class="input-group-text"><i aria-hidden="true" class="bi bi-search"></i></span>
            <input
              type="search"
              id="grid-search"
              name="q"
              class="form-control"
              value="#encodeForHTMLAttribute(grid.q)#"
              maxlength="100"
              autocomplete="off"
              aria-describedby="grid-search-help"
              placeholder="Search applications"
            >
            <button type="submit" class="btn btn-primary">Search</button>
            <cfif len(grid.q)>
              <a href="#encodeForHTMLAttribute(link({ q = "", page = 1 }))#" class="btn btn-outline-secondary">Clear</a>
            </cfif>
          </div>
          <div id="grid-search-help" class="form-text">optional - search by application, vendor, or owner</div>
        </form>
      </div>

      <nav class="d-flex flex-wrap gap-2" aria-label="Filter by status">
        <a href="#encodeForHTMLAttribute(link({ status = "", page = 1 }))#"
          class="btn btn-sm rounded-pill #grid.status == '' ? 'btn-primary' : 'btn-outline-secondary'#"
          #grid.status == "" ? 'aria-current="true"' : ""#>
          All <span class="fw-bold">#grid.searchTotal#</span>
        </a>
        <cfloop array="#grid.statusCounts#" item="chip">
          <cfset isChipActive = grid.status == chip.label>
          <a href="#encodeForHTMLAttribute(link({ status = chip.label, page = 1 }))#"
            class="btn btn-sm rounded-pill #isChipActive ? 'btn-primary' : 'btn-outline-secondary'#"
            #isChipActive ? 'aria-current="true"' : ""#>
            #encodeForHTML(chip.label)# <span class="fw-bold">#chip.count#</span>
          </a>
        </cfloop>
      </nav>
    </div>

    <cfif arrayLen(grid.rows)>
      <div class="table-responsive" tabindex="0" role="region" aria-labelledby="inventory-heading">
        <table class="table table-hover align-middle forge-grid mb-0">
          <caption class="visually-hidden">
            Application inventory, sorted by #encodeForHTML(sortLabel)# #grid.dir == "asc" ? "ascending" : "descending"#.
            Showing #grid.from# to #grid.to# of #grid.total#.
          </caption>
          <thead>
            <tr>
              <cfloop array="#columns#" item="column">
                <cfset isSorted = grid.sort == column.key>
                <cfset nextDir = isSorted && grid.dir == "asc" ? "desc" : "asc">
                <th scope="col" class="text-#column.align# ps-4"
                  #isSorted ? 'aria-sort="' & (grid.dir == "asc" ? "ascending" : "descending") & '"' : ""#>
                  <a href="#encodeForHTMLAttribute(link({ sort = column.key, dir = nextDir, page = 1 }))#"
                    class="forge-sort #isSorted ? 'is-active' : ''#">
                    #encodeForHTML(column.label)#<span class="visually-hidden">, sort #nextDir == "asc" ? "ascending" : "descending"#</span>
                    <i aria-hidden="true" class="bi bi-#isSorted ? (grid.dir == 'asc' ? 'caret-up-fill' : 'caret-down-fill') : 'chevron-expand'#"></i>
                  </a>
                </th>
              </cfloop>
            </tr>
          </thead>
          <tbody>
            <cfloop array="#grid.rows#" item="row">
              <cfset tone = avatarTones[(row.id mod arrayLen(avatarTones)) + 1]>
              <tr>
                <th scope="row" class="fw-normal ps-4">
                  <div class="d-flex align-items-center gap-3">
                    <span aria-hidden="true" class="forge-icon forge-icon-sm rounded-3 fw-bold bg-#tone#-subtle text-#tone#-emphasis">#encodeForHTML(left(row.name, 1))#</span>
                    <div>
                      <a class="fw-semibold" href="/index.cfm/detail/#row.id#">#encodeForHTML(row.name)#</a>
                      <small class="text-body-secondary">#encodeForHTML(row.vendor)#</small>
                    </div>
                  </div>
                </th>
                <td class="ps-4">
                  <div class="d-flex align-items-center gap-2">
                    <span aria-hidden="true" class="forge-icon forge-icon-sm rounded-circle small fw-semibold bg-#tone#-subtle text-#tone#-emphasis">#encodeForHTML(row.ownerInitials)#</span>
                    #encodeForHTML(row.owner)#
                  </div>
                </td>
                <td class="ps-4">
                  <span class="badge rounded-pill bg-#row.statusTone#-subtle text-#row.statusTone#-emphasis">#encodeForHTML(row.status)#</span>
                </td>
                <td class="ps-4">
                  <span aria-hidden="true" class="forge-dot bg-#row.riskTone# me-1"></span>#encodeForHTML(row.risk)#
                </td>
                <td class="text-end ps-4">
                  <div class="fw-semibold">#numberFormat(row.users)#</div>
                  <progress aria-hidden="true" class="forge-meter forge-meter-sm forge-meter-primary" value="#row.users#" max="#grid.maxUsers#"></progress>
                </td>
                <td class="ps-4 text-nowrap">#dateFormat(row.updated, "mmm d, yyyy")#</td>
              </tr>
            </cfloop>
          </tbody>
        </table>
      </div>
    <cfelse>
      <div class="text-center py-5 px-3">
        <span aria-hidden="true" class="forge-icon rounded-circle bg-secondary-subtle text-secondary-emphasis mb-3">
          <i class="bi bi-search"></i>
        </span>
        <h3 class="h5">No applications found</h3>
        <p class="text-body-secondary">Try a different search term or clear the filters.</p>
        <a href="#encodeForHTMLAttribute(link({ q = "", status = "", page = 1 }))#" class="btn btn-primary">Clear filters</a>
      </div>
    </cfif>

    <footer class="card-footer bg-transparent d-flex flex-wrap justify-content-between align-items-center gap-3 px-4 py-3">
      <small class="text-body-secondary">
        <cfif grid.total>
          Showing <strong>#grid.from#&ndash;#grid.to#</strong> of <strong>#grid.total#</strong> applications
        <cfelse>
          Showing <strong>0</strong> applications
        </cfif>
      </small>

      <cfif grid.pages GT 1>
        <nav aria-label="Application inventory pages">
          <ul class="pagination pagination-sm mb-0">
            <li class="page-item #grid.page == 1 ? 'disabled' : ''#">
              <cfif grid.page GT 1>
                <a class="page-link" href="#encodeForHTMLAttribute(link({ page = grid.page - 1 }))#">
                  <span aria-hidden="true">&laquo;</span><span class="visually-hidden">Previous page</span>
                </a>
              <cfelse>
                <span class="page-link" aria-disabled="true">
                  <span aria-hidden="true">&laquo;</span><span class="visually-hidden">Previous page</span>
                </span>
              </cfif>
            </li>

            <cfloop from="#pageStart#" to="#pageEnd#" index="pageNumber">
              <li class="page-item #pageNumber == grid.page ? 'active' : ''#">
                <cfif pageNumber == grid.page>
                  <span class="page-link" aria-current="page"><span class="visually-hidden">Page </span>#pageNumber#</span>
                <cfelse>
                  <a class="page-link" href="#encodeForHTMLAttribute(link({ page = pageNumber }))#"><span class="visually-hidden">Page </span>#pageNumber#</a>
                </cfif>
              </li>
            </cfloop>

            <li class="page-item #grid.page == grid.pages ? 'disabled' : ''#">
              <cfif grid.page LT grid.pages>
                <a class="page-link" href="#encodeForHTMLAttribute(link({ page = grid.page + 1 }))#">
                  <span aria-hidden="true">&raquo;</span><span class="visually-hidden">Next page</span>
                </a>
              <cfelse>
                <span class="page-link" aria-disabled="true">
                  <span aria-hidden="true">&raquo;</span><span class="visually-hidden">Next page</span>
                </span>
              </cfif>
            </li>
          </ul>
        </nav>
      </cfif>
    </footer>

  </section>

  <section class="card forge-card forge-card-static" aria-labelledby="vendors-heading">
    <div class="card-body p-4">
      <h2 id="vendors-heading" class="h5 mb-1">Top Vendors by Spend</h2>
      <small class="text-body-secondary d-block mb-3">A compact table variant with inline data bars</small>

      <div class="table-responsive" tabindex="0" role="region" aria-labelledby="vendors-heading">
        <table class="table table-sm align-middle forge-grid mb-0">
          <caption class="visually-hidden">Top vendors ranked by annual spend</caption>
          <thead>
            <tr>
              <th scope="col">Rank</th>
              <th scope="col">Vendor</th>
              <th scope="col" class="text-end">Applications</th>
              <th scope="col" class="text-end">Annual spend</th>
              <th scope="col">Share of top spend</th>
            </tr>
          </thead>
          <tbody>
            <cfloop array="#vendors#" item="vendor" index="rank">
              <tr>
                <td>#rank#</td>
                <th scope="row" class="fw-semibold">#encodeForHTML(vendor.name)#</th>
                <td class="text-end">#vendor.applications#</td>
                <td class="text-end">$#numberFormat(vendor.spend)#</td>
                <td>
                  <div class="d-flex align-items-center gap-2">
                    <progress aria-hidden="true" class="forge-meter forge-meter-primary" value="#vendor.share#" max="100"></progress>
                    <span class="small text-body-secondary">#vendor.share#%</span>
                  </div>
                </td>
              </tr>
            </cfloop>
          </tbody>
        </table>
      </div>
    </div>
  </section>

</div>
</cfoutput>
