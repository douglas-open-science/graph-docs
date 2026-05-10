import { QuartzTransformerPlugin } from "../types"
import { FullSlug } from "../../util/path"
import { Root } from "mdast"
import { VFile } from "vfile"

/**
 * Rewrites the slug of a folder MOC file so it serves as the folder's index page.
 *
 * Pattern matched:  FolderName/_FolderName.md
 * Slug rewritten:   FolderName/_FolderName  ->  FolderName/index
 *
 * The /index suffix is required so that simplifySlug() produces "FolderName/" (with
 * trailing slash), which matches the SimpleSlug key used by the graph's content index
 * lookup (FolderPage also sets data-slug="FolderName/index" on the body).
 *
 * Additionally:
 * - Strips the leading underscore from the page title.
 * - Registers the original slug as a file.data.aliases entry so AliasRedirects emits
 *   a redirect from FolderName/_FolderName → FolderName/, keeping [[_FolderName]]
 *   wikilinks functional in other notes.
 */
export const FolderMocSlug: QuartzTransformerPlugin = () => ({
  name: "FolderMocSlug",
  markdownPlugins() {
    return [
      () => (tree: Root, file: VFile) => {
        const slug = file.data.slug as FullSlug | undefined
        if (!slug) return

        const parts = slug.split("/")
        const fileName = parts.pop()
        const folderName = parts[parts.length - 1]

        // Match files named _{folderName} inside folder {folderName}
        if (fileName && folderName && fileName === `_${folderName}`) {
          // Rewrite slug from "Area/Projects/_Projects" -> "Area/Projects/index"
          // Must use /index suffix so simplifySlug() produces a trailing-slash SimpleSlug
          // that matches what FolderPage sets as data-slug on the body (also /index).
          file.data.slug = (parts.join("/") + "/index") as FullSlug

          // Strip the leading underscore from the page title
          if (file.data.frontmatter?.title?.startsWith("_")) {
            file.data.frontmatter.title = file.data.frontmatter.title.slice(1)
          }

          // Register the original slug (e.g. "Actors/_Actors") as an alias on file.data.aliases
          // so that:
          //   1. CrawlLinks finds it in allSlugs (which still contains the file-path slug)
          //      and resolves [[_Actors]] to Actors/_Actors correctly.
          //   2. AliasRedirects emits Actors/_Actors.html → Actors/ so the link works at runtime.
          const originalSlug = (parts.join("/") + "/_" + folderName) as FullSlug
          file.data.aliases = [...(file.data.aliases ?? []), originalSlug]
        }
      },
    ]
  },
})