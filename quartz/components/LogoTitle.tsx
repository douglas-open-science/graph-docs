import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
import { classNames } from "../util/lang"

const LogoTitle: QuartzComponent = ({ cfg, displayClass }: QuartzComponentProps) => {
  const title = cfg?.pageTitle ?? "Untitled"
  return (
    <h1 class={classNames(displayClass, "logo-title")}>
      <a href="/">
        <img src="/logo.png" alt="Logo" />
        {/* <span>{title}</span> */}
      </a>
    </h1>
  )
}
LogoTitle.css = `
.logo-title {
  margin: 0 0 2rem 0;
}
.logo-title a {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  text-decoration: none;
}
.logo-title img {
  height: auto;
  width: 100%;         /* fills the sidebar width */
  max-width: 100%;
  display: block;
}
.logo-title span {
  font-size: 1.5rem;
  font-weight: 700;
  line-height: 1.2;
}
`

export default (() => LogoTitle) satisfies QuartzComponentConstructor