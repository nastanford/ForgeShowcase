(function () {
  const STORAGE_KEY = "forge-theme";
  const DEFAULT_THEME = "dark";
  const THEMES = ["dark", "light"];
  const root = document.documentElement;

  const readTheme = () => {
    try {
      const saved = localStorage.getItem(STORAGE_KEY);
      return THEMES.includes(saved) ? saved : DEFAULT_THEME;
    } catch (error) {
      return DEFAULT_THEME;
    }
  };

  const saveTheme = (theme) => {
    try {
      localStorage.setItem(STORAGE_KEY, theme);
    } catch (error) {
      // Storage can be blocked (private mode); the toggle still works for this page view.
    }
  };

  // The toggle is a "Dark mode" switch, so assistive tech hears its on/off state.
  const syncToggles = (theme) => {
    document.querySelectorAll("[data-theme-toggle]").forEach((toggle) => {
      toggle.setAttribute("aria-pressed", String(theme === "dark"));
    });
  };

  const applyTheme = (theme) => {
    root.setAttribute("data-bs-theme", theme);
    syncToggles(theme);
  };

  // Runs in <head> so the saved theme is applied before first paint.
  root.setAttribute("data-bs-theme", readTheme());
  document.addEventListener("DOMContentLoaded", () => syncToggles(root.getAttribute("data-bs-theme")));

  document.addEventListener("click", (event) => {
    if (!event.target.closest("[data-theme-toggle]")) {
      return;
    }

    const theme = root.getAttribute("data-bs-theme") === "dark" ? "light" : "dark";

    applyTheme(theme);
    saveTheme(theme);
    document.dispatchEvent(new CustomEvent("forge:themechange", { detail: { theme: theme } }));
  });
})();
