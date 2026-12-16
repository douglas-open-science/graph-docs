---
title: Contributing
aliases:
  - contributing
description: "Explanation of how to contribute to this project"
tags:
  - type/MOC
hideInGraph: true
---

# Contributing to the Open Douglas Graph

This page contains all the information you will need to contribute to our project. You may also be interested in knowing how your contributions will be [[recognized]]!

## Getting started

### What you will need
1. A [GitHub](https://github.com/) account

2. Your preferred coding environment

To contribute content to this project, you will need to be able to create and interact with [Markdown](https://www.markdownguide.org/) files in a folder tracked by Git. There are many ways to do this! You can use GitHub to create files in your web browser, use your favourite text editor and a local installation of Git (either through the command line or an application such as GitHub Desktop), or use GitHub extensions integrated with your favourite code editor (such as Visual Studio Code). 

> [!idea] Try a set-up that works for you 
> Contributing to this project at Douglas BrainHack is designed to help you learn how to use GitHub in your own projects, so consider setting up this project in the environment that you usually use for coding - or one you want to learn how to use!

If you want to be able to preview a locally-rendered version of the project website and the nodes you create, you will need to be able to install a JavaScript runtime environment named [Node.js](https://nodejs.org/en). This is important if you want to contribute any new functionality to this project (e.g. adding summary statistics or visual representations of graph data).

3. Your unique [ORCID iD](https://orcid.org/)

When you contribute to this project through GitHub, your contribution will automatically be [[recognized]] using information from your GitHub profile. For this to work, it is important to link your ORCID iD to your GitHub profile! You will also need an ORCID iD to create your own [[Researcher]] node in the Open Douglas Graph. If you do not already have an ORCID iD, you can create yours [here](https://orcid.org/) and learn about how to use one [here](https://douglas-open-science.github.io/douglas-open-science/guide/Persistent_Identifiers/orcid).

4. A COMTL account

We strongly recommend setting up your own Wi-Fi access before this event using your COMTL account.

5. Access to our Discord server

Details on how to access our Discord server will be added here closer to the event!

### How to find help
If you find that you are stuck for any reason - perhaps you can't figure out how to implement a term used in these guidelines, encounter an unexpected error, or are failing our [CI tests](#passing-tests) and not sure why - please ask for help! You can do this in the `#help` channel on our Discord or visiting our hackathon help station.

## Set up your local repository

#### Step 1: Fork the project repository
You can find the Open Douglas Graph repository on GitHub [here](https://github.com/douglas-open-science/open-douglas-graph). Go ahead and [fork](https://docs.github.com/en/pull-requests/how-tos/work-with-forks/fork-a-repo) it, creating a copy of the repository which is owned by your personal GitHub account.

> [!warning]- Make sure you are forking the right repository 
> Our documentation repository, which hosts these contribution guidelines, is different than the project repository! If you want to add content to the project, make sure you are forking the [Open Douglas Graph repository](https://github.com/douglas-open-science/open-douglas-graph) and not our [documentation repository](https://github.com/douglas-open-science/graph-docs). If you want to contribute to this documentation, you are welcome to - but we're still developing guidelines for that kind of contribution, so bear with us.

#### Step 2: Clone a local copy
If you plan to edit files in your local coding environment, you will need to [clone](https://docs.github.com/en/repositories/creating-and-managing-repositories/cloning-a-repository) your GitHub repository.

#### Step 3: Installing Node.js
If Node.js is not already installed in your local coding environment (you can check using the instructions below), you should download an installer. Visit the official [Node.js](https://nodejs.org/en) website and download the LTS (Long Term Support) version for your operating system. A package manager, `npm`, is bundled with Node.js.

In your terminal, you can check your installation is complete by running the following commands:
```
node -v
npm -v
```

> [!warning]- Trouble with your installation? 
> After installing Node.js, you may need to re-load your coding environment to ensure that updated `PATH` entries take effect.

> [!tip]- Install packages into a local environment 
> You can use [Visual Studio Code](https://code.visualstudio.com/) to manage your local development environment or another tool, like [Conda](https://anaconda.org/anaconda/conda). For example, you could set up a local environment using the following commands:
> ``` 
> conda create -y -n node-env -c conda-forge nodejs=22 
> conda activate node-env
> npm ci
>```

Next, you will need to install the dependencies of the [Quartz](https://quartz.jzhao.xyz/) tool which generates the Douglas Open Graph website from the Markdown files in this repository. These are specified in the `package-lock.json` file, so navigate to this repository's folder, which contains this file and run

```
npm ci
```

#### Step 4: Test your installation
You should now be able to build and host your own local development version of this site! In the development version, you will be able to see changes you make to files in your web browser in real-time. Run `npx quartz build --serve` and wait for a command which tells you that your terminal has started a Quartz server at a local web address. You can then access this address in your browser.

## Create an issue
It is good practice to indicate what you would like to contribute with a GitHub issue, before starting to develop new content. This is helpful for several reasons:
1. It gives you the opportunity to organize your contribution into its constitutent nodes. Creating an issue is the first step in breaking down a project into components which can be added to the Open Douglas Graph as separate nodes.
2. The nodes you intend to add are more visible to other contributors, making sure that work is not duplicated.
3. Project maintainers may have useful feedback at this stage of development.

### Using the right template
When you [open an issue](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/creating-an-issue) in the project repository, you will find several issue templates to guide you in providing information which is relevant for adding or developing new content. For example, to add new content to the Open Douglas Graph, select the *Add node(s) to graph* option when you create your issue. 

The issue template you select will appear as a Markdown file - you can switch to the *Preview* tab to see what the issue will look like when it has been created. The most important thing to add to the template at this stage is your issue title. You can continue to add or modify information in the issue template, as well as fill out checklists, after the issue has been created.

> [!warning]- Adding a title
> When you add your title, replace the entire `< instructions >` field with the title of your choice, but don't replace the descriptive `[prefix]:`, which helps to keep issues organized.

### Adding nodes through issues and sub-issues
When you are adding nodes to the Open Douglas Graph, each node should first be represented as its own issue. Creating an issue for a node indicates that *all* relevant connections should be added for this node. For example, if an issue is created for `Node_1`, this issue should only be marked as completed when all other nodes connected to `Node_1` are also added to the graph with the appropriate edge relationships. In most cases, adding a node to the graph will also mean adding several related nodes. For example, if `Node_1` is a [[ResearchObject]] it may be *AuthoredBy* a [[Researcher]] node, which we will call `Node_2`. If `Node_2` does not already exist in the graph, a separate issue should be opened to add it to the graph.

When opening an issue for `Node_2`, there are two options. First, create a new issue for `Node_2` in the same way as `Node_1`, indicating that *all* relevant connections should be added for `Node_2`. However, `Node_2` may also be added as a sub-issue of `Node_1`, indicating that only the connection between `Node_1` and `Node_2` must be added to the graph along with `Node_2` (without requiring any additional connections to be mapped for `Node_2`).

To [create a sub-issue](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/adding-sub-issues), navigate to the bottom of the desired parent issue and either click "Create sub-issue" or click "Add-existing issue" to convert a pre-existing issue to a sub-issue.

To summarize:

ISSUE: represents one node (`Node_1`) and indicates intention to create all other nodes connected to that node
SUB-ISSUE: represents a node (`Node_2`) connected to a parent issue node (`Node_1`), without intention to continue mapping additional nodes connected to `Node_2`

> [!warning]- Adding edges
> You do not need to open an `[ADD]` issue to create an edge relationship - edges are created incidentally from nodes (they don't exist without their endpoints). Instead, either open an `[ADD]` issue to add nodes, thereby creating edges, or open a `[CORRECTION]` issue to add a new relationship between two existing nodes.

## Make your changes

### Creating branches
Before you begin making changes, [create a new branch](https://docs.github.com/en/pull-requests/how-tos/commit-changes/managing-branches-within-your-repository#creating-a-branch) in your GitHub repository. It's up to you what to name your branch, but give it a descriptive name - this will help you keep your changes organized! Switch to that branch to make and [commit](#commit-your-changes) your changes.

### Adding nodes
You will find a template for each [node type](/tags/type:node) in the [_templates folder](https://github.com/douglas-open-science/open-douglas-graph/tree/main/content/_templates). Copy this template into the appropriate folder for its type:
```text
open-douglas-graph/
├── content/
│   ├── _templates/
│   │   ├── FundingSource-template.md
│   │   ├── Organization-template.md
│   │   ├── Researcher-template.md
│   │   ├── ResearchObject-template.md
│   │   └── ResearchResource-template.md
│   ├── FundingSources/
│   ├── Organizations/
│   ├── Researchers/
│   ├── ResearchObjects/
│   └── ResearchResources/
```  
You can then go ahead and modify the template file to create your node. Use the naming conventions, type, and metadata specifications available in this documentation to guide you in creating your [node type](/tags/type:node).

### Modifying existing nodes
It is possible that a node relevant to your contribution already exists! If this is the case (e.g. you are adding a [[ResearchObject]] which is [[AuthoredBy]] an existing [[Researcher]] node), simply open the existing node and add the relevant connection. You should verify that metadata in this node is relevant to your use case, but do not remove any already-existing metadata. If you think metadata in this node is incorrect for your use case, open a dedicated [Correction](#using-the-right-template) issue.

### Commit your changes

### Push your commits

## Submit a pull request

### Merging branches

### Submitting checklist

## Passing tests

## Review a pull request
### Reviewing checklist