---
title: ResearcherTheme
verified: true
tags:
  - definition
  - type:metadata
  - type:tag
---

## Definition
*ResearcherTheme* reflects the alignment of a [[Researcher]]'s interests and expertise to one of the Douglas's [key research areas](https://douglas.research.mcgill.ca/key-research-areas-douglas/) (or to the additional theme of open science).

## Use
The *ResearcherTheme* metadata tag may be specified in the header of a [[Researcher]] node: <!-- would be good to link to template here -->
```
tags:
|  - ResearcherTheme:<value>
```

## Allowable values
| ResearcherTheme | Description |
| ---- | ----------- |
| __ACAD__ | Aging, cognition, & Alzheimer's disease. |
| __EANMH__ | Environmental adversity, neurodevelopment, & mental health. |
| __SADS__ | Stress, anxiety, depression, & suicide. |
| __SBR__ | Sleep & biological rhythms. |
| __YMHEI__ | Youth mental health & early intervention. |
| __OS__ | Open science. |

## Notes
This metadata type is [[PRINCIPLES|additive]], meaning that a [[Researcher]] whose work encompasses several of the above areas may have multiple *ResearcherTheme* tags defined to denote historical and present themes.