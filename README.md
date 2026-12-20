# RHINELAB Slides

A Quarto reveal.js format built from the RHINELAB Docs extension: same tokens
(`--mt-*`), same palette, same IBM Plex type and house emphasis (bold is orange,
italic is teal), re-tuned for a projector. The docs extension is untouched.

```
_extensions/rhinelab-slides/
  _extension.yml   format defaults (canvas, plugins, navigation)
  core.scss        all rules; colours are CSS variables only
  palette.scss     dark and light token maps (edit colours here)
  title-slide.html spec-sheet title slide (reads rl: and spec: from the YAML)
  head.html        picks the palette before first paint
  tools.html       autofit, segmented bar, status bar and clock, agenda drawer
main.qmd           the lecture (outline of main.pdf, Vietnamese, English glosses)
components.qmd     every block in one deck
refs.bib           entries copied from the manuscript's reference lists (verify)
install-extensions.sh   optional third-party extensions
```

## Use

```
quarto render main.qmd      # or: quarto preview main.qmd
quarto render               # both decks into public/
```

In any `.qmd`: `format: rhinelab-slides-revealjs`. Needs Quarto 1.9 or later
(built and checked on 1.11.9).

## Keys

| key | does |
|---|---|
| `w` | light / dark palette (remembered; `?palette=light` in the URL) |
| `i` | agenda drawer: parts with budgets, slides of the current part |
| `t` | start / pause the talk clock (click the clock too; double-click resets) |
| `u` | show English glosses (`?gloss` in the URL) |
| `R` | scroll view, where slides take their own height |
| `M` `B` `C` `E` `S` `O` `?` | Quarto's menu, chalkboard, pen, PDF export, speaker view, overview, help |

The clock starts by itself on the first slide change. Each `# Part` can carry
`{data-minutes=25}`; the status bar then shows `§1 03:12 / 25′` and turns amber
at 90 % and red when over. `rl: {duration: 150}` sets the whole-talk budget.

## Canvas and adaptive height

The canvas is 2560 × 1440 (16:9) with a 40 px root, about 30 px on a 1080p
projector, so slides can be dense without crowding. For other shapes edit
`width` and `height` in `_extension.yml` (21:9: 3200 × 1350; 4K: 3840 × 2160 and
a 60 px root in `core.scss`).

Height adapts in three steps: a slide that overflows is shrunk down to 62 %
(`data-fit-min=".8"` raises the floor), then it scrolls inside itself, and `R`
switches the whole deck to the scroll view. `{.nofit}` turns this off per slide.

## Blocks

`.claim` `.lede` `.grid .g2/.g3/.g4` `.card .accent/.teal/.ok/.warn` with
`[Label]{.ct}` `.vs` `.poll` `.eq` (`data-label="(2.1)"`) `.spec` `.agenda`
`.tag` `.pull` `.dense` `.xdense` `.muted` `.center`, callouts, theorem divs,
tabsets, Mermaid. Slide label: `## Title {data-kicker="§1.2"}`.

Two rules that cost time otherwise:

- Never put a `#` heading inside a `:::` div. Quarto turns it into a `<section>`,
  which reveal.js counts as a slide. Use `[Label]{.ct}`.
- Never put an HTML comment before the first heading; it becomes a blank slide.

## Notes

- Math uses KaTeX from a CDN, and the IBM Plex fonts come from Google Fonts,
  so the first load needs internet. After that a browser cache covers it.
- Mermaid diagrams follow the palette through CSS. Graphviz output does not.
- `multiplex` (audience follows the speaker live) needs a server and is not enabled.
- Optional third-party extensions: `./install-extensions.sh`, then
  `filters: [fontawesome, reveal-header]` in the document. Not tested here.
