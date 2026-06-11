# openneuroscience.org — short pitch

*Draft for slide deck / talk / site about page. Each section = one slide. Each slide carries one diagram. Diagrams use Mermaid (renders in Obsidian and on the Quartz site with no extension); one slide uses inline SVG to show the site's true node shapes. A short italic note above each diagram describes what it should show, so the same specification can later be rebuilt in Beamer/TikZ.*

**Two kinds of diagram, two conventions.**

- **Relationship diagrams** (most slides) are about the *edges* — what connects to what, and in which direction. Every node is drawn as the same neutral rounded shape, uncoloured, with its name as the label, so the eye reads the connections rather than the boxes. Colour and shape are added later, once the content is settled.
- **The "entity types" slide** uses inline SVG to show the real thing a site visitor sees: four node *shapes* in four *colours*, one per directory. This is the one place shape and colour carry meaning, and it matches the live site exactly (Okabe-Ito palette, light theme): Actors = circle `#a04880`; Standards = square `#0072b2`; Resources = diamond `#009e73`; Governance = triangle `#d55e00`.

---

## The problem

Open neuroscience has produced an enormous amount of infrastructure: data formats, repositories, consortia, standards bodies, policy mandates, ethical frameworks. Knowing how the pieces relate, and what that means for you, is genuinely hard.

The question is concrete and differs by who is asking. A researcher finishing a study needs to know which format, which repository, which consent framework, and which funder mandate applies, and how they connect. A data steward needs to translate mandates arriving faster than they can be turned into local guidance. A policymaker needs to ground an abstract requirement (FAIR, open access, a data management plan) in the concrete repositories and standards it implicates, and check whether the infrastructure to comply even exists. An infrastructure planner needs orientation before committing to systems, to avoid duplication, dead ends, or isolation from the wider ecosystem.

*Image: the pieces all exist, but how they connect is invisible. Uniform nodes scattered loosely, with a few faint "?" links between pairs that obviously ought to relate — depicting not a shortage of pieces but a landscape whose relationships are hidden.*

```mermaid
graph TD
  fmt([format])
  repo([repository])
  std([standard])
  consent([consent])
  mand([mandate])
  funder([funder])
  reg([registry])
  cons([consortium])
  fmt -. ? .- repo
  std -. ? .- repo
  consent -. ? .- repo
  mand -. ? .- funder
  reg -. ? .- cons
```

---

## The response

The Open Neuroscience Graph is a curated, openly accessible knowledge graph of the global open neuroscience ecosystem. It represents the standards, repositories, tools, governance bodies, and policies that shape the field today, and the connections between them, so that researchers, data stewards, policymakers, and infrastructure planners can see how the pieces fit together in one place.

*Image: the same pieces as the previous slide, now joined by solid labelled edges into a small connected graph — the hidden relationships made explicit and named. The edges are the point.*

```mermaid
graph TD
  repo([OpenNeuro])
  fmt([BIDS])
  mand([ANR mandate])
  consent([Open Brain Consent])
  repo -->|requires| fmt
  repo -->|recommendedBy| mand
  repo -->|implements| consent
```

---

## Design decision 1 — nodes with edges, not lists

Every entity (a format, a repository, a consortium, a policy) is a node, and every node carries labelled relationships to its neighbours. A repository does not just exist in a list; it implements a standard, requires a format, endorses a principle. The graph is navigable precisely because the connections are explicit and named. This is also the inclusion bar: a node earns its place only if it generates at least one real connection. A node that floats unconnected tells you nothing about how the field is organised; a node with edges tells you a lot.

*Image: a connected, labelled cluster, with one node off to the side faded and unconnected — making the "edges, or it does not belong" point visually.*

```mermaid
graph BT
  repo([OpenNeuro]) -->|requires| bids([BIDS])
  repo -->|implements| datalad([DataLad])
  bids -->|governedBy| sg([BIDS Steering Group])
  orphan([unconnected entity])
```

---

## Design decision 2 — edges point upward, toward authority

Every connection is written once, in the more specific or dependent node, pointing toward the standard, authority, or parent it depends on. A repository states that it implements a standard; the standard never lists the repositories that implement it. A facility states that it is governed by an institution; the institution never lists what it governs.

This is a deliberate rule, not a stylistic habit, and it does real work. It keeps each fact in one place, so there is one thing to write and one thing to correct. It stops central, widely-used entities (a format like BIDS, an identifier system, a national authority) from accumulating hundreds of outward edges and turning into unreadable hubs. And it models the field honestly: dependence runs from the specific to the general. The relationships stay visible from both ends, because the graph surfaces reverse links automatically as backlinks — looking at BIDS, you see everything that implements it, without BIDS having had to claim any of it.

*Image: three nodes along the bottom all pointing upward with solid labelled arrows to one node at the top; a single faint dashed arrow back down labelled "backlink (automatic)" shows the reverse view comes for free. The upward direction is the message.*

```mermaid
graph BT
  o([OpenNeuro]) -->|requires| bids([BIDS])
  n([NEMAR]) -->|implements| bids
  d([DANDI]) -->|requires| bids
  bids -.->|backlink, automatic| o
```

---

## The edges compose — everything climbs to a principle

Because every edge points upward toward what a node depends on, the edges chain: follow them far enough and concrete infrastructure resolves into the principle it ultimately serves. Two repositories sit near the bottom as working archives, and each climbs to the same apex through a different standard. OpenNeuro `requires` BIDS; DANDI `requires` NWB. Each standard is `governedBy` its own body and `endorsedBy` INCF, and INCF `advocates` the FAIR principles. The route to FAIR runs through INCF deliberately: advocating open and FAIR neuroscience is INCF's defining mission, so its `advocates` edge carries real weight, where a direct edge from a steering group would be incidental. The two independent standards converge on the same coordinating body, which converges on the same principle. No node had to know about the apex; the principle emerges from the chain of local, single-step dependencies, and the field's standards turn out to answer to one shared principle through one shared body.

*Image: a tall upward graph converging on a single apex, every arrow pointing up from the dependent node to the one it relies on. Two repositories at the bottom (OpenNeuro and DANDI, Resources) each climb through their own standard: OpenNeuro `requires` BIDS, DANDI `requires` NWB. Each standard fans to its own governance body via `governedBy` (BIDS Steering Group, NWB Working Group) and to INCF via `endorsedBy`; the two standards share INCF, and INCF `advocates` the FAIR principles at the apex. The shared convergence on INCF, then FAIR, is the message: independent standards answer to one principle through one body. Colour by directory once shapes are added (Resources teal, Standards blue, Actors pink-purple, Governance vermillion); for now neutral nodes with labelled edges. Many small upward edges compose into paths from concrete tools to an abstract principle.*

```mermaid
graph BT
  on([OpenNeuro]) -->|requires| bids([BIDS])
  dandi([DANDI]) -->|requires| nwb([NWB])
  bids -->|governedBy| sgb([BIDS Steering Group])
  bids -->|endorsedBy| incf([INCF])
  nwb -->|governedBy| sgn([NWB Working Group])
  nwb -->|endorsedBy| incf
  incf -->|advocates| fair([FAIR principles])
```

---

## Design decision 3 — curated and plain

Two principles keep the graph usable. **Curated, not comprehensive:** inclusion requires demonstrated adoption and a real connection to the rest of the vault, which keeps the graph readable rather than exhaustive. **Plain language throughout:** every entry is written to be read in two minutes by a neuroscientist who is not a data specialist. The goal is orientation, not documentation.

*Image: a small, well-connected core of nodes inside a dashed boundary, with two greyed-out nodes left outside it (an individual dataset, a university with no infrastructure) — conveying what is kept in versus left as plain text.*

```mermaid
graph TD
  subgraph kept [in the graph]
    a([BIDS]) --- b([OpenNeuro])
    b --- c([INCF])
  end
  x([individual dataset])
  y([university, no infra])
  b -. left as prose .-> x
  c -. left as prose .-> y
```

---

## Inclusion criteria

Not everything relevant to neuroscience belongs in the graph. A node earns its place only if it passes six tests, applied in order.

**1. Domain scope** — operates in a neuroscience data domain. **2. Type-appropriate function** — clears the bar for its kind (a repository holds data; an institute operates open infrastructure, not just research). **3. Edge generation** — produces at least one real, labelable connection. **4. Participation is not enough** — endorsing or belonging does not substitute for tests 1–3. **5. The precedent test** — would adding it commit the vault to every other entity of the same kind? **6. The removal test** — if deleted, would any node be left with a dangling link?

*Image: a vertical decision flow — a candidate entity enters the top and passes through four gates (domain, type, edges, precedent). Passing all four makes it a node; failing any one means it is not included (it may be left as prose, logged as a declined entity, or simply out of scope — the diagram does not distinguish these). This is a flowchart, not an entity graph. Tests 4 and 6 are checks layered on the others, so the diagram shows four sequential gates and the prose lists all six.*

```mermaid
graph TD
  start([candidate]) --> t1([in scope?])
  t1 -->|no| out([not included])
  t1 -->|yes| t2([existing type?])
  t2 -->|no| out
  t2 -->|yes| t3([1+ edge?])
  t3 -->|no| out
  t3 -->|yes| t4([precedent ok?])
  t4 -->|no| out
  t4 -->|yes| node([node])
```

---

## What a node is — a plain text file

Every node is a single Markdown file with a YAML frontmatter header and a short body. The frontmatter holds the structured fields: the name and any aliases, the website, status and founding year, the parent organisation, the `type/` and `domain/` tags, and a `verified` flag with the date it was last checked against primary sources. The body is three sections: a plain-language Overview, the Connections (the labelled edges), and the Resources (the primary sources). That is the whole format. Anyone who can edit a text file can read, check, or contribute a node, which is what keeps the graph open and maintainable.

*Image: a single node file shown as annotated source — the YAML frontmatter block at the top with its fields, then the three body headings (Overview, Connections, Resources). This is the one slide that shows a file rather than a graph, since the point is the format itself.*

```yaml
---
name: Brain Imaging Data Structure
aliases:
  - BIDS
website: https://bids.neuroimaging.io
status: active
founded: 2016
parent_org: BIDS Steering Group
tags:
  - type/datamodel       # directory + shape + colour
  - domain/multimodal    # research area, used for filtering
verified: true
last_reviewed: 2026-06-01
---
```

Below the frontmatter, the body has three sections: **Overview** (a 3–6 sentence plain-language summary), **Connections** (the labelled edges, e.g. `governedBy: [[BIDS Steering Group]]`), and **Resources** (the primary-source URLs). The next slides unpack the tags and the connection labels.

---

## Vocabulary 1 — entity types as shapes and colours

This is the one place shape and colour carry meaning. Every node carries a `type/` tag that fixes its directory, its shape in the graph view, and its colour: the **Actors** that do research (circle, pink-purple), the **Standards** that encode data (square, blue), the **Resources** that store and process it (diamond, teal), and the **Governance** that coordinates and regulates it (triangle, vermillion). Shape and colour are redundant channels, so the graph stays readable under colour-vision deficiency. A node may carry a second type when it genuinely plays two roles.

*Image: the legend itself — the four true shapes in their four colours with their directory labels. Inline SVG (not Mermaid) so the shapes are exact, including a real triangle and a true square, exactly as the site renders them.*

<svg viewBox="0 0 760 130" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif" font-size="15">
  <!-- Actors: circle, pink-purple -->
  <circle cx="60" cy="45" r="26" fill="#a04880"/>
  <text x="60" y="100" text-anchor="middle" font-weight="bold">Actors</text>
  <text x="60" y="120" text-anchor="middle" fill="#555">circle</text>
  <!-- Standards: square, blue -->
  <rect x="222" y="19" width="52" height="52" fill="#0072b2"/>
  <text x="248" y="100" text-anchor="middle" font-weight="bold">Standards</text>
  <text x="248" y="120" text-anchor="middle" fill="#555">square</text>
  <!-- Resources: diamond, teal -->
  <rect x="410" y="19" width="52" height="52" fill="#009e73" transform="rotate(45 436 45)"/>
  <text x="436" y="100" text-anchor="middle" font-weight="bold">Resources</text>
  <text x="436" y="120" text-anchor="middle" fill="#555">diamond</text>
  <!-- Governance: triangle, vermillion -->
  <polygon points="624,16 654,72 594,72" fill="#d55e00"/>
  <text x="624" y="100" text-anchor="middle" font-weight="bold">Governance</text>
  <text x="624" y="120" text-anchor="middle" fill="#555">triangle</text>
</svg>

The sixteen types, by directory: **Actors** — institute, consortium, programme, biobank, facility. **Standards** — fileformat, ontology, datamodel, protocol. **Resources** — repository, tool. **Governance** — policy, principles, network, working-group, authority.

---

## Vocabulary 2 — domain tags annotate every node

Each data-facing node also carries a `domain/` tag marking the research area it serves. Governance and regulatory entities that apply across all domains carry no domain tag. Tags are how the graph is filtered: every perspective and every domain view is a query over them.

*Image: a single node with its tags shown as small attached badges (`#type/repository`, `#domain/neuroimaging`) on dotted connectors — illustrating that tags are metadata attached to a node, not edges to other nodes.*

```mermaid
graph TD
  repo([OpenNeuro])
  t1(["#type/repository"]) -.- repo
  t2(["#domain/neuroimaging"]) -.- repo
```

The domains: `neuroimaging` · `electrophysiology` · `genomics` · `bioimaging` · `behavior` · `clinical` · `health` · `reproducibility` · `multimodal`.

---

## Vocabulary 3 — predicates label every edge

Connections follow the directionality rule: the dependent node writes the edge, pointing toward the authority or standard. Each edge is labelled from a controlled predicate vocabulary, composited from three sources — **FAIRsharing** for technical data-flow terms (`accepts`, `implements`, `outputs`, `extends`), **schema.org and Dublin Core** for structural terms (`isPartOf`, `memberOf`, `fundedBy`, `requires`), and **custom governance terms** for the governance layer, where no established vocabulary exists (`governedBy`, `endorsedBy`, `operatedBy`, `producedBy`, `nationalNodeOf`, `registeredIn`, `advocates`).

*Image: a worked cluster around one central node, every edge carrying its predicate label, so the predicate vocabulary is seen in use rather than as a table.*

```mermaid
graph BT
  on([OpenNeuro]) -->|accepts| bids([BIDS])
  nidm([NIDM]) -->|extends| bids
  bids -->|governedBy| sg([BIDS Steering Group])
  bids -->|endorsedBy| incf([INCF])
  dandi([DANDI]) -->|fundedBy| brain([NIH BRAIN])
```

The vocabulary is not invented from scratch: it draws on three external sources, two of which are themselves nodes in the graph. Technical data-flow and structural predicates come from [[FAIRsharing]], schema.org, and [[Dublin Core]]; the governance-layer predicates are custom, added where no established vocabulary covers the relationship.

*Image: the predicate vocabulary at the centre with three `draws on` edges to its sources — FAIRsharing, schema.org, and Dublin Core — plus a fourth note for the custom governance terms. FAIRsharing and Dublin Core are real vault nodes (Standards, square, blue); schema.org is referenced but not a node. The message is that the controlled vocabulary rests on established standards rather than ad-hoc labels.*

```mermaid
graph BT
  voc([predicate vocabulary]) -->|draws on| fs([FAIRsharing])
  voc -->|draws on| sch([schema.org])
  voc -->|draws on| dc([Dublin Core])
  voc -->|extended with| custom([custom governance terms])
```

The full predicate list and worked examples are in the vault's [Vocabulary](https://openneuroscience.org/Vocabulary) page.

---

## How it is built and runs

The whole stack is plain text and open tooling, which is what lets a small team maintain it and anyone contribute. The maintainer writes rough notes as Markdown in Obsidian. Claude reads those notes, scopes and evaluates them, and writes them back as structured nodes — Markdown with YAML frontmatter, the real vault format — and may be triggered to curate further. The maintainer then reviews and curates each node in Visual Studio Code, the human gate every change passes before it is committed. From there the flow is mechanical: validated changes are committed to GitLab, built into a website by Quartz, served through GitLab Pages, and measured with Matomo analytics. Claude assists only before anything is published, transforming raw notes into candidate nodes; the maintainer bookends the process, authoring the notes at the start and validating at the gate.

Because everything lives in Git, the GitLab–VS Code link runs both ways: any maintainer, on any machine, can clone or pull the vault, so the curation gate is not tied to one person or one location. The change log — the git diff at each commit — is itself a final review surface, showing exactly what changed, line by line, before it is accepted. The project is transferable by design.

*Image: a pipeline. The maintainer writes raw notes (Obsidian markdown); Claude reads them, scopes and evaluates, and writes structured nodes back (Obsidian markdown + YAML — the real vault format), with a dashed `curate` self-step; any maintainer then reviews and curates in VS Code (the gate — labelled "any maintainer" to mark that it is not tied to one person). VS Code and GitLab are linked both ways — commit up, change log (the diff) down — the diff serving as the final review surface and the two-way link signalling the project is transferable across maintainers and machines. From GitLab the flow is linear: Quartz → GitLab Pages → Matomo. The two Obsidian states (raw notes in, structured node out) show Claude's transformation; the maintainer bookends the human role at authoring and at the VS Code gate.*

```mermaid
graph TD
  maint([Maintainer]) -->|writes raw notes| notes([Obsidian<br/>Raw notes])
  notes -->|scope & evaluate| claude([Claude])
  claude -->|write nodes| nodes([Obsidian<br/>Structured node])
  claude -.->|curate| nodes
  nodes -->|review| vsc([VS Code<br/>any maintainer curates])
  vsc -->|commit| gl([GitLab])
  gl -.->|change log| vsc
  gl -->|build| quartz([Quartz])
  quartz -->|deploy| pages([GitLab Pages])
  pages -->|measure| matomo([Matomo analytics])
```

---

## Built to be found

The graph is not just published, it is registered so machines and people can discover it. The Open Neuroscience Graph carries a [[FAIRsharing]] record, a [[bio.tools]] entry, a permanent w3id identifier, and a Zenodo DOI for citation. Two of these targets are themselves nodes in the graph (FAIRsharing and bio.tools are the registries the vault catalogues), so the graph's own discoverability is modelled with the same `registeredIn` predicate it uses for any dataset or identifier elsewhere. The catalogue describes itself in its own vocabulary.

*Image: the Open Neuroscience Graph at the centre with four upward `registeredIn` edges fanning to its registrations — FAIRsharing, bio.tools, w3id, and the Zenodo DOI. Neutral nodes with labelled edges; FAIRsharing and bio.tools can later carry the Resources (diamond, teal) shape since they are real vault nodes, while w3id and Zenodo are external identifier services. The message is that the graph applies its own discoverability vocabulary to itself.*

```mermaid
graph TD
  ong([Open Neuroscience Graph]) -->|registeredIn| fs([FAIRsharing])
  ong -->|registeredIn| bt([bio.tools])
  ong -->|registeredIn| w3([w3id])
  ong -->|registeredIn| zen([Zenodo DOI])
```

---

## Using it — the researcher

A researcher finishing an fMRI study asks a single practical question: *where and how do I share this data?* The graph answers it as a path. The modality leads to the standard that applies, the standard to the file format it requires and to a repository that accepts it, and the repository to the consent framework and the data-protection regime that make sharing human brain data lawful. For a European researcher whose data cannot be fully anonymised, the path leads to a GDPR-compliant repository rather than a fully open one. One walk crosses standard, format, repository, and the governance that underpins lawful sharing.

*Image: a path threading down through the levels, each arrow annotated with what the step answers: study → (which standard?) BIDS → (which file format?) NIfTI; BIDS → (which GDPR-compliant repository?) Public-nEUro → (whose consent template?) Open Brain Consent; Public-nEUro → (under which data-protection regime?) GDPR.*

```mermaid
graph TD
  study([your fMRI study]) -->|which standard?| bids([BIDS])
  bids -->|file standard?| nifti([NIfTI])
  bids -->|repository?| pn([Public-nEUro])
  pn -->|whose consent template?| obc([Open Brain Consent])
  pn -->|under which regime?| gdpr([GDPR])
```

---

## Using it — the researcher, depositing genomic data

The same researcher question — *where do I deposit this?* — has a richer answer in genomics, because the deposit decision genuinely branches. Two things settle it: where in the processing pipeline the data sits (raw reads in FASTQ, aligned reads in SAM-BAM-CRAM, processed variants in VCF, or expression matrices from bulk RNA-seq), and whether it can be openly released or carries re-identification risk and must go to controlled access. The same logic runs in parallel on both sides of the Atlantic, landing in regional archives: raw and aligned reads go to the open INSDC partner archives (ENA in Europe, SRA in the US) or to controlled-access archives (EGA, dbGaP) when human data cannot be openly shared; variants can often be shared as anonymised summary statistics, going to open variant archives (EVA, dbSNP) or to controlled access when still identifiable; expression matrices go to the open archive GEO (US) or to controlled access (dbGaP, EGA). Two asymmetries are real and worth seeing, not hiding: Japan's DDBJ is the third INSDC partner for raw reads, synchronising daily with ENA and SRA, so an open raw-read deposit in one is mirrored across all three; and Europe has no vault-documented open archive for human expression data, so the European expression route is controlled-access only.

*Image: a three-tier decision tree, top to bottom: geography (Europe, United States) → data type (raw reads / FASTQ, aligned reads / SAM-BAM-CRAM, variants / VCF, expression / bulk RNA-seq) → repository (the named archives). The geography→data-type edges are unlabelled (the region is clear from the branch); the data-type→repository edges carry the access decision, `public` or `controlled`. The first three data types mirror cleanly: Europe routes to ENA / EGA / EVA, the US to SRA / dbGaP / dbSNP, with controlled-access data of every type converging on the one controlled archive per region (EGA, dbGaP). The fourth type, expression, breaks the mirror honestly: the US has both an open archive (GEO) and controlled (dbGaP), while Europe has only the controlled route (EGA) — the missing EU-open-expression node is a real infrastructure gap, left visible. This is a flowchart — a reading view of the deposit decision — not a directionality-rule entity graph. Japan's DDBJ (raw reads only) is left to prose to keep the mirror clean.*

```mermaid
graph TD
  start([Genomic data])
  start --> eu([Europe])
  start --> us([United States])

  eu --> eu_raw([Raw reads<br/>FASTQ])
  eu --> eu_aln([Aligned reads<br/>SAM-BAM-CRAM])
  eu --> eu_var([Variants<br/>VCF])
  eu --> eu_exp([Expression<br/>bulk RNA-seq])

  us --> us_raw([Raw reads<br/>FASTQ])
  us --> us_aln([Aligned reads<br/>SAM-BAM-CRAM])
  us --> us_var([Variants<br/>VCF])
  us --> us_exp([Expression<br/>bulk RNA-seq])

  eu_raw -->|public| ena([ENA])
  eu_raw -->|controlled| ega([EGA])
  eu_aln -->|public| ena
  eu_aln -->|controlled| ega
  eu_var -->|public| eva([EVA])
  eu_var -->|controlled| ega
  eu_exp -->|controlled| ega

  us_raw -->|public| sra([SRA])
  us_raw -->|controlled| dbgap([dbGaP])
  us_aln -->|public| sra
  us_aln -->|controlled| dbgap
  us_var -->|public| dbsnp([dbSNP])
  us_var -->|controlled| dbgap
  us_exp -->|public| geo([NCBI GEO])
  us_exp -->|controlled| dbgap
```

---

## Using it — staying current

The hard part is not finding a repository, it is finding the *right* one as the rules change. OpenNeuro is the obvious, famous choice, and a French researcher acting on habit would deposit there. But in April 2025 it was removed from the French list of trusted repositories. A researcher who consults the graph is caught at exactly that moment: the OpenNeuro node itself records the status change and links to the [[France]] perspective, which points to the compliant route. A maintained, connected graph corrects a stale instinct that a static list or an old search result would not. This is the practical payoff of curation, the status lives on the node you would actually visit, and the redirect is one click away.

*Image: the interception as a path. The researcher's instinct leads to OpenNeuro; a dashed edge off the OpenNeuro node carries the status flag (removed from FR trusted list, Apr 2025) to the France perspective; the perspective points on to the compliant route, Public-nEUro. The dashed edge marks OpenNeuro as a now-closed branch for this French researcher, not a dead node in general.*

```mermaid
graph TD
  you([your French fMRI study]) -->|the obvious repository| on([OpenNeuro])
  on -.->|node flags: removed from FR trusted list, Apr 2025| fr([France perspective])
  fr -->|points to the compliant route| pn([Public-nEUro])
```

---

## Using it — the data steward

A data steward at a French institution has to turn a national mandate into concrete local guidance. The graph lets them walk straight from the policy to the tools their researchers will actually use. The open science plan points to the national repository that fulfils its data-deposit requirement, the repository to the bioinformatics node that supports it locally, the node to the data-management-plan tool researchers must complete, and the repository to the metadata standard that makes deposits interoperable. Policy becomes a concrete checklist.

*Image: a path from policy down to tooling, arrows annotated with the steward's question at each hop: Ouvrir la Science → (where do we deposit?) Recherche Data Gouv → (who supports us?) IFB → (which DMP tool?) OPIDoR; Recherche Data Gouv → (which metadata standard?) DCAT.*

```mermaid
graph TD
  pnso([Ouvrir la Science]) -->|where do we deposit?| rdg([Recherche Data Gouv])
  rdg -->|who supports us locally?| ifb([IFB / ELIXIR-FR])
  ifb -->|which DMP tool?| opidor([OPIDoR])
  rdg -->|which metadata standard?| dcat([DCAT])
```

---

## Using it — the policymaker

A policymaker needs to know whether an abstract regulation has real infrastructure behind it. The graph grounds the regulation in the systems that would carry it. The European Health Data Space points to France's candidate access body, the access body to the national data asset it manages, the asset to the common data model it is being standardised into, and that model to the international network it lets France join. The chain shows, concretely, that the compliance infrastructure already exists.

*Image: a path from regulation down to working infrastructure, arrows annotated with the policymaker's question: EHDS → (who grants access in France?) Health Data Hub → (which data asset?) SNDS; Health Data Hub → (standardised how?) OMOP CDM → (interoperable with whom?) OHDSI.*

```mermaid
graph TD
  ehds([EHDS regulation]) -->|who grants access in France?| hdh([Health Data Hub])
  hdh -->|which data asset?| snds([SNDS])
  hdh -->|standardised how?| omop([OMOP CDM])
  omop -->|interoperable with whom?| ohdsi([OHDSI network])
```

---

## Using it — the infrastructure planner

An infrastructure planner weighing whether to adopt a standard needs to see who governs it and how widely it is already used before committing. The graph shows both at once. From the standard, arrows lead up to the body that governs it and the network that endorses it, out to the repositories that already require it, and on to the versioning tool they run underneath. Adoption and governance are visible in a single view, which is what de-risks the decision.

*Image: a standard at the centre, arrows annotated with the planner's question: BIDS → (who governs it?) BIDS Steering Group; BIDS → (who endorses it?) INCF; BIDS → (who requires it?) OpenNeuro and DANDI; OpenNeuro → (built on what?) DataLad.*

```mermaid
graph TD
  bids([BIDS]) -->|who governs it?| sg([BIDS Steering Group])
  bids -->|who endorses it?| incf([INCF])
  bids -->|who requires it?| on([OpenNeuro])
  bids -->|also required by?| dandi([DANDI])
  on -->|built on what?| datalad([DataLad])
```

---

## What this enables

The four walks cross the same graph in different directions, and several touch the same nodes from different angles — the researcher and the planner both pass through BIDS; the steward and the policymaker both start from a policy and descend to concrete tooling. That overlap is the point: one curated structure answers a researcher's "where do I deposit?", a steward's "how do I implement this mandate?", a policymaker's "does the infrastructure exist?", and a planner's "is this standard safe to adopt?".

The graph is open. If an entity is missing, a connection is wrong, or a perspective needs updating, contributions via GitLab are welcome. Adding a node or correcting a link takes a text editor and a merge request.

---

## Where it lives

- Site: [openneuroscience.org](https://openneuroscience.org)
- Repository: [gitlab.com/icm-institute/dac/opensciencegraph](https://gitlab.com/icm-institute/dac/opensciencegraph)
- DOI: [10.5281/zenodo.20181900](https://doi.org/10.5281/zenodo.20181900)

Currently 303 nodes across Actors, Standards, Resources, and Governance, with geographic and thematic Perspectives. Greater depth in European and French context; contributions expanding coverage elsewhere are welcome.

*No diagram — closing reference slide.*

---

*Maintained by the Data Analysis Core, Paris Brain Institute.*

---

## Appendix — full predicate vocabulary

Retained from the prose draft for reference; on a slide this is a backup/appendix table, not a main slide.

| Predicate | Source | Meaning | Example |
|---|---|---|---|
| `accepts` | FAIRsharing | Repository or tool accepts data in this format | `de.NBI` `accepts: [[NIfTI]]` |
| `implements` | FAIRsharing | Resource uses this standard internally | `Health Data Hub` `implements: [[OMOP CDM]]` |
| `outputs` | FAIRsharing | Resource delivers data in this format | |
| `extends` | FAIRsharing | Resource is derived from or is a profile of the target | `NIDM` `extends: [[PROV-O]]` |
| `recommendedBy` | FAIRsharing (inverse) | This resource is recommended by the target policy or body | `Zenodo` `recommendedBy: [[EC Open Science Policy]]` |
| `requires` | Dublin Core | Hard technical dependency | `OpenNeuro` `requires: [[BIDS]]` |
| `isPartOf` | schema.org | Structural membership or sub-unit relationship | `IFB` `isPartOf: [[ELIXIR]]` |
| `memberOf` | schema.org | Formal member retaining full institutional independence | `Rotterdam Study` `memberOf: [[ENIGMA Consortium]]` |
| `fundedBy` | schema.org | Target is a primary funder | `DANDI Archive` `fundedBy: [[NIH BRAIN Initiative]]` |
| `governedBy` | custom | Target body owns and controls the specification | `BIDS` `governedBy: [[BIDS Steering Group]]` |
| `endorsedBy` | custom | Target formally recognises without controlling development | `BIDS` `endorsedBy: [[INCF]]` |
| `advocates` | custom | Node actively champions a higher-level principle or policy it neither controls nor is bound by | `INCF` `advocates: [[FAIR principles]]` |
| `nationalNodeOf` | custom | Formally designated national representative of a network | `de.NBI` `nationalNodeOf: [[ELIXIR]]` |
| `producedBy` | custom | Target actor created or maintains this resource | `CIFTI` `producedBy: [[Human Connectome Project]]` |
| `operatedBy` | custom | Target institution directly operates this digital resource | `EDS AP-HP` `operatedBy: [[AP-HP]]` |
| `registeredIn` | custom | Trials, datasets, or identifiers formally registered, resulting in a persistent identifier | `ADNI` `registeredIn: [[LONI IDA]]` |
| `correspondsWith` | custom | Jointly maintained concept-level mapping between peer standards (symmetric) | |
| `relatedTo` | FAIRsharing | Direct relationship exists but no more specific predicate fits. Use sparingly. | |
