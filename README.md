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

## Feeds

- Posts: `/index.xml`
- Journal: `/journal.xml`

## Custom domain (optional)

Add a `CNAME` file containing the domain, list it under `resources:` in `_quarto.yml`'s `project:` block, set `site-url` to the new domain, and configure DNS per GitHub's Pages docs.
