# TODO — Open Neuroscience Graph

## Overview of this file

Working notes for graph maintenance and growth. It holds only live, actionable, or parked-behind-a-trigger items. Finalized decisions are not kept here:

- The record of entities evaluated and **not** added as nodes (deferred and declined, with the test each failed and its reopen trigger) lives in `LEDGER.md` at the repository root, beside `CONTRIBUTING.md`.
- Completed work is recorded in the git history and in the nodes themselves, not in a narrative log here.
- Durable authoring rules and conventions live in `CONTRIBUTING.md`, not here. This file is only the open work queue.

See `CONTRIBUTING.md` for the editing workflow, pre-edit gate, link discipline, and accuracy standards. See `DATAVIEW.md` for live queries surfacing unverified nodes, verified-but-undated nodes, isolated (zero-outlink) nodes, and type mismatches.

### How to work on a node
1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory.
2. Read the node.
3. Identify claims needing verification (regulatory status, figures, governance relationships).
4. Search primary sources.
5. Draft edits and run through the pre-edit gate before submitting.
6. Add `verified: true` only if all information is verified from direct sources; ensure primary sources are in `## Resources`.

---

## Open items

- [ ] **EU4Health/Horizon EHDS-support project pool.** Several EU-funded joint actions and projects supporting EHDS implementation surfaced while researching [[TEHDAS]] (added 2026-07): Xt-EHR (EHR interoperability guidelines), QUANTUM (dataset quality/utility labelling), Label2Enable / LabelDigitalHealth Network (app quality labelling, coordinated by Leiden UMC), and POTENTIAL (EU digital identity pilot, health is one of six sectors). None currently generate a distinguishing edge to an existing vault node the way TEHDAS does (its OMOP CDM recommendation). Do not add any of these on "EU project relevant to EHDS" grounds alone, that is a precedent-test failure (Test 5): the admitted set would have to be all or none. Evaluate each independently only if and when it produces a specific, citable relationship to a vault node (e.g. a standard it recommends or governs), the same bar TEHDAS cleared.
- [ ] **Zenodo record w3id path.** On the Zenodo deposit, update the description text and Related works field to use the confirmed namespace https://w3id.org/openneuroscience/graph (the record currently shows the older https://w3id.org/openneuroscience). One-line consistency fix.
- [ ] **Per-node structured metadata (Target B).** Emit JSON-LD on every content page so each node is machine-readable as a typed entity with typed relations, as a Quartz build-time emitter plugin (not a `Head.tsx` extension) that walks the parsed node set. Per-node counterpart to the completed Target A (homepage `Dataset` block).

  Design is settled and signed off (2026-06): schema.org/Bioschemas not DCAT; a project-level shared vocabulary at `https://w3id.org/openneuroscience/vocab#` hoisted above the per-graph `…/graph` namespace; and three complete mapping tables (`type/`→`@type`, predicate→property, `domain/`→IRI with verified `skos:closeMatch` alignments). The full reasoning and the verified IRI table live in the git history of this file (and the mapping file once created); they are inputs to the build steps below, not open questions.

  **Remaining build steps:**
  1. Choose the mapping-file format (`vocabulary.yaml` in `content/`, or a dedicated `vocabulary/` folder) and create it as the single source of truth, populating type, predicate, and domain entries from the three signed-off mappings. This file prevents the vault and its machine vocabulary from drifting apart, and three artifacts generate from it, never hand-edited.
  2. Add the `/vocab` w3id redirect (second rule alongside the existing `/graph`) and the build step that publishes the served vocab document (OWL/JSON-LD) on every deploy.
  3. Write the emitter plugin against the mapping file: read frontmatter (`type/`, `domain/`, name, website, founded, status) and parsed `## Connections` predicates, write one `<script type="application/ld+json">` per content page, each node's `@id` its w3id URL under `…/graph/`. Skip `type/MOC` and `type/perspective` pages.
  4. Regenerate or CI-check [[Vocabulary]] against the mapping file so a term cannot ship in prose without being defined, aligned, and emitted.
  5. Validate sample pages of each type on validator.schema.org.

  Prerequisite for any claim that individual nodes are machine-harvestable.
- [ ] **Confirm the DFG bindingness reversal.** [[DFG Open Science]] previously said the 2019 Code of Conduct mandates data management plans and open access for all DFG-funded projects. The 2026 European Commission study on open access policies states the opposite, quoting DFG's own guidelines and website: the DFG requests and encourages open access, is not a cOAlition S member, and attaches no sanction to non-compliance, with the binding German mandate sitting in BMFTR project funding instead. The node and the [[Germany]] table now follow the study and `verified` is set to false. Confirm against dfg.de and the Code of Conduct itself, then restore the flag.
- [ ] **Mandates table for the remaining geographic perspectives.** The table is now a rule in `CONTRIBUTING.md`, and [[Netherlands]], [[Switzerland]] and [[Japan]] have been brought into line with [[France]], [[Germany]], [[Belgium]], [[Sweden]], [[Scandinavia]], [[United Kingdom]], [[North America]] and [[Europe]]. Two are still missing one. [[Australia]] has no Open Science Policy section at all, so it needs the ARC and NHMRC mandates sourced before a table can be written. [[Global South]] covers many countries at once, so decide whether it takes per-country tables like [[Scandinavia]] or stays prose.
- [ ] **Check the Belgium FWO row.** [[Belgium]] states that FWO joined [[cOAlition S]] and that its mandate is Plan S compliant. The 2026 European Commission study on open access policies describes FWO as applying a uniform maximum embargo of 12 months for both STM and SSH, which is not Plan S compliant, and does not name FWO as a cOAlition S member. The study's silence is not proof, so verify both claims against FWO's own policy before editing.
- [ ] **Europe PMC and PubMed Central: decide the category.** Both hold biomedical literature including funder-mandated neuroscience deposits ([[United Kingdom]] prose already names Europe PMC as the deposit target for Wellcome and MRC output, and PubMed Central is the designated repository of the [[NIH Open Science Policy]]), which puts them structurally in the same class as [[arXiv]], [[bioRxiv]] and [[medRxiv]], all of which are nodes. Admitting one raises the same question for the other and for any national biomedical literature repository (Test 5). Decide the class deliberately, one way or the other, rather than case by case; until then both stay as prose. Surfaced by the 2026 European Commission study on open access policies.
- [ ] **French national software forge.** The 2026-2029 action plan of the French Open Science Strategy commits to a national software forge for higher education and research as a sovereign alternative to proprietary forges. No name, operator, or launch date is given. Evaluate as a node, or record as prose in [[Ouvrir la Science]], once it is named and live, and settle its relationship to [[Software Heritage]] archiving at that point. Recorded in `LEDGER.md`.
- [ ] **French OSPO network.** The same plan targets five certified Open Source Programme Offices in French higher education and research. Reopen when the offices are identifiable and at least one carries an in-domain edge, for example an OSPO hosted by an institution already in the graph. Recorded in `LEDGER.md`.
- [ ] **CoSO expert groups and the research data college.** Annex 1 of the French Open Science Strategy (September 2026) describes three expert groups (Open Scholarly Publishing, Research Data, Source Code and Software) where [[CoSO]] previously described four thematic colleges, and states that the Europe and International and the Skills and Training groups ran only until 2024. The node now follows the annex. Confirm the current naming and remits against ouvrirlascience.fr, and check whether the Collège des Données de la Recherche named in [[France]] (trusted repositories) has been renamed, since that paragraph dates the trusted-repository list to April 2025.

- [ ] **Canada perspective section.** [[OPC]], [[CONP]], and [[TOSI]] exist. Add a Canada section to the North America perspective when a third Canadian node is added (Tri-Agency the natural next step).
- [ ] **Computational perspective expansion.** Perspective exists. Next-expansion trigger: NEURON, NEST, or NetPyNE added as a simulation-engine node.
- [ ] **Global South / Africa expansion** (carried from the harvested Africa audit, 2026-06). The [[CAMERA]]/[[AfNiA]] cluster and the [[Global South]] Africa section exist. None blocking, each actionable when sources surface: country breadth beyond Nigeria/South Africa is thin, so search for non-Nigerian open neuroimaging datasets (Ghana, Ethiopia, South Africa) as AfNiA expands; reconfirm [[AfNiA]] live-access status before treating it as a live general repository rather than an emerging-archive initiative (one public release as of the 2026-06 check; sources still describe the aggregated repository in the future tense); Francophone, Lusophone, and Arabic-language sources were under-represented in the v0.1 audit pass; refresh dated bibliometric figures (the ~0.36% combined-output figure) before any article use, the cleaner Scientific Data 2025 figure ("less than 1 percent of global research output") is already used in the perspective.

---

## Low priority / someday

Discoverability extras, not load-bearing and not blocking anything. Do if convenient.

- [ ] **Wikidata item.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20181900; `described at URL` = https://w3id.org/openneuroscience/graph.
- [ ] **Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.

---

## Working notes to preserve

Operational lore about working in this vault (not node-authoring rules, those live in `CONTRIBUTING.md`):

- `search_files` is unreliable for existence and absence checks. It has returned no-match for nodes that exist (e.g. NKI-RS, EPINOV) and, in the 2026-06 `multimodal` retirement, returned a clean no-match for a content substring while 30+ files still carried it. It is reliable for filename globs (`**/*.md`) but not for content-substring searches. Confirm a file's presence or absence with a directory listing and direct reads, or a local `grep -r` outside the MCP tool, never a failed `search_files`.
- The data-protection-authority set (CNIL, EDPB, BfDI, AP, FDPIC, ICO, IMY, OPC) and the DMP-tool set (OPIDoR, DMPTool, DMP Online, DSW) are models of internal consistency; use them as the reference template when reconciling messier clusters.
- Inline HTML comments documenting deliberate non-nodes (`ALBA Network.md` names FENS/SfN, `CIC Neurosciences.md` names Inserm) are good practice wherever prose names a load-bearing non-node.
