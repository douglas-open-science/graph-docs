---
name: BrainVision Data Format
aliases:
  - BrainVision
  - BrainVision Core Data Format
  - .vhdr
  - .vmrk
  - .eeg
website: https://www.brainproducts.com/support-resources/brainvision-core-data-format-1-0/
status: active
founded: 1996
parent_org: Brain Products GmbH
verified: true
last_reviewed: 2026-06-01
tags:
  - icm/uses
  - type/fileformat
  - domain/electrophysiology

---

# BrainVision Data Format

## Overview
The BrainVision Core Data Format is the native file format of Brain Products GmbH EEG hardware and software, and one of the formats accepted by [[BIDS]] for EEG data. It uses a three-file structure: a plain-text header file (.vhdr) storing channel names, sampling rate, and recording parameters; a plain-text marker file (.vmrk) storing event markers with timing and description; and a binary data file (.eeg) storing the raw sample data. The specification is openly published by Brain Products, making the metadata files human-readable without specialist tools.

## Connections
- relatedTo: [[HED]] (HED event annotations can be embedded in .vmrk marker files when datasets are organised in [[BIDS]])

## Resources
- https://www.brainproducts.com/support-resources/brainvision-core-data-format-1-0/ (Core Data Format specification)
