# TODO

### To validate

- [ ] **Sorbonne open science commitments**: done — node expanded with verified detail on HAL charter, DORA/CoARA signing, DMP support, and research integrity framework.
- [ ] **MyHealth@EU / HealthData@EU**: evaluated — not directly relevant to neuroscience researchers at this stage. Both described accurately in the [[EHDS]] node. Revisit HealthData@EU when secondary use provisions are closer to implementation (2029).
## How to work on a node

See `CONTRIBUTE.md` for the full editing workflow, pre-edit gate, link discipline rules, and accuracy standards. In brief:

1. Read `CONTRIBUTE.md` — load the pre-edit gate into working memory
2. Read the node
3. Identify claims needing verification (regulatory status, figures, governance relationships)
4. Search primary sources
5. Draft edits and run through the pre-edit gate before submitting
6. Add `verified: true` to frontmatter only if all information is verified from direct sources; ensure primary sources are in `## Resources`

See `DASHBOARD.md` for live Dataview queries surfacing unverified nodes, empty Connections sections, and other maintenance signals.

---

## Bugs — fix immediately

- [x] **README.md**: says "four directories" — update to five (Actors, Standards, Platforms, Governance, Landscapes)
- [x] **DataLad.md**: Connections section had `Built on: Git / git-annex` — removed dead line; added Git/git-annex explanation to Overview in plain text.

---

## Schema inconsistencies

- [x] **`computational` domain**: replaced with `reproducibility` in CONTRIBUTE.md vocabulary (with usage rule added). MOC.md updated: new structural axis "Reproducibility and provenance" written; `reproducibility` added to domain table. Seven nodes updated: ReproNim, GFRN, OSF, DataLad, BrainLife.io, NIDM, PROV-O.
- [x] **`Preprint Servers.md`**: split into [[bioRxiv]] and [[medRxiv]] as separate nodes. Old file replaced with redirect stub. `_Platforms.md` and `cOAlition S.md` references updated.
- [x] **INCF.md**: added `verified: true` and `parent_org: Karolinska Institutet`.
- [x] **Paris Brain Institute.md**: CONTRIBUTE.md updated — `parent_org` field note now documents YAML list syntax for multi-governed entities.
- [x] **`last_reviewed` field**: added optional `last_reviewed: YYYY-MM-DD` to node template and to CONTRIBUTE.md Frontmatter Field Reference. DASHBOARD.md already includes the corresponding Dataview query.
- [ ] **`multimodal` domain — reconsider as a controlled value**: `multimodal` currently acts as a catch-all for entities covering many domains, but it discards information that specific tags would preserve. Consider replacing it entirely with exhaustive specific tagging: e.g. a node now tagged `multimodal` would instead list `neuroimaging`, `genomics`, `clinical`, etc. The main open question is how to handle genuinely domain-agnostic platforms (Zenodo, HAL, Dublin Core) — options include exhaustive tagging, omitting `domain` entirely, or introducing a dedicated `infrastructure` value. Requires auditing ~40 nodes currently carrying `multimodal` and updating CONTRIBUTE.md vocabulary and rules.

---

## Missing nodes

### To validate
- [x] **ISA framework** (Investigation, Study, Assay) — evaluated 2026-05-13. Primary adoption is in metabolomics (MetaboLights), plant biology (DataPLANT/ARC), and systems biology (FAIRDOM/SEEK). No demonstrable use in neuroscience data sharing workflows. None of the neuroscience repositories or standards in the vault use ISA. Closed as out of scope.

### Recent additions — verification pending
Five nodes created 2026-05-13 with `verified: false`. Each needs a primary source pass before `verified: true` can be set.
- [x] **The Turing Way** (`Governance/The Turing Way.md`) — verified 2026-05-13. Governance transition confirmed: ATI hosted 2019-2025, funding ended June 2025, now community-led Steering Committee + Working Groups. Counts confirmed from NCCPE case study (2024): 350+ chapters, ~500 contributors, 6,000+ monthly users. No formal INCF or RDA connections found. `verified: true` set. Primary sources added to Resources.
- [x] **G-Node** (`Platforms/G-Node.md`) — verified 2026-05-13. Founded 2008 confirmed from original paper. INCF national node for Germany confirmed from INCF website and G-Node site footer. Bernstein Network membership confirmed. INCF connection added to Connections and Overview. 10-year preservation and GDPR claims from Recherche Data Gouv spreadsheet, not G-Node’s own docs; verified: false retained.
- [x] **NeuroMorpho.Org** (`Platforms/NeuroMorpho.md`) — verified 2026-05-13. Site active with agile releases continuing into late 2024. Reconstruction count corrected: 100,000 milestone confirmed 2018, figure grows continuously. Unverifiable 180,000 figure removed. NIF connection added. NIH grant renewal status unconfirmable from public sources but operation is ongoing.
- [x] **Public-nEUro** (`Platforms/Public-nEUro.md`) — verified 2026-05-13. URL publicneuro.eu confirmed. Funder Novo Nordisk Foundation confirmed (grant NNF20OC0063277). Host corrected to Neurobiology Research Unit, Copenhagen University Hospital. OpenNeuro PET context added to Overview. Founded year and post-2027 funding horizon not precisely confirmed; verified: false retained.
- [x] **EMPIAR** (`Platforms/EMPIAR.md`) — verified 2026-05-13. Confirmed from primary source (ebi.ac.uk/empiar/about): CC0 licence, 2,860 entries/8.31 PiB as of April 2026, UKRI Strategic Priorities Fund funder, BioImage Archive integration. ELIXIR deposition claim removed (not stated on About page). EMDB and BioImage Archive Connections added. Wellcome Trust funding not confirmed from primary source; removed. NAR 2023 reference added.

### Global South nodes — verification pending
Three nodes created 2026-05-13.
- [ ] **BRIDGE** (`Governance/BRIDGE.md`) — verify founding year (estimated 2023 from activity timeline), confirm current funding status (three-year Wellcome grant), add Neuron 2021 paper DOI check.
- [ ] **ABDN** (`Governance/ABDN.md`) — verify founding year, confirm current network scale figures (300+ researchers, 20+ countries), check for updated Kavli or ABDS Academy resources.
- [ ] **Global South.md** — perspective document intentionally sparse; expand as new nodes are added. IDOR (Brazil) is a natural next candidate once a Latin America section warrants it.

### High priority
- [x] **GDPR / RGPD** (`Governance/GDPR.md`) — node written. Connections added to CNIL.md and EHDS.md. Entry added to `_Governance.md`.
- [x] **F-CRIN** (`Governance/F-CRIN.md`) — node written. CIC Neurosciences Connections updated to link directly to `[[F-CRIN]]`. Entry added to `_Governance.md`.
- [x] **Open Brain Consent** (`Standards/Open Brain Consent.md`) — node written. Added to INCF.md Endorses line and `_Standards.md`.

### Medium priority
- [x] **LONI IDA** (`Platforms/LONI IDA.md`) — node written. ADNI.md Connections updated to link to `[[LONI IDA]]`. Added to `_Platforms.md`.
- [x] **NIMH Data Archive / NDA** (`Platforms/NIMH Data Archive.md`) — node written. Added to `_Platforms.md`.
- [x] **MNI / Montreal Neurological Institute** (`Actors/MNI.md`) — node written. TOSI.md, LORIS.md, CONP.md Connections updated to link to `[[MNI]]`. `_Actors.md` updated with MNI and TOSI entries.
- [x] **Neurostars** (`Platforms/Neurostars.md`) — node written. Added to `_Platforms.md`.
- [x] **DORA** (`Governance/DORA.md`) — node written. Added to `_Governance.md`.
- [x] **CoARA** (`Governance/CoARA.md`) — node written. Added to `_Governance.md`.
- [x] **ORAD** (`Governance/ORAD.md`) — node written. Added to `_Governance.md` and `EHDS.md` Connections.
- [x] **IRDIRC** (`Governance/IRDIRC.md`) — node written. Added to `_Governance.md` and `BBMRI-ERIC.md` Connections.
- [x] **Orphanet** (`Platforms/Orphanet.md`) — node written. Added to `_Platforms.md` (new Rare disease section).
- [x] **BNDMR** (`Platforms/BNDMR.md`) — node written. Added to `_Platforms.md` and `AP-HP.md` Connections.
- [x] **FAIRsharing** (`Platforms/FAIRsharing.md`) — node written. Added to `_Platforms.md`.

---

## Missing Landscapes

- [x] **Germany** — `Landscapes/Germany.md` written. Added to `_Landscapes.md`.
- [x] **United Kingdom** — `Landscapes/United Kingdom.md` written. Added to `_Landscapes.md`.
- [x] **Netherlands** — `Landscapes/Netherlands.md` written. Added to `_Landscapes.md`.

---

## Node quality improvements

- [x] **OpenNeuro.md**: expanded with Submission, Versioning and Identifiers, and Access sections. DataCite added to Connections.
- [x] **EOSC.md**: Connections expanded with `EC Open Science Policy`, `Recherche Data Gouv`, and `ESFRI`.
- [x] **index.md tag tables**: merged the compact summary table and two separate detail tables into a single unified tag reference section with three subsections (`type/`, `domain/`, `icm/`).
- [x] **Directory indexes**: five new nodes need entries in their directory summary files. Add G-Node, NeuroMorpho.Org, Public-nEUro, EMPIAR to `_Platforms.md`. Add The Turing Way to `_Governance.md`.
- [x] **OpenNeuro.md, DANDI Archive.md, NeMO Archive.md**: add a note that these three repositories were removed from the Recherche Data Gouv trusted repositories list in April 2025 (v2). The France.md perspective covers the context; individual nodes should carry a brief pointer for discoverability from the node itself.
- [ ] **Alan Turing Institute**: consider adding as a `type/institute` node. The Turing Way node currently lists it only as `parent_org` plain text. If added, update The Turing Way Connections section with a `Originally hosted by` link.
- [ ] **TODO.md** (this file): keep populated as a living document; archive completed items below.

---

## Quartz / build

- [x] **Graph: hide MOC nodes**: implement a `hideInGraph: true` frontmatter flag, propagate it through `contentIndex.tsx` (`ContentDetails`), and filter those nodes out in `graph.inline.ts`. Then set the flag on `MOC.md` and each `_FolderName.md`.
- [ ] **SubMOC tag links: show full prefixed label**: the tag links under section headers in `_Actors.md`, `_Standards.md`, `_Platforms.md`, `_Governance.md`, and `_Perspectives.md` currently display only the leaf node (e.g. `institute` instead of `type/institute`). Quartz strips the prefix when rendering inline hashtags. The current workaround uses wikilinks (`[[tags/type/institute|type/institute]]`) which render the full path as a clickable link but without tag-pill styling. To get pill styling with the full prefixed label requires a custom Quartz component.

---

## Structural enhancements

- [ ] **MOC.md**: add a "Computational neuroscience and reproducibility" structural axis (pending decision on `computational` domain above).
- [ ] **DASHBOARD.md**: keep Dataview queries current as the vault grows (see file).
- [ ] **Dataview documentation**: add a guide explaining how to use Dataview for node navigation and exploration. Should cover not just the coded query snippets but also how to run them in Obsidian (enabling the Dataview plugin, live preview vs reading mode), how to adapt queries for custom searches, and whether/how queries can be used outside Obsidian (e.g. in the published Quartz site, where Dataview does not render natively).

---

## Completed

<!-- Move finished items here with date -->
