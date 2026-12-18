# 01-coancestry -- round 2 -- writer response (it2 verdict + editor pass)

Text: `book/01-coancestry.qmd`. `Rscript book/scripts/make_downloads.R` re-run from the repo root after the edits. Not rendered, not committed.

| ID | Status | Change |
|---|---|---|
| 01-M19 | fixed | 01:683-686. Old: "fixes $m^{-1}\sum_k (p_{S,k}^2 + q_{S,k}^2)$, that is $GD_S$ of @eq-hp-gd, the unweighted mean over the managed panel of the expected heterozygosity." New: "fixes $m^{-1}\sum_k (p_{S,k}^2 + q_{S,k}^2)$, the unweighted mean over the managed panel of the expected homozygosity, and with it $GD_S = 1 - \theta_S$ of @eq-hp-gd, the same mean of the expected heterozygosity." The formula is no longer equated with $GD_S$. Roxygen propagation (`R/01_metrics.R:203-204`) is the programmer's. |
| 01-E7 | fixed | 01:483. "Balding-Nichols model, with divergence parameter" -> "Balding-Nichols model [@balding1995], with divergence parameter" (`references.bib:1856`, Balding & Nichols 1995, Genetica 96:3-12). This is the citation 03:78-84 already uses for the name of the model. |
| 01-E8 | fixed | 01:666-667. After the closing quote: `... homozygosity"` -> `... homozygosity" (GCTA: the genome-wide complex trait analysis software)`. The quotation is unchanged. No reference added, because `references.bib` has no GCTA entry and the gloss needs none. |
| 01-E9 | not acted on | Editor: "acceptable as it stands", no change requested. |
| 01-E10 | fixed | 01:327-328, 338. $\bar f_m$ / $\bar f$ -> $f_{\text{mol}}$ / $f_{\text{ped}}$ in the Caballero-Toro relation and in "$f_{\text{ped}} = A_{ij}/2$". The text no longer uses $\bar f$ (90: mean coancestry over all pairs) for a genealogical coancestry. I did not write "the source's symbols" because the source PDF is not available in this tree to confirm its notation. Neither symbol appears elsewhere in `book/*.qmd`, so 90 needs no new row (they are local to one sentence). |

## Programmer

`devtools::document()` rewrote only `man/freq_metrics.Rd`; the ` 2.Rd` duplicates shown deleted in `git status` were deleted before this pass, and `man/vanraden_G.Rd` was already modified. `devtools::test()`: FAIL 0 | WARN 0 | SKIP 0 | PASS 867. `devtools::install()` done (hybdiv 0.1.0, installed Rd carries the new text). `Rscript book/scripts/make_downloads.R` re-run. A scratch knit of the chapter with the book's `_common.R` runs with no error or warning, and every `stopifnot` passes (`scratchpad/ch01/prog/01.md`). Table values are unchanged (e.g. `sum_G` -4.179e-11, `Ns_all` 0.7442). Not rendered, not committed.

| ID | Status | Change |
|---|---|---|
| 01-M19 (propagation) | fixed | `R/01_metrics.R:203-205`, roxygen of `freq_metrics()`. "fixes `mean(p^2 + q^2)` over the managed panel, i.e. the unweighted `He`" -> "fixes `mean(p^2 + q^2)` over the managed panel, the unweighted expected homozygosity, and with it the unweighted `He = 1 - mean(p^2 + q^2)`". This now matches `he_nei()` and the writer's 01:683-686. `man/freq_metrics.Rd` was regenerated. |
| 01-E11 | fixed | 01:148, 173, 236, 388, 424, 468, 642. The `Quantity` column of the seven Quantity/Value tables is `paste0("`", names(x), "`")`, so row labels print in code font and match the prose (`sum_G`, `Ns_on_G`, `min_G`, `heterozygous_fraction`). This is the editor's first option, so no prose change was needed. Values are untouched. |
| 01-E12 | fixed | 01:705. `tbl-matrix-roles` Matrix column: "`G` (VanRaden)" / "`f` (molecular coancestry)" -> `"$\\mathbf{G}$ (VanRaden)"` / `"$\\mathbf{f}$ (molecular coancestry)"`. The knit markdown shows `$\mathbf{G}$`. Typst width is still to be checked at part close, as the editor noted. |
| 01-E13 | no action | Justified exception, as the editor recorded: `format(digits = 4)` stays. |
