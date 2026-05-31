---
hideInGraph: true
tags:
  - type/perspective
  - domain/multimodal

---

# Sharing your data

Sharing a neuroscience dataset openly requires decisions at each stage of the research cycle: what consent to obtain, what format to use, where to deposit, and how to register the result so others can find and cite it. This perspective walks through those stages in order. For deeper coverage of standards and repositories by modality, see [[Neuroimaging]], [[Electrophysiology]], or [[Genomics and Single-Cell]]. For funder mandates and national platforms, see the relevant geographic perspective.

## Before you collect

Three things are worth establishing before data collection begins: participant consent, study registration, and a data management plan. Addressing them at the outset avoids constraints that are difficult or impossible to correct after the fact.

[[Open Brain Consent]] provides GDPR-compatible model informed consent forms designed specifically for neuroimaging and electrophysiology data from human participants. The forms explicitly allow open data sharing and have been reviewed against European data protection requirements. Consent obtained without an open-sharing clause cannot be retroactively revised, which makes this the step with the highest downstream cost if skipped.

Pre-registering a study design before data collection reduces publication bias and is increasingly recognised by journals and funders. [[OSF]] is the standard platform for pre-registration in non-clinical neuroscience research. For clinical trials, registration before first patient enrolment is a legal requirement: [[ClinicalTrials.gov]] is the primary global registry, and [[CTIS]] is mandatory for all trials conducted under EU clinical trials legislation.

Most research funders now require a data management plan specifying where data will be stored, how it will be described, and under what conditions it will be shared. The appropriate tool depends on the funder. ANR-funded researchers use [[OPIDoR]], aligned with the [[ANR Open Science Policy]]. Horizon Europe researchers follow the [[EC Open Science Policy]] DMP template. NIH-funded researchers follow the [[NIH Open Science Policy]] (effective 2023). DFG-funded researchers follow [[DFG Open Science]] requirements. Specifying the target repository in the DMP is straightforward if the repository is chosen early. See [[Study Registration and Data Management]] for more on DMPs and pre-registration as standalone topics.

## Formatting your data

The appropriate format is determined by the data modality.

For MRI, fMRI, and PET studies, data arrives from the scanner in [[DICOM]] format. The standard pathway for open sharing is to convert to [[NIfTI]] and then organise the dataset according to [[BIDS]] (Brain Imaging Data Structure). [[BIDS]] defines the folder hierarchy, file naming convention, and JSON sidecar metadata for the dataset and is required by most major neuroimaging repositories.

For EEG, MEG, and iEEG recordings, [[BIDS]] covers these modalities using [[EDF]] or [[BrainVision]] as the underlying file format depending on the recording system. [[HED]] (Hierarchical Event Descriptors) provides structured, machine-readable event annotation and integrates directly into BIDS metadata. It is applicable to any paradigm that produces time-stamped events and is strongly recommended regardless of modality.

For Neuropixels recordings, calcium imaging, tetrode arrays, and other invasive neurophysiology, [[NWB]] (Neurodata Without Borders) is the standard format. [[NWB]] is required for all submissions to [[DANDI Archive]] and is mandated for data from [[NIH BRAIN Initiative]]-funded projects. [[HED]] annotations are also supported within NWB.

## Choosing a repository

The right repository depends on modality, whether the data can be shared openly or requires controlled access, and any funder or institutional requirements.

For open neuroimaging data in [[BIDS]] format, [[OpenNeuro]] is the primary destination. It covers MRI, PET, EEG, MEG, and iEEG, validates BIDS compliance on upload, and releases data under CC0 or PDDL licences. For neuroimaging data from GDPR-constrained European studies where fully open release is not possible, [[Public-nEUro]] provides a GDPR-compliant open-access alternative in BIDS format. For open neurophysiology data in [[NWB]] format, [[DANDI Archive]] is the standard repository. [[G-Node]] is a well-established European alternative accepting both neuroimaging and electrophysiology data, with long-term preservation and GDPR-compliant storage.

When no domain-specific repository is specified by a funder or is appropriate for the data type, [[Zenodo]] accepts any file type, assigns a DOI via [[DataCite]], and is recommended for EU-funded projects. National repositories complement domain repositories in many countries. For country-specific deposit requirements and recommended national platforms, see the geographic perspective for your region. Use [[FAIRsharing]] or [[re3data]] to search for domain-specific repositories covering modalities not listed here.

For data that cannot be fully de-identified, a controlled-access repository is required. [[EGA]] covers human genomics and phenotypic data under European governance. [[NIMH Data Archive]] and [[dbGaP]] are the principal US controlled-access repositories for human subjects neuroscience data. [[LONI IDA]] hosts major neuroimaging cohort studies including [[ADNI]] and [[PPMI]].

## Depositing and registering

Deposit the dataset with complete metadata, including [[ORCID]] identifiers for all contributors. Most repositories assign a DOI via [[DataCite]] automatically on submission, making the dataset citable from the moment of deposit.

After depositing, register the dataset in [[FAIRsharing]] to link it to the standards it uses and make it findable alongside related repositories and policies. If the study was pre-registered, link the deposit record to the pre-registration entry in [[OSF]] or the relevant clinical trials registry. Include the repository DOI in a data availability statement in your paper. A statement saying only "data available on request" requires no actual deposit and routinely results in low retrieval rates. Publishers aligned with [[cOAlition S]] increasingly require a verified deposit DOI rather than a request-based statement.

For the provenance and reproducibility layer (open code, workflow tracking, and re-executable pipelines alongside your data), see [[Reproducibility and Provenance]].
