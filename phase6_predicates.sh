#!/bin/bash
# phase6_predicates.sh
# Replaces freetext Connections labels with formal predicates from the
# controlled vocabulary defined in CONTRIBUTING.md (Link Discipline section).
#
# Organised into sections by predicate category. Each section documents
# the mapping rationale. Run from any directory.
#
# After running, do a final audit:
#   find /c/openneuroscience/content -name "*.md" \
#     -exec grep -oh "\- [A-Za-z].*: \[\[" {} \; \
#     | sed 's/^- //; s/: \[\[.*//' | sort | uniq -c | sort -rn
#
# Remaining labels after that audit will need manual review.

set -e
C="/c/openneuroscience/content"

echo "=== Phase 6: predicate vocabulary update ==="

# ─── STRUCTURAL / MEMBERSHIP ─────────────────────────────────────────────────
# isPartOf: structural containment, network membership, institutional hierarchy
echo "--- isPartOf ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Part of: /- isPartOf: /g' \
  -e 's/^- Member of: /- isPartOf: /g' \
  -e 's/^- Integrated into: /- isPartOf: /g' \
  -e 's/^- Participates in: /- isPartOf: /g' \
  -e 's/^- Umbrella: /- isPartOf: /g' \
  {} +

# ─── NATIONAL NODES ───────────────────────────────────────────────────────────
# nationalNodeOf: formally designated national representative of a network
echo "--- nationalNodeOf ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- French node: /- nationalNodeOf: /g' \
  -e 's/^- French node of: /- nationalNodeOf: /g' \
  -e 's/^- French partner of: /- nationalNodeOf: /g' \
  -e 's/^- French member: /- nationalNodeOf: /g' \
  -e 's/^- German node of: /- nationalNodeOf: /g' \
  -e 's/^- European node: /- nationalNodeOf: /g' \
  -e 's/^- Life sciences node: /- nationalNodeOf: /g' \
  -e 's/^- Humanities node: /- nationalNodeOf: /g' \
  -e 's/^- Disciplinary node: /- nationalNodeOf: /g' \
  -e 's/^- Founding node of: /- nationalNodeOf: /g' \
  {} +

# ─── GOVERNANCE ───────────────────────────────────────────────────────────────
# governedBy: target sets rules, owns specification, controls development
echo "--- governedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Governed by: /- governedBy: /g' \
  -e 's/^- Part of \/ governed by: /- governedBy: /g' \
  {} +

# ─── ENDORSEMENT / RECOGNITION ────────────────────────────────────────────────
# endorsedBy: target formally recognises this resource but does not control it
echo "--- endorsedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Endorsed by: /- endorsedBy: /g' \
  -e 's/^- Labelled by: /- endorsedBy: /g' \
  -e 's/^- Designated by: /- endorsedBy: /g' \
  -e 's/^- Recognized by: /- endorsedBy: /g' \
  -e 's/^- Recognized resource: /- endorsedBy: /g' \
  -e 's/^- Mandated by: /- endorsedBy: /g' \
  {} +

# recommendedBy: passive form — this resource is recommended by the target policy
echo "--- recommendedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Recommended by: /- recommendedBy: /g' \
  {} +

# Endorses: was the active form written from the recommending body's perspective.
# This is a reverse-direction line — the target node should carry recommendedBy: instead.
# REMOVE here and add to TODO for follow-up.
echo "--- Removing reverse-direction endorsement lines ---"
find "$C" -name "*.md" -exec sed -i \
  -e '/^- Endorses: \[\[/d' \
  {} +

# ─── TECHNICAL / DATA-FLOW ────────────────────────────────────────────────────
# implements: resource uses standard internally; most general technical relationship
echo "--- implements ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Implements: /- implements: /g' \
  -e 's/^- Uses: /- implements: /g' \
  -e 's/^- Coded in: /- implements: /g' \
  -e 's/^- DOI registration: /- implements: /g' \
  -e 's/^- Data model: /- implements: /g' \
  -e 's/^- Institution identifiers: /- implements: /g' \
  -e 's/^- Creator identifiers: /- implements: /g' \
  -e 's/^- Author identification: /- implements: /g' \
  -e 's/^- Provenance standard: /- implements: /g' \
  -e 's/^- Versioning backend: /- implements: /g' \
  {} +

# requires: hard technical dependency
echo "--- requires ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Requires: /- requires: /g' \
  -e 's/^- Required metadata: /- requires: /g' \
  -e 's/^- Required annotation: /- requires: /g' \
  {} +

# ─── DERIVATION / EXTENSION ───────────────────────────────────────────────────
# extends: this resource derives from, extends, or supersedes another
echo "--- extends ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Built on: /- extends: /g' \
  -e 's/^- Builds on: /- extends: /g' \
  -e 's/^- Extends: /- extends: /g' \
  -e 's/^- Successor to: /- extends: /g' \
  -e 's/^- Preceded by: /- extends: /g' \
  -e 's/^- Imports from: /- extends: /g' \
  -e 's/^- Upstream format: /- extends: /g' \
  -e 's/^- Upstream source: /- extends: /g' \
  {} +

# ─── FUNDING / OPERATIONS ─────────────────────────────────────────────────────
# fundedBy: primary funding source
echo "--- fundedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Funded by: /- fundedBy: /g' \
  -e 's/^- Supported by: /- fundedBy: /g' \
  -e 's/^- Funding framework: /- fundedBy: /g' \
  {} +

# operatedBy: target institution directly operates this resource
echo "--- operatedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Operated by: /- operatedBy: /g' \
  -e 's/^- Hosted at: /- operatedBy: /g' \
  -e 's/^- Also hosted at: /- operatedBy: /g' \
  -e 's/^- Maintained by: /- operatedBy: /g' \
  -e 's/^- Created by: /- operatedBy: /g' \
  -e 's/^- Developed at: /- operatedBy: /g' \
  -e 's/^- Coordinated by: /- operatedBy: /g' \
  -e 's/^- Secretariat: /- operatedBy: /g' \
  {} +

# ─── PRODUCED BY ─────────────────────────────────────────────────────────────
# producedBy: the target actor created or maintains this standard/resource.
# "Produced by:" is the passive form — write in the product node, correct direction.
echo "--- producedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Produced by: /- producedBy: /g' \
  {} +

# ─── PRODUCTION / OUTPUT ──────────────────────────────────────────────────────
# The active forms below (Produces:, Governs:, etc.) are reverse-direction lines:
# they were written in the producer/governing body pointing at the product.
# REMOVE them here. The product node should carry producedBy: [[this body]] instead.
# Flag in TODO for manual follow-up to add producedBy: to the target nodes.
echo "--- Removing reverse-direction production lines ---"
find "$C" -name "*.md" -exec sed -i \
  -e '/^- Produces: \[\[/d' \
  -e '/^- Operates: \[\[/d' \
  -e '/^- Governs: \[\[/d' \
  -e '/^- Develops: \[\[/d' \
  -e '/^- Maintains: \[\[/d' \
  -e '/^- Leads: \[\[/d' \
  -e '/^- Manages: \[\[/d' \
  -e '/^- Oversees: \[\[/d' \
  -e '/^- Operates national node: \[\[/d' \
  {} +

# ─── REGISTRATION ─────────────────────────────────────────────────────────────
# registeredIn: this entity's trials, datasets, or identifiers are registered in target
echo "--- registeredIn ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Registered in: /- registeredIn: /g' \
  -e 's/^- Submits to: /- registeredIn: /g' \
  -e 's/^- Deposits in: /- registeredIn: /g' \
  -e 's/^- Deposits data on: /- registeredIn: /g' \
  -e 's/^- Archived at: /- registeredIn: /g' \
  -e 's/^- Data archived on: /- registeredIn: /g' \
  -e 's/^- Trial registry: /- registeredIn: /g' \
  {} +

# ─── relatedTo — generic fallback ─────────────────────────────────────────────
# relatedTo: direct relationship where no more specific predicate applies
# NOTE: lines marked relatedTo should be reviewed and refined to accepts/outputs/
#       implements where the technical relationship is clear.
echo "--- relatedTo (generic fallback) ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Integrates with: /- relatedTo: /g' \
  -e 's/^- Partners with: /- relatedTo: /g' \
  -e 's/^- Maps to: /- relatedTo: /g' \
  -e 's/^- Interoperates with: /- relatedTo: /g' \
  -e 's/^- Compatible with: /- relatedTo: /g' \
  -e 's/^- Aligns with: /- relatedTo: /g' \
  -e 's/^- Aligned with: /- relatedTo: /g' \
  -e 's/^- Partners: /- relatedTo: /g' \
  -e 's/^- Integrated with: /- relatedTo: /g' \
  -e 's/^- Used with: /- relatedTo: /g' \
  -e 's/^- Analyses data from: /- relatedTo: /g' \
  -e 's/^- Cross-references: /- relatedTo: /g' \
  -e 's/^- Complementary registry: /- relatedTo: /g' \
  -e 's/^- Complemented by: /- relatedTo: /g' \
  -e 's/^- Complement: /- relatedTo: /g' \
  -e 's/^- Sister platform: /- relatedTo: /g' \
  -e 's/^- Alliance: /- relatedTo: /g' \
  -e 's/^- QC collaboration: /- relatedTo: /g' \
  -e 's/^- Coordinates with: /- relatedTo: /g' \
  -e 's/^- Collaborates with: /- relatedTo: /g' \
  -e 's/^- Co-leads with: /- relatedTo: /g' \
  -e 's/^- Coordination with: /- relatedTo: /g' \
  -e 's/^- Curated counterpart: /- relatedTo: /g' \
  -e 's/^- Controlled-access counterpart: /- relatedTo: /g' \
  -e 's/^- Controlled-access complement: /- relatedTo: /g' \
  -e 's/^- Open-access counterpart: /- relatedTo: /g' \
  -e 's/^- Converts to: /- relatedTo: /g' \
  -e 's/^- Converted to: /- relatedTo: /g' \
  -e 's/^- Converted from: /- relatedTo: /g' \
  -e 's/^- Downstream platform: /- relatedTo: /g' \
  -e 's/^- Downstream format: /- relatedTo: /g' \
  -e 's/^- Downstream formats: /- relatedTo: /g' \
  -e 's/^- Aggregated by: /- relatedTo: /g' \
  -e 's/^- Indexes: /- relatedTo: /g' \
  -e 's/^- Indexes resources from: /- relatedTo: /g' \
  -e 's/^- Stores: /- relatedTo: /g' \
  -e 's/^- Gateway to: /- relatedTo: /g' \
  -e 's/^- Gateway for EEG\/MEG: /- relatedTo: /g' \
  -e 's/^- Primary access platform for: /- relatedTo: /g' \
  -e 's/^- Data portal: /- relatedTo: /g' \
  -e 's/^- INSDC partners: /- relatedTo: /g' \
  -e 's/^- Contributes to: /- relatedTo: /g' \
  -e 's/^- Co-founded: /- relatedTo: /g' \
  -e 's/^- Co-founded with: /- relatedTo: /g' \
  {} +

# ─── REMOVE — directional violations ──────────────────────────────────────────
# These are reverse-direction links. The relationship is preserved via Quartz
# backlinks; the depending node should carry the forward-direction predicate.
echo "--- Removing directional violations ---"
find "$C" -name "*.md" -exec sed -i \
  -e '/^- Required by: \[\[/d' \
  -e '/^- Implemented by: \[\[/d' \
  -e '/^- Accepted by: \[\[/d' \
  -e '/^- Extended by: \[\[/d' \
  -e '/^- Indexed by: \[\[/d' \
  {} +

# ─── REMOVE — non-predicate category labels ────────────────────────────────────
# These lines use Connections format but express a topic or category, not a
# relationship. Their wikilinks add value but the label is not a predicate.
# Converted to relatedTo so the graph edge is preserved.
echo "--- Converting category labels to relatedTo ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Access governance: /- relatedTo: /g' \
  -e 's/^- Open science network: /- relatedTo: /g' \
  -e 's/^- Working groups: /- relatedTo: /g' \
  -e 's/^- Standards: /- relatedTo: /g' \
  -e 's/^- Registry: /- relatedTo: /g' \
  -e 's/^- Infrastructure: /- relatedTo: /g' \
  -e 's/^- Vocabularies: /- relatedTo: /g' \
  -e 's/^- Cohorts: /- relatedTo: /g' \
  -e 's/^- Consortia: /- relatedTo: /g' \
  -e 's/^- Community: /- relatedTo: /g' \
  -e 's/^- Federation: /- relatedTo: /g' \
  -e 's/^- Hub: /- relatedTo: /g' \
  -e 's/^- Imaging: /- relatedTo: /g' \
  -e 's/^- Health data: /- relatedTo: /g' \
  -e 's/^- Biobanking: /- relatedTo: /g' \
  -e 's/^- Biobank networks: /- relatedTo: /g' \
  -e 's/^- Member ontologies: /- relatedTo: /g' \
  -e 's/^- Member infrastructures: /- relatedTo: /g' \
  -e 's/^- Core databases: /- relatedTo: /g' \
  -e 's/^- Core member: /- relatedTo: /g' \
  {} +

echo ""
echo "=== Phase 6 complete ==="
echo ""
echo "Review these manually:"
echo "  - All relatedTo: lines — many can be refined to accepts/outputs/implements"
echo "  - Remaining unusual labels (run audit below to find them)"
echo ""
echo "Audit command:"
echo "  find /c/openneuroscience/content -name '*.md' \\"
echo "    -exec grep -oh '\- [A-Za-z].*: \[\[' {} \; \\"
echo "    | sed 's/^- //; s/: \[\[.*//' | sort | uniq -c | sort -rn"
