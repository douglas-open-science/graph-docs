## How to work on a node

See `CONTRIBUTING.md` for the full editing workflow, pre-edit gate, link discipline rules, and accuracy standards. In brief:

1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory
2. Read the node
3. Identify claims needing verification (regulatory status, figures, governance relationships)
4. Search primary sources
5. Draft edits and run through the pre-edit gate before submitting
6. Add `verified: true` to frontmatter only if all information is verified from direct sources; ensure primary sources are in `## Resources`

See `DATAVIEW.md` for live Dataview queries surfacing unverified nodes, empty Connections sections, type mismatches in Governance, and other maintenance signals.

---

## Open

### Gap scoping 2026-06-06 — UK, Netherlands, and European country actors ✅ NODES CREATED 2026-06-06

Scoped against the six inclusion tests. A Scandinavia scoping pass is ongoing and will be added as a second entry once complete. All candidates below need the standard per-node verification pass before creation (primary sources, Glossary, MOC, Perspectives, node count).

#### United Kingdom

- [x] **Sainsbury Wellcome Centre (SWC), UCL** — `type/institute`, `domain/bioimaging` + `domain/electrophysiology`. Dedicated systems neuroscience institute at UCL (2016), funded by Gatsby Charitable Foundation and Wellcome. Home of the **BrainGlobe Initiative**, an open-source Python toolkit for computational neuroanatomy (atlas registration, cell detection, cross-species Atlas API) that is a declared dependency for labs using NWB and BIDS-aligned workflows. SWC co-hosted the NeuroDataShare 2023 NWB hackathon and has an explicit open science commitment. Edges: `relatedTo: [[NWB]]`, `relatedTo: [[BIDS]]`, `relatedTo: [[DANDI Archive]]`, `relatedTo: [[OpenSourceBrain]]`. BrainGlobe is also a named partner of KISN (Norway) and the Francis Crick Institute. **High priority.**
  - Consider whether BrainGlobe itself warrants a separate `type/tool` node in Resources — it has its own GitHub org, CZI funding, and cross-institutional contributor base. Test 5 watch: precedent for tool-spinoff nodes from institutes. Decide before creating.

- [x] **Wellcome Sanger Institute** — `type/institute`, `domain/genomics`. Genomics and genetics institute at Hinxton Wellcome Genome Campus (co-located with EMBL-EBI), established 1992, primarily funded by Wellcome. Made the largest single contribution to the Human Genome Project; has operated a formal rapid-release open data sharing policy from founding. Founding driver of the Human Cell Atlas. Deposits to `[[EGA]]`, `[[ENA]]`, `[[EVA]]`; neurological disease genetics datasets widely used in ENIGMA and BICAN communities. Edges: `registeredIn: [[EGA]]`, `registeredIn: [[ENA]]`, `relatedTo: [[EMBL]]`. **High priority.**

- [x] **Dementias Platform UK (DPUK)** — `type/tool`, `domain/clinical` + `domain/neuroimaging`. MRC-funded platform providing secure access to data from over 3 million participants across 42+ longitudinal cohort studies, operated from the University of Oxford. Data Portal uses FAIR principles, OMOP CDM-aligned harmonisation, and a Trusted Research Environment model. The primary UK neurodegenerative disease cohort aggregation infrastructure. Edges: `implements: [[OMOP CDM]]`, `relatedTo: [[HDR UK]]`, `relatedTo: [[UK DRI]]`, `relatedTo: [[UK Biobank]]`. Complements existing UK DRI and UK Biobank nodes; fills the gap the UK perspective already alludes to. **High priority.**

#### Netherlands

- [x] **Netherlands Institute for Neuroscience (NIN, KNAW)** — `type/institute`, `domain/multimodal`. KNAW's principal neuroscience institute in Amsterdam (founded 2005 as merger of NIBR and NORI). Hosts the [[Netherlands Brain Bank]] (already a vault node), the Netherlands Sleep Registry, and the Spinoza Centre for Neuroimaging. Has its own open science data manager role and GitHub organisation for software sharing. Active BIDS and NWB contributor community. Edges: `isPartOf: [[Netherlands Brain Bank]]` (reverse — NIN *operates* the NBB, so rather `operatedBy: [[NIN]]` should be added to NBB), `relatedTo: [[Donders Institute]]`, `relatedTo: [[Vrije Universiteit Amsterdam]]`. **Medium priority.** Also triggers: add `operatedBy:` annotation to the [[Netherlands Brain Bank]] node.

- [x] **Spinoza Centre for Neuroimaging, Amsterdam** — `type/facility`, `domain/neuroimaging`. Shared neuroimaging facility of KNAW/NIN, VU Amsterdam, and Amsterdam UMC, operating the only clinically certified 7T MRI in the Netherlands and serving 400+ researchers in the Amsterdam region. Direct parallel to [[CENIR]] at ICM. An EATRIS node. Edges: `isPartOf: [[NIN]]` (if NIN node created), `relatedTo: [[Vrije Universiteit Amsterdam]]`, `relatedTo: [[EATRIS]]`, `relatedTo: [[Euro-BioImaging]]`. **Medium priority.** Creation depends on NIN node being created first.

#### Italy

- [x] **Human Technopole (HT), Milan** — `type/institute`, `domain/genomics` + `domain/bioimaging`. Italian government-funded life sciences research institute (2018), MIND Milano Innovation District. Neurogenomics Research Centre active in single-cell brain atlas work; deposits to `[[CELLxGENE]]`; member of the Human Cell Atlas. Five open-access National Facilities (genomics, light imaging, genome engineering, structural biology, data handling) open to Italian researchers from 2024. Edges: `registeredIn: [[CELLxGENE]]`, `relatedTo: [[AnnData]]`, `relatedTo: [[NeMO Archive]]`, `relatedTo: [[EGA]]`. **Medium priority.**

#### Sweden (triggers Sweden perspective)

- [x] **SciLifeLab (Science for Life Laboratory)** — `type/facility` (primary) + `type/network`, `domain/genomics` + `domain/bioimaging`. Sweden's national life science infrastructure, founded 2010 by Karolinska Institutet, KTH, Stockholm University, and Uppsala University, with sites across seven cities. Hosts the National Genomics Infrastructure (NGI), the National Bioinformatics Infrastructure Sweden (NBIS — ELIXIR-SE), and a Data Centre providing FAIR data management services. Directly analogous to France's INBS network and Germany's NFDI. Deposits to `[[ENA]]`, `[[EGA]]`, `[[NCBI GEO]]`. Sweden perspective should be created when this node is added (trigger condition: two non-authority Swedish nodes; Karolinska is already mentioned in INCF as plain text). Edges: `nationalNodeOf: [[ELIXIR]]`, `registeredIn: [[ENA]]`, `registeredIn: [[EGA]]`. **Medium priority.**
  - NBIS is simultaneously the ELIXIR-SE node and the SciLifeLab bioinformatics platform — the vault should represent this as a single SciLifeLab node carrying both roles, not as two separate nodes, unless the distinction generates genuinely separate vault edges.

#### Norway (extends Norway coverage alongside KISN)

- [x] **Kavli Institute for Systems Neuroscience (KISN), NTNU** — `type/institute`, `domain/electrophysiology`. Nobel Prize-bearing neuroscience institute at NTNU Trondheim, home of the Moser group (grid cell discovery, 2014). Long-standing open data policy — grid cell datasets from Hafting et al. (2005) among the earliest publicly released in vivo recordings in neuroscience, now archived on DANDI. Deposits to `[[DANDI Archive]]` in `[[NWB]]` format. Named BrainGlobe Initiative partner. Scientific director of NORBRAIN4 (see below). Edges: `registeredIn: [[DANDI Archive]]`, `implements: [[NWB]]`, `relatedTo: [[EBRAINS]]`. **High priority.**

- [x] **NORBRAIN (Norwegian Brain Initiative)** — `type/programme`, `domain/multimodal`. Norwegian Research Council-funded national neuroscience infrastructure programme (NORBRAIN1–4, 2011–2027+), coordinating advanced neurotechnology access across NTNU, UiO, and UiB. Established the Norwegian EBRAINS National Node in 2025 (formally EBRAINS Norway). NORBRAIN4 (2025–2027) carries an 80.3 MNOK grant and includes the Kavli Institute hub (NTNU), the Neural Systems Lab hub (UiO), and the Bramham lab hub (UiB). Edges: `isPartOf: [[EBRAINS]]`, `relatedTo: [[KISN]]` (if created), `relatedTo: [[INCF]]`. **Medium priority.** Note: NORBRAIN is a programme with an operational infrastructure dimension — the EBRAINS Norway node is the digital output; NORBRAIN itself is closer to `type/programme`.

#### Denmark / Nordic

- [x] **NRU Copenhagen / OpenNeuroPET** — `type/institute`, `domain/neuroimaging`. The Neurobiology Research Unit at Copenhagen University Hospital (Rigshospitalet) is the producing institution for `[[Public-nEUro]]` (already in vault) and the OpenNeuroPET initiative (PET BIDS extension, PET2BIDS converter). Public-nEUro is in Resources but lacks its producing-institution node. Edges: `producedBy: [[NRU Copenhagen]]` should be added to [[Public-nEUro]]; `relatedTo: [[BIDS]]`, `relatedTo: [[OpenNeuro]]`. **Low–medium priority.** Small node; mainly fixes a dangling production relationship.

- [x] **FinnGen** — `type/consortium`, `domain/genomics`. Public-private partnership between nine Finnish biobanks, universities, university hospitals, and 13 pharmaceutical partners, coordinated by FIMM (University of Helsinki). As of 2024, the full 500,000-participant Finnish cohort has been genotyped and phenotyped; GWAS summary statistics for 2,400+ disease endpoints released openly (12-month embargo, then free download from Google Cloud). Covers neurological and psychiatric endpoints extensively. Edges: `registeredIn: [[EGA]]` (individual-level data), `relatedTo: [[BBMRI-ERIC]]`. **Medium priority.** Note: FinnGen is explicitly a pre-competitive research programme, not a biobank — the `type/consortium` tag is appropriate. FinnGen-produced GWAS results are a major open resource for neurodegenerative disease genetics used by ENIGMA and similar consortia.

#### Borderline / watch-list (not creating now)
- **Francis Crick Institute** — relevant via BrainGlobe collaboration but primarily broad biomedicine; better as plain text in SWC node.
- **Amsterdam Neuroscience** — umbrella alliance without independent open data infrastructure.
- **LUMI / CSC (Finnish HPC)** — follows the HPC-as-node decision deferred in the main TODO.
- **Danish National Genome Center** — clinical precision medicine agency, not open neuroscience infrastructure. Under 1+MG and EHDS frameworks but does not independently meet Test 2 for this vault.
- **NBIS alone (without SciLifeLab)** — NBIS is the ELIXIR-SE node and SciLifeLab's bioinformatics platform simultaneously; represent as one SciLifeLab node rather than splitting.

#### Extended Scandinavia scoping — additional candidates

**Sweden (additional)**

- [x] **Human Protein Atlas (HPA)** — `type/tool` (primary) + `type/repository`, `domain/genomics` + `domain/bioimaging`. Swedish programme (KTH/Uppsala/SciLifeLab) initiated 2003 to map all human proteins in cells, tissues, and organs via antibody-based imaging, transcriptomics, and proteomics. Fully open access (CC BY); the Brain Atlas section provides genome-wide spatial protein expression across human, mouse, and pig brain regions with 56 annotated expression clusters. Designated ELIXIR Core Data Resource. Version 25.1 launched May 2026. Very strong vault-inclusion case: the vault covers single-cell and spatial genomics deeply, and HPA is a top-tier open reference resource for exactly that domain. Edges: `nationalNodeOf: [[ELIXIR]]` (via SciLifeLab/NBIS), `relatedTo: [[CELLxGENE]]` (complementary single-cell atlasing), `relatedTo: [[Allen Institute for Brain Science]]` (comparable brain atlas role), `relatedTo: [[BICAN]]`. **High priority within Sweden** — arguably stronger than SciLifeLab as a standalone node because it generates direct subject-matter edges to existing vault nodes.
  - Note: HPA is produced by a consortium hosted at KTH and Uppsala, coordinate with SciLifeLab/NBIS. If SciLifeLab is created first, add HPA as `producedBy: [[SciLifeLab]]`. If HPA is created without SciLifeLab first, use `parent_org: KTH Royal Institute of Technology / Uppsala University / SciLifeLab`.

- [x] **SND (Swedish National Data Service)** — `type/tool`, `domain/multimodal`. National research data infrastructure funded by the Swedish Research Council and nine major universities, providing data discovery (catalogue with DOIs), deposit, and preservation services for all Swedish research data. Hosts datasets across life sciences including neuroscience MRI and EEG. Broadly analogous to [[DANS]] (Netherlands) already in the vault and [[Recherche Data Gouv]] (France). Edges: `relatedTo: [[DANS]]` (analogous role), `relatedTo: [[ELIXIR]]` (operates in the ELIXIR Sweden ecosystem), `relatedTo: [[OpenNeuro]]` (some neuroimaging datasets cross-deposited). **Low–medium priority** — useful for completeness of Nordic research data infrastructure coverage, but weaker domain-specific edges than HPA or SciLifeLab.

**Norway (additional)**

- [ ] **Norwegian Neuroinformatics Node (INCF-NO) / UiO** — This is not a standalone vault node; it is the Norwegian national INCF node hosted at the University of Oslo, operationally now merged into NORBRAIN and the EBRAINS Norway National Node under Trygve Leergaard. Coverage is adequately handled by the NORBRAIN node (already proposed above). Do not create a separate node. Capture as plain text in NORBRAIN: the INCF Norwegian Node (operative since 2006) is the historical predecessor to the EBRAINS Norway node.

**Finland (additional)**

- [ ] **FinnGen** — already proposed above under Denmark/Nordic. Reclassify as Finland-specific entry for perspective planning purposes.

- [ ] **FIMM (Institute for Molecular Medicine Finland, University of Helsinki)** — the coordinating institute for FinnGen, hosting the ELIXIR-FI Data Centre services alongside CSC. FIMM is the scientific hub that produced the Finnish population genomics infrastructure. However, it fails Test 5 if treated as a standalone institute node: adding FIMM commits to adding NBIS, IFB, de.NBI, and every other ELIXIR-node-hosting institute separately. The correct representation is to note FIMM as `parent_org` of FinnGen, not as an independent node. Do not create a separate FIMM node.

**Iceland**

- [x] **deCODE genetics** — `type/institute`, `domain/genomics`. Reykjavík-based biopharmaceutical company (now Amgen subsidiary, founded 1996) that has whole-genome sequenced over 60% of the Icelandic adult population — among the highest per-capita genomic coverage of any national population. Major source of neurological and psychiatric genetic discoveries: ABCA7/Alzheimer's, schizophrenia CNVs, autism risk loci. Individual-level data not open (controlled via Amgen); however, GWAS summary statistics and published variant datasets are openly accessible. Deposits summary-level data to [[dbSNP]] and [[EVA]]; deCODE also contributed to the founding of the 1+MG initiative. The vault covers FinnGen and UK Biobank as population genomics actors; deCODE is a direct analogue with uniquely high neuroscience relevance. **Inclusion caveat:** deCODE is a private company (Amgen subsidiary), not an academic institute — this is unusual for the vault's Actors directory, which is heavily academic. However, it functions operationally as a research institute with its own wet lab, bioinformatics team, and publication track record, and is analogous in function to [[UK Biobank]] (a non-profit charity) and [[Netherlands Brain Bank]] (an independent non-profit). The private/Amgen ownership is a genuine concern for `type/institute` classification. Recommended tag: `type/biobank` (primary) + `type/institute` (secondary), `domain/genomics`. Edges: `registeredIn: [[EVA]]`, `registeredIn: [[dbSNP]]`, `relatedTo: [[EGA]]` (some controlled-access data), `relatedTo: [[1+MG Framework]]`. **Medium priority** — the Amgen subsidiary structure needs explicit acknowledgement in the Overview.

#### Perspective triggers from this scoping
- **Sweden perspective** — create when SciLifeLab or Human Protein Atlas node is added. Anchor nodes: SciLifeLab (national infrastructure), HPA (open atlas resource), IMY (authority, already in vault). Key content: VR open science policy, SciLifeLab/NBIS, FinnGen comparison, SND.
- **Scandinavia / Nordic perspective** — consider as an alternative to four separate thin national perspectives (Sweden, Norway, Finland, Denmark). Nordic open science is coordinated through NordForsk and has a shared EBRAINS regional footprint; a joint perspective with country-specific subsections may be more navigable than four stubs. Decide when at least four Nordic nodes exist.
- **Finland perspective trigger** — FinnGen and FIMM/CSC form a natural pair; add Finland section to a Scandinavia perspective rather than a standalone page.
- **Iceland foothold** — deCODE, if added, would be the first and only Iceland node. Mention in a Nordic perspective section rather than a standalone Iceland perspective.

---

### Gap scoping 2026-06-06 — Belgium and Switzerland

Scoped against the six inclusion tests. All candidates below need the standard per-node verification pass before creation.

#### Switzerland

Switzerland already has a foothold in the vault via `[[FDPIC]]` (data protection authority). The Switzerland perspective trigger in the deferred items requires two non-authority Swiss vault nodes. Three strong candidates exist.

- [x] **Blue Brain Project / Open Brain Institute (OBI)** — `type/programme` → `type/institute` (see below). The Blue Brain Project was an EPFL-hosted Swiss National Research Infrastructure project (2005–2024), CHF 300M Swiss federal funding, that established simulation neuroscience as a discipline. It ended December 2024, with all code (18M+ lines), models, and data released openly. In March 2025 an independent non-profit **Open Brain Institute (OBI)** was launched by ex-BBP staff (43 founding members) to continue the mission, providing AI-powered Virtual Labs for building and simulating digital brain tissue openly. OBI is therefore the live continuation of BBP's open output. The vault currently has `[[Human Brain Project]]` (EU Flagship, 2013–2023) which is the BBP's European counterpart; BBP/OBI is the Swiss national counterpart with direct genealogy. OBI generates direct edges to `[[NeuroML]]` (primary model format), `[[EBRAINS]]` (deployed BBP tools), `[[ModelDB]]` and `[[OpenSourceBrain]]` (model sharing), and `[[NWB]]` (data integration). **Recommended treatment:** create a single node for the OBI, describing the BBP as its predecessor programme in the Overview, typed `type/institute` (OBI is an independent non-profit with staff and governance) with a note that it carries the BBP's `status: active` continuation. **High priority.** Edges: `relatedTo: [[NeuroML]]`, `relatedTo: [[EBRAINS]]`, `relatedTo: [[Human Brain Project]]`, `relatedTo: [[ModelDB]]`, `relatedTo: [[OpenSourceBrain]]`.
  - Vault benefit: fills the Switzerland perspective trigger, adds the most important missing simulation neuroscience actor, and provides the non-US counterpart to the HBP computational neuroscience cluster already in the vault.

- [x] **SIB Swiss Institute of Bioinformatics** — `type/facility` (primary) + `type/network`, `domain/genomics` + `domain/bioimaging`. Swiss non-profit federation of ~65 bioinformatics research and service groups across 19 national partner institutions, founded 1998. Switzerland's ELIXIR node (ELIXIR-CH) and the largest ELIXIR national node. Operates multiple ELIXIR Core Data Resources: notably **Bgee** (gene expression across species and tissues, directly relevant to neuroscience), **UniProt** (protein knowledgebase), **STRING** (protein interaction network), and **Cellosaurus** (cell line knowledge resource). Bgee specifically includes brain tissue expression profiles comparable in scope to the Human Protein Atlas. SIB also coordinates the Swiss Personalized Health Network (SPHN) alongside the Swiss Academy of Medical Sciences and operates BioMedIT (Swiss national Trusted Research Environment for sensitive health data). Edges: `nationalNodeOf: [[ELIXIR]]`, `relatedTo: [[EGA]]` (via Swiss FEGA node under SPHN), `relatedTo: [[FDPIC]]`, `relatedTo: [[EOSC]]`. **Medium priority.** Note the FIMM/Test-5 parallel: adding SIB as an institute commits to adding national ELIXIR-node host institutes elsewhere (EMBL-EBI, KI, UiO, IFB, de.NBI). The mitigating factor is that SIB is structured as a multi-institutional consortium with its own permanent legal identity and ELIXIR is its primary mission — unlike IFB or NBIS which are platforms hosted by a university. Worth distinguishing from the FIMM case on this basis.
  - If SIB is created, it additionally triggers Switzerland perspective creation alongside OBI.

- [x] **SPHN (Swiss Personalized Health Network)** — `type/network`, `domain/health` + `domain/clinical`. Swiss federal initiative (2017–present, continuing as 2025–2028 consolidation phase) making clinical health data from six university hospitals interoperable and securely accessible for research. Governed by Swiss Academy of Medical Sciences (SAMS) in collaboration with SIB. Covers 700,000+ consented patients across Basel, Bern, Geneva, Lausanne, and Zurich. Uses FAIR principles and HL7 FHIR and aligns with EHDS. Includes the **Swiss FEGA node** — the national node of the Federated European Genome-phenome Archive operated by a consortium of SIB, ETH Zurich, SDSC, Switch, and Health 2030 Genome Center. The Swiss FEGA node is a direct counterpart to the EGA national nodes being deployed under GDI, which the vault already covers. Edges: `implements: [[HL7 FHIR]]`, `isPartOf: [[EHDS]]`, `relatedTo: [[EGA]]` (Swiss FEGA is a federated EGA node), `relatedTo: [[SIB]]` (if created), `relatedTo: [[FDPIC]]`. **Medium priority.** The Swiss FEGA node strengthens the case: it directly connects to `[[EGA]]` and `[[GDI]]` already in the vault.

#### Borderline / watch-list — Switzerland
- **EPFL alone** — does not independently clear Test 2; its open neuroscience identity is subsumed by BBP/OBI.
- **Swiss National Science Foundation (SNSF)** — analogous to ANR or DFG; a funder policy node (`type/policy`) is worth considering once two Swiss actor nodes are in the vault. SNSF adopted an open data policy in 2017 and joined Plan S / cOAlition S.

#### Belgium

Belgium has three vault nodes already: `[[Mission Lucidity]]` (imec/KU Leuven/VIB/UZ Leuven neurodegenerative disease consortium), `[[BBMRI-ERIC]]` (headquarters in Graz but Belgium is a founding member), and the broader `[[CURE-ND]]` which includes Mission Lucidity. The Belgian ELIXIR node is led by VIB.

- [x] **VIB (Flanders Institute for Biotechnology)** — `type/institute`, `domain/genomics` + `domain/bioimaging`. The leading Flemish life sciences research institute, founded 1995, employing ~1,500 scientists across six research centres in Ghent, Leuven, Antwerp, and Brussels. Relevant to the vault primarily through: (1) **VIB-KU Leuven Center for Neuroscience (CNL)** — major open neurodegenerative disease genomics output deposited to `[[EGA]]`; (2) **VIB-UAntwerp Center for Molecular Neurology** — Alzheimer's and Parkinson's genetics; (3) hosting ELIXIR Belgium node; (4) co-founding `[[Mission Lucidity]]` (already in vault). VIB deposits data to `[[EGA]]`, `[[CELLxGENE]]`, and `[[dbSNP]]`. Edges: `registeredIn: [[EGA]]`, `nationalNodeOf: [[ELIXIR]]`, `relatedTo: [[Mission Lucidity]]` (co-founder), `relatedTo: [[CELLxGENE]]`. **Medium priority.** Inclusion is mainly justified by the Mission Lucidity connection (already in vault) and the ELIXIR Belgium role, plus the neurogenomics open data output.

- [x] **NERF (Neuro-Electronics Research Flanders)** — `type/institute`, `domain/electrophysiology`. Independent academic research centre founded 2011 in Leuven as a collaboration between imec, KU Leuven, and VIB. NERF's primary open science relevance is as a **co-developer of Neuropixels probes** — the high-density silicon electrophysiology probe designed and fabricated by imec in collaboration with HHMI Janelia, Allen Institute, UCL, NTNU, and NERF. Neuropixels probes are now used in 400+ labs worldwide, all of whose data ends up in `[[DANDI Archive]]` in `[[NWB]]` format. NERF was also a partner in the Neuropixels 2.0 development consortium (with UCL/NTNU/Champalimaud). The NERF open data engagement is primarily hardware/tool infrastructure rather than data deposit — its publications are openly deposited but NERF is not itself a data archive. Edges: `relatedTo: [[DANDI Archive]]` (downstream via Neuropixels probe use), `relatedTo: [[NWB]]` (same reason), `relatedTo: [[Allen Institute for Brain Science]]` (Neuropixels co-development), `relatedTo: [[IBL]]` (IBL Brain Wide Map used Neuropixels). **Low–medium priority.** The case rests entirely on Neuropixels hardware being the dominant electrophysiology tool. This is genuine but indirect (Test 3: the edge is a tool-dependency chain, not a direct data deposit relationship). Worth adding if VIB is created, since it is co-founded by VIB and imec and generates at least a `relatedTo: [[VIB]]` edge.

- [x] **Champalimaud Centre for the Unknown (CCU), Lisbon** — Bonsai tool created as a `type/tool` node in Resources (2026-06-06). CCU itself deferred pending broader Portuguese coverage.

#### Borderline / watch-list — Belgium
- **ELIXIR Belgium alone** — represented adequately through the VIB node (VIB leads ELIXIR-BE); a separate ELIXIR-BE node would be redundant once VIB exists.
- **imec (nanoelectronics R&D centre)** — imec is the fabrication partner for Neuropixels and a co-founder of NERF, but is primarily an industrial R&D hub whose open neuroscience role is indirect (fabrication, not data). Does not clear Test 2 independently.

#### Perspective triggers
- **Switzerland perspective** — create when two non-authority Swiss nodes exist. OBI + SIB would meet this condition. FDPIC is already in the vault as the Swiss authority node. Key content: Swiss open science policy (SNSF Plan S member), BBP/OBI simulation neuroscience contribution, SPHN/BioMedIT health data infrastructure, SIB ELIXIR role, FDPIC data protection.
- **Belgium perspective** — create when a second non-programme Belgian node exists beyond Mission Lucidity. VIB would be the anchoring Actors node. Key content: FWO open science policy, ELIXIR Belgium/VIB role, NERF/Neuropixels hardware contribution to global electrophysiology infrastructure, Mission Lucidity context.

---

Scoped against the six inclusion tests. **Framing correction:** the vault maps the *open* neuroscience ecosystem — the standards, repositories, and governance that shape how data is produced, shared, reused, and governed. The preclinical gap named in `index.md` is therefore a gap in open-data *infrastructure* for animal research (how animal neuroscience data is made shareable and reusable), not a gap in animal-research ethics or welfare governance. An initial pass over-reached toward the 3Rs / NC3Rs / EU Directive 2010/63/EU welfare-regulation cluster; those govern the *conduct* of animal research, not data sharing, and fail Test 2 for this vault. They are recorded below as explicitly out of scope so the reasoning is not repeated. [[SPARC SDS]] is in the vault because it is a *data structure*, not because it is animal-research governance — that is the test to apply to any preclinical candidate.

Each in-scope item still needs the standard per-node verification pass before creation (primary sources, Glossary, MOC, perspective, node count).

#### Preclinical open-data infrastructure (the actual gap)

The right fill is preclinical data-sharing infrastructure: standards, repositories, and reporting norms that make animal neuroscience data shareable and reusable, anchored on the existing [[SPARC SDS]] node.

- [ ] **ARRIVE guidelines** (Animal Research: Reporting of In Vivo Experiments) — `type/protocol`, `domain/reproducibility`. The one welfare-adjacent candidate that plausibly clears Test 2 on *open-science* grounds: its purpose is transparent reporting so in vivo experiments can be scrutinised and reproduced, which is reproducibility infrastructure (same logic as [[DORA]] and the reporting-norm neighbourhood). Existing `type/protocol` precedent: [[Open Brain Consent]]. Edges: `relatedTo: [[SPARC SDS]]` plus the broader reproducibility cluster. **Honest caveat — borderline:** it is a reporting checklist with documented inconsistent adherence, and it is general-biomedical rather than neuroscience-specific (Test 5 watch: adding it leans toward the wider EQUATOR reporting-guideline family). Decide whether the reproducibility edge to SPARC SDS is strong enough to justify it before creating. If not, record ARRIVE as plain text in the Reproducibility perspective instead.
- [ ] **Preclinical/animal BIDS usage** — no new node. BIDS is increasingly applied to non-human data (NHP PET/MR, rodent MRI) via the existing [[BIDS]] node and ad hoc conversion scripts, not a distinct standard. Action: add a sentence to the [[BIDS]] Scope section and/or the Neuroimaging perspective noting cross-species use. Re-evaluate only if a formal BIDS-Animal extension (BEP) is ratified — that *would* be an in-scope open-data standard.
- [ ] **Non-human neuroimaging archive** — none currently clears Test 3. Dataset series such as PREMISE (NHP PET/MR) have no independent governance and are distributed as datasets, not archives. Re-evaluate if a governed non-human imaging repository (own deposit, persistent identifiers, access process) appears — that would be the strongest single addition to this gap.

#### Out of scope (welfare/ethics governance — do not add)

- [ ] **3Rs principles, NC3Rs, EU Directive 2010/63/EU** — animal-welfare and research-ethics governance. Important in the field but govern the *conduct* of animal research, not open-data sharing or reuse. Fail Test 2 for this vault (primary activity is not governing open infrastructure). Logged here only to prevent the welfare-cluster proposal recurring. NC3Rs would re-enter discussion solely as the producing body of ARRIVE if ARRIVE is created, not as an independent node.

#### Structural holes surfaced while scoping (no new nodes)

- [ ] **NHP / animal electrophysiology via [[NWB]] + [[DANDI Archive]]** — open-data coverage already exists structurally (both are species-agnostic and accept animal neurophysiology) but is invisible in the perspectives, which read as human-centric. This is the clearest quick win for the preclinical gap: a sentence in the Electrophysiology perspective noting NWB/DANDI species-agnosticism surfaces existing coverage at no node cost.
- [ ] **Karolinska Institutet** — referenced in [[INCF]] prose (host institution) after the dangling wikilink was removed in the 2026-06-03 cleanup. No node (would not pass inclusion independently); logged alongside the existing Sweden perspective trigger (SciLifeLab/Karolinska) so the two are tracked together.

### Deferred evaluations

- [ ] **Pasteur / Curie platform nodes.** The bare proposal is to give [[Institut Pasteur]] and [[Institut Curie]] facility-level child nodes mirroring ICM's ([[CENIR]], [[iGENSEQ]], [[DAC]], and others). Tension: this is the fix the ICM-origin bias note in `CONTRIBUTING.md` invites, but it fails Test 5 as written, since it commits the vault to facility-level granularity for every comparable institute ([[DZNE]], [[MPI CBS]], [[Donders Institute]], [[Allen Institute for Brain Science]], [[RIKEN CBS]]). Decide the precedent first: is institute-level the norm, with ICM's facility nodes the documented exception, or is facility-level granularity the target everywhere? Only add Pasteur or Curie platforms that independently clear Test 2 and generate a real edge beyond "is a facility at the institute" (Tests 3, 4, and 6), for example a platform that operates open-data infrastructure or holds a named open dataset.
- [ ] **B1MGplus.** Coordination project (2025–2028) supporting transition from GDI pilot to operational services. Fails Test 2: primary output is governance documents for the future Genome EDIC. Create a vault node when the Genome EDIC is formally established as an operational federated consortium (analogous to [[BBMRI-ERIC]] or [[ELIXIR]]).
- [ ] **Connectomics section in Neuroimaging perspective.** Removed because named datasets (MICrONS, FlyWire, H01) and tools (CAVE) have no vault connections. Re-add when at least one connectomics infrastructure or archive node passes the inclusion tests. MICrONS is the strongest near-term candidate (`producedBy: [[Allen Institute for Brain Science]]`).
- [ ] **Computational perspective.** Trigger condition met (OpenSourceBrain added). Perspective created. Trigger for next expansion: NEURON, NEST, or NetPyNE added as a simulation engine node.
- [ ] **Global South.md** — perspective intentionally sparse; IDOR is the most natural next addition. See the Global South audit intake below (2026-06-03) for a structured candidate list.
- [ ] **Reflect on HPC infrastructure as a node category.** FENIX is the strongest candidate; national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
- [ ] **PsychoPy** — evaluate as potential node following OpenSesame/JATOS precedent. Re-evaluate if JATOS integration becomes the primary deployment path, or if a second open-source experiment builder with a vault-node connection clears the category-precedent concern.
- [ ] **Geographic perspective foothold nodes — expansion triggers.**
  - **Switzerland** ([[FDPIC]]): ~~create a Switzerland perspective when at least two non-authority vault nodes connect to Swiss institutions.~~ **Done 2026-06-06.** Switzerland perspective created; OBI + SIB + SPHN + SNSF all exist.
  - **Sweden** ([[IMY]]): ~~create a Sweden perspective when SciLifeLab or Karolinska Institutet is added as a vault node.~~ **Done 2026-06-06.** Sweden perspective created; SciLifeLab + HPA + SND + IMY all exist.
  - **Canada** ([[OPC]]): [[CONP]] and [[TOSI]] are already in the vault. Add a Canada section to the North America perspective when a third Canadian node is added. Tri-Agency is the most natural next step.
  - **Netherlands** ([[AP]]): the Netherlands perspective already exists but is thin. Expand when Dutch biobank or genomics infrastructure nodes are added (BBMRI-NL or a UMC node).
- [ ] **Re-evaluate Brain-Score** — Fails Test 3 (no edges to vault nodes). Re-evaluate if Brain-Score integrates with [[DANDI Archive]], [[OpenNeuro]], or adopts [[NWB]].
- [ ] **Re-evaluate OSTrails** — Fails Test 5 (opens Horizon Europe RDM project category). Re-evaluate if a neuroscience-specific pilot matures or ANR formally adopts maDMP tooling from OSTrails.
- [ ] **Helmholtz Association** — Fails Test 5 (commits to adding Max Planck Society, Leibniz Association, Fraunhofer). Re-evaluate if a third Helmholtz neuroscience node is added.
- [ ] **Helmholtz Metadata Collaboration (HMC)** — Borderline `type/working-group`. Re-evaluate if HMC produces a publicly adopted metadata schema referenced by vault-domain nodes.
- [ ] **German Biobank Node (GBN)** — Germany's [[BBMRI-ERIC]] national node. Re-evaluate if GBN develops neuroscience-specific infrastructure or if the vault adopts a policy for BBMRI national nodes.
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — Fails Test 2. Re-evaluate if BRIDGE produces an open regional data framework or neuroimaging infrastructure opens to external researchers.

### Global South audit intake (2026-06-03)

**Proposed additions at a glance** (detail and triage below; all need the standard verification pass before creation):

*Proposed nodes:*
- [x] ~~**CHBMP** — `type/dataset`~~ → **resolved 2026-06: created [[CNEURO]] (`type/institute`) instead.** CHBMP is a dataset, so under the Option B "Datasets vs nodes" policy set later the same session it does not get its own node; it is folded into the CNEURO node as the institute's flagship open dataset. Verification confirmed CHBMP open on a dedicated [[LORIS]] instance in the [[MNI]] ecosystem, distributed via [[CONP]]/[[DataLad]] (Sci Data 2021, doi:10.1038/s41597-021-00829-7). CNEURO carries `relatedTo: [[MNI]]` and `relatedTo: [[CONP]]`.
- [x] ~~**CNEURO** — `type/institute`~~ → **created 2026-06.** Centro de Neurociencias de Cuba, under MINSAP; `domain/electrophysiology` + `domain/neuroimaging`.
- [ ] **IDOR** — `type/institute` (Brazil). Already a deferred item above; audit reinforces it. Resolve via that entry.
- [ ] **PRBB / PRHADC** (Puerto Rico) — borderline; prefer plain text unless a NACC node is created.

*Proposed perspective:*
- [ ] **Latin America & Caribbean** section within [[Global South]] (not a standalone perspective). [[CNEURO]] now exists as the first anchoring node (created 2026-06), but per the node-now/perspective-later decision the section is deferred until a second substantive Latin American node exists (IDOR remains deferred, failing Test 2). When created, the section houses CNEURO/CHBMP, IDOR, and plain-text mentions of regional health-data authorities (CARPHA, PAHO) and population/representation context.

*Explicitly NOT proposed as nodes:* national health-statistics and surveillance portals (EDUS/CCSS, SIGSA, SINAVE, MINSAP Anuario, CARPHA HSDI, PAHO PLISA), R&E networks (RedCLARA, C@ribNET), and standalone clinical registries with no open deposit (Barbados Stroke Registry, Jamaica Sickle Cell cohort). Reasoning below.

---

Source: a community landscape audit of Central America and the Caribbean (v1.0 draft, Jan 2025, prepared for OpenNeuroscience.org), companion to an unseen South America audit (v1.0). The audit is well-built and directionally sound; its flagship case (Cuba/CNEURO) was independently spot-checked and is in fact *stronger* than the audit stated. Validation caveats: it is a self-described non-exhaustive v1.0 draft, several access points are explicitly untested, and the companion South America audit has not been seen. Most of its 30+ entities are national health-statistics portals and clinical registries that **fail Test 2** for this vault (they are health-data infrastructure, not open *neuroscience* data infrastructure) and should NOT become nodes. The small number of real candidates below are triaged against the inclusion tests. Adding any of them likely warrants a Latin America / Caribbean section in [[Global South]] and possibly cross-links from the existing geographic-perspective structure.

- [ ] **CHBMP / CNEURO** (Cuban Human Brain Mapping Project / Centro de Neurociencias de Cuba) — **the strongest candidate to emerge from the audit; verify and likely create.** CHBMP is a genuinely open, published multimodal dataset (282 participants, high-density EEG + MRI + cognition; *Scientific Data* 2021, doi:10.1038/s41597-021-00829-7), coordinated by CNEURO under MINSAP. Clears the hard tests: real typed edges exist beyond mere regional presence — the qEEGt toolbox developed at CNEURO is integrated into [[CBRAIN]]-equivalent infrastructure and the MNI Neuroinformatics Ecosystem (edge to [[MNI]]), and CNEURO connects to the Global Brain Consortium and [[INCF]]. Decide node shape: a dataset node (CHBMP) vs an actor node (CNEURO) vs both. A dataset node anchored on the *Scientific Data* paper with edges to [[MNI]] and a Latin-American-population framing is the cleanest first step. This is also a high-value example for the article's geographic-representation point (a real open dataset from a middle-income country).
- [ ] **IDOR** — already tracked above as a deferred item; the audit reinforces it as the strongest South American actor and a [[BRIDGE]] partner. Resolve via the existing IDOR entry, not separately.
- [ ] **Puerto Rico Biobank (PRBB) / PRHADC** — borderline. PRBB holds genetic/health data from an admixed Caribbean population; PRHADC shares Alzheimer's data via [[NIMH Data Archive]]-adjacent NACC/NIA infrastructure. Test 3 edge candidate: NACC (not yet a vault node). Likely better recorded as plain text in a Global South Latin America section unless a NACC node is created. NIH-connected (US territory) so less of a representation-gap fill than CNEURO.
- [ ] **Long-running Caribbean clinical cohorts (Barbados National Stroke Registry; Jamaica Sickle Cell Unit cohort)** — scientifically valuable, but as clinical registries with no open deposit and no edges to vault nodes they fail Test 3 as written. Do NOT add as nodes now. Re-evaluate only if either deposits open data into a vault-connected repository ([[OpenNeuro]], [[DANDI Archive]], etc.).
- [ ] **Out of scope (do not add):** national health-statistics systems and EHR/surveillance portals (EDUS/CCSS, SIGSA, SINAVE, MINSAP Anuario, CARPHA HSDI, PAHO PLISA, etc.) and R&E network infrastructure (RedCLARA, C@ribNET). These are health-data or connectivity infrastructure, not open-neuroscience data infrastructure (Test 2). CARPHA and PAHO may be worth a single plain-text mention in the perspective as regional health-data authorities, not nodes.
- [ ] **Frameworks already partly covered:** [[UNESCO Open Science Recommendation]], [[RDA]], [[GA4GH]], [[FAIR Principles]] are existing nodes the audit flags for Global South relevance; no new nodes, but their Global South relevance could be surfaced in the perspective prose.
- [ ] **Verification debt before any creation:** confirm CHBMP's current open-access status and exact repository/DOI; confirm the CNEURO→MNI/CBRAIN integration is current; obtain and reconcile the companion South America audit so Latin America is handled as one coherent expansion rather than piecemeal.


## Completed

### 2026-06-01 to 2026-06-03 (sessions 4–7)

#### New nodes (288 total)
- **[[OpenSourceBrain]]** (OSB, node 282) — `type/tool`, `type/repository`, `domain/computational`. Collaborative model development platform. Connections: `implements: [[NeuroML]]`, `accepts: [[NWB]]`, `relatedTo: [[DANDI Archive]]`, `relatedTo: [[ModelDB]]`.
- **[[COS]]** (Center for Open Science, node 283) — `type/network`, `domain/reproducibility`. Operates [[OSF]], [[TOP Guidelines]], and [[Registered Reports]]. Connections: `relatedTo: [[TOP Guidelines]]`, `relatedTo: [[Registered Reports]]`, `relatedTo: [[GFRN]]`, `relatedTo: [[cOAlition S]]`.
- **[[ARDC]]** (Australian Research Data Commons, node 284) — `type/network`, `domain/multimodal`. Australia's national FAIR data infrastructure. Connections: `relatedTo: [[RDA]]`, `relatedTo: [[EOSC]]`, `relatedTo: [[FAIR Principles]]`.
- **[[IBRO]]** (International Brain Research Organization, node 285) — `type/network`, `domain/multimodal`. Global neuroscience coordinating body, founded 1961. Connections: `relatedTo: [[ABDN]]`, `relatedTo: [[INCF]]`, `relatedTo: [[ALBA Network]]`.
- **[[GDI]]** (European Genomic Data Infrastructure, node 286) — `type/programme`, `domain/genomics`, `domain/clinical`. €40M Horizon Europe project (2022–2026) deploying federated genomic infrastructure across 21 EU countries. Six connections to ELIXIR, 1+MG Framework, GA4GH, EGA, BBMRI-ERIC, EHDS.
- **[[1+MG Framework]]** (node 287) — `type/principles`, `domain/genomics`. Normative reference for the 1+ Million Genomes initiative. Connections: `relatedTo: [[GA4GH]]`, `relatedTo: [[EHDS]]`, `relatedTo: [[EGA]]`. `recommendedBy: [[1+MG Framework]]` added to [[Phenopackets]] and [[DCAT]].
- **[[Genome of Europe]]** (node 288) — `type/programme`, `type/biobank`, `domain/genomics`. Pan-European reference genome cohort (2024–2028). Connections: `relatedTo: [[GDI]]`, `relatedTo: [[BBMRI-ERIC]]`, `registeredIn: [[EGA]]`.

#### New perspectives
- **[[Computational]] perspective** — Standards (NeuroML, SWC), Archives (ModelDB, NeuroMorpho.Org), Simulation environments (OpenSourceBrain). Added to _Perspectives.md and Sharing your data format/repository tables.

#### Type corrections
- OHDSI: `type/consortium` → `type/working-group` (CONTRIBUTING.md explicit example); `implements:` vocabulary connections removed (belong in OMOP CDM).
- Science Europe: `type/consortium` → `type/network`.
- COAR: `type/consortium` → `type/working-group`; `domain/reproducibility` removed.
- OME: `type/consortium` → `type/working-group`.
- GA4GH: `type/consortium` → `type/working-group`.
- OBO Foundry: `type/consortium` → `type/working-group`.
- RDA: `type/programme` → `type/working-group`.
- IBL: `domain/multimodal` → `domain/electrophysiology` + `domain/behavior`.
- CONP: `type/consortium` → `type/network`.
- GFRN: `type/programme` → `type/network`.
- INCF: `type/working-group` → `type/network`.
- NeuroML: `type/fileformat` → `type/datamodel`.
- COS: `type/institute` → `type/network`.
- ELIXIR, Euro-BioImaging: `type/facility` removed (facility services delegated to national nodes).
- OpenAIRE: `type/tool` removed.
- HDR UK: `type/tool` removed.
- EMBL: moved from Governance → Actors.
- BSO (Baromètre Science Ouverte): moved from Governance → Resources.
- OMOP CDM: `operatedBy: [[OHDSI]]` → `governedBy: [[OHDSI]]`.

#### Domain tag violations fixed
- GFRN, CURE-ND, Virtual Brain Twin, IBL, DataLad, HED, PROV-O: `domain/multimodal` combined with specific domain tags removed.
- NeuroMorpho.Org: `domain/computational` added alongside `domain/bioimaging`.
- EATRIS: `domain/multimodal` removed.
- CONTRIBUTING.md: domain/ exemption documented for cross-domain governance entities (`type/authority`, `type/policy`, `type/principles`, and domain-agnostic `type/network`/`type/working-group`).

#### Predicate errors corrected
- DZNE, EPINOV, UK Biobank, ReproNim: `fundedBy:` or `extends:` corrected.
- HPO: `isPartOf: [[Phenopackets]]` removed (reverse link).
- Phenopackets: `implements: [[HL7 FHIR]]` → `relatedTo:`.
- NIMH Data Archive: `recommendedBy:` → `implements:`.
- Open Science NL: `recommendedBy:` → `relatedTo:`.
- EDF: `accepts: [[HED]]` → `relatedTo:`; `relatedTo: [[NWB]]` removed (indirect).
- openMINDS: `implements: [[BIDS]]` and `implements: [[NWB]]` → `relatedTo:`.
- ABDN: `registeredIn: [[BrainLife.io]]` → `relatedTo:`.
- MUDIS4LS: `operatedBy: [[IFB]]` → `isPartOf:`.
- ALBA Network: `recommendedBy: [[EEG101]]` → `relatedTo:`.
- bioRxiv, medRxiv: `recommendedBy:` → `endorsedBy:`.
- ANS Connections: `produces:` and `Publishes:` (non-vocabulary predicates) → `relatedTo:`.
- IRDIRC: multi-target Connections line split; `parent_org` YAML list → slash string.
- MNI: `nationalNodeOf: [[CONP]]` → `memberOf:`.
- EPINOV: `registeredIn: [[EBRAINS]]` annotation updated to reflect persistent identifier deposit.
- C-BIG: redundant `producedBy: [[TOSI]]` removed (already `isPartOf: [[TOSI]]`).

#### Reverse link violations fixed
- Paris Brain Institute: `relatedTo: [[CIC Neurosciences]]`, `relatedTo: [[iCRIN]]`, `relatedTo: [[ECRIN]]` removed; `governedBy: [[CNRS Open Science]]` and `governedBy: [[Inserm Open Science]]` removed (policy nodes, not governing bodies).

#### Individual names removed
- ReproducibiliTea, Human Brain Project (Timeline), NEMAR (three names), Figshare, YODA Project (twice).

#### Fragment bullets → complete sentences (with correct choice of prose vs bullets)
- ReproNim Key Tools, JPND Open Science Alignment, UK DRI FAIR Policy, MUDIS4LS FAIR Data, Cell Ontology Neuroscience Coverage.

#### Factual corrections
- SWC: seven-values description fixed (sample number was missing).
- SNOMED CT: `name:` field corrected from "SNOMED International Clinical Terms" to "Systematized Nomenclature of Medicine Clinical Terms".
- PPMI: 2026 rename to Parkinson's Precision Medicine Initiative verified (MJFF May 5, 2026); DOI 10.1002/ana.78242 added.

#### Style violations fixed
- Ouvrir la Science: title separator hyphen → em-dash.
- Inserm Open Science DSO Tools: six bare URLs → markdown links.
- PROV-O, DCAT, NIfTI, DICOM: empty `icon:` field removed.
- ROR: empty `parent_org:` filled.
- NFDI Neuroscience, Open Neuroscience: duplicate `last_reviewed:` removed.
- EEG101, ALBA Network: `publish: false` removed.
- AP: tags field repaired after edit artefact.

#### Overview expansions
- NWB Working Group: 2 → 4 sentences (founding, NDX registry, governance model, BRAIN Initiative mandate).
- BIDS Steering Group: 2 → 5 sentences (founding context, why independent governance was needed, BEP process, INCF relationship).
- ANR Open Science Policy: 2-sentence Overview + inverted Key Requirements bullets → 4-sentence integrated Overview.

#### `verified: true` added (~35 nodes)
Allen Institute, BICAN, HCP, UK Biobank, ADNI, ENIGMA, IBL, DZNE, UK DRI, Human Brain Project, PPMI, Cam-CAN, ABCD, NIH BRAIN Initiative, Rotterdam Study, Lifelines, Mount Sinai, MPI CBS, CONP, Ontario Brain Institute, CEA, Donders Institute, Radboud Data Repository, OBO Foundry, foundingGIDE, ATC, BrainVision, CCAM, ICD-10, ICD-O-3, ModelDB, OASIS, LONI IDA, ClinVar, NFDI (and sub-consortia), NFDI4Bioimage, NFDI4Health, EMPIAR, de.NBI, NKI-RS, Netherlands Brain Bank, F-CRIN, EHDS, EMBL, Euro-BioImaging, OpenSourceBrain, COS, ARDC, IBRO, GDI, 1+MG Framework, Genome of Europe, all 11 authority nodes.

#### CONTRIBUTING.md updates
- `publish:` field removed from template and worked example (Quartz does not require it).
- Domain tag exemption documented: `domain/` not required for cross-domain governance entities (`type/authority`, `type/policy`, `type/principles`, and domain-agnostic `type/network`/`type/working-group`). Twelve nodes that had been wrongly given `domain/multimodal` had those tags reverted under this rule.
- Bullet rule clarified: readability governs prose vs bullets; complete sentences required regardless.
- ICM-origin bias section added.
- `registeredIn` extended definition: covers repository deposits with DOI assignment.
- Test 1 in Inclusion Criteria updated to reference the domain tag exemption.

#### Audit findings resolved (10 predicate and structure issues)
- EPINOV `registeredIn: [[EBRAINS]]`: annotation updated; predicate kept (EBRAINS assigns persistent identifiers — valid under extended definition).
- IRDIRC: multi-target Connections line split into three annotated lines; `parent_org` YAML list fixed.
- EDF: `accepts: [[HED]]` → `relatedTo:`; `relatedTo: [[NWB]]` removed (indirect).
- openMINDS: `implements: [[BIDS]]` and `implements: [[NWB]]` → `relatedTo:` (describes, not implements).
- OMOP CDM: `operatedBy: [[OHDSI]]` → `governedBy: [[OHDSI]]`.
- ABDN: `registeredIn: [[BrainLife.io]]` → `relatedTo:` (network, not a dataset).
- MUDIS4LS: `operatedBy: [[IFB]]` → `isPartOf:` (funded project, not a digital resource).
- EEG101: `relatedTo: [[BIDS]]` annotation added; `relatedTo: [[ALBA Network]]` annotation corrected.
- ALBA Network: `recommendedBy: [[EEG101]]` → `relatedTo:` (EEG101 is a research network, not a policy body).

#### Style violations fixed (5 nodes)
- Inserm Open Science DSO Tools: six bare URLs → markdown links.
- Ouvrir la Science: title separator hyphen → em-dash.
- NWB Working Group: Overview expanded 2 → 4 sentences.
- BIDS Steering Group: Overview expanded 2 → 5 sentences.
- ANR Open Science Policy: inverted structure fixed; Key Requirements bullets absorbed into Overview.

#### Content errors fixed (2 nodes)
- SNOMED CT: `name:` field corrected to Systematized Nomenclature of Medicine Clinical Terms.
- Paris Brain Institute: first `governedBy` line annotated with all four co-governing bodies; CNRS and Inserm absence explained.

#### Deferred items resolved as plain text (closed)
- Sorbonne University: Sorbonne Declaration on Research Data Rights added to France perspective.
- EC AI Office / AI in Science: added as plain text in EC Open Science Policy node.

#### Infrastructure
- `.gitlab/merge_request_templates/New node.md` and `Node edit.md` created.
- `.gitlab/issue_templates/Node request.md` and `Error report.md` created.
- `content/_templates/node-template.md` fully updated to match current CONTRIBUTING.md.
- `DATAVIEW.md`: Type mismatch in Governance query added.
- Node count: **288**.

### 2026-06-01 (session 3)

- **[[Computational]] perspective created.** See session 4–7 entry above for full detail.
- **[[OpenSourceBrain]] node created.** See session 4–7 entry above.
- **[[Registered Reports]] node created.** `type/principles`, `domain/reproducibility`. Connections: `operatedBy: [[COS]]`, `relatedTo: [[cOAlition S]]`, `relatedTo: [[GFRN]]`, `relatedTo: [[TOP Guidelines]]`.
- **Perspective deep audit complete.** All 21 perspectives audited for style, validity, and usability.
- **Sharing your data restructured.** Format and repository tables covering all modalities.
- **`registeredIn` predicate extended.** Covers repository deposits where DOI assignment constitutes de facto registration. Documented in CONTRIBUTING.md.
- **Node count: 281.**

### 2026-05-31 (session 2)

- **Audit Categories 3 and 4 complete.** [[ModelDB]] created; Research software section added to Reproducibility; Connectomics deferred. `domain/multimodal` removed from 32 Governance nodes.
- **Four perspective renames.** Genomics and Single-Cell → Genomics; Microscopy and Bioimaging → Bioimaging; Health Data and Interoperability → Health; Reproducibility and Provenance → Reproducibility.
- **Full perspective harmonisation pass.** 21 perspectives audited and revised.
- **[[TOP Guidelines]] node created.** `type/principles`, `domain/reproducibility`.
- **Node count: 280.**

### 2026-05-31 (session 1)

- **Audit 2026-05-29 Categories 2 complete.** Sharing your data perspective created; mandate summary tables added; Study Registration restructured.
- **`type/authority` added to vocabulary.** 9 authority nodes created (EDPB, ICO, EMA, BfDI, FDPIC, IMY, OPC, AP, ORAD updated).
- **DMP tool nodes created.** [[DMPTool]], [[DMP Online]], [[Data Stewardship Wizard]].
- **[[Madbot]] and [[FAIR-Checker]] nodes created.**

### 2026-05-29

- **Audit 2026-05-29 Category 1 complete.** index.md restructured, Vocabulary.md created.
- **Germany gap audit.** NFDI, DFG Open Science, de.NBI, NFDI4Health, NFDI4Bioimage, MPI CBS nodes created.
- **[[ECoC]] node created.** ALLEA European Code of Conduct for Research Integrity.

### 2026-05-23

- **New nodes.** SPARC SDS, CoreTrustSeal, INM Jülich created or corrected.
- **Verification pass.** G-Node, Public-nEUro, arXiv, ORAD, IRDiRC, BNDMR, NeuroMorpho.Org, others.

### 2026-05-21

- **New nodes.** EPINOV, Virtual Brain Twin, ANC, BIII, NFDI Neuroscience, Science Europe, re3data, Open Neuroscience, COAR, OpenDOAR.
- **RRID additions.** 18 nodes verified.

### 2026-05-20

- **New nodes.** bio.tools, Center for Open Neuroscience, EMBER Archive.
- **OBO Foundry predicate annotation.** `isPartOf:` → `endorsedBy:` across 9 nodes.

### 2026-05-17

- **Taxonomy overhaul.** 16-type system; `type/initiative` → `type/programme`; `type/terminology` → `type/ontology`. CONTRIBUTING.md rewritten.
- **Predicate vocabulary Phase 6/7.** ~70 files fixed.

### 2026-05-16 and earlier

- **Perspectives.** `_Perspectives.md` rewritten; hero graph overlay; Quartz CSS extensions.
- **FAIR registration.** Zenodo DOI, Software Heritage, bio.tools.
- **New nodes.** ALBA Network, EEG101, The Turing Way, G-Node, Global South perspective, GDPR, F-CRIN, Open Brain Consent, LONI IDA, NIMH Data Archive, MNI, Neurostars, DORA, CoARA, Orphanet, BNDMR, FAIRsharing, Germany/UK/Netherlands perspectives.
