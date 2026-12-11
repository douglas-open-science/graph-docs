---
title: Key principles
aliases:
  - formatting
description: "Explanation of key principles for this project"
tags:
  - type/MOC
hideInGraph: true
---

# ADDITIVE (TAGS)
If a node takes on multiple roles (e.g. a [[Researcher]] conducts work in multiple [[ResearcherDomain]]s, multiple tags should be used to reflect this).

# SPECIFIC (EDGES)
If a relationship between two nodes is mediated by a third node (e.g. a [[Researcher]] is [[SupportedBy]] an [[Organization]] through a [[FundingSource]]), this relationship should be represented in its most specific form (i.e. the [[Researcher]] is [[SupportedBy]] a [[FundingSource]] and this [[FundingSource]] is [[SupportedBy]] the [[Organization]] - the [[Researcher]] should not then be listed as directly [[SupportedBy]] the [[Organization]]).
