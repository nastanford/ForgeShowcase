// Drag and drop with SortableJS, plus move buttons so every move also works from the keyboard.
(function () {
  const lanes = Array.from(document.querySelectorAll("[data-lane]"));
  const announcer = document.querySelector("[data-kanban-announcer]");

  if (!lanes.length) {
    return;
  }

  const laneOf = (card) => card.closest("[data-lane]");
  const titleOf = (lane) => lane.dataset.laneTitle;

  // Keeps counts, limit warnings, empty states, and button labels in step with the cards.
  const refresh = () => {
    lanes.forEach((lane, laneIndex) => {
      const cards = lane.querySelectorAll(".kanban-card");
      const limit = parseInt(lane.dataset.limit, 10);
      const over = limit > 0 && cards.length > limit;

      lane.querySelector("[data-lane-count]").textContent = cards.length;
      lane.querySelector("[data-limit-warning]").hidden = !over;
      lane.querySelector("[data-lane-empty]").hidden = cards.length > 0;
      lane.classList.toggle("is-over-limit", over);

      cards.forEach((card) => {
        [-1, 1].forEach((step) => {
          const button = card.querySelector(`[data-move="${step}"]`);
          const target = lanes[laneIndex + step];

          button.disabled = !target;

          if (target) {
            button.setAttribute("aria-label", `Move ${card.dataset.cardTitle} to ${titleOf(target)}`);
          } else {
            button.removeAttribute("aria-label");
          }
        });
      });
    });
  };

  const announce = (card) => {
    const lane = laneOf(card);
    const limit = parseInt(lane.dataset.limit, 10);
    const count = lane.querySelectorAll(".kanban-card").length;
    const warning = limit > 0 && count > limit ? ` ${titleOf(lane)} is over its limit of ${limit}.` : "";

    announcer.textContent = `Moved ${card.dataset.cardTitle} to ${titleOf(lane)}.${warning}`;
  };

  document.addEventListener("click", (event) => {
    const button = event.target.closest("[data-move]");

    if (!button) {
      return;
    }

    const step = parseInt(button.dataset.move, 10);
    const card = button.closest(".kanban-card");
    const target = lanes[lanes.indexOf(laneOf(card)) + step];

    if (!target) {
      return;
    }

    target.querySelector("[data-lane-list]").prepend(card);
    refresh();
    announce(card);

    // Keep focus on the card; fall back to the other button at the board's edge.
    const same = card.querySelector(`[data-move="${step}"]`);
    (same.disabled ? card.querySelector(`[data-move="${-step}"]`) : same).focus();
  });

  if (typeof Sortable !== "undefined") {
    const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

    lanes.forEach((lane) => {
      new Sortable(lane.querySelector("[data-lane-list]"), {
        group: "kanban",
        animation: reducedMotion ? 0 : 150,
        filter: "button",
        preventOnFilter: false,
        ghostClass: "kanban-ghost",
        chosenClass: "kanban-chosen",
        onEnd: (event) => {
          refresh();

          if (event.from !== event.to) {
            announce(event.item);
          }
        }
      });
    });
  }

  refresh();
})();
