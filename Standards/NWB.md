---
name: Neurodata Without Borders
aliases:
  - NWB
  - NWB:N
website: https://www.nwb.org
type: standard
scope: international
domain:
  - electrophysiology
  - multimodal
status: active
founded: 2015
parent_org: INCF
icon: https://www.nwb.org/wp-content/uploads/2022/01/NWB-favicon.png
dg-publish: true
---

# NWB — Neurodata Without Borders

## Overview
NWB (Neurodata Without Borders) is the community standard for neurophysiology data, covering intracellular and extracellular electrophysiology, calcium imaging, optogenetics, and behavioural data. Initiated in 2015 with funding from the [[NIH BRAIN Initiative]] and co-founded by the [[Allen Institute for Brain Science]], NWB addresses the same problem for neurophysiology that [[BIDS]] addresses for neuroimaging: the absence of a shared data format had made cross-lab reuse and meta-analysis of electrophysiology data essentially impossible.

NWB uses **HDF5** (and optionally Zarr) as its underlying container format, with a rigorously defined schema for organising neural data and all associated metadata — electrodes, stimulus parameters, trial structure, subject information, and provenance — into a single, self-describing file. It is governed by [[INCF]] and the [[NWB Working Group]], and is the mandatory format for the [[DANDI Archive]].

## Data Types Covered
NWB handles the full range of neurophysiology and systems neuroscience data:
- **Extracellular electrophysiology** covers spike-sorted unit data, raw LFP, and electrode geometry (Neuropixels, tetrodes, MEAs).
- **Intracellular electrophysiology** covers patch-clamp recordings in both current and voltage clamp configurations.
- **Calcium imaging** includes two-photon and wide-field fluorescence data, ROI segmentations, and ΔF/F traces.
- **Optogenetics** captures stimulus parameters and light delivery metadata.
- **Behaviour** stores positional tracking, task events, stimuli, and reward delivery.
- **Eye tracking** records pupil size and gaze position.
- **Stimulus** metadata covers visual, auditory, and other stimulus types.

## File Format and APIs
- NWB files use an **HDF5 container** with a specific schema. Any HDF5 library can read the raw data, but the NWB APIs provide semantic access.
- **PyNWB** is the primary Python API for reading and writing NWB files.
- **MatNWB** is the MATLAB API, widely used in experimental neuroscience labs.
- **NWB Explorer** is a web-based visualisation tool for exploring NWB files without coding (https://nwbexplorer.opensourcebrain.org).

## NWB Data Extensions (NDX)
The **NDX (NWB Data Extension)** mechanism allows community-developed extensions to the core NWB schema for lab-specific or modality-specific data types. Extensions are versioned Python packages published on PyPI and catalogued at https://nwb-extensions.github.io. Examples include `ndx-miniscope` for miniscope calcium imaging, `ndx-events` for flexible event types, and `ndx-photometry` for fibre photometry. All extensions maintain backwards compatibility with the core schema.

## Relationship to BIDS
NWB and [[BIDS]] serve complementary roles and are designed to interoperate. BIDS organises datasets at the file and directory level across modalities, while NWB is a rich single-file format for neurophysiology recording sessions. BIDS has a dedicated extension proposal (BEP032) for organising NWB files within BIDS structure, and the [[DANDI Archive]] supports both NWB files and BIDS-organised NWB datasets.

## Key Users and Datasets
- **[[IBL]]** (International Brain Laboratory) produced the Brain Wide Map, the largest NWB dataset to date, with Neuropixels recordings from 547 brain regions fully available on DANDI.
- **[[Allen Institute for Brain Science]]** distributes its Visual Coding and Allen Brain Observatory datasets in NWB format.
- **[[BICAN]]** uses NWB for electrophysiology data from brain atlas projects.
- The **[[DANDI Archive]]** hosts over 400 public NWB datasets as of 2025.

## Connections
- Primary archive: [[DANDI Archive]]
- Endorsed by: [[INCF]], [[Allen Institute for Brain Science]]
- Funded by: [[NIH BRAIN Initiative]] (original development and DANDI partnership)
- Compatible with: [[BIDS]] (BEP032), [[HED]] (event annotation)
- Governed by: [[NWB Working Group]]
- Adopted by: [[EBRAINS]], [[IBL]], [[Allen Institute for Brain Science]], [[BICAN]]

## Resources
- https://www.nwb.org
- https://pynwb.readthedocs.io (PyNWB documentation)
- https://github.com/NeurodataWithoutBorders (GitHub organisation)
- https://dandiarchive.org (DANDI Archive — primary NWB repository)
- https://nwb-extensions.github.io (NDX extension catalogue)
- https://nwbexplorer.opensourcebrain.org (NWB Explorer web viewer)
