# TODO

## Pending manual deletions (19 files — cannot delete via vault tool)

### Governance → Platforms (redirect stubs):
- `Governance/HAL.md`
- `Governance/Software Heritage.md`
- `Governance/OPIDoR.md`
- `Governance/RDMkit.md`
- `Governance/NIF.md`
- `Governance/OpenAIRE.md`
- `Governance/data.gouv.fr.md`
- `Governance/DataCite.md`
- `Governance/ORCID.md`
- `Governance/Health Data Hub.md`

### Governance → Actors (redirect stubs):
- `Governance/CATI.md`
- `Governance/CIC Neurosciences.md`
- `Governance/iCRIN.md`
- `Governance/Human Brain Project.md`

### Governance — removed/inactive node:
- `Governance/GO FAIR.md`

### Actors — renamed redirect stub:
- `Actors/OBI.md`

### Actors → Governance (moved):
- `Actors/OHDSI.md`
- `Actors/OME.md`
- `Actors/GA4GH.md`
- `Actors/INCF.md`

### Platforms — OneDrive sync artefact:
- `Platforms/Recherche Data Gouv-DESKTOP-PBEUQ0K.md`

### Governance → Actors (later batch):
- `Governance/Human Brain Project.md` (already listed above)

## Structural questions (resolved — see notes below)

### Should NCBI GEO be renamed to GEO?
**Decision: No.** The node filename and title stay as `NCBI GEO`. "GEO" alone is ambiguous outside the genomics community; "NCBI GEO" is the unambiguous, commonly used full name in publications and data policies. `GEO` is already present as an alias in the frontmatter, so `[[GEO]]` wikilinks will resolve correctly without renaming.

### Should INSDC have its own node?
**Decision: No — mention only.** INSDC (International Nucleotide Sequence Database Collaboration) is a coordination framework between three databases (NCBI SRA/GEO, ENA, DDBJ), not an actor or platform researchers interact with directly. It has no tools, access portal, or open science policy relevance beyond explaining why NCBI/ENA/DDBJ mirror each other. Adequately described inline in NCBI GEO and DDBJ nodes.

### Should ENA have its own node?
**Decision: Yes — stub node created.** ENA (European Nucleotide Archive) is a primary raw sequence archive and INSDC partner, distinct from EGA (controlled access). It is the mandatory destination for raw FASTQ/BAM/CRAM associated with EGA submissions, and is directly referenced in FASTQ, SAM-BAM-CRAM, and EGA nodes. A lightweight Platforms node is appropriate. Created at `Platforms/ENA.md`.

### Should EMBL-EBI have its own node?
**Decision: No — handled via EMBL node.** EMBL-EBI is a site of EMBL, not an independent legal entity. The existing `Actors/EMBL.md` node covers EMBL-EBI explicitly and lists all its databases. Creating a separate node would duplicate content and fragment the graph. Instead, add `EMBL-EBI` as an alias to the EMBL node so `[[EMBL-EBI]]` wikilinks resolve correctly.
