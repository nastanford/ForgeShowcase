<cfoutput>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>#title#</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="#assetUrl('/assets/css/theme.css')#" rel="stylesheet">
  <link href="#assetUrl('/assets/css/app.css')#" rel="stylesheet">
  <script src="#assetUrl('/assets/js/theme.js')#"></script>
</head>
<body>
  <a class="btn btn-primary visually-hidden-focusable forge-skip-link" href="##main-content">Skip to main content</a>

  <nav class="navbar forge-navbar sticky-top" aria-label="Primary">
    <div class="container">
      <a class="navbar-brand fw-bold" href="/index.cfm">
        <i class="bi bi-hammer text-primary-emphasis me-2" aria-hidden="true"></i>ForgeShowcase
      </a>

      <button type="button" class="btn btn-outline-secondary btn-sm" data-theme-toggle aria-pressed="true">
        <i class="bi bi-sun-fill theme-icon-dark" aria-hidden="true"></i>
        <i class="bi bi-moon-stars-fill theme-icon-light" aria-hidden="true"></i>
        <span class="visually-hidden">Dark mode</span>
      </button>
    </div>
  </nav>

  <main id="main-content" class="container py-4" tabindex="-1">
    #content#
  </main>
</body>
</html>
</cfoutput>