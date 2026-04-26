---
name: European Data Format
aliases:
  - EDF
  - EDF+
  - European Data Format Plus
website: https://www.edfplus.info
type: standard
scope: international
domain:
  - electrophysiology
  - clinical
status: active
founded: 1992
parent_org: EDF+ community (Bob Kemp / Josip Värri; no formal governance body)
tags:
  - icm/uses
sources:
  - https://www.edfplus.info/specs/edf.html
  - https://www.edfplus.info/specs/edfplus.html
verified: true
dg-publish: true
---

# EDF / EDF+ — European Data Format

## Overview
EDF (European Data Format) is the long-established open file format for storing and exchanging multichannel biosignal recordings, most importantly clinical and research EEG, polysomnography, and other continuous physiological time-series. Proposed by Bob Kemp and Josip Värri in 1992 and published in *Electroencephalography and Clinical Neurophysiology*, EDF is the de facto standard for clinical neurophysiology and the format in which virtually all clinical EEG systems export data worldwide. EDF+ (2003) extended it to support time-stamped annotations, discontinuous recordings, and a wider range of signal types. EDF's key practical properties are its simplicity (no specialist library required to read it), its universal support across all major clinical EEG hardware, and the absence of a built-in metadata model, which means that electrode coordinates, task structure, and subject information must be stored separately.

## Role in the Open Neuroscience Ecosystem
[[BIDS]] accepts EDF/EDF+ as one of the standard file formats for EEG and iEEG data, stored unchanged within the BIDS directory structure alongside companion metadata sidecar files. This makes EDF the primary bridge between clinical neurophysiology recordings and open data sharing: EDF files acquired in hospital or research settings are organised into BIDS datasets and deposited on platforms such as [[OpenNeuro]]. [[DANDI Archive]] requires [[NWB]] format rather than EDF directly, so EDF data destined for DANDI must be converted.

## Clinical and Research Use
EDF and EDF+ are used for long-term video-EEG monitoring for epilepsy diagnosis, SEEG (stereo-EEG) for pre-surgical epilepsy evaluation, and polysomnography sleep EEG studies for sleep disorder research and neurodegenerative disease cohorts.

## Connections
- Used with: [[BIDS]] (EEG, iEEG, and MEG modalities; EDF accepted alongside [[BrainVision]])
- Converts to: [[NWB]] (for DANDI deposit)
- Event annotation: [[HED]] (HED tags can annotate EDF+ annotation channel events in BIDS)
- Clinical context: [[AP-HP]] (clinical EEG recording and archiving), [[CENIR]] (research EEG)
- Related formats: [[NWB]] (research electrophysiology archive format), [[DICOM]] (clinical imaging equivalent)

## Resources
- https://www.edfplus.info (EDF+ specification and tools)
- https://www.edfplus.info/specs/edf.html (EDF specification)
- https://www.edfplus.info/specs/edfplus.html (EDF+ specification)
- https://bids-specification.readthedocs.io/en/stable/modality-specific-files/electroencephalography.html (BIDS EEG specification)
