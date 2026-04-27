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

update MOC and Platforms.md for BioImage Archive
Consider removoing EATRIS
ARDC section: Relevance to Neuroscience / ICM Context - should it not be removed or rephrased to remove ICM centricity?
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
- [ ] Standards/OMOP CDM.md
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
- [ ] Standards/SNOMED CT.md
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
- [ ] Platforms/i2b2.md
- [ ] Platforms/OpenAIRE.md
- [ ] Platforms/DataCite.md
- [ ] Platforms/ORCID.md
- [ ] Platforms/OSF.md
- [ ] Platforms/Software Heritage.md
- [ ] Platforms/RDMkit.md
- [ ] Platforms/Preprint Servers.md
- [ ] Platforms/NIF.md
- [ ] Platforms/data.gouv.fr.md

#### Governance
- [ ] Governance/ELIXIR.md
- [ ] Governance/BBMRI-ERIC.md
- [ ] Governance/EATRIS.md
- [ ] Governance/ECRIN.md
- [ ] Governance/Euro-BioImaging.md
- [ ] Governance/EOSC.md
- [ ] Governance/EOSC-Life.md
- [ ] Governance/GA4GH.md
- [ ] Governance/INCF.md
- [ ] Governance/OHDSI.md
- [ ] Governance/IHE.md
- [ ] Governance/ESFRI.md
- [ ] Governance/EHDS.md
- [ ] Governance/EC Open Science Policy.md
- [ ] Governance/UNESCO Open Science Recommendation.md
- [ ] Governance/cOAlition S.md
- [ ] Governance/FAIR Principles.md
- [ ] Governance/RDA.md
- [ ] Governance/ARDC.md
- [ ] Governance/HDR UK.md
- [ ] Governance/JPND.md
- [ ] Governance/CURE-ND.md
- [ ] Governance/LifeTime Initiative.md
- [ ] Governance/France BioImaging.md
- [ ] Governance/France Life Imaging.md
- [ ] Governance/France Génomique.md
- [ ] Governance/IFB.md
- [ ] Governance/NeurATRIS.md
- [ ] Governance/INBS.md
- [ ] Governance/IBiSA.md
- [ ] Governance/Huma-Num.md
- [ ] Governance/ANS.md
- [ ] Governance/AP-HP.md
- [ ] Governance/CNIL.md
- [ ] Governance/CoSO.md
- [ ] Governance/Ouvrir la Science.md
- [ ] Governance/ANR Open Science Policy.md
- [ ] Governance/CNRS Open Science.md
- [ ] Governance/Inserm Open Science.md
- [ ] Governance/Barometre Science Ouverte.md
- [ ] Governance/MUDIS4LS.md
- [ ] Governance/GFRN.md
- [ ] Governance/GT-GeDeM.md
- [ ] Governance/RTmfm.md
- [ ] Governance/TransCelerate.md
- [ ] Governance/BIDS Steering Group.md
- [ ] Governance/NWB Working Group.md
- [ ] Governance/INCF Working Groups.md
- [ ] Governance/OHBM Open Science SIG.md
- [ ] Governance/OHDSI Clinical Trials Working Group.md
- [ ] Governance/OBO Foundry.md
- [ ] Governance/RDA Neuroscience IG.md
- [ ] Governance/OME.md
- [ ] Governance/QUAREP-LiMi.md
- [ ] Governance/Euro-BioImaging.md
- [ ] Governance/Code de la Sante Publique.md

#### Actors
- [ ] Actors/Paris Brain Institute.md
- [ ] Actors/DAC.md
- [ ] Actors/CATI.md
- [ ] Actors/CENIR.md
- [ ] Actors/CIC Neurosciences.md
- [ ] Actors/iCRIN.md
- [ ] Actors/iGENSEQ.md
- [ ] Actors/Banque ADN et Cellules.md
- [ ] Actors/CEA.md
- [ ] Actors/Sorbonne Universite.md
- [ ] Actors/Institut Pasteur.md
- [ ] Actors/Institut Curie.md
- [ ] Actors/Institut de Myologie.md
- [ ] Actors/EMBL.md
- [ ] Actors/Allen Institute for Brain Science.md
- [ ] Actors/NIH BRAIN Initiative.md
- [ ] Actors/Human Connectome Project.md
- [ ] Actors/Human Brain Project.md
- [ ] Actors/ADNI.md
- [ ] Actors/UK Biobank.md
- [ ] Actors/UK DRI.md
- [ ] Actors/DZNE.md
- [ ] Actors/Donders Institute.md
- [ ] Actors/The Florey.md
- [ ] Actors/IBL.md
- [ ] Actors/ENIGMA Consortium.md
- [ ] Actors/BICAN.md
- [ ] Actors/Brain-MINDS.md
- [ ] Actors/ReproNim.md
- [ ] Actors/CONP.md
- [ ] Actors/Ontario Brain Institute.md
- [ ] Actors/Mount Sinai Neuroscience.md
- [ ] Actors/Mission Lucidity.md
- [ ] Actors/TOSI.md

