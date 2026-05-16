import { PageLayout, SharedLayout } from "./quartz/cfg"
import * as Component from "./quartz/components"
import ConditionalRender from "./quartz/components/ConditionalRender"
import LogoTitle from "./quartz/components/LogoTitle"
import SchemaOrg from "./quartz/components/SchemaOrg"

// Tags that are structural/internal and should not appear in the public tag list.
// type/MOC is intentionally NOT in this set so it renders as a tag pill on MOC pages.
const HIDDEN_TAGS = new Set(["MOC"])

// Explorer config: filter out admin/structural nodes that don't belong in the public sidebar
const explorerConfig = {
  filterFn: (node: any) => ![
    "tags",        // Quartz tag index
    "CONTRIBUTE",  // linked from footer instead
  ].includes(node.slugSegment),
}

// components shared across all pages
export const sharedPageComponents: SharedLayout = {
  head: Component.Head(),
  header: [],
  afterBody: [SchemaOrg()],
  footer: Component.Footer({
    copyright: "Stephen Whitmarsh, Paris Brain Institute",
    licenseUrl: "https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/LICENSE.md",
    links: {
      GitLab: "https://gitlab.com/icm-institute/dac/opensciencegraph",
      Contribute: "https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/CONTRIBUTE.md",
      License: "https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/LICENSE.md",
    },
  }),
}


// Graph shown on non-MOC, non-tag pages. Tag nodes are hidden globally (showTags:
// false) so tag overview pages have no graph content; the condition below suppresses
// the component on all tags/ pages to avoid rendering an empty graph there.
// removeTags is retained for reference but is a no-op while showTags is false.
const graphConfig = {
  localGraph: { showTags: false, removeTags: ["icm/uses", "icm/participates", "MOC", "type/MOC", "type/perspective"], initialZoom: 1.3 },
  globalGraph: { showTags: false, removeTags: ["icm/uses", "icm/participates", "MOC", "type/MOC", "type/perspective"] },
}
const GraphOnContentPages = ConditionalRender({
  component: Component.Graph(graphConfig),
  // Hide on MOC pages (hideInGraph:true means the local graph is always empty)
  // and on all tags/ pages (with showTags:false, tag slugs are not in the data
  // map so the neighbourhood is empty regardless of which tag page is visited).
  condition: (props) =>
    props.fileData.frontmatter?.type !== "MOC" &&
    !props.fileData.slug?.startsWith("tags/"),
})

const TagListOnContentPages = ConditionalRender({
  component: Component.TagList({ filter: (tag) => HIDDEN_TAGS.has(tag) }),
  condition: (props) => props.fileData.frontmatter?.type !== "MOC",
})

// components for pages that display a single page (e.g. a single note)

export const defaultContentPageLayout: PageLayout = {
  beforeBody: [
    Component.Breadcrumbs(),
    // Component.ArticleTitle(),
    // Component.ContentMeta(),
    // Component.TagList(),
  ],
  left: [
    LogoTitle(),
    Component.Search(),
    Component.DesktopOnly(Component.Explorer(explorerConfig)),
    Component.Darkmode(),
  ],
  right: [
    GraphOnContentPages,
    TagListOnContentPages,
    Component.DesktopOnly(Component.TableOfContents()),
    Component.Backlinks(),
  ],
  header: [],
}

// components for pages that display lists of pages  (e.g. tags or folders)
export const defaultListPageLayout: PageLayout = {
  beforeBody: [Component.Breadcrumbs()],
  left: [
    LogoTitle(),
    Component.Search(),
    Component.DesktopOnly(Component.Explorer(explorerConfig)),
    Component.Darkmode(),
  ],
  right: [
    GraphOnContentPages,
    TagListOnContentPages,
    Component.DesktopOnly(Component.TableOfContents()),
    Component.Backlinks(),
  ],
}
