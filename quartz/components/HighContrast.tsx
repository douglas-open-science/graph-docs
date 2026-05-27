// @ts-ignore
import script from "./scripts/highcontrast.inline"
import styles from "./styles/highcontrast.scss"
import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
import { classNames } from "../util/lang"

const HighContrast: QuartzComponent = ({ displayClass }: QuartzComponentProps) => {
  return (
    // Half-filled circle: the internationally recognised symbol for contrast mode.
    // aria-label provides accessible name; aria-pressed state is managed via CSS
    // on the :root[saved-contrast] attribute rather than a JS attribute update,
    // which is sufficient for assistive tech that reads the visual state change.
    <button
      class={classNames(displayClass, "highcontrast")}
      aria-label="Toggle high contrast mode"
    >
      <svg
        xmlns="http://www.w3.org/2000/svg"
        viewBox="0 0 24 24"
        aria-hidden="true"
        focusable="false"
      >
        <title>Toggle high contrast</title>
        {/* Outer circle border */}
        <circle cx="12" cy="12" r="9" stroke="currentColor" stroke-width="2" fill="none" />
        {/* Right half filled — standard contrast accessibility icon shape */}
        <path d="M 12 3 A 9 9 0 0 1 12 21 Z" fill="currentColor" />
      </svg>
    </button>
  )
}

HighContrast.beforeDOMLoaded = script
HighContrast.css = styles

export default (() => HighContrast) satisfies QuartzComponentConstructor
