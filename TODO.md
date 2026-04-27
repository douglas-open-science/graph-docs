---
dg-publish: false
publish: false
---

# TODO

## Verification log

Work through tiers in order. For each node: read it, search key claims against primary sources, fix errors, add `sources` to frontmatter, set `verified: true`. Check the box when done. Start each session by reading this file to find the first unchecked item.

**Session protocol:**
1. Read `TODO.md` — find first unchecked node in current tier
2. Read `_templates/README.md` — load the pre-edit gate into working memory
3. Read the node
4. Identify claims needing verification (regulatory status, figures, governance)
5. Search primary sources
6. Draft edits — before submitting each `edit_file` call, run through the pre-edit gate: scan for `—` in prose, `**Term** —` pattern, bullet lists in descriptive sections, split overviews, excess bold, software tools treated as vault entities, and sentence structure (semicolons joining clauses, em-dashes as parentheticals)
7. Submit only if all gate checks pass; in particular:
   - Plausibility is not verification — every claim must trace to a primary source independently consulted for that node, not inferred from other vault nodes
   - Specific facts (formats, submission requirements, counts, dates, governance relationships) must be verified from a primary source, not asserted from memory or inference — if uncertain, hedge ("typically", "commonly") or omit and flag
   - Software tools (libraries, converters, pipelines, viewers) must not appear as bolded terms, wikilinks, or `sources` entries — plain-text contextual mentions are fine
   - Semicolons must not join independent clauses — use separate sentences
   - Em-dashes must not appear as parentheticals or list introducers in prose
8. Add `sources` field, set `verified: true`
9. Check off in TODO.md and move to next

**Already verified in this working session (April 2026):** SNDS, Health Data Hub, EHDS, HL7 FHIR, OMOP CDM, SNOMED CT, FAIR Principles, ANS, Code de la Sante Publique, ICD-10, CCAM, ATC

---

### Tier 1 — Governance, legal, health/clinical standards (verify first)
*These nodes make regulatory, legal, or governance claims where errors have real-world consequences.*

#### Already verified
- [x] Platforms/SNDS.md
- [x] Platforms/Health Data Hub.md
- [x] Governance/EHDS.md
- [x] Standards/HL7 FHIR.md
- [x] Standards/OMOP CDM.md
- [x] Standards/SNOMED CT.md
- [x] Governance/FAIR Principles.md
- [x] Governance/ANS.md
- [x] Governance/Code de la Sante Publique.md
- [x] Standards/ICD-10.md
- [x] Standards/CCAM.md
- [x] Standards/ATC.md

#### Governance — French regulatory and health bodies
- [x] Governance/CNIL.md
- [x] Governance/AP-HP.md
- [x] Platforms/EDS AP-HP.md
- [x] Governance/NeurATRIS.md *(standards claims need re-verification in next session)*
- [x] Governance/INBS.md
- [x] Governance/France Life Imaging.md
- [x] Governance/France BioImaging.md
- [x] Governance/France Génomique.md
- [x] Governance/Inserm Open Science.md
- [x] Governance/ANR Open Science Policy.md
- [x] Governance/CNRS Open Science.md
- [x] Governance/CoSO.md
- [x] Governance/Ouvrir la Science.md
- [x] Governance/Barometre Science Ouverte.md
- [x] Governance/IBiSA.md
- [x] Governance/IFB.md *(factual verification still needed — style fixed, verified:false)*
- [x] Governance/Huma-Num.md *(factual verification still needed — style fixed, verified:false)*
- [x] Governance/ARDC.md *(factual verification still needed — style fixed, verified:false)*

#### Governance — European and international health/research infrastructure
- [x] Governance/BBMRI-ERIC.md
- [x] Governance/ECRIN.md
- [x] Governance/EATRIS.md
- [x] Governance/ELIXIR.md
- [x] Governance/EOSC.md
- [x] Governance/EOSC-Life.md
- [x] Governance/GA4GH.md
- [x] Governance/INCF.md
- [x] Governance/OHDSI.md
- [x] Governance/IHE.md
- [x] Governance/HDR UK.md *(key programme claims not verified against primary source)*
- [x] Governance/JPND.md
- [x] Governance/LifeTime Initiative.md
- [x] Governance/MUDIS4LS.md
- [x] Governance/EC Open Science Policy.md
- [x] Governance/UNESCO Open Science Recommendation.md
- [x] Governance/cOAlition S.md
- [x] Governance/GFRN.md
- [x] Governance/GT-GeDeM.md
- [x] Governance/RTmfm.md
- [x] Governance/CURE-ND.md
- [x] Governance/TransCelerate.md
- [x] Governance/YODA Project.md

#### Standards — Clinical health terminologies and data models
- [x] Standards/ICD-11.md
- [x] Standards/LOINC.md
- [x] Standards/MedDRA.md
- [x] Standards/RxNorm.md
- [x] Standards/CDISC.md
- [x] Standards/openEHR.md
- [ ] Standards/HL7 FHIR.md *(done above)*
- [ ] Standards/OMOP CDM.md *(done above)*
- [ ] Standards/SNOMED CT.md *(done above)*
- [x] Standards/ORDO.md
- [x] Standards/HPO.md
- [x] Standards/MONDO.md
- [x] Standards/OSIRIS.md
- [x] Standards/ERN Vocabularies.md
- [x] Standards/Phenopackets.md
- [x] Standards/OBI.md

#### Platforms — Access-regulated or governance-heavy
- [x] Platforms/EGA.md
- [x] Platforms/dbGaP.md
- [x] Platforms/EBRAINS.md
- [x] Platforms/DANDI Archive.md
- [x] Platforms/OpenNeuro.md
- [ ] Platforms/Health Data Hub.md *(done above)*
- [ ] Platforms/SNDS.md *(done above)*
- [x] Platforms/ClinicalTrials.gov.md
- [x] Platforms/CTIS.md
- [x] Platforms/VIVLI.md
- [x] Platforms/Zenodo.md
- [x] Platforms/HAL.md
- [x] Platforms/OPIDoR.md
- [x] Platforms/Recherche Data Gouv.md
- [x] Platforms/data.gouv.fr.md
- [ ] Platforms/SNDS.md *(done above)*
- [ ] Platforms/Health Data Hub.md *(done above)*
- [x] Platforms/i2b2.md
- [x] Platforms/LORIS.md

---

### Tier 2 — Technical standards and format specifications
*Claims are about content and structure; errors tend to be minor (wrong version, concept count). Lower risk but still worth a pass.*

#### Neuroimaging and electrophysiology formats
- [x] Standards/BIDS.md
- [x] Standards/NIfTI.md
- [x] Standards/DICOM.md
- [x] Standards/NWB.md
- [x] Standards/EDF.md
- [x] Standards/BrainVision.md
- [x] Standards/CIFTI.md
- [x] Standards/NeuroML.md
- [x] Standards/HED.md
- [x] Standards/NIDM.md
- [x] Standards/openMINDS.md

#### Genomics and molecular formats
- [x] Standards/VCF.md
- [x] Standards/SAM-BAM-CRAM.md
- [x] Standards/FASTQ.md
- [x] Standards/AnnData.md
- [x] Standards/ClinVar.md
- [x] Standards/OMIM.md
- [x] Standards/NCIT.md

#### Metadata and ontology standards
- [x] Standards/DCAT.md
- [x] Standards/Dublin Core.md
- [x] Standards/PROV-O.md
- [x] Standards/ROR.md
- [x] Standards/RRID.md
- [x] Standards/GO.md
- [x] Standards/ChEBI.md
- [x] Standards/NBO.md
- [x] Standards/ADO.md
- [x] Standards/Cell Ontology.md
- [x] Standards/UBERON.md
- [x] Standards/Cognitive Atlas.md
- [x] Standards/SPARC SDS.md
- [x] Standards/REMBI.md
- [x] Standards/MeSH.md

#### Imaging-specific
- [x] Standards/OME File Formats.md
- [x] Platforms/OMERO.md
- [x] Platforms/IDR.md
- [x] Platforms/BioImage Archive.md

#### Other platforms
- [x] Platforms/XNAT.md
- [x] Platforms/REDCap.md
- [x] Platforms/NCBI GEO.md
- [x] Platforms/NeMO Archive.md
- [x] Platforms/NeuroVault.md
- [x] Platforms/BrainLife.io.md
- [x] Platforms/Brain-CODE.md
- [x] Platforms/OpenAIRE.md
- [x] Platforms/DataCite.md
- [x] Platforms/ORCID.md
- [x] Platforms/OSF.md
- [x] Platforms/Software Heritage.md
- [x] Platforms/RDMkit.md
- [x] Platforms/Preprint Servers.md
- [x] Platforms/Neurobagel.md
- [x] Platforms/Synapse AMP-AD.md
- [x] Platforms/DDBJ.md
- [x] Platforms/EVA.md
- [x] Platforms/NIF.md
- [x] Platforms/CleanWEB.md
- [x] Platforms/ENA.md

#### Governance — Working groups and lighter bodies
- [x] Governance/BIDS Steering Group.md
- [x] Governance/NWB Working Group.md
- [x] Governance/INCF Working Groups.md
- [x] Governance/OHBM Open Science SIG.md
- [x] Governance/OHDSI Clinical Trials Working Group.md
- [x] Governance/OBO Foundry.md
- [x] Governance/RDA.md
- [x] Governance/RDA Neuroscience IG.md
- [x] Governance/OME.md
- [x] Governance/Euro-BioImaging.md
- [x] Governance/QUAREP-LiMi.md

---

### Tier 3 — Actors / research institutes
*Mostly stable facts (founding year, location, mission). Verify by spot-checking the institute website. Focus on any quantitative claims or governance statements.*

- [x] Actors/Paris Brain Institute.md
- [x] Actors/DAC.md
- [x] Actors/CATI.md
- [x] Actors/CENIR.md
- [x] Actors/CIC Neurosciences.md
- [x] Actors/Banque ADN et Cellules.md
- [x] Actors/iGENSEQ.md
- [x] Actors/iCRIN.md
- [x] Actors/CEA.md
- [x] Actors/Sorbonne Universite.md
- [x] Actors/Institut Pasteur.md
- [x] Actors/Institut Curie.md
- [x] Actors/Institut de Myologie.md
- [x] Actors/EMBL.md
- [x] Actors/Allen Institute for Brain Science.md
- [x] Actors/NIH BRAIN Initiative.md
- [x] Actors/Human Connectome Project.md
- [x] Actors/Human Brain Project.md
- [x] Actors/ADNI.md
- [x] Actors/UK Biobank.md
- [x] Actors/UK DRI.md
- [x] Actors/DZNE.md
- [x] Actors/Donders Institute.md
- [x] Actors/The Florey.md
- [x] Actors/IBL.md
- [x] Actors/ENIGMA Consortium.md
- [x] Actors/BICAN.md
- [x] Actors/Brain-MINDS.md
- [x] Actors/ReproNim.md
- [x] Actors/CONP.md
- [x] Actors/Ontario Brain Institute.md
- [x] Actors/Mount Sinai Neuroscience.md
- [x] Actors/Mission Lucidity.md
- [x] Actors/TOSI.md

---


Make node for Seurat - similar to Anndata
Consider remove EATRIS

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
