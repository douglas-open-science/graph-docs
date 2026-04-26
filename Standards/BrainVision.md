---
name: BrainVision Data Format
aliases:
  - BrainVision
  - BrainVision Core Data Format
  - .vhdr
  - .vmrk
  - .eeg
website: https://www.brainproducts.com/support-resources/brainvision-core-data-format-1-0/
type: standard
scope: international
domain:
  - electrophysiology
status: active
founded: 1996
parent_org: Brain Products GmbH
tags:
  - icm/uses
sources:
  - https://www.brainproducts.com/support-resources/brainvision-core-data-format-1-0/
verified: true
dg-publish: true
---

# BrainVision Data Format

## Overview
The BrainVision Core Data Format is the native file format of Brain Products GmbH EEG hardware and software, and one of the formats accepted by [[BIDS]] for EEG data alongside [[EDF]]. It uses a three-file structure: a plain-text header file (.vhdr) storing channel names, sampling rate, and recording parameters; a plain-text marker file (.vmrk) storing all event markers with timing and description; and a binary data file (.eeg) storing the raw sample data. This separation makes the metadata human-readable without specialist tools. The format supports higher sample precision than [[EDF]], uses an openly published specification, and is widely used in cognitive neuroscience research labs running Brain Products amplifiers.

## Role in the Open Neuroscience Ecosystem
[[BIDS]] accepts BrainVision as one of the accepted EEG file formats. In a BIDS dataset the three files (.vhdr, .vmrk, .eeg) are stored together in the `eeg/` directory alongside standard BIDS sidecar files. Many open EEG datasets on [[OpenNeuro]] are distributed in BrainVision format within BIDS structure.

## Connections
- Used with: [[BIDS]] (accepted EEG format)
- Used on: [[OpenNeuro]] (common format for open EEG datasets)
- Event annotation: [[HED]] (HED tags applied to .vmrk events in BIDS)
- Related format: [[EDF]] (clinical EEG counterpart; both BIDS-accepted)

## Resources
- https://www.brainproducts.com/support-resources/brainvision-core-data-format-1-0/ (Core Data Format specification)
