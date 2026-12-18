# 07-choosing-metrics -- round 2, iteration 3, verdict (quant-head)

Text judged: `book/07-choosing-metrics.qmd` as it stands (1336 lines, md5 8fc667348b72cd839557861bcdf579e3, identical to the writer's `it2fix/ch.Rmd`). Re-review of it2-verdict (REJECTED on 07-D8; M13, M14 counted) against it2-response. Changed text located by `diff` of my it2 knit source (`h07v2/k/ch.Rmd`) against the current file: intro (33-37), caption of `tbl-choosing-recommendation` (45), one `stopifnot` (496), the Finding 3 bullet (537-543), the drop-in paragraph and chunk (1274-1326). Nothing else changed. Also read: `10b-advanced-selection.qmd` 1-12 and 835-990, its `_freeze` output, `R/04_fast_metrics.R:166-170`. Installed `hybdiv` identical to the tree (deparse of the namespace, `cmp.R`: only `.__DEVTOOLS__` differs). Scratch knit under `.../scratchpad/h07v3/`, `knitr::knit`, no Quarto, nothing in `book/` edited.

VERDICT: APPROVED

## PREVIOUS IDS

- 07-D8 -- CLOSED -- The paragraph after `tbl-choosing-dropin-live` no longer calls the run of `sec-defast-restrictions` a second scale. It states the same teaching scale (`simulate_data(book_cfg)`, N = 625, L = 50, n = 60), the same floor 30 and the same `itermax` 300, and the differences: budget 1 % against 0.5 %, cap ceiling(4n/L) = 5 against 6, NP 100 against 500, `pool_tol` 0.05 against none, seed 7 against 1 and 2. Each item checked against `10b:6-10` and `10b:850-935` (`am <- 0.01`, `cap4 <- ceiling(4 * n_sel / ctx$n_lines)`, `pool_tol = 0.05, NP = 100`, `set.seed(7)`, `runs4` includes `c(30, 300)`). Same dataset checked: `fast_ctx(simulate_data(book_cfg))` returns an identical `ctx$index` under two different RNG states (TRUE; N = 625, L = 50), because `simulate_data()` seeds from `cfg$seed` (`R/00_data.R:39`). 10b's result, rerun by me with its settings (seed 7, floor 30, cap 5, NP 100, itermax 300, my own `gd`): N_e,par 25.71, loss 0.886 %; the frozen 10b table reads 25.7143 and 0.8859, so "also returned a plan below the floor of 30" holds, and 10b reports capped greedy plans meeting it. "Agreement in direction between two settings of one dataset, not across scales" is what the evidence supports. "The two seeds return the same N_e,par": live table 21.951 and 21.951, loss 0.487 and 0.500 %; the chunk now asserts `abs(diff(...)) < 1e-3`; my it2 runs (six other DE seeds, three other founder draws, 21.95 in each) agree. The 48 bound: 120 slots over 50 lines, smallest sum of squared uses at 20 lines used three times and 30 twice = 300, 14,400/300 = 48 (computed; 20,000 random count vectors reached at most 42.35; inline `fmt(...)` renders 48 in the knit); 48 < 50, the cap of 6 plays no part (the optimum uses at most 3). The text states it correctly. The penalty weight, generation budget and single dataset are named as limits.
- 07-M13 -- CLOSED -- The caption no longer holds a false universal: it names the number of lines used as a third exception, neither redundant nor expensive, with the reason it is not listed; the Finding 3 bullet gives the Cauchy-Schwarz reason and says that whether the count adds anything at fixed N_e,par is not tested. Cauchy-Schwarz: N_e,par = 1/sum p_l^2 <= number of l with p_l > 0, equality iff the used lines are used equally (the formula agrees with `fast_ne_parents()`, `R/04_fast_metrics.R:166-170`); checked on 2,000 random count vectors and, by the new `stopifnot`, on all 621 cached rows (minimum slack n_lines_used - Ne_parents = 0.141; no row at equality). The dependence on the cached column being a count of distinct lines (the file documents nothing) is declared in the response only, but the inequality holding on all rows and the text's "read as that count" suffice. A residual wording point is recorded as 07-M15.
- 07-M14 -- CLOSED -- Introduction now counts what the section "At validation, on the returned plan only" lists: two inside the optimiser, four at validation (allelic richness and pool decomposition computed on the plan, status number, monitoring item), A-NE separately and treated in @sec-choosing-ane. The table has six rows (2 + 4) and the section items 3 to 6; consistent. `11:90-93` still carries the older grouping; owed to its owner (below).
- 07-M12 -- OWED, not counted (as before).
- All other previous IDs stay CLOSED as in it2-verdict; the unchanged text was not re-judged. The edits did not touch any number those IDs rest on (diff above).

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS (counted: 1; M12 owed, not counted; below the accumulation threshold)

- **07-M15** `07:45` (caption of @tbl-choosing-recommendation) -- "three are exceptions: E-NE and A-NE ... are not redundant" to "redundant, too expensive for an inner loop, or both". The body (`07:1172-1180`) keeps A-NE out of the optimiser for cost and form (O(Nn), N x N matrix never formed), so A-NE and E-NE fall inside the "too expensive" branch of the universal and are not exceptions to it; the same sentence is now framed as three exceptions to a rule they partly satisfy. The reason given for the count of lines used ("never exceeds it") is a bound, not a redundancy argument; the body says so ("not tested"), so the caption is incomplete rather than wrong.

## OWED TO OTHER CHAPTERS (not counted against 07)

- `11:90-93` "three at validation, marker alleles retained, the within/between-pool decomposition and N_s" no longer matches 07 (four at validation, A-NE separate).
- `09:749-752` ("slower per call at N = 2,500, n = 50") against 07's reading of the cached 6.9 and 10.0 us as "not an ordering".
- As before: `10:475-476`, `90`/`92` stale wording, 10b-D6 package side, 07-E8 Typst widths, `alleles_retained_fast()` test, tracked "... 2" duplicates, stale `_freeze`/`docs` until the render batch.

## WHAT WAS VERIFIED

- Scratch knit of the current qmd (`h07v3/ch.Rmd`, md5 = book file; `data` identical to `book/data` by `diff -rq`; `_common.R` identical): exit 0 in 22 s, every `stopifnot()` passes, including the new two. Live drop-in table: DE seed 1 N_e,par 21.951, loss 0.487 %, max_use 6, share_A 0.5, index 1.144; DE seed 2 21.951, 0.500 %, 1.142; best capped greedy meeting both 31.718, -0.867 %, 0.779; 5 of 20 greedy plans meet budget and floor; inline bound 48. Same as the writer's and my it2 numbers.
- Diff of it2 source against current: only the six hunks listed above; no other prose or number moved.
- Cross-chapter facts for D8: `h07v3/t.R`: identical `ctx$index` across RNG states, `cap4 = 5`, 10b-setting rerun N_e,par 25.714 / loss 0.886 % (frozen 10b: 25.7143 / 0.8859), bound 120^2/300 = 48, random count vectors max 42.35, Cauchy-Schwarz on 2,000 draws, 621 cached rows all N_e,par <= n_lines_used, 0 at equality.
- `book/downloads/07-choosing-metrics.R` contains both new `stopifnot` lines.

## NOT VERIFIED

- Rendered HTML/Typst, Typst widths (07-E8), `_freeze`, `docs/`.
- That the cached `Ne_parents` column was produced by the formula of `fast_ne_parents()` and that `n_lines_used` is a count of distinct lines: the file has no producer; only the inequality on all 621 rows is checked. Not decisive (M13 body states it as a reading).
- 06's counts (12 of 20, 40 of 40) and Gomez-Romano 2016 at source; Nei (1973) at page level (07-B2). Not decisive.
- Whole-suite `devtools::test()`, `R CMD check`.

APPROVED
