#!/bin/bash
# phase5_moves.sh
# Directory restructure: renames Platforms → Resources and moves individual nodes.
# Run AFTER phase5_types.sh.

set -e

BASE="/c/openneuroscience/content"

echo "=== Phase 5: directory restructure ==="

# ---------------------------------------------------------------------------
# 1. Rename Platforms → Resources
# ---------------------------------------------------------------------------
echo "--- Renaming Platforms → Resources ---"
mv "$BASE/Platforms" "$BASE/Resources"
mv "$BASE/Resources/_Platforms.md" "$BASE/Resources/_Resources.md"
echo "  Done. _Platforms.md renamed to _Resources.md"

# ---------------------------------------------------------------------------
# 2. Governance → Actors
#    AP-HP, France BioImaging, France Génomique, France Life Imaging,
#    Huma-Num, IFB, NeurATRIS
# ---------------------------------------------------------------------------
echo "--- Governance → Actors ---"

ACTORS_FROM_GOV=(
  "AP-HP"
  "France BioImaging"
  "France Génomique"
  "France Life Imaging"
  "Huma-Num"
  "IFB"
  "NeurATRIS"
)
for f in "${ACTORS_FROM_GOV[@]}"; do
  mv "$BASE/Governance/$f.md" "$BASE/Actors/$f.md"
  echo "  Moved: $f"
done

# ---------------------------------------------------------------------------
# 3. Standards → Resources
#    Neo (tool), Seurat (tool), ClinVar (repository)
# ---------------------------------------------------------------------------
echo "--- Standards → Resources ---"

for f in "Neo" "Seurat" "ClinVar"; do
  mv "$BASE/Standards/$f.md" "$BASE/Resources/$f.md"
  echo "  Moved: $f"
done

# ---------------------------------------------------------------------------
# 4. Resources → Governance
#    OpenAIRE (network)
# ---------------------------------------------------------------------------
echo "--- Resources → Governance ---"

mv "$BASE/Resources/OpenAIRE.md" "$BASE/Governance/OpenAIRE.md"
echo "  Moved: OpenAIRE"

# ---------------------------------------------------------------------------
echo "=== Directory restructure complete ==="
echo ""
echo "SubMOCs that need manual rewriting:"
echo "  content/Actors/_Actors.md      — add facility nodes"
echo "  content/Governance/_Governance.md — remove moved nodes, add OpenAIRE"
echo "  content/Resources/_Resources.md   — full rewrite (was _Platforms.md)"
echo "  content/Standards/_Standards.md  — remove Neo, Seurat, ClinVar"
