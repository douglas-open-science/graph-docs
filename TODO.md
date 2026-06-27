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

### C. Predicate vocabulary — RESOLVED

- [x] **Advocacy-style predicate question — DONE.** Decided against a new `adopts`/`alignsWith` predicate (would break the rule that every predicate maps to an established vocabulary). Instead documented a disposal rule in `Vocabulary.md` ("Adopting, aligning with, or advocating a standard or framework"): hard technical use → `implements`/`requires`; formal membership → `memberOf`/`isPartOf`; near-universal compliance → prose, no edge (consistency test); genuine selective alignment → annotated `relatedTo`. This rule resolved D and N-a below.

### D. Predicate follow-up — RESOLVED

- [x] **`IHE.md` — DONE.** The four `extends:` lines (HL7 FHIR, DICOM, SNOMED CT, LOINC) were wrong: IHE orchestrates how these standards are applied together, it does not derive from or extend them (the node's own Overview says so). Re-predicated to annotated `relatedTo` per the C disposal rule, each note naming the orchestration relationship (profiles specify how FHIR/DICOM/SNOMED/LOINC are applied in clinical workflows). EHDS line unchanged.

### G. Missing connections — non-node confirmation

- [ ] **`Donders Institute.md`**, **`CNEURO.md`**, **`Mount Sinai`** name tools/datasets (FieldTrip, qEEGt/CBRAIN, CommonMind/PsychENCODE/BioMe) as prose-only. Confirmed deliberate non-nodes; remaining action is only to ensure they appear in `LEDGER.md` if gate-eligible (overlaps the H LEDGER-rows batch below).

### H. Missing nodes — gate evaluation

- [x] **INDI — ADMITTED as `type/programme`.** Re-ran the gate with current evidence (the Neurobagel trim confirmed the INDI federation node is live, which prompted re-evaluation). The parked "legacy brand → decline" read was wrong: INDI is an active, governed, still-expanding open data-sharing programme run by the Child Mind Institute (next-gen FCP effort; coordinates ABIDE, ADHD-200, CoRR, Enhanced NKI-RS; recently extended to non-human imaging via PRIME-DE; re3data entry edited 2025-08, live AWS Open Data bucket). Test 2 resolved (`type/programme`, governed institutional identity, not a bare dataset/portal); Test 6 passes (live [[Neurobagel]] node makes it a real edge target). Node created in `content/Resources/INDI.md` (`domain/neuroimaging`), with edges to [[NITRC]] (hosts) and [[Neurobagel]] (federation node). Child Mind Institute and the datasets (ABIDE/ADHD-200/CoRR) kept as prose (no nodes; datasets-vs-nodes rule). Glossary (2 rows) and `_Resources.md` (Neuroimaging repositories) updated. Neurobagel prose re-linked to `[[INDI]]`.
- [ ] **`[[NKI-RS]]` referenced but has no node — dangling links to fix.** Found while doing INDI: the Glossary has three rows pointing at `[[NKI-RS]]` (Nathan Kline Institute Rockland Sample) and the TODO referenced it, but no node file exists (no `*NKI*` match in the vault). Pre-existing breakage, not from this session. **Decide:** either (a) create an NKI-RS node — it's a substantial, well-known longitudinal dataset, but per the datasets-vs-nodes rule a single dataset is normally prose under its programme, here [[INDI]], so this would need gate justification for being node-worthy over INDI prose; or (b) treat Enhanced NKI-RS as INDI prose (lean) and fix the three Glossary rows to point at `[[INDI]]` or remove them, plus add a LEDGER row recording the decline. Lean (b).
- [ ] **Confirm LEDGER rows** for the prose-named non-nodes so they're visible to the gate: Galaxy/usegalaxy, NSG, SpiNNaker, BrainScaleS, Nipoppy, NeuroDebian, FieldTrip, Icy/BioImageIT, BrainGlobe, CBRAIN, Global Brain Consortium, H3Africa, Neuromatch, LAC-CD, GBHI, CommonMind/PsychENCODE, gnomAD, BioMe, Bgee, Brainstorm, WorkflowHub, Athena. (FENS/SfN/Inserm/Dartmouth are already documented as deliberate exclusions via inline comments — good practice.) Research-heavy; best done when web search is healthy.

### J. Jargon / plain-language

- [ ] **Broad sweep of genomics/clinical Standards** for first-two-sentence acronym density. The specifically flagged nodes (VRS, OSIRIS, Neurobagel, PROV-O, NIDM) are done. Still open: the open-ended sweep across the wider genomics/clinical Standards set, including **`EVA.md`**'s denser later sections ("variant-level," "INSDC," "rs# identifiers," "CNVs" — the Overview itself is acceptably glossed). User verifies all J rewrites at push.

### K. Structural / template consistency — RESOLVED

- [x] **Template drift (vault-wide) — POLICY SET, flagged nodes trimmed.** Resolved the "which sections belong" question with a function test rather than a length cap or fixed heading whitelist. A body section beyond the Overview is justified only if it does a job the Overview structurally cannot: enumerate a set, disambiguate a boundary the reader would misjudge, or record something operationally load-bearing. It fails if it narrates (institutional history, sub-programme evolution, origin story); history is admissible only when operative (changes what a reader must do now), not as a record. Documented in CONTRIBUTING (new "Body sections beyond the Overview" subsection after the Node Template, a pointer in the template comment, and four pre-edit-gate checklist items under Structure). **Applied to the flagged over-built nodes** (all trimmed + re-verified + re-dated 2026-06-27): [[Human Brain Project]] (seven sections → one Overview; everything duplicated on [[EBRAINS]] or narration; fixed a false "two largest EU projects" superlative), [[OMOP CDM]] (no structural change — all sections justified; fixed `endorsedBy` → `recommendedBy` for EHDS), [[SNDS]] (five sections compressed; removed a false `endorsedBy: [[EHDS]]` edge and the claim that EHDS designates national datasets — it designates HDABs, not datasets; CNIL re-predicated to annotated `relatedTo`), [[ANS]] (five subsections → three prose sections; updated stale HDAB-designation claim), [[Neurobagel]] (compressed; fixed two `extends` → `relatedTo` per the C rule, Nipoppy folded to prose). Every node surfaced a latent factual or predicate error a date-only pass would have missed. **Remaining (lower priority):** other nodes with extra sections not on the original flag list (BIDS, NWB, DICOM, EVA, OSIRIS, OpenNeuro, EGA, ENA, ClinGen, EDS AP-HP, Health Data Hub, BBMRI-ERIC, ELIXIR, EMBL, Paris Brain Institute) can be run through the same test opportunistically; most are likely fine (standards nodes tend to pass, like OMOP did).
- [x] **Empty/absent Connections heading convention — DONE.** Decided: always include the `## Connections` heading even when empty, with an HTML comment stating why the node is edge-free. Added the heading to the two nodes that lacked it ([[CURE-ND]], [[OHDSI]]) with explanatory comments, and documented the rule in CONTRIBUTING (new "Edge-free nodes and the empty Connections heading" subsection under Link Discipline). Still optional follow-up: add the authority/antecedent carve-out list to the isolated-nodes DATAVIEW query so these nodes don't flag as errors (INCF, OHDSI, CURE-ND, FAIR Principles, RDA, OBO Foundry, GA4GH, EOSC, ELIXIR, arXiv, VU Amsterdam).

### L. Frontmatter / metadata

- [ ] **Founding-year confirmations** (added with `verified: false` as best-available anchors — confirm and flip to `verified: true`): `Open Neuroscience.md` → 2012 (solid, Simons Foundation profile); `Réseau Français de la Recherche Reproductible.md` → 2023 (anchor only — first-meeting year, may predate; verify against the FrRR 2024 activity report); `INM Jülich.md` → 2008 (anchor only — when atlas work moved there, not unambiguously the founding date; verify against an official INM history page).
- [ ] **`last_reviewed` missing despite `verified: true`** — affects a large share of nodes (NEMAR, EVA, BrainLife.io, Neurobagel, OpenNeuro, OSIRIS, BIDS, NWB, DICOM, NIDM, PROV-O, HL7 FHIR, OMOP CDM, SNOMED CT, LOINC, HPO, OMIM, ORDO, ChEBI, GO, Cell Ontology, UBERON, CDISC, MedDRA, MeSH, NCIT, RxNorm, CIFTI, FASTQ, VCF, SAM-BAM-CRAM, HED, AnnData, and many more). The template ties `last_reviewed` to `verified: true`. Run the DATAVIEW "verified-but-no-last_reviewed" query and backfill.
- [ ] **`status` vocabulary drift** — DATAVIEW documents `active / legacy / proposed`, but `Human Brain Project.md` and `EPINOV.md` use `completed` (EPINOV also has an ad-hoc `closed: 2023`). Reconcile: add `completed` to the documented set or retype, and document or drop `closed:`.
- [ ] **Tag ordering** — some nodes lead with `icm/...` before `type/` (HBP, OpenNeuro, BIDS); others put `type/` first. Cosmetic; normalize only if any tooling assumes order.

### M. Glossary

- [ ] **`last_reviewed: 2026-05-13`** predates several added nodes. Bump only after a Glossary completeness check confirms every node has its full-name and abbreviation rows per the publishing checklist (that check hasn't been run).

### N. Predicate-consistency — RESOLVED

- [x] **Funder ↔ cOAlition S / Plan S — DONE.** Canonical form set: a Plan S signatory funder carries `memberOf: [[cOAlition S]]` (forward, on the funder node), with Plan S compliance in the annotation/prose (Plan S itself gets no edge, per the C rule). Applied: SNSF already correct; added forward `memberOf: [[cOAlition S]]` to [[ANR Open Science Policy]] (verified co-founder/member from ANR's own site) and swapped [[EC Open Science Policy]]'s `relatedTo: [[Plan S]]` for `memberOf: [[cOAlition S]]`; removed the two reverse `relatedTo` edges from the [[cOAlition S]] node so the authority node stays clean and backlinks carry membership.
- [x] **Facility ↔ national-network membership — CONFIRMED CORRECT, no change.** Checked IFB, Health-RI, de.NBI, France BioImaging: `nationalNodeOf` (designated national representative) and `isPartOf` (structural sub-unit of a different umbrella) are applied consistently and correctly. IFB uses both, `nationalNodeOf: [[ELIXIR]]` for the designated French node and `isPartOf: [[INBS]]` for the separate national-infrastructure umbrella, which is the intended precision, not an inconsistency. The TODO's "confirm per case" instruction resolved in favour of the existing usage.

---

## Standing TODO (non-audit)

- [x] **Ontology / vocabulary layer — perspective section and About.md schema both DONE.** Perspective: expanded the `Data Description and Discoverability` perspective (since split into [[Ontologies]] and [[Data Discoverability]]) with an "Ontologies and controlled vocabularies" section (OBO Foundry coordination; division of labour across anatomy [[UBERON]], cell type [[Cell Ontology]], molecular function [[GO]]/[[ChEBI]], phenotype the [[HPO]]/[[MP]] split plus [[NBO]], disease [[MONDO]]). About.md: built a five-slide "Example: Ontologies" sequence — (1) anatomy/cells/molecules, (2) phenotype and behaviour, (3) disease harmonisation (MONDO over ICD/OMIM/ORDO), (4) disease coding and the research bridge (SNOMED/ICD/MeSH → MONDO), (5) coding a clinical record (the field-by-field terminology layer held in [[OMOP CDM]], answering how OMOP/CDISC relate to the terminologies: container vs contents). All edges are real vault relationships; flow-style diagrams matching the genomics/health idiom (no subgraph boxes, meaningful edge labels, no OBO fan-in). **Review at push:** confirm the five mermaid diagrams render cleanly in a local Quartz build (the slide-4/5 split and the OMOP fan in 5 are the ones to eyeball).
- [x] **Ontology perspective — DONE.** Split the combined `Data Description and Discoverability` perspective into two topical pages: [[Ontologies]] (the controlled vocabularies describing what data records about the world: anatomy [[UBERON]]/[[Cell Ontology]], function [[GO]]/[[ChEBI]], phenotype [[HPO]]/[[MP]]/[[uPheno]]/[[NBO]], disease [[MONDO]]/[[ORDO]]/[[OMIM]], coordinated by [[OBO Foundry]], disease/phenotype cluster produced by [[Monarch Initiative]]) and [[Data Discoverability]] (the dataset-as-object layer: metadata, persistent identifiers, registries). The two cross-link each other and [[Ontologies]] cross-links [[Rare Disease and Phenotyping]]. The old combined file was moved out of `content/` to `Data Description and Discoverability.superseded.md` at the repo root (no longer published); delete it whenever convenient. All `[[Data Description and Discoverability]]` wikilinks removed from the vault (only TODO.md and _Perspectives.md had them).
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
