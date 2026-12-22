const KEY = "wb_admin_theme";

export type ThemeMode = "system" | "light" | "dark";

function readSaved(): ThemeMode {
  try {
    const saved = localStorage.getItem(KEY);
    if (saved === "light" || saved === "dark" || saved === "system") return saved;
  } catch {
    /* ignore */
  }
  return "system";
}

class ThemeStore {
  mode = $state<ThemeMode>("system");

  init() {
    this.mode = readSaved();
    this.apply();
    window.matchMedia("(prefers-color-scheme: dark)").addEventListener("change", () => {
      if (this.mode === "system") this.apply();
    });
  }

  set(mode: ThemeMode) {
    this.mode = mode;
    try {
      localStorage.setItem(KEY, mode);
    } catch {
      /* ignore */
    }
    this.apply();
  }

  apply() {
    const root = document.documentElement;
    if (this.mode === "system") root.removeAttribute("data-theme");
    else root.dataset.theme = this.mode;
  }
}

export const theme = new ThemeStore();
