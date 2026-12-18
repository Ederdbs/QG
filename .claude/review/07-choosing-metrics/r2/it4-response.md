# 07-choosing-metrics -- round 2, iteration 4 response (quant-Rwrite)

| ID | Status | Change |
|---|---|---|
| 07-D9 | fixed | `07:193`, caption of `tbl-choosing-identity`: the value "about 50" removed. Now: "N_e,par = (sum k)^2 / sum k^2 over the line-use counts k, a ratio of two sums, bounded by the number of lines L and by 2n." No value stated (the cached CSV holds only maximum absolute deviations). |
| 07-M16 | fixed | `07:428`, caption of `fig-choosing-redundancy`: "among the 17 metric columns of the file (18 columns with `strategy`)". |

Verification: scratch `knitr::knit` of the edited chapter (scratchpad `h07v5/`), exit 0, all `stopifnot()` pass; no Quarto render. `make_downloads.R` run. No other chapter, `R/`, `CLAUDE.md` or `book/Rplots.pdf` touched.
