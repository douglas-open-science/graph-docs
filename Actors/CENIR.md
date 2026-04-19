---
name: CENIR
aliases:
  - Centre de NeuroImagerie de Recherche
  - ICM Neuroimaging Centre
website: https://cenir.institutducerveau.org
type: facility
scope: french
domain:
  - neuroimaging
  - electrophysiology
  - clinical
status: active
founded: 2010
parent_org: Paris Brain Institute
tags:
  - icm/participates
dg-publish: true
---

# CENIR — Centre de NeuroImagerie de Recherche

## Overview
CENIR (Centre de NeuroImagerie de Recherche) is [[Paris Brain Institute]]'s human neuroimaging research centre, one of [[Paris Brain Institute|ICM]]'s 10 core technological platforms. Located at Pitié-Salpêtrière Hospital, it provides state-of-the-art multimodal human neuroimaging for research and translational studies, serving [[Paris Brain Institute|ICM]] research teams, [[NeurATRIS]] external users, and academic and industrial collaborators.

## Equipment
- **3T MRI × 2** — structural, functional (fMRI), diffusion, spectroscopy
- **PET-MRI** — Siemens Biograph mMR simultaneous PET and MRI; 18F-FDG, amyloid, tau, and dopaminergic tracers
- **MEG** — Elekta Neuromag 306-channel magnetoencephalography
- **EEG** — high-density EEG systems
- **TMS** — transcranial magnetic stimulation (combined with EEG/MRI)
- **Eye-tracking** — compatible with MRI and MEG environments

## Research Role
CENIR is the primary neuroimaging node for:
- Multisite cohort studies managed by [[CATI]] (MEMENTO, INSIGHT-preAD, iShare)
- [[NeurATRIS]] clinical neuroimaging services (Phase I/II trial imaging endpoints)
- Molecular neuroimaging (PET tracers for Alzheimer's, Parkinson's biomarkers)
- Cognitive neuroscience (fMRI, MEG, EEG combined protocols)

## Data Management
For multisite cohort studies, CENIR data is processed through [[CATI]] pipelines:
- Raw DICOM → [[NIfTI]] conversion and [[BIDS]] organisation via CATIconv
- Multi-site MRI harmonisation and automated QC
- Data deposited on [[OpenNeuro]] (open datasets) or secure platforms for controlled-access cohorts

For individual research projects outside the CATI framework, data management is handled directly by the research teams.

## Connections
- Hosted at: [[Paris Brain Institute]]
- Data management: [[CATI]] (multisite cohort data; DICOM → NIfTI → BIDS); individual research projects managed independently
- Part of: [[France Life Imaging]] (FLI primary neuroimaging node at [[Paris Brain Institute|ICM]])
- Labelled by: [[IBiSA]] (national platform quality label)
- External access: [[NeurATRIS]] (clinical neuroimaging for Phase I/II trial endpoints)
- Standards: [[BIDS]], [[NIfTI]], [[DICOM]], [[EDF]] (clinical EEG and SEEG recordings), [[BrainVision]] (research EEG)
- Cohorts: MEMENTO, INSIGHT-preAD, iShare (multisite longitudinal via CATI)
- Molecular imaging: PET tracers for amyloid, tau, dopamine (Alzheimer's, Parkinson's)

## Resources
- https://cenir.institutducerveau.org
