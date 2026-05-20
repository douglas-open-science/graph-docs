# TODO

## How to work on a node

See `CONTRIBUTE.md` for the full editing workflow, pre-edit gate, link discipline rules, and accuracy standards. In brief:

1. Read `CONTRIBUTE.md` — load the pre-edit gate into working memory
2. Read the node
3. Identify claims needing verification (regulatory status, figures, governance relationships)
4. Search primary sources
5. Draft edits and run through the pre-edit gate before submitting
6. Add `verified: true` to frontmatter only if all information is verified from direct sources; ensure primary sources are in `## Resources`

See `DATAVIEW.md` for live Dataview queries surfacing unverified nodes, empty Connections sections, and other maintenance signals.

---

## Open
- [ ] Revisit OSF, and consider a separate node for Center for Open Science.
- [x] icm/uses and icm/participates overview pages don't show nodes in graph
- [x] In narrow / phone display, the search and dark toggle shouldn't jump to a right panel, but stay under logo.
- [x] Consider moving the dday/night toggle somewhere less annoying between widgets.
- [x] Make the repo itself FAIR — substantially complete; see `FAIR registration.md` for remaining items (w3id PR, FAIRsharing, Wikidata, Internet Archive)
- [x] ~~look into the reproducibility initiatives mentioned here (any relevance to neuroscience?) https://irise-project.eu/news/#!/Detail/id:22~~ — evaluated and closed. iRISE (grant No. 101094853) and its sister projects OSIRIS and TIER2 are Horizon Europe meta-science policy projects studying reproducibility interventions across all disciplines. No neuroscience-specific connection; vault already covers this space (ReproNim, ReproducibiliTea, The Turing Way, GFRN). Out of scope.
- [x] ~~Investigate https://open-neuroscience.com/en/~~ — evaluated: **add as a node**. User-led, community-curated database of open-source neuroscience projects (hardware, software, analysis tools). GitHub-based, active as of 2026, multilingual (English, Portuguese). Distinct from NITRC (neuroimaging tools), NIF (broader framework), Neurostars (Q&A). Direct connections: INCF (lists KnowledgeSpace, TrainingSpace, NeuroStars), DANDI Archive, NeuroML. Proposed: `type/platform`, `domain/multimodal`. Note Portuguese version and FENS/ERM conference coverage — relevant for Global South.md.
- [x] ~~Add "Science Europe" DMP~~ — subsumed into Science Europe node above.

- [x] add https://opendoar.ac.uk/
- [x] Add re3data?
- [x] Add Dryad? https://fairsharing.org/10.25504/FAIRsharing.wkggtx — evaluate as `type/repository`, `domain/multimodal`; comparable to Zenodo and Figshare No: not directly relevant to neuroscience

### Predicate vocabulary — Phase 6 ✓

- [x] Run `phase6_predicates.sh`
- [x] Audit remaining labels (full review of `REVIEW_PREDICATES.md`, ~70 files fixed)
- [x] Run `phase7_predicates.sh` (single-target label batch replacements)
- [x] Fix remaining 16 entries from final `REVIEW_PREDICATES.md` pass (false positives from stale FORMAL list fixed in `phase6_review.sh`; genuine remaining issues resolved)
- [ ] **Review `relatedTo:` lines** — parenthetical annotations are now encouraged on `relatedTo:` lines to specify the nature of the relationship (rule added to CONTRIBUTING.md). Restore context to stripped lines where useful. Incremental; best done during normal content editing.
- [ ] **Forward-direction completeness** — `produces:` occurrences resolved: genuine relationships inverted to `producedBy:` in target nodes; incorrect claims (CNIL, CNRS Open Science, Code de la Santé Publique, data.gouv.fr) replaced with `relatedTo:`. Remaining gap: `Required by:` removals need `accepts:`/`requires:` in depending nodes.

### Content — new nodes
|                                       |               |                                                                                                                                                                                                                                        |                                                                                                                                                                                                                                    |
| ------------------------------------- | ------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Open Neuroscience Initiative textbook | Open textbook | Lim, A. (2021). _Open Neuroscience Initiative_. DePaul University, College of Science and Health Full Text Publications. Retrieved from [https://via.library.depaul.edu/cshtextbooks/2](https://via.library.depaul.edu/cshtextbooks/2) | Lim A. Open Neuroscience Initiative. DePaul University, College of Science and Health Full Text Publications; 2021. Available from: [https://via.library.depaul.edu/cshtextbooks/2](https://via.library.depaul.edu/cshtextbooks/2) |

|                              |                     |                                                                                                                                                                                                                                                                                                                                                                              |                                                                                                                                                                                                                                                                                                                                                                                  |
| ---------------------------- | ------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Center for Open Neuroscience | Community and tools | Center for Open Neuroscience. (n.d.). _Center for Open Neuroscience: Projects and mission_. Retrieved from [https://centerforopenneuroscience.org](https://centerforopenneuroscience.org/)                                                                                                                                                                                   | Center for Open Neuroscience. Center for Open Neuroscience: Projects and mission [Internet]. Available from: [https://centerforopenneuroscience.org](https://centerforopenneuroscience.org/)                                                                                                                                                                                     |
| NeuroFedora                  | Software platform   | NeuroFedora community. (n.d.). _NeuroFedora: Free software for Free neuroscience_. Fedora Docs. Retrieved from [https://docs.fedoraproject.org/en-US/neurofedora/overview/](https://docs.fedoraproject.org/en-US/neurofedora/overview/); NeuroFedora. (n.d.). _NeuroFedora blog_. Retrieved from [https://neuroblog.fedoraproject.org](https://neuroblog.fedoraproject.org/) | NeuroFedora community. NeuroFedora: Free software for Free neuroscience [Internet]. Fedora Docs; Available from: [https://docs.fedoraproject.org/en-US/neurofedora/overview/](https://docs.fedoraproject.org/en-US/neurofedora/overview/). NeuroFedora. NeuroFedora blog [Internet]. Available from: [https://neuroblog.fedoraproject.org](https://neuroblog.fedoraproject.org/) |
- [x] **Protocols.io** — evaluated and added 2026-05-13. `type/platform`, `domain/reproducibility`. Acquired by Springer Nature 2024. Founded 2014 (Betty Moore Foundation). DOI assignment, versioning, freemium model. Added to `_Platforms.md`.
- [x] **re3data** — added 2026-05-15.
- [x] **Science Europe** — added 2026-05-15.
- [x] **Open Neuroscience** (open-neuroscience.com) — added 2026-05-15.
- [x] **Center for Open Neuroscience** (CON) — added 2026-05-20. `type/institute`, `domain/reproducibility`, `domain/multimodal`. Dartmouth College. Produces DataLad (already in vault), co-leads DANDI Archive, maintains NeuroDebian. Director serves on BIDS Steering Committee and NWB TAC. `producedBy:` added to DataLad.md. Added to `_Actors.md`, Reproducibility and Provenance perspective, North America perspective.
- [x] **EMBER Archive** — added 2026-05-20. `type/repository`, `domain/electrophysiology`, `domain/behavior`, `domain/multimodal`. Official BRAIN Initiative BBQS programme data archive. Developed by JHU/APL, UCLA, UPenn, Dartmouth/CON, MIT. Uses NWB and BIDS; DANDI as storage backend; AWS Open Data. Added to `_Resources.md` (Neurophysiology repositories), North America perspective, Glossary.
- [ ] **NeuroFedora** — evaluated 2026-05-20. Does not qualify. Volunteer Fedora SIG packaging ~170 neuroscience tools. Fails Test 2 (no data infrastructure) and Test 5 (precedent commits to all Linux neuroscience packaging communities).
- [ ] **Open Neuroscience Initiative textbook** (Lim 2021, DePaul University) — evaluated 2026-05-20. Does not qualify. A textbook is a publication, not an ecosystem entity.
- [ ] **Alan Turing Institute** — evaluated 2026-05-20. Does not qualify. Only vault edge is historical hosting of The Turing Way (ended June 2025), already expressed as plain-text `parent_org`. No neuroscience-specific data infrastructure.
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — evaluated 2026-05-13. Passes Test 1 (neuroimaging, clinical) and Test 3 (edge: `Partners with: [[BRIDGE]]`, leads Latin America BRIDGE component). Fails Test 2 on current evidence: core facilities (3T MRI, genomics) serve internal research rather than the broader community; no public neuroscience data repository or open dataset documented; "Open D'Or" is an innovation agency, not data infrastructure. Coordination role in BRIDGE is substantive but primarily participatory. Re-evaluate if BRIDGE work produces an open regional data framework, or if neuroimaging infrastructure opens to external researchers.

### Content — verification pending

### To validate
- https://europepmc.org/
- https://biii.eu/
- https://bio.tools/
- https://irdirc.org/
- French National Database on Rare Diseases (BNDMR)
- Sorbonne University and its open science commitments and portals:
https://www.sorbonne-universite.fr/en/research-1/research-strategy/commitments-open-science#:~:text=Sorbonne%20University%20is%20committed%20to,soon%20as%20they%20are%20published.
- ORAD et. https://sante.gouv.fr/systeme-de-sante/numerique-en-sante/espace-europeen-des-donnees-de-sante-eeds/article/ce-que-prevoit-le-reglement-eeds#:~:text=La%20d%C3%A9signation%20d'un%20Organisme,un%20environnement%20de%20traitement%20s%C3%A9curis%C3%A9.
- [x] **BRIDGE** (`Governance/BRIDGE.md`) — verified 2026-05-13. Founded November 2023 (ZHAW project record). Three-year project 2023–2026 confirmed (The Transmitter). INCF relationship corrected to "Member of: INCF Neuroscience Community". Ambassador programme and Lagos 2023 workshop added. `verified: true`.
- [x] **ABDN** (`Governance/ABDN.md`) — verified 2026-05-13. Founded 2021 confirmed (About Us page). Scale (300+, 20+ countries) confirmed. Eke institution corrected to De Montfort University. IBRO added as co-funder. BrainLife.io data deposit confirmed and added to Connections. BRIDGE/Wogu formal link confirmed. `verified: true`.
- [ ] **arXiv** — verify current Plan S / cOAlition S compliance status. arXiv's own 2019 blog post described it as "nearly compliant" with mandatory requirements but not fully compliant. bioRxiv and medRxiv carry explicit `Open access policy: [[cOAlition S]]` Connections entries; add the same to arXiv only once formal compliance is confirmed from a primary source (arXiv blog or cOAlition S approved repository list).
- [ ] **G-Node** (`Platforms/G-Node.md`) — 10-year preservation and GDPR claims are from the Recherche Data Gouv spreadsheet, not from G-Node's own documentation. Verify from primary source before setting `verified: true`.
- [ ] **Public-nEUro** (`Platforms/Public-nEUro.md`) — founding year and post-2027 funding horizon unconfirmed. Verify from primary source.
- [ ] **NeuroMorpho.Org** (`Platforms/NeuroMorpho.md`) — NIH grant renewal status unconfirmable from public sources. Check periodically; update `status` field if funding lapses.
- [ ] How to add https://scienceeurope.org/our-resources/practical-guide-to-the-international-alignment-of-research-data-management/
- [x] ~~add Neuromatch (see global south perspective)~~ — evaluated 2026-05-16. Fails Tests 1, 2, 4, and 5: primary activity is training, not data infrastructure; only connection is informal INCF listing (participation, not structural dependency); adding commits vault to all major neuroscience training programmes. Remains plain text in Global South.md.

### Content — quality

- [x] Many perspective pages are dense prose  - should be revisited for clarity.
- [ ] **`multimodal` domain audit** — `multimodal` currently acts as a catch-all, discarding domain information that specific tags would preserve. Consider replacing with exhaustive specific tagging. Genuinely domain-agnostic platforms (Zenodo, HAL, Dublin Core) are the hard case: options include exhaustive tagging, omitting `domain` entirely, or a dedicated `infrastructure` value. Requires auditing ~40 nodes and updating CONTRIBUTE.md vocabulary.
- [ ] **Global South.md** — perspective document intentionally sparse. Expand as new nodes are added. IDOR (Brazil) is the most natural next addition.

### Quartz / build

- [x] **logo-dark.png** — dark mode logo pending export from `.ai` source. Drop `logo-dark.png` into `content/` when ready; `LogoTitle.tsx` already handles the toggle via `[saved-theme="dark"]`. ✓ 2026-05-13.
- [ ] **SubMOC tag links: full prefixed label** — tag links under section headers in the directory index files currently display only the leaf (e.g. `institute` instead of `type/institute`). Current workaround uses wikilinks which render the full path but without tag-pill styling. Proper fix requires a custom Quartz component.
- [x] Add full expanded graph in main panel in index.md
- [x] Remove type/perspective from graphs (currently already MOC is removed) 
- [x] Add expansion button in the graph in index.md, similar as in the widget in the right pane;l
- [x] Expansion button in graph widget in right panel (all except MOCs) should expand only the local graph, not the full graph
- [x] expansion button in right widget (and maybe hero graph) should zoom in, and perhaps add more depth — tried depth 2 / initialZoom 1; reverted. Depth 2 added confusion, zoom offset made nodes smaller. Modal now uses localGraph directly; interactive zoom available.

### Structural

- [ ] **MOC.md**: add a "Computational neuroscience and reproducibility" structural axis (pending decision on `multimodal` domain above).
- [ ] Add DMP and other content to glossary - how?
- [x] Add metadata (number of nodes, connections, lines) in index.md
- [x] Remove nr of nodes column from index
- [ ] Seemingly inconsistent use of #MOC and #type/MOC 
- [ ] add https://scienceeurope.org/our-resources/practical-guide-to-the-international-alignment-of-research-data-management/?
---

## Completed

### 2026-05-17

- **Taxonomy overhaul — design**: full audit of all vault nodes across all directories. Identified structural tensions: `type/infrastructure` covering both coordination bodies and operational service providers; `type/platform` and `type/repository` overlap; `type/standard` and `type/terminology` too coarse; Governance directory acting as a catch-all. Resolved through an extended design conversation covering directory boundaries, type definitions, the fileformat/datamodel distinction (encoding vs organisational structure), the principles/policy distinction (voluntary normative frameworks vs enforceable mandates), and the decision to allow dual type tags (primary + secondary).
- **Taxonomy overhaul — final type set**: 16 types across 4 directories. Actors: `type/institute`, `type/consortium`, `type/programme`, `type/biobank`, `type/facility`. Standards: `type/fileformat`, `type/ontology`, `type/datamodel`, `type/protocol`. Resources (renamed from Platforms): `type/repository`, `type/tool`. Governance: `type/policy`, `type/principles`, `type/network`, `type/working-group`. Structural: `type/perspective`.
- **CONTRIBUTING.md**: complete rewrite reflecting new taxonomy, directory definitions, type system section with full definitions and double-typing rule, updated inclusion criteria bars, updated worked example (BIDS → `type/datamodel`).
- **Phase 3 — bulk renames**: scripts written and run for two clean renames: `type/terminology` → `type/ontology` (24 nodes), `type/initiative` → `type/programme` (21 nodes).
- **Phase 4 — classification decisions**: complete per-node decisions for all ambiguous types: `type/standard` (31) split into fileformat/datamodel/protocol/tool; `type/platform` (37) split into repository/tool; `type/infrastructure` (25) split into network/facility/programme/institute with directory moves; `type/framework` (6) split into principles/working-group/programme/datamodel/tool. CoARA and UNESCO identified as needing programme→principles correction post Phase-3.
- **Phase 5 scripts written**: `phase5_types.sh` (all type tag changes, 5 sections) and `phase5_moves.sh` (Platforms→Resources rename + 11 individual file moves) written to vault root. Not yet run.

**Remaining before taxonomy overhaul is complete:**
- [x] Run `phase5_types.sh`
- [x] Run `phase5_moves.sh`
- [x] Rewrite `_Actors.md` subMOC
- [x] Rewrite `_Governance.md` subMOC
- [x] Rewrite `_Resources.md` subMOC
- [x] Update `_Standards.md` subMOC
- [x] Update `index.md` type table and Directories table
- [x] Update `nodeColorMap` in `graph.inline.ts`
- [x] Phase 8 verification — no old type names remaining
- [x] Stragglers fixed: HED (`type/standard` → `type/ontology`), Baromètre Science Ouverte (`type/platform` → `type/tool`)

### 2026-05-16

- **Perspectives — _Perspectives.md rewrite**: fragment bullets replaced with complete one-sentence descriptions for all 20 geographical and domain entries. First-person language removed; broken parallel grammar in intro fixed; warm contribution invitation restored using third-person phrasing. Domain bullet descriptions simplified to remove dense parenthetical node lists; each entry now describes scope rather than enumerating nodes.
- **Perspectives — domain files, readability**: four domain perspective files edited. `Electrophysiology.md`: ICM-centric language removed from EEG101 sentence (Paris Brain Institute reference stripped from prose; expressed via `icm/participates` tag). `Genomics and Single-Cell Data.md`, `Reproducibility and Provenance.md`, `Data Description and Discoverability.md`: long sentences broken up, parenthetical node enumerations removed. Sections added to all three: `Genomics` gained `## Sequencing pipeline` and `## Single-cell data`; `Reproducibility` gained `## Advocacy and frameworks`, `## Pre-registration and protocols`, `## Computational provenance`; `Discoverability` gained `## Experiment-level description` and `## Repository and infrastructure`.
- **Perspectives — hideInGraph**: `hideInGraph: true` added to all 20 individual perspective content files (Australia, Clinical Trials, Cognitive and Behavioural Neuroscience, Data Description and Discoverability, Electrophysiology, Europe, France, Genomics and Single-Cell Data, Germany, Global South, Health Data and Interoperability, Japan, Microscopy and Bioimaging, Netherlands, Neuroimaging Data, North America, Rare Disease and Phenotyping, Reproducibility and Provenance, Study Registration and Data Management, United Kingdom). Rationale documented in QUARTZ.md: perspective nodes created hub-based clustering that obscured the entity network.
- **Quartz — graph**: `type/perspective` added to `removeTags` in both local and global graph configs (`quartz.layout.ts`). `Graph.tsx` expand button now renders `localGraph` config in overlay (local neighbourhood, not full vault graph). `index.md` hero graph wrapped in `.hero-graph-outer` with `.global-graph-icon` expand button and `.global-graph-outer` modal using full-graph config. `custom.scss` extended with `.hero-graph-outer` positioning CSS and standalone `.global-graph-outer` overlay rules. `QUARTZ.md` updated throughout.
- **ADNI.md**: `Registered in: [[ClinicalTrials.gov]]` added to Connections (NCT00106899).
- **LONI IDA.md**: `Integrates with: [[BIDS]]` added to Connections (BIDS-formatted downloads available via portal for ADNI3+ data).
- **ENIGMA Consortium.md**: `## Connections` added (`Analyses data from: [[ADNI]]`, `Analyses data from: [[UK Biobank]]`, `Uses atlas from: [[Human Connectome Project]]`). Two fragment bullets in `## Key Outputs` rewritten as complete sentences. `## Selected Contributing Sites` section removed (ICM-centric language in a non-ICM node; connection expressed via `icm/participates` tag).
- **Neuromatch**: evaluated against all six inclusion criteria. Does not qualify: primary activity is training, not data infrastructure; only connection is informal INCF TrainingSpace listing (participation-level); precedent would require adding all major neuroscience training programmes. Remains plain text in `Global South.md`.

### 2026-05-15

- **FAIR registration**: Zenodo DOI minted (`https://doi.org/10.5281/zenodo.20181900`), Software Heritage archived (`swh:1:rev:5c2132d375da2233e60b5345dd6da92bab807af9`), bio.tools registered (`biotools:open_neuroscience_graph`). `CITATION.cff`, `codemeta.json`, `LICENSE.md` present in repo root. Schema.org JSON-LD component (`SchemaOrg.tsx`) implemented. `robots.txt` created. Remaining: w3id PR, FAIRsharing, Wikidata, Internet Archive.
- **Quartz**: graph zoom on icm/ tag pages fixed (`graph.inline.ts` tag-page exemption). Mobile sidebar layout fixed (flex-wrap, logo full-width). Darkmode toggle moved to bottom of left column. Initial graph zoom set to 1.3. Search bar aligned with logo (`max-width: none`). All documented in QUARTZ.md.
- **Style consistency**: blank lines after `##` headers removed across all violating nodes (INCF, EEG101, cOAlition S, CNIL, RTmfm, ORCID, DataCite, SNDS, IHE, i2b2, DAC). Missing blank lines before headers added in index.md and all five MOC files. CONTRIBUTE.md pre-edit gate updated with heading spacing rule.

### 2026-05-13

- **README.md**: reorganised with proper section headers — `# Welcome!` replaced with `# Open Neuroscience Graph` as title; `## Structure` split into `## Repository` and `## Navigation`; typo fixed (`is build` → `is built`).
- **New node**: ALBA Network (`Governance/ALBA Network.md`) — `type/initiative`, `domain/multimodal`, `verified: true`. Division of FENS, co-founded with IBRO and SfN in 2019. Added to `_Governance.md`. Mentioned in `Global South.md`. `Partners with: [[IBRO]]` added to Connections; `Partners with: [[ALBA Network]]` added to `IBRO.md`.
- **scienceplusplus.org/metascience**: evaluated and closed as out of scope. The Nielsen & Qiu (2022) essay is a think piece, not a vault entity. COS/OSF already in vault. Led to: arXiv and Figshare nodes added; Registered Reports added as inline text in Reproducibility and Provenance and Study Registration and Data Management perspectives. FENS and SfN confirmed as intentionally absent (associative, not operational open science roles). UKRN already present as inline text in GFRN.md and United Kingdom.md.
- **arXiv, Figshare**: Glossary entries added. arXiv added to Reproducibility and Provenance perspective; Figshare added to Data Description and Discoverability perspective alongside Zenodo.
- **CONTRIBUTE.md publishing checklist**: added Glossary and Perspectives steps; corrected `MOC.md` reference to `_<Directory>.md`.
- **EEG101** (`Governance/EEG101.md`) — COST Action CA24148, launched November 2025, running 2025–2029. `type/initiative`, `domain/electrophysiology`, `icm/participates` (WG3 led by Paris Brain Institute). Added to `_Governance.md` (Working groups), Electrophysiology and Europe perspectives. Glossary entries: EEG101, CA24148. `Participates in: [[EEG101]]` added to `Paris Brain Institute.md`.
- **index.md tag tables**: merged the compact summary table and two separate detail tables into a single unified tag reference section with three subsections (`type/`, `domain/`, `icm/`).
- **New nodes**: The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR, BRIDGE, ABDN.
- **New perspective**: Global South.md — frames the representation gap, documents BRIDGE and ABDN, names IDOR and Neuromatch as plain-text references.
- **Verification passes**: The Turing Way (verified: true set), G-Node (INCF node confirmed), NeuroMorpho (count corrected, NIF connection added), Public-nEUro (host corrected to NRU Copenhagen), EMPIAR (CC0, entry count, BioImage Archive connection added).
- **Directory indexes updated**: G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR added to `_Platforms.md`; The Turing Way, BRIDGE, ABDN added to `_Governance.md`; Global South added to `_Perspectives.md`.
- **Perspectives updated**: Neuroimaging Data, Electrophysiology, Microscopy and Bioimaging, Germany, North America, Europe, Reproducibility and Provenance, United Kingdom all updated to reference new nodes.
- **France.md**: added trusted repositories note — OpenNeuro, DANDI Archive, NeMO Archive, PRIME-DE removed from Recherche Data Gouv list (v2, April 2025); linked to primary source.
- **OpenNeuro.md, DANDI Archive.md, NeMO Archive.md**: added pointer to France perspective on trusted repository removal.
- **ISA framework**: evaluated and closed as out of scope (metabolomics/plant biology, no neuroscience adoption).
- **DATAVIEW.md** (formerly DASHBOARD.md): renamed and expanded with Dataview setup guide, query syntax reference, corrected maintenance queries. Broken `sources` query removed. Isolated nodes query added.
- **README.md**: updated with openneuroscience.org hosting, Quartz build, GitLab Pages, navigation description, contributors alphabetised.
- **Obsidian Publish redirect**: `publish-notice.md` created with `permalink: /`; `publish.js` with 500ms delayed redirect; both excluded from Quartz `ignorePatterns`. Redirect confirmed working.
- **Quartz — Tags hidden on MOC pages**: `TagListOnContentPages` added using `ConditionalRender`, suppressing TagList where `frontmatter.type === "MOC"`. Documented in QUARTZ.md.
- **Quartz — Dark mode logo switching**: `LogoTitle.tsx` updated to render `.logo-light` (`logo.png`) and `.logo-dark` (`logo-dark.png`); CSS toggles on `[saved-theme="dark"]`. Documented in QUARTZ.md. Awaiting `logo-dark.png` asset.

### Earlier

- **GDPR / RGPD**, **F-CRIN**, **Open Brain Consent** nodes written and indexed.
- **LONI IDA**, **NIMH Data Archive**, **MNI**, **Neurostars**, **DORA**, **CoARA**, **ORAD**, **IRDIRC**, **Orphanet**, **BNDMR**, **FAIRsharing** nodes written and indexed.
- **Germany**, **United Kingdom**, **Netherlands** perspective documents written.
- **`computational` domain** replaced with `reproducibility`; seven nodes updated.
- **`Preprint Servers.md`** split into bioRxiv and medRxiv nodes.
- **`last_reviewed` field** added to node template and CONTRIBUTE.md.
- **Graph: hide MOC nodes** — `hideInGraph: true` flag implemented and propagated.
- **OpenNeuro.md** expanded; **EOSC.md** Connections expanded.
- **README.md**: "four directories" corrected to five.
- **DataLad.md**: dead Connections line removed.
- **INCF.md**: `verified: true` and `parent_org` added.
- **Paris Brain Institute.md**: `parent_org` YAML list syntax documented in CONTRIBUTE.md.
- **Sorbonne open science commitments**: node expanded and verified.
- **MyHealth@EU / HealthData@EU**: evaluated — not directly relevant at this stage; revisit 2029.
