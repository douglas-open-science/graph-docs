import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"

// Persistent namespace base. Update here if the domain changes — all @id values
// derive from this constant.
const W3ID_BASE = "https://w3id.org/openneuroscience"
const PUBLISHER = { "@type": "Organization", name: "Paris Brain Institute" }
const AUTHOR = {
  "@type": "Person",
  name: "Stephen Whitmarsh",
  affiliation: { "@type": "Organization", name: "Paris Brain Institute" },
}
const LICENSE = "https://creativecommons.org/licenses/by/4.0/"
const DESCRIPTION = "A map of the open science ecosystem for neuroscience."

/**
 * Injects a Schema.org JSON-LD <script> block into each page.
 *
 * - MOC pages (type === "MOC") receive a WebSite / LearningResource block
 *   describing the knowledge base as a whole.
 * - All other pages receive an Article block pointing to the w3id.org
 *   persistent URI for that concept.
 *
 * Added to sharedPageComponents.afterBody in quartz.layout.ts.
 * JSON-LD in <body> is valid and is processed by Google and other crawlers.
 * Each page's static HTML has the correct block at build time.
 */
const SchemaOrg: QuartzComponent = ({ fileData, cfg }: QuartzComponentProps) => {
  const siteUrl = `https://${cfg.baseUrl}`
  const slug = fileData.slug ?? ""
  const title = (fileData.frontmatter?.title ??
    fileData.frontmatter?.name ??
    slug) as string
  const modified = fileData.dates?.modified?.toISOString() ?? new Date().toISOString()
  const isMOC = (fileData.frontmatter?.tags as string[] | undefined)?.includes("type/MOC") ?? false

  const jsonLd = isMOC
    ? {
        "@context": "https://schema.org",
        "@type": ["WebSite", "LearningResource"],
        "@id": W3ID_BASE,
        name: "Open Neuroscience Graph",
        url: siteUrl,
        description: DESCRIPTION,
        license: LICENSE,
        publisher: PUBLISHER,
        author: AUTHOR,
        dateModified: modified,
      }
    : {
        "@context": "https://schema.org",
        "@type": "Article",
        "@id": `${W3ID_BASE}/${slug}`,
        isPartOf: { "@id": W3ID_BASE },
        headline: title,
        url: `${siteUrl}/${slug}`,
        dateModified: modified,
        license: LICENSE,
        publisher: PUBLISHER,
        author: AUTHOR,
      }

  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
    />
  )
}

export default (() => SchemaOrg) satisfies QuartzComponentConstructor
