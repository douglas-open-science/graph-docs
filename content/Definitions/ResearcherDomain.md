---
title: ResearcherDomain
verified: true
tags:
  - definition
  - type:metadata
  - type:tag
---

## Definition
*ResearcherDomain* reflects the alignment of a [[Researcher]]'s methodological approach to one of the Douglas's [research divisions](https://douglas.research.mcgill.ca/research-divisions/).

## Use
The *ResearcherDomain* metadata tag may be specified in the header of a [[Researcher]] node: <!-- would be good to link to template here -->
```
tags:
|  - ResearcherDomain:<value>
```

## Allowable values
| ResearcherDomain | Description |
| ---- | ----------- |
| __basic-neuro__ | Basic neuroscience. |
| __clinical__ | Clinical research. |
| __human-neuro__ | Human neuroscience. |
| __MH-society__ | Mental health & society. |
| __other__ | Other. |

## Notes
This metadata type is [[PRINCIPLES|additive]], meaning that a [[Researcher]] whose work encompasses several of the above areas may have multiple *ResearcherDomain* tags defined to denote historical and present approaches.