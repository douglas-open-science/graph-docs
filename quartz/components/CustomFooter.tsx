import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
import style from "./styles/footer.scss"
import { version } from "../../package.json"
import { i18n } from "../i18n"

interface Options {
  links: Record<string, string>
  copyright?: string
  licenseUrl?: string
}

/**
 * CustomFooter — replaces the upstream Footer component.
 *
 * The upstream Footer renders `© {year}` twice: once hardcoded after the Quartz
 * version link and once auto-prepended before the `copyright` config field.
 * This component removes the first instance so the year appears only once.
 *
 * Using a custom component rather than modifying the upstream Footer.tsx keeps
 * the upstream file clean and eliminates a re-apply step on Quartz rebases.
 */
export default ((opts?: Options) => {
  const CustomFooter: QuartzComponent = ({ displayClass, cfg }: QuartzComponentProps) => {
    const year = new Date().getFullYear()
    const links = opts?.links ?? []
    return (
      <footer class={`${displayClass ?? ""}`}>
        <p>
          {i18n(cfg.locale).components.footer.createdWith}{" "}
          <a href="https://quartz.jzhao.xyz/">Quartz v{version}</a>
          {opts?.copyright && <span> · © {year} {opts.copyright}{opts?.licenseUrl ? <span> · <a href={opts.licenseUrl}>CC BY 4.0</a></span> : ""}</span>}
          {Object.entries(links).map(([text, link]) => (
            <span> · <a href={link}>{text}</a></span>
          ))}
        </p>
      </footer>
    )
  }

  CustomFooter.css = style
  return CustomFooter
}) satisfies QuartzComponentConstructor
