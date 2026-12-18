# 06-metric-catalogue -- round 2, iteration 4 (post-form diff check), verdict (quant-head)

Scope: only the form edits of `editor.md` applied to `book/06-metric-catalogue.qmd` after the it3 APPROVED. Baseline for the diff: the it3 scratch copy (`.../scratchpad/h06e/book/ch.Rmd`) against the current qmd. No Quarto render.

VERDICT: APPROVED

## PREVIOUS IDS

- 06-D5, 06-M16, 06-M17 -- CLOSED (it3); nothing in this diff touches them. The two-baselines paragraph and the 1 % / Monte Carlo paragraph changed only in the cross-reference ("as in the section on N_e,par" -> `@sec-catalogue-neparents`; "above" -> "the coefficients of variation after @tbl-catalogue-z") and in $z$ set as math; every number, sign and the identity |z_GD| = chg_null / CV(theta) are unchanged.
- 06-M18 -- OPEN, not a chapter-content item: the tracked `book/downloads/06-metric-catalogue 2.R` duplicate still needs `git rm` before commit.

## DISQUALIFYING FAILURES

None.

## Does any form edit change a claim, number or equation?

No. Full diff reviewed (24 hunks):
- Equations: `\;` removed in eq-catalogue-theta, -split, -alleles-lost, -alpha, -het-hs-dg. Terms, signs, factors, denominators and the `\wedge` connective are identical; only spacing differs.
- `tbl-catalogue-ns-edge`: `fmt(..., 3)` added. Output before and after the edit: theta 0.5 / 1.0, Ns 1.0 / 0.5 (lo / hi), values unchanged; the text "N_s = 1 at the lower bound and 1/2 at the upper" still holds. Caption gains "three decimals" only.
- Reflows (lines 35-36, 160, 1111-1114, 1141-1142): wording only; the reworded line 160 ("The timings of both are in @tbl-catalogue-timing, at this chapter's scale") says what the previous one said.
- "above" -> references: (i) 361 "the argument at the head of this section": the head of `sec-richness` (298-303) is where "a lost rare allele barely moves theta" is argued, so the pointer is right; (ii) 534 "described in @sec-richness": the paragraph declaring `metric_redundancy.csv` as cached external data with no producer is in `sec-richness` (342-346), so the pointer is right; (iii) 1241 "the coefficients of variation after @tbl-catalogue-z": the null CVs of theta and N_e,par (1151) and the per-draw CV of GD (1225) both come after the table; the claim is unchanged; (iv) 1153 `@sec-catalogue-neparents`: the section holds `tbl-catalogue-ne-par` whose caption declares the random subset as seed 42, so the pointer is right.
- Caption of `tbl-catalogue-gdbs-conc`: semicolon only. Paragraph break before "Interpretation." (753): separation only. $z$ as math (764, 1114): symbol only.

## Labels and cross-references

- Script-check: all 73 distinct `@sec-`/`@tbl-`/`@eq-`/`@fig-` keys in the chapter resolve to a `{#...}` or `#| label:` definition somewhere in `book/*.qmd` (0 unresolved). All citation keys (`@author1999` form) exist in `book/references.bib` (0 missing).
- `sec-catalogue-neparents` is defined once (heading, 261) and used once (1153); no duplicate in other chapters (grep count: 2 occurrences, both in 06).
- `grep -nE '^\s*\(@[^)]*\) '` returns only 534, `(@sec-choosing, external data, ...)`: not an example-list marker (Pandoc labels admit no comma or space). `\;` and `\!` occur 0 times.

## Does the changed chunk still pass stopifnot?

Scratch knit of a copy of the current qmd (`.../scratchpad/h06f/book/ch.Rmd`, installed `hybdiv`, no Quarto): exit 0, 32 s, no error; every `stopifnot()` of the chapter passes, including `tbl-catalogue-ns-edge` (rendering through `fmt()` on a data frame with a character column and two numeric columns: character column untouched, numerics rounded to 3). Diff of the knitted output against the it3 knit (`h06e`): only the form edits above plus the `tbl-catalogue-timing` row (8.24/129.69/15.73 -> 8.20/134.37/16.38 and the text "15.7 -> 16.4 times"), which is a single unreplicated timing run declared as such in its caption; not a content change.

## NON-DISQUALIFYING OBSERVATIONS

- 06-M18 as above (tracked duplicate).
- Editor items E1-E6 are form/owed: E1 (symbols H_lambda, A_lambda, k_A, k_B, B_full absent from the notation appendix) and E6 (`book/downloads/06-metric-catalogue.R` stale against the qmd until `make_downloads.R` is run) must be closed before the render batch; they carry no claim. E2 (Bennewitz and Meuwissen 2006 typed by hand, declared in the text), E3, E4, E5 do not alter content. With M18 the count of non-disqualifying items stays below three for this chapter.

## WHAT WAS VERIFIED

- `diff` of it3 scratch copy against the current qmd, read hunk by hunk (above).
- Key resolution script over `book/*.qmd` and `book/references.bib`: 73 keys, 0 unresolved, 0 missing bib entries.
- Scratch knit (`knitr::knit`), exit 0, no error, table values for `tbl-catalogue-ns-edge` unchanged.

## NOT VERIFIED

- Rendered HTML/Typst, `_freeze` and `docs/` (stale until the render batch); Quarto's own cross-ref resolution and the Typst appearance after removing `\;`. Owed items outside 06 as listed in it2/it3.

APPROVED
