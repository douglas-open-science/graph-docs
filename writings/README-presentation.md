# Building Presentation.md into a Beamer slide deck

This turns `Presentation.md` into a typeset PDF deck using **Pandoc → Beamer** with the
**Metropolis** theme. `Presentation.md` stays the single source of truth; the slides are
a derived artifact built into `build/`.

## What it produces

`build/Presentation-slides.pdf` — a 16:9 PDF deck. Prose, headings, lists, the YAML
code block, and citations are typeset by LaTeX. Each Mermaid diagram is
pre-rendered to a PDF image and embedded.

## One-time setup

Install the toolchain:

```bash
# macOS
brew install pandoc
brew install --cask mactex          # provides xelatex + Beamer + Metropolis
npm install -g @mermaid-js/mermaid-cli
brew install librsvg                # provides rsvg-convert for the SVG legend
```

If you do not have `rsvg-convert`, the script falls back to `cairosvg`
(`pip install cairosvg`).

Check Metropolis is present:

```bash
kpsewhich beamerthememetropolis.sty
```

If that prints nothing, install it with `tlmgr install metropolis` (and its
dependencies `pgfopts` and `fira` if prompted).

## Build

```bash
cd writings
./build-slides.sh
open build/Presentation-slides.pdf
```

## How it works

1. `prerender-mermaid.py` copies the Markdown, finds every ` ```mermaid ` block,
   renders each to `build/diagrams/diagram-NN.pdf` with `mmdc`, and swaps the
   block for an `\includegraphics` line. The one raw `<svg>` legend (entity
   types) is rendered the same way.
2. `build-slides.sh` runs `pandoc --to beamer --slide-level=2`, so every `##`
   heading becomes one slide. The `#` Part dividers become section frames.

## Known rough edges (first draft)

- **Slide level.** `--slide-level=2` means each `##` is a frame and each `#`
  (Part 1 / Part 2) is a section divider. The italic audience lines under the
  Part headings become body text on the divider — fine, but check they fit.
- **Three dense diagrams overflow.** FAIR-fifteen, "Depositing genomic data",
  and "Does the infrastructure connect countries?" have many nodes. They are
  height-capped to fit, which shrinks them. For a real deck, split each across
  two frames or move to an appendix "zoom" slide. The build will still produce
  them, just small.
- **The features slide** ("The Open Neuroscience Graph") is a long bullet list
  with nested sub-bullets. On one frame it may overrun. Consider an
  `\framebreak` (allowframebreaks) or splitting it.
- **Speaker notes.** The genomics *Speaker notes* italic paragraph currently
  renders as body text. To make it real Beamer notes, wrap it in a notes
  environment (not done in this first pass).
- **Theme colours.** Metropolis defaults are used. Matching the site's
  Okabe-Ito palette is a later styling pass (edit a small preamble `.tex`).

## Files

- `Presentation.md` — the single source of truth (content and slides).
- `build-slides.sh` — the build entry point.
- `prerender-mermaid.py` — Mermaid/SVG pre-render step.
- `build/` — generated; safe to delete and rebuild. Add to `.gitignore`.
