(function () {
  const root = document.documentElement;

  // Light/dark mode and the color palette are two independent settings on <html>.
  const SETTINGS = {
    theme: { key: "forge-theme", attribute: "data-bs-theme", values: ["dark", "light"], fallback: "dark" },
    palette: { key: "forge-palette", attribute: "data-forge-palette", values: ["forge", "umb"], fallback: "forge" }
  };

  const read = (setting) => {
    try {
      const saved = localStorage.getItem(setting.key);
      return setting.values.includes(saved) ? saved : setting.fallback;
    } catch (error) {
      return setting.fallback;
    }
  };

  const save = (setting, value) => {
    try {
      localStorage.setItem(setting.key, value);
    } catch (error) {
      // Storage can be blocked (private mode); the switch still works for this page view.
    }
  };

  // The theme toggle is a "Dark mode" switch, and each palette button reports whether it is chosen.
  const syncControls = () => {
    const theme = root.getAttribute(SETTINGS.theme.attribute);
    const palette = root.getAttribute(SETTINGS.palette.attribute);

    document.querySelectorAll("[data-theme-toggle]").forEach((toggle) => {
      toggle.setAttribute("aria-pressed", String(theme === "dark"));
    });

    document.querySelectorAll("[data-palette-option]").forEach((option) => {
      option.setAttribute("aria-pressed", String(option.dataset.paletteOption === palette));
    });
  };

  const apply = (setting, value) => {
    root.setAttribute(setting.attribute, value);
    save(setting, value);
    syncControls();

    // Charts listen for this to rebuild with the new colors.
    document.dispatchEvent(new CustomEvent("forge:themechange", {
      detail: {
        theme: root.getAttribute(SETTINGS.theme.attribute),
        palette: root.getAttribute(SETTINGS.palette.attribute)
      }
    }));
  };

  // Runs in <head> so the saved choices are applied before first paint.
  root.setAttribute(SETTINGS.theme.attribute, read(SETTINGS.theme));
  root.setAttribute(SETTINGS.palette.attribute, read(SETTINGS.palette));
  document.addEventListener("DOMContentLoaded", syncControls);

  document.addEventListener("click", (event) => {
    const paletteOption = event.target.closest("[data-palette-option]");

    if (paletteOption && SETTINGS.palette.values.includes(paletteOption.dataset.paletteOption)) {
      apply(SETTINGS.palette, paletteOption.dataset.paletteOption);
    } else if (event.target.closest("[data-theme-toggle]")) {
      apply(SETTINGS.theme, root.getAttribute(SETTINGS.theme.attribute) === "dark" ? "light" : "dark");
    }
  });
})();
