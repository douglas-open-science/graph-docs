// Runs before DOM is ready (beforeDOMLoaded) to set saved-contrast on <html>
// before first paint, preventing a flash of un-contrasted content.
const savedContrast = localStorage.getItem("contrast") ?? "normal"
document.documentElement.setAttribute("saved-contrast", savedContrast)

// Re-emits "themechange" so graph.inline.ts re-reads getComputedStyle() and
// repaints nodes with the updated --color-node-* CSS variable values.
function emitThemeChange() {
  const theme = (document.documentElement.getAttribute("saved-theme") ?? "light") as
    | "light"
    | "dark"
  const event: CustomEventMap["themechange"] = new CustomEvent("themechange", {
    detail: { theme },
  })
  document.dispatchEvent(event)
}

document.addEventListener("nav", () => {
  const toggle = () => {
    const next =
      document.documentElement.getAttribute("saved-contrast") === "high" ? "normal" : "high"
    document.documentElement.setAttribute("saved-contrast", next)
    localStorage.setItem("contrast", next)
    emitThemeChange()
  }

  for (const btn of document.getElementsByClassName("highcontrast")) {
    btn.addEventListener("click", toggle)
    window.addCleanup(() => btn.removeEventListener("click", toggle))
  }
})
