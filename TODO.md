---
dg-publish: false
publish: false
---

# TODO

## Verification instructions

For each node: read it, search key claims against primary sources, fix errors, add `sources` to frontmatter, set `verified: true`. Check the box when done. Start each session by reading this file to find the first unchecked item.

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
   - ICM-centric sentences must not appear in non-ICM node body text — ICM connections belong in frontmatter tags or a specific Connections line only, never in prose descriptions of the entity itself
   - Wikilinks must represent direct relationships fitting the Link discipline taxonomy — thematic proximity, domain co-occurrence, shared workflows, and transitive connections are not grounds for a wikilink
   - Semicolons must not join independent clauses — use separate sentences
   - Em-dashes must not appear as parentheticals or list introducers in prose
8. Add `sources` field, set `verified: true`
9. Check off in TODO.md and move to next

---
## Pending tasks

- [x] update MOC and Platforms.md for BioImage Archive — already present in _Platforms.md
- [x] Consider removing EATRIS — keeping; it is a confirmed ESFRI ERIC and NeurATRIS's European parent
- [x] CNRS Open Science style issues — removed orphaned Standards Infrastructure and National Infrastructure bullet sections
- [x] ARDC section: Relevance to Neuroscience / ICM Context — removed in Tier 4 pass
- [x] Consider whether FAIR Principles should be in main MOC — added as opening sentence of Data description and discoverability section
- [x] Rewrite Paris Brain Institute as just another actor, with connection sections — converted Networks and Consortia to formal Connections section
### Tier 4 — Link discipline audit
*Pass over all nodes and remove or demote wikilinks that do not represent direct relationships as defined in the Link discipline section of `_templates/README.md`. This tier exists because the vault was built before the link discipline policy was formalised; existing nodes contain links added on the basis of thematic proximity, domain co-occurrence, shared workflows, ICM context, and transitive connections that do not meet the direct-relationship test.*

**Protocol for each node:**
1. Read the node
2. For every `[[wikilink]]` in the body and Connections section, apply the test: does this node have a direct relationship with the target fitting one of the types in the Link discipline table?
3. If yes: keep. If no: convert to plain text or remove the line
4. For Connections section lines: verify each has a relationship label from the controlled vocabulary. Remove lines that cannot be labelled.
5. Do not re-verify factual claims during this pass unless an error is obvious — this is a link audit, not a full re-verification

**Tier 4 scope — all nodes, roughly in order of link density:**

#### Standards
- [x] Standards/BIDS.md
- [x] Standards/NWB.md
- [x] Standards/OMOP CDM.md
- [x] Standards/HL7 FHIR.md
- [x] Standards/SNOMED CT.md
- [x] Standards/DICOM.md
- [x] Standards/AnnData.md
- [x] Standards/Seurat.md
- [x] Standards/FASTQ.md
- [x] Standards/SAM-BAM-CRAM.md
- [x] Standards/VCF.md
- [x] Standards/NIfTI.md
- [x] Standards/EDF.md
- [x] Standards/BrainVision.md
- [x] Standards/HED.md
- [x] Standards/NIDM.md
- [x] Standards/openMINDS.md
- [x] Standards/NeuroML.md
- [x] Standards/CIFTI.md
- [x] Standards/SPARC SDS.md
- [x] Standards/OME File Formats.md
- [x] Standards/REMBI.md
- [x] Standards/DCAT.md
- [x] Standards/Dublin Core.md
- [x] Standards/PROV-O.md
- [x] Standards/OBI.md
- [x] Standards/UBERON.md
- [x] Standards/ROR.md
- [x] Standards/ORCID.md
- [x] Standards/RRID.md
- [x] Standards/ICD-10.md
- [x] Standards/ICD-11.md
- [x] Standards/LOINC.md
- [x] Standards/SNOMED CT.md
- [x] Standards/RxNorm.md
- [x] Standards/ATC.md
- [x] Standards/MedDRA.md
- [x] Standards/CCAM.md
- [x] Standards/CDISC.md
- [x] Standards/openEHR.md
- [x] Standards/HPO.md
- [x] Standards/ORDO.md
- [x] Standards/MONDO.md
- [x] Standards/OMIM.md
- [x] Standards/NCIT.md
- [x] Standards/ChEBI.md
- [x] Standards/GO.md
- [x] Standards/NBO.md
- [x] Standards/ADO.md
- [x] Standards/Cell Ontology.md
- [x] Standards/Phenopackets.md
- [x] Standards/ERN Vocabularies.md
- [x] Standards/OSIRIS.md
- [x] Standards/ClinVar.md
- [x] Standards/MeSH.md
- [x] Standards/Cognitive Atlas.md
- [x] Standards/HED.md

#### Platforms
- [x] Platforms/OpenNeuro.md
- [x] Platforms/DANDI Archive.md
- [x] Platforms/EBRAINS.md
- [x] Platforms/EGA.md
- [x] Platforms/dbGaP.md
- [x] Platforms/OMERO.md
- [x] Platforms/IDR.md
- [x] Platforms/BioImage Archive.md
- [x] Platforms/Health Data Hub.md
- [x] Platforms/SNDS.md
- [x] Platforms/EDS AP-HP.md
- [x] Platforms/Zenodo.md
- [x] Platforms/HAL.md
- [x] Platforms/OPIDoR.md
- [x] Platforms/Recherche Data Gouv.md
- [x] Platforms/DataLad.md
- [x] Platforms/Bio-Formats.md
- [x] Platforms/Neurobagel.md
- [x] Platforms/LORIS.md
- [x] Platforms/XNAT.md
- [x] Platforms/BrainLife.io.md
- [x] Platforms/Brain-CODE.md
- [x] Platforms/Synapse AMP-AD.md
- [x] Platforms/NCBI GEO.md
- [x] Platforms/NeMO Archive.md
- [x] Platforms/ENA.md
- [x] Platforms/DDBJ.md
- [x] Platforms/EVA.md
- [x] Platforms/NeuroVault.md
- [x] Platforms/ClinicalTrials.gov.md
- [x] Platforms/CTIS.md
- [x] Platforms/VIVLI.md
- [x] Platforms/YODA Project.md
- [x] Platforms/REDCap.md
- [x] Platforms/CleanWEB.md
- [x] Platforms/i2b2.md
- [x] Platforms/OpenAIRE.md
- [x] Platforms/DataCite.md
- [x] Platforms/ORCID.md
- [x] Platforms/OSF.md
- [x] Platforms/Software Heritage.md
- [x] Platforms/RDMkit.md
- [x] Platforms/Preprint Servers.md
- [x] Platforms/NIF.md
- [x] Platforms/data.gouv.fr.md

#### Governance
- [x] Governance/ELIXIR.md
- [x] Governance/BBMRI-ERIC.md
- [x] Governance/EATRIS.md
- [x] Governance/ECRIN.md
- [x] Governance/Euro-BioImaging.md
- [x] Governance/EOSC.md
- [x] Governance/EOSC-Life.md
- [x] Governance/GA4GH.md
- [x] Governance/INCF.md
- [x] Governance/OHDSI.md
- [x] Governance/IHE.md
- [x] Governance/ESFRI.md
- [x] Governance/EHDS.md
- [x] Governance/EC Open Science Policy.md
- [x] Governance/UNESCO Open Science Recommendation.md
- [x] Governance/cOAlition S.md
- [x] Governance/FAIR Principles.md
- [x] Governance/RDA.md
- [x] Governance/ARDC.md
- [x] Governance/HDR UK.md
- [x] Governance/JPND.md
- [x] Governance/CURE-ND.md
- [x] Governance/LifeTime Initiative.md
- [x] Governance/France BioImaging.md
- [x] Governance/France Life Imaging.md
- [x] Governance/France Génomique.md
- [x] Governance/IFB.md
- [x] Governance/NeurATRIS.md
- [x] Governance/INBS.md
- [x] Governance/IBiSA.md
- [x] Governance/Huma-Num.md
- [x] Governance/ANS.md
- [x] Governance/AP-HP.md
- [x] Governance/CNIL.md
- [x] Governance/CoSO.md
- [x] Governance/Ouvrir la Science.md
- [x] Governance/ANR Open Science Policy.md
- [x] Governance/CNRS Open Science.md
- [x] Governance/Inserm Open Science.md
- [x] Governance/Barometre Science Ouverte.md
- [x] Governance/MUDIS4LS.md
- [x] Governance/GFRN.md
- [x] Governance/GT-GeDeM.md
- [x] Governance/RTmfm.md
- [x] Governance/TransCelerate.md
- [x] Governance/BIDS Steering Group.md
- [x] Governance/NWB Working Group.md
- [x] Governance/INCF Working Groups.md
- [x] Governance/OHBM Open Science SIG.md
- [x] Governance/OHDSI Clinical Trials Working Group.md
- [x] Governance/OBO Foundry.md
- [x] Governance/RDA Neuroscience IG.md
- [x] Governance/OME.md
- [x] Governance/QUAREP-LiMi.md
- [x] Governance/Euro-BioImaging.md
- [x] Governance/Code de la Sante Publique.md

#### Actors
- [x] Actors/Paris Brain Institute.md
- [x] Actors/DAC.md
- [x] Actors/CATI.md
- [x] Actors/CENIR.md
- [x] Actors/CIC Neurosciences.md
- [x] Actors/iCRIN.md
- [x] Actors/iGENSEQ.md
- [x] Actors/Banque ADN et Cellules.md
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

