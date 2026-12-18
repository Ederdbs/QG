# 06-metric-catalogue -- round 2, iteration 3, verdict (quant-head)

Text judged: `book/06-metric-catalogue.qmd` (changed text of it2: caption of `tbl-catalogue-gd-baseline`, chunk `tbl-catalogue-z` and the two-baselines paragraph, the 1 % / Monte Carlo paragraph after `tbl-catalogue-seeds-z`), plus `book/downloads/06-metric-catalogue.R`. Read: it2-verdict.md, it2-response.md. Scratch knit of the chapter (`.../scratchpad/h06e/book/ch.Rmd`, no Quarto render, installed `hybdiv`): exit 0, 32 s, every `stopifnot()` passes, including the new ones. Diff of the knitted output against the it2 knit (`h06c`): only the expected lines (the two-baselines paragraph, the exploratory/Monte Carlo sentences, and a timing row that varies by run).

VERDICT: APPROVED

## PREVIOUS IDS

- 06-D5 -- CLOSED -- caption at 06:1014 now defines the last row as 100(GD_candidates - GD_ref)/GD_candidates, the name of the row in the table (06:1022, 1133 of the knit). `GD_population` occurs 0 times in `book/06-metric-catalogue.qmd` and in `book/downloads/06-metric-catalogue.R`. Live table: GD_candidates 0.32809, GD_ref 0.32586, last row 0.67967 %.
- 06-M16 -- CLOSED -- text now gives the two baselines: +2.01 % against the chapter's random subset (seed 42), +1.99 % against the mean of the 1000 full null draws, and 1.99 % / CV(theta) = 17.1 = |z| of GD. The identity is exact and I re-derived it: z_GD = (GD_t - mean GD)/sd GD, GD = 1 - theta so sd GD = sd theta and GD_t - mean GD = -(theta_t - mean theta), hence |z| = (theta_t/mean theta - 1) * mean theta / sd theta = chg_null / CV(theta). The `stopifnot` (tolerance 0.05) passes.
- 06-M17 -- CLOSED -- the 1 % is declared exploratory (read off after the maximum 0.94 % was seen, maximum rounded up). Monte Carlo error of alpha stated as CV/sqrt(300), first order: alpha = 1 - GD/GD_ref, d alpha = (GD/GD_ref^2) d GD_ref ~ se(GD_ref)/GD_ref = CV/sqrt(300), with GD of the selection held fixed and the null of `alpha-draws` indeed B = 300 (06:1073). Live: 0.01 pp at the median draw, 0.02 pp at the largest, against a smallest alpha of 0.03 %; the text says it could change that sign and that the figure is first-order and not measured by repeating the null.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- 06-M18 `book/downloads/06-metric-catalogue 2.R:642` -- tracked macOS duplicate that still carries `GD_population`; the writer declared it and left it. Outside the text of the chapter and not read by the book, but CLAUDE.md requires `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` to be empty (seven such files tracked under `book/downloads/`). It needs `git rm` before commit; it does not count against the chapter.
- The two non-disqualifying items carried from it2 (below the threshold of three) are unchanged by this iteration; nothing new accumulates.

## WHAT WAS VERIFIED

- `grep -c GD_population` on the qmd and the generated R script: 0 and 0.
- Scratch knit (`knitr::knit("ch.Rmd")`, copy of the current qmd, installed package): exit 0, 32 s; two-baselines paragraph live: +2.01 % / +1.99 % / 17.1 vs |z| 17.1, N_e,par |z| 12.2; capped truncation z on GD: 12 of 20 draws at z < -2, ANE 20 of 20; alpha 1 % maximum 0.94 %, CV/sqrt(300) 0.01 / 0.02 pp, 2 x median CV = 0.49 %.
- Algebra of both new statements (identity and delta method), above.

## NOT VERIFIED

- Rendered HTML/Typst, `_freeze`, `docs/` (stale until the render batch). Toro 2020, Cockerham 1967, Lacy 1989, Bell & Dean 1970, Bennewitz & Meuwissen 2006 (declared in the text; no number rests on them). Owed outside 06 as listed in it2 (07:1024, 07:995-999, the 90 rows, `alleles_retained()` oracle and test, "candidate pool" residue elsewhere).

APPROVED
