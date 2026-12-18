# 07-choosing-metrics -- round 2, iteration 4, post-form diff check (quant-head)

Scope: only what the editor's form pass changed in `book/07-choosing-metrics.qmd` (1336 lines, md5 8c468a628432d739c45a09f5a2d994ec). The it3 knit source no longer exists in the scratchpad, so the baseline is `book/downloads/07-choosing-metrics.R` (purl of the it3-approved text; it carries both it3 `stopifnot` lines). Diff: `knitr::purl(documentation=2)` of the current qmd against that file, which isolates every hunk below. Scratch knit: `.../scratchpad/h07v4/` (`knitr::knit`, no Quarto, nothing in `book/` edited).

VERDICT: REJECTED

## DISQUALIFYING FAILURES

- **07-D9** [criterion 1, 3, 5] `07:193`, caption of `tbl-choosing-identity` -- the form edit replaced "a sum of about 50 count ratios" by "a ratio of two sums of line-use counts with a value of about 50". The old phrase counted terms (L = 50 lines). The new phrase asserts the VALUE of N_e,par. That is a new quantitative claim and it is not supported:
  - `theta_identity_check.csv` records only maximum absolute deviations, never a value of N_e,par; no N_e,par value for the sweep exists in the repository.
  - The sweep has n_sel in {20, 100}, L = 50. For n = 20, N_e,par = (sum k)^2 / sum k^2 cannot exceed the number of line slots 2n = 40, so "about 50" is impossible for half the rows. For n = 100 the ceiling is 50 (equality only for perfectly even use). With random hybrid selections from 25 + 25 lines (my simulation, seed 1, 2,000 draws each): n = 20 mean 23.0, max 32.0; n = 100 mean 40.4, max 44.8. The selection scheme of the cached sweep is not recorded, so the value cannot be recovered; "about 50" is at best an upper bound (L) presented as a value.
  - The "ratio of two sums" part is correct (N_e,par = (sum k)^2 / sum k^2 = 1/sum p_l^2); the defect is the number. The caption's purpose (the largest absolute deviation, 2.1e-14, belongs to the metric with the largest scale) is carried by the claim that fails.

## PREVIOUS IDS

- 07-D8, 07-M13, 07-M14 -- CLOSED as in it3; the changed hunks do not touch their text or numbers (check below).
- 07-M15 -- unchanged, counted (below).
- 07-M12 -- OWED, not counted.

## NON-DISQUALIFYING OBSERVATIONS (counted: 07-M15 and 07-M16 = 2; below the threshold of 3)

- **07-M15** `07:45` -- as in it3: caption of `tbl-choosing-recommendation` lists A-NE among "exceptions" to a universal ("redundant, too expensive for an inner loop, or both") that A-NE partly satisfies; the count of lines used is justified by a bound, not by redundancy. Unchanged by the form pass.
- **07-M16** `07:428` -- caption of `fig-choosing-redundancy`, "among the 17 columns of the file": `metric_redundancy.csv` has 18 columns (`strategy` plus 17 metrics, read in R); 17 is the number of metrics in panel A. Imprecise, not a claim error.

## WHAT WAS CHECKED OF THE FORM EDITS

- Diff against the it3 text (purl of both): hunks = intro A-NE/E-NE gloss; `tbl-colwidths`; "after @caballero2002 / @lindgren1997 / @nei1973" rewording; removal of `\;` in `eq-collapse-f` and `eq-collapse-theta` (both equations read identically otherwise: 1/4 (f_ac + f_ad + f_bc + f_bd), and 1/(4n^2) sum k_a k_c f^L_ac = w' f^L w; no sign, factor or index changed); "benchmark of @sec-choosing-cost"; `identity` caption and `row.names = FALSE`; SWAR/SIMD gloss; the two figure captions; GBLUP, CV1/CV2 glosses; `knitr::kable(..., row.names = FALSE)` on `tbl-choosing-accuracy`; the reflowed list item at 1091; "code of @sec-choosing-dropin"; `{#sec-choosing-dropin}`. Nothing else moved. No number or equation changed except the one in D9.
- Acronym glosses: A-NE (accession-to-nearest-entry) and E-NE (entry-to-nearest-entry) agree with `06-metric-catalogue.qmd:399-401`. GBLUP, CV1/CV2, SIMD glosses carry no claim.
- Cross-references: script over all `book/*.qmd` for definitions (heading ids, chunk labels, `{#eq-...}`) and every `@sec-/@eq-/@tbl-/@fig-` key in 07: 59 distinct keys, 0 unresolved; no duplicate definition across the book. Every bibliography key used in 07 resolves in `book/references.bib`. `sec-choosing-dropin` is used once (intro of the code in the list item) and defined once. The 07 labels cited from other chapters (`tbl-redundancy-residual`, `fig-ne-par-at-fixed-theta`, etc.) are unchanged.
- Scratch knit of the current text: exit 0 in 22 s; every `stopifnot()` of the chapter passes, including the two changed chunks (`tbl-choosing-identity` all deviations < 1e-12, largest 2.1e-14, N_e,par; `tbl-choosing-accuracy`). Rendered tables: `tbl-choosing-identity` has two columns with no leaked row names; `tbl-choosing-accuracy` has the nine columns with no row-number column. Values in the accuracy table identical to what the chunk computes (no code change except the wrapper).
- Figure captions against the cached PNGs (viewed): `metric_redundancy.png` panel A is a 17 x 17 Spearman heat map, colour scale -1 to 1, title "across 621 selections spanning random, truncation, greedy and restricted-pool strategies"; panel B is a PCA with loading arrows, points coloured by strategy, axes PC1 88 % and PC2 7 %; panel C holds 399 selections in a coancestry band 0.666-0.670, y "marker alleles retained (of 12,000)", x "effective number of parent lines", coloured by strategy. The caption matches. Strategies in the CSV: random, truncation, greedy w = 0..1, restricted line pool (four families). `de_convergence.png` panel A is one step curve per seed, three seeds per configuration, y "best penalised index found", x fitness evaluations to 60k; panel B has four facets (achieved index, diversity loss %, effective parents, max uses per line), points = 3 seeds, large point = mean, dashed lines at 0.5, 50, 6 (none on the index facet, which has no imposed limit). The caption matches.

## NOT VERIFIED

- Rendered HTML/Typst (column widths, 9-column table, E5 text size): no render was requested. Editor items E1-E7 are form or owed items and are not counted as failures.
- The selection scheme and the N_e,par values of the cached identity sweep: not in the repository; this is why the number in D9 cannot be supported as written.

REJECTED: 07-D9
