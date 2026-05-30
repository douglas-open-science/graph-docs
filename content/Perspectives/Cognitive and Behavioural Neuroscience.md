---
hideInGraph: true
tags:
  - type/perspective
  - domain/behavior

---

# Cognitive and Behavioural Neuroscience

Cognitive and behavioural neuroscience spans an exceptionally broad range of experimental paradigms, from reaction time and decision-making tasks to naturalistic viewing, language processing, and longitudinal developmental studies. Its open data ecosystem has developed a rich set of complementary vocabularies, annotation tools, and repositories that increasingly align with [[BIDS]] and [[NWB]] to support interoperability with neural recording datasets.

## Vocabularies

[[Cognitive Atlas]] provides a controlled vocabulary of cognitive processes and experimental tasks, establishing a shared language for describing what participants do in neuroscience experiments. [[NBO]] (Neurobehavior Ontology) covers behavioural and neurological phenotypes across species, making it particularly useful for cross-species comparisons and for describing behavioural deficits in clinical or animal model contexts.

## Event annotation

[[HED]] (Hierarchical Event Descriptors) provides structured, machine-readable annotation at the trial level, applicable to any paradigm producing time-stamped events. It is integrated with both [[BIDS]] and [[NWB]], making it the primary bridge between behavioural task structure and neural recordings across modalities.

## Open datasets

Several large openly shared datasets have shaped experimental design and analysis practices in the field. The [Natural Scenes Dataset](https://naturalscenesdataset.org) (NSD) is a large-scale fMRI study in which eight participants each viewed around 10,000 natural images across multiple sessions, providing dense neural representations of visual objects alongside full behavioural design information. It is available in [[BIDS]] format on [[OpenNeuro]]. The [THINGS-EEG](https://things-initiative.org) series pairs electroencephalography recordings with images from the THINGS object concept database, giving open access to neural responses to a structured set of object images. These datasets are also deposited on [[OpenNeuro]]. The [[Human Connectome Project]] includes an extensive behavioural battery covering cognitive, emotional, and personality measures alongside its neuroimaging data, openly available alongside the imaging datasets. More broadly, [[OpenNeuro]] hosts hundreds of datasets with full behavioural sidecar files in [[BIDS]] format, covering trial-level measurements such as reaction times, accuracy, and confidence ratings alongside EEG, fMRI, and MEG recordings.

## Findability

Cognitive and behavioural datasets are harder to find than neuroimaging or genomics data because standardisation is less advanced and deposition is more scattered. Datasets that accompany neural recordings are increasingly discoverable through [[OpenNeuro]]'s task metadata search, which indexes [[BIDS]] event and sidecar files and allows filtering by task name and paradigm type. Stand-alone behavioural datasets deposited on [[OSF]] or [[Zenodo]] are harder to locate because they lack the structured metadata that BIDS provides for neural recording datasets.

[[Neurosynth]] provides a partial solution for neuroimaging-associated behavioural data, enabling semantic search across thousands of fMRI publications by mapping activation coordinates to [[Cognitive Atlas]] terms. This makes the cognitive literature searchable by construct rather than by keyword. For purely behavioural data without neural recordings, no equivalent discovery infrastructure yet exists.

Structured event annotation using [[HED]] improves downstream findability by making the behavioural content of a study machine-readable at the trial level. The BIDS-Behavior extension under development would bring a consistent metadata schema to stand-alone behavioural datasets, enabling the kind of structured discovery that [[OpenNeuro]] provides for imaging data.

## Task design and experiment sharing

Local experiment creation tools such as [[OpenSesame]] and [jsPsych](https://www.jspsych.org) allow researchers to build and run behavioural tasks in laboratory and web-based environments. [[OpenSesame]]'s OSWeb component is specifically designed for online deployment via [[JATOS]], providing a fully open-source pipeline from experiment design through data collection. Proprietary online platforms such as [Gorilla](https://gorilla.sc) offer similar functionality as commercial services. Paradigm code deposited on [[OSF]] alongside pre-registration entries is an increasingly standard practice, and [[Cognitive Atlas]] provides a semantic bridge between deposited task designs and the published activation literature aggregated by [[Neurosynth]].

## Repositories and standardisation

[[Neurosynth]] operationalises the [[Cognitive Atlas]] link at scale, mapping activation coordinates from thousands of fMRI publications to cognitive terms and enabling large-scale automated meta-analysis of the functional neuroimaging literature. [[ANC]] (Austrian NeuroCloud) is a dedicated open repository for neurocognitive research data built around [[BIDS]] and [[HED]], and participates in [[Neurobagel]] federated search as the first official European Neurobagel node.

Unlike neuroimaging and electrophysiology, cognitive and behavioural neuroscience does not yet have a domain-wide standard for purely behavioural datasets without accompanying neural recordings. The BIDS-Behavior extension proposal is under active community development and aims to define a standard folder structure and metadata format for stand-alone behavioural data, bringing this domain fully into the BIDS ecosystem. Until that extension is finalised, [[HED]] serves as the primary structured annotation layer for event-level behavioural data across formats. [[BIDS]] already covers behavioural data that accompanies neural recordings.

For the neuroimaging and electrophysiology datasets that pair neural recordings with rich behavioural designs, see [[Neuroimaging]] and [[Electrophysiology]]. For a step-by-step guide to formatting and depositing a dataset with behavioural components, see [[Sharing your data]].
