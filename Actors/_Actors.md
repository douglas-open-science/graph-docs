---
type: MOC
tags:
  - MOC
dg-publish: true
---
# Actors

*[[MOC]]*

This index covers all organisational nodes in the graph: research institutes, international consortia, funding bodies, genomics organisations, bioimaging bodies, and [[Paris Brain Institute]]'s own internal platforms and core facilities. The central node of the entire graph is [[Paris Brain Institute]] (ICM), whose platforms and affiliations drive much of the network's topology.

## ICM — Paris Brain Institute and Core Facilities

- [[Banque ADN et Cellules]] is the [[Paris Brain Institute]] DNA and cell biobank. It holds the IBiSA label, participates in [[BBMRI-ERIC]], and is the upstream source for [[iGENSEQ]].
- [[CATI]] is the [[Paris Brain Institute]] neuroimaging data centre. It provides multi-site MRI harmonisation, BIDS conversion, and QC pipelines, and is a [[France Life Imaging]] node.
- [[CENIR]] is the [[Paris Brain Institute]] neuroimaging centre, equipped with two 3T MRI scanners, a PET-MRI, and a MEG system. It is a [[France Life Imaging]] node and its multisite cohort data passes through [[CATI]].
- [[CIC Neurosciences]] (INSERM CIC-1422) is the Inserm and [[AP-HP]] clinical trial platform at Pitié-Salpêtrière. It runs approximately 80 studies per year and is an [[ECRIN]] node via F-CRIN.
- [[DAC]] is the [[Paris Brain Institute]] Data Analysis Core, providing bioinformatics, statistical analysis, and FAIR data workflows. It is the primary interface with [[IFB]] and [[OPIDoR]].
- [[iCRIN]] is the [[Paris Brain Institute]] translational clinical research programme, organised around 13 disease-area themes and backed operationally by [[CIC Neurosciences]].
- [[iGENSEQ]] is the [[Paris Brain Institute]] NGS platform offering RNA-seq, scRNA-seq, WGS, and WES. Data is deposited in [[NCBI GEO]] (open) or [[EGA]] and [[EVA]] (controlled access).
- [[Paris Brain Institute]] (ICM) is the central node of this graph. It hosts [[CENIR]], [[CATI]], [[iGENSEQ]], [[DAC]], [[Banque ADN et Cellules]], and five other core platforms.

## Paris and French Peer Institutions

- [[CEA]] is the French national research organisation that coordinates [[NeurATRIS]] and operates MIRCen (preclinical NHP and gene therapy), SHFJ (PET tracers), and NeuroSpin (ultra-high-field MRI).
- [[Institut Curie]] hosts the PICT-IBiSA imaging platform, a [[France BioImaging]] node that participates in [[QUAREP-LiMi]].
- [[Institut de Myologie]] is the international reference centre for neuromuscular diseases, co-located at Pitié-Salpêtrière and a founding node of [[NeurATRIS]].
- [[Institut Pasteur]] is a founding [[France BioImaging]] node, home to the Icy bioimage analysis software, and maintains a strong open science policy with over 90% open access publication rate.
- [[Sorbonne Universite]] is a founding governing member of [[Paris Brain Institute]] and hosts the Faculty of Medicine at Pitié-Salpêtrière, providing the academic affiliation for all ICM research staff.

## CURE-ND Alliance Partners

- [[DZNE]] (German Centre for Neurodegenerative Diseases) is a founding partner of [[CURE-ND]], an active contributor to [[EBRAINS]], and a participant in [[JPND]].
- [[Mission Lucidity]] is the imec/KU Leuven/VIB/UZ Leuven neurotechnology consortium in Belgium and a founding partner of [[CURE-ND]].
- [[UK DRI]] (UK Dementia Research Institute) is a founding partner of [[CURE-ND]] and participates in [[JPND]] with a strong FAIR data policy.

## Neuroscience

- [[ADNI]] (Alzheimer's Disease Neuroimaging Initiative) is a multisite open clinical neuroimaging cohort covering the full Alzheimer's disease spectrum.
- [[Allen Institute for Brain Science]] co-founded [[NWB]] and produces open-access brain atlases and large-scale electrophysiology datasets archived on [[DANDI Archive]].
- [[BICAN]] (BRAIN Initiative Cell Atlas Network) is building a comprehensive multi-resolution mammalian brain cell atlas.
- [[Brain-MINDS]] is the Japan AMED-funded brain mapping programme producing an open marmoset atlas, with its SRPBS dataset available on [[OpenNeuro]].
- [[CONP]] (Canadian Open Neuroscience Platform) provides a federated [[BIDS]] data portal with a DataLad backend.
- [[Donders Institute]] is a European open-data pioneer with a mandatory data sharing policy and the home of the FieldTrip MEG/EEG analysis toolbox.
- [[ENIGMA Consortium]] conducts federated neuroimaging meta-analysis across more than 45 working groups. [[Paris Brain Institute]] participates in several of these.
- [[Human Brain Project]] was the EU Horizon Flagship project (2013–2023) that created [[EBRAINS]], the Julich Brain Atlas, and [[openMINDS]]. [[Paris Brain Institute]] was a participant.
- [[Human Connectome Project]] produced a landmark open MRI dataset and developed the [[CIFTI]] format.
- [[IBL]] (International Brain Laboratory) operates a fully open data and code model, with its Brain Wide Map dataset archived on [[DANDI Archive]].
- [[INCF]] (International Neuroinformatics Coordinating Facility) governs [[BIDS]] and endorses [[NWB]], [[HED]], and [[NIDM]].
- [[Mount Sinai Neuroscience]] (Friedman Brain Institute) is the lead site for CommonMind and PsychENCODE and a major contributor to [[ENIGMA Consortium]].
- [[NIH BRAIN Initiative]] is the primary US funder of open neuroscience data infrastructure, including [[DANDI Archive]] and the [[NWB]] data sharing mandate.
- [[Ontario Brain Institute]] operates the FAIR neuroinformatics platform [[Brain-CODE]] and is a founding sponsor of [[CONP]].
- [[ReproNim]] develops reproducibility tools including [[NIDM]], ReproIn, and DataLad, funded by NIH.
- [[The Florey]] is the largest brain research institute in the southern hemisphere (Melbourne), participates in ENIGMA-Epilepsy, and operates within the [[ARDC]] ecosystem.
- [[TOSI]] (Tanenbaum Open Science Institute, Montreal) was the first research institute to adopt open science as a founding institutional value.

## Genomics, Health Data and Informatics

- [[GA4GH]] (Global Alliance for Genomics and Health) governs [[VCF]], [[Phenopackets]], Beacon, DRS, and DUO.
- [[OHDSI]] (Observational Health Data Sciences and Informatics) maintains [[OMOP CDM]] and provides the ATLAS, ACHILLES, and HADES tools across a network of 700 million patient records. Both [[EDS AP-HP]] and [[Health Data Hub]] use OHDSI infrastructure.
- [[UK Biobank]] provides data from 500,000 participants including brain MRI for over 50,000, genomics, and linked NHS records, accessible via the Research Analysis Platform.

## Molecular Biology and Bioimaging

- [[EMBL]] (European Molecular Biology Laboratory) operates EMBL-EBI, which hosts [[EGA]], [[EVA]], [[IDR]], ENA, and Ensembl.
- [[OME]] (Open Microscopy Environment) produces [[OME File Formats]] (OME-TIFF and OME-NGFF), Bio-Formats, and [[OMERO]].

## Filtering

`type:` — `institute` | `consortium` | `initiative` | `biobank` | `facility`

`scope:` — `french` | `european` | `international`
