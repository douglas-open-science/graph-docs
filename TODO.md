# TODO — Open Neuroscience Graph

## Overview of this file

Working notes for graph maintenance and growth. It holds only live, actionable, or parked-behind-a-trigger items. Finalized decisions are not kept here:

- The record of entities evaluated and **not** added as nodes (deferred and declined, with the test each failed and its reopen trigger) lives in `LEDGER.md` at the repository root, beside `CONTRIBUTING.md`.
- Completed work is recorded in the git history and in the nodes themselves, not in a narrative log here.

See `CONTRIBUTING.md` for the editing workflow, pre-edit gate, link discipline, and accuracy standards. See `DATAVIEW.md` for live queries surfacing unverified nodes, verified-but-undated nodes, isolated (zero-outlink) nodes, and type mismatches.

### How to work on a node
1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory.
2. Read the node.
3. Identify claims needing verification (regulatory status, figures, governance relationships).
4. Search primary sources.
5. Draft edits and run through the pre-edit gate before submitting.
6. Add `verified: true` only if all information is verified from direct sources; ensure primary sources are in `## Resources`.

---

## Open audit items

The full A–P vault audit pass is complete; closed items live in git history. These are the remaining open threads, grouped by the original audit letter.

### G. Missing connections — non-node confirmation

- [ ] **`Donders Institute.md`**, **`CNEURO.md`**, **`Mount Sinai`** name tools/datasets (FieldTrip, qEEGt/CBRAIN, CommonMind/PsychENCODE/BioMe) as prose-only. Confirmed deliberate non-nodes; remaining action is only to ensure they appear in `LEDGER.md` if gate-eligible (overlaps the H LEDGER-rows batch below).

### H. Missing nodes — LEDGER rows

- [ ] **Confirm LEDGER rows** for the prose-named non-nodes so they're visible to the gate: Galaxy/usegalaxy, NSG, SpiNNaker, BrainScaleS, Nipoppy, NeuroDebian, FieldTrip, Icy/BioImageIT, BrainGlobe, CBRAIN, Global Brain Consortium, H3Africa, Neuromatch, LAC-CD, GBHI, CommonMind/PsychENCODE, gnomAD, BioMe, Bgee, Brainstorm, WorkflowHub, Athena. (FENS/SfN/Inserm/Dartmouth are already documented as deliberate exclusions via inline comments — good practice.) Research-heavy; best done when web search is healthy.

### J. Jargon / plain-language

- [ ] **Broad sweep of genomics/clinical Standards** for first-two-sentence acronym density. The specifically flagged nodes (VRS, OSIRIS, Neurobagel, PROV-O, NIDM) are done. Still open: the open-ended sweep across the wider genomics/clinical Standards set, including **`EVA.md`**'s denser later sections ("variant-level," "INSDC," "rs# identifiers," "CNVs" — the Overview itself is acceptably glossed). User verifies all J rewrites at push.

### K. Structural / template consistency — opportunistic tail

- [ ] **Opportunistic K trims.** Policy is set (the "body section earns its place" function test in CONTRIBUTING) and all originally-flagged nodes are trimmed. Remaining nodes with extra sections not on the original flag list can be run through the same test opportunistically when next touched; most are likely fine (standards nodes tend to pass). Candidates noted in passing: INM Jülich ("Open Data Infrastructure"), EDS AP-HP, OSIRIS, LORIS ("Confirmed Institutional Users"), BIDS. [[Paris Brain Institute]]'s large Core-Facilities enumeration was judged **justified** (enumerate-a-set case, passes the test) — leave it.

### L. Frontmatter / metadata

- [~] **Founding-year confirmations — one of three confirmed.** [[Réseau Français de la Recherche Reproductible|FrRR]] → **2023 CONFIRMED** and `verified: true` (first meeting at Institut Pasteur 8–9 March 2023; no prior activity under this name). Two remain `verified: false`, founding year unconfirmable from sources reached: [[INM Jülich]] → 2008 (official fz-juelich.de pages state no founding year; neuroscience at Jülich dates to 1964 with the INM a later reorganisation — 2008 has no primary-source confirmation, kept as best-available anchor); [[Open Neuroscience]] → 2012 (platform verified, but no source seen states 2012; needs the specific Simons Foundation profile to confirm). Both re-dated `last_reviewed: 2026-06-27`.
- [ ] **Tag ordering** — some nodes lead with `icm/...` before `type/` (HBP, OpenNeuro, BIDS); others put `type/` first. Cosmetic; normalize only if any tooling assumes order.

### M. Glossary

- [ ] **`last_reviewed: 2026-05-13`** predates several added nodes. Bump only after a Glossary completeness check confirms every node has its full-name and abbreviation rows per the publishing checklist (that check hasn't been run).

---

## Standing TODO (non-audit)

- European rules on the definition of sensitive data outside of health?
- **FAIRsharing.** Submission made, identifier not yet assigned. Confirm the ID once issued and add it to the `index.md` Citing section alongside the existing Zenodo, bio.tools, and w3id entries.
- **Wikidata.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20741803; `described at URL` = https://w3id.org/openneuroscience/graph.
- **Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.
- **Zenodo record.** Update the description text and Related works field to use the confirmed path https://w3id.org/openneuroscience/graph (the record currently shows the older w3id.org/openneuroscience). Consider changing the resource type from Other to Software.
- **Publishing DCAT metadata.** The graph already carries DCAT relationships in prose (in node `## Connections` sections, e.g. [[Recherche Data Gouv]] `implements: [[DCAT]]`), so the catalogue structure exists in human-readable form. Think about whether and how to *emit* machine-harvestable DCAT (or schema.org / RO-Crate) for the graph itself, so it can be harvested by registries (EOSC, FAIRsharing, re3data) rather than only registered manually. Open question: generate a DCAT/RDF serialisation as a Quartz build step, or maintain a separate catalogue export. Decide before any claim that the graph is machine-harvestable; for now the registrations ([[FAIRsharing]] 8243, [[bio.tools]], w3id, Zenodo DOI) are the discoverability surface.
- **Stale superseded perspective file.** The old combined `Data Description and Discoverability` perspective was split into [[Ontologies]] and [[Data Discoverability]] and moved out of `content/` to `Data Description and Discoverability.superseded.md` at the repo root (no longer published). Delete it whenever convenient.
- **Canada** ([[OPC]]) — [[CONP]] and [[TOSI]] exist. Add a Canada section to the North America perspective when a third Canadian node is added (Tri-Agency the natural next step).
- **Computational perspective expansion** — Perspective exists. Next-expansion trigger: NEURON, NEST, or NetPyNE added as a simulation-engine node.
- **Global South / Africa expansion** — *carried from the harvested Africa audit, 2026-06.* The [[CAMERA]]/[[AfNiA]] cluster and the [[Global South]] Africa section exist. Remaining expansion work, none blocking, each actionable when sources surface:
  - Country breadth beyond Nigeria/South Africa is thin; search for non-Nigerian open neuroimaging datasets (Ghana, Ethiopia, South Africa) as AfNiA expands.
  - Reconfirm [[AfNiA]] live-access status before treating it as a live general repository rather than an emerging-archive initiative (one public release as of the 2026-06 check; sources still describe the aggregated repository in the future tense).
  - Francophone, Lusophone, and Arabic-language sources were under-represented in the v0.1 audit pass.
  - Refresh dated bibliometric figures (the ~0.36% combined-output figure) before any article use; the cleaner Scientific Data 2025 figure ("less than 1 percent of global research output") is already used in the perspective.

---

## Good-practice patterns to preserve and propagate

- Inline HTML comments documenting deliberate non-nodes: `ALBA Network.md` (FENS/SfN), `CIC Neurosciences.md` (Inserm). Propagate wherever prose names a load-bearing non-node.
- Authority nodes (FAIR Principles, RDA, OBO Foundry, GA4GH, INCF, EOSC, ELIXIR) correctly keeping minimal outgoing edges and letting backlinks carry structure.
- The data-protection-authority set (CNIL, EDPB, BfDI, AP, FDPIC, ICO, IMY, OPC) and the DMP-tool set (OPIDoR, DMPTool, DMP Online, DSW) are models of internal consistency — use them as the reference template when reconciling messier clusters.
- `search_files` is unreliable for existence checks (it has returned no-match for nodes that exist, e.g. NKI-RS, EPINOV). Always confirm a file's absence with a directory listing, never a failed search.
- **Two health-data predicate rules** (swept vault-wide during the 2026-06-27 `last_reviewed` backfill; apply to any health/clinical node when next touched):
  - **`endorsedBy: [[CNIL]]` is wrong.** CNIL *authorises/regulates*, it does not endorse. Re-predicate any `endorsedBy: [[CNIL]]` to annotated `relatedTo`. Known correct cases are bounded to the three French health-data warehouses (SNDS, Health Data Hub, EDS AP-HP), all already fixed.
  - **The EHDS relationship is a three-way distinction** the vault was flattening to `endorsedBy`. Check each node's EHDS edge against how the [[EHDS]] node characterises that standard: *designated/mandated* → `endorsedBy` (e.g. HL7 FHIR); *recommended* (TEHDAS) → `recommendedBy` (e.g. OMOP CDM); *referenced* → `relatedTo` (e.g. SNOMED CT).
- **INBS membership uses `memberOf`, not `isPartOf`.** Designated INBS are independent infrastructures associated in the INBS club, not structural parts of it. The designated set (FBI, FLI, IFB, France Génomique, NeurATRIS) all carry `memberOf: [[INBS]]`; the INBS node carries no reverse edges. A node that merely reaches INBS transitively (via FBI or IFB) should carry no direct INBS edge at all.
