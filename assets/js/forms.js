// Client-side validation for forms marked data-forge-validate. The server validates again.
(function () {
  const controlsIn = (container) =>
    Array.from(container.querySelectorAll("input, select, textarea")).filter((control) => control.willValidate);

  // Adds or removes the error message from aria-describedby so screen readers hear it.
  const syncControl = (control) => {
    const errorId = control.dataset.errorId;
    const invalid = !control.validity.valid;
    const target = control.closest("fieldset.forge-group") || control;
    const ids = (target.getAttribute("aria-describedby") || "").split(" ").filter((id) => id && id !== errorId);

    if (invalid && errorId) {
      ids.push(errorId);
    }

    target.setAttribute("aria-describedby", ids.join(" "));
    control.setAttribute("aria-invalid", String(invalid));

    if (!invalid) {
      control.classList.remove("is-invalid");
      target.classList.remove("is-invalid");
    }
  };

  // Validates every control inside a container; returns true when all are valid.
  const validate = (container) => {
    const controls = controlsIn(container);

    container.classList.add("was-validated");
    controls.forEach(syncControl);

    const firstInvalid = controls.find((control) => !control.validity.valid);

    if (firstInvalid) {
      firstInvalid.focus();
      return false;
    }

    return true;
  };

  document.querySelectorAll("form[data-forge-validate]").forEach((form) => {
    form.addEventListener("submit", (event) => {
      if (!validate(form)) {
        event.preventDefault();
        event.stopPropagation();
      }
    });

    form.addEventListener("input", (event) => {
      if (event.target.closest(".was-validated") || event.target.classList.contains("is-invalid")) {
        syncControl(event.target);
      }
    });

    form.addEventListener("change", (event) => {
      if (event.target.type === "radio") {
        form.querySelectorAll(`[name="${event.target.name}"]`).forEach(syncControl);
      }
    });
  });

  // Live character counters for textareas.
  document.querySelectorAll("[data-char-count]").forEach((counter) => {
    const field = document.getElementById(counter.dataset.charCount);
    const update = () => {
      counter.textContent = `${field.value.length} / ${field.maxLength}`;
    };

    field.addEventListener("input", update);
  });

  // Server error summary: move focus to it, and make its links focus the field.
  const summary = document.querySelector("[data-error-summary]");

  if (summary) {
    summary.focus();
    summary.addEventListener("click", (event) => {
      const link = event.target.closest("a[href^='#']");

      if (!link) {
        return;
      }

      const target = document.getElementById(link.getAttribute("href").slice(1));
      const control = target && (target.matches("input, select, textarea") ? target : target.querySelector("input, select, textarea"));

      if (control) {
        event.preventDefault();
        document.dispatchEvent(new CustomEvent("forge:revealfield", { detail: { control: control } }));
        control.focus();
      }
    });
  }

  window.ForgeForms = { validate: validate };
})();
