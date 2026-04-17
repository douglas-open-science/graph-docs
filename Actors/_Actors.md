---
type: MOC
tags:
  - MOC
dg-publish: true
---
# Actors

*[[MOC]]*

This index covers all organisational nodes in the graph: research institutes, international consortia, funding bodies, genomics organisations, bioimaging bodies, and [[Paris Brain Institute|ICM]]'s own internal platforms and core facilities. The central node of the entire graph is [[Paris Brain Institute]] (ICM), whose platforms and affiliations drive much of the network's topology.

---

## ICM — Paris Brain Institute and Core Facilities

- [[Banque ADN et Cellules]] — [[Paris Brain Institute|ICM]] DNA and cell biobank; [[IBiSA]]-labelled; [[BBMRI-ERIC]] partner; upstream source for [[iGENSEQ]]
- [[CATI]] — [[Paris Brain Institute|ICM]] neuroimaging data centre; multi-site MRI harmonisation, BIDS conversion, QC pipelines; [[France Life Imaging]] node
- [[CENIR]] — [[Paris Brain Institute|ICM]] neuroimaging centre; 3T MRI x2, PET-MRI, MEG; [[France Life Imaging]] node; data via [[CATI]]
- [[CIC Neurosciences]] — INSERM CIC-1422; Inserm/[[AP-HP]] clinical trial platform at Pitié-Salpêtrière; ~80 studies/year; [[ECRIN]] node via F-CRIN
- [[DAC]] — [[Paris Brain Institute|ICM]] Data Analysis Core; bioinformatics, statistics, FAIR workflows; [[IFB]]/[[OPIDoR]] interface
- [[iCRIN]] — [[Paris Brain Institute|ICM]] translational clinical research programme; 13 disease-area themes; backed by [[CIC Neurosciences]]
- [[iGENSEQ]] — [[Paris Brain Institute|ICM]] NGS platform; RNA-seq, scRNA-seq, WGS/WES; data to [[NCBI GEO]] / [[EGA]] / [[EVA]]
- [[Paris Brain Institute]] — ICM; central node of this graph; hosts [[CENIR]], [[CATI]], [[iGENSEQ]], [[DAC]], [[Banque ADN et Cellules]] and 5 other platforms

## Paris and French Peer Institutions

- [[CEA]] — French national research organisation; coordinates [[NeurATRIS]]; operates MIRCen (preclinical NHP/gene therapy), SHFJ (PET tracers), and NeuroSpin (ultra-high-field MRI)
- [[Institut Curie]] — PICT-IBiSA imaging platform; [[France BioImaging]] node; [[QUAREP-LiMi]] participation
- [[Institut de Myologie]] — international reference centre for neuromuscular diseases; co-located at Pitie-Salpetriere; founding [[NeurATRIS]] node
- [[Institut Pasteur]] — founding [[France BioImaging]] node; Icy software; strong open science policy (90% OA)
- [[Sorbonne Universite]] — founding governing member of [[Paris Brain Institute|ICM]]; Faculty of Medicine at Pitie-Salpetriere; strong open science policy

## CURE-ND Alliance Partners

- [[DZNE]] — German Centre for Neurodegenerative Diseases; [[CURE-ND]] founding partner; [[EBRAINS]] contributor; [[JPND]] participant
- [[Mission Lucidity]] — imec/KU Leuven/VIB/UZ Leuven neurotechnology consortium (Belgium); [[CURE-ND]] founding partner
- [[UK DRI]] — UK Dementia Research Institute; [[CURE-ND]] founding partner; [[JPND]]; FAIR data policy

## Neuroscience

- [[ADNI]] — Alzheimer's Disease Neuroimaging Initiative; multisite open clinical neuroimaging cohort
- [[Allen Institute for Brain Science]] — co-founded [[NWB]]; open-access brain atlases and electrophysiology datasets
- [[BICAN]] — BRAIN Initiative Cell Atlas Network; comprehensive multi-resolution mammalian brain cell atlas
- [[Brain-MINDS]] — Japan's AMED-funded brain mapping programme; open marmoset atlas; SRPBS dataset on [[OpenNeuro]]
- [[CONP]] — Canadian Open Neuroscience Platform; federated [[BIDS]] portal; DataLad backend
- [[Donders Institute]] — European open-data pioneer; FieldTrip toolbox; mandatory data sharing policy
- [[ENIGMA Consortium]] — federated meta-analysis across 45+ working groups; [[Paris Brain Institute|ICM]] participates
- [[Human Brain Project]] — EU Horizon Flagship (2013–2023); created [[EBRAINS]]; Julich Brain Atlas; [[openMINDS]]; [[Paris Brain Institute|ICM]] participant
- [[Human Connectome Project]] — landmark open MRI dataset; produced [[CIFTI]] format
- [[IBL]] — International Brain Laboratory; fully open data/code model; Brain Wide Map on [[DANDI Archive]]
- [[INCF]] — International Neuroinformatics Coordinating Facility; governs [[BIDS]], endorses [[NWB]]/[[HED]]/[[NIDM]]
- [[Mount Sinai Neuroscience]] — Friedman Brain Institute / Nash Family Dept; CommonMind + PsychENCODE lead site; [[ENIGMA Consortium]]
- [[NIH BRAIN Initiative]] — primary US funder of open neuroscience data infrastructure ([[DANDI Archive]], [[NWB]] mandate)
- [[Ontario Brain Institute]] — FAIR neuroinformatics platform [[Brain-CODE]]; [[CONP]] founding sponsor
- [[ReproNim]] — reproducibility tools ([[NIDM]], ReproIn, DataLad); NIH-funded
- [[The Florey]] — largest brain research institute in southern hemisphere (Melbourne); [[ENIGMA Consortium]]-Epilepsy; [[ARDC]] ecosystem
- [[TOSI]] — Tanenbaum Open Science Institute (Montreal); first institute to adopt open science as core value

## Genomics, Health Data and Informatics

- [[GA4GH]] — Global Alliance for Genomics and Health; governs [[VCF]], [[Phenopackets]], Beacon, DRS, DUO
- [[OHDSI]] — Observational Health Data Sciences and Informatics; maintains [[OMOP CDM]]; ATLAS, ACHILLES, HADES tools; 700M+ patient records globally; used by [[EDS AP-HP]] and [[Health Data Hub]]
- [[UK Biobank]] — 500,000 participants; 50,000+ brain MRI; genomics; RAP cloud platform

## Molecular Biology and Bioimaging

- [[EMBL]] — European Molecular Biology Laboratory; operates EMBL-EBI ([[EGA]], [[EVA]], [[IDR]], ENA, Ensembl)
- [[OME]] — Open Microscopy Environment; produces [[OME File Formats]] (OME-TIFF, OME-NGFF), Bio-Formats, [[OMERO]]

---

## Filtering

`type:` — `institute` | `consortium` | `initiative` | `biobank` | `facility`

`scope:` — `french` | `european` | `international`