---
dg-publish: false
publish: false
---

# TODO

## Pending tasks

~~remove em dashes from IDR text~~
~~add https://www.ebi.ac.uk/bioimage-archive/~~

---

## Resolved structural decisions

### Should NCBI GEO be renamed to GEO?
**Decision: No.** The node filename and title stay as `NCBI GEO`. "GEO" alone is ambiguous outside the genomics community; "NCBI GEO" is the unambiguous, commonly used full name in publications and data policies. `GEO` is already present as an alias in the frontmatter, so `[[GEO]]` wikilinks resolve correctly without renaming.

### Should INSDC have its own node?
**Decision: No, mention only.** INSDC (International Nucleotide Sequence Database Collaboration) is a coordination framework between three databases (NCBI SRA/GEO, ENA, DDBJ), not an actor or platform researchers interact with directly. It has no tools, access portal, or open science policy relevance beyond explaining why NCBI/ENA/DDBJ mirror each other. Adequately described inline in the NCBI GEO and DDBJ nodes.

### Should ENA have its own node?
**Decision: Yes, stub node created.** ENA (European Nucleotide Archive) is a primary raw sequence archive and INSDC partner, distinct from EGA (controlled access). It is the mandatory destination for raw FASTQ/BAM/CRAM associated with EGA submissions, and is directly referenced in the FASTQ, SAM-BAM-CRAM, and EGA nodes. A lightweight Platforms node exists at `Platforms/ENA.md`.

### Should EMBL-EBI have its own node?
**Decision: No, handled via EMBL node.** EMBL-EBI is a site of EMBL, not an independent legal entity. The existing `Actors/EMBL.md` node covers EMBL-EBI explicitly and lists all its databases. Creating a separate node would duplicate content and fragment the graph. `EMBL-EBI` is an alias in the EMBL node so `[[EMBL-EBI]]` wikilinks resolve correctly.

### Node moves completed
- `Actors/OHDSI.md`, `Actors/OME.md`, `Actors/GA4GH.md`, `Actors/INCF.md` moved to `Governance/`
- All Governance redirect stubs for nodes moved to Platforms and Actors deleted
- `Actors/OBI.md` renamed redirect stub deleted
- `Governance/GO FAIR.md` removed (inactive node)
- `Platforms/Recherche Data Gouv-DESKTOP-PBEUQ0K.md` OneDrive sync artefact deleted
