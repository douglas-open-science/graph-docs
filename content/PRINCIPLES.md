---
title: Key principles
aliases:
  - formatting
description: "Explanation of key principles for this project"
tags:
  - type/MOC
hideInGraph: true
---

# INSTITUTIONAL (NODES)
The nodes included in this network should be related to the research conducted at the [Douglas Mental Health University Institute](https://douglas-open-science.github.io/open-douglas-graph/Organizations/05dk2r620). Specific eligibility criteria vary across node type.

# ADDITIVE (METADATA)
If a node takes on multiple roles over time (e.g. a [[Researcher]] conducts work in multiple [[ResearcherDomain]]s, multiple tags should be used to reflect this).

Similarly, a preprint, software, or dataset with multiple versions should be represented as a single [[ResearchObject]] node, with the most relevant [[DOI]] (e.g. Zenodo's [concept DOI](https://zenodo.org/help/versioning)) being used to name and otherwise populate metadata within the node. Any DOIs corresponding to additional versions of the same entity can be listed in node metadata for context. 

# SPECIFIC (EDGES)
If a relationship between two nodes is mediated by a third node (e.g. a [[Researcher]] is [[SupportedBy]] an [[Organization]] through a [[FundingSource]]), this relationship should be represented in its most specific form (i.e. the [[Researcher]] is [[SupportedBy]] a [[FundingSource]] and this [[FundingSource]] is [[SupportedBy]] the [[Organization]] - the [[Researcher]] should not then be listed as directly [[SupportedBy]] the [[Organization]]).
