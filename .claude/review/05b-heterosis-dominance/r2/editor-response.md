# 05b-heterosis-dominance -- round 2 -- writer response to the production editor

`Rscript book/scripts/make_downloads.R` re-run from the repo root; the only download that changed is `book/downloads/05b-heterosis-dominance.R`. Prose only: no chunk, number or label touched. Not rendered, not committed. Chapter md5 `9ff086305869793a51cbdd1b8ce54275` -> `bc85455520bd2c72e09a3e6d7dccadb7`.

| ID | Status | Change |
|---|---|---|
| 05b-E12 | fixed | ~32: "The Introduction and @sec-hybrid-programme tie" -> "The Preface and @sec-hybrid-programme tie". The Preface (`index.qmd:62-65`) is the other place meant; the part "Introduction" holds only @sec-hybrid-programme. |
| 05b-E13 | fixed | ~1254: "that of the sources cited above." -> "that of @sprague1942 and @griffing1956." `comstock1948` is cited in that paragraph for the design only. Evidence level of the two keys in `it1-refs.md`: abstract. |
| 05b-E14 | fixed | ~38: "(end of @sec-keystone)." -> "(end of @sec-keystone; $GD_T$ and $\theta_{AB}$ are defined again in @sec-heterosis-identity)." |
| 05b-E15, E16, E17 | deferred | Belong to `90-notation.qmd` / `08-pipeline-stages.qmd`; nothing edited. |
| 05b-E18 | skipped | Optional; needs code. |
| 05b-E19 to E23 | not writer's | Programmer step. |
| 05b-E24, E25 | not touched | Book-wide. |

## Programmer step (E19 to E23)

Verified on standalone scratch renders (HTML and Typst) of the chapter before and after: all chunks and `stopifnot()` run, same unresolved cross-chapter references in HTML, no output value changed (numbers outside code listings compared). `make_downloads.R` re-run: only `book/downloads/05b-heterosis-dominance.R` changed. Book not rendered, not committed. Chapter md5 `bc85455520bd2c72e09a3e6d7dccadb7` -> `3929635a25222fb1023c9e03257f9bef`.

| ID | Status | Change |
|---|---|---|
| 05b-E19 | fixed | Chunk labelled `tbl-het-alignment-identity`, with `tbl-cap`, `kv(..., 5)`, cited by one new sentence before it. Later tables of the chapter move up one number (auto references); "In the bracket" still refers to @eq-het-alignment. No unnamed chunk draws a figure, so none orphaned. |
| 05b-E20 | fixed | `gap.axis = 0` (all six ticks, 0.02 and 0.05 do not overlap in either format); `panel.first = grid(nx = NA, ny = NULL)` replaces the trailing `grid()`: horizontal lines only, under the data. |
| 05b-E21 | fixed | `mc_se` printed with `sprintf("%.4f", )` in the display only (`ts` stays numeric); `knitr::kable(align = )` keeps the column right-aligned. |
| 05b-E22 | fixed | `$d_k$` in the unit cells; typeset as math in both formats. |
| 05b-E23 | fixed | Negative inline values wrapped in `$...$`, with the other end of the same range: the two cited places (`resid`, `mean_rec`/`mean_ind`) and the same defect found by scanning the rendered prose (inbreeding-depression gap and z, `H_change`, `rel_cov`, `gap_rand`/`gap_plan`). |
