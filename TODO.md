# TODO — Open Neuroscience Graph

## Overview of this file

Working notes for graph maintenance and growth. It holds only live, actionable, or parked-behind-a-trigger items. Finalized decisions are not kept here:

- The record of entities evaluated and **not** added as nodes (deferred and declined, with the test each failed and its reopen trigger) lives in `LEDGER.md` at the repository root, beside `CONTRIBUTING.md`.
- Completed work is recorded in the git history and in the nodes themselves, not in a narrative log here.
- Durable authoring rules and conventions live in `CONTRIBUTING.md`, not here. This file is only the open work queue.

See `CONTRIBUTING.md` for the editing workflow, pre-edit gate, link discipline, and accuracy standards. See `DATAVIEW.md` for live queries surfacing unverified nodes, verified-but-undated nodes, isolated (zero-outlink) nodes, and type mismatches.

### How to work on a node
1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory.
2. Read the node.
3. Identify claims needing verification (regulatory status, figures, governance relationships).
4. Search primary sources.
5. Draft edits and run through the pre-edit gate before submitting.
6. Add `verified: true` only if all information is verified from direct sources; ensure primary sources are in `## Resources`.

---

## Open items

- [ ] **FAIRsharing identifier.** Submission made, identifier not yet assigned. Confirm the ID once issued and add it to the `index.md` Citing section alongside the existing Zenodo, bio.tools, and w3id entries.
- [ ] **Zenodo record w3id path.** On the Zenodo deposit, update the description text and Related works field to use the confirmed namespace https://w3id.org/openneuroscience/graph (the record currently shows the older https://w3id.org/openneuroscience). One-line consistency fix.
- [ ] **Publishing schema.org metadata for the node graph (Target B).** Decided 2026-06: the graph describes typed entities and relationships, not a catalogue of datasets, so its own machine metadata is a schema.org / Bioschemas job, not DCAT. DCAT stays scoped to the [[DCAT]] node and to prose relationships like [[Recherche Data Gouv]] `implements: [[DCAT]]`. Target A is done: the homepage now emits a schema.org `Dataset` JSON-LD block (in `Head.tsx`, slug-gated to `index`, identifiers sourced from `CITATION.cff` / `codemeta.json`), making the graph harvestable by Google Dataset Search and giving the w3id `@id` a real emission. Remaining (Target B, a genuine project, not a checkbox): emit per-node JSON-LD describing each node as a structured entity, generated as a Quartz build-time emitter that walks parsed nodes (not a hand-maintained export, which would drift from the `## Connections` source of truth). Needs two mapping tables first: `type/` tag to schema.org `@type`, and each predicate to its schema.org / Dublin Core property (the predicate vocabulary in [[Vocabulary]] was already designed against those, so most map directly: `isPartOf`, `fundedBy`, `producedBy` are schema.org as-is; the custom governance predicates `governedBy`/`nationalNodeOf` need a documented local extension or a `relatedTo`-style fallback). DCAT-AP only re-enters scope if the graph is later listed in an EOSC data space.
- [ ] **Canada perspective section.** [[OPC]], [[CONP]], and [[TOSI]] exist. Add a Canada section to the North America perspective when a third Canadian node is added (Tri-Agency the natural next step).
- [ ] **Computational perspective expansion.** Perspective exists. Next-expansion trigger: NEURON, NEST, or NetPyNE added as a simulation-engine node.
- [ ] **Global South / Africa expansion** (carried from the harvested Africa audit, 2026-06). The [[CAMERA]]/[[AfNiA]] cluster and the [[Global South]] Africa section exist. None blocking, each actionable when sources surface: country breadth beyond Nigeria/South Africa is thin, so search for non-Nigerian open neuroimaging datasets (Ghana, Ethiopia, South Africa) as AfNiA expands; reconfirm [[AfNiA]] live-access status before treating it as a live general repository rather than an emerging-archive initiative (one public release as of the 2026-06 check; sources still describe the aggregated repository in the future tense); Francophone, Lusophone, and Arabic-language sources were under-represented in the v0.1 audit pass; refresh dated bibliometric figures (the ~0.36% combined-output figure) before any article use, the cleaner Scientific Data 2025 figure ("less than 1 percent of global research output") is already used in the perspective.

---

## Low priority / someday

Discoverability extras, not load-bearing and not blocking anything. Do if convenient.

- [ ] **Wikidata item.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20181900; `described at URL` = https://w3id.org/openneuroscience/graph.
- [ ] **Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.

---

## Working notes to preserve

Operational lore about working in this vault (not node-authoring rules, those live in `CONTRIBUTING.md`):

- `search_files` is unreliable for existence checks (it has returned no-match for nodes that exist, e.g. NKI-RS, EPINOV). Always confirm a file's absence with a directory listing, never a failed search.
- The data-protection-authority set (CNIL, EDPB, BfDI, AP, FDPIC, ICO, IMY, OPC) and the DMP-tool set (OPIDoR, DMPTool, DMP Online, DSW) are models of internal consistency; use them as the reference template when reconciling messier clusters.
- Inline HTML comments documenting deliberate non-nodes (`ALBA Network.md` names FENS/SfN, `CIC Neurosciences.md` names Inserm) are good practice wherever prose names a load-bearing non-node.
