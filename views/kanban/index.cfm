<cfscript>
  avatarTones = ["primary", "info", "success", "warning", "danger"];
  columnCount = arrayLen(columns);
</cfscript>
<cfoutput>
<div class="py-4">

  <header class="forge-hero rounded-4 p-4 p-lg-5 mb-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
      <div>
        <span class="badge rounded-pill text-bg-primary mb-2">
          <i aria-hidden="true" class="bi bi-kanban me-1"></i>Workflow Pattern
        </span>
        <h1 class="display-5 fw-bold mb-1">Kanban Board</h1>
        <p class="text-body-secondary mb-0">
          Drag cards between status lanes, or use each card's move buttons from the keyboard.
        </p>
      </div>

      <a href="/index.cfm" class="btn btn-outline-secondary">
        <i aria-hidden="true" class="bi bi-arrow-left me-1"></i>Back to Showcase
      </a>
    </div>
  </header>

  <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-3">
    <p class="text-body-secondary mb-0">
      <strong class="text-body">#total#</strong> work items across #columnCount# lanes.
      Lanes with a limit warn when they hold too many items.
    </p>
    <span class="small text-body-secondary">
      <i aria-hidden="true" class="bi bi-arrows-move me-1"></i>Changes are kept in this browser view only
    </span>
  </div>

  <div class="kanban-board" role="region" aria-label="Work item board" tabindex="0">
    <cfloop array="#columns#" item="column" index="columnIndex">
      <section class="kanban-column rounded-4" aria-labelledby="lane-#column.key#"
        data-lane="#column.key#" data-lane-title="#encodeForHTMLAttribute(column.title)#" data-limit="#column.limit#">
        <header class="d-flex justify-content-between align-items-center gap-2 mb-3">
          <h2 id="lane-#column.key#" class="h6 mb-0 d-flex align-items-center gap-2">
            <span aria-hidden="true" class="forge-dot bg-#column.tone#"></span>#encodeForHTML(column.title)#
          </h2>
          <span class="d-flex align-items-center gap-2">
            <span class="badge rounded-pill bg-danger-subtle text-danger-emphasis" data-limit-warning hidden>Over limit</span>
            <span class="badge rounded-pill bg-secondary-subtle text-secondary-emphasis">
              <span data-lane-count>#arrayLen(column.cards)#</span><cfif column.limit> / #column.limit#</cfif>
              <span class="visually-hidden"> items<cfif column.limit>, limit #column.limit#</cfif></span>
            </span>
          </span>
        </header>

        <ul class="kanban-list list-unstyled mb-0" data-lane-list aria-labelledby="lane-#column.key#">
          <cfloop array="#column.cards#" item="card">
            <cfset tone = avatarTones[(card.id mod arrayLen(avatarTones)) + 1]>
            <li class="kanban-card rounded-3 p-3" data-card-title="#encodeForHTMLAttribute(card.title)#">
              <div class="d-flex justify-content-between align-items-center gap-2 mb-2">
                <span class="badge rounded-pill bg-#card.priorityTone#-subtle text-#card.priorityTone#-emphasis">
                  #encodeForHTML(card.priority)#<span class="visually-hidden"> priority</span>
                </span>
                <small class="text-body-secondary">#encodeForHTML(card.code)#</small>
              </div>

              <h3 class="h6 mb-1">#encodeForHTML(card.title)#</h3>
              <small class="text-body-secondary d-block mb-3">
                <i aria-hidden="true" class="bi bi-grid-1x2 me-1"></i>#encodeForHTML(card.app)#
              </small>

              <div class="d-flex align-items-center gap-2 small text-body-secondary mb-3">
                <progress aria-hidden="true" class="forge-meter forge-meter-#card.tasksDone == card.tasksTotal ? 'success' : 'primary'#"
                  value="#card.tasksDone#" max="#card.tasksTotal#"></progress>
                <span class="text-nowrap">#card.tasksDone#/#card.tasksTotal#<span class="visually-hidden"> tasks done</span></span>
              </div>

              <div class="d-flex justify-content-between align-items-center gap-2">
                <div class="d-flex align-items-center gap-3 small text-body-secondary">
                  <span aria-hidden="true" class="forge-icon kanban-avatar rounded-circle fw-semibold bg-#tone#-subtle text-#tone#-emphasis" title="#encodeForHTMLAttribute(card.assignee)#">#encodeForHTML(card.initials)#</span>
                  <span class="visually-hidden">Assigned to #encodeForHTML(card.assignee)#.</span>
                  <span class="#card.overdue ? 'text-danger-emphasis fw-semibold' : ''#">
                    <i aria-hidden="true" class="bi bi-calendar3 me-1"></i><span class="visually-hidden">Due </span>#dateFormat(card.due, "mmm d")#<cfif card.overdue> (overdue)</cfif>
                  </span>
                  <span><i aria-hidden="true" class="bi bi-chat me-1"></i>#card.comments#<span class="visually-hidden"> comments</span></span>
                </div>

                <div class="btn-group btn-group-sm kanban-move">
                  <button type="button" class="btn btn-outline-secondary" data-move="-1"
                    #columnIndex == 1 ? "disabled" : 'aria-label="Move ' & encodeForHTMLAttribute(card.title) & ' to ' & encodeForHTMLAttribute(columns[max(1, columnIndex - 1)].title) & '"'#>
                    <i aria-hidden="true" class="bi bi-chevron-left"></i>
                  </button>
                  <button type="button" class="btn btn-outline-secondary" data-move="1"
                    #columnIndex == columnCount ? "disabled" : 'aria-label="Move ' & encodeForHTMLAttribute(card.title) & ' to ' & encodeForHTMLAttribute(columns[min(columnCount, columnIndex + 1)].title) & '"'#>
                    <i aria-hidden="true" class="bi bi-chevron-right"></i>
                  </button>
                </div>
              </div>
            </li>
          </cfloop>
        </ul>
        <p class="kanban-empty small text-body-secondary text-center mb-0" data-lane-empty hidden>
          <i aria-hidden="true" class="bi bi-inbox d-block fs-4 mb-1"></i>No items
        </p>
      </section>
    </cfloop>
  </div>

  <p class="visually-hidden" aria-live="polite" data-kanban-announcer></p>

</div>

<script src="https://cdn.jsdelivr.net/npm/sortablejs@1.15.2/Sortable.min.js"></script>
<script src="#assetUrl('/assets/js/kanban.js')#"></script>
</cfoutput>
