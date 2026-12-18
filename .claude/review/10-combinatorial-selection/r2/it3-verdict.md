# Chapter 10 (book/10-combinatorial-selection.qmd, 2117 lines) -- ROUND 2, iteration 3, verdict

VERDICT: APPROVED

Working tree, uncommitted, nothing rendered. Locators are working-tree lines. I re-ran the new chunk in a scratch session (`v10c/floor.R`: book ctx, `set.seed(1)` before `null_distribution(B = 400, B_full = 60)`, gd_ref 0.3258386 as frozen) and knitted the whole chapter in scratch (`k10c/`, `knitr::knit`, root.dir = book/, about 9 min, "KNIT DONE", no error, so every `stopifnot` of the chapter passed on this machine). New IDs: 10-M34, 10-M35 (old highest M33). Both non-disqualifying.

## PREVIOUS IDS

- 10-D25 -- CLOSED -- chunk `ne-par-floor` (10:1927-1946) now carries floor 0 (no floor) for both arms, and the cost of a floor is read only from pairs of rows that differ by the floor. My run (`floor.R`), 20-value benchmark grid, 1% budget: uncapped, floor 0 / 25 / 30 / 35 -> 6 / 5 / 4 / 3 plans, best index 1.3782 / 0.8672 / 0.4987 / 0.3045; cap 4 (`ceiling(2*60/50)+1`), 20 / 20 / 20 / 6 plans, best 0.8207 / 0.8207 / 0.8207 / 0.6536. The minimum N_e,par among the 20 capped plans is 30.51, so floors 25 and 30 are slack there, as the text says. Truncation N_e,par 13.02. Uncapped no-floor 1.3782 equals `i_best(gb)` (asserted in `ne-par-floor-numbers`; my `gb` best feasible 1.378197, 6 feasible). The rendered text (knit output) reads: 1.378 to 0.499 uncapped; "Under the cap the floors of 25 and of 30 cost nothing in this chunk ... only the floor of 35 binds, at 0.654"; "The difference between 1.378 and 0.821 is the cost of the cap, not of a floor". The cap-versus-floor attribution is now an arm difference (same grid, same budget, floor 0, cap vs no cap), so the causal reading is licensed. Strategy row 5 states "the same as with no floor: the floor is slack under that cap, and a floor of 35 binds at 0.654". Scope (20-value grid, floors and cap chosen by the author, one dataset, not optima for the floor) is stated. See M35 for what the row and the summary leave to the section.
- 10-M29 -- CLOSED -- intro 59-66 and summary 2083-2089: "each of the five diversity budgets" is tied to 18,000 evaluations, "the only evaluation budget at which all five diversity budgets were run"; 30,000 is stated for the 1% budget alone. My run (`grid.R` with the it2 DE runs `bud.rds`, `main.out`): DE mean below the 60-value plan at all five budgets at 18,000 (0.9595 / 1.0534 / 1.1443 / 1.3216 / 1.5755 against 1.1765 / 1.1765 / 1.2856 / 1.4226 / 1.6841), and 0 of 10 seeds above it at 30,000 for the 1% budget.
- 10-M30 -- CLOSED for the guards it named, with a residual class recorded as M34. In `grid-density` (10:1757-1775) the timing asserts, the `abs(...) < 0.01` and `de_vs[["minus 500-value"]] <= 0` at 600,000 evaluations are gone (grep of `stopifnot`, `proc.time`, `Sys.time` over the whole chapter: no assertion compares a time; the times are printed only). The 500-value sign at 600,000 is a computed word (`dir500`), printed with `abs()`. Remaining asserts in that chunk have large margins in my numbers: 500-value at 120,000 evaluations -0.0430 (5,000-value -0.0790, 60-value +0.0157 which is 5.6 standard errors of the 10-seed mean), five-budget DE mean below the 5,000-value plan by at least 0.12.
- 10-M31 -- CLOSED -- 10:1846-1853: "any requested budget to the spacing of its grid" is gone. Rendered: the 5,000-value sweep "spent 0.999%" (alpha against the 1% budget), left "0 to 0.057 percentage points unspent" at the five budgets, 0.315 and 0.112 for the 60- and 500-value sweeps at 1%; finer grids shrink the empty intervals without removing them; budgets other than 1% measured only at 5,000 values; scoped "on this dataset and for these budgets". My run: unused 0.00664 / 0.00040 / 0.01315 / 0.00067 / 0.05731 pp at 0 / 0.25 / 0.5 / 1 / 2%; 60- and 500-value unused 0.3145 and 0.1119 pp. All agree. (The "0" is 0.0004 rounded to three decimals; see M35.)
- 10-M32 -- CLOSED -- 10:1334-1347: comparator named (`search_benchmark.csv`, book scale, 3 seeds, its own null of 500 draws), annealing 1.528 / hill 1.527 against `sel_de()` 1.360 and the 20-value sweep 1.378, in 0.23 s against 0.85 s and 0.008 s. My read of the CSV (book scale, 3 seeds each): anneal 1.527616 / 0.232 s, hill 1.527388 / 0.2247 s, de_hybrid 1.359761 / 0.846 s, greedy 1.378197 / 0.008 s (equal to the chapter's `i_best(gb)`). The text states that no comparison with the 500- or 5,000-value sweeps was made and limits the wall-clock claim to "faster than the DE", which the file supports.
- 10-M33 -- CLOSED -- 10:102-110 against 09:38-62: "the index is the truth" 2 here / 3 there, one-lens 3 here / 5 there, no-dominance 5 here / 2 there, causal panel (item 4 there) inside item 1 here, item 4 here (alpha against a random subset of the same size) absent from 09's list and pointed to `@sec-baseline`. All five statements are right.
- 10-M5 -- OPEN -- process only (tracked " N" duplicates of this chapter and in `.claude/review/10-combinatorial-selection/`); close-step task, not a chapter defect, not counted below.
- Closed in iteration 2 and untouched here: D19-D24, M19-M28, B10. R30 (CLAUDE.md:109) still owed to the user.

## The two questions put to me

**Is the intro phrase that DE at 600,000 evaluations is "not distinguishable" from the 500-value plan supported by a printed number, and not stronger than it?** Yes. The section prints the difference (0.0000098 index sd units, computed word "below"), the DE seed s.d. at that budget (0.0028) and "5 of the 10 seeds above that plan". My run (`grid.R`): DE mean 1.481355 against the 500-value plan 1.481365, difference -9.77e-6, 5 of 10 seeds above, seed s.d. 0.002754, so the difference is 0.35% of one seed s.d. and the t of the mean difference is -0.011 (10 seeds). "Not distinguishable" is the right strength for a tie within Monte Carlo error; the text does not claim equality, and the intro's parenthesis ("a small fraction of the seed standard deviation") matches the number. The same clause says the DE is below the 500-value plan at the two smaller budgets: -0.1470 and -0.0430, 0 of 10 seeds above in both. Correct.

**Can anything left halt a render on another machine or platform?** The named guards cannot (no timing assertion anywhere in the chapter, no 1e-5 sign assertion). I cannot confirm "nothing": see M34. Under `freeze: auto` a clean clone does not re-execute the chapter, so the exposure is on a re-execution only.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- 10-M5 -- process, see above; not counted.
- 10-M34 10:1399 (`stopifnot(bud_tab[["above fine greedy"]] == c(0, 10, 10))`), 10:1052-1053 (capped DE rows reproduced to `tolerance = 1e-8` against `search_benchmark.csv`), 10:1381 -- same class as the old M30. These assertions tie the render to the exact seed outcomes of seeds 1 to 10 (and to a CSV written by another run), not to a finding: the prose that follows is computed inline from `bud_tab` and would be right with 9 of 10. In my numbers (`bud.rds`) the margin of the 120,000-evaluation count is thin: the smallest of the 10 seed indices is 1.43005 against the 60-value plan 1.42265 (0.0074, 0.84 of the seed s.d.), and the text itself says the count is a property of seeds 1 to 10 (28 of 30 on fresh seeds). A different BLAS, DEoptim or compiler that moves one seed's plan would halt the render with no change in the finding. Low; on this machine all of them pass (knit).
- 10-M35 10:2042 (strategy row 6), 10:1849 and 10:2040-2046 (Interpretation of `sec-combinatorial-grid`), strategy row 5 and the summary -- three small points. (a) Row 6 hard-codes "not above the 500-value sweep ... at all three", a sign that the section deliberately prints through `dir500` because it is a 1e-5 tie; true on my numbers (-9.8e-6), not computed in the row. (b) "a 5,000-value sweep spent 0.999% of the 1% budget" reads literally as 0.999% of the budget; the Result paragraph says it correctly ("0.999% of alpha against the budget of 1%"). (c) Row 5 and the summary report the capped case alone (floor slack, 0.821); the uncapped cost (1.378 to 0.499, floor 25 at 0.867) is in the section's Interpretation only, and 10b:935-960 shows the same floor of 30 binding at cap 5 (5 of 20 plans, best 0.673, against 1.112 without the floor; I reproduced both: cap 5, 20 feasible, minimum N_e,par 24.83, 5 plans at floor 30, best 0.6731). The row says "slack under that cap", so it is not wrong, but a reader of row 5 alone does not see the dependence on the cap.

Two chapter-level non-disqualifying items are open (M34, M35); the threshold of three is not reached, M5 being a process item.

## Cross-chapter

- 10b:918-960 (floor of 30, cap 5 = `ceiling(4*60/50)`, "the benchmark's cap, not the default"): no contradiction with 10:1927-2012 (cap 4 here); my run reproduces both (cap 4: 20 of 20 plans meet floor 30, best 0.8207; cap 5: 5 of 20, best 0.6731, the figures printed in the 10b freeze). 10b's closing recommendation (a capped sweep filtered on N_e,par met the floor) and ch10's agree. The different caps are named on both sides.
- 07:1049-1077 (drop-in `ne_par_min`), 07:1245-1248 (cold start), 10b table row (10b:1877-1878) and 10b:109-112, 717-723, 11b:509-520, 12:565-570, 90, 04d:1016, 05:1155-1181: still owed to those chapters (iteration 2 list); not changed by this iteration, nothing new from ch10's edit. 07 uses a different cap (6) and budget (0.5%), so its numbers neither support nor contradict the floor chunk.
- `R/03_de_select.R` comment and `man/sel_de.Rd`: unchanged since iteration 2 (closed); "within 0.0001" of the 500-value plan holds (9.8e-6).

## WHAT WAS VERIFIED

- Floor chunk, both arms, four floors: `v10c/floor.R`, output above (6/5/4/3 and 20/20/20/6; best 1.3782/0.8672/0.4987/0.3045 and 0.8207/0.8207/0.8207/0.6536; trunc N_e,par 13.02; gd_ref 0.3258386; cap 4).
- Cap 4 versus cap 5, floor 30: `v10c/cap5.R`: cap 4 minimum N_e,par 30.508, 20 plans at floor 30, best 0.8207; cap 5 minimum 24.828, 5 plans, best 0.6731, no-floor best 1.1122.
- Greedy sweeps at 60 / 500 / 5,000 values, 1% budget: `v10c/grid.R`: 1.422650 / 1.481365 / 1.517717, alpha 0.6855 / 0.8881 / 0.9993%.
- DE at 30,000 / 120,000 / 600,000 evaluations against them (seeds 1-10, `bud.rds` of iteration 2, the code unchanged): mean 1.334316 / 1.438352 / 1.481355, s.d. 0.01689 / 0.008848 / 0.002754, difference to the 500-value plan -0.1470 / -0.0430 / -9.77e-6, seeds above it 0 / 0 / 5, seeds above the 60-value plan 0 / 10 / 10.
- Unspent budget of the 5,000-value sweep at five budgets and of the 60- and 500-value sweeps at 1%: `grid.R`, numbers under M31.
- Local search and DE means and seconds in `search_benchmark.csv`: Rscript on the file, numbers under M32.
- 09:38-62 against 10:102-134 (M33).
- Whole-chapter knit in scratch: completed; rendered text of the floor section, the grid section, strategy rows 5 and 6 and the summary read in `k10c/ch.md`.
- `git status`: the knit wrote its figures to the scratchpad; no stray file in `book/`.

## NOT VERIFIED

- Rendered HTML/Typst, `_freeze`, `make_downloads.R`: not run (close-step); the qmd hash changed, so the next render re-executes the chapter.
- DE results at seeds 1-10 were not recomputed in this iteration (about 4 minutes of DE at 600,000 evaluations); I used the iteration-2 runs of the same code and the chapter's own knit, whose `stopifnot` on those results passed.
- Production half of `search_benchmark.csv` beyond the three means quoted; `de_constraints.csv` (external); Haimes et al. (1971) naming (B8, non-decisive). None is a decisive claim of the text.
- DE against a dense sweep at budgets other than 1% above 18,000 evaluations, and a DE seeded with the dense sweep's best plan: not run, and the chapter does not claim them.

## IDs STILL TO FIX (owner agent)

None blocking. Optional, quant-writer: 10-M34 (10:1399, 1052, 1381: seed-outcome and cached-file assertions); 10-M35 (strategy row 6 sign, "of the 1% budget" phrasing, row 5/summary scope to the capped case).

Close-step (orchestrator): 10-M5 (`git rm` of tracked " N" duplicates and `it*-* 2.md`), `book/scripts/make_downloads.R`, a full `inst/scripts/render_book.R`, the untracked-duplicate sweep last. Owed to others: 05 (`w_cross`), 07 (1049-1077, 1245-1248), 10b (1877-1878; 109-112, 717-723), 11b (509-520), 12 (565-570), 90 (126, 303, 742-744), 04d (1016), CLAUDE.md:109 (user). `quant-continuity` to rerun at the close step.

VERDICT: APPROVED
