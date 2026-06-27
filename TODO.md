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

- [ ] **(G) Non-node prose confirmation.** `Donders Institute.md`, `CNEURO.md`, and `Mount Sinai` name tools/datasets (FieldTrip, qEEGt/CBRAIN, CommonMind/PsychENCODE/BioMe) as prose-only. Confirmed deliberate non-nodes; remaining action is only to ensure they appear in `LEDGER.md` if gate-eligible (overlaps the LEDGER-rows item below).
- [ ] **(H) Confirm LEDGER rows** for the prose-named non-nodes so they're visible to the gate: Galaxy/usegalaxy, NSG, SpiNNaker, BrainScaleS, Nipoppy, NeuroDebian, FieldTrip, Icy/BioImageIT, BrainGlobe, CBRAIN, Global Brain Consortium, H3Africa, Neuromatch, LAC-CD, GBHI, CommonMind/PsychENCODE, gnomAD, BioMe, Bgee, Brainstorm, WorkflowHub, Athena. (FENS/SfN/Inserm/Dartmouth are already documented as deliberate exclusions via inline comments.) Research-heavy; best done when web search is healthy.
- [ ] **(J) Jargon sweep of genomics/clinical Standards** for first-two-sentence acronym density. The specifically flagged nodes (VRS, OSIRIS, Neurobagel, PROV-O, NIDM) are done. Still open: the open-ended sweep across the wider genomics/clinical Standards set, including `EVA.md`'s denser later sections ("variant-level," "INSDC," "rs# identifiers," "CNVs" — the Overview itself is acceptably glossed). User verifies all J rewrites at push.
- [ ] **(K) Opportunistic structural trims.** Policy is set (the "body section earns its place" function test in `CONTRIBUTING.md`) and all originally-flagged nodes are trimmed. Remaining nodes with extra sections not on the original flag list can be run through the same test opportunistically when next touched; most are likely fine (standards nodes tend to pass). Candidates noted in passing: INM Jülich ("Open Data Infrastructure"), EDS AP-HP, OSIRIS, LORIS ("Confirmed Institutional Users"), BIDS. [[Paris Brain Institute]]'s large Core-Facilities enumeration was judged justified (enumerate-a-set case, passes the test); leave it.
- [ ] **(L) Founding-year confirmations — two unconfirmed.** [[Réseau Français de la Recherche Reproductible|FrRR]] is confirmed (2023, `verified: true`). Two remain `verified: false`, founding year unconfirmable from sources reached: [[INM Jülich]] → 2008 (official fz-juelich.de pages state no founding year; neuroscience at Jülich dates to 1964 with the INM a later reorganisation, 2008 has no primary-source confirmation, kept as best-available anchor); [[Open Neuroscience]] → 2012 (platform verified, but no source seen states 2012; needs the specific Simons Foundation profile to confirm). Both dated `last_reviewed: 2026-06-27`.
- [ ] **(L) Tag ordering.** Some nodes lead with `icm/...` before `type/` (HBP, OpenNeuro, BIDS); others put `type/` first. Cosmetic; normalize only if any tooling assumes order.
- [ ] **(M) Glossary review-date bump.** `Glossary.md`'s `last_reviewed: 2026-05-13` predates several added nodes. Bump only after a completeness check confirms every node has its full-name and abbreviation rows per the publishing checklist (that check hasn't been run).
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
