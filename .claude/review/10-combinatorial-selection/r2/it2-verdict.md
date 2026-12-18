# Chapter 10 (book/10-combinatorial-selection.qmd, 2069 lines) -- ROUND 2, iteration 2, verdict

VERDICT: REJECTED

Working tree, uncommitted: `book/10-combinatorial-selection.qmd`, `R/03_de_select.R` (comment and roxygen, both edits landed; `man/sel_de.Rd` is regenerated and carries the new paragraph), `book/references.bib`. Nothing rendered; `_freeze` and `docs/` are stale by design. Locators are working-tree lines. I recomputed the new numbers myself (scratch `v10b/`, book ctx, simulation seed 1, `set.seed(1)` before `null_distribution(B = 400, B_full = 60)`, gd_ref 0.3258386, as frozen). New highest IDs: 10-D25, 10-M33 (old highest D24, M28).

## PREVIOUS IDS

- 10-D19 -- CLOSED -- 10:517-568: names the grid; 8- and 120-value round grids give 1 distinct plan, truncation at every value, 0 feasible (my run: `d19b.R`, r8 distinct 1 / trunc 8 / feasible 0; r120 1 / 120 / 0; `sel_de()` seed grid 2 / 7 / feasible 1, best 0.1343; benchmark 1.3782; fine 1.4227). The 1.24 and 1.29 index s.d. differences are computed in a chunk (1.3782 - 0.1343, 1.4227 - 0.1343), scoped to grid, budget and dataset; no ratio; the deparse `stopifnot` ties the printed seed grid to the code (TRUE in my run).
- 10-D20 -- CLOSED -- 10:1529-1561. Read against the Core Hunter 3 PDF (pdftotext): the GA is "a population of initially randomly generated solutions", crossover plus random descent as the mutation operator (Algorithm 3; "We used the random descent heuristic as a mutation operator"), PT = replicas; the ranking and "E-NE only" are as stated; the "single-solution" claim is gone and the inference now says the DE is, like the GA, a population method.
- 10-D21 -- CLOSED for this chapter -- chunk `ne-par-floor` (10:1904-1926) reruns the 10b check on this ctx. My run (`nepar.R`): uncapped floor 30 met by 4 plans, best 0.4987; cap 4 floor 30 by 20 of 20, best 0.8207; floor 35 by 3 and 6; truncation N_e,par 13.02. The claim "a greedy cannot test a floor" is removed and the closing sentence matches 10b's scoped finding. A new defect in how the numbers are read is D25 below. 07:1049-1077 stays owed to 07.
- 10-D22 -- CLOSED -- 10:102-113. The panel is declared the causal set (A5), the 03:190-196 consequence is stated, the lead-in no longer says "those of", the item numbers are kept (10b:1832 cites ch10 item 3 = one-lens, 09 item 5 = one-lens: both correct). Compared with 09:38-62: items 1, 2 (no dominance = 5 here), 4 (causal = inside 1), 5 (one lens = 3 here) all agree in content.
- 10-D23 -- CLOSED -- 10:126-134. Additive index, dominance absent (A7), $GD_{BS}$ "monitored, not a target" as in 09:57-60, and the heterosis reading needs flat dominance plus inbred parents (02:1509-1512, 05b). Consistent with 09 and 02.
- 10-D24 -- CLOSED -- see "Verification of D24" below: every comparator statement is now scoped to the sweep size and budget it was measured on, and I reproduced the new section's numbers.
- 10-M5 -- OPEN -- process only: 18 tracked " N" duplicates of this chapter (and 288 repo-wide) still in `git ls-files`, plus the " 2" files in `.claude/review/10-combinatorial-selection/`; close-step task, listed under "Owed".
- 10-M19 -- CLOSED -- chunk `de-budget-fresh`; my run, seeds 101-130, 120,000 evaluations: mean 1.442319, s.d. 0.011347, 28 above the 60-value plan, 2 over budget (max excess 0.000356 pp), 26 above and within. "All 10" is now "10 of 10 in seeds 1-10 (28 of 30 on fresh seeds)" everywhere I read (intro, interpretation, summary).
- 10-M20 -- CLOSED -- chunk `capped-seeds`. `cap.R`: file rows `de_hybrid_cap` 1.109723 / alpha 0.0097568, `de_lines_cap` 1.105585 / 0.0088102; with `null_distribution(B = 500, B_full = 50)` (independent of the RNG state, the same gd_b for five different preceding seeds) the seed plans and `sel_de()` give 1.109723 / 0.97568% exactly; `cap2.R`: 4 distinct sets, 3 distinct (index, alpha), DE plan equals a seed plan as a set in 3 of 3. "Not examined" is replaced by the measured mechanism, production half stated as a hypothesis.
- 10-M21 -- CLOSED -- 10:935-958, 10:1095-1099: alpha and N_e,par slack, the cap "reached (not exceeded) in 2 of 3 seeds", inference restricted to the two slack restrictions.
- 10-M22 -- CLOSED -- 10:1480-1527: "stalling flag", `bound_certified` identified with it, the N = 625 bound is the one of `sec-relaxation` with the Frank-Wolfe gap at lambda* only (chunk `ocs-certificate` exists at 09:426), and the "optimiser's gap" reading is attributed to the 3-seed annealing gap.
- 10-M23 -- CLOSED -- pointers at 10:1332-1334, strategy row 6, step 5. Numbers from the file (my read): book anneal 1.5276 / hill 1.5274 / `de_hybrid` 1.3598; production 1.8137 / 1.8162 / 1.4460. (A wording defect in 10:1332-1334 is M32.)
- 10-M24 -- CLOSED (10 side) -- 10:457-463, 10:460-463. The rename owed to 05 stays with 05.
- 10-M25 -- CLOSED -- 10:1140-1148: one run, no "correctly scaled", no "usually".
- 10-M26 -- CLOSED -- 10:1347-1354: itermax only (250 to 1,000) versus NP and itermax (120 to 300, 1,000 to 2,000), warm share 6.7% to 2.7%, "evaluation budget" defined as the pair.
- 10-M27 -- CLOSED -- `@storn1997` at 10:48 (DOI checked at Crossref in iteration 1).
- 10-M28 -- CLOSED -- `s_j` removed (10:388-390).
- B10 (bib) -- CLOSED -- `carvalheiro2010` DOI is `10.1590/S1516-35982010000700005` (the Crossref record of "Optimum contribution selection using differential evolution", Carvalheiro, Queiroz, Kinghorn, verified in iteration 1).
- R30 / CLAUDE.md:109 -- still OWED to the user (CLAUDE.md:109 repeats "4.5e5 evaluations aren't enough to beat greedy on ~100 integer dimensions"); the chapter and `R/03_de_select.R` call it a historical figure.

## DISQUALIFYING FAILURES

### 10-D25 [4, 5] 10:1956-1965 (interpretation of chunk `ne-par-floor`), strategy row 5 (10:1982-1985) -- the cost of the floor is read from numbers that measure the cost of the cap

Sentence: "A floor is a filter ... what it costs is index (best index under a floor of 30: 0.499 uncapped and 0.821 capped, against 1.378 with no floor)."

The reference "1.378 with no floor" is the best feasible plan of the uncapped benchmark-grid sweep (`i_best(gb)`). The capped number 0.821 is compared with that uncapped no-floor value, so the 0.557 index units between them are the cost of the cap of 4, not of the floor. My run (`nepar.R`, same chunk logic, cap 4, benchmark grid, 1% budget): 20 of 20 capped plans meet the budget, and 20 of 20 meet floors of 25 and of 30; the best feasible capped plan without any floor is 0.8207, identical to the best under the floor of 30. Under the cap, a floor of 30 is slack in this chunk (costs 0.000 index units) and only the floor of 35 binds (6 of 20 plans, best 0.654, against 0.821). The chunk does not compute the capped no-floor value, the text does not say that the capped floors 25 and 30 are slack, and the sentence "what it costs is index" over both columns therefore reads a measurement of one restriction as a measurement of another. Only the uncapped pair (1.378 to 0.499) isolates the floor. The strategy row prints "the best at index 0.821" for the floor of 30 under the cap with no indication that the floor did not bind there. The qualitative conclusion (a floor is a filter, not a reason to leave the sweep) is not in question; the quantified cost is. Owner: quant-writer.

## NON-DISQUALIFYING OBSERVATIONS

- 10-M5 (open, process) -- see above.
- 10-M29 10:2037-2039 (summary) and 10:59-62 (intro) -- "At the chapter's evaluation budgets (18,000 to 30,000), a 60-value greedy sweep reaches a higher index than `sel_de()` at each of five diversity budgets." The five-budget comparison was run at 18,000 evaluations only; 30,000 exists only at the 1% budget (the text says so elsewhere, 10:1664-1666, 10:2053-2054). The range in the sentence suggests a five-budget comparison at 30,000. The intro's version is tied to the frontier section and is closer to correct.
- 10-M30 10:1749-1756 (last lines of chunk `grid-density`) -- the guards could halt a render for reasons that are not the finding. Timing: 500-value sweep 0.158 s against the smallest DE mean 0.868 s (5.5x), 5,000-value sweep 1.55 s against 12.8 s (8.3x) in my run; both sides scale together, so a different machine is unlikely to trip them, a loaded one could. More fragile: `de_vs[["minus 500-value"]] <= 0` passes by 1e-5 (DE mean at 600,000 1.481355 against the 500-value plan 1.481365; the text itself calls it a tie and prints 5 of 10 seeds above), so a different R, DEoptim or BLAS build that moves one seed's plan by 1e-4 flips the assertion. The prose is computed inline and does not need this guard.
- 10-M31 10:1828-1831 -- "a sweep reaches any requested budget to the spacing of its grid" is measured only at the 1% budget in the chapter (99.93% of it). The chapter's own 10:670-677 says finer grids shrink the alpha intervals without removing them. My run (5,000 values): unused budget at the five budgets 0.007 / 0.0004 / 0.013 / 0.0007 / 0.057 pp, largest empty alpha interval 0.168 pp, so the numbers are favourable, but "any" and "the spacing of its grid" are not what the chapter measured.
- 10-M32 10:1332-1334 -- "A method that beats both on index, at a fraction of the wall-clock, is the local search": "both" (the two greedy grids, or greedy and DE) and the comparator of "a fraction of the wall-clock" are not stated. Against the file the local search takes 0.23 s (book) against 0.85 s for `sel_de()` but a 60-value sweep costs 0.02 s; the local search was not compared with a dense sweep (the chapter says so at 10:2053-2055) and the file's null (B = 500) differs from this chapter's.
- 10-M33 10:102-106 -- the lead-in lists which items moved (one-lens, no-dominance, causal panel) but not that "the index is the truth" is 2 here and 3 there, nor that item 4 (alpha against a random subset of the same size) is not in 09's list. Low.

Six non-disqualifying items are open (M5, M29-M33); the count is above the threshold of three on its own, in addition to D25.

## Verification of D24 (the question put to me: is every statement now scoped to the grid and budget it was measured on, and no stronger than the data?)

Recomputed (`main.R`): best feasible plan of the sweep at the 1% budget, 60 / 500 / 5,000 values: 1.42265 / 1.481365 / 1.517717, alpha 0.6855 / 0.8881 / 0.9993%, sweep time 0.024 / 0.158 / 1.549 s (the writer's 0.02 / 0.15 / 1.49 s). DE means at 30,000 / 120,000 / 600,000 evaluations, seeds 1-10: 1.334316 (s.d. 0.01689, 0.87 s, 0 over budget) / 1.438352 (0.008848, 2.90 s, 1 over) / 1.481355 (0.002754, 12.83 s, 0 over); mean alpha 0.9746 / 0.9814 / 0.9893%; seeds above the 60-value plan 0 / 10 / 10, above the 500-value plan 0 / 0 / 5, above the 5,000-value plan 0 / 0 / 0. The DE at 600,000 is below the 5,000-value plan by 0.0363, 13.2 of its own seed s.d. Five budgets at 18,000 evaluations (seeds 45-54, 48 of 50 within budget): DE mean 0.9595 / 1.0534 / 1.1443 / 1.3216 / 1.5755 against 60-value 1.1765 / 1.1765 / 1.2856 / 1.4226 / 1.6841, 500-value 1.1765 / 1.2705 / 1.3181 / 1.4814 / 1.7102, 5,000-value 1.1971 / 1.2786 / 1.3494 / 1.5177 / 1.7252; zero seeds above the 5,000-value plan at any budget, DE mean below the 500-value plan at all five. All of these agree with the chapter's inline values.

Each sentence of the intro, interpretation of the budget section, frontier paragraph, `sec-combinatorial-grid`, strategy row 6, steps 4-5 and summary is scoped to the 60-value comparator or to the dense sweep, to the 1% budget (or 18,000 evaluations for the five budgets), and to one dataset; the section lists its limits (no DE above 600,000, no dense-seeded DE, 1% only for the larger budgets, range read off the dataset, one dataset, the dense sweep is a heuristic 2.3% below the bound). The "budget as interface" thesis is demoted to "a convenience whose worth in index these measurements do not show", which is what the data allow (dense sweep spends 99.93% of the budget; DE mean alpha 0.975-0.989%). The one remaining slip in scope is M29. The result is a result against the earlier thesis and it stands in the text.

## Cross-chapter and code

- `R/03_de_select.R`: comment above `if (is.null(seeds))` and the roxygen paragraph are both scoped to the 60-value sweep, quote 500-value 1.4814 ("within 0.0001" of the DE at 600,000, 5 of 10 above) and 5,000-value 1.5177; the figures match my run; ASCII (no non-ASCII bytes); `man/sel_de.Rd` carries the same text. Closed.
- 10b: 10b:109-112 and 10b:717-723 say the DE is above "the best fine greedy plan" at the larger budgets (scoped to the 60-value plan, no contradiction, but silent on the dense sweep); the 10b table row (10b:1877-1878) "`sel_de()` needs a larger evaluation budget to pass the greedy plan" sits beside "the 60-value greedy grid" in the same sentence, so it is true as written but is the sentence the dense-sweep result most qualifies. 10b:954-987 (N_e,par floor) and ch10 now agree. Owed to 10b.
- 07:1049-1077 (drop-in `ne_par_min` recommendation), 07:1245-1248 (cold start "below plain greedy"), 11b:509-520 (cites 10 without `sec-combinatorial-budget`/`sec-combinatorial-grid`), 12:565-570, 90:126, 90:303, 90:742-744, 04d:1016, 05:1155-1181 (`w_cross` rename): not edited, still owed; I read 07:1049-1062, 10b, 11b:500-525 and 12:565-587 only.

## WHAT WAS VERIFIED

- Greedy sweeps 60 / 500 / 5,000, five budgets, timing: `main.R`, output above.
- DE budget table (3 configurations x 10 seeds), fresh seeds 101-130, frontier (5 budgets x seeds 45-54): `main.R`, output above.
- Round and seed grids: `d19b.R`.
- Capped DE rows reproduce the file (index and alpha) and the seed-plan mechanism: `cap.R`, `cap2.R`.
- N_e,par floor chunk: `nepar.R`.
- Grid of alpha reached by a 5,000-value sweep: `gaps.R`.
- Local-search and DE means in `search_benchmark.csv`, secs by method and scale: Rscript on the file.
- Core Hunter 3 wording (GA population-based, Algorithm 3, mutation = random descent, E-NE only, Holm): pdftotext of `reference/papers/Core Hunter 3 flexible core subset selection.pdf`.
- Labels cited by the new text exist (`sec-keystone`, `sec-heterosis-flat`, `tbl-keystone`, `sec-defast-restrictions`, `sec-localsearch`, `sec-advanced-lsvsde`, `sec-sim-traits`, `sec-era-programme`, `sec-genomic-era`, `sec-response-genic`); `ocs-certificate` chunk exists at 09:426.
- The assumption lists of 09 (38-62), 05 A5 (05:128-132) and 03:190-196 against ch10 items 1-5; 10b:1832 cites ch10 item 3 (one-lens) and 09 item 5 (one-lens).
- The writer's whole-chapter knit (7.7 min, twice, every `stopifnot` passes) is relied on, not rerun.

## NOT VERIFIED

- Rendered HTML/Typst state, `_freeze`, `make_downloads.R` output: not rendered; the qmd hash changed, so the next render re-executes the chapter (about 8 minutes) and its Typst freeze.
- Production half of `search_benchmark.csv` and the production-scale mechanism of the capped DE rows (hypothesis, labelled so); `de_constraints.csv` (external, no producer).
- Haimes et al. (1971) as the source of the name "epsilon-constraint method" (B8): non-decisive, no number depends on it.
- The DE against a dense sweep at diversity budgets other than 1% above 18,000 evaluations, and a DE seeded with the dense sweep's best plan: not run by me, and the chapter does not claim them.
- Cross-chapter dependants other than the lines named above.

## Do the external referees need to rerun?

Not as a gate. The substantive rewrite (the DE-versus-greedy thesis, the new section) answers the nature reviewer's X2 and the panel's P7 with a measurement that I reproduced to the printed digits; the new claims are narrower than the data. If the author wants an outside check, one pass of the nature reviewer limited to the intro and `sec-combinatorial-grid`, after D25 is fixed, is the useful one; the panel and refcheck need not rerun (new citation `storn1997` was checked at Crossref in iteration 1, the Core Hunter 3 wording is checked above, B8 unchanged). `quant-continuity` should rerun at the close step, once the owed edits to 07, 10b, 11b, 12, 90 and 05 are made, because those chapters now sit against a rewritten thesis.

## IDs STILL TO FIX (owner agent)

quant-writer (prose and chunks of `book/10-combinatorial-selection.qmd`):
- 10-D25 -- 10:1956-1965 and strategy row 5 (10:1982-1985): the cost attributed to the floor has to be one the chunk measures for the floor alone (the capped reference without a floor is not computed; the capped floors 25 and 30 are slack in the same chunk).
- 10-M29 -- 10:2037-2039 (and 10:59-62): scope of "each of five diversity budgets" to the evaluation budget at which it was run.
- 10-M30 -- 10:1749-1756: the guards that can halt a render (timing; the 1e-5 margin of `<= 0` at 600,000).
- 10-M31 -- 10:1828-1831: "any requested budget".
- 10-M32 -- 10:1332-1334: comparator of "beats both ... at a fraction of the wall-clock".
- 10-M33 -- 10:102-106: lead-in list of moved items.

quant-Rwrite: none. (The `sel_de()` comment and roxygen are closed; `man/` is regenerated.)

Owed, not content failures of this chapter:
- Close step (orchestrator): 10-M5 and R29/C37, `git rm` of the tracked " N" duplicates of this chapter and the `it*-* 2.md` review files, then `book/scripts/make_downloads.R`, a full `inst/scripts/render_book.R`, and the untracked-duplicate sweep last.
- User: CLAUDE.md:109 (R30).
- Other chapters: 05 (`w_cross` rename, 05:1155-1181, then the clause at 10:459), 07 (Finding 4 pointer and drop-in `ne_par_min` recommendation 07:1049-1077, 07:1245-1248), 10b (table row at 10b:1877-1878 and 10b:109-112, 717-723 to name the dense sweep), 11b (11b:509-520), 12 (12:565-570), 90 (90:126, 303, 742-744), 04d (04d:1016), 11 (11:306, not read).

VERDICT: REJECTED
