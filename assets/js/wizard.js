// Turns the stacked steps into a one-step-at-a-time wizard. Without JavaScript every step shows.
(function () {
  const form = document.querySelector("[data-wizard]");

  if (!form || !window.ForgeForms) {
    return;
  }

  const steps = Array.from(form.querySelectorAll("[data-wizard-step]"));
  const markers = Array.from(document.querySelectorAll("[data-stepper-item]"));
  const progress = document.querySelector("[data-wizard-progress]");
  const progressText = document.querySelector("[data-wizard-progress-text]");
  const progressPercent = document.querySelector("[data-wizard-progress-percent]");
  const announcer = document.querySelector("[data-wizard-announcer]");
  const review = form.querySelector("[data-wizard-review]");
  let current = 0;

  const stepTitle = (index) => steps[index].querySelector("h2").textContent.replace(/\s+/g, " ").trim();

  // Reads each answered field as label and display text, grouped by step.
  const answersFor = (step) => {
    const answers = [];
    const seen = new Set();

    step.querySelectorAll("input[name], select[name], textarea[name]").forEach((control) => {
      if (seen.has(control.name) || control.type === "hidden" || control.getAttribute("role") === "switch") {
        return;
      }

      seen.add(control.name);

      let label;
      let value;

      if (control.type === "radio" || control.type === "checkbox") {
        const group = control.closest("fieldset");
        label = group.querySelector("legend").textContent;
        value = Array.from(group.querySelectorAll("input:checked"))
          .map((input) => form.querySelector(`label[for="${input.id}"]`).textContent)
          .join(", ");
      } else {
        label = form.querySelector(`label[for="${control.id}"]`).textContent;
        value = control.tagName === "SELECT" ? (control.value ? control.selectedOptions[0].textContent : "") : control.value.trim();
      }

      answers.push({ label: label.trim(), value: value || "Not provided" });
    });

    return answers;
  };

  // Built with textContent, so typed values are never parsed as HTML.
  const renderReview = () => {
    review.replaceChildren();

    steps.slice(0, -1).forEach((step, index) => {
      const column = document.createElement("div");
      const card = document.createElement("section");
      const header = document.createElement("div");
      const heading = document.createElement("h3");
      const edit = document.createElement("button");
      const list = document.createElement("dl");

      column.className = "col-md-6 col-lg-4";
      card.className = "detail-field rounded-3 h-100";
      header.className = "d-flex justify-content-between align-items-center gap-2 mb-2";
      heading.className = "h6 mb-0";
      heading.textContent = stepTitle(index).replace(/^Step \d+:\s*/, "");
      edit.type = "button";
      edit.className = "btn btn-sm btn-outline-secondary";
      edit.textContent = "Edit";
      edit.setAttribute("aria-label", `Edit ${heading.textContent}`);
      edit.addEventListener("click", () => show(index));
      list.className = "detail-list mb-0 small";

      answersFor(step).forEach((answer) => {
        const row = document.createElement("div");
        const term = document.createElement("dt");
        const detail = document.createElement("dd");

        term.textContent = answer.label;
        detail.textContent = answer.value;
        row.append(term, detail);
        list.append(row);
      });

      header.append(heading, edit);
      card.append(header, list);
      column.append(card);
      review.append(column);
    });
  };

  const show = (index, moveFocus = true) => {
    current = index;

    steps.forEach((step, stepIndex) => {
      step.hidden = stepIndex !== index;
    });

    markers.forEach((marker, markerIndex) => {
      const state = markerIndex < index ? "completed" : markerIndex === index ? "current" : "upcoming";

      marker.classList.toggle("is-complete", state === "completed");
      marker.classList.toggle("is-current", state === "current");
      marker.querySelector("[data-stepper-state]").textContent = `, ${state}`;

      if (state === "current") {
        marker.setAttribute("aria-current", "step");
      } else {
        marker.removeAttribute("aria-current");
      }
    });

    const percent = Math.round(((index + 1) / steps.length) * 100);

    progress.value = index + 1;
    progressText.textContent = `Step ${index + 1} of ${steps.length}`;
    progressPercent.textContent = `${percent}%`;

    if (review && index === steps.length - 1) {
      renderReview();
    }

    if (moveFocus) {
      steps[index].querySelector("h2").focus();
      announcer.textContent = `Step ${index + 1} of ${steps.length}: ${stepTitle(index).replace(/^Step \d+:\s*/, "")}`;
    }
  };

  form.addEventListener("click", (event) => {
    if (event.target.closest("[data-wizard-next]")) {
      if (window.ForgeForms.validate(steps[current])) {
        show(current + 1);
      }
    } else if (event.target.closest("[data-wizard-back]")) {
      show(current - 1);
    }
  });

  // A final submit can still fail if a field was cleared; open the step that holds it.
  form.addEventListener("submit", () => {
    const firstInvalid = Array.from(form.elements).find((control) => control.willValidate && !control.validity.valid);
    const step = firstInvalid && firstInvalid.closest("[data-wizard-step]");

    if (step) {
      show(steps.indexOf(step), false);
      firstInvalid.focus();
    }
  });

  // Error summary links jump to the step that holds the field.
  document.addEventListener("forge:revealfield", (event) => {
    const step = event.detail.control.closest("[data-wizard-step]");

    if (step) {
      show(steps.indexOf(step), false);
    }
  });

  form.querySelectorAll("[data-wizard-nav]").forEach((nav) => {
    nav.hidden = false;
  });
  form.querySelectorAll("noscript").forEach((node) => node.remove());

  const start = Math.min(Math.max(parseInt(form.dataset.startStep, 10) || 1, 1), steps.length) - 1;

  show(start, false);
})();
