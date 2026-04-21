---
dg-publish: false
publish: false
---

# TODO


Make node for Seurat - similar to Anndata

_Actors.md — a few issues. The "Molecular Biology" section contains only [[EMBL]] and its description is thin compared to what the full node now says. The "Genomics, Health Data and Informatics" section contains only [[UK Biobank]], which seems oddly placed — UK Biobank is a cohort/biobank, not really an informatics body. The ICM section is missing [[PRISME]] and [[ePHYS]] and [[HISTOMICS]] and other platforms that have their own entries in the Paris Brain Institute node, though those may be intentionally excluded as sub-platforms.

_Standards.md — good overall. The "Computational Neuroscience" section now has a single entry. Given we just removed computational as a domain, consider renaming it to "Computational and Systems Neuroscience" or simply folding NeuroML into the Neurophysiology section where it fits naturally (it's a format for neuron models that underpin electrophysiology simulation).

_Platforms.md — the "Neuroimaging Repositories" section conflates neuroimaging and neurophysiology repositories: [[DANDI Archive]] and [[EBRAINS]] are mixed in with [[OpenNeuro]] and [[NeuroVault]]. Given we now have separate MOC axes for neuroimaging and electrophysiology, this section could reflect that. Also the section title says "Neuroimaging Data Management" but DANDI is in "Neuroimaging Repositories" — the two are inconsistently divided.

_Governance.md — largely clean. One thing: [[France Génomique]] was just added but is currently listed between French Open Science Policy and French Research Infrastructures — it should be in the French Research Infrastructures section with the other national platforms.

The most impactful fixes are: move NeuroML in _Standards, restructure the first two sections of _Platforms, tighten _Actors, and fix France Génomique placement in _Governance. Shall I go ahead?go through it all, yes00:02You've hit your extra


## Pending tasks

~~remove em dashes from IDR text~~
~~add https://www.ebi.ac.uk/bioimage-archive/~~
~~update MOC and _Platforms.md for BioImage Archive~~

~~electrophysiology can be better represented in the MOC~~
~~Clarify sequencing "raw": fastQ, BAM?~~
~~Clarify what is stored at which repositories: fastQ, Bam, VCF~~
~~add link to GEO in FastQ node~~
~~add axis of cognition~~

---

## Style and consistency

### ~~Em dashes used as definition separators~~
~~Several nodes still use the `**Term** — explanation` bullet pattern prohibited by the README. All fixed.~~

### ~~Overview with two paragraphs~~
~~All overviews merged to single paragraphs.~~

### ~~Unverified or promotional claims~~
~~All superlatives and promotional language removed or softened.~~

### ~~EGA tags field is empty~~
~~Removed.~~

### ~~EOSC node is a stub~~
~~Overview expanded.~~

---

## Missing nodes

### Clearly missing, referenced multiple times
- ~~**INSDC**~~ — ~~no node created (see resolved decision). INSDC Partnership section removed from ENA; https://www.insdc.org now anchored in Resources of ENA, NCBI GEO, and DDBJ.~~
- ~~**BioStudies**~~ — ~~no node created (mention only). URL added inline in BioImage Archive, ELIXIR, and EMBL nodes with a brief description as a cross-archive study metadata database.~~
- ~~**France Génomique**~~ — ~~referenced in the Paris Brain Institute node (iGENSEQ is a member since 2022), no node exists.~~

### Potentially worth adding
- **ESFRI** — referenced as a parent body in Euro-BioImaging, ELIXIR, BBMRI-ERIC, and others, but has no node. A stub Governance node would clarify the ESFRI/ERIC distinction.
- ~~**Zenodo**~~ — ~~stub expanded to a full node.~~
- **DataLad** — mentioned in OpenNeuro, BIDS, CONP, and Neurobagel nodes as a core versioning tool, but has no node.
- **Bio-Formats** — mentioned in OMERO node, no node exists (could be a stub under Standards or Platforms).
- **Psych-DS** — a BIDS-inspired standard for behavioural datasets, currently nascent with no formal governance body and limited adoption. Worth revisiting when adoption grows.

---

## Structural issues

### ~~MOC not updated for BioImage Archive~~
~~The `_Platforms.md` sub-MOC and the Bioimaging section of `MOC.md` do not yet list [[BioImage Archive]]. Both should be updated.~~

### ~~EMBL node domain field~~
~~Reviewed: folder placement is correct (Actors, type: institute). Domain field (`genomics`, `bioimaging`, `multimodal`) accurately reflects EMBL's relevance to this vault. `computational` would misapply the term, which in this vocabulary refers to computational neuroscience. No change needed.~~

### ~~EGA tags field is empty~~
~~Removed.~~

### ~~EOSC node is a stub~~
~~Overview expanded.~~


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
