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

- [ ] Include a reflection in the genomics perspective on non-human and non-identifying sample, including UK database for fastq files submission https://www.ebi.ac.uk/submission/ (ENA database) for counts : https://www.ebi.ac.uk/ena/browser/home, and in case of  multi-omics data: https://www.ebi.ac.uk/biosamples/submit; for Human sequencing data (Potentially identifiable human data): UK database https://ega-archive.org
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
