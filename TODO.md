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

The full A–P vault audit pass is complete; closed items live in git history. The letter labels below (G, H, J, K, L, M) refer to the original audit sections for traceability. Everything here is live, actionable, or parked behind a trigger.

- [ ] **Sensitive-data definition.** Open question carried from earlier: European rules on the definition of sensitive data outside of health.
- [ ] **FAIRsharing identifier.** Submission made, identifier not yet assigned. Confirm the ID once issued and add it to the `index.md` Citing section alongside the existing Zenodo, bio.tools, and w3id entries.
- [ ] **Wikidata item.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20741803; `described at URL` = https://w3id.org/openneuroscience/graph.
- [ ] **Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.
- [ ] **Zenodo record.** Update the description text and Related works field to use the confirmed path https://w3id.org/openneuroscience/graph (the record currently shows the older w3id.org/openneuroscience). Consider changing the resource type from Other to Software.
- [ ] **Publishing DCAT metadata.** The graph already carries DCAT relationships in prose (in node `## Connections` sections, e.g. [[Recherche Data Gouv]] `implements: [[DCAT]]`), so the catalogue structure exists in human-readable form. Decide whether and how to *emit* machine-harvestable DCAT (or schema.org / RO-Crate) for the graph itself, so it can be harvested by registries (EOSC, FAIRsharing, re3data) rather than only registered manually. Open question: generate a DCAT/RDF serialisation as a Quartz build step, or maintain a separate catalogue export. Decide before any claim that the graph is machine-harvestable; for now the registrations ([[FAIRsharing]] 8243, [[bio.tools]], w3id, Zenodo DOI) are the discoverability surface.
- [ ] **Delete stale superseded perspective file.** The old combined `Data Description and Discoverability` perspective was split into [[Ontologies]] and [[Data Discoverability]] and moved out of `content/` to `Data Description and Discoverability.superseded.md` at the repo root (no longer published). Delete whenever convenient.
- [ ] **Canada perspective section.** [[OPC]], [[CONP]], and [[TOSI]] exist. Add a Canada section to the North America perspective when a third Canadian node is added (Tri-Agency the natural next step).
- [ ] **Computational perspective expansion.** Perspective exists. Next-expansion trigger: NEURON, NEST, or NetPyNE added as a simulation-engine node.
- [ ] **Global South / Africa expansion** (carried from the harvested Africa audit, 2026-06). The [[CAMERA]]/[[AfNiA]] cluster and the [[Global South]] Africa section exist. None blocking, each actionable when sources surface: country breadth beyond Nigeria/South Africa is thin, so search for non-Nigerian open neuroimaging datasets (Ghana, Ethiopia, South Africa) as AfNiA expands; reconfirm [[AfNiA]] live-access status before treating it as a live general repository rather than an emerging-archive initiative (one public release as of the 2026-06 check; sources still describe the aggregated repository in the future tense); Francophone, Lusophone, and Arabic-language sources were under-represented in the v0.1 audit pass; refresh dated bibliometric figures (the ~0.36% combined-output figure) before any article use, the cleaner Scientific Data 2025 figure ("less than 1 percent of global research output") is already used in the perspective.

---

## Working notes to preserve

Operational lore about working in this vault (not node-authoring rules, those live in `CONTRIBUTING.md`):

- `search_files` is unreliable for existence checks (it has returned no-match for nodes that exist, e.g. NKI-RS, EPINOV). Always confirm a file's absence with a directory listing, never a failed search.
- The data-protection-authority set (CNIL, EDPB, BfDI, AP, FDPIC, ICO, IMY, OPC) and the DMP-tool set (OPIDoR, DMPTool, DMP Online, DSW) are models of internal consistency; use them as the reference template when reconciling messier clusters.
- Inline HTML comments documenting deliberate non-nodes (`ALBA Network.md` names FENS/SfN, `CIC Neurosciences.md` names Inserm) are good practice wherever prose names a load-bearing non-node.
