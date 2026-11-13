<!--- Lists server-side validation errors as links to each field. Expects `errorList`. --->
<cfif arrayLen(errorList)>
<cfoutput>
<div class="alert alert-danger forge-error-summary" role="alert" tabindex="-1" data-error-summary>
  <h2 class="h6 alert-heading">
    <i aria-hidden="true" class="bi bi-exclamation-octagon me-1"></i>
    There #arrayLen(errorList) == 1 ? "is 1 problem" : "are " & arrayLen(errorList) & " problems"# with this form
  </h2>
  <ul class="mb-0">
    <cfloop array="#errorList#" item="problem">
      <li>
        <cfif len(problem.name)>
          <a class="alert-link" href="##field-#problem.name#">#encodeForHTML(problem.message)#</a>
        <cfelse>
          #encodeForHTML(problem.message)#
        </cfif>
      </li>
    </cfloop>
  </ul>
</div>
</cfoutput>
</cfif>
