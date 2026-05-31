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
- [x] fix Favicon
- [x] Clarify city visibility in privacy - or remove
- [x] consider relevance of mentioning Matomo in CNIL node
- [x] audit https://openneuroscience.org/Governance/EHDS versus open science policy description France.
- [x] Move DATAVIEW.md to /content so it sits with Obsidian vault which should start there
- [x] Add type/authority in legend so it gets colored in graph
- [ ] Add Madbot (IFB)?
### Audit 2026-05-29 — Completeness, coherence, and impact

Full audit and rationale: see conversation of 2026-05-29. Items are ordered by priority within each category. Start at the top of Category 1 each session; move completed items to `## Completed` with the session date.

#### Category 1 — Orientation and navigation (high priority, low effort)

- [x] **1.1 Audience-specific entry points — index.md.** Add a "Where to start" section with three short paragraphs, each targeting a distinct visitor type. Frame universally — do not embed French or European tools as primary recommendations; route regional detail to the geographic perspectives. Paragraphs: (a) *Researcher sharing data* → start with the relevant modality perspective (Neuroimaging, Electrophysiology, Genomics) to find the right format and repository, then use the relevant geographic perspective (France, Europe, North America, etc.) for funder mandates and national platforms; (b) *Data steward writing a DMP* → Study Registration and Data Management perspective for the general framework, then the relevant geographic perspective for country-specific DMP tools and funder requirements; (c) *Policymaker understanding the landscape* → Europe perspective for the EU-level policy and infrastructure stack, national geographic perspectives for country-level detail. Each paragraph: 2–3 sentences, closing with wikilinks to the relevant perspectives. The graph view and directory MOCs are already prominent on the index and do not need a dedicated paragraph.
- [x] **1.2 Relationship vocabulary table — index.md.** Add a short three-column table (predicate | plain English meaning | example) covering the ~8 most common predicates: `accepts`, `implements`, `endorsedBy`, `isPartOf`, `governedBy`, `producedBy`, `recommendedBy`, `relatedTo`. Place it under the existing "How the graph is wired" section. This turns the graph from a visual into a navigational tool for non-contributors.
- [x] **1.3 Graph view usage hint — index.md.** Add one sentence in the "How the graph is wired" section: e.g. "Try clicking a standard to see which repositories implement it, or a repository to see which standards it accepts."

#### Category 2 — Perspectives: depth and coherence (high priority, medium effort)

- [x] **2.1 New perspective: "Sharing your data" (worked example).** Create a new perspective — tentative title "From collection to deposit" or "Sharing your data" — that assembles existing nodes into a step-by-step flow. Cover: (1) consent (Open Brain Consent), (2) formatting (BIDS or NWB depending on modality), (3) DMP (OPIDoR or equivalent funder tool), (4) repository selection (OpenNeuro, Public-nEUro, DANDI, Recherche Data Gouv — with brief decision logic), (5) registration (data.gouv.fr, FAIRsharing). Branch by modality (neuroimaging path and electrophysiology path at minimum) and by geography (French/European path vs. general). No new nodes needed — purely synthesis. This is the single highest-impact change for the researcher audience.
- [x] **2.2 Cross-references between perspectives.** Add a brief "See also" sentence at the close of each perspective linking to thematically adjacent ones. Minimum pairings: Neuroimaging → Reproducibility and Provenance (for provenance stack); France → Neuroimaging (for CATI/Public-nEUro); Study Registration → France + Europe (for funder mandates); Health Data → Europe (for EHDS); Rare Disease → Health Data (for OMOP/FHIR). Can be done in a single editing pass across all perspectives.
- [x] **2.3 Expand Cognitive and Behavioural Neuroscience perspective.** Currently a stub. Add: (a) a section on open behavioural datasets (NSD, THINGS-EEG, OpenNeuro BIDS behaviour data — no new nodes needed, mention in prose); (b) a section on online experiment platforms (PsychoPy, jsPsych, Gorilla/JATOS) — evaluate whether any clear the six inclusion tests for new nodes; (c) a note on the state of standardisation (no unified standard equivalent to BIDS; BIDS-Behavior BEP is in progress). Reframe the opening from deficit-framing to context-setting.
- [x] **2.4 Mandate summary tables — five geographic perspectives.** Add a scannable table to each of five perspectives: columns = Who mandates | What is required | For whom | In force since. Table goes at the top of the open science policy section in each perspective, preceded by one sentence of framing. Link to vault nodes in the "Who" column where they exist; plain text with URL for mandates without vault nodes. Add a brief caveat that the table reflects mandates with vault coverage and links to primary sources.
  - [x] **2.4a France + Europe** — France rows: [[ANR Open Science Policy]], [[CNRS Open Science]], [[Inserm Open Science]], CNIL/[[Health Data Hub]] (health data), Horizon Europe (pointer to Europe perspective). Europe rows: [[EC Open Science Policy]], [[cOAlition S]], [[EHDS]], [[ECoC]].
  - [x] **2.4b Germany + United Kingdom + North America** — Germany rows: [[DFG Open Science]], Horizon Europe. UK rows: UKRI, Wellcome Trust, Horizon (UK association). North America rows: [[NIH Open Science Policy]], NSF, Canadian Tri-Agency.
- [x] **2.5 Expand Study Registration and Data Management perspective.** Add: (a) a "from DMP to deposit" subsection connecting DMP completion to actual data deposit (what happens after writing the plan); (b) a funder DMP requirements subsection mapping ANR, DFG, NIH, and Horizon Europe requirements to the relevant nodes; (c) a note on data availability statements vs. actual data deposit (a common confusion point). Target length: double current size.
- [x] **2.6 Add "Notable open datasets" section to Neuroimaging perspective.** Model on the Electrophysiology perspective's existing "Notable open datasets" section. List 5–6 landmark neuroimaging datasets already covered as vault nodes (HCP, ADNI, Cam-CAN, NKI-RS, OASIS, ABCD Study) with 1–2 sentences each: modality, size, licence, where deposited. Acts as a curated entry point for researchers new to the field.
- [x] **2.7 Add `domain/multimodal` to France perspective frontmatter.** Tags currently only `type/perspective`. All geographic perspectives should carry `domain/multimodal`. (North America, Australia, Japan, Global South, UK, Netherlands, Germany should be checked in the same pass.)

#### Category 3 — Domain completeness (medium priority, medium effort)

- [ ] **3.1 Computational neuroscience / model sharing: evaluate and create nodes.** Primary candidates: ModelDB (Yale; 1,500+ models; likely clears inclusion tests; would connect `implements: [[NeuroML]]`, `endorsedBy: [[INCF]]`); Open Source Brain (collaborative simulation on top of ModelDB; weaker standalone case). Run the six inclusion tests; if ModelDB passes, create node and add to Reproducibility and Provenance or Electrophysiology perspective.
- [ ] **3.2 Code and software FAIR — add to Reproducibility and Provenance perspective.** No new nodes needed. Add a brief section on making analysis code FAIR: CITATION.cff for software citation, SPDX for licence identification, Zenodo–GitHub integration for DOI assignment. Software Heritage node already exists; connect it explicitly to this workflow. Directly useful to researchers under FAIR mandates who have analysis code, not just data.
- [ ] **3.3 Acknowledge preclinical neuroscience scope boundary.** Add a one-paragraph note to the index or a perspective acknowledging that preclinical/animal neuroscience data sharing (ARRIVE guidelines, 3Rs, SPARC programme — SPARC SDS node already exists) is an active but underrepresented area in the current vault. Honest scope-setting is better than invisible omission.
- [ ] **3.4 Connectomics: add brief forward-looking mention.** Add a sentence in the Neuroimaging perspective acknowledging dense reconstruction connectomics (MICrONS, FlyWire, H01) as an emerging open data area adjacent to the current coverage. No new nodes yet; revisit when a clear infrastructure node (e.g. CAVE or a stable connectomics archive) meets the inclusion tests.

#### Category 4 — Coherence and graph structure (medium priority, small effort each)

- [ ] **4.1 Surface decision tensions in relevant perspectives.** Add one paragraph per tension to the relevant perspective: (a) GDPR-constrained vs. open sharing — France perspective, after Health Data section; (b) domain repository vs. generalist repository (why OpenNeuro over Zenodo for fMRI; why DANDI over Figshare for electrophysiology) — Neuroimaging and Electrophysiology perspectives; (c) federated vs. centralised architectures (Neurobagel vs. OpenNeuro model) — Neuroimaging perspective or new "Sharing your data" perspective (2.1). These make the vault analytical rather than purely descriptive.
- [ ] **4.2 Thin node audit.** Run a deliberate pass on nodes with few or no perspective mentions and sparse Connections: ADO, NBO, SPARC SDS, SWC, ReproducibiliTea, IHE, OHDSI Clinical Trials Working Group, GT-GeDeM. For each: either (a) add a one-sentence mention in the most relevant perspective, or (b) add a missing Connections line, or (c) flag for removal if the inclusion tests would no longer be met. Goal: no vault node should be entirely unreachable by a reader following perspectives.
- [ ] **4.3 `domain/multimodal` tag audit.** Separate audit from the existing `### Content — quality` item. Cross-cutting governance/policy nodes (DFG Open Science, ECoC, NFDI, GDPR, FAIR Principles) use `domain/multimodal` because no other tag fits, but they are not data-modality nodes. Decide: (a) remove `domain/` from pure policy nodes with no modality implication, relying on `type/policy` or `type/principles` as the only tag; (b) rename `domain/multimodal` to `domain/crosscutting`; or (c) introduce `domain/policy`. Update CONTRIBUTING.md vocabulary accordingly. Close or merge the existing `multimodal domain audit` item in Content — quality once resolved.

#### Category 5 — Quality and credibility signals (lower priority, maintenance)

- [ ] **5.1 Verified node count — index.md.** After a verification sprint, add a one-line quality signal to index.md: e.g. "N of 261 nodes verified against primary sources as of [date]." Run a Dataview query (see DATAVIEW.md) to get the current count of `verified: true` nodes, check against total, and report. Credibility signal for policymakers citing the vault.
- [ ] **5.2 Public changelog or "Recently added" — index.md.** Add a short "Recently added" note listing the last 3–5 node additions with dates. Can be manually curated or extracted from the Completed section of this file. Signals active maintenance to return visitors; incentivises contributor recognition.

### Deferred evaluations
- [ ] **Registered Reports** — evaluate as `type/protocol` node. Registered Reports is a journal format in which peer review and acceptance occur before data collection; it is coordinated by the Center for Open Science (which also operates [[OSF]]). Potential edges: `relatedTo: [[OSF]]`, `endorsedBy: [[cOAlition S]]`. Test 5 is the key question: does including it require adding other publishing formats (In-Principle Acceptance, Registered Replication Reports)? Inclusion likely depends on whether COS as an institution also passes the inclusion tests as a distinct vault node.
- [ ] **France perspective — remove opening superlative.** "One of the most structured national open science ecosystems in Europe" is unprovable. Change to a factual description of the distinctive features: dense INBS infrastructure, mandatory ANR DMP + open access, CNIL-regulated health data framework. Small edit, high polish value.
- [ ] **Reflect on HPC infrastructure as a node category** — prompted by EuroHPC JU evaluation (2026-05-21). FENIX is the strongest candidate (established specifically for EBRAINS); national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
- [ ] **PsychoPy** — evaluate as potential node following OpenSesame/JATOS precedent. PsychoPy added a JATOS export path in 2022, creating a `relatedTo: [[JATOS]]` edge. However its primary online deployment target remains Pavlovia (proprietary), making the JATOS connection weaker than OpenSesame's. Re-evaluate if JATOS integration becomes the primary deployment path, or if a second open-source experiment builder with a vault-node connection clears the category-precedent concern.
- [ ] **Geographic perspective foothold nodes — expansion triggers.** Four `type/authority` nodes were created as footholds for countries without current vault perspectives. Expand into full geographic perspectives when the following conditions are met:
  - **Switzerland** ([[FDPIC]]): create a Switzerland perspective when at least two non-authority vault nodes connect to Swiss institutions. Primary candidate: EPFL (`type/institute`, co-leads [[EBRAINS]]). The Swiss revFADP (2023) and EPFL’s EBRAINS co-leadership make this a realistic near-term addition.
  - **Sweden** ([[IMY]]): create a Sweden perspective when SciLifeLab or Karolinska Institutet is added as a vault node. IMY’s oversight of SciLifeLab data processing is the primary authority connection. Sweden’s BBMRI-ERIC participation and biobank tradition make this a medium-term addition.
  - **Canada** ([[OPC]]): [[CONP]] and [[TOSI]] are already in the vault. Add a Canada section to the North America perspective (or a standalone Canada perspective) when a third Canadian node is added. Tri-Agency as a funder node is the most natural next step; the OPC→CONP connection already exists.
  - **Netherlands** ([[AP]]): the Netherlands perspective already exists but is thin. AP is the data protection anchor. Expand when Dutch biobank or genomics infrastructure nodes are added (BBMRI-NL, Biobank Netherlands, or a UMC node).
- [ ] **Re-evaluate Brain-Score** (brain-score.org) — evaluated 2026-05-21. Fails Test 3 (no edges to vault nodes) and marginal on Test 2 (AI model benchmarking, not data infrastructure). Re-evaluate if Brain-Score integrates with [[DANDI Archive]], [[OpenNeuro]], or adopts [[NWB]] (most likely trigger).
- [ ] **Re-evaluate OSTrails** (https://ostrails.eu) — evaluated 2026-05-21. Fails Test 5 (opens Horizon Europe RDM project category). Re-evaluate if: (1) a neuroscience-specific pilot matures, (2) ANR formally adopts maDMP tooling from OSTrails, or (3) vault has a policy for this class.
- [ ] **Helmholtz Association** — Germany gap audit 2026-05-28. Borderline: primary value would be formalising `isPartOf: [[Helmholtz Association]]` connections from [[DZNE]] and [[INM Jülich]], both of which currently carry it only in `parent_org` plain text. Fails Test 5 (commits to adding Max Planck Society, Leibniz Association, Fraunhofer). Re-evaluate if a third Helmholtz neuroscience node is added, or if the vault adopts a policy for major German research organisation parent bodies.
- [ ] **Helmholtz Metadata Collaboration (HMC)** — Germany gap audit 2026-05-28. Borderline `type/working-group`, `domain/reproducibility`. FAIR metadata coordination across Helmholtz centres; [[DZNE]] has an inline prose reference to it. Edge count is modest (DZNE, [[INM Jülich]], [[RDA]]). Re-evaluate if HMC produces a publicly adopted metadata schema referenced by vault-domain nodes.
- [ ] **German Biobank Node (GBN)** — Germany gap audit 2026-05-28. Germany's [[BBMRI-ERIC]] national node, federating German biobank collections. [[DZNE]] Connections already annotates `relatedTo: [[BBMRI-ERIC]]` with a reference to GBN. `type/network`, `domain/genomics`, `domain/clinical`. Re-evaluate if GBN develops neuroscience-specific infrastructure or if the vault adopts a policy for BBMRI national nodes.
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — evaluated 2026-05-13. Fails Test 2 (core facilities serve internal research). Re-evaluate if BRIDGE produces an open regional data framework or neuroimaging infrastructure opens to external researchers.
- [ ] **Sorbonne University** — evaluated 2026-05-23. Fails Test 2 (open science commitments are institutional compliance, not open neuroscience data infrastructure) and Test 5 (commits to adding every French research university with an open science charter). Re-evaluate only if Sorbonne operates specific open neuroscience data infrastructure. Pending: add the Sorbonne Declaration on Research Data Rights (2020) as plain text in the France perspective.
- [ ] **EC AI Office / AI in Science** — evaluated 2026-05-23. Fails Test 1 (AI Act governance generates no vault-domain tags) and Test 2 (primary activity is general AI regulation, not open neuroscience infrastructure coordination). Pending: add as plain text reference in [[EC Open Science Policy]].

### Content — quality
- [ ] **`multimodal` domain audit** — `multimodal` acts as a catch-all across ~40 nodes. Consider replacing with specific tags. Hard cases: genuinely domain-agnostic platforms (Zenodo, HAL, Dublin Core). Update CONTRIBUTING.md vocabulary once decision is made.
- [ ] **Global South.md** — perspective intentionally sparse; IDOR is the most natural next addition.
- [ ] **Science Europe DMP guide** — not an entity; determine whether inline text in existing nodes (Science Europe, RDMkit) is sufficient or a separate approach is needed.

### Structural / build
- [ ] **`parent_org` field format — standardise across vault.** Two styles coexist: slash-separated single string (IFB, CATI) and YAML list (Paris Brain Institute). Neither is defined as canonical in CONTRIBUTING.md or the node template. Decision needed: adopt YAML list for all multi-org cases (semantically correct, no slash ambiguity) or slash string (briefer). Update CONTRIBUTING.md frontmatter field reference and the node template accordingly, then run a pass to normalise existing nodes.
- [ ] **MOC.md** — add "Computational neuroscience and reproducibility" axis (pending `multimodal` domain decision).
- [ ] **Glossary** — DMP guides and similar reference documents are not entities; decide whether and how to index them.
- [ ] **SubMOC tag links** — tag links under section headers display only the leaf label (e.g. `institute` instead of `type/institute`). Proper fix requires a custom Quartz component.
- [ ] **Predicate vocabulary** — add `correspondsWith` and `memberOf` to the FORMAL variable in `phase6_review.sh`.
- [ ] **`registeredIn` predicate scope** — used consistently across the vault for dataset-to-platform deposits (e.g. OASIS → XNAT, NKI-RS → OpenNeuro) but the formal definition covers trials and identifiers, not dataset hosting. Decide whether to narrow the predicate to registry use only and introduce a dedicated `hostedIn` or `depositedIn` predicate for platform deposits, or formally extend the definition to cover both. Affects ~8 nodes. Prompted by neuroimaging audit 2026-05-28.
- [ ] **NKI-RS — verify `relatedTo: [[INCF]]`** — annotation added (neuroimaging audit 2026-05-28), but the underlying relationship is unconfirmed. Check whether NKI-RS or its parent INDI initiative is explicitly listed or endorsed by INCF. Set `verified: true` only after confirmation. If no direct INCF relationship is found, remove the connection line entirely.

---

## Completed

### 2026-05-29

- **Audit 2026-05-29 Category 1 complete — index.md restructured and Vocabulary.md created.** Items 1.1, 1.2, 1.3 implemented together: (1) "Where to start" section added to index.md with three audience-specific paragraphs (researcher sharing data, data steward, policymaker), universally framed with geographic perspectives handling regional detail; (2) Tags section (entity type table, domain table, ICM tags), Dataview section, and Registrations section removed from index.md; (3) new `Vocabulary.md` created at content root alongside Glossary.md, containing the full entity type tables with richer CONTRIBUTING.md descriptions, domain tag table, and the complete predicate vocabulary table (18 predicates, with meanings and vault examples); (4) "How the graph is wired" condensed to one paragraph incorporating the usage hint (item 1.3) and a pointer to Vocabulary.md; (5) domain browsing preserved as a compact one-line link row after Directories; (6) Contributing condensed with DATAVIEW.md link folded in; (7) Citing and Registrations merged.
- **Germany gap audit — new nodes.** NFDI (`type/network`, Governance), DFG Open Science (`type/policy`, Governance), de.NBI (`type/facility` + `type/network`, Actors), NFDI4Health (`type/network`, Governance), NFDI4Bioimage (`type/network`, Governance), MPI CBS (`type/institute`, Actors). `isPartOf: [[NFDI]]` added to NFDI Neuroscience. Germany.md, _Governance.md, _Actors.md, Glossary.md updated.
- **New node: ECoC** (`Governance/ECoC.md`) — ALLEA European Code of Conduct for Research Integrity, `type/principles`, `domain/reproducibility`. `implements: [[ECoC]]` added to Sorbonne Universite. ECoC added to Reproducibility and Provenance and Europe perspectives. Governance MOC and Glossary updated.
- **Neuroimaging audit** — 14 fixes across 12 nodes including INCF type tag (`type/consortium` → `type/working-group`), BIDS `requires` → `accepts` for NIfTI, EBRAINS missing `accepts: [[BIDS]]` and `accepts: [[NWB]]`, NeuroVault predicate corrections, LONI IDA reverse link removed, France Life Imaging reverse link removed, Rotterdam Study `isPartOf` → `memberOf`, NIMH Data Archive fabricated `fundedBy` removed, CIFTI and openMINDS `producedBy` added, HCP empty Connections fixed, NKI-RS annotation added, Neurobagel alias corrected, DICOM style fixed.
- **Sorbonne Universite audit** — ICM-centric framing removed, superlative removed, bold leads converted to `###` subheadings, sections restructured into "Governance and research structures". ECoC prose reference wikilinked.
- **Donders Institute** — "major data contributor" superlative removed from Connections annotation and Overview.
- **Favicon fix** — `favicon.ts` `.toBuffer()` added (defensive); `Head.tsx` `<link rel="icon">` changed to absolute `/static/icon.png` with `type` and `sizes` attributes. Both documented in QUARTZ.md upgrade notes.

### 2026-05-23

- **Audit: SPARC SDS** — `MIS` alias removed (MIS is a separate SPARC standard, not an alias for SDS); BIDS governance table corrected from "INCF / BIDS Steering Group" to "BIDS Steering Group"; SDS 2.0 (June 2022) and BIDS design lineage added to Overview; `endorsedBy: [[INCF]]` and `relatedTo: [[BIDS]]` added to Connections.
- **New node: CoreTrustSeal** (`Governance/CoreTrustSeal.md`) — `type/working-group`, `domain/reproducibility`, `domain/multimodal`. Independent certification body for trustworthy data repositories; merger of DSA and WDS under RDA, founded 2017; 16 core requirements on a 3-year cycle (current: 2026-2028). `endorsedBy: [[CoreTrustSeal]]` added to OpenNeuro, DANDI Archive, EGA, Zenodo. Glossary entries added.
- **New node: INM Jülich** (`Actors/INM Jülich.md`) — `type/institute`, `domain/reproducibility`, `domain/multimodal`. Institut für Neurowissenschaften und Medizin, Forschungszentrum Jülich (Helmholtz). INM-7 co-produces DataLad; INM divisions contributed to HBP/EBRAINS data infrastructure; participant in NFDI Neuroscience. `producedBy: [[INM Jülich]]` added to DataLad; `[[INM Jülich]]` linked in EBRAINS, Human Brain Project, _Governance, and both relevant Perspectives. 4 Glossary entries added.
- **Fixed: openMINDS governance** — `parent_org` corrected to openMetadataInitiative; `operatedBy: [[EBRAINS]]` removed; Overview rewritten to reflect independent community governance; GitHub URL updated; EBRAINS `requires:` → `implements:`; HBP node and _Governance updated.
- **Verification pass (8 nodes)** — G-Node: unverified preservation/GDPR claims removed, funder updated BMBF → BMFTR. Public-nEUro: Novo Nordisk grant confirmed, no changes needed. arXiv: Plan S non-compliant, `recommendedBy: [[cOAlition S]]` not added. ORAD: designation deadline updated to 26 March 2027. IRDiRC: `type/consortium` → `type/network`; `endorsedBy: [[Orphanet]]` → `relatedTo:`. BNDMR: `isPartOf: [[BBMRI-ERIC]]` removed (registry, not biobank), replaced with `operatedBy: [[AP-HP]]`. NeuroMorpho.Org: reconstruction count updated 100k (2018) → 260,000+ from 1,000+ labs (2024).
- **Evaluated, closed: EOSS** — eco-oss.eu is an Erasmus+ K-12 science education project; fails Tests 1, 2, and 3.
- **Evaluated, closed: Sorbonne University, EC AI Office** — both fail on Tests 1/2/5; moved to Deferred with pending plain-text actions.

### 2026-05-21

- **New nodes** — EPINOV (`type/programme`, `domain/clinical`, `domain/electrophysiology`), Virtual Brain Twin (`type/programme`, `domain/clinical`, `domain/multimodal`), ANC / Austrian NeuroCloud (`type/tool`, `domain/multimodal`), BIII (`type/tool`, `domain/bioimaging`), NFDI Neuroscience (`type/network`, `domain/reproducibility`), Science Europe, re3data, Open Neuroscience, COAR, OpenDOAR.
- **RRID additions** — 10 nodes confirmed from primary sources: OpenNeuro SCR_005031, REDCap SCR_003445, OMERO SCR_002629, OSF SCR_003238, DataLad SCR_003931, BrainLife.io SCR_020940, Zenodo SCR_004129, NeMO Archive SCR_016152, BIDS SCR_016124, G-Node SCR_007279. Verification pass for 8 further nodes: XNAT SCR_003048, LORIS SCR_000590, FAIRsharing SCR_004177, NITRC SCR_003430, NIF SCR_002894, DANDI Archive SCR_017571, NeuroVault SCR_003806, NEMAR SCR_019100.
- **bio.tools verified** — tool count updated 27,000+ → 30,000+.
- **Fixed: Quartz** — `type/MOC` tag detection, graph label persistence bug, hero graph `scale` parameter.
- **FAIR registration** — w3id `https://w3id.org/openneuroscience/graph` confirmed.
- **Forward-direction completeness** — DANDI Archive (`accepts: [[BIDS]]`), NEMAR (`implements: [[BIDS]]`), G-Node (`accepts: [[BIDS]]`).
- **Node count** — 240 entity nodes (Actors 41, Standards 56, Resources 74, Governance 69, Perspectives 20).
- **Evaluated, closed: EuroHPC JU, Brain-Score, OSTrails** — EuroHPC no standalone node; Brain-Score and OSTrails deferred.

### 2026-05-20

- **OBO Foundry predicate annotation** — `isPartOf:` replaced with `endorsedBy:` in nine member ontology nodes.
- **New nodes** — bio.tools (`type/tool`), Center for Open Neuroscience (`type/institute`), EMBER Archive (`type/repository`).
- **Evaluated, closed: NeuroFedora, Open Neuroscience Initiative textbook, Alan Turing Institute, Europe PMC** — none qualify.

### 2026-05-17

- **Taxonomy overhaul** — 16-type system finalised; `type/initiative` → `type/programme` (21 nodes); `type/terminology` → `type/ontology` (24 nodes); Resources directory renamed from Platforms. CONTRIBUTING.md rewritten. Phase 5–8 scripts run.
- **Predicate vocabulary Phase 6/7** — ~70 files fixed; `correspondsWith:` and `memberOf:` added.

### 2026-05-16

- **Perspectives** — `_Perspectives.md` rewritten; four domain files edited; `hideInGraph: true` propagated to all 20 perspective files.
- **Quartz** — hero graph overlay, expand button, CSS extensions.
- **Node fixes** — ADNI, LONI IDA, ENIGMA Consortium.
- **Evaluated, closed: Neuromatch** — training platform, out of scope.

### 2026-05-15

- **FAIR registration** — Zenodo DOI minted, Software Heritage archived, bio.tools registered.
- **Quartz** — graph zoom, mobile layout, dark mode toggle, search bar fixes.
- **New nodes** — re3data, Science Europe, Open Neuroscience, Protocols.io, OpenDOAR.

### 2026-05-13

- **New nodes** — ALBA Network, EEG101, The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR, BRIDGE, ABDN. Global South perspective added.
- **Verification passes** — BRIDGE, ABDN, The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR.
- **Evaluated, closed: scienceplusplus.org/metascience, ISA framework** — out of scope.
- **DATAVIEW.md** renamed and expanded.

### Earlier

- **GDPR/RGPD**, **F-CRIN**, **Open Brain Consent**, **LONI IDA**, **NIMH Data Archive**, **MNI**, **Neurostars**, **DORA**, **CoARA**, **ORAD**, **IRDIRC**, **Orphanet**, **BNDMR**, **FAIRsharing** nodes written and indexed.
- **Germany**, **United Kingdom**, **Netherlands** perspectives written.
- `computational` domain replaced with `reproducibility`; preprint server nodes split; `last_reviewed` field added; graph hide-MOC implemented.
- **MyHealth@EU / HealthData@EU** — evaluated; revisit 2029.
