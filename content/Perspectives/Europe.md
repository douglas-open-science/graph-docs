---
hideInGraph: true
tags:
  - type/perspective

---

# Europe

The European Union funds and regulates open science through Horizon Europe grant conditions and dedicated regulations such as the [[EHDS]]. It also coordinates shared research infrastructure through European Research Infrastructure Consortia (ERICs), which let national facilities, genomics platforms, biobanks, and clinical trial networks operate under common EU-level governance and funding, distinct from each country's own national policies and institutions.

## Open science policy

### Mandates

Horizon Europe-funded and European researchers must comply with several principal open science mandates.

| Who | What is required | For whom | In force since |
| --- | --- | --- | --- |
| [[ECoC]] | Research integrity and data management per the European Code of Conduct | All Horizon Europe-funded researchers | 2018 (2023 revision) |
| [[EC Open Science Policy]] | Data management plan from month 6, FAIR data deposit in trusted repository, immediate open access to publications | All Horizon Europe grantees | 2021 |
| [[Plan S]] | Immediate open access under CC BY, no embargo | Researchers funded by any [[cOAlition S]] member funder | 2021 |
| [[EHDS]] | Regulation enters into force | EU institutions and Member States | March 2025 |
| [[EHDS]] | EHR interoperability requirements apply, [[HL7 FHIR]] designated for exchange | EU healthcare providers | March 2027 |
| [[EHDS]] | Secondary use rules apply for most data categories, [[OMOP CDM]] recommended | EU health data processors | March 2029 |
| [[EHDS]] | Secondary use extends to clinical trial and human genetic data | EU health data processors | March 2031 |

### Open science track

- [[EOSC]] (European Open Science Cloud) provides the federated technical infrastructure for data sharing and discovery across European disciplines, with the [[FAIR Principles]] as its normative foundation. [[Zenodo]] and [[EBRAINS]] operate within this umbrella.
- [[cOAlition S]] coordinates the [[Plan S]] open access mandate across European funders.
- [[Science Europe]], the Brussels-based association of major European research funders, co-founded cOAlition S and publishes the [Practical Guide to the International Alignment of Research Data Management](https://scienceeurope.org/our-resources/practical-guide-to-the-international-alignment-of-research-data-management/), widely adopted as a model DMP framework.

### Health data track

The [[EHDS]] is a full regulation covering patient access to their own health data, EHR interoperability, and cross-border secondary-use infrastructure, of which open science compliance is only one part. It gives EU citizens rights to access and share their own health records across borders. It also requires Member States to make health data available for research through national Health Data Access Bodies and the federated HealthData@EU infrastructure. It designates [[HL7 FHIR]] for EHR exchange and recommends [[OMOP CDM]] for secondary analytical use, with [[GDI]] and the [[TEHDAS]] joint action implementing its technical and policy groundwork. See [[EHDS]] directly for its full scope, and [[Health]] or [[Clinical Trials]] for how it applies to health and trial data specifically.

## Research norms and principles

Alongside binding mandates, several voluntary frameworks set norms for research conduct, integrity, and assessment across European institutions.

- [[ECoC]] (ALLEA European Code of Conduct for Research Integrity) is the EC-recognised primary standard for research integrity across Horizon-funded projects, and is increasingly adopted as the basis for national and institutional codes of conduct.
- [[DORA]] (San Francisco Declaration on Research Assessment) calls on funders, institutions, and publishers to end reliance on journal-level metrics in research evaluation, with over 25,000 individual and institutional signatories worldwide as of May 2024.
- [[CoARA]] (Coalition for Advancing Research Assessment) operationalises DORA principles across European institutions through a formal commitment mechanism, with over 700 signatory organisations as of 2024.
- [[EEG101]] (COST Action CA24148) is a COST-funded European network launched in 2025 to standardise EEG methodology and build open-science infrastructure for EEG research across Europe and beyond.
- The [[UNESCO Open Science Recommendation]] provides the global normative framework to which European policy explicitly aligns.

## European Research Infrastructure Consortia

[[ESFRI]] (European Strategy Forum on Research Infrastructures) is the EU body that plans pan-European research infrastructure. Its main output is the ESFRI Roadmap, a periodic strategic prioritisation of infrastructures across six thematic domains, including Health and Food, tracked through Project and Landmark status. Only some Roadmap infrastructures go on to adopt the ERIC (European Research Infrastructure Consortium), a dedicated EU legal status ESFRI created that gives a pan-European infrastructure its own governance and funding structure across member states. Five ERICs from the Health and Food domain are directly relevant to open neuroscience.

- [[ELIXIR]] federates national bioinformatics nodes across 23 member countries as of 2024, with EMBL-EBI as the hub.
- [[Euro-BioImaging]] federates advanced microscopy and bioimage analysis facilities across member states.
- [[BBMRI-ERIC]] federates European biobanks and provides the Negotiator platform for cross-biobank data access.
- [[EATRIS]] federates translational research infrastructure for biomarker development and early clinical research.
- [[ECRIN]] supports multinational academic clinical trials through a network of national partners.

## Data platforms

### General-purpose archives

[[EMBL|EMBL-EBI]] (European Bioinformatics Institute) operates several core, general-purpose European data archives.

- [[EGA]] holds controlled-access human genomics and phenotype data.
- [[ENA]] holds open-access nucleotide sequences.
- [[EVA]] holds open-access genomic variant data.
- [[IDR]] holds reference bioimaging datasets.
- [[BioImage Archive]] holds general biological image data.
- [[EMPIAR]] holds raw electron microscopy image data.

[[OpenAIRE]] aggregates open access publications and datasets from across the continent, and operates [[Zenodo]], the general-purpose open research repository recommended for EU-funded projects.

Genomic data infrastructure follows a separate, newer path outside these established archives. The [[GDI]] project (European Genomic Data Infrastructure, 2022–2026) is deploying technical infrastructure for federated cross-border access to genomic data across 21 EU countries, implementing the [[1+MG Framework]] and aligning with the [[EHDS]] secondary use framework.

### Neuroscience-specific platforms

- [[EBRAINS]] is the open neuroscience platform created by the [[Human Brain Project]], hosting brain atlases, computational models, and neuroimaging and neurophysiology datasets.

## Clinical research

[[CTIS]] (Clinical Trials Information System) is the mandatory EU registration and results-reporting platform for interventional trials of medicinal products under the Clinical Trials Regulation (EU 536/2014), replacing the EudraCT system. It does not cover medical device trials or observational studies, which have no equivalent EU-wide regulation and are instead governed by national law and GDPR. See [[Clinical Trials]] for the exceptions. CTIS registration in turn links clinical trial data to the [[EHDS]] secondary-use framework, creating a pathway from trial registration to controlled analytical access for researchers.

## Pan-European alliances

- [[CURE-ND]] links [[Paris Brain Institute]], [[DZNE]], [[Mission Lucidity]], and [[UK DRI]] for joint neurodegenerative disease research.
- [[JPND]] coordinates EU Member States for transnational neurodegenerative disease research funding.