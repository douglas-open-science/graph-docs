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

### Deferred evaluations
- [ ] **Reflect on HPC infrastructure as a node category** — prompted by EuroHPC JU evaluation (2026-05-21). FENIX is the strongest candidate (established specifically for EBRAINS); national providers (GENCI, HLRS, CSC, CINECA) follow by the same logic. Decision needed before any HPC node is added.
- [ ] **Re-evaluate Brain-Score** (brain-score.org) — evaluated 2026-05-21. Fails Test 3 (no edges to vault nodes) and marginal on Test 2 (AI model benchmarking, not data infrastructure). Re-evaluate if Brain-Score integrates with [[DANDI Archive]], [[OpenNeuro]], or adopts [[NWB]] (most likely trigger).
- [ ] **Re-evaluate OSTrails** (https://ostrails.eu) — evaluated 2026-05-21. Fails Test 5 (opens Horizon Europe RDM project category). Re-evaluate if: (1) a neuroscience-specific pilot matures, (2) ANR formally adopts maDMP tooling from OSTrails, or (3) vault has a policy for this class.
- [ ] **IDOR** (Instituto D'Or de Pesquisa e Ensino, Brazil) — evaluated 2026-05-13. Fails Test 2 (core facilities serve internal research). Re-evaluate if BRIDGE produces an open regional data framework or neuroimaging infrastructure opens to external researchers.

### Content — nodes to add
- [ ] **Alan Turing Institute** — consider as `type/institute` node if The Turing Way re-establishes a formal hosting relationship.
- [ ] **Sorbonne University** — open science commitments to evaluate: https://www.sorbonne-universite.fr/en/research-1/research-strategy/commitments-open-science

### Content — verification
- [ ] EOSS European Open Science School
- [ ] **bio.tools** (`Resources/bio.tools.md`) — `verified: false`. Confirm founding year (2015), tool count (27,000+), parent_org (University of Southern Denmark / ELIXIR-DK).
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

### 2026-05-21

- **New nodes** — EPINOV (`type/programme`, `domain/clinical`, `domain/electrophysiology`), Virtual Brain Twin (`type/programme`, `domain/clinical`, `domain/multimodal`), ANC / Austrian NeuroCloud (`type/tool`, `domain/multimodal`, first European Neurobagel node), BIII (`type/tool`, `domain/bioimaging`, ELIXIR service confirmed).
- **New nodes (earlier in session)** — Science Europe, re3data, Open Neuroscience (open-neuroscience.com), COAR, OpenDOAR. All added to relevant MOC files, Perspectives, and Glossary.
- **Fixed: `type/initiative` → `type/programme`** — EPINOV and Virtual Brain Twin corrected to the controlled vocabulary type. Other `type/initiative` nodes (EEG101, BRIDGE, ABDN, ALBA Network, Open Science NL) were already correctly `type/programme` from Phase 3.
- **Fixed: Quartz `type/MOC` tag detection** — `quartz.layout.ts` and `SchemaOrg.tsx` conditions changed from `frontmatter.type === "MOC"` to `frontmatter.tags?.includes("type/MOC")`. The vault never used a standalone `type:` field; the stale check silently passed for every page, re-enabling the sidebar graph on index.md and MOC pages.
- **Fixed: graph label persistence bug** — `renderLabels()` in `graph.inline.ts` now tweens non-active labels to `restingAlpha` (computed from `currentTransform`) rather than `n.label.alpha`. The previous code froze labels at alpha 1 after hover because `n.label.alpha` was already 1 at `pointerleave`. Also: hovered node AND direct neighbours now show labels on hover (`n.active` condition replaces `hoveredNodeId === nodeId`). Documented in QUARTZ.md modifications 4 and 5.
- **Hero graph** — full-vault graph embedded in `index.md` below "Open neuroscience as an interconnected network". `graph.inline.ts` extended to scan `.hero-graph-container` elements. CSS in `custom.scss`. Missing `scale` parameter bug fixed. Documented in QUARTZ.md modification 5.
- **FAIR registration** — w3id `https://w3id.org/openneuroscience/graph` confirmed and added to `index.md` Registrations and `FAIR registration.md` table. Zenodo DOI `https://doi.org/10.5281/zenodo.20181900` confirmed as correct Concept DOI across all files. FAIR registration checklist updated.
- **Forward-direction completeness** — added missing BIDS/NWB predicates: DANDI Archive (`accepts: [[BIDS]]` via BEP032), NEMAR (`implements: [[BIDS]]`), G-Node (`accepts: [[BIDS]]`).
- **Node updates** — Public-nEUro: `domain/electrophysiology` added, `verified: true`, `relatedTo: [[OpenNeuro]]` and `implements: [[GDPR]]` and `implements: [[Open Brain Consent]]` added. Open Brain Consent: `verified: true`. EBRAINS: Simulation and HPC section expanded with FENIX five-centre detail, EuroHPC JU named, JUPITER noted. EPINOV/VBT: style fixes (em-dashes removed, predicates corrected to vocabulary, individual names removed).
- **Node count** — 239 entity nodes (Actors 41, Standards 56, Resources 74, Governance 68, Perspectives 20).
- **Evaluated, closed: EuroHPC JU** — no standalone node; relationship expressed as plain text in EBRAINS.md.
- **Evaluated, closed: Brain-Score** — deferred (see Open).
- **Evaluated, closed: OSTrails** — deferred (see Open).
- **Evaluated, closed: iRISE / OSIRIS / TIER2** — out of scope (general science reproducibility policy; no neuroscience connection).
- **Evaluated, closed: OpenDOAR** — added as a slim node after scope discussion.

### 2026-05-20

- **OBO Foundry predicate annotation** — `isPartOf: [[OBO Foundry]]` replaced with `endorsedBy: [[OBO Foundry]]` in nine member ontology nodes.
- **New node: bio.tools** (`Resources/bio.tools.md`) — `type/tool`, `domain/multimodal`. `verified: false` pending primary-source check.
- **New node: Center for Open Neuroscience** (CON, `Actors/`) — `type/institute`, `domain/reproducibility`, `domain/multimodal`. Dartmouth College.
- **New node: EMBER Archive** (`Resources/`) — `type/repository`, BBQS programme archive; NWB and BIDS.
- **Evaluated, closed: NeuroFedora, Open Neuroscience Initiative textbook, Alan Turing Institute, Europe PMC** — none qualify.

### 2026-05-17

- **Taxonomy overhaul** — full audit; 16-type system finalised; `type/initiative` → `type/programme` (21 nodes); `type/terminology` → `type/ontology` (24 nodes); Resources directory renamed from Platforms. CONTRIBUTING.md rewritten. Phase 5–8 scripts run.
- **Predicate vocabulary Phase 6/7** — ~70 files fixed; `correspondsWith:` and `memberOf:` added; remaining REVIEW_PREDICATES.md pass resolved.

### 2026-05-16

- **Perspectives** — `_Perspectives.md` rewritten; four domain files edited; `hideInGraph: true` propagated to all 20 perspective files.
- **Quartz** — hero graph overlay, expand button, CSS extensions. `Graph.tsx` expand button config fix.
- **Node fixes** — ADNI, LONI IDA, ENIGMA Consortium.
- **Evaluated, closed: Neuromatch** — training platform, out of scope.

### 2026-05-15

- **FAIR registration** — Zenodo DOI minted, Software Heritage archived, bio.tools registered. `SchemaOrg.tsx`, `robots.txt` created.
- **Quartz** — graph zoom, mobile layout, dark mode toggle, search bar fixes.
- **New nodes** — re3data, Science Europe, Open Neuroscience, Protocols.io, OpenDOAR.

### 2026-05-13

- **New nodes** — ALBA Network, EEG101, The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR, BRIDGE, ABDN. Global South perspective added.
- **Verification passes** — BRIDGE, ABDN, The Turing Way, G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR.
- **Evaluated, closed: scienceplusplus.org/metascience, ISA framework** — out of scope.
- **DATAVIEW.md** renamed and expanded. index.md tag tables unified.

### Earlier

- **GDPR/RGPD**, **F-CRIN**, **Open Brain Consent**, **LONI IDA**, **NIMH Data Archive**, **MNI**, **Neurostars**, **DORA**, **CoARA**, **ORAD**, **IRDIRC**, **Orphanet**, **BNDMR**, **FAIRsharing** nodes written and indexed.
- **Germany**, **United Kingdom**, **Netherlands** perspectives written.
- `computational` domain replaced with `reproducibility`; preprint server nodes split; `last_reviewed` field added; graph hide-MOC implemented.
- **MyHealth@EU / HealthData@EU** — evaluated; revisit 2029.
