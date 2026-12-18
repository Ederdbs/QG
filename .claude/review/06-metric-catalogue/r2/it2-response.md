# 06-metric-catalogue -- round 2, iteration 2, response

| ID | Status | What changed / evidence |
|---|---|---|
| 06-D5 | fixed | Caption of `tbl-catalogue-gd-baseline`: the last row's formula now reads `100(GD_candidates - GD_ref)/GD_candidates`. No `GD_population` remains in book/*.qmd, R/, README.md or `book/downloads/06-metric-catalogue.R` (regenerated with `make_downloads.R`). The only other occurrence in the repo is the tracked duplicate `book/downloads/06-metric-catalogue 2.R` (line 642), a macOS " 2" file; left untouched (outside the brief), it needs an explicit `git rm`. |
| 06-M16 | fixed | New chunk values `chg_random`, `chg_null` in chunk `tbl-catalogue-z`. Text now states both baselines: +2.01 % against the chapter's random subset (seed 42), +1.99 % against the mean of the 1000 full null draws; the latter divided by the null CV of theta is 17.1, equal to the |z| of GD (17.1) because `discriminatory_power()` centres on the null mean and divides by the null s.d. and GD = 1 - theta. `stopifnot` asserts |chg_null/CV - |z|| < 0.05. The sentence no longer reads as an identity between 2.01 % and 17.1. |
| 06-M17 | fixed | The 1 % threshold is declared exploratory (read off after the maximum, 0.94 %, was seen, rounded up). Per-draw Monte Carlo error of alpha stated as CV/sqrt(300), first-order, from the live CV of each draw (`mc_alpha`): 0.01 pp at the median draw, 0.02 pp at the largest; labelled as not measured by repeating the null; compared with the smallest alpha of the 40 (0.03 %). |

Verification: scratch knit of the edited chapter (`.../scratchpad/it2fix/book/ch.Rmd`), exit 0, 32 s, every `stopifnot()` passes; no quarto render. Only `book/06-metric-catalogue.qmd` and `book/downloads/06-metric-catalogue.R` changed by this iteration.
