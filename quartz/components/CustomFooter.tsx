import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
import style from "./styles/footer.scss"

interface Options {
  links: Record<string, string>
  copyright?: string
  licenseUrl?: string
}

/**
 * CustomFooter — replaces the upstream Footer component.
 *
 * Two reasons this exists rather than editing the upstream Footer.tsx:
 * 1. The upstream Footer renders `© {year}` twice: once hardcoded after the
 *    Quartz version link and once auto-prepended before the `copyright` config
 *    field. This component emits the year only once.
 * 2. It shortens the Quartz credit to just "Quartz" (no "Created with" preamble,
 *    no version number) so the footer fits on one line at normal page width and
 *    needs no edit on Quartz version bumps.
 *
 * Keeping this as a custom component leaves the upstream Footer.tsx clean and
 * removes a re-apply step on Quartz rebases.
 */
export default ((opts?: Options) => {
  const CustomFooter: QuartzComponent = ({ displayClass }: QuartzComponentProps) => {
    const year = new Date().getFullYear()
    const links = opts?.links ?? []
    return (
      <footer class={`${displayClass ?? ""}`}>
        <p>
          {opts?.copyright && <span>© {year} {opts.copyright}{opts?.licenseUrl ? <span> · <a href={opts.licenseUrl}>CC BY 4.0</a></span> : ""}</span>}
          {Object.entries(links).map(([text, link]) => (
            <span> · <a href={link}>{text}</a></span>
          ))}
          <span> · Built with <a href="https://quartz.jzhao.xyz/">Quartz</a></span>
        </p>
      </footer>
    )
  }

  CustomFooter.css = style
  return CustomFooter
}) satisfies QuartzComponentConstructor
