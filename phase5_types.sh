#!/bin/bash
# phase5_types.sh
# Applies all Phase 5 type tag changes in-place (no directory moves).
# Run from any directory. Safe to re-run: sed no-ops if tag already changed.
# Requires GNU sed (Git Bash default).

set -e

GOV="/c/openneuroscience/content/Governance"
PLT="/c/openneuroscience/content/Platforms"
STD="/c/openneuroscience/content/Standards"

echo "=== Phase 5: type tag changes ==="

# ---------------------------------------------------------------------------
# 1. INFRASTRUCTURE → network / facility / programme / institute
# ---------------------------------------------------------------------------
echo "--- Infrastructure nodes ---"

# infrastructure → network, no secondary tag
for f in "EOSC" "BBMRI-ERIC" "EATRIS" "ECRIN" "F-CRIN" "IBiSA" "INBS" "ORAD"; do
  sed -i 's/type\/infrastructure/type\/network/' "$GOV/$f.md"
  echo "  $f → network"
done

# infrastructure → programme (MUDIS4LS is a funded project, not permanent infrastructure)
sed -i 's/type\/infrastructure/type\/programme/' "$GOV/MUDIS4LS.md"
echo "  MUDIS4LS → programme"

# infrastructure → institute (AP-HP is a hospital system; will move to Actors)
sed -i 's/type\/infrastructure/type\/institute/' "$GOV/AP-HP.md"
echo "  AP-HP → institute"

# infrastructure → network + facility secondary
for f in "ELIXIR" "Euro-BioImaging" "ARDC"; do
  sed -i 's/type\/infrastructure/type\/network/' "$GOV/$f.md"
  sed -i 's/type\/network/type\/network\n  - type\/facility/' "$GOV/$f.md"
  echo "  $f → network + facility"
done

# infrastructure → network + tool secondary
sed -i 's/type\/infrastructure/type\/network/' "$GOV/HDR UK.md"
sed -i 's/type\/network/type\/network\n  - type\/tool/' "$GOV/HDR UK.md"
echo "  HDR UK → network + tool"

# infrastructure → network + working-group secondary
sed -i 's/type\/infrastructure/type\/network/' "$GOV/ANS.md"
sed -i 's/type\/network/type\/network\n  - type\/working-group/' "$GOV/ANS.md"
echo "  ANS → network + working-group"

# infrastructure → facility + network secondary (these will move to Actors in phase5_moves.sh)
for f in "France BioImaging" "France Génomique" "France Life Imaging" "Huma-Num" "IFB" "NeurATRIS"; do
  sed -i 's/type\/infrastructure/type\/facility/' "$GOV/$f.md"
  sed -i 's/type\/facility/type\/facility\n  - type\/network/' "$GOV/$f.md"
  echo "  $f → facility + network"
done

# Platforms: infrastructure → repository + tool secondary (EBRAINS)
sed -i 's/type\/infrastructure/type\/repository/' "$PLT/EBRAINS.md"
sed -i 's/type\/repository/type\/repository\n  - type\/tool/' "$PLT/EBRAINS.md"
echo "  EBRAINS → repository + tool"

# Platforms: infrastructure → tool
for f in "DataCite" "ORCID"; do
  sed -i 's/type\/infrastructure/type\/tool/' "$PLT/$f.md"
  echo "  $f → tool"
done

# Platforms: infrastructure → network + tool secondary (OpenAIRE; will move to Governance)
sed -i 's/type\/infrastructure/type\/network/' "$PLT/OpenAIRE.md"
sed -i 's/type\/network/type\/network\n  - type\/tool/' "$PLT/OpenAIRE.md"
echo "  OpenAIRE → network + tool"

# ---------------------------------------------------------------------------
# 2. PLATFORM → repository or tool
# ---------------------------------------------------------------------------
echo "--- Platform nodes: platform → repository ---"

REPO_NODES=(
  "arXiv" "BioImage Archive" "bioRxiv" "BNDMR" "C-BIG"
  "DANDI Archive" "EMPIAR" "Figshare" "G-Node" "HAL"
  "IDR" "medRxiv" "NEMAR" "NeMO Archive" "NeuroMorpho"
  "NeuroVault" "NIMH Data Archive" "Open Neuroscience" "OpenNeuro"
  "Public-nEUro" "SNDS" "Software Heritage" "Synapse AMP-AD" "Zenodo"
)
for f in "${REPO_NODES[@]}"; do
  sed -i 's/type\/platform/type\/repository/' "$PLT/$f.md"
  echo "  $f → repository"
done

echo "--- Platform nodes: platform → tool ---"

TOOL_NODES=(
  "Bio-Formats" "Brain-CODE" "BrainLife.io" "CELLxGENE" "CleanWEB"
  "ClinicalTrials.gov" "CTIS" "data.gouv.fr" "DataLad" "EDS AP-HP"
  "FAIRsharing" "Health Data Hub" "i2b2" "LORIS" "Neurobagel"
  "Neurostars" "Neurosynth" "NIF" "NITRC" "OMERO" "OpenDOAR"
  "OPIDoR" "Orphanet" "OSF" "Protocols.io" "RDMkit" "re3data"
  "REDCap" "VIVLI" "XNAT"
)
for f in "${TOOL_NODES[@]}"; do
  sed -i 's/type\/platform/type\/tool/' "$PLT/$f.md"
  echo "  $f → tool"
done

# ---------------------------------------------------------------------------
# 3. STANDARD → fileformat / datamodel / protocol / tool
# ---------------------------------------------------------------------------
echo "--- Standard nodes → fileformat ---"

FILEFORMAT_NODES=(
  "FASTQ" "VCF" "SAM-BAM-CRAM" "NIfTI" "EDF"
  "BrainVision" "CIFTI" "SWC" "DICOM" "OME File Formats" "NeuroML"
)
for f in "${FILEFORMAT_NODES[@]}"; do
  sed -i 's/type\/standard/type\/fileformat/' "$STD/$f.md"
  echo "  $f → fileformat"
done

echo "--- Standard nodes → datamodel ---"

DATAMODEL_NODES=(
  "OMOP CDM" "DCAT" "Dublin Core" "NIDM" "openEHR"
  "REMBI" "Phenopackets" "VRS" "CDISC" "OSIRIS" "SPARC SDS"
  "ROR" "RRID"
)
for f in "${DATAMODEL_NODES[@]}"; do
  sed -i 's/type\/standard/type\/datamodel/' "$STD/$f.md"
  echo "  $f → datamodel"
done

# BIDS → datamodel only
sed -i 's/type\/standard/type\/datamodel/' "$STD/BIDS.md"
echo "  BIDS → datamodel"

# NWB → datamodel + fileformat secondary
sed -i 's/type\/standard/type\/datamodel/' "$STD/NWB.md"
sed -i 's/type\/datamodel/type\/datamodel\n  - type\/fileformat/' "$STD/NWB.md"
echo "  NWB → datamodel + fileformat"

# AnnData → datamodel + fileformat secondary
sed -i 's/type\/standard/type\/datamodel/' "$STD/AnnData.md"
sed -i 's/type\/datamodel/type\/datamodel\n  - type\/fileformat/' "$STD/AnnData.md"
echo "  AnnData → datamodel + fileformat"

# PROV-O → datamodel + ontology secondary
sed -i 's/type\/standard/type\/datamodel/' "$STD/PROV-O.md"
sed -i 's/type\/datamodel/type\/datamodel\n  - type\/ontology/' "$STD/PROV-O.md"
echo "  PROV-O → datamodel + ontology"

# HL7 FHIR → datamodel + fileformat secondary? No, just datamodel
sed -i 's/type\/standard/type\/datamodel/' "$STD/HL7 FHIR.md"
echo "  HL7 FHIR → datamodel"

# Open Brain Consent → protocol
sed -i 's/type\/standard/type\/protocol/' "$STD/Open Brain Consent.md"
echo "  Open Brain Consent → protocol"

# Seurat → tool (will move to Resources in phase5_moves.sh)
sed -i 's/type\/standard/type\/tool/' "$STD/Seurat.md"
echo "  Seurat → tool (move to Resources pending)"

# ClinVar → repository (will move to Resources in phase5_moves.sh)
sed -i 's/type\/standard/type\/repository/' "$STD/ClinVar.md"
echo "  ClinVar → repository (move to Resources pending)"

# ---------------------------------------------------------------------------
# 4. FRAMEWORK → principles / working-group / programme / datamodel / tool
# ---------------------------------------------------------------------------
echo "--- Framework nodes ---"

# framework → principles
for f in "FAIR Principles" "DORA"; do
  sed -i 's/type\/framework/type\/principles/' "$GOV/$f.md"
  echo "  $f → principles"
done

# framework → working-group
sed -i 's/type\/framework/type\/working-group/' "$GOV/ESFRI.md"
echo "  ESFRI → working-group"

# framework → programme
sed -i 's/type\/framework/type\/programme/' "$GOV/The Turing Way.md"
echo "  The Turing Way → programme"

# framework → datamodel (openMINDS is in Standards, not Governance)
sed -i 's/type\/framework/type\/datamodel/' "$STD/openMINDS.md"
echo "  openMINDS → datamodel"

# framework → tool (Neo is in Standards, will move to Resources)
sed -i 's/type\/framework/type\/tool/' "$STD/Neo.md"
echo "  Neo → tool (move to Resources pending)"

# ---------------------------------------------------------------------------
# 5. PROGRAMME → principles corrections
#    CoARA and UNESCO were type/initiative → became type/programme in Phase 3.
#    Both are voluntary normative frameworks, not funded research programmes.
# ---------------------------------------------------------------------------
echo "--- Programme → principles corrections ---"

for f in "CoARA" "UNESCO Open Science Recommendation"; do
  sed -i 's/type\/programme/type\/principles/' "$GOV/$f.md"
  echo "  $f → principles"
done

# ---------------------------------------------------------------------------
echo "=== Phase 5 type changes complete ==="
echo "Run phase5_moves.sh next for directory restructure."
