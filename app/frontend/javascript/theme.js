function getPreferredTheme() {
  return window.matchMedia("(prefers-color-scheme: dark)").matches
    ? "dark"
    : "light";
}

export function setTheme(theme) {
  if (theme === "auto") {
    document.documentElement.setAttribute(
      "data-bs-theme",
      getPreferredTheme()
    );
  } else {
    document.documentElement.setAttribute(
      "data-bs-theme",
      theme
    );
  }

  localStorage.setItem("theme", theme);
}

export function initializeTheme() {
  const savedTheme =
    localStorage.getItem("theme") || "auto";

  setTheme(savedTheme);

  window
    .matchMedia("(prefers-color-scheme: dark)")
    .addEventListener("change", () => {
      if (localStorage.getItem("theme") === "auto") {
        setTheme("auto");
      }
    });
}

window.setTheme = setTheme;
