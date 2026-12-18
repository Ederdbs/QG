# 07-choosing-metrics -- round 2, iteration 2, verdict (quant-head)

Text judged: `book/07-choosing-metrics.qmd` as it stands (1317 lines, md5 998d2444d1b505b83f58ab6617a395f4, the same file I knitted). Re-review: previous verdict (it1), writer's table (it1-response), refs/continuity/audit reports as cited there, THREAD, and the current text of 05 (1100-1150), 06 (1190-1260), 09 (651-700, 745-760), 10 (20-30, 58-72, 470-480, 758-770, 1085-1150), 10b (6-10, 330-380, 835-980), `R/12_search.R:262-300`, `R/04_fast_metrics.R:395-420`. Scratch under `.../scratchpad/h07v2/`. Installed `hybdiv` checked identical to the working tree (deparse of every object in the namespace, `cmp.R`: only `.__DEVTOOLS__` differs). No Quarto render, nothing in `book/` edited.

VERDICT: REJECTED

## PREVIOUS IDS

- 07-D1 -- CLOSED -- the GD/A-NE paragraph now separates a z = -2 threshold on GD (flags capped truncation on some of 20 draws) from the alpha budget (below 1 % on 40 of 40 draws, so a budget of 1 % or more flags none, 1 % exploratory) and cites 06's counts and Monte Carlo error. Read against `06:1190-1250`: 12 of 20 draws at z < -2 (06 it3 verdict, not recomputed here), alpha below 1 % on 40, A-NE beyond 2 on 20 of 20. 07 says nothing 06 withholds.
- 07-D2 -- CLOSED -- text now "bias grows as N falls; no single factor: about 2 in one resampling analysis at N = 20, realised about 14, 3, 2 times the restriction at N = 20, 100, 200, regional coancestry". Matches `09:651-681` (1.4 %, 0.3 %, 0.2 % against 0.1 %).
- 07-D3 -- CLOSED -- "fraction of a percent / tens of percent" and "reorders the priorities" gone (grep empty); the chapter now states that the index consequence of choosing between two diversity metrics is not measured. The computed half (truncation 1.99 at r = 1, 0.92 at nominal 0.5, correlated error) reproduces in my knit.
- 07-D4 -- CLOSED -- cost column now labelled as the metric alone, swap labelled "a local-search move that DE does not make", decoder excluded in caption and note; "so that every evaluation is the line route" removed. The note agrees with `10b:353-385` (N = 3,600: 40 / 83 / 77 / 3 us; N = 10,000: 132 / 169 / 159 / 4 us; "The line encoding is slower per evaluation").
- 07-D5 -- CLOSED for what it1 charged (pool balance "cannot bind", "at most three active", "slack in every configuration" removed; "carries all four restrictions" and "blocks concentration" removed; `pool_tol` dropped from the call; floor stated as a penalty, not a guarantee; "package's simulation scale" replaced). A new defect in the replacement text is charged under 07-D8. Package side stays with 10b-D6 (Owed, not counted).
- 07-D6 -- CLOSED -- "by construction" replaced by "largely ... not only", with |rho| = 0.967 and residual fraction 0.25 inline; consistent with `06:520-528`.
- 07-D7 -- CLOSED -- (a) the identity theta = 0.25 theta_A + 0.25 theta_B + 0.5 theta_between is asserted in-chunk (max deviation 1.0e-15) and the three components are set aside; item 4 of the recommendation no longer uses the residual as its reason; (b) the 0.35 cut is declared post hoc, the row-bootstrap count (5 to 9 of 10: 2, 35, 77, 122, 264; 4 to 6 of 7: 95, 134, 271) is reported and the count declared unstable; (c) conditioning on theta and N_e,par is computed (4 of 9 stay at or above 0.35) and stated. The bullets still give point fractions without intervals, but the claim they carry is the direction and the count is declared unstable; I accept it.
- 07-M1 -- CLOSED -- heading now "most metrics follow theta in rank and several keep variation at fixed theta".
- 07-M2 -- CLOSED -- band by strategy (293 random, 67 restricted line pool, 27 truncation, 12 greedy), random-only spans 40.7 to 55.8 and 11791 to 11851, rho(theta, N_e,par) in band -0.74, teaching scale 59 + 3 with factors 1.83 and 1.33. All reproduced in the knit.
- 07-M3 -- CLOSED -- `w` of the cached greedy rows read as a diversity weight (index 2.29 at w = 0, -0.14 at w = 1; theta 0.677 to 0.663; truncation 1.59).
- 07-M4 -- CLOSED -- rank of f computed (49 eigenvalues above 1e-6 against L = 50), the two kinds of error stated as line-level and hybrid-level extremes, and the coupling of error covariance and alpha through f declared.
- 07-M5 -- CLOSED -- scoped to the `simulate_data()` context.
- 07-M6 -- CLOSED -- "unrelated lines sit at a floor set by the panel's base frequencies".
- 07-M7 -- CLOSED -- A-NE timed from the cached file (417 us at N = 625, n = 50; 69,450 us at N = 10,000, n = 1,000; ratio 1336, reproduced), matrix-against-line bullet at fixed N (7.2/6.9, 6.9/10.0 at n = 50, not ordered; 78/7, 88/16, 85/46 at n = 200; 4313/52 at n = 1000). New inconsistency this created in 09: see Owed.
- 07-M8 -- CLOSED -- the caveat on lenses is scoped to 05 and agrees with `05:1121-1135` (covariance measurable, no drift excess on the full panel, excess when optimised on half of the markers).
- 07-M9 -- CLOSED -- omega / w, scale names (benchmark book / benchmark production / cost-benchmark, as in `10:120-130`), "later" marks, eq-catalogue-ne-par cited, 11 described correctly. All anchors resolve (checked by grep over `book/*.qmd`).
- 07-M10 -- CLOSED -- no line begins with a Pandoc list marker that breaks a sentence (grep; `(iii)` at 104 sits inside one Para, pandoc native check).
- 07-M11 -- CLOSED -- no first-person or revision-log language (grep empty); hand-typed values now computed or deleted; the "negative" claim is guarded by `stopifnot`.
- 07-M12 -- OWED, not counted (Finding 4 duplicated at `10:811-940`; owner decision).
- 07-R1..R15, 07-B1..B8, 07-C1..C14, 07-X1..X10, 07-P1..P10 -- CLOSED through the IDs they were mapped to in it1; R14 unchanged (cached identity table declared, no test of `alleles_retained_fast`, Owed); 07-E8 (Typst widths) Owed, not judged; 07-B2 (Nei 1973 at page level) remains under NOT VERIFIED, not decisive.

## DISQUALIFYING FAILURES

- **07-D8** [criteria 5, 3] `07:1304-1307` (live drop-in paragraph after `tbl-choosing-dropin-live`) -- "This agrees in direction with the run of @sec-defast-restrictions (later), which used a different scale and floor and found the same failure and the same greedy comparison". The run it points to (`10b:6-10`, `10b:850-935`) uses `ctx <- fast_ctx(simulate_data(book_cfg))`, `n_sel <- 60`: the same teaching scale as 07's chunk (N = 625, L = 50, n = 60); its floors are 20, 25 and 30, so the floor of 30 is the same one; what differs is the budget (1 % against 0.5 %), the cap (ceiling(4 x 60 / 50) = 5 against 6), `NP` (100 against 500) and the seed. 07 therefore presents as a second scale an independent run at the same scale with other penalty-relevant settings. This is the only support offered, beyond the chunk itself, for how far the failure generalises, and it is misdescribed (criterion 5, a cross-chapter fact stated falsely; criterion 3, a robustness claim resting on a scale that was not tested). The chunk's own result stands (see WHAT WAS VERIFIED) and the text already says "one scale and two seeds"; the defect is the false description of the neighbouring run, which also leaves unsaid that the two seeds of 07 return the same N_e,par, 21.95, in every run I made (below), so the "two seeds" are not two independent looks.

## NON-DISQUALIFYING OBSERVATIONS (counted: 2; with the owed M12 not counted, below the accumulation threshold)

- **07-M13** `07:45` (caption of @tbl-choosing-recommendation) -- "Metrics not listed are redundant with theta in the cached analysis of Finding 3, too expensive for an inner loop, or both". The number of lines used (residual fraction 0.50, `07:527-528`) is neither redundant by the chapter's own cut nor expensive (a count over L), and is neither recommended nor excluded with a reason anywhere in the chapter. The universal in the caption is false for it. The body is honest (the residual is "necessary, not sufficient"), so non-blocking.
- **07-M14** `07:32-37` against `07:1111-1138` -- the introduction counts "two computed on the returned plan" plus status number plus A-NE plus a monitoring item; the section headed "At validation, on the returned plan only" lists four items (3 to 6), including the status number and the monitoring item that the same section says lies "outside the analysis above". The count fixed under M8 is now stated with two different groupings in one chapter.
- Noted, not counted: `07:1267` "the floor of 50 cannot be met with L = 50 lines under a cap of 6 uses" is true but the cap plays no part: with 2n = 120 slots over 50 lines the smallest sum of squared uses (30 lines used twice, 20 three times) gives N_e,par = 14,400 / 300 = 48 < 50 for any plan, capped or not (by hand).

## OWED TO OTHER CHAPTERS (not counted against 07)

- `09:749-752` says the line route "is slower per call at N = 2,500, n = 50"; 07 now (M7) reads the cached 6.9 against 10.0 us at n = 50 as "not an ordering". 09 or 07's reading must be reconciled by the 09 owner.
- `11:90-93` "three at validation, marker alleles retained, the within/between-pool decomposition and N_s" no longer matches 07's grouping (see 07-M14).
- `10:475-476` (benchmark-grid greedy said to be reported in 07), `90`/`92` stale wording, 10b-D6 package side, 07-E8 Typst widths, `alleles_retained_fast()` test, tracked "... 2" duplicates and stale `_freeze`/`docs` until the render batch: Owed as before.

## WHAT WAS VERIFIED

- Scratch knit of a copy of the current qmd (`h07v2/k/ch.Rmd`, md5 identical to the book file, installed `hybdiv` identical to the tree, `knitr::knit`, 22 s, no Quarto): exit 0, every `stopifnot()` passes, including `redundancy-robustness`, `f5-rank` and `tbl-choosing-dropin-live`.
- Finding 3 live numbers from the knit: PC1 87.6 % / PC2 6.6 % (85.4 / 7.5 without the four copies); residual fractions 0.653, 0.556, 0.523, 0.521, 0.503, 0.391, 0.373, 0.364, 0.352, 0.250; theta decomposition deviation 1.0e-15; bootstrap (500, seed 1) counts 5-9 (2, 35, 77, 122, 264) and 4-6 (95, 134, 271); conditional fractions on theta and N_e,par, 4 of 9 at or above 0.35 (0.41, 0.36, 0.52, 0.39); band 399 = 293 / 67 / 27 / 12, N_e,par 30.1 to 55.8 (random only 40.7 to 55.8), alleles 11680 to 11851 (random 11791 to 11851), rho in band -0.74; teaching-scale band 62 = 59 + 3, factors 1.83 and 1.33. Same as the writer's and it1's.
- Finding 2 live numbers: 106 us line route, 5 us swap, 7 us N_e,par, 892 us bitset, 482x, 5.7x, 8.4x, 178x; matrix against line pairs as quoted; A-NE 417 and 69,450 us against 52 us (1336).
- Finding 4 chunk values: 0.351 against 1.988, N_e,par 75.8 to 77.2 (hybrid) and 50 to 50.25 (line), loss 0.42 to 0.5 % (largest 0.497 %), pool imbalance 0 in 9 rows; benchmark capped and uncapped differences as in the text.
- Finding 5: truncation alpha 4.12, 4.16, 3.96, 3.79 % (correlated) and 4.12, 3.38, 1.83, 0.75 % (independent); paired contrast 0.33 pp, 2.9 s.e., 16 of 20; greedy independent -0.66 % at r = 0.5; 60-seed contrast alpha 3.67 against 1.22 %, 60 of 60 positive.
- Drop-in claim, independently (`h07v2/d2.R`, `dropin.R`, `d3.R`): same chunk settings (teaching scale, n = 60, `alpha_max = 0.005`, `ne_par_min = 30`, `max_use = 6`, `NP = 500`, `itermax = 300`, `gd` as in the chapter) seeds 1 and 2: N_e,par 21.951 and 21.951, loss 0.4867 % and 0.4996 % (both inside the 0.5 % budget), cap 6. With my own `gd_ref` (500 random subsets, seed 11) and DE seeds 3 to 8: N_e,par 21.95122 in all six, loss 0.486 to 0.498 %. With three other founder draws (data seeds 2, 3, 4): N_e,par 21.95 each, loss 0.484, 0.489, 0.497 %. The warm start alone (8 decoded seeds) sits at N_e,par 21.4 to 21.9. Capped greedy over the same 20 weights: 5 of 20 plans meet budget and floor in every draw I ran; best index 0.779 (chapter draw), 0.738, 0.695, 0.741 (other draws), against 1.14 for the DE plans. The failure to meet a floor of 30 and the existence of a plan that does are confirmed.
- Penalty arithmetic from `R/04_fast_metrics.R:410-420`: floor violation (30 - 21.95) / 30 = 0.268, times penalty 5, gives a penalised value of about -0.2 for the DE plan against 0.779 for the best greedy plan; the DE returned a plan worse on its own objective (as `10b:950-960` says). 07 does not state this.
- The non-run drop-in chunk executes as written on `simulate_pools(60, 60, m = 2000, seed = 4)`, n_sel = 50, floor 50, seed 1: N_e,par 40.98, loss -0.17 %, max use 6, alleles 3941 (the final `c(...)` lines run).
- Cross-chapter text read against 06 (1190-1260), 09 (651-681), 10 (58-72, 1085-1150), 10b (6-10, 330-385, 835-980), 05 (1100-1150); anchors and forward "later" marks checked against `_quarto.yml` order.

## NOT VERIFIED

- Rendered HTML/Typst, Typst widths of the 6-column `tbl-choosing-dropin-live` and of the recommendation table (07-E8), `_freeze`, `docs/`.
- 06's counts (12 of 20, 40 of 40) taken from 06's text and its it3 verdict, not re-knit here.
- Gomez-Romano 2016 itself not re-read; 07's wording was checked against 09 and the it1 refs full-text report.
- Nei (1973) at page level (07-B2); not decisive for 07, which does not attribute the 2n/(2n-1) factor to it.
- The cached external files have no producer (cost, redundancy, DE, identity); `search_benchmark.csv` not regenerated.
- Whole-suite `devtools::test()`, `R CMD check`.

REJECTED: 07-D8 (disqualifying, to fix); 07-M13, 07-M14 to be fixed with it; 07-M12 and the items under OWED stay with their owners.
