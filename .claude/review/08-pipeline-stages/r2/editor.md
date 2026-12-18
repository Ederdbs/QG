# Editor report: 08-pipeline-stages, round 2 (form pass)

File edited: `book/08-pipeline-stages.qmd` only. No render, no commit. 08b not touched.
Line numbers refer to the file after the edits.

## 1. Edits applied

No chunk label added, renamed or removed: no orphaned PNG/SVG in `docs/08-pipeline-stages_files/` or `book/_freeze/08-pipeline-stages/`. The source change forces the chapter to re-execute on the next render.

### Prose / caption wording changed (old -> new), for quant-advice to check

| # | line | old | new |
|---|---|---|---|
| W1 | 72 (heading) | `## The kernel: one matrix, all four stages` | same + `{#sec-stages-kernel}` (id only, no wording) |
| W2 | 317-318 | `... and, as above, a rescaling of $\theta_T$ ...` | `... and, as in @sec-stages-kernel, a rescaling of $\theta_T$ ...` |
| W3 | 215 | `holding to 4e-15 in all rows` | `holding to $4 \times 10^{-15}$ in all rows` (same number, typeset) |
| W4 | caption `tbl-s1-panel` | `the two differentiation statistics of Trap 2;` | `the two differentiation statistics of Trap 2 (@sec-stages-trap2);` |
| W5 | caption `fig-metric-pitfalls` | `Panel B: the two statistics of Trap 2 on identical data.` | `Panel B: the two statistics of Trap 2 (@sec-stages-trap2) on identical data.` |
| W6 | 604-605 (new sentence, @tbl-s3-loss and @tbl-s3-pools were cited only after their chunks) | `**Measure loss against a same-size resampling baseline** (@sec-baseline).` | same + ` @tbl-s3-loss gives the loss of the top 20 lines by merit and @tbl-s3-pools the pool they come from:` |
| W7 | caption `tbl-s3-pools` | `Pool of origin of the top 20 lines by merit (number of lines).` | `Pool of origin of the top 20 lines by merit of @tbl-s3-loss (number of lines per pool; one simulated world of 30 + 30 lines and 3,000 markers).` (scale read off the chunk and the caption of `tbl-s3-loss`) |
| W8 | checklist 1 | `(Trap 1).` | `(Trap 1, @sec-stages-trap1).` |
| W9 | checklist 2 | `(Trap 2, Trap 3).` | `(Trap 2, @sec-stages-trap2; Trap 3, @sec-stages-trap3).` |
| W10 | checklist 3 | `(Trap 4: additive simulated model, one cached dataset).` | `(Trap 4, @sec-stages-trap4: additive simulated model, one cached dataset).` |
| W11 | checklist 5 | `(Trap 5).` | `(Trap 5, @sec-stages-trap5).` |

### Table calls (col.names only)

| # | table | change |
|---|---|---|
| T1 | `tbl-s3-pools` | `kable(..., col.names = c("pool", "number of lines"))` (was `pool`, `Freq`; unit now in header) |
| T2 | `tbl-ledger` | `kable(fmt(lg, 3), col.names = c("Arm", "Stage", "GD before", "GD after", "loss, mean (%)", "loss, s.d. (%)", "share, mean (%)", "share, min (%)", "share, max (%)"))`. The data frame `lg` keeps its names (used by `pick()`); only the displayed header changes. Reason: in the last PDF in `docs/` (dated, pre-round-2) the headers `GD_beforeGD_after` and `loss % (mean)` ran into each other at A4 width; spaces let Typst wrap. |

Checked and left as is: every figure/table chunk has `fig-`/`tbl-` label, caption and (figures) `fig-alt`; every `@fig-`/`@tbl-` is cited before its chunk except the two fixed in W6; equations labelled `eq-stages-*` all cited; the symbols $\varpi_p$, $\theta_w$, $\theta_{AB}$, $GD_{WS}$, $GD_{BS}$, $F^{btw}_{ST}$, $F_{BN}$, $n_{DH}$, $\theta_S$, $UC_{ab}$, $i$, $h$, $\sigma_{DH}$, $H_T$, $H_S$ are all in `90-notation.qmd`; DH, MRD, GD, S1-S4, OCS expanded at first use; headings in sentence case; one callout (note, titled); cross-chapter targets (`sec-hp-cycle`, `tbl-hp-stages`, `tbl-het-sweep`, `eq-response-breeders`, `eq-collapse-theta`, `eq-catalogue-theta`, `eq-catalogue-theta-pools`, `eq-gd-partition`, `eq-f-stats`, `sec-genomic-prediction`, ...) exist.

## 2. Findings passed on

- **08-E1** (code, `quant-Rwrite`/`quant-writer`) `tbl-s1-panel` (qmd ~l.311): one row, 10 columns, code-name headers. In the last PDF the headers collide (`GD_withinGD_totalFst_WrightGst_Nei`, `cy-cle`). Transpose (quantity | value) or split; not applied (code change).
- **08-E2** (code) `tbl-endpoints` (~l.1036-1041): the `alleles` row is printed with 4 decimals (`11273.6250`, `40.6250`) and the headers `UC + div`, `pools higher (of 8)` collide with the values in the last PDF (`retained11273.6250`). Decimals consistent per column is not achievable with a single `fmt(ep, 4)` on a row-wise table; suggest transposing outcomes to columns or formatting per row, and shorter headers (`names(ep) <- ...` is code, so not touched).
- **08-E3** (code) Raw console output standing in for a result, no label: (a) chunk at l.65-70 (`c(lines, markers, hybrids)`), (b) chunk at l.162-169 (`part_dev` check), (c) chunk at l.194-204 (`trap2`: the four numbers the text of Trap 2 discusses, plus the ratio). (c) is a result and should be a labelled `tbl-` (e.g. via `vtab()` with `tbl-cap`); (a)-(b) could be silenced (`#| output: false`) or tabulated. Not applied.
- **08-E4** (code) `tbl-trap5-within-pool` (`within`, ~l.821): data frame printed with default 7 digits and not through `fmt()` (theta, ceiling, theta_truncation). Wrap in `fmt(within, 4)`. Same remark for `vtab()` (all `vtab` tables print `format(digits = 6)` instead of `fmt()`; mixed decimals within the `value` column are intended, flagged only because the checklist asks for `fmt()`).
- **08-E5** (code) `fig-theta-by-size`: ceiling line uses the hex `"#b2182b"` instead of `book_pal[["loss"]]` (same value; `_common.R` asks chapters to pass the palette). Legend and axes are fine.
- **08-E6** (code) `tbl-stage-cost`: orders given as plain text `O(L^2)`, `O(n L)`, `O(C m)`, `N x N`, `O(N^2) -> O(L^2)`; typeset as math (`$O(L^2)$`) for consistency with the rest of the chapter. Cell strings are code, not touched.
- **08-E7** (wording, `quant-writer`) ~l.458-463: "after Schnell and Utz (1975)" and "Schnell and Utz (1975)" are hand-typed author-year citations, not Quarto keys. The text itself says the work is not in the bibliography, so it cannot become `@key` without adding the entry; either add the BibTeX entry and cite, or drop the year.
- **08-E8** (wording) ~l.337: "NSS" and "SS" are used without expansion in this chapter (and not defined by the 08 prose; defined, if at all, in 00). Needs the author's expansion of the two groups of @kadoumi2025.
- **08-E9** (wording) l.18: "The previous chapters established *which* metrics to use." is an unanchored back-reference; suggest `@sec-choosing` (and @sec-catalogue).
- **08-E10** (callouts, `quant-writer`) The only callout, "The key structural result of S2", is `callout-note` but is neither definition nor clarification; it is a practical statement ("evaluate a crossing plan before making a single cross"), i.e. `callout-tip`, or a design decision. Also, each trap states a way to get a wrong number (Trap 1-5); under the style guide these are the `callout-warning` use case, and the chapter currently has none. Left to the writer (structure, not wording).
- **08-E11** (equations) Candidates for a label if the writer wants them cited: $UC_{ab} = \mu_{ab} + i\,h\,\sigma_{DH(a,b)}$ (~l.452, central to Trap 4 and defined inline) and $N_{e,\text{par}} = (\sum_a k_a)^2/\sum_a k_a^2$ (~l.883, used by the ledger). Identities (a), (b) are labelled only as bold (a), (b), (c); fine as is.
- **08-E12** (units, book-wide) Microseconds are written `us` here and in 07 (`07:60-65`). SI is `µs`; changing it is a book-wide decision, not made.
- **08-E13** (code, inline) Inline `sprintf("%.0e", ...)` at l.106 and l.270 prints `5e-15` as plain text; `fmt_sci()` of `_common.R` is the helper made for this (digits = 1). Inline R code, not changed.
- **08-E14** (layout, risk) `tbl-ledger` (9 columns, now with wrapped headers), `tbl-trap3-sweep` (9 columns, long names `frac_opposite_fixed`, `mean_sq_delta_p`) and `tbl-endpoints` (8 columns) are the widest; the PDF in `docs/` is older than round 2, so this was read from it and not verified on the current source. Check after the next Typst render; splitting `tbl-ledger` into a loss table and a share table is the fallback (writer's decision).
- **08-E15** (still owed) `l.288`: "Reading the S1 panel" is cited by title because `05b:1166` has no id (08-M14 of the verdict); once 05b adds one, replace by `@sec-...`.

## 3. Orphaned figure files

None (no figure label created or renamed; the two table chunks edited have no image output).
