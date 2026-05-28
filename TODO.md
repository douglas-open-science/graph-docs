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
- [ ] fix _Perspective superlative: France has one of the most structured national open science ecosystems in Europe
- [ ] 
### Deferred evaluations
- [ ] **Reflect on HPC infrastructure as a node category** — prompted by EuroHPC JU evaluation (2026-05-21). FENIX is the strongest candidate (established specifically for EBRAINS); national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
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
- [ ] **MOC.md** — add "Computational neuroscience and reproducibility" axis (pending `multimodal` domain decision).
- [ ] **Glossary** — DMP guides and similar reference documents are not entities; decide whether and how to index them.
- [ ] **SubMOC tag links** — tag links under section headers display only the leaf label (e.g. `institute` instead of `type/institute`). Proper fix requires a custom Quartz component.
- [ ] **Predicate vocabulary** — add `correspondsWith` and `memberOf` to the FORMAL variable in `phase6_review.sh`.
- [ ] **`registeredIn` predicate scope** — used consistently across the vault for dataset-to-platform deposits (e.g. OASIS → XNAT, NKI-RS → OpenNeuro) but the formal definition covers trials and identifiers, not dataset hosting. Decide whether to narrow the predicate to registry use only and introduce a dedicated `hostedIn` or `depositedIn` predicate for platform deposits, or formally extend the definition to cover both. Affects ~8 nodes. Prompted by neuroimaging audit 2026-05-28.
- [ ] **NKI-RS — verify `relatedTo: [[INCF]]`** — annotation added (neuroimaging audit 2026-05-28), but the underlying relationship is unconfirmed. Check whether NKI-RS or its parent INDI initiative is explicitly listed or endorsed by INCF. Set `verified: true` only after confirmation. If no direct INCF relationship is found, remove the connection line entirely.

---

## Completed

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
