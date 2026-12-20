#!/usr/bin/env bash
# Optional extras for RHINELAB Slides. The template works without any of them.
# Run from the project folder. Each line is one `quarto add`; delete what you do not want.
set -euo pipefail
quarto add --no-prompt quarto-ext/fontawesome              # {{< fa brain >}} icons
quarto add --no-prompt quarto-ext/attribution              # image / quote attribution on slides
quarto add --no-prompt quarto-ext/fancy-text               # {{< latex >}}, {{< tex >}}, {{< bibtex >}}
quarto add --no-prompt quarto-ext/include-code-files       # pull code from files into slides
quarto add --no-prompt mcanouil/quarto-iconify             # Iconify icon sets
quarto add --no-prompt shafayetShafee/reveal-header        # running header on every slide
quarto add --no-prompt shafayetShafee/bsicons              # Bootstrap icons
quarto add --no-prompt EmilHvitfeldt/quarto-revealjs-editable   # drag and resize elements in the browser
quarto add --no-prompt EmilHvitfeldt/quarto-revealjs-codewindow # window-style code blocks
quarto add --no-prompt leovan/quarto-pseudocode            # algorithm blocks (the docs theme already styles .ps-root)
# Heavy, only if a talk needs runnable code in the browser (Pyodide / WebR):
# quarto add --no-prompt r-wasm/quarto-live
echo "Done. Enable per document, e.g.:  filters: [fontawesome, reveal-header]"
