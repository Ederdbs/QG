# 09-optimal-contributions -- round 2 editor (form pass)

File: `book/09-optimal-contributions.qmd` (content APPROVED at it2). Not rendered, not committed. Round-1 IDs 09-E1..E7 are in `../editor.md`; numbering continues here. Preview of the two figures was drawn off-render (the chunk code sourced in a scratch directory at 6.5 x 4 in, the Typst size) and read as PNG; the equation and the widest table were checked through `quarto pandoc -t typst`.

## 1. Applied

| ID | Where | Change |
|---|---|---|
| 09-E8 | chunks `ocs-make-fitness`, `ocs-project` | `make_fitness` / `project_capped_simplex` -> `cat(deparse(x), sep = "\n")` (convention already used in 01, 03, 05b). No `<bytecode: 0x...>` and no `<environment>` line, so no spurious freeze diff at each re-execution. Chunk code touched on instruction. |
| 09-E9 | `fig-ocs-frontier` | `grid()` now drawn first (plot `type = "n"`, then `lines(type = "b")`), so it no longer covers the data; the 1% budget is a heavy (lwd 2) black dotted line, distinct from the light grid, labelled "1% budget" in the plot; `alpha_trunc` line lwd 1.5. Caption: "heavy dotted black line: the 1% budget". |
| 09-E9 | `fig-ocs-relaxation` | clipped "truncation" label fixed (xlim widened by 0.4 percentage points on the right, comment in code); `grid()` moved under the points; budget line lwd 2; caption "Heavy dotted vertical line". Checked in the preview: label whole, legend over no point. |
| 09-E10 | @eq-ocs-gap | Single-line three-term `\underbrace` display replaced by `aligned` over two lines (Typst does not wrap a display equation; the single line was near the 15.8 cm text width). No `\\,`, `\!`, `\;` in it. Pandoc -> Typst converts cleanly (`underbrace(..., upright("gap"))`, `&`, `quad`). Label `{#eq-ocs-gap}` kept; cited at "the decomposition of @eq-ocs-gap" (before the display) and in the `tbl-ocs-gap` caption. No symbol or term changed. |
| 09-E11 | section ids | `{#sec-ocs-budget}` on "Setting the budget" (as asked); also `{#sec-ocs-assumptions}`, `{#sec-ocs-constraint}`, `{#sec-ocs-qp}` so the relative pointers below could become `@sec-` references. |
| 09-E12 | relative pointers -> cross-references | "the fitness printed below ... the section on quadratic programming" -> @sec-ocs-constraint, @sec-ocs-qp; "(printed above)" (`project_capped_simplex`) -> @sec-relaxation; "the fitness printed above" -> @sec-ocs-constraint; "declared above" (f for G) -> "as for @eq-ocs-gr"; "assumption 4 above" -> "of @sec-ocs-assumptions"; "The spread measured above" -> @tbl-ocs-panel-spread; "the grid above" -> @sec-relaxation; "given with the gap below" -> "given after @tbl-ocs-gap"; "the next paragraphs examine ... the decomposition below" -> "the paragraphs after @fig-ocs-relaxation examine ... the decomposition of @eq-ocs-gap". |
| 09-E13 | captions | `tbl-ocs-penalty`: `0.1\\,\\alpha_{\\max}` -> `0.1 \\alpha_{\\max}` (a `\\,` in a caption is what Typst breaks); "columns:" -> "Columns:" after a full stop in `tbl-ocs-penalty`, `tbl-ocs-convergence`, `tbl-ocs-frontier`. All figures have `fig-alt`; all tables have `tbl-cap` and `col.names`. |
| 09-E14 | text | CV0 defined at first use ("neither parent in the training set", per 08b); "1 us" -> "1 µs" (prose; package code untouched). DE, OCS, QP, MAF, A-NE already defined at first use. |

No number, claim or chunk logic changed. No chunk label added, renamed or removed.

## 2. Reported (not applied)

- **09-E15 `G_st` / `G_ST`**: 09 no longer contains the symbol (`grep -n -i "gst\|G_{st}" 09` is empty; the clause went with 09-D13). 90:268 spells it $G_{ST}$. Nothing to fix here.
- **09-E16 04c cites the section in words** at `04c-alphasimr-pipeline.qmd:2376` ("the `DE_alpha_*` scenario names are defined in the budget section of @sec-ocs"). Owner 04c: replace by `@sec-ocs-budget`. The anchor now exists in 09. (Not edited.)
- **09-E17 notation (90) still lacks** symbols the chapter now uses: $F(\theta)$ (continuous frontier, @eq-ocs-gap), $\bar u_g$ (index of the best greedy plan inside the budget), $\bar u_\lambda$ and $\theta_\lambda$ (relaxation point), $\mathcal{C}$ (box and simplex of @eq-ocs-V), $\mathbf{f}_{x,t}$, $\bar f_t$ and $\Delta f$ (the paper's, declared in the text of 09 only; 09 says $\Delta f$ is not in 90), $\mathbf{s}$, $\mathbf{d}$ (sex indicators of @eq-ocs-gr). $\theta_g$ and $\varphi$ are not in 90 with the 09 meaning ($\varphi$ there is the selection-intensity ordinate; 09 uses it for $\mathbf{c}'\mathbf{u}-\lambda\mathbf{c}'\mathbf{f}\mathbf{c}$, so a clash to resolve). For quant-writer.
- **09-E18 two relative pointers to unnumbered callouts remain** (09-E2 of round 1, still open): "(the callout on `null_distribution()` below)" in the thinning paragraph and "(the callout below on the panel and the budget)". Quarto numbers a callout only with an id prefix, not used anywhere in the book. Writer: keep, or adopt ids book-wide.
- **09-E19 `tbl-ocs-gap` caption is about 120 words**: it carries the definition of each part. Stands alone and is correct; if a shorter caption is wanted, move the part definitions to the paragraph after the table (text change: writer).
- **09-E20 percent and units**: "1%", "20%" are attached throughout the book, against the checklist's "number and unit separated by a space". Left as is: a book-wide convention (changing it is a global edit, not a chapter edit).
- **09-E21 Typst not verified**: nothing was rendered. Expected from pandoc: `tbl-ocs-thin` (7 columns) gets column widths proportional to header length and wraps its headers; `tbl-ocs-relaxation` (6 numeric columns, 4 decimals) fits. Check the Typst page of @eq-ocs-gap and of the two figures at the close render.

## 3. Execution side effects

- No label added or renamed: no new orphans.
- `book/data/ocs_panel_sweep.csv` must be committed (the chapter and its download read it).
- `book/downloads/09-optimal-contributions.R` is stale (chunk code changed): re-run `Rscript book/scripts/make_downloads.R` at close (it rewrites every chapter's script, so I did not run it).
- Tracked ` 2` duplicates for this chapter in HEAD (CLAUDE.md says they must not be tracked; `git rm`, not a hand edit of docs content): `book/_freeze/09-optimal-contributions/execute-results/typ 2.json`, `figure-html/fig-ocs-frontier-1 2.png`, `figure-html/fig-ocs-relaxation-1 2.png`, `figure-typst/fig-ocs-frontier-1 2.svg`, `figure-typst/fig-ocs-relaxation-1 2.svg`, and `docs/09-optimal-contributions_files/figure-html/fig-ocs-frontier-1 2.png`, `fig-ocs-relaxation-1 2.png`.
- Round-1 orphans (`unnamed-chunk-*` PNG/SVG in `_freeze` and `docs/09-..._files`) are no longer in the tracked list for this chapter; nothing to add.
- The re-execution at close changes both figures (grid order, label, budget line) and removes the bytecode line from `html.json` and `typ.json`.
