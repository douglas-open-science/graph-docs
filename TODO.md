# TODO

## How to work on a node

See `CONTRIBUTING.md` for the full editing workflow, pre-edit gate, link discipline rules, and accuracy standards. In brief:

1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory
2. Read the node
3. Identify claims needing verification (regulatory status, figures, governance relationships)
4. Search primary sources
5. Draft edits and run through the pre-edit gate before submitting
6. Add `verified: true` to frontmatter only if all information is verified from direct sources; ensure primary sources are in `## Resources`

See `DATAVIEW.md` for live Dataview queries surfacing unverified nodes, empty Connections sections, and other maintenance signals.

---

## Open

### Content — nodes to add
- [ ] **Reflect on HPC infrastructure as a node category** — prompted by EuroHPC JU evaluation (2026-05-21). The vault has no HPC nodes and no policy on compute infrastructure. Key questions: does `type/facility` cover HPC compute services? What is the inclusion bar for domain-agnostic HPC providers? FENIX is the strongest candidate (established specifically for EBRAINS); national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
- [ ] **Re-evaluate Brain-Score** — evaluated 2026-05-21, deferred. Benchmarking platform scoring computational models (deep neural networks) against neural and behavioural measurements, focused on vision and language neuroscience (ventral stream, IT cortex). Open-source, community leaderboard at brain-score.org. Passes Tests 1 and 5. Fails Test 3: no direct labelled edges to existing vault nodes (benchmark datasets are not vault nodes; platform is GitHub-hosted). Marginal on Test 2: primary function is AI model evaluation, not neuroscience data infrastructure. Re-evaluate if: (1) vault expands into computational neuroscience benchmarking infrastructure as a category, (2) Brain-Score integrates with vault-indexed repositories such as [[DANDI Archive]], [[OpenNeuro]], or adopts [[NWB]] for benchmark datasets (most likely trigger), or (3) a vault node explicitly depends on it.
- [ ] **Re-evaluate OSTrails (Open Science Trails)** — evaluated 2026-05-21, deferred. Horizon Europe project (38 partners, 2024–present) building a Plan–Track–Assess framework for machine-actionable DMPs (maDMPs), Scientific Knowledge Graph enrichment, and FAIR assessment tooling. Produces a concrete Interoperability Reference Architecture. Core partners: OpenAIRE, FAIRsharing, ELIXIR, all five ESFRI Science Clusters. Strong vault connections: EOSC, OpenAIRE, FAIRsharing, RDA, ELIXIR, EC Open Science Policy. Passes Tests 1–4. Deferred on Test 5: opens the Horizon Europe RDM interoperability project category (FAIR-IMPACT, FAIRCORE4EOSC are analogues). No neuroscience-specific pilot or output documented yet. Re-evaluate when: (1) a neuroscience-specific OSTrails pilot matures, (2) ANR or other French funders formally adopt maDMP tooling derived from OSTrails, or (3) the vault has a policy for Horizon Europe RDM projects. Website: https://ostrails.eu
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — evaluated 2026-05-13. Fails Test 2: core facilities serve internal research; no public neuroscience data repository documented. Re-evaluate if BRIDGE produces an open regional data framework, or if neuroimaging infrastructure opens to external researchers.
- [x] ~~EuroHPC JU~~ — evaluated 2026-05-21. No standalone node. EuroHPC JU is the EU Joint Undertaking that operates Europe's major supercomputers (LUMI, Leonardo, MareNostrum 5, JUPITER). The neuroscience connection runs via FENIX (five HPC centres set up by the Human Brain Project for EBRAINS). Fails Tests 3 and 4: the dependency is two-hop (EBRAINS → FENIX → EuroHPC JU), the only available predicate is `relatedTo` (fallback), and the relationship is adequately expressed as plain text in EBRAINS.md. Test 5 concern: adding EuroHPC JU opens an HPC infrastructure category (GENCI, HLRS, CINECA as national providers) the vault has no policy for. **Action taken:** EBRAINS.md Simulation and HPC section updated to name FENIX properly (all five centres), identify EuroHPC JU by name, and note JUPITER. Re-evaluate if FENIX itself becomes prominent enough to warrant a node as EBRAINS' dedicated HPC layer.
- [ ] **BIII** (https://biii.eu/) — evaluated 2026-05-20. Conditional hold. Passes Test 1 (`domain/bioimaging`). Test 3 generates only `relatedTo` edges without verified ELIXIR membership or BioImage Archive connection. Re-evaluate once confirmed from primary source.
- [ ] **Sorbonne University** — open science commitments and portals to evaluate: https://www.sorbonne-universite.fr/en/research-1/research-strategy/commitments-open-science
- [ ] **ORAD** (Organisme Responsable de l'Accès aux Données de Santé) — regulatory role under EHDS to verify and expand: https://sante.gouv.fr/systeme-de-sante/numerique-en-sante/espace-europeen-des-donnees-de-sante-eeds/article/ce-que-prevoit-le-reglement-eeds
- [ ] **Science Europe DMP guide** — https://scienceeurope.org/our-resources/practical-guide-to-the-international-alignment-of-research-data-management/ — not an entity; determine whether inline text in existing nodes (Science Europe, RDMkit) is sufficient or whether a separate approach is needed.

### Content — verification
- [ ] **bio.tools** (`Resources/bio.tools.md`) — added 2026-05-20, `verified: false`. Confirm founding year (2015), tool count (27,000+), and parent_org (University of Southern Denmark / ELIXIR-DK) from primary source; set `verified: true`.
- [ ] **IRDiRC** (`Governance/IRDIRC.md`) — already in vault; confirm node is complete and run through pre-edit gate.
- [ ] **BNDMR** (`Resources/BNDMR.md`) — already in vault; confirm node is complete and run through pre-edit gate.
- [ ] **arXiv** — verify Plan S / cOAlition S compliance status. arXiv's 2019 blog post described it as "nearly compliant." Add `recommendedBy: [[cOAlition S]]` only once formal compliance is confirmed from a primary source (arXiv blog or cOAlition S approved repository list).
- [ ] **G-Node** (`Resources/G-Node.md`) — 10-year preservation and GDPR claims sourced from Recherche Data Gouv spreadsheet, not G-Node's own documentation. Verify from primary source before setting `verified: true`.
- [ ] **Public-nEUro** (`Resources/Public-nEUro.md`) — founding year and post-2027 funding horizon unconfirmed. Verify from primary source.
- [ ] **NeuroMorpho.Org** (`Resources/NeuroMorpho.md`) — NIH grant renewal status unconfirmable from public sources. Check periodically; update `status` field if funding lapses.

### Content — quality
- [ ] **`multimodal` domain audit** — `multimodal` acts as a catch-all, discarding domain information that specific tags would preserve. Consider replacing with exhaustive specific tagging across ~40 nodes. Genuinely domain-agnostic platforms (Zenodo, HAL, Dublin Core) are the hard case. Update CONTRIBUTING.md vocabulary once decision is made.
- [ ] **Global South.md** — perspective intentionally sparse; expand as new nodes are added. IDOR is the most natural next addition.

### Predicate vocabulary — Phase 6 (remaining)
- [x] **Review `relatedTo:` lines for sharper predicates** — completed 2026-05-20. Added two new predicates: `correspondsWith:` (symmetric, peer-level formally published terminology cross-map; not for integrative ontology relationships or ETL interoperability) and `memberOf:` (formal consortium or alliance membership without structural containment; less strong than `isPartOf:`). Applied `correspondsWith:` to ICD-10 ↔ SNOMED CT and ICD-11 ↔ SNOMED CT. Applied `memberOf:` to CURE-ND founding members (DZNE, Mission Lucidity, Paris Brain Institute, UK DRI). Fixed three inconsistent predicate uses: `endorsedBy: [[CNIL]]` in Health Data Hub and SNDS (consistent with EDS AP-HP); `endorsedBy: [[EHDS]]` in SNDS; `implements: [[GDPR]]` in Open Brain Consent. **Action required:** add `correspondsWith|memberOf` to the FORMAL variable in `phase6_review.sh`.
- [ ] **Forward-direction completeness** — `Required by:` removals need `accepts:`/`requires:` in depending nodes.

### Structural
- [x] **`#MOC` vs `#type/MOC`** — resolved 2026-05-20. Standard is `tags: [type/MOC]` only. Removed flat `type: MOC` frontmatter key and bare `tags: MOC` from all six MOC files (`Glossary.md`, `index.md`, `_Actors.md`, `_Governance.md`, `_Resources.md`, `_Standards.md`). `_Perspectives.md` was already correct.
- [ ] **MOC.md** — add "Computational neuroscience and reproducibility" structural axis (pending `multimodal` domain decision above).
- [ ] **Glossary** — DMP guides and similar reference documents are not entities; decide whether and how to index them.
- [ ] **SubMOC tag links** — tag links under section headers display only the leaf label (e.g. `institute` instead of `type/institute`). Proper fix requires a custom Quartz component.

### Build
- [x] **Selected node colour** — resolved 2026-05-20. The `color()` function in `graph.inline.ts` no longer special-cases the current-page node with `--secondary` fill. The current node now receives its type-based fill colour like any other node. A 2px `--secondary` stroke ring added in the Pixi node initialisation loop provides the "you are here" affordance without overriding category. Both changes documented with block comments in `graph.inline.ts` and in QUARTZ.md modification 3.

---

## Completed

### 2026-05-20

- **OBO Foundry predicate annotation** — `isPartOf: [[OBO Foundry]]` replaced with `endorsedBy: [[OBO Foundry]]` in all nine member ontology nodes (GO, HPO, UBERON, MONDO, ORDO, OBI, Cell Ontology, ChEBI, NBO). OBO Foundry Connections section corrected: invalid multi-target `relatedTo` line removed; `relatedTo: [[GA4GH]]` and `relatedTo: [[INCF]]` added with annotations.
- **New node: bio.tools** (`Resources/bio.tools.md`) — `type/tool`, `domain/multimodal`. ELIXIR Tools Platform registry; vault registered as `biotools:open_neuroscience_graph`. Added to `_Resources.md` and Glossary (`bio.tools`, `ELIXIR Tools Registry`). `verified: false` pending primary-source check.
- **New node: Center for Open Neuroscience** (CON, `Actors/`) — `type/institute`, `domain/reproducibility`, `domain/multimodal`. Dartmouth College. Produces DataLad, co-leads DANDI Archive, maintains NeuroDebian. `producedBy: [[Center for Open Neuroscience]]` added to DataLad.md. Added to `_Actors.md`, Reproducibility and Provenance perspective, North America perspective.
- **New node: EMBER Archive** (`Resources/`) — `type/repository`, `domain/electrophysiology`, `domain/behavior`, `domain/multimodal`. BRAIN Initiative BBQS programme archive; NWB and BIDS; DANDI storage backend; AWS Open Data. Added to `_Resources.md`, North America perspective, Glossary.
- **Evaluated, closed: NeuroFedora** — does not qualify. Volunteer Fedora SIG packaging ~170 neuroscience tools. Fails Test 2 (no data infrastructure) and Test 5 (precedent commits to all Linux neuroscience packaging communities).
- **Evaluated, closed: Open Neuroscience Initiative textbook** (Lim 2021, DePaul University) — does not qualify. A textbook is a publication, not an ecosystem entity.
- **Evaluated, closed: Alan Turing Institute** — does not qualify. Only vault edge is historical hosting of The Turing Way (ended June 2025), already expressed as plain-text `parent_org`. No neuroscience-specific data infrastructure.
- **Evaluated, closed: Europe PMC** — does not qualify. Bibliographic infrastructure outside the vault's data-infrastructure scope; fails domain-agnostic justification test (no vault-domain node depends on it).
- **Evaluated, conditional hold: BIII** — passes Test 1 (`domain/bioimaging`). Test 3 generates only `relatedTo` edges without confirmed ELIXIR membership or BioImage Archive connection. See Open above.

### 2026-05-17

- **Taxonomy overhaul** — full audit of all vault nodes. Identified structural tensions: `type/infrastructure` covering both coordination bodies and operational service providers; `type/platform` and `type/repository` overlap; `type/standard` and `type/terminology` too coarse; Governance directory acting as a catch-all. Final type set: 16 types across 4 directories — Actors: `type/institute`, `type/consortium`, `type/programme`, `type/biobank`, `type/facility`; Standards: `type/fileformat`, `type/ontology`, `type/datamodel`, `type/protocol`; Resources (renamed from Platforms): `type/repository`, `type/tool`; Governance: `type/policy`, `type/principles`, `type/network`, `type/working-group`; Structural: `type/perspective`.
- **CONTRIBUTING.md** — complete rewrite reflecting new taxonomy, directory definitions, type system with full definitions and double-typing rule, updated inclusion criteria bars, updated worked example (BIDS → `type/datamodel`).
- **Phase 3 bulk renames** — `type/terminology` → `type/ontology` (24 nodes), `type/initiative` → `type/programme` (21 nodes).
- **Phase 4 classification decisions** — `type/standard` (31) split into fileformat/datamodel/protocol/tool; `type/platform` (37) split into repository/tool; `type/infrastructure` (25) split into network/facility/programme/institute with directory moves; `type/framework` (6) split.
- **Phase 5** — `phase5_types.sh` and `phase5_moves.sh` run. `_Actors.md`, `_Governance.md`, `_Resources.md`, `_Standards.md`, `index.md` rewritten. `nodeColorMap` in `graph.inline.ts` updated. Phase 8 verification complete — no old type names remaining. Stragglers fixed: HED (`type/ontology`), Baromètre Science Ouverte (`type/tool`).
- **Predicate vocabulary Phase 6** — `phase6_predicates.sh` run; ~70 files fixed. `phase7_predicates.sh` run (single-target label batch replacements). Remaining 16 entries from final `REVIEW_PREDICATES.md` pass resolved.

### 2026-05-16

- **Perspectives — _Perspectives.md rewrite** — fragment bullets replaced with complete one-sentence descriptions for all 20 entries. First-person language removed; contribution invitation restored.
- **Perspectives — domain files** — `Electrophysiology.md`, `Genomics and Single-Cell Data.md`, `Reproducibility and Provenance.md`, `Data Description and Discoverability.md` edited for clarity; ICM-centric language removed; new sections added.
- **Perspectives — hideInGraph** — `hideInGraph: true` added to all 20 individual perspective content files. `type/perspective` added to `removeTags` in graph configs. Rationale documented in QUARTZ.md.
- **Quartz — graph** — `Graph.tsx` expand button uses `localGraph` config. Hero graph in `index.md` wrapped in modal overlay with expand button. CSS extended in `custom.scss`. QUARTZ.md updated.
- **ADNI.md** — `registeredIn: [[ClinicalTrials.gov]]` added (NCT00106899).
- **LONI IDA.md** — `implements: [[BIDS]]` added (BIDS-formatted downloads for ADNI3+).
- **ENIGMA Consortium.md** — `## Connections` added; fragment bullets rewritten; ICM-centric `## Selected Contributing Sites` section removed.
- **Evaluated, closed: Neuromatch** — does not qualify. Primary activity is training; only connection is informal INCF TrainingSpace listing. Remains plain text in Global South.md.

### 2026-05-15

- **FAIR registration** — Zenodo DOI minted (`https://doi.org/10.5281/zenodo.20181900`), Software Heritage archived (`swh:1:rev:5c2132d375da2233e60b5345dd6da92bab807af9`), bio.tools registered (`biotools:open_neuroscience_graph`). `CITATION.cff`, `codemeta.json`, `LICENSE.md` present. Schema.org JSON-LD component (`SchemaOrg.tsx`) implemented. `robots.txt` created. Remaining: w3id PR, FAIRsharing, Wikidata, Internet Archive.
- **Quartz** — graph zoom on icm/ tag pages fixed. Mobile sidebar layout fixed. Dark mode toggle moved to bottom of left column. Initial graph zoom set to 1.3. Search bar aligned with logo.
- **Style consistency** — blank lines after `##` headers removed across 11 violating nodes. CONTRIBUTING.md pre-edit gate updated with heading spacing rule.
- **New nodes** — re3data, Science Europe, Open Neuroscience (open-neuroscience.com), Protocols.io, OpenDOAR.

### 2026-05-13

- **README.md** — reorganised with proper section headers; typo fixed (`is build` → `is built`).
- **New node: ALBA Network** — `type/programme`, `domain/multimodal`, `verified: true`. Division of FENS, co-founded with IBRO and SfN in 2019. Added to `_Governance.md` and Global South.md.
- **New node: EEG101** — COST Action CA24148, 2025–2029, `domain/electrophysiology`, `icm/participates`.
- **New nodes** — The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR, BRIDGE, ABDN.
- **New perspective: Global South.md** — frames the representation gap; documents BRIDGE and ABDN; names IDOR and Neuromatch as plain-text references.
- **Verification passes** — BRIDGE (`verified: true`), ABDN (`verified: true`), The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR.
- **Evaluated, closed: scienceplusplus.org/metascience** — out of scope (think piece, not a vault entity). Led to arXiv and Figshare nodes; FENS and SfN confirmed intentionally absent.
- **Evaluated, closed: ISA framework** — out of scope (metabolomics/plant biology; no neuroscience adoption).
- **DATAVIEW.md** (formerly DASHBOARD.md) — renamed and expanded with Dataview setup guide, query syntax reference, corrected maintenance queries.
- **index.md** — tag tables merged into unified reference section with three subsections.
- **Directory indexes updated** — G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR, The Turing Way, BRIDGE, ABDN, Global South.md added to respective indexes.
- **Perspectives updated** — Neuroimaging Data, Electrophysiology, Microscopy and Bioimaging, Germany, North America, Europe, Reproducibility and Provenance, United Kingdom.
- **France.md** — trusted repositories note added (OpenNeuro, DANDI Archive, NeMO Archive, PRIME-DE removed from Recherche Data Gouv list v2, April 2025).
- **CONTRIBUTING.md** — publishing checklist updated with Glossary and Perspectives steps.

### Earlier

- **GDPR / RGPD**, **F-CRIN**, **Open Brain Consent** nodes written and indexed.
- **LONI IDA**, **NIMH Data Archive**, **MNI**, **Neurostars**, **DORA**, **CoARA**, **ORAD**, **IRDIRC**, **Orphanet**, **BNDMR**, **FAIRsharing** nodes written and indexed.
- **Germany**, **United Kingdom**, **Netherlands** perspective documents written.
- **`computational` domain** replaced with `reproducibility`; seven nodes updated.
- **`Preprint Servers.md`** split into bioRxiv and medRxiv nodes.
- **`last_reviewed` field** added to node template and CONTRIBUTING.md.
- **Graph: hide MOC nodes** — `hideInGraph: true` flag implemented and propagated.
- **OpenNeuro.md** expanded; **EOSC.md** Connections expanded.
- **README.md**: "four directories" corrected to five.
- **DataLad.md**: dead Connections line removed.
- **INCF.md**: `verified: true` and `parent_org` added.
- **Sorbonne University**: open science commitments node expanded and verified.
- **MyHealth@EU / HealthData@EU**: evaluated — not directly relevant at this stage; revisit 2029.
