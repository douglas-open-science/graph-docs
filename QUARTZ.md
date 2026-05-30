# Quartz Developer Reference

This document records every customisation made to the upstream [Quartz 4](https://quartz.jzhao.xyz/) installation. It is the reference for anyone maintaining the build, adding features, or rebasing onto a newer Quartz version. It is not published.

For content editing see `CONTRIBUTE.md`. For outstanding work see `TODO.md`.

---

## Philosophy

The goal is to keep modifications **minimal and surgical**. Upstream Quartz files are edited only when the desired behaviour cannot be achieved by adding a new file (component, plugin, transformer). Every deviation from upstream is recorded here with its rationale.

---

## Configuration files

### `quartz.config.ts`

The main Quartz configuration. Customisations relative to the upstream default:

- **`FolderMocSlug`** is inserted into the transformer chain before `CrawlLinks`. This ordering is required: slug aliases must be set before link resolution runs. See [FolderMocSlug](#foldermocslug-transformer) below.
- **`ignorePatterns`** excludes `README.md`, `LICENSE.md`, `CONTRIBUTE.md`, `TODO.md`, `DATAVIEW.md`, and `DASHBOARD.md` from the build. These are project management files, not content.
- **`pageTitleSuffix`** is set to the site tagline.
- **`analytics`** is set to `null`. Matomo cookieless analytics is injected directly in `Head.tsx` (see below) rather than via Quartz's built-in analytics config, which previously pointed to Plausible. Setting this to `null` prevents Quartz from injecting any additional analytics script.
- **`baseUrl`** is `openneuroscience.org`.
- Typography uses Schibsted Grotesk (headers), Source Sans Pro (body), IBM Plex Mono (code).

### `quartz.layout.ts`

Full custom layout. Key decisions:

- **`HIDDEN_TAGS`** (`MOC`): tags that exist in frontmatter for Obsidian/Dataview use but should not appear as clickable pills on the published site. Applied via `TagList({ filter: (tag) => HIDDEN_TAGS.has(tag) })`. Note: `type/MOC` is intentionally *not* in this set — it is shown as a tag pill on MOC pages so visitors can navigate to the `type/MOC` tag index.
- **Explorer `filterFn`**: hides the `tags` index page and `CONTRIBUTE` from the sidebar. The CONTRIBUTE link is in the footer instead.
- **Explorer `sortFn`**: enforces directory order Actors → Standards → Resources → Governance → Perspectives, matching the graph legend and index tables. Two constraints apply when writing this function. First, it is serialised with `.toString()` and evaluated client-side, so the `order` array must be inlined inside the function body — any outer-scope `const` is `undefined` at runtime. Second, the correct `FileTrieNode` properties are `displayName` (not `name`) and `isFolder` (not `!file`); using the wrong properties silently returns `undefined` from every comparison, which throws at the `localeCompare` fallback. The fallback sort (folders before files, then alphabetical) mirrors the upstream default.
- **Graph `removeTags`**: retained for reference but is a no-op while `showTags: false`. The list (`icm/uses`, `icm/participates`, `MOC`, `type/MOC`, `type/perspective`) documents which tag nodes would be excluded if tags were re-enabled.
- **Graph `showTags`**: set to `false` in both `localGraph` and `globalGraph`. Tag nodes were distorting the graph by creating artificial clustering hubs (similar to the problem previously identified with MOC and perspective nodes). With tags hidden, the graph shows only direct content-node relationships.
- **`GraphOnContentPages`**: the Graph component is suppressed on pages tagged `type/MOC`. The condition checks `frontmatter.tags.includes("type/MOC")` — the vault uses the tag system for type classification; there is no standalone `type:` frontmatter field. Tag overview pages now show a graph seeded from all nodes carrying that tag; perspective pages seed from their outgoing wikilinks. Both are handled in `graph.inline.ts`.
- **`TagListOnContentPages`**: the TagList component is suppressed on pages tagged `type/MOC`, using the same tag-based condition.
- **Darkmode placement**: `Component.Darkmode()` sits at the bottom of the left column, after the Explorer. On desktop it appears below the file tree. On mobile (with the flex-wrap layout in `custom.scss`) it appears to the right of the Search bar on the second row beneath the logo.
- **HighContrast placement**: `HighContrast()` (custom component, see below) sits immediately after `Component.Darkmode()` in the left column, wrapped together in a `Component.Flex({ direction: "row", gap: "0.5rem" })`. This places both toggles side by side on desktop (where the sidebar is a flex column and each item would otherwise occupy its own row) while preserving the existing mobile behaviour (where the sidebar is already a wrapping flex row and the Flex wrapper is simply one more inline flex item).
- **Mobile sidebar layout**: `Component.MobileOnly(Component.Spacer())` has been removed. The mobile layout is now controlled by CSS in `custom.scss`: the left sidebar wraps, the logo takes the full first row, and Search with Darkmode share the row below.

### `quartz/styles/custom.scss`

The intended extension point for all project-specific CSS. Upstream Quartz leaves this file empty. Current contents:

**Mobile sidebar layout.** On narrow screens the upstream layout places Search and Darkmode to the right of the logo in a single flex row (pushed there by `MobileOnly(Spacer())`). The custom CSS replaces this with a two-row layout: logo full-width on the first row, Search and Darkmode on the second.

- `flex-wrap: wrap` on `.sidebar.left` allows the flex items to wrap.
- `flex: 0 0 100%` on `.logo-title` forces the logo to occupy the full first row.
- `flex: 1 1 auto` on `.search` (mobile only) lets the search bar expand to fill the remaining width on the second row.
- `max-width: none` on `.search` (all screen sizes, outside the media query) overrides the `14rem` cap in `search.scss`. That cap is appropriate in other contexts but clips the search bar in the sidebar on both desktop (where the sidebar is 320px wide) and mobile, leaving a visible gap to the right of the logo.
- `flex-shrink: 0` on `.darkmode` keeps the toggle icon at its natural size to the right of the search bar.

**Mobile right-panel layout.** On narrow screens the right-sidebar widgets (graph, tag list, backlinks) sit in a flex row by default and squeeze together horizontally. A `@media (max-width: 800px)` rule on `.sidebar.right` sets `flex-direction: column` and `width: 100%` on its children to stack them vertically instead.

**Mobile graph-at-top / logo suppression.** On mobile, the graph widget is rendered at the top of the left sidebar (above search/darkmode) via `Component.MobileOnly(GraphOnContentPages)` added as the first `left:` item in both `defaultContentPageLayout` and `defaultListPageLayout` in `quartz.layout.ts`. It renders only on non-MOC pages, so `index.md` and sub-MOC pages keep the logo. A CSS `:has()` rule hides `.logo-title` whenever `.graph.mobile-only` is present in the sidebar — logo and graph are mutually exclusive on mobile without any JS. The mobile graph is styled full-width (`flex: 0 0 100%`) with a 220px height and `touch-action: pan-y` so vertical swipes scroll the page rather than panning the graph canvas. The right-sidebar `.graph` is suppressed on mobile (`.sidebar.right .graph { display: none }`) to avoid showing the graph twice. The graph legend is also hidden in this position to save vertical space (remove that rule in `custom.scss` to restore it).

**Explorer mobile sticky — override required.** `explorer.scss` injects `.page > #quartz-body .sidebar.left:has(.explorer) { position: sticky }` on mobile with specificity `(1,4,0)`. Because `.explorer.desktop-only` is always present in the DOM (it is merely hidden via CSS), `:has(.explorer)` matches on every page, silently overriding `base.scss`'s `position: initial` (specificity `1,3,0`). `custom.scss` counters this with the same selector at the same specificity — winning by cascade order since it is compiled last — restoring `position: static`, `height: auto`, and the correct padding and background.

**`--gray` contrast fix.** The upstream Quartz defaults for `--gray` (`#b8b8b8` in light mode, `#646464` in dark mode) produce contrast ratios of 1.9:1 and 2.9:1 respectively against their background colours — both fail WCAG 2.1 AA (which requires ≥ 4.5:1 for normal text). `custom.scss` overrides both with `:root { --gray: #666666 }` (5.0:1 on `#faf8f8` ✓ AA) and `[saved-theme="dark"] { --gray: #999999 }` (5.9:1 on `#161618` ✓ AA). Because `--gray` is also the fallback fill for untyped graph nodes, those nodes become slightly darker (light mode) or lighter (dark mode) as a side-effect. These selectors share specificity with the originals; `custom.scss` wins by cascade order.

**High contrast mode.** Activated by `saved-contrast="high"` on `<html>`, toggled by `HighContrast.tsx` (see Custom components). Two CSS blocks provide full coverage: `:root[saved-contrast="high"]` for light+high and `:root[saved-contrast="high"][saved-theme="dark"]` for dark+high. Each block overrides all eight core palette variables and all four `--color-node-*` node-colour variables. All values use the Okabe-Ito palette at higher contrast levels for CVD safety. Every text-colour value in both blocks targets WCAG AA or above; rationale and contrast ratios are commented inline. Because `graph.inline.ts` resolves `--color-node-*` via `getComputedStyle` at render time, and `HighContrast.tsx` re-emits `themechange` on toggle, the graph repaints automatically with the new node colours without any script changes.

**CVD-safe node colours.** All four `--color-node-*` CSS variables (in all four theme/contrast combinations) now use the Okabe-Ito palette — the only widely validated 8-colour set designed from first principles to be distinguishable under deuteranopia, protanopia, and tritanopia simultaneously. The previous palette (blue, green, amber, purple) caused Platform nodes (green) and Governance nodes (amber) to appear as near-identical yellow-brown to deuteranopes (~6% of males). Values and contrast ratios are commented inline in `custom.scss`. Shape differentiation (modification 9 in `graph.inline.ts`) provides a redundant non-colour channel for users where even the Okabe-Ito colours present difficulty.

**Upgrade note:** if upstream Quartz changes the mobile breakpoint value in `variables.scss` from `800px`, update the `max-width` media query in `custom.scss` to match.

---

## Custom components

All custom components live in `quartz/components/`. They follow standard Quartz component conventions (`QuartzComponent`, `QuartzComponentConstructor`).

### `LogoTitle.tsx`

Renders the site logo as a clickable link to `/` in place of the text page title. Two `<img>` elements are rendered: `.logo-light` pointing to `/logo.png` and `.logo-dark` pointing to `/logo-dark.png`. CSS toggles visibility based on the `[saved-theme]` attribute set by the dark mode script — `.logo-dark` is hidden by default and shown only when `saved-theme="dark"`. The `<span>` with the text title is present but commented out, making the logo the sole identity element in the sidebar. CSS is scoped to `.logo-title`.

### `ConditionalRender.tsx`

A higher-order component that wraps any `QuartzComponent` and renders it only when a caller-supplied `condition(props)` predicate returns `true`. Forwards all lifecycle hooks (`afterDOMLoaded`, `beforeDOMLoaded`, `css`) from the wrapped component.

Usage pattern:
```ts
ConditionalRender({
  component: Component.TagList(),
  condition: (props) => !props.fileData.frontmatter?.hideTagList,
})
```

### `Flex.tsx`

A layout wrapper that arranges multiple `QuartzComponent`s using CSS flexbox. Accepts `direction`, `wrap`, `gap`, and per-child `grow`, `shrink`, `basis`, `order`, `align`, `justify` settings. Concatenates lifecycle hooks and CSS from all children.

### `OverflowList.tsx`

A `<ul>` variant that adds an `overflow` class and an invisible sentinel `<li>` at the end. An `IntersectionObserver` watches the sentinel and toggles a `gradient-active` class on the list when it is scrolled out of view, allowing CSS to show a fade gradient indicating more items below. Each call to the factory produces a unique `id` so multiple instances can coexist on a page.

### `DesktopOnly.tsx` / `MobileOnly.tsx`

Thin wrappers that pass `displayClass="desktop-only"` or `"mobile-only"` to the wrapped component. These CSS classes must be defined in the stylesheet (they are, in upstream Quartz). Used in `quartz.layout.ts` to hide the Explorer and TableOfContents on mobile.

### `HighContrast.tsx`

Renders a small button with a half-filled circle SVG — the internationally recognised symbol for contrast mode. Clicking toggles `saved-contrast` between `"normal"` and `"high"` on `<html>`, persisting the preference to `localStorage` under the key `"contrast"`. A `beforeDOMLoaded` script (`highcontrast.inline.ts`) reads `localStorage` and sets the attribute before first paint, preventing a flash of un-contrasted content on page load. CSS in `highcontrast.scss` colours the button icon in `--secondary` when the mode is active, providing a visual indicator without JS state. On toggle the script re-emits the `themechange` custom event (with the current `saved-theme` value), causing `graph.inline.ts` to re-render and pick up the updated `--color-node-*` CSS variable values — no modifications to `graph.inline.ts` were needed. The accessibility palette activated by this component is defined entirely in `custom.scss` (see `custom.scss` section above).

### `ReaderMode.tsx`

Renders a reader-mode toggle button using an inline SVG icon. Delegates all behaviour to `quartz/components/scripts/readermode.inline.ts` and `quartz/components/styles/readermode.scss`, both of which are upstream Quartz files. This component is a custom shell that replaces any upstream equivalent.

### `SchemaOrg.tsx`

Injects a `<script type="application/ld+json">` block into every page at build time via `sharedPageComponents.afterBody`. Two block types:

- **MOC pages** (`frontmatter.type === "MOC"`) — `WebSite / LearningResource` block for the knowledge base as a whole, using `https://w3id.org/openneuroscience` as `@id`.
- **All other pages** — `Article` block with `@id` set to `https://w3id.org/openneuroscience/{slug}`, linking back to the site-wide `@id` via `isPartOf`.

`dateModified` is read from `fileData.dates?.modified`, which is populated from Git history by the `CreatedModifiedDate` transformer. `cfg.baseUrl` provides the site URL without hard-coding it. The publisher name is set to `"Open Neuroscience Graph Contributors"` and can be updated in the `PUBLISHER` constant at the top of the file once a permanent affiliation is decided.

---

## Custom plugins and transformers

### `FolderMocSlug` transformer

**File:** `quartz/plugins/transformers/folderMocSlug.ts`  
**Registered in:** `quartz.config.ts`, before `CrawlLinks`

**Problem solved.** Each content directory has a file named `_FolderName.md` that acts as its index (e.g. `Actors/_Actors.md`). Quartz's default `FolderPage` emitter also serves a page at `Actors/`. Without intervention these compete: the folder page is auto-generated and `_Actors.md` gets its own URL at `Actors/_Actors`. Wikilinks like `[[_Actors]]` resolve to the wrong target, and the graph content index cannot find the file under the expected `SimpleSlug`.

**What it does.**

1. Detects files matching the pattern `FolderName/_FolderName.md`.
2. Rewrites `file.data.slug` from `Actors/_Actors` to `Actors/index`. The `/index` suffix is required because `simplifySlug()` produces `Actors/` (with trailing slash) from `Actors/index`, which matches what `FolderPage` sets as `data-slug` on the rendered body element.
3. Strips the leading underscore from `file.data.frontmatter.title` so the page title reads "Actors" not "_Actors".
4. Registers `Actors/_Actors` in `file.data.aliases` so that `AliasRedirects` emits a redirect from `Actors/_Actors.html` → `Actors/`, keeping `[[_Actors]]` wikilinks functional at runtime.

**Key constraint.** Must run before `CrawlLinks` in the transformer chain, because `CrawlLinks` reads `allSlugs` (which still contains the original file-path slug) and resolves links. The alias registered in step 4 is what makes `[[_Actors]]` resolve correctly during that pass.

**Stale file:** `quartz/plugins/transformers/folderMocSlug - Copy.ts` is a leftover draft from an earlier implementation attempt and can be safely deleted.

### `Favicon` emitter — `.toBuffer()` (defensive)

**File:** `quartz/plugins/emitters/favicon.ts`  
**Upstream file, modified**

The original emitter passes the Sharp Transform stream directly to `write()`, which calls `fs.promises.writeFile`. This is valid in Node.js 18+ (the minimum Quartz requirement), so no data loss occurs. The change to `.toBuffer()` is defensive: it resolves the Sharp pipeline to a `Buffer` before the write, making the data-flow explicit and removing dependence on Node.js stream-to-file coercion behaviour that could change across versions.

Note: this change does not affect the ICO format concern described in `Head.tsx` below.

### `Head.tsx` — absolute favicon path and explicit MIME type

**File:** `quartz/components/Head.tsx`  
**Upstream file, modified**

The original `<link rel="icon">` used `joinSegments(baseDir, "static/icon.png")`, producing a relative path that varies by page depth (e.g. `../../static/icon.png` for `Standards/BIDS`). With `enableSPA: true`, the client router changes the URL after initial load without re-fetching HTML, so the relative path set on first load may stop resolving correctly during SPA navigation.

Changed to `<link rel="icon" type="image/png" sizes="any" href="/static/icon.png" />` — an absolute path that is correct from any page at any depth and survives SPA navigation. The `type="image/png"` attribute makes the MIME type explicit; `sizes="any"` signals that the browser can scale the PNG to whatever size the UI requires, which is appropriate for a single scalable source. The now-unused `iconPath` variable was removed.

**Matomo analytics (cookieless):** Two inline `<script>` blocks added just before `</head>`: (1) the Matomo init snippet with `disableCookies()` as the first push — GDPR-compliant, no consent banner required; (2) a `nav` event listener that fires `trackPageView` on each Quartz SPA navigation. Analytics instance at `https://analytics.stephenwhitmarsh.com/`, Site ID 1. When rebasing, re-apply both blocks. If the Matomo instance moves, update the URL in block 1 only.

**Favicon source file:** `quartz/static/icon.png` is read by both the `Favicon` emitter (resized to 48×48 for `favicon.ico`) and the `<link rel="icon">` tag (served at its original resolution via `/static/icon.png`). A high-resolution source (512×512 recommended) gives the browser clean downscaling material for HiDPI displays and gives Sharp a better source to downsample from for `favicon.ico`. To set the favicon, replace `quartz/static/icon.png` with the desired image — copy from `content/` or from a dedicated export of the site logo.

### `CustomFooter.tsx`

Replaces the upstream `Footer` component. The upstream `Footer.tsx` renders `© {year}` twice: once after the Quartz version link and once auto-prepended before the `copyright` config field, producing a duplicate year. `CustomFooter.tsx` is identical in interface and styling but omits the first `© {year}`, giving a clean single copyright line. Using a custom component rather than modifying the upstream file means `Footer.tsx` can be accepted as-is on any Quartz rebase.

### `ContentIndex` emitter — `hideInGraph` field

**File:** `quartz/plugins/emitters/contentIndex.tsx`  
**Upstream file, modified**

Added one optional field to `ContentDetails`:

```ts
hideInGraph?: boolean
```

In the emit loop, this is populated from frontmatter:

```ts
hideInGraph: file.data.frontmatter?.hideInGraph === true,
```

The field passes through into `static/contentIndex.json` automatically (it is not stripped by the `simplifiedIndex` pass, which only removes `description` and `date`). The graph renderer reads this field client-side.

### `graph.inline.ts` — modifications

**File:** `quartz/components/scripts/graph.inline.ts`  
**Upstream file, modified**

Eight modifications have been made to this file.

**1. `hideInGraph` filter:** nodes with `hideInGraph: true` are filtered from the `data` map before graph construction, so they never appear in the graph or generate edges.

**2. Tag-page exemption:** ~~removed~~. Previously, when building tag links for each node, if the current page was a tag overview page (e.g. `tags/icm/uses`) its own tag was exempted from the `removeTags` filter so the graph would not be empty. This exemption became dead code once `showTags: false` was set globally in `quartz.layout.ts`, and has been removed. The `if (showTags)` block itself is retained unchanged from upstream.

**3. Node colour by entity type:** a module-level `nodeColorMap` constant maps `type/` tags to CSS variable names. On each call to `renderGraph`, the CSS variable values are resolved fresh via `getComputedStyle` (so theme changes propagate on re-render) into a `resolvedNodeColors` lookup table. The `color()` function iterates the node's tags and returns the first match, falling back to `--gray` for unmatched nodes. The current-page node (whose `id` equals `slug`) is not special-cased in `color()` — it receives the same type-based fill as any other node. Visual distinction for the current page is instead provided by a 2px `--secondary` stroke ring added to the Pixi `Graphics` object in the node initialisation loop, keeping fill (category) and stroke (current-page indicator) as independent concerns. Previously the current node returned `--secondary` as its fill, overriding its category colour entirely and making it look like an untyped node. Tag nodes continue to receive a 2px `--tertiary` stroke ring (upstream behaviour, unchanged). The previous visited-node colouring (`--tertiary` for nodes in `localStorage`) has been removed. Two files control the category colour output: `nodeColorMap` in `graph.inline.ts` (which `type/` tags map to which CSS variable) and the `--color-node-*` CSS variables in `custom.scss` (the actual colour values, with separate `:root` and `[saved-theme="dark"]` blocks). To remap types, edit `nodeColorMap`; to adjust colours, edit `custom.scss`.

**4. Initial zoom:** `D3Config` now accepts an optional `initialZoom` field (default `1`). When set, the zoom transform is applied immediately after the zoom behavior is attached, centred on the canvas midpoint:

```ts
const tx = (width / 2) * (1 - initialZoom)
const ty = (height / 2) * (1 - initialZoom)
canvasSelection.call(zoomBehavior.transform, zoomIdentity.translate(tx, ty).scale(initialZoom))
```

The local graph uses `initialZoom: 1.3`, equivalent to approximately two scroll-wheel ticks up from the default (`2^0.2 ≈ 1.15` per tick). The global graph uses the default of `1`. Adjust `initialZoom` in `graphConfig` in `quartz.layout.ts` to tune.

**5. Label hover — neighbour labels and correct resting opacity:** Two related fixes to `renderLabels()`.

First, the condition that determines which labels become visible on hover was changed from `hoveredNodeId === nodeId` (exact hovered node only) to `n.active` (hovered node plus all direct neighbours). `n.active` is already set for both by `updateHoverInfo()`, so no data-structure change was needed.

Second, the tween target for non-active labels was changed from `n.label.alpha` (the label's current alpha) to `restingAlpha` (computed from `currentTransform`). The original code froze labels at alpha 1 after hover because `n.label.alpha` was already 1 at the moment `pointerleave` fired — the tween target equalled the current value and nothing changed. The fix mirrors the formula already used in the zoom handler:

```ts
const currentZoomScale = currentTransform.k * opacityScale
const restingAlpha = Math.max((currentZoomScale - 1) / 3.75, 0)
```

At `initialZoom: 0.9` and `opacityScale: 1` this resolves to `0`, so labels fade out cleanly on pointerleave. If the user has zoomed in before hovering, `restingAlpha` is correctly non-zero and labels return to whatever the zoom level warrants.

**7. Tag page and perspective page graph seeding:** When navigating to a `tags/` overview page or a `hideInGraph: true` page (e.g. a perspective), the normal BFS from the current slug produces either an isolated tag-page node or an empty canvas. A conditional block before the neighbourhood BFS handles both:

- **Tag overview pages** (`slug.startsWith("tags/")`): the tag name is extracted from the slug and all content nodes whose `tags` array includes that string are used as BFS seeds. Depth is forced to `0` (show only the tagged nodes themselves) and `initialZoom` to `1`.
- **Hidden pages** (`!data.has(slug)`): the page's outgoing wikilinks are looked up in the unfiltered `fetchData`, filtered to links that exist in the data map, and used as seeds. Depth and `initialZoom` are set the same way.

Edges between the seed nodes are visible in both cases. The page itself does not appear as a node.

**8. Gravity forces for disconnected nodes:** `forceX(0)` and `forceY(0)` are added to the simulation with `strength(0.05)`. These apply a spring-like pull toward `(0, 0)` on every tick. For connected nodes the link force dominates; for disconnected nodes (no visible edges) this prevents them from drifting to the canvas edge under repulsion alone. Increase the strength if disconnected nodes still drift; decrease it if the graph feels too compressed.

**9. Node shape differentiation (CVD accessibility).** A `NodeShape` type (`"circle" | "square" | "diamond" | "triangle"`) and a `nodeShapeMap` constant mirror the structure of `nodeColorMap`, mapping each `type/` tag to a geometric shape. A `shape()` function resolves this per node. In the node initialisation loop the original `.circle()` call is replaced by a `switch` on `nodeShape` that draws the appropriate PixiJS primitive: `.rect()` for square, `.poly()` with four flat-array vertices for diamond, `.poly()` with three for triangle, and `.circle()` otherwise. Area is normalised to approximately `πr²` across all shapes so they appear at comparable visual weight. The `hitArea` remains `new Circle(0, 0, r)` for consistent pointer interaction regardless of shape. Tag nodes always render as circles (they carry no `type/` tag). The stroke ring logic for tag nodes and the current-page node is unchanged — `.stroke()` follows the last drawn shape automatically in PixiJS. The legend in `Graph.tsx` was updated separately to use inline SVGs matching each shape (circle, square, diamond, triangle) instead of the former CSS `.node-dot` circles.

**6. Hero graph container:** The `nav` event listener now also scans for `.hero-graph-container` elements and renders the full graph (depth: -1) into them using the same `renderGraph()` path as the local sidebar graph. Cleanup is registered in `localGraphCleanups` so the PixiJS application is destroyed on SPA navigation. The hero graph is configured via a `data-cfg` attribute on the div, exactly like `graph-container` and `global-graph-container`. See `content/index.md` for the div and `custom.scss` for its sizing CSS.

The hero graph in `content/index.md` is wrapped in a `.hero-graph-outer` div that contains a `.global-graph-icon` button and is followed by a `.global-graph-outer` / `.global-graph-container` pair. Clicking the button calls the existing `renderGlobalGraph()` handler, which finds the `.global-graph-outer` by class name and renders the full graph into the overlay modal. No script changes were needed: because `index.md` is a MOC page, the `Graph` component is suppressed there, so the content-area `global-graph-outer` is the only one on that page and is unambiguously picked up by `getElementsByClassName`. CSS for `.hero-graph-outer` and the standalone `.global-graph-outer` is in `custom.scss`.

The right-panel expand button (`global-graph-icon` in `Graph.tsx`) passes an `expandedGraph` config to the `global-graph-container`. `expandedGraph` inherits all `localGraph` settings and overrides only `initialZoom: 2`, making the same depth-1 neighbourhood fill the larger 80vh canvas proportionally. The user can zoom further interactively. The full vault graph remains accessible on the index page via its hero graph expand button.

**Affected pages** (for the `hideInGraph` filter). The following pages carry `hideInGraph: true` in their frontmatter:

| File | Role |
|---|---|
| `content/index.md` | Root MOC |
| `content/Actors/_Actors.md` | Actors sub-MOC |
| `content/Standards/_Standards.md` | Standards sub-MOC |
| `content/Resources/_Resources.md` | Resources sub-MOC (formerly `_Platforms.md`) |
| `content/Governance/_Governance.md` | Governance sub-MOC |
| `content/Perspectives/_Perspectives.md` | Perspectives sub-MOC |

All 20 individual Perspective pages (e.g. `France.md`, `Neuroimaging Data.md`) also carry `hideInGraph: true`. Perspective pages are curatorial overviews that link to many entity nodes; leaving them in the graph creates artificial clustering around those overview hubs rather than reflecting the entity network itself. Perspective pages remain fully navigable and their backlinks are unaffected — only the graph node and its edges are suppressed.

Any new MOC or structural index page added to the vault should also receive `hideInGraph: true`.

---

## Upgrade notes

When rebasing onto a newer Quartz version:

1. **`favicon.ts`** — the `.toBuffer()` call is defensive only. If upstream changes the Sharp pipeline, verify the output is still valid PNG bytes passed to `write()`.
2. **`Head.tsx`** — check whether the `<link rel="icon">` line changed. Re-apply the absolute `/static/icon.png` href, `type="image/png"` attribute, and `sizes="any"`. Re-apply the two Matomo `<script>` blocks (init snippet and `nav` event listener) immediately before `</head>`.
3. **`quartz.config.ts`** — verify `analytics` remains `null`. If upstream resets it to a provider default, set it back to `null` to prevent a second analytics script running alongside Matomo.
4. **`contentIndex.tsx`** — check whether `ContentDetails` or the emit loop changed. Re-apply the `hideInGraph` field and the frontmatter read.
5. **`graph.inline.ts`** — check whether the `data` map construction, the tag-link loop, or `renderLabels()` changed. Re-apply: the `hideInGraph` filter; the `nodeColorMap` constant and `resolvedNodeColors` resolution; the Okabe-Ito colour comments; the `nodeShapeMap` constant and `NodeShape` type; the `color()` and `shape()` functions; the current-page `--secondary` stroke ring in the node initialisation loop (alongside the existing tag-node `--tertiary` ring); the `switch (nodeShape)` block replacing the original `.circle()` call; the `initialZoom` transform block; the `n.active` condition and `restingAlpha` formula in `renderLabels()`; the hero graph container scan; the tag/perspective page seeding block; and the `forceX`/`forceY` gravity forces.
6. **`Graph.tsx`** — this is an upstream file with one local modification: the `.graph-legend` div uses `<svg class="node-shape">` elements with PixiJS-matching shapes instead of the original `<span class="node-dot">` CSS circles. Re-apply if upstream changes the legend markup.
7. **`quartz.layout.ts`** — re-apply the Explorer `sortFn` with the `order` array inlined inside the function body (not in an outer variable). Verify that `FileTrieNode` still exposes `displayName` and `isFolder` as the correct comparison properties.
8. **`FolderMocSlug`** — verify that `simplifySlug()`, `AliasRedirects`, and the `data-slug` attribute on the body element still behave as expected. The transformer is self-contained so re-applying it is low risk.
9. Custom components in `quartz/components/` are additive and do not touch upstream files. They should survive upgrades without changes. Each custom component must be added to `quartz/components/index.ts` (an upstream file) so it is available as `Component.X` in `quartz.layout.ts`. This is the only modification made to `index.ts`: one import line and one export name per custom component. Components imported directly in `quartz.layout.ts` (currently `ConditionalRender`, `LogoTitle`, `HighContrast`, `SchemaOrg`) bypass the barrel and do not need an `index.ts` entry, but they are registered there anyway for consistency.
10. Delete `quartz/plugins/transformers/folderMocSlug - Copy.ts` if it is still present.
