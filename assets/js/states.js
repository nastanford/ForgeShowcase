(function () {
  if (typeof bootstrap === "undefined") {
    return;
  }

  const stack = document.querySelector("[data-toast-stack]");
  const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

  // Builds a toast with textContent. Errors use role="alert" so they are announced at once.
  const showToast = (tone, icon, text) => {
    const toast = document.createElement("div");
    const row = document.createElement("div");
    const body = document.createElement("div");
    const symbol = document.createElement("i");
    const close = document.createElement("button");

    toast.className = `toast border-${tone}-subtle`;
    toast.setAttribute("role", tone === "danger" ? "alert" : "status");
    toast.setAttribute("aria-live", tone === "danger" ? "assertive" : "polite");
    toast.setAttribute("aria-atomic", "true");
    row.className = "d-flex";
    body.className = "toast-body d-flex align-items-center gap-2";
    symbol.className = `bi bi-${icon} text-${tone}-emphasis`;
    symbol.setAttribute("aria-hidden", "true");
    close.type = "button";
    close.className = "btn-close me-2 m-auto";
    close.setAttribute("data-bs-dismiss", "toast");
    close.setAttribute("aria-label", "Close");

    body.append(symbol, document.createTextNode(text));
    row.append(body, close);
    toast.append(row);
    stack.append(toast);

    toast.addEventListener("hidden.bs.toast", () => toast.remove());
    bootstrap.Toast.getOrCreateInstance(toast, { delay: 8000 }).show();
  };

  document.querySelectorAll("[data-toast-tone]").forEach((button) => {
    button.addEventListener("click", () => {
      showToast(button.dataset.toastTone, button.dataset.toastIcon, button.dataset.toastText);
    });
  });

  // Busy button: spinner while "saving", then a short confirmation.
  const busy = document.querySelector("[data-busy-button]");

  if (busy) {
    const spinner = busy.querySelector("[data-busy-spinner]");
    const label = busy.querySelector("[data-busy-label]");
    const status = document.querySelector("[data-busy-status]");

    busy.addEventListener("click", async () => {
      busy.disabled = true;
      spinner.hidden = false;
      label.textContent = "Saving…";
      status.textContent = "Saving";
      await wait(1800);
      spinner.hidden = true;
      label.textContent = "Saved";
      status.textContent = "Changes saved";
      await wait(1500);
      label.textContent = "Save changes";
      busy.disabled = false;
      busy.focus();
    });
  }

  // Skeleton: show placeholders while the content "reloads".
  const reload = document.querySelector("[data-skeleton-reload]");

  if (reload) {
    const region = document.querySelector("[data-skeleton-region]");
    const skeleton = region.querySelector("[data-skeleton]");
    const content = region.querySelector("[data-skeleton-content]");

    reload.addEventListener("click", async () => {
      reload.disabled = true;
      region.setAttribute("aria-busy", "true");
      skeleton.hidden = false;
      content.hidden = true;
      await wait(1600);
      skeleton.hidden = true;
      content.hidden = false;
      region.setAttribute("aria-busy", "false");
      reload.disabled = false;
    });
  }

  // Upload: a determinate meter. Status text only changes every 25% to keep announcements calm.
  const start = document.querySelector("[data-upload-start]");

  if (start) {
    const meter = document.querySelector("[data-upload-meter]");
    const status = document.querySelector("[data-upload-status]");

    start.addEventListener("click", async () => {
      start.disabled = true;

      for (let value = 0; value <= 100; value += 5) {
        meter.value = value;
        meter.textContent = `${value}%`;

        if (value % 25 === 0) {
          status.textContent = value === 100 ? "Upload complete" : `Uploading, ${value}%`;
        }

        await wait(120);
      }

      start.disabled = false;
      start.lastChild.textContent = "Upload again";
    });
  }

  // Confirmation dialog: close it, then report the outcome.
  const confirm = document.querySelector("[data-confirm-delete]");

  if (confirm) {
    const modalElement = document.getElementById("confirmDelete");

    confirm.addEventListener("click", () => {
      modalElement.addEventListener("hidden.bs.modal", () => {
        showToast("success", "check-circle-fill", "Survey Studio was deleted. This is a demo, so nothing was removed.");
      }, { once: true });

      bootstrap.Modal.getInstance(modalElement).hide();
    });
  }
})();
