---
dg-publish: false
publish: false
---

# opensciencegraph

A knowledge graph of the open science ecosystem for neuroscience, built as an [Obsidian](https://obsidian.md/) vault and published at [publish.obsidian.md/openscience](https://publish.obsidian.md/openscience).

The graph maps the standards, platforms, infrastructures, policies, and working groups that make up the open neuroscience data landscape. It covers the full international open neuroscience ecosystem, with particular depth in the French and European research infrastructure context. The aim is not to be exhaustive but to make the landscape navigable, making explicit the dependencies and convergences between its many nodes.

## Structure

The vault is organised into four directories, each with a dedicated sub-index:

| Directory | Contents |
|---|---|
| `Actors/` | Research institutes, international consortia, funding bodies, and ICM core facilities |
| `Standards/` | Data format standards, terminologies, ontologies, and metadata frameworks |
| `Platforms/` | Repositories, data platforms, and clinical data capture systems |
| `Governance/` | National and European infrastructures, open science policies, working groups, and overarching frameworks |

The central navigation document is `MOC.md`, which maps the structural axes of the graph and links to each directory index.

## Node conventions

### Naming

Node titles follow one of two patterns depending on how the entity is referred to in practice.

**Abbreviation-primary nodes** are entities that practitioners consistently refer to by their abbreviation. These use the format `# ABBREVIATION — Full Name`:

```
# BIDS — Brain Imaging Data Structure
# OMOP CDM — Common Data Model
# GA4GH — Global Alliance for Genomics and Health
```

**Name-primary nodes** are entities known primarily by their full name. These use `# Full Name`, with any abbreviation in parentheses if useful:

```
# Paris Brain Institute
# Health Data Hub
# Alzheimer's Disease Ontology (ADO)
# OBO Foundry
```

The test: what would a domain expert say in conversation? *"Have you deposited in DANDI?"* vs *"Is this covered by the Health Data Hub?"* The answer is usually unambiguous. Wikilinks throughout the vault use whatever form matches the node's primary identifier.

### Writing style

Node body text is written in continuous prose rather than bullet lists of `**Term** — explanation` fragments. Connections sections use a label:value format as a structured index, but all descriptive sections (overviews, features, services, outputs) are written as readable paragraphs. Em-dashes are not used as definition separators within prose, and effort is taken to write clear sentences that are easy to parse without many comma’s, and without semicolons or listings. If lists are helpful, use bullet points using full sentences without em-dashes.

## License

This work is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). Copyright (c) 2024 Stephen Whitmarsh, Paris Brain Institute. See `LICENSE.md` for the full terms.

## Contributing

This graph started as a working reference at the [Paris Brain Institute](https://institutducerveau-icm.org) and continues to reflect that perspective in places, with nodes for ICM platforms and French infrastructure covered in particular depth. The `icm/uses` and `icm/participates` tags make this perspective explicit and filterable without imposing it on the graph as a whole. The vault is intentionally open and decentralised: any institute, lab, or individual is welcome to use it, adapt it, or contribute to it.

The vault is openly available at [gitlab.com/icm-institute/dac/opensciencegraph](https://gitlab.com/icm-institute/dac/opensciencegraph). Open an issue or pull request there, or email [stephen.whitmarsh@icm-institute.org](mailto:stephen.whitmarsh@icm-institute.org) directly. For guidance on creating new nodes, see [`_templates/README.md`](_templates/README.md), which covers the frontmatter field reference, controlled vocabularies, section guide, folder placement rules, and publishing checklist.

In open science perhaps more than anywhere else, this quote by W.B. Yeats rings true:

> *There are no strangers here, just friends you haven't met yet*
