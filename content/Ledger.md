---
title: Rejected nodes
aliases:
  - ledger
  - candidate ledger
description: "Entities evaluated against the inclusion gate and not added as nodes, with the test each failed and the condition that would reopen it"
tags:
  - type/MOC
hideInGraph: true
last_reviewed: 2026-06-18
---

# Candidate ledger

This is the record of entities that were evaluated against the inclusion criteria and deliberately not added as nodes. Curation is as much about what is left out as what is included, and this page is where the boundary is drawn. No re-evaluations are needed except sometimes by triggers when indicated in the comments. Category rejections are explained below the table.

The six tests are described in full in [CONTRIBUTING.md](https://gitlab.com/icm-institute/dac/opensciencegraph/-/blob/main/CONTRIBUTING.md) and [[About]]. In short:
1.  domain scope 
2. type-appropriate function 
3. edge generation 
4. participation is not sufficient 
5. precedent 
6. removal.

The **Tests** column reads left to right as T1 to T6: `P` pass, `F` fail, `-` not established in the current record (not a pass). So `PPF---` means T1 and T2 pass, T3 fails, and T4 to T6 were not reached. The decisive test is named in the comment.

| Entity | Tests (T1–T6) | Comment and reopen trigger |
| --- | :-: | --- |
| **Amsterdam UMC** | `P-P---` | Dutch academic medical centre; would give [[Vrije Universiteit Amsterdam]] and [[Netherlands Institute for Neuroscience]] a shared clinical-research edge. T2 is the open question (does it operate its own open-data infrastructure, vs being represented by the facilities it co-operates). Evaluate T2; create only if it has independent open-data infrastructure. |
| **PsychoPy** | `------` | Open-source experiment builder; unevaluated. Follow the OpenSesame/JATOS precedent. Reopen if JATOS integration becomes the primary deployment path, or a second experiment builder with a node connection clears the category-precedent concern. |
| **B1MGplus** | `-F----` | Coordination project (2025–2028) for the GDI pilot-to-operational transition; output is governance documents. Create when the Genome EDIC is formally established as an operational federated consortium (like [[BBMRI-ERIC]]/[[ELIXIR]]). |
| **GBHI (Global Brain Health Institute)** | `-F----` | Atlantic Fellows capacity-building hub (UCSF / Trinity College Dublin); trains and connects people, does not operate open-data infrastructure. Same class as ALMA/Neuromatch. Reopen only if it comes to operate governed open-data infrastructure with an in-domain edge, or the graph expands scope to capacity-building. |
| **Helmholtz Metadata Collaboration (HMC)** | `-F----` | Borderline `type/working-group`; no publicly adopted output yet. Reopen if HMC produces a publicly adopted metadata schema referenced by in-domain nodes. |
| **LAC-CD (Latin America and Caribbean Consortium on Dementia)** | `-F----` | Regional dementia networking and science-diplomacy umbrella (230+ experts); coordinates people and policy, not open-data infrastructure. Prose in [[Global South]]. Reopen only if it comes to operate governed open-data infrastructure with an in-domain edge. |
| **Research Data Netherlands (RDNL)** | `-F----` | Coordinating consortium of [[DANS]], 4TU, SURF, [[Health-RI]] for data-steward training; coordinates rather than operating infrastructure. Substance already carried by [[DANS]]/[[Health-RI]]. Reopen if RDNL produces durable shared infrastructure or a standard with in-domain edges. |
| **ATR (Japan)** | `--F---` | Produces BIDS-compatible fMRI and tools (VBMEG), but output flows through [[OpenNeuro]]/[[BIDS]] without ATR operating distinct infrastructure; edges would be near-universal. Reopen if ATR operates its own governed open resource. |
| **Brain-Score** | `--F---` | No edges to existing nodes. Reopen if it integrates with [[DANDI Archive]] or [[OpenNeuro]], or adopts [[NWB]]. |
| **Connectomics infrastructure** | `--F---` | Placeholder for the removed connectomics section; named datasets (MICrONS, FlyWire, H01) and tools (CAVE) had no graph connections. Re-add when one passes the tests; MICrONS is strongest (`producedBy: [[Allen Institute for Brain Science]]`). |
| **ELSA-Brasil** | `PPF---` | Brazilian Longitudinal Study of Adult Health; a cohort with application-based access and no confirmed edge to an existing node. The datasets-vs-nodes rule applies, but it is a named cohort with its own identity, so eligible in principle. Reopen if it deposits to a repository node, adopts [[BIDS]]/[[NWB]], or carries a documented edge to an existing node. |
| **H3Africa governance framework** | `--F---` | Cross-domain governance artifact (domain-exempt, so T1 does not apply); not yet cited by a neuroscience-domain node. Prose-only for now. Promote to a `type/principles` node only if cited by a neuroscience-domain node. |
| **NeuroMat (Brazil)** | `PPF---` | FAPESP-funded neuromathematics centre with an open database (ephys + behaviour) and tooling; no confirmed edge to an existing node. Next-strongest South American institute after BrainLat/ReDLat. Reopen if its data/tools carry a documented edge (deposits to a repository node, adopts [[BIDS]]/[[NWB]], or listed in [[bio.tools]]). |
| **PRBB / PRHADC (Puerto Rico)** | `--F---` | Shares Alzheimer's data via NACC/NIA infrastructure (NACC is not a node). Prefer plain text in a future Latin America section unless a NACC node is created; weaker representation-gap fill than [[CNEURO]] (US territory, NIH infrastructure). |
| **ARRIVE guidelines** | `PPP-F-` | Preclinical reporting checklist (`type/protocol`, reproducibility); plausibly clears T2 on open-science grounds and has a candidate edge to [[SPARC SDS]], but opens the EQUATOR-family precedent. Decide whether the SPARC SDS edge justifies it; else prose in the Reproducibility perspective. |
| **FIMM (Finland)** | `----F-` | FinnGen's coordinating institute; admitting it commits to every ELIXIR-node-hosting institute. Represent as `parent_org` of [[FinnGen]], not an independent node. |
| **German Biobank Node (GBN)** | `----F-` | Germany's [[BBMRI-ERIC]] national node; the BBMRI-branch precedent. Reopen if GBN develops neuroscience-specific infrastructure, or the graph adopts a policy for BBMRI national nodes. |
| **Helmholtz Association** | `----F-` | Admitting it commits to Max Planck Society, Leibniz, Fraunhofer. Reopen if a third Helmholtz neuroscience node is added. |
| **OSTrails** | `----F-` | Opens the Horizon Europe RDM-project category. Reopen if a neuroscience-specific pilot matures or ANR formally adopts its maDMP tooling. |
| **JGA (Japan)** | `-F---F` | Japanese Genotype-phenotype Archive: a service of the [[DDBJ]] Center, no independent governance (analogous to ENA-within-EMBL-EBI but service-level). Represented in [[DDBJ]] prose. Reopen only if JGA acquires governance independent of DDBJ/NBDC. |
| **Norwegian Neuroinformatics Node (INCF-NO)** | `-----F` | Merged into [[NORBRAIN]] and the EBRAINS Norway node; covered there as prose (historical predecessor, since 2006). Do not create separately. |
| **CBS Microdata (Statistics Netherlands)** | `F---F-` | National-statistics register data, no neuroscience domain tag; opens the national-statistical-office class (Destatis, INSEE, ONS, Eurostat). Sits in the bounded-out social-science stack. Reopen only if a neuroscience cohort node depends on CBS register linkage as documented infrastructure. |
| **CESSDA** | `F---F-` | Social-science ERIC, the SSH peer of [[ELIXIR]]/[[BBMRI-ERIC]]; right structure, wrong domain. Opens the non-neuroscience-ERIC class (CLARIN, DARIAH). Reopen only if a neuroscience-domain node depends on a CESSDA service (e.g. ELSST adopted by a neuroscience standard). |
| **EU Open Data Portal (data.europa.eu)** | `F---F-` | All-domain government open-data portal; the research-discovery layer is [[EOSC]], not the government portal. Opens the national-government-portal class. No prose mention warranted. |
| **African disease-specific consortia** | `-FF---` | African Dementia Consortium, African Stroke Organization, African neuroscience ALLIANCE, SANS: capacity/society bodies (prose class, like SONA/TReND), data outputs not yet checked. Reopen any one if it opens a governed dataset or operates open-data infrastructure with an in-domain edge. |
| **IDOR (Brazil)** | `PFF---` | Re-verified 2026-06-17: operates no open dataset/repository of its own; only relevant edge is `relatedTo: [[BRIDGE]]` (a single weak second-order link). Verification complete. Reopen only if IDOR comes to govern a named open resource, or [[BRIDGE]] produces an open regional framework IDOR co-governs. |
| **H3Africa infrastructure** | `-F--F-` | Consortium, H3ABioNet, Data Archive, biorepositories (I-HAB, IBRH3AU, Wits): genomics infrastructure, not open *neuroscience* data; opens the whole genomics-infrastructure category (same precedent as BBMRI nationals). Prose in [[Global South]]. Reopen only if the graph broadens scope to genomics infrastructure. |
| **Microscopy technologist networks** | `-F--F-` | RTmfm, GT-GeDeM, RIME, GDR ImaBio, SFµ, LUMIC: coordinate people/skills, not data infrastructure; open the CNRS-réseau/GDR/learned-society class. Structure and FAIR-microscopy role preserved as prose in [[QUAREP-LiMi]]. Reopen any one only if it operates open-data infrastructure with an in-domain edge. |
| **GFRN national networks (remaining)** | `P-FF--` | UKRN, SwissRN, GRN, AusRN: independently-constituted [[GFRN]] peers, but none has a verified distinguishing edge to an existing node beyond `memberOf: [[GFRN]]` (membership alone is T4). Verified 2026-06-17. Per-member reopen triggers: UKRN if a UK open-science-policy node it connects to is created; SwissRN/GRN on a documented non-funder edge; AusRN on a documented [[ARDC]] (or other node) edge. |
| **Karolinska Institutet** | `--FF--` | Host institution referenced in [[INCF]] prose; open-data relevance mediated through SciLifeLab and INCF, no direct edge. Would not pass independently. |
| **NCNP (Japan)** | `--F-F-` | National Center of Neurology and Psychiatry; adding it commits to every Japanese national centre (ATR, NIPS, QST), and its open output (SRPBS) is already attributed to [[Brain-MINDS]] via [[RIKEN CBS]]. Plain text in a Japan perspective if needed. |
| **CellMarker 2.0** | `FPF-F-` | Curated single-cell marker database; right type, but pan-tissue (not brain-specific), no confirmed strong edge (web tools depend *on* [[Seurat]]; not confirmed to implement [[Cell Ontology]]/[[UBERON]]), and opens the curated-marker-DB class (Cell Taxonomy, PanglaoDB). Reopen if it implements [[Cell Ontology]] as its cell-type vocabulary, or a brain-atlas node depends on it. |
| **SANE (SURF)** | `F-F--F` | Trusted-research-environment, but origin/funding/pilots/partners are entirely social-science-and-humanities; only path in is weak thematic adjacency to [[PEP]]. Reopen only if a neuroscience/health cohort node (e.g. [[Health-RI]]/[[Personalized Parkinson Project]]-adjacent) adopts SANE, creating a real edge. |
| **NeuroSpin (CEA Paris-Saclay)** | `-FF-F-` | Major CEA imaging centre, but open-science relevance is mediated: [[CATI]] does the data work (already a node), instruments are operated not governed-as-open-resource; opens the every-national-imaging-centre door. Reopen if NeuroSpin becomes the producing entity of a governed open resource not attributable to [[CATI]] or a team. |
| **ALMA (Africa)** | `FFF-F-` | African Leadership in Measuring brain health: fellowship/training consortium (trains scientists, no infrastructure), same class as Neuromatch/SONA/TReND. Prose in [[Global South]]. Reopen only if the graph expands scope to capacity-building/training as a category. |
| **Neuromatch** | `FF-FF-` | Training/education platform (501c3, open CC-BY courseware), not data infrastructure. Prose in [[Global South]]. Reopen only if the graph expands scope to capacity-building/training as a category. |
| **Brain&Mind (France)** | `PFF-FF` | French neurotech innovation/commercialisation accelerator: in-domain but no clean `type/` fit, produces no standard/repository/open dataset (no edge), opens the France-2030-accelerator class. Reopen if one of its brokered platforms operates a governed open neuroscience resource (that platform becomes the node, attributed to its host), or the hub itself produces/governs an open-data standard or resource with a real edge. |

## Categorical exclusions

These fail by category rather than by a clean per-entity six-test verdict, so they are recorded as rules, not table rows.

- **National research funders** (NWO, ANR, DFG, UKRI, NIH-as-funder, and similar) are too broad and too far removed; a funder supports all of a country's research. Funding is recorded as plain-text prose, never a node or `fundedBy:` edge, unless the specific funding programme itself passes the gate.
- **National health-statistics, EHR, and disease-surveillance portals** (DATASUS / OpenDataSUS / RNDS / SIM / SINAN, DEIS, FONASA, SIVIGILA, SISPRO, EDUS/CCSS, SIGSA, SINAVE, MINSAP Anuario, CARPHA HSDI, PAHO PLISA, and foreign peers of CBS Microdata) hold government statistical and administrative data, not neuroscience open-data infrastructure (fail T1/T2), the same boundary as the declined national-statistical offices. CARPHA and PAHO may earn a single plain-text mention as regional health-data authorities where a perspective needs the framing.
- **National research-and-education networks** (RedCLARA, LA Referencia, RNP, REUNA, C@ribNET, PAHO BIREME) are connectivity and identity infrastructure with no governed open neuroscience resource. Prose only where a perspective needs the framing.
- **Standalone clinical registries without open deposit** (Barbados Stroke Registry, Jamaica Sickle Cell cohort, and similar) fail T2/T3; no open deposit, persistent identifiers, or access process. Reopen any one only if it opens a governed dataset with an in-domain edge.
- **Analysis and processing software** (FSL, FreeSurfer, ANTs, SPM, fMRIPrep, MNE-Python, EEGLAB, PLINK and the GWAS family, BIDS converters, and the rest): a tool earns a node only as open-science infrastructure with its own identity and non-universal edges (the [[DataLad]]/[[OpenSourceBrain]] class), not as software a researcher runs. Their edges are near-universal (every converter `outputs: [[BIDS]]`) and admitting one opens the whole class. They are routed via [[bio.tools]] and the BIDS software list, which are themselves nodes.
- **HPC providers** (SURF, FENIX, GENCI, HLRS, CSC, CINECA, LUMI) supply general compute capacity to all of science and are upstream infrastructure rather than open-neuroscience infrastructure, the same boundary as national funders; their natural edges are near-universal and admitting one commits the graph to the whole class. Use of a given cluster is recorded as plain text in the using node's prose where it matters, not as a node or edge.
- **Geographic ERIC branches** (BBMRI national nodes, the non-IFB ELIXIR nodes, Euro-BioImaging national nodes) fold into the parent's prose unless neuroscience-specific (the [[NeurATRIS]]/[[IFB]] exception).
- **3Rs principles, NC3Rs, EU Directive 2010/63/EU** are animal-welfare and ethics governance, not open-data infrastructure (fail T2). The preclinical gap the graph still has is an open-data-infrastructure gap, not a welfare-governance one; [[SPARC SDS]] is the in-scope data-structure precedent for any preclinical candidate.
- **Non-human neuroimaging archive**: no current candidate clears T3; dataset series like PREMISE have no independent governance. Reopen if a governed non-human imaging repository (own deposit, persistent identifiers, access process) appears.
- **Scandinavia borderline set**: Francis Crick Institute (broad biomedicine; prose in SWC), Amsterdam Neuroscience (umbrella, no independent infrastructure), Danish National Genome Center (clinical agency, fails T2), NBIS-alone (via SciLifeLab), EPFL-alone (subsumed by OBI), imec (industrial R&D), ELIXIR-Belgium-alone (via VIB). Mixed reasons, each represented in a parent node.
</content>
