# quinnlue.github.io

Personal research site, built with [Quarto](https://quarto.org) and deployed to GitHub Pages by GitHub Actions on every push to `main`.

## One-time setup

1. Install Quarto: <https://quarto.org/docs/get-started/>
2. On GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.

## Writing

```bash
./new.sh post "Does mixture ranking transfer across scale?"   # -> posts/does-mixture-ranking-transfer-across-scale.qmd
./new.sh journal "pilot noise floor"                           # -> journal/2026-12-01-pilot-noise-floor.qmd
quarto preview                                                 # live preview at localhost
```

New posts start with `draft: true`. Delete that line to publish.

- **Posts** (`posts/`): polished, one finding each. Get a table of contents, a BibTeX "Citation" block, and Google Scholar tags.
- **Journal** (`journal/`): short, rough notes. Shown as a table on `/journal.html`.
- **Math**: `$inline$` and `$$display$$` (KaTeX).
- **Citations**: add entries to `references.bib`, cite with `[@key]`.
- **Figures**: for posts with images, use a folder: `posts/my-post/index.qmd` + `posts/my-post/figures/`.
- **Code that runs**: Python/R cells work. Results are cached in `_freeze/`, so render locally once and commit `_freeze/`; CI reuses it and never needs your environment.

## Writing in LaTeX

Any `.tex` file in `posts/` or `journal/` becomes a normal post. You never write Markdown for it.

```bash
./new.sh post "Does mixture ranking transfer across scale?" --tex   # -> posts/does-mixture-ranking-transfer-across-scale.tex
./new.sh journal "pilot noise floor" --tex
```

The file opens with its metadata as YAML inside LaTeX comments:

```latex
%---
% title: "Does mixture ranking transfer across scale?"
% description: "One-sentence takeaway."
% date: 2026-12-01
% categories: [data curation]
% draft: true
%---
```

After that, write ordinary LaTeX: either just the body, or a full document with `\documentclass` (the preamble's `\usepackage` lines are ignored). See [`posts/state-of-my-research-7-15-26.tex`](posts/state-of-my-research-7-15-26.tex) for a real example.

**How it works.** Before each render, Quarto runs [`_scripts/tex2qmd.ts`](_scripts/tex2qmd.ts), which uses Quarto's bundled Pandoc to write `foo.tex` → `foo.qmd` next to it (so the page is `foo.html`). Nothing extra to install, locally or in CI.

- Generated `.qmd` files start with `# generated from …` and are listed in a managed block at the bottom of `.gitignore`. Don't edit them; edit the `.tex`.
- A hand-written `.qmd` is never overwritten. If `foo.tex` and a hand-written `foo.qmd` both exist, the render fails and tells you.
- Deleting or renaming a `.tex` deletes its generated `.qmd` on the next render.
- **Previewing:** `quarto preview` converts once at startup but doesn't watch `.tex` files. In a second terminal, run `quarto run _scripts/tex2qmd.ts --watch`; each save regenerates the `.qmd` and the preview reloads.

**What converts:**

| LaTeX | Becomes |
|---|---|
| `\section`, `\subsection` | `##`, `###` headings |
| `$…$`, `equation`, `align`, `gather` (and starred) | KaTeX math. A labelled block gets a Quarto equation number |
| `\cite{key}`, `\citet{key}` | citations from `references.bib`, with a reference list at the end |
| `\label{fig:x}` (also `eq:`, `tab:`, `sec:`) + `\ref`, `\eqref`, `\cref` | cross-references (`\ref` → "1", `\eqref` → "(1)", `\cref` → "Figure 1") |
| `\includegraphics{figures/x}` | an image, path relative to the `.tex` file. A missing extension is filled in from `.png/.jpg/.svg/…` |
| `\newcommand` in the file or in [`macros.tex`](macros.tex) | expanded everywhere, including inside math |
| `itemize`, `enumerate`, `quote`, `\emph`, `\textbf`, `\footnote`, `\url`, `\href` | what you'd expect |

**Limits:**

- No TikZ/PGF, no `algorithm` environments, no unusual packages: unknown commands and environments are dropped (the build prints which). Make figures as images.
- Tables: only simple `tabular`. Use an image for anything complex.
- PDF/EPS figures don't display in browsers. The build warns; export PNG or SVG.
- One equation number per display block: an `align` with several `\label`s gets one number. Unlabelled equations aren't numbered.
- Give labels a prefix (`eq:`, `fig:`, `tab:`, `sec:`) so references resolve. An unresolved `\ref` shows as **??**, as in LaTeX.
- `~` is a non-breaking space in LaTeX. For a literal tilde, write `\textasciitilde{}`. Use `` `quotes' `` for curly quotes.
- Figures go next to the post: `posts/my-post/index.tex` + `posts/my-post/figures/`.

## Feeds

- Posts: `/index.xml`
- Journal: `/journal.xml`

## Custom domain (optional)

Add a `CNAME` file containing the domain, list it under `resources:` in `_quarto.yml`'s `project:` block, set `site-url` to the new domain, and configure DNS per GitHub's Pages docs.
