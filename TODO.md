# TODO — Open Neuroscience Graph

## Overview of this file

Working notes for graph maintenance and growth. It holds only live, actionable, or parked-behind-a-trigger items. Finalized decisions are not kept here:

- The record of entities evaluated and **not** added as nodes (deferred and declined, with the test each failed and its reopen trigger) lives in `LEDGER.md` at the repository root, beside `CONTRIBUTING.md`.
- Completed work is recorded in the git history and in the nodes themselves, not in a narrative log here.

See `CONTRIBUTING.md` for the editing workflow, pre-edit gate, link discipline, and accuracy standards. See `DATAVIEW.md` for live queries surfacing unverified nodes, empty Connections, and type mismatches.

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

### B. Reverse-direction edges — one node still open

- [~] **`INBS.md`** — partially cleaned (three redundant forward edges and the IBiSA reverse duplicate removed). **Two forward edges remain** (`relatedTo: [[France BioImaging]]`, `relatedTo: [[France Life Imaging]]`) because neither child carries an INBS backlink, so removing them would drop the relationship entirely. Proper fix: verify whether FBI and FLI are formally INBS members, and if so add `isPartOf: [[INBS]]` to each child, then remove the two forward edges from the parent. Blocker: FBI's stated identity is "national node of Euro-BioImaging" and FLI's Connections claim no clear INBS membership — confirm before asserting it.

### C. Predicate vocabulary — parked reflection

- [ ] **Advocacy-style predicate question.** Across the audit, `relatedTo` became the catch-all for "adopts / operates under / aligns with / advocates" (e.g. the former `advocates:`, and the cluster of `implements:` → `relatedTo` changes on KISN/Sorbonne/Health-RI/ANR/EC Open Science, and the IHE `extends` question below). Serviceable but lossy. Decide whether to introduce a dedicated predicate (e.g. `adopts` or `alignsWith`) or to document the broadened `relatedTo` usage explicitly in Vocabulary.md. Intersects N-b (funder↔Plan S) and the IHE predicate follow-up.

### D. Predicate follow-up

- [ ] **`IHE.md`** — the four `extends:` lines (to HL7 FHIR, DICOM, SNOMED CT, LOINC) were split one-per-line, but `extends` is arguably wrong: IHE profiles orchestrate how these standards are applied together, they don't derive from or extend them. Re-predicate (likely `relatedTo` with annotations, or a dedicated "profiles" predicate). Tied to the section C reflection.

### G. Missing connections — non-node confirmation

- [ ] **`Donders Institute.md`**, **`CNEURO.md`**, **`Mount Sinai`** name tools/datasets (FieldTrip, qEEGt/CBRAIN, CommonMind/PsychENCODE/BioMe) as prose-only. Confirmed deliberate non-nodes; remaining action is only to ensure they appear in `LEDGER.md` if gate-eligible (overlaps the H LEDGER-rows batch below).

### H. Missing nodes — gate evaluation

- [~] **INDI** — named as a [[Neurobagel]] public node and in [[NKI-RS]] prose. **Evaluation started, parked — web search was down (500s/timeouts) so current operational status could not be confirmed.** In-vault evidence: Neurobagel lists "INDI" as one of three public query nodes (prose); NKI-RS references INDI only as a Resources URL (the INDI Enhanced NKI-RS portal), not in prose or Connections. Provisional read (training knowledge, **unconfirmed**): a dataset-release umbrella (FCP/1000 Functional Connectomes, ABIDE, ADHD-200, CoRR, Enhanced NKI-RS) hosted on [[NITRC]], major releases ~2010–2015 — on which read it would **decline** (no clean `type/` fit, T2; opens the dataset-portal precedent, T5; relationships already carried by [[NITRC]], [[OpenNeuro]], [[NKI-RS]]). **Before finalising, verify:** is INDI currently an *active, governed ongoing* data-sharing programme (could flip T2 toward a borderline `type/programme`/`type/network` admit), or a *legacy portal brand*? Legacy → decline with LEDGER row (`PF-F--`, reopen trigger = becomes active governed programme, or Neurobagel-node status becomes a modeled edge type). Active/governed → re-run the gate as a possible admit.
- [ ] **Confirm LEDGER rows** for the prose-named non-nodes so they're visible to the gate: Galaxy/usegalaxy, NSG, SpiNNaker, BrainScaleS, Nipoppy, NeuroDebian, FieldTrip, Icy/BioImageIT, BrainGlobe, CBRAIN, Global Brain Consortium, H3Africa, Neuromatch, LAC-CD, GBHI, CommonMind/PsychENCODE, gnomAD, BioMe, Bgee, Brainstorm, WorkflowHub, Athena. (FENS/SfN/Inserm/Dartmouth are already documented as deliberate exclusions via inline comments — good practice.) Research-heavy; best done when web search is healthy.

### J. Jargon / plain-language

- [ ] **Broad sweep of genomics/clinical Standards** for first-two-sentence acronym density. The specifically flagged nodes (VRS, OSIRIS, Neurobagel, PROV-O, NIDM) are done. Still open: the open-ended sweep across the wider genomics/clinical Standards set, including **`EVA.md`**'s denser later sections ("variant-level," "INSDC," "rs# identifiers," "CNVs" — the Overview itself is acceptably glossed). User verifies all J rewrites at push.

### K. Structural / template consistency — two user decisions pending

- [ ] **Template drift (vault-wide).** The node template specifies three body sections (Overview/Connections/Resources), but a large share of nodes add extra prose sections (among many: BIDS, NWB, DICOM, OMOP CDM, HL7 FHIR, EVA, Neurobagel, OSIRIS, Human Brain Project [7 subsections], OpenNeuro, EGA, ENA, OHDSI, ClinGen, EDS AP-HP, SNDS, Health Data Hub, BBMRI-ERIC, ELIXIR, EMBL, Paris Brain Institute, ANS). The dominant structural inconsistency. **Decide a policy:** sanction a controlled set of optional H2 sections in the template/CONTRIBUTING, or trim. The encyclopedic nodes (HBP, Neurobagel, OMOP CDM, ANS, SNDS) read as articles, drifting from the plain-language promise.
- [~] **Empty/absent Connections heading convention.** Edge-free authority/antecedent nodes appear in two shapes: heading present but empty (`Vrije Universiteit Amsterdam.md`, `INCF.md`) vs. no Connections heading at all (`CURE-ND.md`, `OHDSI.md`). VU Amsterdam confirmed to legitimately belong in the edge-free category (its only candidates are universal-FAIR compliance or already-backlinked Spinoza). **Decision left for user, with suggestion: always include the `## Connections` heading even when empty** — keeps the section skeleton uniform, signals "relationships carried by backlinks" intentionally, and is the smaller edit (only CURE-ND and OHDSI lack it). Pair with a carve-out list in the isolated-nodes DATAVIEW query for known authority/antecedent nodes (INCF, OHDSI, CURE-ND, FAIR Principles, RDA, OBO Foundry, GA4GH, EOSC, ELIXIR, arXiv, VU Amsterdam). Once confirmed: add the two missing headings and document the rule in CONTRIBUTING + the template.

### L. Frontmatter / metadata

- [ ] **Founding-year confirmations** (added with `verified: false` as best-available anchors — confirm and flip to `verified: true`): `Open Neuroscience.md` → 2012 (solid, Simons Foundation profile); `Réseau Français de la Recherche Reproductible.md` → 2023 (anchor only — first-meeting year, may predate; verify against the FrRR 2024 activity report); `INM Jülich.md` → 2008 (anchor only — when atlas work moved there, not unambiguously the founding date; verify against an official INM history page).
- [ ] **`last_reviewed` missing despite `verified: true`** — affects a large share of nodes (NEMAR, EVA, BrainLife.io, Neurobagel, OpenNeuro, OSIRIS, BIDS, NWB, DICOM, NIDM, PROV-O, HL7 FHIR, OMOP CDM, SNOMED CT, LOINC, HPO, OMIM, ORDO, ChEBI, GO, Cell Ontology, UBERON, CDISC, MedDRA, MeSH, NCIT, RxNorm, CIFTI, FASTQ, VCF, SAM-BAM-CRAM, HED, AnnData, and many more). The template ties `last_reviewed` to `verified: true`. Run the DATAVIEW "verified-but-no-last_reviewed" query and backfill.
- [ ] **`status` vocabulary drift** — DATAVIEW documents `active / legacy / proposed`, but `Human Brain Project.md` and `EPINOV.md` use `completed` (EPINOV also has an ad-hoc `closed: 2023`). Reconcile: add `completed` to the documented set or retype, and document or drop `closed:`.
- [ ] **Tag ordering** — some nodes lead with `icm/...` before `type/` (HBP, OpenNeuro, BIDS); others put `type/` first. Cosmetic; normalize only if any tooling assumes order.

### M. Glossary

- [ ] **`last_reviewed: 2026-05-13`** predates several added nodes. Bump only after a Glossary completeness check confirms every node has its full-name and abbreviation rows per the publishing checklist (that check hasn't been run).

### N. Predicate-consistency — two one-time decisions

- [ ] **Funder ↔ cOAlition S / Plan S** is modeled several ways (`memberOf: [[cOAlition S]]`, `implements: [[Plan S]]`, `relatedTo`). Decide one canonical predicate for "X is a Plan S signatory / cOAlition S member," so every funder node looks the same. (EC Open Science's two edges were already shifted `implements` → `relatedTo` in the C pass, so revisit the full set together.) *Candidate canonical form: `memberOf: [[cOAlition S]]` on the funder node, Plan S compliance left to prose.*
- [ ] **Facility ↔ national-network membership** — `isPartOf` (general membership, e.g. PBI in France Life Imaging via CENIR) vs `nationalNodeOf` (the designated national node, e.g. Institut Curie's PICT-IBiSA in France BioImaging). `nationalNodeOf` is strictly more specific and carries real extra information; the apparent inconsistency is likely intentional and correct per case. **Confirm per case rather than blanket-normalise.**

---

## Standing TODO (non-audit)

- [x] **Ontology / vocabulary layer — perspective section and About.md schema both DONE.** Perspective: expanded `[[Data Description and Discoverability]]` with an "Ontologies and controlled vocabularies" section (OBO Foundry coordination; division of labour across anatomy [[UBERON]], cell type [[Cell Ontology]], molecular function [[GO]]/[[ChEBI]], phenotype the [[HPO]]/[[MP]] split plus [[NBO]], disease [[MONDO]]). About.md: built a five-slide "Example: Ontologies" sequence — (1) anatomy/cells/molecules, (2) phenotype and behaviour, (3) disease harmonisation (MONDO over ICD/OMIM/ORDO), (4) disease coding and the research bridge (SNOMED/ICD/MeSH → MONDO), (5) coding a clinical record (the field-by-field terminology layer held in [[OMOP CDM]], answering how OMOP/CDISC relate to the terminologies: container vs contents). All edges are real vault relationships; flow-style diagrams matching the genomics/health idiom (no subgraph boxes, meaningful edge labels, no OBO fan-in). **Review at push:** confirm the five mermaid diagrams render cleanly in a local Quartz build (the slide-4/5 split and the OMOP fan in 5 are the ones to eyeball).
- European rules on the definition of sensitive data outside of health?
- **FAIRsharing.** Submission made, identifier not yet assigned. Confirm the ID once issued and add it to the `index.md` Citing section alongside the existing Zenodo, bio.tools, and w3id entries.
- **Wikidata.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20741803; `described at URL` = https://w3id.org/openneuroscience/graph.
- **Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.
- **Zenodo record.** Update the description text and Related works field to use the confirmed path https://w3id.org/openneuroscience/graph (the record currently shows the older w3id.org/openneuroscience). Consider changing the resource type from Other to Software.
- **Publishing DCAT metadata.** The graph already carries DCAT relationships in prose (in node `## Connections` sections, e.g. [[Recherche Data Gouv]] `implements: [[DCAT]]`), so the catalogue structure exists in human-readable form. Think about whether and how to *emit* machine-harvestable DCAT (or schema.org / RO-Crate) for the graph itself, so it can be harvested by registries (EOSC, FAIRsharing, re3data) rather than only registered manually. Open question: generate a DCAT/RDF serialisation as a Quartz build step, or maintain a separate catalogue export. Decide before any claim that the graph is machine-harvestable; for now the registrations ([[FAIRsharing]] 8243, [[bio.tools]], w3id, Zenodo DOI) are the discoverability surface.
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
