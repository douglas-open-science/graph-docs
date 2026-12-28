import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
import { pathToRoot } from "../util/path"
import { classNames } from "../util/lang"

const LogoTitle: QuartzComponent = ({ fileData, cfg, displayClass }: QuartzComponentProps) => {
  const title = cfg?.pageTitle ?? "Untitled"
// Detects `npx quartz build --serve` at build time
  const isLocalServe = process.argv.includes("--serve")

  // Extracts "/project-repo/" from cfg.baseUrl for production
  const basePath = cfg.baseUrl?.includes("/")
    ? "/" + cfg.baseUrl.split("/").slice(1).join("/") + "/"
    : "/"

  // Extracts the logo image file path
  const logoPath_light = pathToRoot(fileData.slug!) + "/static/odg_docs_logo_no_bg.PNG"
  const logoPath_dark = pathToRoot(fileData.slug!) + "/static/odg_docs_logo_no_bg_dark.png"
  const homeUrl = isLocalServe ? "/" : basePath
  return (
    <h1 class={classNames(displayClass, "logo-title")}>
      <a href={homeUrl}>
        <img src={logoPath_light} alt="Logo" class="logo-light" />
        <img src={logoPath_dark} alt="Logo" class="logo-dark" />
        {/* <span>{title}</span> */}
      </a>
    </h1>
  )
}
LogoTitle.css = `
.logo-title {
  /* Tightened bottom margin so the search/explorer below the logo sit closer
     and the explorer starts higher. See QUARTZ.md (LogoTitle / sidebar density). */
  margin: 0 0 0.5rem 0;
}
.logo-title a {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  text-decoration: none;
}
.logo-title img {
  height: auto;
  width: 100%;
  max-width: 100%;
  display: block;
}
.logo-title .logo-dark {
  display: none;
}
:root[saved-theme="dark"] .logo-title .logo-light {
  display: none;
}
:root[saved-theme="dark"] .logo-title .logo-dark {
  display: block;
}
.logo-title span {
  font-size: 1.5rem;
  font-weight: 700;
  line-height: 1.2;
}
`

export default (() => LogoTitle) satisfies QuartzComponentConstructor