(function () {
  // Opens the tab the server asked for, such as Settings after a save or a validation error.
  const tabList = document.querySelector("[data-start-tab]");

  if (tabList && typeof bootstrap !== "undefined") {
    const startTab = document.getElementById(`tab-${tabList.dataset.startTab}`);

    if (startTab) {
      bootstrap.Tab.getOrCreateInstance(startTab).show();
    }

    // Error summary links point into the Settings tab, so make sure it is showing.
    document.addEventListener("forge:revealfield", (event) => {
      const pane = event.detail.control.closest(".tab-pane");
      const tab = pane && document.querySelector(`[data-bs-target="#${pane.id}"]`);

      if (tab) {
        bootstrap.Tab.getOrCreateInstance(tab).show();
      }
    });
  }

  // Filters the user table as the admin types.
  const filter = document.querySelector("[data-user-filter]");

  if (!filter) {
    return;
  }

  const rows = Array.from(document.querySelectorAll("[data-user-row]"));
  const count = document.querySelector("[data-user-count]");
  const empty = document.querySelector("[data-user-empty]");
  let timer;

  filter.addEventListener("input", () => {
    const term = filter.value.trim().toLowerCase();
    let shown = 0;

    rows.forEach((row) => {
      const match = row.dataset.userRow.includes(term);
      row.hidden = !match;
      shown += match ? 1 : 0;
    });

    empty.hidden = shown > 0;

    // Wait for a pause in typing so screen readers hear one update, not one per key.
    clearTimeout(timer);
    timer = setTimeout(() => {
      count.textContent = `Showing ${shown} of ${rows.length} users`;
    }, 400);
  });
})();
