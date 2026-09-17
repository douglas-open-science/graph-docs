# Contributing to the Open Neuroscience Graph

The graph is built as an Obsidian vault, published on the web, and openly available in its Git repository. The vault is intentionally open and decentralised. Any institute, lab, or individual is welcome to use it, adapt it, or contribute to it. Contributions, corrections, and suggestions are welcome via an issue or pull request in the repository, or by email. The sections below define how to create, edit, and verify nodes so the graph stays accurate, useful, and maintainable by both humans and automated queries.

---
## Contents
- [Inclusion Criteria](#inclusion-criteria)
- [Type System](#type-system)
- [Directory Assignment](#directory-assignment)
- [Naming Conventions](#naming-conventions)
- [Node Template](#node-template)
- [Frontmatter Field Reference](#frontmatter-field-reference)
- [Accuracy and Verification](#accuracy-and-verification)
- [Link Discipline](#link-discipline)
  - [Vocabulary design and interoperability](#vocabulary-design-and-interoperability)
- [Diagrams, Captions, and Transclusion](#diagrams-captions-and-transclusion)
- [Pre-Edit Gate](#pre-edit-gate)
- [Publishing Checklist](#publishing-checklist)
- [Worked Example](#worked-example)

---

## Inclusion Criteria
Before creating a node, verify that the entity clears the tests below. The vault maps the open neuroscience ecosystem: the standards, resources, governance bodies, and research actors that shape how neuroscience data is produced, shared, reused, and governed. An entity that does not contribute to that ecosystem does not belong here, regardless of how prominent it is in the field. Entities that are rejected are recorded in [LEDGER.md](LEDGER.md), with the test each failed and the condition that would reopen it. Consult it before re-proposing an entity, and add to it when a candidate is rejected.

### Test 1: domain scope
The entity must plausibly carry at least one `domain/` tag from the controlled vocabulary, or be a cross-domain governance entity exempt from the domain tag requirement (see [Tags: controlled vocabulary](#tags-controlled-vocabulary)).

The domain tags define what "neuroscience" means for this vault:

| Tag | Covers |
|---|---|
| `neuroimaging` | MRI, PET, fMRI, and related brain imaging |
| `electrophysiology` | EEG, MEG, iEEG, LFP, spike recordings |
| `bioimaging` | Microscopy and cellular imaging |
| `behavior` | Behavioural and cognitive data |
| `genomics` | Genomics and single-cell data in brain research |
| `biosamples` | Physical biological material: brain tissue, biospecimens, CSF, cell lines |
| `clinical` | Clinical research trials and infrastructure |
| `health` | Health data systems relevant to neuroscience |
| `computational` | Computational models, simulations, model-description languages, and morphology reconstruction formats |
| `reproducibility` | Open science, provenance, and rigour infrastructure |

The domain tags reflect neuroscience data modalities. Tag a node with every modality its data or work falls within. A node carries no `domain/` tag when the node doesn't act in any specific domain, such as nodes on general-science infrastructure, domain-agnostic governance, policy, and principles (see [Tags: controlled vocabulary](#tags-controlled-vocabulary)).

### Test 2: type-appropriate function
The function bar differs by node type. Use the primary `type/` tag the entity would carry to find the relevant bar:

| Type | Bar for inclusion |
|---|---|
| `fileformat` · `ontology` · `datamodel` · `protocol` | Actively used in neuroscience data workflows: deposited to, exchanged with, or annotated by platforms or pipelines already in the vault |
| `repository` · `tool` | Holds, processes, or provides access to neuroscience data in at least one vault domain; or provides shared tooling that vault-domain nodes directly depend on |
| `facility` | Provides direct physical or compute services to neuroscience researchers; operates in at least one vault domain; is not merely a member of a coordinating network already in the vault |
| `policy` · `principles` · `network` · `working-group` · `authority` | Primary or substantial activity is governing, standardising, coordinating, or enforcing open infrastructure in at least one vault domain, not merely participating in or endorsing something that does |
| `institute` · `biobank` | Operates specific open data infrastructure (repositories, core facilities, open datasets) in a vault domain, not solely conducting research or holding network membership |
| `consortium` · `programme` | Primary or substantial activity is conducting, funding, or coordinating research that produces open data or standards in at least one vault domain |
| `perspective` | Not a discrete entity. Created when there is already enough vault content in a region or thematic area to warrant a navigational entry point. Requires at least two or three existing vault nodes in scope before creating. |

### Test 3: edge generation
A proposed node must generate at least one new, direct, labelable edge to an existing vault node: a relationship expressible in the Connections section using the controlled vocabulary. If the Connections section would be empty, the entity does not yet belong as a standalone node. Record the relationship as plain text in the node it connects to instead.

**Exception:** a newly launched initiative may have a sparse Connections section if direct relationships to existing nodes are clearly forthcoming. Explain the anticipated connections in a comment.

### Test 4: participation is not sufficient
Participation in a vault-relevant activity — leading a working group, endorsing a standard, being a consortium member — does not by itself justify a node. The entity must independently pass tests 1, 2, and 3 above. If the only reason to add an entity is "it participates in X", record that participation as plain text in the X node instead.

### Test 5: the precedent test
Before adding an entity, ask: does this commit the vault to adding a large class of similar entities? If adding X logically requires adding Y and Z of the same kind, either X does not belong here, or Y and Z do too and the policy should say so explicitly.

Example: adding a university because it leads a COST Action working group commits the vault to adding every university that leads any COST Action working group. If that class is not within scope, decline the precedent.

### Test 6: the removal test
If the entity were removed from the vault, would any existing node have a dangling wikilink? If yes, the node is generating value. If no, the entity can be represented as plain text elsewhere, and a standalone node may not be warranted.

### Members of a federation
Federations, coordinating networks, and infrastructure consortia recur throughout the vault ([[ELIXIR]], [[BBMRI-ERIC]], [[EATRIS]], [[ECRIN]], [[Euro-BioImaging]], [[GFRN]], [[NFDI]], and others), and each has members. Membership in a federation already in the vault is never by itself a qualification (this is Test 4 applied to the federated case). Whether a member earns its own node depends on what kind of member it is:

- **Geographic branches of an infrastructure** (ELIXIR-DE, BBMRI-ERIC.fr, a Euro-BioImaging national node) are sub-units whose identity is "the national arm of the federation". They have no existence independent of the parent and fold into the parent's prose, named there but not given a node. The one exception is a branch that is **neuroscience-specific** where the parent is general: [[NeurATRIS]] (the neuroscience node of the translational-medicine ERIC [[EATRIS]]) and [[IFB]] (the French [[ELIXIR]] node, admitted as a national facility on its own merits) clear the gate because they carry domain-specific function and edges a generic national branch does not. A branch that is just "member number N" does not, and admitting one on membership grounds alone commits the vault to all of them (Test 5). This is why the BBMRI national biobank nodes and the 20-plus other ELIXIR nodes are prose, not nodes.
- **Independently-constituted organisations that affiliate with a coordinating network** are peers, not branches. A national reproducibility network ([[Rede Brasileira de Reprodutibilidade]], [[Réseau Français de la Recherche Reproductible]]) was founded with its own governance, funding, and identity and *chose* to join the [[GFRN]]; it would exist if the federation did not. These can earn nodes, but still only by clearing the gate independently: the test is a distinguishing edge beyond the bare `memberOf` link, and that edge differs per member and must be verified, not assumed by symmetry (the BrRN carries `memberOf: [[CoARA]]`; the FrRR is not a CoARA member and instead carries `relatedTo: [[Ouvrir la Science]]`).
- **Thematic sub-units** (an [[NFDI]] consortium, a [[GA4GH]] Work Stream, an [[INCF]] working group) are admitted by **domain relevance, not completeness**. The vault takes the neuroscience-domain ones ([[NFDI Neuroscience]], [[NFDI4Health]], [[NFDI4Bioimage]] from NFDI's ~30 consortia) and leaves the rest, exactly as it would for any standalone entity. Taking one does not commit the vault to its siblings, because the domain filter, not the membership, is doing the selection.

The distinction that matters is **branch versus peer versus theme**: a branch folds into its parent unless neuroscience-specific, a peer can stand alone if it clears the gate with a distinguishing edge, and a thematic unit is judged on domain like anything else. In all three cases the federation membership itself is recorded as a single `memberOf` or `isPartOf` edge or as prose, never as the reason for the node.

### Datasets vs nodes
Individual datasets do not get their own nodes. Like software tools, datasets are a large and ever-growing class, and admitting them individually would inflate the vault without bound and duplicate the dedicated registries that already index them (OpenNeuro, DANDI Archive, and similar). A single dataset, data release, or deposit is recorded as plain text, typically in a "Notable datasets" section of the relevant perspective or in the prose of the infrastructure node that produces or hosts it. BraTS-Africa, for example, is described in the [[AfNiA]] node as that initiative's first release rather than as a standalone node.

The boundary is between a *dataset* and an *entity with its own identity*. A named programme, cohort study, consortium, biobank, or data-archive initiative that has its own governance, staff, funding, and ongoing activity can be a node, because it is an actor in the ecosystem rather than a static collection of files. The existing cohort and programme nodes ([[Cam-CAN]], [[ADNI]], [[UK Biobank]], [[IBL]], [[NKI-RS]]) qualify on this basis: each is an ongoing study or programme, not a single deposit. The test is the same one applied to OASIS in the type/biobank section above: a population collection with no independent institutional presence belongs in another node's prose, while one with its own governance and access processes can stand alone. When in doubt, treat the data itself as plain text and reserve the node for the body that produces it.

### National research funders
National research funders (NWO, ANR, DFG, UKRI, NIH as a funding body, and similar) do not get their own nodes solely because a vault entity they fund names them. A national funder supports all of a country's research, of which neuroscience is a small fraction, so it fails the domain-scope and type-function tests in the same way a generic upstream entity does: it is too broad and too far removed to carry a distinguishing open-neuroscience relationship. Adding one because a single funded body points at it also fails the precedent test (Test 5), since it commits the vault to every national funder behind every funded node.

Record the funding relationship as plain text in the funded node's prose ("set up by NWO and the Dutch academic community") rather than as a `[[wikilink]]` or a `fundedBy:` edge. The `fundedBy` predicate is reserved for cases where the funding *programme or body* itself passes the inclusion tests on its own merits and has a direct, distinguishing role in open-neuroscience infrastructure (for example a specific funded programme that produces open data or standards), not for naming the national funding agency behind an entity.

### Analysis and processing software
Analysis and processing software (neuroimaging pipelines and viewers such as FSL, FreeSurfer, ANTs, SPM, fMRIPrep, MRtrix3, MNE-Python, and EEGLAB; genetics tools such as PLINK and the GWAS-tool family; and format converters such as dcm2niix, dcm2bids, and HeuDiConv) does not get nodes, and is not recorded as prose either. A tool earns a node only when it is open-science *infrastructure with its own identity and selective edges*, the [[DataLad]] / [[OpenSourceBrain]] class, not when it is software a researcher runs in a pipeline. Analysis tools fail this on two recurring grounds. Their natural edges are near-universal and carry no signal: every genetics tool accepts [[VCF]], every converter outputs [[BIDS]], so the consistency test rejects those edges the same way it rejects a wikilinked RRID. And admitting any one commits the vault to the whole populated class (Test 5), since there is no principled line that includes FSL but excludes the dozens of comparable pipelines. PLINK is not an exception despite looking edge-rich, because its VCF and dbSNP edges are exactly the near-universal kind. The relief valve is that these tools are already indexed by [[bio.tools]] and the BIDS software list, which are themselves nodes, so the graph routes a reader to the tool inventory without absorbing it. Prose mentions are also declined, because an unversioned, unverified, unsurfaced tool name in body text carries the same maintenance liability as a node without the benefit of an edge. Reopen only if the vault deliberately decides to map analysis software as a category, which would bring the class in together under an explicit sub-policy.

### High-performance-compute providers
High-performance-compute and national research-IT providers (FENIX, SURF, GENCI, HLRS, CSC, CINECA, LUMI, and the equivalent national centres elsewhere) do not get nodes. They supply general compute capacity to all of science, of which neuroscience is a fraction, so they are upstream infrastructure in the same sense a national funder is upstream funding: too broad and too far removed to carry a distinguishing open-neuroscience relationship, and their natural edges are near-universal rather than selective. Admitting any one also commits the vault to the whole class (Test 5), since there is no principled line that includes one national compute centre but excludes the rest. A researcher's use of a given cluster is recorded, where it matters at all, as plain text in the using node's prose, not as a node or an edge. This decision was taken deliberately as a category rather than case by case; reopen only if the vault changes scope to map compute infrastructure as a class, under an explicit sub-policy.

### Domain-agnostic entities
An entity that carries no `domain/` tag because it is entirely domain-agnostic requires additional justification: it must be a resource or standard that vault-domain nodes demonstrably depend on. Zenodo qualifies because vault-domain platforms recommend it for deposit. Dublin Core qualifies because vault repositories use it as a base metadata layer. A general university with an open access policy does not qualify, because that policy does not make any vault-domain node depend on it.

The distinction is between **compliance** (adopting the field-wide norm) and **infrastructure** (building or governing something vault-domain nodes depend on).

---

## Type System
Every content node carries at least one `type/` tag from the controlled vocabulary below. Types are organised by directory. A node may carry at most two `type/` tags: a **primary type** that determines its directory placement and graph colour, and an optional **secondary type** that captures a genuine dual function. Only add a secondary type when the node substantively operates in both roles, not as context or association.

### Actors

**`type/institute`** — A research-performing organisation with staff, governance, and institutional identity. Includes universities (in their neuroscience research capacity), dedicated neuroscience institutes, hospital groups as research actors, and national research organisations. The defining characteristic is that the organisation itself conducts research.
*Examples: Allen Institute for Brain Science, Paris Brain Institute, MNI, Donders Institute, DZNE, CEA.*

**`type/consortium`** — A multi-institution research collaboration whose primary output is research data, findings, or knowledge produced jointly. The consortium itself does the research; member institutions are contributors rather than merely co-governed bodies.
*Examples: IBL, ENIGMA Consortium, ADNI, BICAN, IBRO.*

**`type/programme`** — A time-limited or goal-oriented funded activity that organises research or infrastructure development around a defined objective. Typically has a funding period, deliverables, and a sunset date or renewal cycle.
*Examples: NIH BRAIN Initiative, Brain/MINDS, Human Brain Project, JPND, CURE-ND.*

**`type/biobank`** — A biological or clinical population collection that provides researchers with access to biological samples, associated clinical data, or both. The defining characteristic is large-scale collection from human participants for research reuse.
*Examples: UK Biobank, Rotterdam Study, PPMI, ADNI.*

Directory placement depends on institutional identity. A biobank with its own governance, staff, ethics committee, and access processes belongs in **Actors** as a primary `type/biobank` node. A dataset series or platform that constitutes a population collection but has no independent institutional presence belongs in **Resources** with `type/repository` as the primary type and `type/biobank` as the secondary type. OASIS is the canonical example of the latter: it is a named series of datasets produced by a university lab and distributed via XNAT Central, with no own governance, staff, or access committee.

**`type/facility`** — A physical or compute service provider with institutional identity, from a single-institution core technology platform to a national network of facilities. Researchers access it directly to obtain imaging time, sequencing services, computational resources, or other technical capabilities. Distinguished from a digital tool (Resources) by having staff, equipment, and physical or organisational presence.
*Examples: CENIR, iGENSEQ, France BioImaging, IFB, France Life Imaging, France Génomique, NeurATRIS, Huma-Num, ARDC.*

### Standards

**`type/fileformat`** — A specification defining how data is **encoded** at the file level: the byte structure, text syntax, or binary layout of a file on disk. The primary question is: does this define what the bits in a file look like?
*Examples: FASTQ, VCF, NIfTI, EDF, DICOM, SAM-BAM-CRAM, OME-TIFF, BrainVision, CIFTI, SWC.*

**`type/ontology`** — A controlled vocabulary, coding system, or formal taxonomy used to **annotate** entities: to describe what something is, what it does, or what anatomical structure it belongs to. Ontology terms are assigned to data or entities; they describe rather than structure.
*Examples: HPO, UBERON, SNOMED CT, ICD-10, Cell Ontology, GO, MONDO, ORDO, MeSH, ChEBI, LOINC, RxNorm, HED, Cognitive Atlas.*

**`type/datamodel`** — A specification defining how data is **organised or related**: the logical structure of a dataset, database, or collection, independent of file encoding. The primary question is: does this define the schema, folder structure, or relational model that data conforms to? "Schema" is used in the vault as a synonym for data model in this structural sense (a database schema, a JSON schema), distinct from its looser use elsewhere to mean a whole metadata profile or an RDF vocabulary.

The distinction from `type/fileformat` is functional, not technical: BIDS defines how neuroimaging files are named and organised into folder structures, making it a datamodel. NIfTI defines the binary encoding of an imaging volume, making it a fileformat. BIDS and NWB are commonly called "formats" but are datamodels because they specify organisational structure, not file encoding. AnnData (h5ad) is similarly a data model for single-cell expression data implemented as HDF5.
*Examples: BIDS, NWB, AnnData, OMOP CDM, DCAT, Dublin Core, NIDM, openMINDS, openEHR, REMBI, Phenopackets, VRS, HL7 FHIR, CDISC.*

**`type/protocol`** — A formal procedure standard for research conduct, data collection, or reporting. Specifies how something should be done rather than how data should be encoded or structured.
*Examples: Open Brain Consent.*

### Resources

**`type/repository`** — A digital archive where research outputs are deposited by contributors and retrieved by users. The defining characteristic is data deposit: researchers submit files or datasets to a persistent, citable store.
*Examples: OpenNeuro, EGA, DANDI Archive, Zenodo, NCBI GEO, EBRAINS data layer, BioImage Archive, EVA, ENA, dbGaP.*

**`type/tool`** — A software system, analysis environment, digital service, or web application that researchers use to manage, process, discover, or access data, but that does not primarily function as a data archive. Includes data management systems, clinical data capture platforms, computational platforms, discovery portals, and registration systems.
*Examples: LORIS, REDCap, DataLad, OMERO, OSF, ClinicalTrials.gov, Health Data Hub, re3data, FAIRsharing, Brain-CODE, OPIDoR, XNAT.*

### Governance

**`type/policy`** — A legal instrument, institutional mandate, or funder requirement with enforcement or compliance conditions. Researchers or institutions are obligated to comply; non-compliance has defined consequences.
*Examples: GDPR, EHDS, cOAlition S, ANR Open Science Policy, NIH Open Science Policy, Code de la Santé Publique.*

**`type/principles`** — A voluntary normative framework, declaration, or set of principles that informs policy without itself carrying enforcement. These are documents or frameworks that governance bodies and policies cite and build upon.
*Examples: FAIR Principles, DORA, CoARA, UNESCO Open Science Recommendation.*

**`type/network`** — A coordinating or federating body whose primary output is coordination infrastructure: it connects institutions, services, or national nodes into a coherent network, sets access frameworks, or operates shared services on behalf of its members. Distinguished from a consortium (which produces research) and a working group (which produces specifications).
*Examples: EOSC, INBS, ELIXIR, BBMRI-ERIC, ECRIN, EATRIS, F-CRIN, IBiSA, Science Europe, GFRN, HDR UK, OpenAIRE, CONP.*

**`type/working-group`** — A community governance or standards development body whose primary output is specifications, norms, or governance frameworks. It convenes experts to develop, endorse, or maintain formal standards or community practices.
*Examples: BIDS Steering Group, NWB Working Group, GA4GH, OBO Foundry, INCF, OHDSI, RDA, COAR, OME, QUAREP-LiMi, RTmfm, IHE.*

**`type/authority`** — An independent governmental or supranational regulatory body with legal mandate to issue binding decisions, authorisations, or enforcement actions. Distinguished from `type/policy` (the legal instrument the body enforces) and `type/network` (a coordinating body without regulatory power). Includes national data protection authorities, medicines regulators, and supranational supervisory bodies.
*Examples: CNIL, EDPB.*

### Structural

**`type/perspective`** — Not a discrete entity. A navigational lens on the graph representing a geographic region or thematic domain. Used to make the scope and coverage of the vault explicit and filterable. See inclusion criteria Test 2 for conditions on creating a perspective node.

**`type/MOC`** — Not a discrete entity. A navigational index or directory listing file (Map of Content). Used on `_Actors.md`, `_Standards.md`, `_Resources.md`, `_Governance.md`, `_Perspectives.md`, `Glossary.md`, and `index.md`. Never applied to content nodes.

### Double-typing rule
A node may carry a primary and a secondary `type/` tag when it genuinely operates in two distinct roles. The primary tag determines directory placement and graph colour. The secondary tag enables filtering for both roles.

Apply the secondary tag only when:
- The secondary function is substantive and independently verifiable (not merely contextual)
- The secondary type would pass Test 2 independently
- A researcher using the node in its secondary capacity would benefit from finding it via that tag

| Node | Primary | Secondary | Rationale |
|---|---|---|---|
| ELIXIR | `type/network` | `type/facility` | Coordinates national nodes as primary role and also operates EGA, EVA, ENA, IDR directly |
| NWB | `type/datamodel` | `type/fileformat` | Defines organisational structure for neurophysiology as primary role, serialised as HDF5 |
| OHDSI | `type/working-group` | `type/datamodel` | Stewards OMOP CDM governance as primary role and maintains the data model specification |
| EBRAINS | `type/repository` | `type/tool` | Data archive with deposit and DOI as primary role, also providing atlas viewer and HPC |
| IFB | `type/facility` | `type/network` | Provides national compute and FAIR services as primary role and federates 20+ bioinformatics platforms |
| OASIS | `type/repository` | `type/biobank` | Dataset series with no independent institutional identity; distributed via XNAT Central with no own governance or staff; the population-collection nature is real but secondary to its function as a data archive |
| C-BIG | `type/repository` | `type/biobank` | Data platform operated by The Neuro as primary role; also banks biospecimens and clinical data from neurological patients |

Do not add a secondary type to express that a node is "associated with" or "operates in the context of" a second type. Association is not dual function.

---

## Directory Assignment
When creating a new node, place it in the directory that best matches its primary nature:

| Directory | Primary nature | Examples |
|---|---|---|
| **Actors** | Entities with institutional identity: staff, governance, budget, physical or organisational presence. Includes research-performing organisations, research collaborations, funded programmes, biobanks, and facilities. | Research institutes, cohort consortia, biobanks, funded programmes, core facility networks |
| **Standards** | Formal specifications: file format encodings, controlled vocabularies, data models, and research protocols. The specification itself, not the organisation that produced it. | BIDS, NWB, SNOMED CT, OMOP CDM, VCF, HPO |
| **Resources** | Digital systems: data repositories, software tools, and analysis environments. No institutional identity. The node represents the system, not the organisation operating it. | OpenNeuro, EGA, REDCap, LORIS, DataLad |
| **Governance** | Entities whose primary activity is governing, coordinating, or setting norms: policy and legal instruments, coordinating networks, community standards bodies, and working groups. | GDPR, EOSC, BIDS Steering Group, FAIR Principles, cOAlition S |
| **Perspectives** | Navigational lenses on the graph. Geographic or thematic overviews that are not discrete entities. | France, Europe, Neuroimaging Data, Reproducibility and Provenance |

### Key boundary rules

**Actors vs Resources:** A facility with staff, governance, and institutional identity belongs in Actors even if its primary function is service provision (CENIR, iGENSEQ, France BioImaging). A digital system or data archive belongs in Resources even if it is operated by an institution (OpenNeuro, Health Data Hub Datalab, LORIS). The test: does the vault node represent an organisation or a system?

**Actors vs Governance:** Actors conduct or fund research; governance entities set rules or coordinate research. ENIGMA produces neuroimaging meta-analyses and belongs in Actors. EOSC federates European research infrastructure and belongs in Governance. A coordinating network whose primary output is coordination infrastructure rather than research findings belongs in Governance.

**Standards vs Resources:** Standards define what data is or how it should be described; resources are where data lives or how it is managed. BIDS defines how neuroimaging datasets are organised and belongs in Standards. OpenNeuro holds and provides access to those datasets and belongs in Resources.

**Borderline cases:** When an entity has a clear primary role and a secondary one, use the primary role to assign the directory. Capture the secondary role via a secondary `type/` tag (see [Type System](#type-system)). ELIXIR's primary role is coordinating European bioinformatics infrastructure, placing it in Governance as type/network. Its operation of EGA and ENA databases is the secondary role, captured as type/facility.

---

## Naming Conventions
Node titles follow one of two patterns:

- **Abbreviation-primary** is used for entities known by their abbreviation in practice. Title format: `# ABBREVIATION — Full Name`
- **Name-primary** is used for entities known by their full name in practice. Title format: `# Full Name` or `# Full Name (ABBREV)`

**The test:** what would a domain expert say in conversation?

---

## Node Template
Every node follows this skeleton. Copy it when creating a new file. Comments in `<!-- -->` are instructions; remove them before publishing.

```markdown
---
name: ""
aliases: []
website: ""
status: active          # active | legacy | proposed
founded:                # year as integer, e.g. 2014
parent_org: ""          # plain text only — no [[wikilinks]] in YAML
                        # for multiple orgs, use slash-separated string:
                        #   parent_org: CNRS / Inserm / AP-HP
tags:
  - type/               # required — primary type; see controlled vocabulary
  - type/               # optional — secondary type only if dual function is genuine
  - domain/             # required — see controlled vocabulary
verified: false
last_reviewed:          # ISO date YYYY-MM-DD; set alongside verified: true
---

# ABBREVIATION — Full Name
<!-- or: # Full Name (ABBREV) — see Naming Conventions -->

## Overview
<!-- Single prose paragraph, 3–6 sentences.
     Cover: what the entity is, who runs it, founding context,
     core purpose, and why it matters for open neuroscience.
     State the open-neuroscience relevance explicitly and early (first
     two sentences), not buried at the end or left implicit. The reader
     should know why this entity is in scope before the detail arrives.
     Do this WITHOUT meta-language about the vault itself: describe the
     entity's role in the open neuroscience ecosystem, never its status
     within this collection. The test: would a relevance clause still be
     true and worth saying if this collection did not exist? If it only
     makes sense relative to the map, cut it. This bans not just "this
     node" / "this vault" / "included because" / "tracked as" but any
     phrasing about the map's coverage, gaps, or structure ("anchors
     coverage of X", "the first/only node for X", "fills a gap").
     No bullet points. No blank lines splitting the paragraph. -->

## [Optional descriptive section]
<!-- e.g. "## Scope", "## Services", "## Infrastructure"
     Only add a section that does a job the Overview cannot: enumerate a set,
     disambiguate a boundary, or record something a reader acts on. Do not add
     sections that narrate history or sub-structure. See "Body sections beyond
     the Overview" below.
     Write as continuous prose, or use bullet lists where items are parallel
     and independently meaningful (e.g. a list of outputs, tools, or policy
     requirements). All bullet items must be complete sentences. Do not use
     the **Term** — explanation or Term: explanation fragment pattern. -->

## Connections
<!-- Each line uses a predicate from the controlled vocabulary followed by a [[wikilink]].
     Predicates are camelCase for multi-word, lowercase for single-word.
     Remove any line where no predicate from the vocabulary accurately fits.
     If the node has no outgoing edges at all, omit this whole section
     (heading included) — see "Edge-free nodes" in Link Discipline. -->
- governedBy: [[Governing Body]]
- isPartOf: [[Parent Network or Consortium]]

## Resources
- https://primary-website.org
<!-- Add DOIs or documentation portals where available. -->
```

### Body sections beyond the Overview
The Overview is a short orientation, not the whole node. Nodes may carry additional H2 sections, and for many entities they improve readability: a heading and a list are clearer than a dense paragraph. But additional sections are where the vault drifts from a reference into an encyclopedia, so each one must earn its place by doing a job the Overview structurally cannot. A section is justified when it does one of the following:

- **It enumerates a set.** The Overview is prose and cannot cleanly hold a list of parallel items: the modalities a standard covers, the tools a body ships, the requirements a policy imposes. When the entity genuinely has such a set, a section holding it does work prose cannot, and a list is more readable than a sentence. (BIDS *Scope*, the OHDSI tool table.)
- **It disambiguates a boundary the reader would otherwise get wrong.** Some sections exist because without them the reader misplaces the entity: how a data model relates to the terminologies that fill it, why NWB is a datamodel and not a fileformat, what a profiling body does versus the standards it profiles. These prevent error rather than add colour.
- **It records something operationally load-bearing.** A reader acts on this: the access model for a biobank, the deposit route for a repository, the specific obligations a policy imposes. It is the difference between describing the entity and equipping someone to deal with it.

A section fails, and the node is drifting, when it **narrates rather than serves**: an institutional history, a list of sub-programmes, the evolution of an organisation. The test is not length and not topic but whether a present reader needs the section to understand or use the entity. History is admissible only when it pays its way in present-tense usefulness. A version change that alters what a reader must do today (the standard moved, the previous form is no longer compliant) is operative information and belongs; a chronicle of how the entity reached its current form is narration and does not. When in doubt, ask: would this section still be worth reading by someone who only wants to understand what the entity is and what to do about it? If it answers that, keep it. If it only completes the record, cut it.

---

## Frontmatter Field Reference

### Fields

| Field | Required | Values / Notes |
|---|---|---|
| `name` | ✅ required | Full official name |
| `aliases` | recommended | Acronym, alternate names; used by Obsidian for link resolution |
| `description` | optional | Plain text, ~150 characters. Populates the `<meta name="description">` tag and social sharing previews. If omitted, Quartz auto-generates a description from the first paragraph of content. |
| `website` | ✅ required | Primary URL |
| `status` | recommended | `active` / `legacy` / `proposed` |
| `founded` | recommended | Year as integer (e.g. `2014`) |
| `parent_org` | optional | Plain text only, no `[[wikilinks]]` in YAML. For multiple organisations, use a slash-separated string: `CNRS / Inserm / AP-HP`. |
| `tags` | ✅ required | Classification via prefixed tags. See controlled vocabulary below. Add `icm/uses` or `icm/participates` only if confirmed. |
| `verified` | optional | Set to `true` only after an active fact-check pass against primary sources. Remove or set `false` after any substantive factual edit until re-verified. |
| `last_reviewed` | optional | ISO date (`YYYY-MM-DD`). Set alongside `verified: true`. Enables Dataview queries to surface nodes not reviewed within the past year. |

### Tags: controlled vocabulary

Every content node carries a `type/` tag. A `domain/` tag is required for all **data-facing entities** — repositories, tools, standards, research actors, and governance bodies that operate or produce data in specific research domains. It is **not required** for **cross-domain governance entities** whose primary function is regulatory, normative, or cross-domain coordination: specifically `type/authority`, `type/policy`, `type/principles`, and `type/network` or `type/working-group` nodes that are entirely domain-agnostic (e.g. EOSC, RDA, INCF, ESFRI, GDPR, FAIR Principles). These entities govern or coordinate across all domains without themselves handling domain-specific data or infrastructure.

**`type/` — entity type (see [Type System](#type-system) for full definitions)**

| Directory | Types |
|---|---|
| Actors | `type/institute` · `type/consortium` · `type/programme` · `type/biobank` · `type/facility` |
| Standards | `type/fileformat` · `type/ontology` · `type/datamodel` · `type/protocol` |
| Resources | `type/repository` · `type/tool` |
| Governance | `type/policy` · `type/principles` · `type/network` · `type/working-group` · `type/authority` |
| Structural | `type/perspective` · `type/MOC` |

A node may carry a primary and a secondary `type/` tag. The primary tag determines directory and graph colour. See the [double-typing rule](#double-typing-rule) for conditions.

**`domain/` — research domain**

| Tag | Covers |
|---|---|
| `neuroimaging` | MRI, PET, fMRI, and related brain imaging |
| `electrophysiology` | EEG, MEG, iEEG, LFP, spike recordings |
| `bioimaging` | Microscopy and cellular imaging |
| `behavior` | Behavioural and cognitive data |
| `genomics` | Genomics and single-cell data in brain research |
| `biosamples` | Physical biological material: brain tissue, biospecimens, CSF, cell lines |
| `clinical` | Clinical research trials and infrastructure |
| `health` | Health data systems relevant to neuroscience |
| `computational` | Computational models, simulations, model-description languages, and morphology reconstruction formats |
| `reproducibility` | Open science, provenance, and rigour infrastructure |

**Rule for `domain/health` vs `domain/clinical`:** use `health` for administrative, EHR, and public health data systems; use `clinical` for clinical research trials and research infrastructure.

**Tag with every applicable modality, or none.** The `domain/` vocabulary names the data modalities of neuroscience. Tag a node with each modality its data or work falls within, up to the full list if it genuinely spans the field. Adding every applicable tag carries no penalty and makes the node findable in each corresponding perspective. A node carries no `domain/` tag when none of the listed modalities applies, which is the correct state for general-science infrastructure (Zenodo, ORCID, DataCite, ROR) and for domain-agnostic governance, policy, and principles nodes. Absence of a domain tag is meaningful: it marks a node as modality-neutral, not as unclassified. There is no "spans everything, so tag it as general" case. A node that touches many modalities receives many tags, and a node that touches none receives none.

**Rule for `domain/reproducibility`:** use `reproducibility` for entities whose primary purpose is improving the rigour, transparency, provenance, or re-executability of scientific results, regardless of data modality.

Two additional tags encode ICM's relationship to a node:

| Tag | Meaning |
|---|---|
| `icm/uses` | ICM operationally uses this standard, platform, or tool |
| `icm/participates` | ICM is an active member or participant in this body |

Only add ICM tags when the connection is confirmed and substantive.

---

## Accuracy and Verification

### Governance claims require verification
Governance claims are among the most error-prone in the vault. The distinction between **governing** and **endorsing** must be verified against the entity's own documentation before writing:

- **`governedBy`** means the body sets the rules, owns the specification, and controls the process. Only use this if verified from the governing body's own documentation.
- **`endorsedBy`** means the body has formally recognised the standard as meeting its criteria, but does not control it. INCF endorses BIDS, NWB, HED, NIDM, and NeuroML. It does not govern any of them.
- **`parent_org`** in frontmatter should reflect the primary developing or hosting organisation, not endorsing bodies. Do not list INCF as `parent_org` for BIDS, NWB, or HED.

The INCF mistake (assuming INCF governs BIDS and NWB because it endorsed them and hosted early working groups) is a canonical example of this error. When in doubt, search the entity's own governance page before writing a governance claim.

**Two recurring health-data predicate errors**, both a flavour of the governing-versus-endorsing confusion above:
- **`endorsedBy: [[CNIL]]` is wrong.** [[CNIL]] authorises and regulates health-data processing; it does not endorse standards or platforms. Any `endorsedBy: [[CNIL]]` edge should be an annotated `relatedTo` instead. The relationship is regulatory oversight, not endorsement. (Bounded in practice to the French health-data warehouses such as SNDS, Health Data Hub, and EDS AP-HP.)
- **The [[EHDS]] relationship is a three-way distinction**, not a uniform `endorsedBy`. Check each node's EHDS edge against how the EHDS node itself characterises that standard, and predicate accordingly: *designated/mandated* takes `endorsedBy` (e.g. HL7 FHIR), *recommended* (e.g. via TEHDAS) takes `recommendedBy` (e.g. OMOP CDM), and merely *referenced* takes `relatedTo` (e.g. SNOMED CT). This mirrors the designated/recommended rows of the epistemic-vocabulary table below.

### Epistemic vocabulary for regulatory and technical claims
These terms govern how to describe relationships in **Overview and body prose sections**. They set the appropriate certainty level when a relationship cannot yet be expressed with the full confidence of a Connections predicate. When a relationship is confirmed well enough to express formally, use the corresponding predicate in the Connections section instead of, or in addition to, the prose description. See [Predicate vocabulary](#predicate-vocabulary).

| Prose term | Certainty level | Corresponding predicate | Example |
|---|---|---|---|
| **mandated** | Legally required by binding legislation or a regulation article. Only use after reading the specific article. | No dedicated predicate. Describe in prose only. | GDPR mandating a lawful basis for processing |
| **designated** | Named as the reference or preferred standard by a regulation, without a hard legal obligation. | `endorsedBy` | EHDS designating FHIR as the EHR exchange format |
| **recommended** | Endorsed by a working group, joint action, or non-binding guidance. | `recommendedBy` | TEHDAS recommending OMOP CDM for secondary use |
| **used by** | Deployed in practice, confirmed by the organisation's own documentation. | `implements`, `accepts`, or `outputs` depending on the nature of use | HDH using OMOP CDM; AP-HP deploying FHIR R4 |
| **aligned with** | Compatible with or supportive of a standard, without formal adoption. | `relatedTo`, or omit the Connections line entirely if the relationship is weak. | EHDS being aligned with FAIR Principles |

**Default to the weakest accurate term.** If you are not certain whether a relationship is mandatory or merely recommended, write "used by" or "aligned with" until you can verify the stronger claim. Never write "mandated" on the basis of secondary sources or general knowledge.

### Verification and the `verified` flag
Set `verified: true` only after an active fact-check pass against primary sources. The `## Resources` section should reflect the primary sources consulted. Remove the flag (or set `false`) after any edit that changes a substantive claim, until that edit is itself verified.

### Staleness conventions for figures
When writing a figure that could change, append an approximate date: "over 500 data sources as of 2024", not "500+ data sources". For figures that are structurally stable (e.g. the number of FAIR principles), no date is needed.

### Naming individuals
**Individuals must not appear in node body text**, including historical founders. Attribute founding, creation, or authorship to the institution or initiative. Credit individuals for academic work via DOI citation in `## Resources` only. **Current leadership** must not appear in node body text — these facts go stale as people change roles.

---

## Link Discipline
Wikilinks create edges in the graph. Every edge is a claim that two nodes have a direct relationship. The graph is only useful if that claim is true.

### The test for a wikilink
Before adding a `[[wikilink]]` anywhere in a node, ask: **does this node have a direct relationship with the target, independent of any intermediary?** If yes, express it using a predicate from the controlled vocabulary below. If no predicate fits, the relationship is either indirect (write it as plain text without a wikilink) or too weak to include at all.

### Vocabulary design and interoperability

The vault maps a network of typed relationships. Each connection is expressed using a *predicate*, which is a formal term that specifies what kind of relationship exists between two nodes. This matters for two reasons. First, it makes the graph legible: `accepts: [[BIDS]]` says something more precise than just `[[BIDS]]`. Second, it enables interoperability: when the predicate names align with those used by external registries and knowledge graphs, the vault's edges can be matched or exported to those systems without translation.

No single existing vocabulary covers all the relationship types the vault requires. The graph spans technical data-flow (a repository accepting a file format), structural organisation (a national node being part of a European network), and governance (a working group governing a specification, a policy recommending a repository). Each family of relationships is well-described by a different established system. The predicate vocabulary is therefore a composite drawn from three sources, supplemented by custom terms for governance relationships that have no established equivalent.

[[FAIRsharing]] defines relationship types between databases, standards, and policies, which are precisely the entities this vault primarily maps. Its predicates describe how repositories and tools use, accept, or output standards, and how policies relate to them. These predicates are adopted verbatim: `implements`, `accepts`, `outputs`, `extends`, `relatedTo`. FAIRsharing also defines `recommends` from the policy to the resource. This vault uses its inverse, `recommendedBy`, written in the resource pointing at the recommending policy, for consistency with the uniform directionality rule described below.

Schema.org and [[Dublin Core]] provide the structural vocabulary widely used across the web and in scientific metadata. `isPartOf` (schema.org) describes structural membership and hierarchy. `fundedBy` (schema.org) describes funding relationships. `requires` (Dublin Core) describes hard technical dependency. These terms are also used in [Bioschemas](https://bioschemas.org) profiles, which extend schema.org for life sciences resources, so they carry interoperability into that layer as well.

Custom governance predicates cover the governance layer of the open science ecosystem, which no existing vocabulary addresses adequately. The relationships between governance bodies and the standards or infrastructure they oversee require their own terms: `governedBy`, `endorsedBy`, `nationalNodeOf`, `operatedBy`, `producedBy`, `registeredIn`.

The practical meaning of interoperability: a node carrying `accepts: [[BIDS]]` uses the same predicate that FAIRsharing uses for the same relationship in its own registry. A node with `isPartOf: [[ELIXIR]]` uses the same schema.org property that a web page annotated with [Bioschemas](https://bioschemas.org) markup would use. The vault is not directly connected to these systems today, but its edges are expressed in a shared language that makes future export, alignment, or cross-referencing tractable without a translation layer.

The full predicate inventory, with meanings and worked examples, is maintained on the vault's [[Vocabulary]] page as the single source of truth.

### Predicate vocabulary
Every Connections line uses one predicate from the controlled vocabulary. **The canonical list of predicates, with meanings and examples, lives on the vault's [[Vocabulary]] page.** That page is the single source of truth; do not maintain a second copy here. This section covers only the rule for using them correctly.

Predicates are camelCase for multi-word terms and lowercase for single-word terms.

Format: `- predicate: [[Target Node]]`

Every predicate is directional. The subject is always the more specific or dependent node, pointing toward the authority, standard, or context it belongs to. A specification writes `governedBy:` pointing at its governing body. A repository writes `endorsedBy:` pointing at the body that endorsed it. A standard writes `producedBy:` pointing at the body that created it. A resource writes `recommendedBy:` pointing at the policy that recommends it. A facility writes `isPartOf:` pointing at the network it belongs to. A tool writes `accepts:` pointing at the standards it accepts. In all cases, the target node does not write a reverse link. This keeps authority and parent nodes from accumulating lists of everything they govern, endorse, produce, or recommend.

The most common error is writing the predicate from the wrong node. Writing `governs: [[BIDS]]` or `produces: [[BIDS]]` in the BIDS Steering Group node, `recommends: [[Zenodo]]` in the cOAlition S node, or `members: [[IFB]]` in the ELIXIR node all have the direction wrong. The correct lines are `governedBy: [[BIDS Steering Group]]` and `producedBy: [[BIDS Steering Group]]` in BIDS, `recommendedBy: [[cOAlition S]]` in Zenodo, and `isPartOf: [[ELIXIR]]` in IFB. Backlinks in Obsidian and the published site make reverse relationships visible automatically.

A related choice is `memberOf` versus `isPartOf` for federation membership, which turns on whether the member is an independent entity or a structural part. A designated member that exists in its own right and *associates with* a club uses `memberOf`; a sub-unit that *is a constituent part of* its parent uses `isPartOf`. The [[INBS]] set is the canonical case: the designated national infrastructures ([[France BioImaging]], [[France Life Imaging]], [[IFB]], [[France Génomique]], [[NeurATRIS]]) are independent and carry `memberOf: [[INBS]]`, while the INBS node itself carries no reverse edges. A node that only reaches INBS *transitively* (e.g. [[Institut Pasteur]] via [[France BioImaging]], or [[MUDIS4LS]] via [[IFB]]) carries no direct INBS edge at all, the relationship is already expressed by its `isPartOf` parent and would be redundant.

Three predicates need extra care before use, because they make strong claims:
- `governedBy` asserts that the target owns the specification and controls its development. Use it only when verified from the governing body's own documentation. See [Accuracy and Verification](#accuracy-and-verification).
- `relatedTo` is the fallback for when no specific predicate fits. Use it sparingly, add a short parenthetical saying what the relationship is, and when in doubt omit the link rather than weakening the graph with an uninformative edge.
- `correspondsWith` applies only when two peer standards co-maintain a published mapping and neither is derived from the other. Do not use it for one ontology incorporating another, or for ETL or pipeline interoperability.

### Wikilinks in body prose
Wikilinks in the Overview and descriptive sections are permitted only when the target is a direct dependency or governance relationship intrinsic to explaining the node. A link in body prose that could be removed without making the sentence less accurate is a weak link and should be removed.

### Edge-free nodes
Some nodes legitimately have no outgoing edges. This happens in two cases: an authority or antecedent node that other nodes point at rather than the reverse (the directionality rule keeps the reverse links off it, so [[OBO Foundry]], [[OHDSI]], [[INCF]], and [[FAIR Principles]] carry few or no outgoing edges and let backlinks carry the structure), and an alliance or umbrella whose only relationships are to its own members, already carried by those members' backlinks ([[CURE-ND]]). In both cases, simply omit the `## Connections` section. The absence is self-explanatory: no section means there are no outgoing connections, and the reverse relationships are carried by backlinks from the nodes that point at this one. Do not add an empty heading or an explanatory comment, and do not manufacture an edge to fill a section. (A node that genuinely forgot its Connections section is indistinguishable from a deliberately edge-free one, this is accepted: the cost of a comment on every authority node outweighs that marginal signal, and the Isolated-nodes query in [[DATAVIEW]] surfaces zero-outlink nodes for periodic human review regardless.)

### Universal identifier and metadata infrastructure
Identifier and metadata systems that nearly every entity is assigned by, rather than has a selective relationship with, must not be wikilinked. This covers [[ROR]], [[RRID]], [[ORCID]], [[DataCite]] DOIs, and similar. Almost every institute has a ROR ID, almost every facility and tool has an RRID, almost every dataset has a DOI. "Is identified by" is a universal property, not a relationship, and wikilinking it would make these systems accumulate an inbound edge from nearly every node, producing uninformative hub nodes that distort the graph (the same outsized-weight problem the vault avoids elsewhere).

The rule:
- A node's *own* identifier (its ROR ID, its RRID, its DOI) is cited as **plain text** in the `## Resources` section, with the resolver URL: `https://ror.org/050gn5214 (ROR ID: 050gn5214)`, `https://scicrunch.org/resolver/SCR_026379 (RRID: SCR_026379)`. The identifier is recorded as a property, never as a `[[wikilink]]`.
- An edge to one of these systems is warranted **only** for a selective, operational relationship: a body that *operates* it (RRID `operatedBy` [[NIF]]), a schema that *implements* it (DataCite's metadata schema implements [[ROR]] and [[ORCID]]), or a resource that *functionally depends* on it. These are design decisions true of some nodes, not all, so they carry information.
- **Minting DataCite DOIs and collecting ORCID iDs is universal repository behaviour, not a selective edge.** Almost every repository and preprint server assigns DataCite DOIs and integrates ORCID, so `implements: [[DataCite]]` or `implements: [[ORCID]]` on a repository node is the same hub-distortion as a wikilinked RRID citation. Do not add these edges to repository, preprint, or tool nodes. State the fact in prose without the wikilink ("assigns DOIs via DataCite, integrates ORCID for author attribution"). The one place these edges belong is [[DataCite]]'s own node, whose *schema* selectively incorporates ROR and ORCID.
- The same logic applies to compliance-type targets like [[FAIR Principles]]: nearly everything "complies with FAIR", so reserve the edge for nodes that *build on or implement* it, not those that merely adhere.

**The consistency test.** Before adding an edge to shared infrastructure, ask: if this edge were applied *consistently* to every node of the same kind, how many would carry it? If the answer is "nearly all of them", the edge is a universal property, not a relationship, and it does not belong in the graph. An uneven scattering of such edges across some repositories but not others is an editing artifact, not a signal; the consistent states are either "on nearly every node" (noise) or "on none" (correct). Choose none, and record the property in prose or frontmatter instead.

In short: identified-by is plain text, operates / implements / depends-on is an edge — but only when the operational relationship is selective rather than shared by the node's whole type.

---

## Registration and citation
The graph is published as a citable, discoverable research output, and the facts below are stable enough to belong here rather than in a working tracker. A maintainer or anyone forking the vault should keep them current.

**Persistent identifier and citation.** The graph has a Zenodo Concept DOI, [10.5281/zenodo.20181900](https://doi.org/10.5281/zenodo.20181900), which always resolves to the latest version. Cite it as: Whitmarsh, S. (2026). Open Neuroscience Graph. Zenodo. https://doi.org/10.5281/zenodo.20181900. The canonical namespace for the graph and its nodes is the w3id identifier https://w3id.org/openneuroscience/graph, which the published homepage emits as the schema.org `@id` of the graph in a JSON-LD `Dataset` block.

**Metadata files in the repository root.** `CITATION.cff` carries the citation metadata, `codemeta.json` the software metadata, and `LICENSE` the CC BY 4.0 terms. Keep `CITATION.cff` and `codemeta.json` in step with the Zenodo record when a release changes authorship or identifiers.

**External registries.** The graph is registered in Zenodo, [bio.tools](https://bio.tools/open_neuroscience_graph) (`biotools:open_neuroscience_graph`), and FAIRsharing, and is discoverable through the w3id namespace above. These registrations are surfaced to readers in the `index.md` Citing section. Zenodo, bio.tools, and FAIRsharing are themselves nodes in the vault, so the graph's own registration uses the same `registeredIn` predicate the vault applies to any other registered entity.

**Release cadence.** A GitLab release is cut quarterly with a version tag, and the archive is uploaded to Zenodo as a new version (a manual step of a few minutes). The Concept DOI continues to resolve to the latest version after each release. Outstanding registration tasks are tracked in `TODO.md` rather than here.

---

## Diagrams, Captions, and Transclusion

A diagram is one more kind of body section, and is held to the same test as any other: see [Body sections beyond the Overview](#body-sections-beyond-the-overview). Perspective pages are navigational and editorial rather than node content, so they use diagrams, tables, and other structural elements more freely than a node's fixed Overview/Connections/Resources template.

### Mermaid diagrams

Use a diagram on a perspective page when a relationship between several entities is genuinely clearer as a diagram than as prose: a routing decision across several axes (see the Genomics deposit-routing diagram), a mapping between several standards (see the Ontologies diagrams), a dependency chain (see the Europe diagrams in `About.md`). A diagram illustrating a single simple relationship, or restating what one sentence of prose already says, does not earn its place.

Match the visual language already established across the vault's diagrams: `graph TD` / `graph LR` / `graph BT` as the relationships warrant, rounded node labels (`([Label])`), `<br/>` for a second line inside a label, and edge labels in pipes (`-->|label|`). Place the diagram immediately after the paragraph it illustrates, before the next heading.

### Figure captions

A plain sentence in its own paragraph, placed directly after the diagram's closing ` ``` ` (with a blank line separating them), is automatically styled as a figure caption: muted, smaller, centred, italic. No special markdown syntax is required beyond the blank line. See `custom.scss` (documented in `QUARTZ.md`) for the underlying rule.

If the diagram also carries a block reference for transclusion (below), the caption goes on its own paragraph *after* the `^block-id` marker line, separated from it by a blank line:

`````markdown
```mermaid
...
```
^some-block-id

*One sentence describing what the diagram shows.*
`````

A caption states what the diagram shows in one sentence. It should not restate the surrounding prose, and it does not need to repeat context that a fuller narration elsewhere (e.g. the `[!note]` callout under a transcluded copy in `About.md`) already covers.

### Transclusion

Transclusion lets a diagram (or other block) live once, on its canonical perspective page, and be embedded elsewhere rather than copied. The only current use is `About.md` embedding diagrams that also live on their perspective page (Genomics, Ontologies, Health), so the two never drift apart.

**Marking a block for transclusion.** Add a line containing only `^block-id` directly after the block (no blank line before the marker, though there is one after it if a caption follows). Choose a short, descriptive, globally unique id: block ids are not scoped to a page automatically, so prefix them to avoid collisions with an identically named block on another page (`^genomics-deposit-routing`, not `^deposit-routing`).

**Embedding a block elsewhere.** `![[Page Name#^block-id]]` embeds that one block. Add a custom link label with a pipe: `![[Page Name#^block-id|custom link text]]`, for example `![[Genomics#^genomics-deposit-routing|to Genomics perspective]]`. Without the alias, the embed falls back to the default "Link to original" text.

**Limitations to know before relying on this.**

- A block transclude captures exactly one node: the block immediately preceding the `^block-id` marker (the diagram itself), not any prose above it and not anything after the marker, including a caption written for the perspective page. Write separate narration on the transcluding page if it needs its own explanation.
- Multiple distinct blocks from the same source page can be transcluded onto one destination page (`About.md` currently pulls four separate diagrams from `Ontologies.md`) without being mistaken for a circular transclusion, provided each has its own block id.
- Heading-based transclusion (`![[Page#Heading Text]]`, without a `^`) is supported by Quartz in principle but is not used for diagrams in this vault and has not been verified to reliably match headings containing spaces or punctuation, since heading anchors are slugified during the build while the transclusion match is against the raw heading text. Prefer block references for diagrams.

See `QUARTZ.md` for the underlying Quartz fixes that make multi-block and aliased transclusion work correctly.

---

## Pre-Edit Gate
> **For human and automated editors.** Scan every proposed edit against each item below before submitting. Do not submit if any item fails.

### Style

**URLs in body text**
- [ ] No bare URLs in prose body text or Connections sections
- [ ] URLs in body text formatted as markdown links with descriptive text: `[descriptive text](https://example.com)`
- [ ] Exception: `## Resources` section uses bare URLs — always permitted

**Em-dashes**
- [ ] No `—` anywhere in prose body text
- [ ] Exception: title lines using abbreviation-primary format `# ABBREV — Full Name`
- [ ] Exception: Connections section label:value lines
- [ ] If `—` appears elsewhere: replace with a comma, colon, or new sentence

**Heading spacing**
- [ ] No blank line between a section heading and its first line of content

**Bold + em-dash bullet pattern**
- [ ] No `**Term** — explanation` anywhere in the text
- [ ] If found: rewrite as a complete prose sentence

**Sentence structure**
- [ ] No sentence uses semicolons to join independent clauses
- [ ] No em-dash used as a parenthetical in prose
- [ ] Sentences are short and direct: one idea per sentence

**Bold mid-sentence**
- [ ] Bold used only on first-mention of a proper name or acronym

### Structure

**Overview**
- [ ] Overview is a single prose paragraph (no blank line splitting it)
- [ ] Overview contains no bullet lists
- [ ] Overview is 3–6 sentences covering: what, who, founding context, core purpose, and relevance to open neuroscience
- [ ] Open-neuroscience relevance is stated explicitly and early (within the first two sentences), not buried late or left implicit for the reader to infer
- [ ] Relevance is conveyed through the entity's role in the open neuroscience ecosystem, with no meta-language about the vault itself. The principle: a node describes its subject as it exists in the world, never its status within this collection. This bans any reference to the map's coverage, gaps, or structure, not only a fixed list of phrases. Violations include the obvious ("this node", "this vault", "included because", "tracked as", "belongs in the graph") and the less obvious that evade those exact words while still describing the collection ("anchoring coverage of X", "the first/only node for X", "a candidate for a node", "fills a gap", "underrepresented in the vault", "the vault's coverage of X"). The test: would the clause still be true and worth saying if this collection did not exist? If it only makes sense relative to the map, cut it.

**Bullet lists**
- [ ] Every bullet item is a complete sentence
- [ ] No `**Term** — explanation`, `**Term**: explanation`, or `Term: explanation` fragments
- [ ] Exception: Connections and Resources sections
- [ ] Exception: a `Label: figure` bullet list reporting parallel quantitative metrics (see below)

Bullets are appropriate when items are parallel and independently meaningful (a list of tools, policy requirements, or outputs). Continuous prose is appropriate when items have logical flow or are better understood as a connected argument. Readability governs the choice — do not convert scannable parallel bullets into a single dense sentence, and do not fragment connected reasoning into isolated bullets.

A further exception to the complete-sentence rule applies to a bullet list whose sole content is a set of parallel quantitative metrics, for example a "Scale" or "Cohort" section reporting participant counts, sample counts, or similar figures for a cohort or programme. There, `Label: figure` is preferable to a full sentence per bullet: the figure is what the reader is scanning for, and the label alone supplies the grammar a full sentence would only pad out. This differs from the Term: explanation fragment the rule otherwise bans, since a metrics bullet is not standing in for missing explanatory content; the figure is the entire content. Use this pattern only when every bullet in the list is a bare figure or count, not when some bullets carry explanation and others do not, and keep the list to one clearly quantitative section rather than letting it sprawl into a general-purpose fact dump. Give the section a dated heading (e.g. "## Scale (2026)") rather than repeating the same date in every bullet.

**Body sections beyond the Overview**
- [ ] Each additional H2 section does a job the Overview cannot: enumerates a set, disambiguates a boundary the reader would misjudge, or records something operationally load-bearing
- [ ] No section narrates institutional history, sub-programme evolution, or origin story for its own sake
- [ ] Any historical or versioning detail present is operative (it changes what a reader must do now), not a record of how the entity reached its current form
- [ ] The test applied to each section: would it be worth reading by someone who only wants to know what the entity is and what to do about it

**MOC and list entries**
- [ ] Entries in `_<Directory>.md` and perspective lists follow `[[Node]] (Full Expansion) is/provides [one distinguishing fact]`: acronym expanded, one sentence
- [ ] No governing or founding body, founding date, or second descriptive clause after the expansion (see [MOC entry style](#moc-entry-style))

**Diagrams and transclusion**
- [ ] A mermaid diagram earns its place: it shows a relationship genuinely clearer as a diagram than as prose, not a restatement of one sentence of prose
- [ ] Diagram node/edge style matches existing vault diagrams (rounded labels, piped edge labels)
- [ ] Every diagram carries a one-sentence caption directly below it (see [Diagrams, Captions, and Transclusion](#diagrams-captions-and-transclusion))
- [ ] Any `^block-id` is globally unique and descriptively prefixed, not generic (e.g. `^genomics-deposit-routing`, not `^deposit-routing`)

### Accuracy

**Epistemic confidence**
- [ ] Every specific claim traces back to a primary source consulted for this node
- [ ] Claims not yet verified use hedged language: "typically", "commonly", "in many cases"
- [ ] No claim asserts specifics on the basis of memory, inference, or plausibility alone

**Governance claims**
- [ ] `governedBy` used only when verified from the governing body's own documentation
- [ ] Regulatory claims use precise vocabulary: `mandated` / `designated` / `recommended` / `used by` / `aligned with`
- [ ] No claim uses "mandated" on the basis of secondary sources

**Quantitative figures**
- [ ] All quantitative figures include an approximate date

**Individuals**
- [ ] No individuals named in body text
- [ ] Academic credit expressed via DOI citation in Resources only

### Links

- [ ] Every `[[wikilink]]` represents a direct relationship fitting a label in the Link Discipline table
- [ ] No link exists solely because the two nodes share a domain or are associated through a common third node
- [ ] No comparison or analogy expressed as a wikilink
- [ ] Every Connections line uses a relationship label and contains a wikilink
- [ ] Universal identifiers (ROR, RRID, ORCID, DOIs) are cited as plain text, never wikilinked; an edge to these systems exists only for a selective operational relationship (operates / implements / depends-on), not for "is identified by"

### Perspective

- [ ] A geographic perspective's Open Science Policy section leads with the mandates table, with the fixed columns and no row restated in the prose below it (see [Geographic perspectives: the mandates table](#geographic-perspectives-the-mandates-table))
- [ ] No sentence in a non-ICM node describes the entity in terms of its relevance to ICM or the Paris Brain Institute
- [ ] ICM connections expressed only via `icm/uses` / `icm/participates` tags or a specific Connections line, not in prose

### Type and directory

- [ ] Primary `type/` tag matches the node's directory (see [Directory Assignment](#directory-assignment))
- [ ] Secondary `type/` tag (if present) reflects a genuine and substantive dual function, not contextual association
- [ ] No more than two `type/` tags per node

### Software tools

- [ ] No software tool (library, converter, pipeline, viewer) is bolded, wikilinked, or listed in `sources` unless it has its own vault node in Resources
- [ ] Tool names in plain text as contextual illustration are acceptable: `"converted via dcm2niix"`

---

## MOC entry style
Entries in the `_<Directory>.md` index files and in perspective lists are one-line **pointers**, not node summaries. The pattern is: `[[Node]] (Full Expansion) is/provides [one distinguishing fact].` Expand the acronym so a reader scanning the list knows what each node is without clicking. Then give the single most distinguishing fact, in one sentence. Do not add the governing or founding body, the founding date, or a second descriptive clause: those belong in the node, not the index line.

The test: a reader scanning the list should learn what the node is and why they would open it, nothing more. A crosslink to another node is allowed where it clarifies what the entry is or why it matters, since an entry's position in the web is part of its value. What does not belong is a second clause that merely adds detail recoverable by clicking through (a founding date, a governing body, a list of every downstream user).

Too verbose: `[[SCORE]] (Standardized Computer-based Organized Reporting of EEG) is the IFCN/ILAE clinical EEG reporting terminology, encoded as a [[HED]] library schema for annotating seizure and clinical EEG events.`
Right: `[[SCORE]] (Standardized Computer-based Organized Reporting of EEG) is a clinical EEG reporting terminology encoded as a [[HED]] library schema.`

The expansion stays, since it tells a scanner what SCORE is. The governing bodies (IFCN/ILAE) and the doubled description were the redundant parts, both one click away in the node.

---

## Geographic perspectives: the mandates table
A geographic perspective opens its Open Science Policy section with a table of the mandates in force, so that a reader comparing two countries compares like with like. The columns are fixed:

`| Who | What is required | For whom | In force since |`

One row per instrument that binds or entitles researchers in that country, whatever its form: a funder mandate, a national strategy, a statutory right, and an [[EC Open Science Policy]] row wherever Horizon Europe applies. The **Who** column names the instrument or the body, wikilinked when it has a node and plain text when it does not. The **In force since** column gives the date the requirement started, with a parenthetical when parts of it started at different times, as in `2017 (data), 2020 (publications)`. A statutory right is a row like any other, described as a right rather than an obligation so the distinction survives the table.

Prose follows the table and carries only what a table cannot: why a mandate takes the form it does, how two routes interact, or the national data protection authority. A row is never restated in the prose below it.

A perspective with no sourced mandate does not get an empty table. Leave the section out and record the gap in `TODO.md`.

---

## Publishing Checklist
Before publishing a new node:

- [ ] Node count in `content/index.md` updated
- [ ] Frontmatter is complete and valid YAML (no wikilinks in YAML values)
- [ ] Title follows the naming convention
- [ ] Overview is written in prose, not bullet points
- [ ] `## Connections` section includes wikilinks to related vault nodes, or is omitted entirely if the node has no outgoing edges (see [Edge-free nodes](#edge-free-nodes))
- [ ] All cross-references use `[[wikilinks]]` to existing vault nodes
- [ ] `icm/uses` or `icm/participates` tag added only if substantiated
- [ ] Node added to the relevant section of `_<Directory>.md` (see [MOC entry style](#moc-entry-style))
- [ ] **`Glossary.md` updated** — every new node requires at least two entries: one for the full name and one for each abbreviation or alias. Format: `| Full Name | [[NodeTitle]] |` and `| ABBREV | [[NodeTitle\|Full Name]] |`. The Glossary is strictly alphabetical. Nodes without a natural abbreviation still need their full name entered.
- [ ] Relevant Perspectives reviewed; node added as inline text where it adds value
- [ ] All quantitative figures include an approximate date
- [ ] `verified: true` set after fact-check pass; Resources section contains primary URLs consulted
- [ ] No software tools appear as bolded terms or wikilinks unless they have a vault node
- [ ] Every specific claim has been verified against a primary source

---

## Worked Example
The following is a correctly formatted node for reference. It is not a real vault entry.

```markdown
---
name: "Brain Imaging Data Structure"
aliases: [BIDS]
website: "https://bids.neuroimaging.io"
status: active
founded: 2016
parent_org: "BIDS Steering Group"
tags:
  - type/datamodel
  - domain/neuroimaging
  - domain/electrophysiology
  - icm/uses
verified: true
last_reviewed: 2024-11-01
---

# BIDS — Brain Imaging Data Structure

## Overview
BIDS is a community-driven specification for organising and describing neuroimaging and electrophysiology data. Introduced in 2016 to address the lack of a common file and metadata convention across neuroimaging labs, it defines folder structures, file naming rules, and JSON sidecar metadata for MRI, EEG, MEG, and related modalities. INCF formally endorses BIDS and hosts the governance process, though the standard itself is maintained by its community of contributors. BIDS has become a de facto requirement for data sharing via major repositories such as OpenNeuro.

## Scope
BIDS covers MRI, fMRI, EEG, MEG, iEEG, PET, and microscopy modalities as of 2024, with extension proposals managed through a public BEP (BIDS Extension Proposal) process. Conversion tools such as dcm2niix and MNE-BIDS exist to transform raw data into BIDS-compliant form, though these are not themselves vault entities.

## Connections
- endorsedBy: [[INCF]]
- governedBy: [[BIDS Steering Group]]

## Resources
- https://bids.neuroimaging.io
- https://bids-specification.readthedocs.io
- https://doi.org/10.1038/sdata.2016.44
```
