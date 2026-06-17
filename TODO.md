# TODO — Open Neuroscience Graph

## Overview of this file

Working notes for graph maintenance and growth. It holds only live, actionable, or parked-behind-a-trigger items. Finalized decisions are not kept here:

- The record of entities evaluated and **not** added as nodes (deferred and declined, with the test each failed and its reopen trigger) lives in the published candidate ledger, `content/Ledger.md`.
- Completed work is recorded in the git history and in the nodes themselves, not in a narrative log here.

See `CONTRIBUTING.md` for the editing workflow, pre-edit gate, link discipline, and accuracy standards. See `DATAVIEW.md` for live queries surfacing unverified nodes, empty Connections, and type mismatches.

### How to work on a node
1. Read `CONTRIBUTING.md` — load the pre-edit gate into working memory.
2. Read the node.
3. Identify claims needing verification (regulatory status, figures, governance relationships).
4. Search primary sources.
5. Draft edits and run through the pre-edit gate before submitting.
6. Add `verified: true` only if all information is verified from direct sources; ensure primary sources are in `## Resources`.

---

## TODO

- European rules on the definition of sensitive data outside of health?
- **FAIRsharing.** Submission made, identifier not yet assigned. Confirm the ID once issued and add it to the `index.md` Citing section alongside the existing Zenodo, bio.tools, and w3id entries.
- **Wikidata.** Create an item: `instance of` = website; `official website` = https://openneuroscience.org; `source code repository` = the GitLab URL; `DOI` = 10.5281/zenodo.20181900; `described at URL` = https://w3id.org/openneuroscience/graph.
- **Internet Archive.** Use Save Page Now on https://openneuroscience.org and on three to five canonical concept pages.
- **Zenodo record.** Update the description text and Related works field to use the confirmed path https://w3id.org/openneuroscience/graph (the record currently shows the older w3id.org/openneuroscience). Consider changing the resource type from Other to Software.
- **Publishing DCAT metadata.** The graph already carries DCAT relationships in prose (in node `## Connections` sections, e.g. [[Recherche Data Gouv]] `implements: [[DCAT]]`), so the catalogue structure exists in human-readable form. Think about whether and how to *emit* machine-harvestable DCAT (or schema.org / RO-Crate) for the graph itself, so it can be harvested by registries and discovery layers (EOSC, FAIRsharing, re3data) rather than only registered manually. Open question: generate a DCAT/RDF serialisation as a Quartz build step, or maintain a separate catalogue export. Decide before any claim that the graph is machine-harvestable; for now the registrations ([[FAIRsharing]] 8243, [[bio.tools]], w3id, Zenodo DOI) are the discoverability surface.
- **Belgium**. Create when a second non-programme Belgian node exists beyond [[Mission Lucidity]]. VIB would anchor it. Content: FWO open science policy, ELIXIR Belgium/VIB, NERF/Neuropixels, Mission Lucidity.
- **Canada** ([[OPC]]) — [[CONP]] and [[TOSI]] exist. Add a Canada section to the North America perspective when a third Canadian node is added (Tri-Agency the natural next step).
- **Computational perspective expansion** — Perspective exists. Next-expansion trigger: NEURON, NEST, or NetPyNE added as a simulation-engine node.
- **Global South / Africa expansion** — *carried from the harvested Africa audit, 2026-06.* The [[CAMERA]]/[[AfNiA]] cluster and the [[Global South]] Africa section exist. Remaining expansion work, none blocking, each actionable when sources surface:
  - Country breadth beyond Nigeria/South Africa is thin; search for non-Nigerian open neuroimaging datasets (Ghana, Ethiopia, South Africa) as AfNiA expands.
  - Reconfirm [[AfNiA]] live-access status before treating it as a live general repository rather than an emerging-archive initiative (one public release as of the 2026-06 check; sources still describe the aggregated repository in the future tense).
  - Francophone, Lusophone, and Arabic-language sources were under-represented in the v0.1 audit pass.
  - Refresh dated bibliometric figures (the ~0.36% combined-output figure) before any article use; the cleaner Scientific Data 2025 figure ("less than 1 percent of global research output") is already used in the perspective.
- **Scandinavia / Nordic** — Possible joint perspective instead of four thin national ones; Nordic open science is coordinated via NordForsk with a shared EBRAINS footprint. Decide when at least four Nordic nodes exist. Finland (FinnGen + FIMM/CSC) and an Iceland foothold (deCODE, if added) would be country subsections rather than standalone pages.
