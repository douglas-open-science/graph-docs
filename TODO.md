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

## AUDIT

Vault Audit Report
Critical — Structural Integrity


Predicate Errors
1. EPINOV registeredIn: [[EBRAINS]]
registeredIn is defined as "entity's trials, datasets, or identifiers are formally registered in the target system." EBRAINS is a repository where the VEP dataset was published, not a registration system. The ClinicalTrials.gov line correctly uses registeredIn. The EBRAINS line should be relatedTo: [[EBRAINS]] (VEP open dataset of 30 personalised models published here).
1. IRDIRC multi-target Connections line
relatedTo: [[GA4GH]], [[BBMRI-ERIC]] — two targets on a single line. This was a Phase 6 fix applied globally; this instance was missed. Must be split into two lines, each with a parenthetical annotation.
1.  EDF accepts: [[HED]]
accepts: is defined for repositories and tools that accept data in a given format. EDF is a file format, not a repository. The correct predicate is relatedTo: [[HED]] (HED tags can annotate EDF+ annotation channel events within BIDS).
1.  EDF relatedTo: [[NWB]] (for DANDI deposit)
The parenthetical reveals the relationship is indirect: both EDF and NWB are used on DANDI, but EDF and NWB have no direct relationship. This line should be removed. If EDF content deposited in DANDI is worth capturing, it belongs in DANDI's node as accepts:, not in EDF's Connections.
1.  openMINDS implements: [[BIDS]] and implements: [[NWB]]
implements means "uses the target standard internally." openMINDS provides metadata schemas that describe BIDS and NWB datasets; it references their structure rather than implementing it. Both should be relatedTo: with a brief annotation.
1.  OMOP CDM operatedBy: [[OHDSI]]
operatedBy is for digital resources with an operating institution distinct from the funder. A data model specification is not "operated." Should be governedBy: [[OHDSI]], consistent with how BIDS uses governedBy: [[BIDS Steering Group]].
1.  ABDN registeredIn: [[BrainLife.io]]
ABDN is a network. registeredIn applies to entities whose trials, datasets, or identifiers are registered somewhere. The intended meaning is that initial ABDN neuroimaging datasets were deposited on BrainLife.io. Should be relatedTo: [[BrainLife.io]] (initial ABDN neuroimaging datasets deposited here).
1.  MUDIS4LS operatedBy: [[IFB]]
MUDIS4LS is a funded project coordinated by IFB, not a digital resource operated by it. operatedBy doesn't fit. Should be isPartOf: [[IFB]] (or fundedBy:) to reflect the coordinating relationship.
1.  EEG101 relatedTo: [[BIDS]] missing parenthetical
The annotation rule for relatedTo: is mandatory. No parenthetical is present.
1.  ALBA Network recommendedBy: [[EEG101]]
recommendedBy is defined as "this resource is recommended by the target policy or governance body." EEG101 is a COST Action research network, not a policy or governance body. The relationship should be relatedTo: [[EEG101]] (EEG101 references ALBA Network norms for equity and inclusion).

Missing domain/ Tags
Per CONTRIBUTING.md, every content node must carry at least one domain/ tag. The following nodes have no domain tag at all:
ESFRI.md, INCF.md, EOSC.md, RDA.md, FAIR Principles.md, UNESCO Open Science Recommendation.md, cOAlition S.md, DFG Open Science.md, Science Europe.md, NFDI.md, AP.md, EDPB.md
The natural tag for wholly cross-domain governance entities is domain/multimodal, per the rule: "use multimodal when an entity is entirely domain-agnostic." All twelve would take domain/multimodal as the appropriate domain assignment. AP, EDPB, and DFG Open Science have narrower scopes that could also be tagged domain/health/domain/genomics/domain/reproducibility respectively, but domain/multimodal is the defensible minimum for all of them.

Style Violations
18. Inserm Open Science: bare URLs in bullet body text
The ## DSO Tools and Services section contains bare URLs inside bullets, e.g. HAL-Inserm (https://hal.inserm.fr), InsermBiblio (https://insermbiblio.inserm.fr), MeSH bilingue (https://mesh.inserm.fr), sos.inserm.fr, ipubli.inserm.fr, dmp.opidor.fr. The bare URL exception applies only to the ## Resources section. These should be formatted as markdown links: [HAL-Inserm](https://hal.inserm.fr).
19. Ouvrir la Science title uses a hyphen
# Ouvrir la Science - French National Open Science Plan uses space-hyphen-space. The naming convention for title separators specifies an em-dash: # Ouvrir la Science — French National Open Science Plan.
20. NWB Working Group Overview too thin
Two sentences. Minimum is three. The current text provides no context about founding, mandate scope, or relationship to the NIH BRAIN Initiative that funded the standard it governs.
21. BIDS Steering Group Overview too thin
One sentence. Same issue. Should cover founding (October 2019), the BEP process it oversees, its relationship to INCF, and why an independent governance body was needed.
22. ANR Open Science Policy Overview too brief
Two sentences. The substantive content is offloaded into a ## Key Requirements bullet list, but that section uses bullets that could be absorbed into a proper 4–5 sentence Overview paragraph. The current structure inverts the intended relationship between Overview and body.

Content Errors
23. SNOMED CT frontmatter name is wrong
The name field reads "SNOMED International Clinical Terms". SNOMED International is the organisation. The standard's name is "Systematized Nomenclature of Medicine Clinical Terms", which is correctly stated in the node heading. The frontmatter name should match.
24. Paris Brain Institute Connections missing two governing bodies
The Overview explicitly states "Co-governed by Sorbonne Université, CNRS, Inserm, and AP-HP." The Connections section lists only governedBy: [[Sorbonne Universite]] and governedBy: [[AP-HP]]. CNRS and Inserm have no vault nodes (so no wikilinks are possible), but the omission creates a partial picture. The existing two governedBy lines should have a prose note in the Overview acknowledging all four, or the Connections section should carry plain-text annotations explaining the other two co-governing bodies.

Summary Count
CategoryIssuesCritical structural5Publishing checklist (EPINOV/VBT)2Predicate errors10Missing domain tags12 nodesStyle violations5Content errors2Total36
The two highest-priority items to fix first are the IBRO duplicate (causes broken graph topology) and the type/authority tag (invalidates five node classifications). The Glossary and MOC omissions for EPINOV/VBT are mechanical and fast to fix. The domain tag gap is the broadest single issue by node count.


## Open

- [ ] https://gdi.onemilliongenomes.eu/
- [ ] https://framework.onemilliongenomes.eu/about-the-framework
- [ ] https://genomeofeurope.eu/
- [ ] https://digital-strategy.ec.europa.eu/en/news/beyond-one-million-genome-plus-b1mgplus-project-kicks
- [ ] Address node centrality of Paris Brain Institute - bias or real

### Category 5 — Quality and credibility signals (lower priority, maintenance)

- [ ] **5.1 Verified node count — index.md.** Run the Dataview query in DATAVIEW.md to get the current count of `verified: true` nodes, then add a one-line signal to index.md: e.g. "N of 281 nodes verified against primary sources as of [date]."

### Deferred evaluations

- [ ] **B1MGplus.** Coordination project (2025–2028) supporting the transition from the GDI pilot phase to operational services. Fails Test 2 as a standalone node: its primary output is governance documents for the future Genome EDIC. Create a vault node when the Genome EDIC is formally established as an operational federated consortium (analogous to [[BBMRI-ERIC]] or [[ELIXIR]]).
- [ ] **Connectomics section in Neuroimaging perspective.** Removed because named datasets (MICrONS, FlyWire, H01) and tools (CAVE) have no vault connections. Re-add when at least one connectomics infrastructure or archive node passes the inclusion tests. MICrONS is the strongest near-term candidate (`producedBy: [[Allen Institute for Brain Science]]`).
- [ ] **Global South.md** — perspective intentionally sparse; IDOR is the most natural next addition.
- [ ] **Reflect on HPC infrastructure as a node category.** FENIX is the strongest candidate (established specifically for EBRAINS); national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
- [ ] **PsychoPy** — evaluate as potential node following OpenSesame/JATOS precedent. Re-evaluate if JATOS integration becomes the primary deployment path, or if a second open-source experiment builder with a vault-node connection clears the category-precedent concern.
- [ ] **Geographic perspective foothold nodes — expansion triggers.**
  - **Switzerland** ([[FDPIC]]): create a Switzerland perspective when at least two non-authority vault nodes connect to Swiss institutions. Primary candidate: EPFL (`type/institute`, co-leads [[EBRAINS]]).
  - **Sweden** ([[IMY]]): create a Sweden perspective when SciLifeLab or Karolinska Institutet is added as a vault node.
  - **Canada** ([[OPC]]): [[CONP]] and [[TOSI]] are already in the vault. Add a Canada section to the North America perspective when a third Canadian node is added. Tri-Agency is the most natural next step.
  - **Netherlands** ([[AP]]): the Netherlands perspective already exists but is thin. Expand when Dutch biobank or genomics infrastructure nodes are added (BBMRI-NL, Biobank Netherlands, or a UMC node).
- [ ] **Re-evaluate Brain-Score** — Fails Test 3 (no edges to vault nodes). Re-evaluate if Brain-Score integrates with [[DANDI Archive]], [[OpenNeuro]], or adopts [[NWB]].
- [ ] **Re-evaluate OSTrails** — Fails Test 5 (opens Horizon Europe RDM project category). Re-evaluate if a neuroscience-specific pilot matures or ANR formally adopts maDMP tooling from OSTrails.
- [ ] **Helmholtz Association** — Fails Test 5 (commits to adding Max Planck Society, Leibniz Association, Fraunhofer). Re-evaluate if a third Helmholtz neuroscience node is added.
- [ ] **Helmholtz Metadata Collaboration (HMC)** — Borderline `type/working-group`. Re-evaluate if HMC produces a publicly adopted metadata schema referenced by vault-domain nodes.
- [ ] **German Biobank Node (GBN)** — Germany's [[BBMRI-ERIC]] national node. Re-evaluate if GBN develops neuroscience-specific infrastructure or if the vault adopts a policy for BBMRI national nodes.
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — Fails Test 2. Re-evaluate if BRIDGE produces an open regional data framework or neuroimaging infrastructure opens to external researchers.
- [ ] **Sorbonne University** — Fails Tests 2 and 5. Sorbonne Declaration on Research Data Rights (2020) added as plain text to France perspective.
- [ ] **EC AI Office / AI in Science** — Fails Tests 1 and 2. Added as plain text reference under AI in Science section in [[EC Open Science Policy]].


## Completed

### 2026-06-01

- **[[Computational]] perspective created.** Standards (NeuroML, SWC), Archives (ModelDB, NeuroMorpho.Org), Simulation environments (OpenSourceBrain). Reproducibility perspective's Computational model sharing section trimmed to a cross-reference. Added to _Perspectives.md, Sharing your data format and repository tables.
- **[[OpenSourceBrain]] (OSB) node created.** `type/tool`, `type/repository`, `domain/computational`. Web platform for sharing and collaboratively developing standardised computational models using [[NeuroML]]; OSBv2 integrates [[NWB]] data and [[DANDI Archive]] links. Connections: `implements: [[NeuroML]]`, `accepts: [[NWB]]`, `relatedTo: [[DANDI Archive]]`, `relatedTo: [[ModelDB]]`. Added to _Resources.md Computational models section, Glossary, and Reproducibility perspective. Node count: 282.
- **Structural / build items resolved.** `parent_org` format standardised (slash-separated string, Paris Brain Institute normalised, CONTRIBUTING.md and node template updated). `registeredIn` predicate definition extended to cover repository deposits with persistent identifier assignment. NKI-RS `relatedTo: [[INCF]]` removed — relationship was indirect and unverifiable. MOC.md item closed — content covered by existing `_Standards.md`, `_Resources.md` sections and Reproducibility perspective. Glossary DMP guides item closed — DMP guides are reference documents, covered in perspectives and Resources sections. SubMOC tag links deferred as low-value cosmetic issue. `phase6_review.sh` item closed — `correspondsWith` and `memberOf` predicates already documented in CONTRIBUTING.md; shell script automation deferred.
- **[[Registered Reports]] node created.** `type/principles`, `domain/reproducibility`. Two-stage peer review format (Stage 1 in-principle acceptance, Stage 2 results review). Connections: `operatedBy: [[Center for Open Science]]`, `relatedTo: [[cOAlition S]]`, `relatedTo: [[GFRN]]`, `relatedTo: [[TOP Guidelines]]`. Wikilinks added in Reproducibility perspective, COS.md, and Study Registration.
- **`parent_org` field standardised.** Decision: slash-separated single string for all nodes, including multi-org cases. Paris Brain Institute normalised from YAML list. CONTRIBUTING.md and node template both updated with explicit format guidance and example.
- **Perspective deep audit.** All 21 perspectives audited for style (semicolons, em-dashes, abbreviations, compound sentences), validity, and usability. Non-node abbreviations expanded on first use; vault-node abbreviations left to hover popup. Cognitive and Behavioural Neuroscience renamed to Cognition.
- **Sharing your data restructured.** Before you collect gained sub-headers; Formatting your data replaced with an equitable format reference table covering all modalities; Choosing a repository similarly tabled; Clinical Trials and Health rows added; FAIR-Checker and RDMkit added.
- **IHE node cleaned up.** French-centric sections removed; title shortened; EHDS and ANS connections expressed via Connections rather than dedicated prose sections.
- **Genomics federated section added.** GA4GH Beacon explanation moved from Standards to its own Federated search and analysis section.
- **Health perspective.** Three-type health data distinction clarified in prose without inventing legal categories; OMOP CDM scope made explicit as observational/secondary use only.
- **Node count: 281** (Registered Reports added).

### 2026-05-31 (session 2)

- **Audit Categories 3 and 4 complete.** All seven items implemented. Category 3: [[ModelDB]] node created (`type/repository`, `domain/computational`); Research software and code sharing section added to Reproducibility; preclinical scope note added to index.md; Connectomics removed from Neuroimaging perspective (deferred to Content — quality). Category 4: decision tensions added to France, Neuroimaging, Electrophysiology perspectives; thin node audit completed (ADO, SWC, ReproducibiliTea, GT-GeDeM, IHE, OHDSI CTWG all given perspective mentions or Connections entries; NBO already covered); `domain/multimodal` removed from 32 Governance directory nodes — governance, policy, regulatory, and coordination entities now carry no domain tag.
- **Four perspective renames.** Genomics and Single-Cell → Genomics; Microscopy and Bioimaging → Bioimaging; Health Data and Interoperability → Health Data → Health; Reproducibility and Provenance → Reproducibility. All wikilinks updated across vault.
- **Full perspective harmonisation pass.** All 21 perspectives audited and revised for consistent structure (intro → Standards → Data archives → [domain section] → Notable datasets → Cross-references), consistent framing conventions, and consistent depth. CogBeh, Genomics, Bioimaging, Health, Rare Disease, Clinical Trials, Reproducibility, Neuroimaging, Electrophysiology all restructured. Geographic perspectives: Australia, Germany, France, Netherlands, North America, Japan, UK, Europe, Global South audited and corrected.
- **Style audit across all perspectives.** Em-dashes removed; semicolons joining independent clauses fixed (Reproducibility, North America); long compound sentences split (Germany); "not yet in the vault" meta-commentary removed (Australia); all non-node abbreviations expanded on first use (SEEG, RCT, LFP, HPC, INSDC, MEXT, AMED, SRPBS, JGA, ERIC, NWO, DTL, NCBI, CESREES, CIFTI); vault-node abbreviations left to hover popup. Stale `[[Health Data and Interoperability]]` and "Reproducibility and Provenance perspective" text references updated.
- **COS/OSF separation.** [[Center for Open Science]] created as a distinct `type/institute` node (Actors/). OSF.md cleaned: title shortened, COS alias removed, Overview refocused on the OSF platform, Connections gained `operatedBy: [[Center for Open Science]]`.
- **[[TOP Guidelines]] node created.** `type/principles`, `domain/reproducibility`. Eight-standard modular transparency framework, 5,000+ journals. Connections: `producedBy: [[Center for Open Science]]`, `relatedTo: [[cOAlition S]]`, `relatedTo: [[DORA]]`. Added to Reproducibility perspective Advocacy section. GFRN.md gained `relatedTo: [[OSF]]`. DORA.md gained `relatedTo: [[Center for Open Science]]`.
- **Health perspective restructured.** Three contexts of health data distinguished in prose (care-generated data, research-collected data, secondary use) without inventing formal legal categories. OMOP CDM scope clarified as observational/secondary use only, not clinical trials. CDISC noted as the clinical trial standard with cross-reference. EHR expanded on first use. Secondary use introduced as a regulatory term.
- **Genomics perspective restructured.** Standards section moved to first position. Pipeline sections (Raw reads, Alignment, Variants and expression) consolidated into one Data archives section. Single-cell section corrected: AnnData (Python/scverse) and Seurat (R) both named; h5ad as cross-ecosystem exchange format; UBERON added alongside Cell Ontology for anatomical annotation.
- **France opening superlative removed.** Replaced with three specific factual claims: ANR mandates, INBS infrastructure, CNIL health data framework.
- **DATAVIEW.md** — Node count query section added.
- **Node count: 280** (ModelDB, TOP Guidelines, Center for Open Science added; Health Data and Interoperability, Genomics and Single-Cell, Microscopy and Bioimaging renamed rather than added).

### 2026-05-31 (session 1)

- **Audit 2026-05-29 Categories 2 complete.** Items 2.1–2.7 implemented: Sharing your data perspective created; cross-references added to 10 perspectives; Cognitive and Behavioural Neuroscience expanded; mandate summary tables added to France, Europe, Germany, UK, North America; Study Registration and Data Management perspective restructured; Neuroimaging notable datasets expanded to bullets; `domain/multimodal` added to all 9 geographic perspectives.
- **`type/authority` added to vocabulary.** New type added to CONTRIBUTING.md, Vocabulary.md, graph.inline.ts (vermillion triangle). ORAD retagged `type/network` → `type/authority`.
- **9 new `type/authority` nodes.** EDPB, ICO, EMA, BfDI, FDPIC (Switzerland), IMY (Sweden), OPC (Canada), AP (Netherlands). CNIL updated with `memberOf: [[EDPB]]`; CONP updated with `relatedTo: [[OPC]]`; _Governance.md restructured.
- **EHDS/CNIL/France updates.** EHDS.md em-dash fixed; cross-links between EHDS and CNIL added; France.md gained EHDS paragraph.
- **Privacy.md rewritten.** CNIL compliance conditions explicit. City-level geolocation disclosed. Wikilink to [[CNIL]].
- **CustomFooter.tsx created.** Fixes duplicate `© {year}` without modifying upstream Footer.tsx.
- **DMP tool nodes created.** [[DMPTool]], [[DMP Online]], [[Data Stewardship Wizard]]. OPIDoR revised.
- **[[Madbot]] and [[FAIR-Checker]] nodes created.** IFB tools, January 2026 and ongoing.

### 2026-05-29

- **Audit 2026-05-29 Category 1 complete — index.md restructured and Vocabulary.md created.**
- **Germany gap audit — new nodes.** NFDI, DFG Open Science, de.NBI, NFDI4Health, NFDI4Bioimage, MPI CBS.
- **New node: ECoC** — ALLEA European Code of Conduct for Research Integrity.
- **Neuroimaging audit** — 14 fixes across 12 nodes.
- **Sorbonne Universite audit** — ICM-centric framing removed, superlative removed.
- **Favicon fix** — documented in QUARTZ.md upgrade notes.

### 2026-05-23

- **Audit: SPARC SDS, CoreTrustSeal, INM Jülich** — nodes created or corrected.
- **Fixed: openMINDS governance** — `parent_org`, `operatedBy`, GitHub URL corrected.
- **Verification pass (8 nodes)** — G-Node, Public-nEUro, arXiv, ORAD, IRDiRC, BNDMR, NeuroMorpho.Org, others.
- **Evaluated, closed: EOSS, Sorbonne University, EC AI Office.**

### 2026-05-21

- **New nodes** — EPINOV, Virtual Brain Twin, ANC, BIII, NFDI Neuroscience, Science Europe, re3data, Open Neuroscience, COAR, OpenDOAR.
- **RRID additions** — 18 nodes verified.
- **Quartz fixes** — type/MOC tag detection, graph label bug, hero graph scale.
- **FAIR registration** — w3id confirmed.
- **Evaluated, closed: EuroHPC JU, Brain-Score, OSTrails.**

### 2026-05-20

- **OBO Foundry predicate annotation** — `isPartOf:` → `endorsedBy:` across 9 nodes.
- **New nodes** — bio.tools, Center for Open Neuroscience, EMBER Archive.
- **Evaluated, closed: NeuroFedora, Open Neuroscience Initiative textbook, Alan Turing Institute, Europe PMC.**

### 2026-05-17

- **Taxonomy overhaul** — 16-type system; `type/initiative` → `type/programme`; `type/terminology` → `type/ontology`. CONTRIBUTING.md rewritten.
- **Predicate vocabulary Phase 6/7** — ~70 files fixed.

### 2026-05-16

- **Perspectives** — `_Perspectives.md` rewritten; `hideInGraph: true` propagated.
- **Quartz** — hero graph overlay, expand button, CSS extensions.

### 2026-05-15

- **FAIR registration** — Zenodo DOI minted, Software Heritage archived, bio.tools registered.
- **New nodes** — re3data, Science Europe, Open Neuroscience, Protocols.io, OpenDOAR.

### 2026-05-13

- **New nodes** — ALBA Network, EEG101, The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR, BRIDGE, ABDN. Global South perspective added.
- **Evaluated, closed: scienceplusplus.org/metascience, ISA framework.**

### Earlier

- **GDPR/RGPD**, **F-CRIN**, **Open Brain Consent**, **LONI IDA**, **NIMH Data Archive**, **MNI**, **Neurostars**, **DORA**, **CoARA**, **ORAD**, **IRDIRC**, **Orphanet**, **BNDMR**, **FAIRsharing** nodes written and indexed.
- **Germany**, **United Kingdom**, **Netherlands** perspectives written.
- `computational` domain replaced with `reproducibility`; preprint server nodes split; graph hide-MOC implemented.
- **MyHealth@EU / HealthData@EU** — evaluated; revisit 2029.
