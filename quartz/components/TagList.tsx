import { FullSlug, resolveRelative } from "../util/path"
import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
import { classNames } from "../util/lang"

interface Options {
  /** Tags matching this predicate are hidden from the list */
  filter?: (tag: string) => boolean
  /** Title shown above the tag list; defaults to "Tags" */
  title?: string
}

export default ((userOpts?: Options) => {
  const TagList: QuartzComponent = ({ fileData, displayClass }: QuartzComponentProps) => {
    const allTags = fileData.frontmatter?.tags
    if (!allTags || allTags.length === 0) return null

    const tags = userOpts?.filter ? allTags.filter((t) => !userOpts.filter!(t)) : allTags
    if (tags.length === 0) return null

    return (
      <div class={classNames(displayClass, "taglist-container")}>
        <h3>{userOpts?.title ?? "Tags"}</h3>
        <ul class="tags">
        {tags.map((tag) => {
          const linkDest = resolveRelative(fileData.slug!, `tags/${tag}` as FullSlug)
          return (
            <li>
              <a href={linkDest} class="internal tag-link">
                {tag}
              </a>
            </li>
          )
        })}
        </ul>
      </div>
    )
  }

  TagList.css = `
.tags {
  list-style: none;
  display: flex;
  padding-left: 0;
  gap: 0.4rem;
  margin: 1rem 0;
  flex-wrap: wrap;
}

.section-li > .section > .tags {
  justify-content: flex-end;
}
  
.tags > li {
  display: inline-block;
  white-space: nowrap;
  margin: 0;
  overflow-wrap: normal;
}

a.internal.tag-link {
  border-radius: 8px;
  background-color: var(--highlight);
  padding: 0.2rem 0.4rem;
  margin: 0 0.1rem;
}
`

  return TagList
}) satisfies QuartzComponentConstructor
