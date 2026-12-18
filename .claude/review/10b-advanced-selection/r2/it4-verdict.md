# 10b-advanced-selection -- round 2, iteration 4 verdict (scoped final check, beyond the cap)

Chapter: `book/10b-advanced-selection.qmd` (2714 lines, working tree of branch review-round2, uncommitted; last edit 10:58).
Scope as given: the repair of 10b-D19 (and M40, M41), the duplicated-block incident, runtime of the new chunks, other chapters. Nothing else re-read as new text; no new IDs on text that did not change, except where the repair exposed them.
Package: scratch library of iteration 3 (`it3/lib`, installed 10:17; no `R/*.R` file is newer than it). Scripts and outputs in `/private/tmp/claude-501/s/400852665412/scratchpad/r2it4/` (run.R, run.out, bnd.R, bnd.out, bis.R, m41.R, prose.py, before_vs_now.diff).
The rendered `docs/` HTML was not used as evidence. The user's arbitration of D19 is not on record; this verdict says what I rule on my own rules.

VERDICT: APPROVED

## PREVIOUS IDS

- 10b-D19 -- CLOSED (on my rules; the user's arbitration is still not on record) -- the 1% row is now stated as count-dependent (FALSE, TRUE, FALSE at 2,000 / 8,000 / 32,000), every verdict the prose states is asserted by a hidden chunk, the robust rows are read from the computed column `robust`, the theory is stated as independent of the experiment, and the 0.18 pp "strictly inside" is stated as a property of the iteration count. Detail below.
- 10b-M40 -- CLOSED -- 2444-2455 states the two ratios from the code (2.08 and 2.0), gives the two different budget behaviours (0.886% of the 1% budget at the book scale, 0.31% at production), says the ratio predicts nothing about the loss and the realised alpha decides, and scopes it to one simulator and two instances. 1286-1289 and 2277-2282 ("compare 2n/L with the cap before crediting any other restriction"; "check max_line and realised alpha together") are phrased as a first check, not as a rule about the budget.
- 10b-M41 -- CLOSED -- 213-227: the pair sum is identified as the max-sum objective of Borodin et al.; the objective is that plus -n tr(f_S). Recomputed: sum_{i<j} psi_ij = n tr(f_S) - n^2 theta_S and -sum_ij f_ij = sum_{i<j} psi_ij - n tr(f_S) (30 hybrids sampled from the live instance: 522.732 = 522.732 and -2422.368 = -2422.368); diag(f) over the N candidates 0.80375 to 0.83175, which is the inline "0.804 to 0.832".

## DISQUALIFYING FAILURES

None.

## Judgement on the five points asked

### (1) D19: prose against tables

Re-run of the two experiment chunks (extracted from the working-tree chapter, same `ctx`, `n_sel`, `gd` = 0.3258386, B = 400, scratch library; run.R). The hidden chunks `bound-experiment-numbers` and `bound-point-numbers` run with every `stopifnot()` passing. Output, 12 rows (budget x count), identical to what the author and my iteration-3 re-run report:

| budget | iters | feasible_plan | old_bound | point lambda | point alpha % | old_valid | robust |
|---|---|---|---|---|---|---|---|
| 0.25% | 2000 / 8000 / 32000 | 1.2824 | 0.8459 / 0.8551 / 0.8552 | 187.38 | -0.805 / -0.792 / -0.792 | F / F / F | TRUE |
| 0.5% | same | 1.3566 | same | 187.38 | same | F / F / F | TRUE |
| 1% | 2000 | 1.5202 | 1.4879 | 81.11 | 0.8199 | FALSE | FALSE |
| 1% | 8000 | 1.5202 | 1.5393 | 81.11 | 0.9980 | TRUE | FALSE |
| 1% | 32000 | 1.5202 | 0.8552 (fallback) | 187.38 | -0.7915 | FALSE | FALSE |
| 2% | 2000 / 8000 / 32000 | 1.7365 | 1.4879 / 1.5393 / 1.5409 | 81.11 | 0.8199 / 0.9980 / 1.0040 | F / F / F | TRUE |

One multiplier (81.11) at 2,000 / 8,000 / 32,000: alpha 0.8199 / 0.9980 / 1.0040%, index 1.4879 / 1.5393 / 1.5409; bisected point (lambda 80.108, 4,000 iterations) alpha 0.9921%, index 1.5373. Lagrangian form on the same grid 1.5355 / 1.5399 / 1.5399 at 1%, valid in all twelve rows.

Checks against the criteria I set in iteration 3:
- Every verdict stated is asserted: `open_a == am` (the one non-robust budget), 2,000-iteration rows all FALSE, 8,000 1% row TRUE and the other three FALSE, 32,000 1% FALSE with a different multiplier and negative alpha, two distinct points per count, `lagrangian_valid` in all rows; second chunk: alpha crosses the budget between 8,000 and 32,000, index rises, the 8,000 point exceeds the plan, the 0.25% and 0.5% points coincide. The prose numbers are inline from `cmp_all`, `grid_pts`, `pt_budget`.
- The 1% row is described as count-dependent (1473-1496 and 1548-1556): FALSE, TRUE, FALSE. The text says it "does not show that the construction fails there; at 8,000 iterations it does not fail", and that the stalling criterion of `ocs_bound()` does not decide that row. I confirmed the premise: `ocs_bound(ctx, 60, 0.01, gd)` returns 1.553244, iters 8000, converged TRUE, lambda 68.13, so "8,000, the count at which `ocs_bound()` stalls" and the caption's "(the count ocs_bound() reaches with converged TRUE)" are true on this instance.
- Robust rows named from the computed column (`robust_a` = 0.25%, 0.5%, 2%); the explanation (the 12-value grid has no point near the budget) is given with the alphas of the points at 8,000 iterations (-0.79% for 0.25% and 0.5%, 0.998% for 2%).
- Theory not weakened and not made to rest on the experiment: 1380-1390 and 1570-1580 state weak duality at equal diversity and the tangent for plans that spend more than the point; "What the theory supports does not rest on this experiment". The experiment is scoped as "a statement about finite grids, on one dataset, one 12-multiplier grid, eight plans per row and one set of four budgets".
- The second table: the one-multiplier rows at three counts are the comparison that isolates the count; the bisected row is declared non-attributable to position (multiplier and count differ). The "0.18 pp strictly inside" is gone from the text; the text states it as a property of the count.
- Heading "A grid construction that is not a bound", id `sec-bound` unchanged (all `@sec-bound` references in 03, 09, 10, 12 still resolve).
- Both Monte Carlo and replication questions are not applicable to this experiment (deterministic relaxation, one dataset), and the text says one dataset.

Sufficiency for D19: the failure of iteration 3 was (a) a headline and a contrast read from an iterate at which the chapter's own thesis says the quantity is too small, (b) the exposed rows not named, (c) the sensitivity not run. All three are repaired: the sensitivity is run in the chapter (2,000 / 8,000 / 32,000), the exposed row is named, the headline is rebuilt on the rows that survive at every count. I judge the repair sufficient and D19 closed on my own rules. If the user arbitrates D19 differently, that is the user's call; I have no residual objection to record against the repair.

### (2) Lines 65 and 92

Line 65-66: "a Lagrangian bound that is a bound where a grid construction was not (@sec-bound)"; line 92: "The Lagrangian bound replaces an invalid construction". At the converged count (8,000) the construction is below a feasible plan at 3 of 4 budgets (0.8551 against 1.2824 / 1.3566 / 1.7365) and valid against the eight plans at the fourth; at 2,000 it fails at 4 of 4; at 32,000 at 4 of 4. A construction that is below a feasible plan at three budgets at every count, including the converged one, with an argument that it carries no guarantee, is not a valid bound construction: the statement "was not a bound" / "invalid construction" is supported by the table at the converged count. It is also scoped where it is argued ("not valid in general", 1375; "a statement about finite grids", 1560). Ruling: not disqualifying and not a failure; at most a wording point (92 says "invalid" without the "in general" that 1375 carries), which I do not count. The CLAUDE.md sentence is a different matter (see below).

### (3) M40 and M41

Closed, see PREVIOUS IDS. Numbers behind M40: the ratios 5 / 2.4 = 2.08 and 4 / 2 = 2.0 are computed inline from `cap_b`, `cap_p`, `n_sel`, `n_p`; `ws_tab` (book scale, cap 5) trunc_alpha 0.8859% and best greedy 0.9805% for +0.0041 (from the it3 knit, out.md lines 556-573, same live draw); the production 0.31% is the capped-truncation loss, the same 0.31% the LP paragraph (2404-2409) gives for the optimum.

### (4) The duplicated-block incident

Reference states: `/private/tmp/.../scratchpad/10b-before.qmd` (2626 lines, the state between the Rwrite code edit and the writer edit) and the iteration-3 knit of the 2583-line chapter (`it3/out.md`).
- `diff 10b-before.qmd <working tree>` has 8 hunks only: 216-217 (M41), 1363 (heading), 1368-1369 (intro), 1446-1454 / 1455a / 1490-1504 / 1506-1511 / 1512a (D19 prose and the two new hidden chunks), 2366-2370 (M40). Nothing outside those; the line offset 2626 -> 2714 (+88) is accounted for by those hunks (before_vs_now.diff).
- 55 R chunks and 55 closing fences (53 before the writer plus the two hidden chunks); no duplicated `#| label:`, no duplicated `{#sec-/eq-/tbl-/fig-}` id (the multiset of ids of the iteration-3 knit equals that of the working tree: 18 = 18, empty diff); 23 headings before and after; one `<!-- reproduce-chapter -->` footer, tail intact.
- Lost-block test between the pre-D19 chapter and the state before the writer: every prose line of `10b-before.qmd` without inline code appears in the prose of the iteration-3 knit of the 2583-line chapter (0 absent); the lines of the iteration-3 knit that are absent from `10b-before.qmd` are inline-value lines, knit tables and printed function bodies (listed by prose.py); none is a prose paragraph. The two chunks that Rwrite rebuilt were then re-run (run.R) and reproduce the iteration-3 numbers.
- Writer's whole-chapter knit (`it4/knit.log`, `it4/out.md`, 111 chunks, 7.2 min): no "Error" or "Warning" in the log or output; `bound-experiment-numbers` (60/111) and `bound-point-numbers` (64/111) executed.
No stray duplicate and no lost block found.

### (5) Runtime and `mclapply`

Chunk 1 29 s, chunk 2 24 s on 18 cores in my run (run.out), against the author's 31 s and 23 s; CPU about 6.5 min (`user 388 s`, 727% of one core, 54 s wall for the pair). On a few cores expect a few minutes once; frozen afterwards (`freeze: auto`), twice at the first render (HTML and Typst have separate freeze entries). Acceptable. Forking: the multipliers are independent runs from the same start and `ocs_relaxation` is deterministic, so no number moves (identical to the serial iteration-3 values). The parent RNG stream is not perturbed (`set.seed(1); runif(2)` equals the same after an `mclapply` of `runif`: TRUE), which matters because later chunks of the chapter draw numbers. `mclapply` under `knitr::knit` on macOS: a minimal Rmd with the same call (`mc.cores = 4`, `mc.preschedule = FALSE`, the chapter's `ctx`) knits and returns four matrices; the full-chapter knit of the writer passes. Failure of a forked job would yield a `try-error`, and the chunk asserts every element is a matrix. Windows falls to one core. The `quarto render` itself was not run (it writes into the tracked `docs/`): `mclapply` inside Quarto's knitr engine is the same call, but this is not observed under Quarto.

### (6) Other chapters

Grep for "not a bound", "invalid", "measured invalid", "best relaxation point", "inside the budget", "all four", "grid construction" in book/*.qmd, README.md, CLAUDE.md, R/*.R:
- 09-optimal-contributions.qmd:262-267 ("The book once used that construction; @sec-bound shows it falling below a feasible plan") and 360-380 (the relaxation point below the greedy plan is asserted for simulation seed 1 only and called "an instance ... depends on the grid of lambda and on the founder draw"): consistent with the new section, which shows it at three budgets of four at every count; 09 reads the relaxation at the converged count of `ocs_bound()`, so no under-converged iterate is involved.
- 10-combinatorial-selection.qmd:1539, 1751 ("@sec-bound shows that the construction ... is not a bound"): consistent.
- 12-case-study.qmd:580-582 ("a point of the continuous relaxation inside the budget, which is not a bound"): consistent as a statement of non-guarantee; it cites @sec-bound.
- 03-simulating-crosses.qmd:660 only cites `ocs_bound()` as valid. R/12_search.R:326-331 and R/03_de_select.R:326-330 state the same non-guarantee without a count of budgets.
- 02b, 07, 11b: no statement about this construction.
- CLAUDE.md:313-320: "measured invalid at all four budgets tested at book scale" now contradicts the chapter: at the converged count (8,000) three of four; at 2,000 four of four; at 32,000 four of four by a different mechanism for the 1% row. Not a book text and not mine to judge; owner: user (file is the user's).
No book chapter contradicts the converged-count result.

## NON-DISQUALIFYING OBSERVATIONS

Two, below the threshold of three; none counted toward a rejection.

- 10b-M42 10b:1476, caption 1392 -- "8,000 iterations, the count at which `ocs_bound()` stalls on this instance" is typed in prose and caption, and the chunk that computes the `ocs_bound()` count (`attr(bound, "iters")`, 1636) comes later and is not asserted equal to 8,000. True now (ocs_bound: iters 8000, converged TRUE, lambda 68.13, value 1.5532), but the one prose number of this section that is not computed from an object. Criterion 5, fragility only.
- 10b-M43 10b:1499 (caption), row `point_on_the_budget` of `tbl-advanced-point-at-budget`, 1568-1574 -- the row is "on the 1% budget" at its 4,000 iterations only. Measured (bis.R, lambda 80.1078): alpha 0.9921 / 1.0415 / 1.0486% and index 1.5373 / 1.5508 / 1.5526 at 4,000 / 8,000 / 32,000. At the converged count the bisected point is 0.04 pp outside the budget and its index is higher. The text discloses the limit ("a 4,000-iteration relaxation that is not tested for convergence here", "does not show that a point at the budget bounds every plan") and the direction of the error does not favour the claim (a converged point is higher still, and then more diverse than the plan, so weak duality applies and the point is above the plan), so it is not a D; but the row name and caption state more than the 4,000-iteration iterate shows.

## WHAT WAS VERIFIED

- Experiment chunks `tbl-advanced-old-construction`, `bound-experiment-numbers`, `tbl-advanced-point-at-budget`, `bound-point-numbers` run from the working-tree chapter -- `Rscript run.R`: all stopifnot pass; 12-row table and three-count one-multiplier table as above; 29 s + 24 s; `gd` 0.3258386.
- `ocs_bound(ctx, 60, 0.01, gd)` -- `bnd.R`: value 1.553244, iters 8000, converged TRUE, lambda 68.12921 (2.6 min).
- Bisected point at three counts -- `bis.R`: see M43; best 1% plan 1.520217 at alpha 0.9932%.
- Max-sum identity and the trace term -- `m41.R`: 522.732 = 522.732; -2422.368 = -2422.368; diag(f) 0.80375 to 0.83175.
- mclapply leaves the parent RNG untouched (TRUE) and works under `knitr::knit` (mini.Rmd).
- Diff of the working tree against `10b-before.qmd` (8 hunks, expected regions only), chunk/fence/label/id counts, heading list, prose-line lost-block test against the iteration-3 knit.
- Writer's it4 knit log: 111 chunks, no Error, no Warning.
- Grep across book/, README.md, CLAUDE.md, R/ for the construction's wording (point 6).

## NOT VERIFIED

- `quarto render` of the chapter, Typst, `_freeze/`, `docs/`, `make_downloads.R`, `devtools::install()`, the tracked " 2" duplicates (R33): close-step tasks, not run. `mclapply` was exercised under `knitr::knit`, not under Quarto's own engine call. Non-decisive for the verdict; the render is the first execution after the rewrite and must be watched for runtime.
- The 32,000-iteration experiment on a second machine or a second `gd` draw: deterministic code, one dataset; the chapter scopes to one dataset. Non-decisive.
- Bibliographic content (Borodin et al. and the others): refcheck's domain, unchanged by this iteration's edits.

## IDs STILL TO FIX

None disqualifying. Optional, not required for approval:
- 10b-M42 -- owner quant-writer (1476 / caption 1392).
- 10b-M43 -- owner quant-writer (caption 1499, row name).
Outside this chapter: CLAUDE.md:313-320 ("measured invalid at all four budgets") -- owner user. Close step (process): `git rm` tracked " 2" duplicates, `make_downloads.R`, `devtools::install()`, full render with `inst/scripts/render_book.R`, sweep duplicates last; `docs/` and `_freeze/` of 10b stale until then.

D19 arbitration, for the record: author's side (the section narrows its claim to finite grids, names the counts, and rests the conclusion on theory and three rows) and reviewer's side of iteration 3 (the headline row is an iterate at which the chapter's own thesis says the quantity is understated) are both answered by the rebuilt section; I rule the repair sufficient. The user's arbitration is not on record and remains the user's.

VERDICT: APPROVED
