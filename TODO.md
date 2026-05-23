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

### Deferred evaluations
- [ ] **Reflect on HPC infrastructure as a node category** — prompted by EuroHPC JU evaluation (2026-05-21). FENIX is the strongest candidate (established specifically for EBRAINS); national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
- [ ] **Re-evaluate Brain-Score** (brain-score.org) — evaluated 2026-05-21. Fails Test 3 (no edges to vault nodes) and marginal on Test 2 (AI model benchmarking, not data infrastructure). Re-evaluate if Brain-Score integrates with [[DANDI Archive]], [[OpenNeuro]], or adopts [[NWB]] (most likely trigger).
- [ ] **Re-evaluate OSTrails** (https://ostrails.eu) — evaluated 2026-05-21. Fails Test 5 (opens Horizon Europe RDM project category). Re-evaluate if: (1) a neuroscience-specific pilot matures, (2) ANR formally adopts maDMP tooling from OSTrails, or (3) vault has a policy for this class.
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — evaluated 2026-05-13. Fails Test 2 (core facilities serve internal research). Re-evaluate if BRIDGE produces an open regional data framework or neuroimaging infrastructure opens to external researchers.

### Content — nodes to add
- [ ] **Sorbonne University** — open science commitments to evaluate: https://www.sorbonne-universite.fr/en/research-1/research-strategy/commitments-open-science
- [ ] **INM Jülich** (Institut für Neurowissenschaften und Medizin, Forschungszentrum Jülich) — consider as `type/institute` Actor node; produces [[DataLad]] and [[openMINDS]], contributes to [[EBRAINS]]/FENIX, co-leads [[NFDI Neuroscience]]. Evaluate once NFDI Neuroscience node is settled.
- [x] ~~RRID registrations~~ — completed 2026-05-21. RRIDs added to 10 nodes: OpenNeuro SCR_005031, REDCap SCR_003445, OMERO SCR_002629, OSF SCR_003238, DataLad SCR_003931, BrainLife.io SCR_020940, Zenodo SCR_004129, NeMO Archive SCR_016152, BIDS SCR_016124, G-Node SCR_007279. Remaining batch in RRID verification pass (see Content verification).
- [x] ~~**CoreTrustSeal**~~ — node created 2026-05-23. `type/working-group`, `domain/reproducibility`, `domain/multimodal`. Independent certification body for trustworthy data repositories; merger of DSA and WDS, founded 2017; 16 core requirements; versioned on 3-year cycle. Connections: `isPartOf: [[RDA]]`, `relatedTo: [[FAIR Principles]]`. `endorsedBy: [[CoreTrustSeal]]` added to OpenNeuro, DANDI Archive, EGA, Zenodo. Glossary entries added for `CoreTrustSeal` and `CTS`.
- [ ] **EC AI Office / AI in Science** — evaluate: https://digital-strategy.ec.europa.eu/en/policies/ai-office and https://research-and-innovation.ec.europa.eu/research-area/industrial-research-and-innovation/artificial-intelligence-ai-science_en. Assess whether AI Office warrants a node or is better referenced as plain text in [[EC Open Science Policy]].

### Content — verification
- [ ] **EOSS European Open Science School** — evaluate as node.
- [x] ~~**bio.tools**~~ — verified 2026-05-21. Founded 2015 ✓, 30,000+ tools (updated from 27,000+) ✓, parent_org ELIXIR/SDU ✓.
- [ ] **RRID verification pass** — confirm and add RRIDs for: XNAT (likely SCR_004733), LORIS (likely SCR_005518), FAIRsharing (likely SCR_003009), NITRC (likely SCR_004621), NIF (likely SCR_003107), DANDI Archive, NeuroVault, NEMAR. Verify each at scicrunch.org before adding.
- [ ] **G-Node** (`Resources/G-Node.md`) — 10-year preservation and GDPR claims from Recherche Data Gouv spreadsheet; verify from G-Node primary source.
- [ ] **Public-nEUro** (`Resources/Public-nEUro.md`) — founding year and post-2027 funding horizon unconfirmed.
- [ ] **arXiv** — verify Plan S / cOAlition S formal compliance; add `recommendedBy: [[cOAlition S]]` only once confirmed.
- [ ] **ORAD** — regulatory role under EHDS to verify and expand: https://sante.gouv.fr/systeme-de-sante/numerique-en-sante/espace-europeen-des-donnees-de-sante-eeds/article/ce-que-prevoit-le-reglement-eeds
- [ ] **IRDiRC**, **BNDMR** — confirm nodes are complete and run through pre-edit gate.
- [ ] **NeuroMorpho.Org** — NIH grant renewal unconfirmable; check periodically.

### Content — quality
- [ ] **`multimodal` domain audit** — `multimodal` acts as a catch-all across ~40 nodes. Consider replacing with specific tags. Hard cases: genuinely domain-agnostic platforms (Zenodo, HAL, Dublin Core). Update CONTRIBUTING.md vocabulary once decision is made.
- [ ] **Global South.md** — perspective intentionally sparse; IDOR is the most natural next addition.
- [ ] **Science Europe DMP guide** — not an entity; determine whether inline text in existing nodes (Science Europe, RDMkit) is sufficient or a separate approach is needed.

### Structural / build
- [ ] **MOC.md** — add "Computational neuroscience and reproducibility" axis (pending `multimodal` domain decision).
- [ ] **Glossary** — DMP guides and similar reference documents are not entities; decide whether and how to index them.
- [ ] **SubMOC tag links** — tag links under section headers display only the leaf label (e.g. `institute` instead of `type/institute`). Proper fix requires a custom Quartz component.
- [ ] **Predicate vocabulary** — add `correspondsWith` and `memberOf` to the FORMAL variable in `phase6_review.sh`.

---

## Completed

### 2026-05-23

- **New node: CoreTrustSeal** (`Governance/CoreTrustSeal.md`) — `type/working-group`, `domain/reproducibility`, `domain/multimodal`. Independent certification body for trustworthy data repositories; emerged from merger of DSA and WDS under RDA, founded 2017; 16 core requirements versioned on 3-year cycle (current: 2026-2028). `endorsedBy: [[CoreTrustSeal]]` added to OpenNeuro, DANDI Archive, EGA, Zenodo. Glossary entries added for `CoreTrustSeal` and `CTS`.

### 2026-05-21

- **New nodes** — EPINOV (`type/programme`, `domain/clinical`, `domain/electrophysiology`), Virtual Brain Twin (`type/programme`, `domain/clinical`, `domain/multimodal`), ANC / Austrian NeuroCloud (`type/tool`, `domain/multimodal`, first European Neurobagel node), BIII (`type/tool`, `domain/bioimaging`, ELIXIR service confirmed), NFDI Neuroscience (`type/network`, `domain/reproducibility`).
- **New nodes (earlier in session)** — Science Europe, re3data, Open Neuroscience (open-neuroscience.com), COAR, OpenDOAR. All added to relevant MOC files, Perspectives, and Glossary.
- **RRID additions** — confirmed and added to 10 nodes: OpenNeuro SCR_005031, REDCap SCR_003445, OMERO SCR_002629, OSF SCR_003238, DataLad SCR_003931, BrainLife.io SCR_020940, Zenodo SCR_004129, NeMO Archive SCR_016152, BIDS SCR_016124, G-Node SCR_007279.
- **bio.tools verified** — tool count updated 27,000+ → 30,000+, `verified: true`.
- **Fixed: `type/initiative` → `type/programme`** — EPINOV and Virtual Brain Twin corrected. Other `type/initiative` nodes already correct from Phase 3.
- **Fixed: Quartz `type/MOC` tag detection** — `quartz.layout.ts` and `SchemaOrg.tsx` conditions updated to check `frontmatter.tags?.includes("type/MOC")`.
- **Fixed: graph label persistence bug** — `renderLabels()` tweens non-active labels to `restingAlpha`. Hovered node and direct neighbours now show labels on hover.
- **Hero graph** — full-vault graph embedded in `index.md`. Missing `scale` parameter bug fixed. Documented in QUARTZ.md.
- **FAIR registration** — w3id `https://w3id.org/openneuroscience/graph` confirmed; added to `index.md` and `FAIR registration.md`.
- **Forward-direction completeness** — DANDI Archive (`accepts: [[BIDS]]`), NEMAR (`implements: [[BIDS]]`), G-Node (`accepts: [[BIDS]]`).
- **Node count** — 240 entity nodes (Actors 41, Standards 56, Resources 74, Governance 69, Perspectives 20).
- **Evaluated, closed: EuroHPC JU** — no standalone node; relationship expressed as plain text in EBRAINS.md.
- **Evaluated, closed: Brain-Score** — deferred (see Open).
- **Evaluated, closed: OSTrails** — deferred (see Open).

### 2026-05-20

- **OBO Foundry predicate annotation** — `isPartOf:` replaced with `endorsedBy:` in nine member ontology nodes.
- **New node: bio.tools** (`Resources/bio.tools.md`) — `type/tool`, `domain/multimodal`.
- **New node: Center for Open Neuroscience** (CON, `Actors/`) — `type/institute`, `domain/reproducibility`.
- **New node: EMBER Archive** (`Resources/`) — `type/repository`, BBQS programme archive; NWB and BIDS.
- **Evaluated, closed: NeuroFedora, Open Neuroscience Initiative textbook, Alan Turing Institute, Europe PMC** — none qualify.

### 2026-05-17

- **Taxonomy overhaul** — full audit; 16-type system finalised; `type/initiative` → `type/programme` (21 nodes); `type/terminology` → `type/ontology` (24 nodes); Resources directory renamed from Platforms. CONTRIBUTING.md rewritten. Phase 5–8 scripts run.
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
