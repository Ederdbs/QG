# Chapter 10 (book/10-combinatorial-selection.qmd, 1610 lines) -- round 2, iteration 1, audit

Read-only on the book and on R/. Working tree = HEAD for the qmd (`git diff HEAD -- book/10-combinatorial-selection.qmd` empty). Scratch scripts and outputs: `/private/tmp/claude-501/s/400852665412/scratchpad/r2c10/` (`knit.R`, `d19.R`, `oracle.R`, `seeds30.R`, `capde.R`, `rerun_bench.R`, `bench.R`, `dl.R`, `cmp.R`). Round-1 closed items (D1-D18, M1-M4, M6-M18, R1-R24 as closed in it3) are not re-raised. IDs continue round 1: 10-R25 onward.

## What was run, and the result

| check | command / method | result |
|---|---|---|
| whole chapter knit, working tree package (`pkgload::load_all`), cwd `book/`, serial | `Rscript knit.R` | 7.3 min, no error, every `stopifnot()` passes (including `window-ends`, `de-budget` `c(0,10,10)`, `warm-ablation` seed-9 equality, `ocs-bound` formula) |
| knit prose vs the committed freeze (`_freeze/.../html.json`, `result$markdown`), paragraph by paragraph (`cmp.R`) | normalised paragraphs, sets compared | every inline-number paragraph identical, including the budget Result (1.334 / 1.438 / 1.481, 0/10/10, 0/1/0 over budget, sd 0.0169 -> 0.0028); only the wall-clock seconds differ (0.9 -> 16.2 knit, 0.8 -> 12.4 frozen; machine dependent, labelled so). The frozen chapter is current with the qmd. |
| `sel_greedy` vs a literal greedy (recompute `mean(f[c(S,j),c(S,j)])` for every candidate) | `oracle.R`, n = 20, 7 weights x {no cap, 3, 4} | identical plans in 21/21 |
| `decode` vs a literal loop oracle (first occurrence kept, duplicates filled with lowest free index, clamping) | 300 random vectors, incl. out of the box | identical (an integer-vs-double mismatch in my first oracle was my own, fixed) |
| `make_fitness` (with and without `max_use = 4`) vs literal alpha + cap violation | 50 vectors, half seeded with truncation | max abs diff 0; fitness(truncation) = 29.22424 = 1000 x 0.031216 - 1.991937 (the chapter's table value) |
| `alpha_loss`, `sel_truncation_cap` (cap 4), `ne_parents`, `status_number` vs literal / `ref_*` | `oracle.R` | all equal. (`ref_ne_parents` needs `ctx$parents`, i.e. a `ctx_from_pools()` context, as its own docs say; not a defect.) |
| `decode_lines(p = 0)` = capped truncation (10:754) | `dl.R`, caps 3-6, and no cap = truncation | identical, 5/5 |
| `regenerate.R search`, book-scale half only (the producer of `search_benchmark.csv`), rerun and compared row by row | `rerun_bench.R` (lines 271-377 of `regenerate.R`, ~3 min) | all 36 book rows reproduce: max abs diff index 5e-15, alpha 5e-18, bound 3e-15. Production half (N = 10,000, ~10 min+, 0.745 GiB) NOT rerun. |
| numbers quoted from the benchmark (paired differences, s.e., t, p, capped sd 0, `bound_certified` FALSE 36/36, 0.745 GiB, anneal 1.5276 vs bound 1.5543 gap 1.718%) | `bench.R` | all match the text (book 0.3004 s.e. 0.0087; production 0.1103 s.e. 0.0322, t 3.42, p 0.076; capped 0.0041 x3 and 0) |
| `de_constraints.csv` quoted values (pool 0 in 9/9, loss 0.052-0.073% vs 0.5, Ne 75.8-77.2 vs 50, max_use 5, 6, 6, line arm Ne 50.25 / 50 / 50, loss 0.417-0.497) | read the file | match. **The file is external: no producer in the repo (`git log`: initial commit and one edit; no `regenerate.R` target). Not reproducible and the chapter says so (10:810-816); it stays unreproducible.** |
| cross references (`@sec-`, `@eq-`, `@tbl-`, `@fig-`, 4 citation keys) | grep of definitions | all resolve |
| downloads script vs `knitr::purl` of the current qmd | `diff` | identical apart from the `_common.R` header and the footer |
| ASCII of the package code touched here | not re-checked (no R/ edit in this chapter's scope since it3) | n/a |

## Findings

### 10-R25 [H] -- 10:489-493 -- 10-D19, established by experiment (what the hard-coded omega grid really is and does)
The sentence: "A grid of round numbers such as {0.25, 0.5, ..., 30} -- the one this chapter used before it was measured, and the one `sel_de()` hard-codes for its warm start -- lies entirely above the weight from which the plan is truncation and returns the *same* selection at every value, which makes greedy look an order of magnitude worse than it is." Unchanged in the tree.

Experiment (`d19.R`; book ctx, simulation seed 1, n = 60, `null_distribution(B = 400, B_full = 60)`, w_crossover 5.438446e-5, alpha_trunc 4.1216%). Plans from `sel_greedy()` on five grids:

| grid | values | distinct plans | return truncation | smallest w that is truncation |
|---|---|---|---|---|
| `{0.25, 0.5, 1, 2, 4, 8, 16, 30}` (the round grid the sentence names) | 8 | **1** | 8 of 8 | 0.25 |
| `seq(0.25, 30, by = 0.25)` | 120 | **1** | 120 of 120 | 0.25 |
| `sel_de()` hard-coded: `c(0, 0.25, 0.5, 1, 2, 4, 8, 16)` (`R/03_de_select.R:263-264`; the chapter prints it at 10:1036) | 8 | **2** | 7 of 8 | 0.25 |
| benchmark grid (0 and 19 log values 1e-5..10) | 20 | 12 | 9 | 0.0215 |
| fine grid (60 log values 1e-6..1e-1) | 60 | 46 exact (39 by the chapter's 8-decimal rounding) | 11 | 0.0142 |

The two plans of the `sel_de()` grid: omega = 0 (index 0.1343128, alpha -1.352%) and truncation seven times (index 1.9919371, alpha +4.1216%).

Best feasible greedy plan (own alpha <= budget), index, by grid and budget alpha_max (NA = no plan of the grid is feasible):

| alpha_max | round grid | `sel_de()` grid | benchmark grid | fine grid |
|---|---|---|---|---|
| 0 | NA | 0.1343 | 0.8672 | 1.1765 |
| 0.25% | NA | 0.1343 | 0.8672 | 1.1765 |
| 0.5% | NA | 0.1343 | 0.8672 | 1.2856 |
| 1% | NA | 0.1343 | 1.3782 | 1.4226 |
| 2% | NA | 0.1343 | 1.3782 | 1.6841 |

Ratio fine / `sel_de()`-grid index: 8.76, 8.76, 9.57, 10.59, 12.54 for the five budgets. Fine / benchmark at 1%: 1.032.

What is therefore true and what is not:
- TRUE: the round grid named lies entirely above flat_from (0.25 > 0.0215 and 0.0142; the chunk's `stopifnot` at 10:472 asserts exactly this) and returns one plan, truncation, at every value.
- FALSE as written (criterion 5): "the one `sel_de()` hard-codes". The hard-coded grid contains omega = 0, stops at 16, and returns two distinct plans; the chapter's own `tbl-combinatorial-seeds` and 10:1141-1142, 10:1173-1175 say so. The `stopifnot` does not test the `sel_de()` grid at all.
- "An order of magnitude worse" has a number behind it only for the `sel_de()` grid, and only as a ratio of indices (8.8 to 12.5; 10.6 at the 1% budget; as a difference 1.289 index s.d.): there the only feasible plan is the omega = 0 plan. For the round grid it is undefined (no feasible plan at any of the five budgets, since alpha_trunc 4.12% exceeds the largest budget 2%). For the benchmark grid the loss is 3.2% at 1%, not a factor of ten. The chapter itself refuses ratios of the index at 10:859-860 ("the index has no natural zero"), so a ratio is the wrong unit in this book.
- "The one this chapter used before it was measured" is draft history, not a statement the reader can check.

Suggested repair (author's): "A grid of round numbers such as {0.25, 0.5, ..., 30} lies entirely above the weight from which the plan is truncation and returns that one plan at every value; at the 1% budget it has no feasible plan at all (alpha_trunc is 4.12%). The seed grid `sel_de()` hard-codes, {0, 0.25, ..., 16}, adds omega = 0 and so holds two plans, the omega = 0 plan (index 0.134) and truncation seven times; the best feasible greedy plan it offers at 1% is 0.134 against 1.423 on the fine grid and 1.378 on the benchmark grid." Numbers from a chunk (the table above is 12 lines of `sel_greedy` calls).

### 10-R26 [M] -- 10:1260-1264, 10:60-62, 10:1234, 10:1457-1459, 10:1580-1583, 10:1591-1595 -- "above the best fine greedy in all 10 seeds" at 120,000 evaluations holds on seeds 1-10 only (criterion 7)
`stopifnot(bud_tab[["above fine greedy"]] == c(0, 10, 10))` is seed-specific. Rerun with 30 fresh seeds, 101-130, same calls (`seeds30.R`, `set.seed()` before each run, default warm start, 1% budget, best feasible fine greedy 1.42265):

| config | mean | sd | above fine greedy | over budget | above and within budget |
|---|---|---|---|---|---|
| NP 120, itermax 250 (30,000) | 1.3454 | 0.0276 | 0 of 30 | 0 | 0 of 30 |
| NP 120, itermax 1000 (120,000) | 1.4423 | 0.0113 | **28 of 30** | **2** | 26 of 28 within budget |
| NP 300, itermax 2000 (600,000) | 1.4832 | 0.0067 | 30 of 30 | 0 | 30 of 30 |

At 120,000 the two seeds below the greedy are 106 (1.42102) and 108 (1.42166); the two over budget are 114 (alpha 1.00014%) and 121 (1.00036%), both above the greedy plan. With the chapter's seeds 1-10: 38 of 40 above, 3 of 40 over budget. The mean-level statement stands (1.4423 vs 1.4227, t = 9.5 on 29 df against the greedy value) and is the right one to quote; the count "all 10 seeds" and the table's "10, 10" are properties of seeds 1-10, with a margin of 1.7 sd at 120,000 (0.0197 / 0.0113). Rewrite as "above in 10 of 10 seeds (seeds 1-10; 28 of 30 on 30 further seeds)", or quote the mean difference with its s.e. The same reading in the strategy table and summary ("above it at 120,000") should carry "mean index". The 30,000 and 600,000 readings hold in 30 of 30.
Also: the five-budget claim of the introduction ("the mean DE index is below the best feasible greedy at each of five budgets", 10:57-60, `stopifnot` at 10:1393) holds: 30 fresh seeds (201-230) per budget, 18,000 evaluations: 0 of 30 above at every budget (DE means 0.9666 / 1.0648 / 1.1553 / 1.3266 / 1.5835 against 1.1765 / 1.1765 / 1.2856 / 1.4226 / 1.6841; sd 0.021-0.035); 2 of 30 plans over budget at 0.25%.

### 10-R27 [M] -- 10:945-952, 10:1525-1527, 10:1535-1537, strategy row 4 (10:1552) -- the "sd 0" capped DE rows are the DE's starting points; the "why seeds agree exactly was not examined" can be answered
The chapter says (10:947-948) the capped cells have seed sd 0 and "why the seeds agree exactly was not examined", and that `de_hybrid_cap` "returns the `tempering_cap` row" and `de_lines_cap` the `ocs_round_cap` row. Reproduced at book scale (`capde.R`: benchmark ctx via `fast_ctx`, B = 500 null, cap 5, `sel_de(NP = 100, itermax = 300, max_use = 5)` seeds 1-3, `sel_de_fast(..., max_use = 5)`):
- The eight default seeds under the cap are 4 distinct plans: omega = 0 (index 0.1343, alpha -1.357%), omega 0.25-1 (index 1.109723, alpha 0.976%, feasible), omega 2-16 (1.105585, alpha 0.881%, feasible; this is capped truncation at cap 5).
- `sel_de(max_use = 5)` returns index 1.109723, alpha 0.9757% in 3 of 3 seeds, a plan that is a seed plan (seed 1: identical set to seed plan 2; seeds 2-3: the w = 1 seed plan up to 2 hybrids, same index and alpha). `sel_de_fast(max_use = 5)` returns 1.105585 = capped truncation (`decode_lines(p = 0)`, its zero vector), a different set of hybrids with the same index and alpha (the index is additive in line effects, so equal line usage means equal index; the sums over the 16 differing hybrids are 20.29259 on both sides).
- Hence: in the capped cells the DE returned its feasible starting point and did not improve on it in 3/3 seeds at 30,000 evaluations; the exact agreement with `tempering_cap` (1.1097) and `ocs_round_cap` (1.1056) is agreement of line usage, not independent convergence. The 0.0041 "unjudged gap" at the book scale (10:949-951) is the difference between the capped greedy plan at omega 0.25-1 and capped truncation, i.e. between two seeds. The capped rows say how good the seeds are, not what the optimisers do. The chapter's conclusion (tie at production, rank by cost) is unaffected; the explanation line should replace "was not examined", and "ahead of / behind" language for capped rows should say "the starting point returned". Production half not rerun (see NOT VERIFIED), so the same mechanism at production is a hypothesis.

### 10-R28 [L] -- 10:860-865, 10:875-876, 10:957-958 -- "every restriction is slack" in the N-key arm contradicts "the largest use ... reached [the cap of 6] in 2 of 3 seeds"
From the file: hybrid-key max_use 5, 6, 6 against a cap of 6. A realised use equal to the cap is on the boundary, not slack. The Ne and loss restrictions are slack (75.8-77.2 vs 50; 0.052-0.073% vs 0.5%). Say "alpha and N_e,par slack; the cap reached, not exceeded, in 2 of 3 seeds". The inference "slack at the end = unconverged search" is then weaker for the cap.

### 10-R29 [L] -- 10-M5 update -- what is left
Closed since it3: the unnamed-chunk orphans (`docs/..._files` and `_freeze` now hold only `greedy-frontier-1`, `warm-start-1`, `fig-combinatorial-frontier-1`; the HTML references exactly these three); the freeze and `docs/10-combinatorial-selection.html` carry the it3 text (`window-ends`, `de-budget`, `sec-combinatorial-budget` present; knit prose = freeze prose, see above); `book/downloads/10-combinatorial-selection.R` is current (diff against `purl` clean) and `docs/downloads/` is identical to it.
Still open: 10 tracked macOS duplicates in this chapter's book/docs paths, against CLAUDE.md ("`git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` must stay empty"; 288 repo-wide): `book/_freeze/10-combinatorial-selection/execute-results/html 2.json`, `figure-html/{greedy-frontier-1 2.png, warm-start-1 2.png}`, `figure-typst/{fig-combinatorial-frontier-1 2.svg, warm-start-1 2.svg}`, `book/downloads/10-combinatorial-selection 2.R`, `docs/10-combinatorial-selection_files/figure-html/{fig-combinatorial-frontier-1 2.png, greedy-frontier-1 2.png, warm-start-1 2.png}`, `docs/downloads/10-combinatorial-selection 2.R`, plus 8 `it*-* 2.md` files under `.claude/review/10-combinatorial-selection/`. Uncommitted: both `downloads/10-combinatorial-selection.R` carry one added line ("It also calls 'knitr'") from `make_downloads.R`. Not a content failure. Any edit to fix 10-R25..R28 changes the qmd hash, so the next render re-executes ~7 min (the knit above) and re-renders the typst freeze too.

### 10-R30 [L] -- outside the chapter (for the coordinator, not editable by this audit) -- CLAUDE.md:109 repeats the withdrawn claim
"4.5e5 evaluations aren't enough to beat greedy on ~100 integer dimensions" without budget qualifier; chapter 10 (10:1010-1015) and `R/03_de_select.R:225` call it a historical figure with no run in the repository, and at 120,000 evaluations the warm DE passes the fine greedy in mean. Already listed as a dependant in it3; still true.

### 10-M19 -- still open (10:1262-1264)
Unchanged text: "at four times the chapter's budget and at the printed default the DE is above that plan in all 10 seeds". One of the 10 plans (seed with alpha 1.000057%) is over budget and compared with a feasible plan; the Result paragraph and the table say 9 of 9 within budget, this sentence does not. 10-R26 shows 3 of 40 over budget at 120,000, so the qualifier is not a one-off. Fold into the R26 rewrite.

### Checked, no finding
- Intro, Scale paragraph, instance panel, baselines (index 1.992 / 0.820 / 0.134; alpha 4.122% / 0.326% / -1.352%; Ne_par 13.0 / 31.0 / 37.3; max_line 23 / 4 / 5), `cap-feasibility` (1640 of 20000 = 8.2%; the 10:303-304 prose reads it from the chunk), `repair-bias`, grid summary (distinct 12 / 39, flat_from 0.0215 / 0.0142, 183,876x / 1,839x, largest alpha interval 1.53 / 0.59 pp), warm-start table (cold 1.2011 ... default + best 1.4820, 20/20, over budget 1/0/0/0/0), seeds table (one feasible seed at 0.1343, fitness 29.2242), the penalty arithmetic (0.1 pp excess = 1 index s.d.), `ocs_bound` formula, the DEoptim "10 x length" guidance (help page text read), the Haimes / de Beukelaer citations as written (paper content not re-read, see below).
- `sel_greedy`, `decode`, `make_fitness`, `max_use` handling in `sel_greedy` / `make_fitness` / `decode_lines` / `make_fitness_fast` (caption of `tbl-combinatorial-restrictions` matches `R/04_fast_metrics.R:413`): correct as described.
- Seeds: every DE chunk calls `set.seed()` immediately before the call; `set.seed(1)` before `sel_random`; no AlphaSimR/MaCS draw in this chapter.

## NOT VERIFIED
- Production half of `search_benchmark.csv` (N = 10,000; `regenerate.R search`, minutes plus 0.745 GiB): not rerun; 10-R27's mechanism at production scale is therefore a hypothesis. The book half reproduces to 1e-14.
- `de_constraints.csv`: external, no producer, unreproducible; only arithmetic on the stored values was checked. Its NP, n, penalty, limits and hardware are unrecorded.
- Typst / HTML render, `_freeze` regeneration, `docs/` state beyond the grep/hash comparison above: not rendered (instructed).
- Haimes et al. (1971) as the source of the epsilon-constraint name, De Beukelaer et al. (2018) Results claims: `quant-refcheck` territory (`r2/it1-refs.md` exists), not re-read here.
- Cold-vs-warm effect and the five-arm ablation beyond the 20 chapter seeds: reproduced by the knit (seeds 1-20), not rerun on fresh seeds; behaviour at budgets other than 30,000 evaluations not measured (the chapter says so).
- Cross-chapter dependants (11:306, 12:222, 11b:201, 07 copy of the restrictions table, 90:303, 10b pointers listed in THREAD.md l.891) not read in this audit.
- Scratch hygiene: two of my scripts wrote `.rds` files into `book/` by a `setwd`; moved to the scratchpad and removed from `book/`; `git status` shows no file of mine in the repository.
