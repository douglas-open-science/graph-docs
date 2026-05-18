#!/bin/bash
# phase7_predicates.sh
# Second-pass predicate cleanup targeting single-occurrence and remaining
# non-standard labels from REVIEW_PREDICATES.md after phase6.
# Run after phase6_predicates.sh.

set -e
C="/c/openneuroscience/content"

echo "=== Phase 7: second-pass predicate cleanup ==="

# ─── implements ───────────────────────────────────────────────────────────────
echo "--- implements ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Primary format: /- implements: /g' \
  -e 's/^- Data format: /- implements: /g' \
  -e 's/^- Versioning: /- implements: /g' \
  -e 's/^- Image repository built on: /- implements: /g' \
  -e 's/^- Metadata standard: /- implements: /g' \
  -e 's/^- Metadata standards: /- implements: /g' \
  -e 's/^- Uses vocabulary: /- implements: /g' \
  -e 's/^- Variant format: /- implements: /g' \
  -e 's/^- Cell type vocabulary: /- implements: /g' \
  -e 's/^- Anatomy vocabulary: /- implements: /g' \
  -e 's/^- Phenotype annotation: /- implements: /g' \
  -e 's/^- Phenotype coding: /- implements: /g' \
  -e 's/^- Event annotation: /- accepts: /g' \
  -e 's/^- GDPR edition aligned with: /- relatedTo: /g' \
  {} +

# ─── registeredIn ─────────────────────────────────────────────────────────────
echo "--- registeredIn ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Primary data archive: /- registeredIn: /g' \
  -e 's/^- Data deposit: /- registeredIn: /g' \
  {} +

# ─── recommendedBy ────────────────────────────────────────────────────────────
echo "--- recommendedBy ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Open access policy: /- recommendedBy: /g' \
  -e 's/^- Data sharing mandate: /- recommendedBy: /g' \
  -e 's/^- National open access mandate: /- recommendedBy: /g' \
  -e 's/^- National open access framework: /- recommendedBy: /g' \
  {} +

# ─── isPartOf ─────────────────────────────────────────────────────────────────
echo "--- isPartOf ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- National infrastructure: /- isPartOf: /g' \
  -e 's/^- Canadian federation: /- isPartOf: /g' \
  {} +

# ─── relatedTo ────────────────────────────────────────────────────────────────
echo "--- relatedTo ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- Regulatory framework: /- relatedTo: /g' \
  -e 's/^- Data management: /- relatedTo: /g' \
  -e 's/^- External access: /- relatedTo: /g' \
  -e 's/^- Translational infrastructure: /- relatedTo: /g' \
  -e 's/^- Translational programme: /- relatedTo: /g' \
  -e 's/^- Upstream biobank: /- relatedTo: /g' \
  -e 's/^- Open data platform: /- relatedTo: /g' \
  -e 's/^- European framework: /- relatedTo: /g' \
  -e 's/^- International framework: /- relatedTo: /g' \
  -e 's/^- Research data framework: /- relatedTo: /g' \
  -e 's/^- Complements: /- relatedTo: /g' \
  -e 's/^- Companion format: /- relatedTo: /g' \
  -e 's/^- Clinical cross-reference: /- relatedTo: /g' \
  -e 's/^- Official mapping: /- relatedTo: /g' \
  -e 's/^- Harmonised by: /- relatedTo: /g' \
  -e 's/^- Interoperable with: /- relatedTo: /g' \
  -e 's/^- Closely aligned with: /- relatedTo: /g' \
  -e 's/^- International counterpart: /- relatedTo: /g' \
  -e 's/^- French counterpart: /- relatedTo: /g' \
  -e 's/^- Related working group: /- relatedTo: /g' \
  -e 's/^- Partner: /- relatedTo: /g' \
  -e 's/^- Platform interoperability: /- relatedTo: /g' \
  -e 's/^- DMP integration: /- relatedTo: /g' \
  -e 's/^- DMP tooling: /- relatedTo: /g' \
  -e 's/^- European alignment: /- relatedTo: /g' \
  -e 's/^- Open variant archive: /- relatedTo: /g' \
  -e 's/^- European integration: /- relatedTo: /g' \
  -e 's/^- Parallel life sciences DMP tool: /- relatedTo: /g' \
  -e 's/^- French content maintained by: /- relatedTo: /g' \
  -e 's/^- Maturity model: /- relatedTo: /g' \
  -e 's/^- Receives clinical variant accessions from: /- relatedTo: /g' \
  -e 's/^- Expert curation by: /- relatedTo: /g' \
  -e 's/^- Designated supervisory authority under: /- relatedTo: /g' \
  -e 's/^- Legislative basis: /- relatedTo: /g' \
  -e 's/^- Relevant to compliance with: /- relatedTo: /g' \
  -e 's/^- Legal resources: /- relatedTo: /g' \
  -e 's/^- Upstream platforms: /- relatedTo: /g' \
  -e 's/^- Used for compliance verification with: /- relatedTo: /g' \
  -e 's/^- Clinical partner: /- relatedTo: /g' \
  {} +

# ─── REMOVE — reverse-direction active lines ──────────────────────────────────
echo "--- Removing reverse-direction active lines ---"
find "$C" -name "*.md" -exec sed -i \
  -e '/^- Produced: \[\[/d' \
  -e '/^- Legislates: \[\[/d' \
  -e '/^- Hosts: \[\[/d' \
  -e '/^- Hosts node: \[\[/d' \
  -e '/^- Own platform: \[\[/d' \
  -e '/^- French supervisory authority: \[\[/d' \
  -e '/^- Standards adopted by: \[\[/d' \
  -e '/^- Integrates: \[\[/d' \
  {} +

# ─── Fix trailing text after wikilinks ────────────────────────────────────────
# These lines have valid predicates but text after the closing ]]
echo "--- Fixing trailing text after wikilinks ---"
find "$C" -name "*.md" -exec sed -i \
  -e 's/^- isPartOf: \[\[EOSC\]\] (key service provider)$/- isPartOf: [[EOSC]]/g' \
  {} +

echo ""
echo "=== Phase 7 complete ==="
echo "Run phase6_review.sh to regenerate REVIEW_PREDICATES.md and check what remains."
