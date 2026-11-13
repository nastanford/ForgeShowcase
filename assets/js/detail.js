(function () {
  const toastElement = document.getElementById("detailToast");

  if (!toastElement || typeof bootstrap === "undefined") {
    return;
  }

  const toast = bootstrap.Toast.getOrCreateInstance(toastElement, { delay: 8000 });
  const message = toastElement.querySelector("[data-toast-message]");

  const notify = (text) => {
    message.textContent = text;
    toast.show();
  };

  const copyLink = async () => {
    try {
      await navigator.clipboard.writeText(window.location.href);
      notify("Link copied to the clipboard.");
    } catch (error) {
      // The Clipboard API needs a secure context and permission, so show the link instead.
      notify("Copy is unavailable here. The link is " + window.location.href);
    }
  };

  document.addEventListener("click", (event) => {
    const trigger = event.target.closest("[data-detail-action]");

    if (!trigger) {
      return;
    }

    const action = trigger.dataset.detailAction;

    if (action === "print") {
      window.print();
    } else if (action === "share") {
      copyLink();
    } else {
      notify(trigger.dataset.message || "This action is a showcase placeholder.");
    }
  });
})();
