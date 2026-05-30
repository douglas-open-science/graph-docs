---
hideInGraph: true
tags:
  - type/perspective
  - domain/electrophysiology

---

# Electrophysiology

## Standards and formats

[[NWB]] (Neurodata Without Borders) and [[BIDS]] together form the open data infrastructure for electrophysiology. [[BIDS]] organises EEG, MEG, and iEEG datasets using [[EDF]] and [[BrainVision]] as standardised file formats. [[NWB]] provides a richer single-file format for neurophysiology recordings including spike trains, LFP, calcium imaging, and behaviour, and is the mandated format for data from [[NIH BRAIN Initiative]]-funded projects.

## Tools and annotation

[[HED]] (Hierarchical Event Descriptors) provides structured event annotation applicable to any paradigm producing time-stamped events, and is integrated with both [[BIDS]] and [[NWB]]. [[Neo]] is an open-source Python object model and I/O library for reading electrophysiology data across a wide range of proprietary and open formats, enabling interoperability across recording systems.

## Data archives

[[DANDI Archive]] is the principal open archive for [[NWB]]-formatted neurophysiology data, funded by the [[NIH BRAIN Initiative]] and the Simons Foundation. [[G-Node]] (German Neuroinformatics Node), hosted at LMU Munich, is the German national repository for electrophysiology and neuroimaging data, offering GDPR-compliant long-term storage.

## Notable open datasets

The [[IBL]] (International Brain Laboratory) produces open large-scale electrophysiology data archived on [[DANDI Archive]] in [[NWB]] format, covering Neuropixels recordings from standardised decision-making tasks across multiple brain regions. The [[Allen Institute for Brain Science]] produces landmark open datasets including the MindScope Neuropixels series, also deposited in [[DANDI Archive]].

## Community initiatives

[[EEG101]] (COST Action CA24148) is a European network launched in 2025 to standardise EEG reporting, build curated [[BIDS]]-compliant datasets, and develop shared open-science infrastructure for EEG research across Europe and beyond.

## Clinical electrophysiology

SEEG (stereoelectroencephalography) is the invasive electrophysiology modality at the centre of the [[EPINOV]] clinical trial and the [[Virtual Brain Twin]] project. In both, personalised whole-brain simulation models are driven by individual patients' SEEG recordings to localise epileptogenic zones and predict surgical outcomes, creating a direct pipeline from clinical electrophysiology data to open computational brain models deposited on [[EBRAINS]].

For a step-by-step guide to formatting and depositing electrophysiology data, see [[Sharing your data]].
