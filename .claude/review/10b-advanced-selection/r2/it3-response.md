# 10b-advanced-selection -- round 2, iteration 3 response

## quant-Rwrite

Scope: code of the chunks `tbl-advanced-old-construction` and `tbl-advanced-point-at-budget` in `book/10b-advanced-selection.qmd` (about 1382-1486). Prose untouched (quant-writer follows). Run in a scratch session against the scratch-installed package (`it3/lib`), the chapter's own `ctx`, `n_sel`, `gd` (B = 400 draw), `am`; script `/private/tmp/claude-501/s/400852665412/scratchpad/it3/run_chunks.R`.

| ID | Status | Evidence |
|---|---|---|
| 10b-D19 (code half) | fixed | see below |

### What the chunks do now
- Chunk 1: same 12-value grid, same eight plans per budget (computed once, they do not depend on the count), relaxation at 2,000 / 8,000 / 32,000 iterations. One long table, `cmp_all`, 12 rows (budget x iters), columns `alpha_max, iters, feasible_plan, old_bound, point_lambda, point_alpha_pct, old_valid, lagrangian, lagrangian_valid, robust`. `robust` = old_valid FALSE at every count for that budget. `stopifnot`: old_valid FALSE and robust TRUE for the 0.25, 0.5 and 2% budgets at every count; no assertion on the 1% row.
- Compatibility objects kept for the rest of the chapter (prose, `tbl-advanced-bound-grids`, line ~1650): `cmp` (the 2,000 rows, old column names, `lagrangian_2000`), `rel` (= the 2,000 run), `V`, `lam`. Same values as before (checked: old_bound 0.8459 / 0.8459 / 1.4879 / 1.4879).
- Chunk 2: rows `grid_point_2000/8000/32000` (the lambda of the 1% grid point at 2,000, one multiplier, three counts, read from the chunk-1 runs, asserted equal to `cmp` old_bound), `point_on_the_budget` (bisection unchanged: 10 steps, 4,000 iterations; `pt_budget` unchanged: lambda 80.1078, alpha 0.9921%, index 1.5373), `feasible_plan`. Existing stopifnots kept.
- Runtime: the 36 independent (lambda, count) runs go through `parallel::mclapply` (base R; 1 core on Windows). Wall-clock 31 s for chunk 1 and 23 s for chunk 2 on 18 cores (whole pair 55 s); CPU about 7 min (12 x 42,000 relaxation steps serially took 4.5 min for chunk 1 alone). On a machine with few cores expect a few minutes at the first render; frozen afterwards. Forking changes no number (multipliers are independent runs from the same start).

### Printed numbers (all reproduce the verdict)
Plans: 1.2824 / 1.3566 / 1.5202 / 1.7365 for 0.25 / 0.5 / 1 / 2%.

| alpha_max | iters | old_bound | point_lambda | point_alpha_pct | old_valid | robust |
|---|---|---|---|---|---|---|
| 0.25% | 2000 / 8000 / 32000 | 0.8459 / 0.8551 / 0.8552 | 187.38 | -0.8049 / -0.7917 / -0.7915 | F / F / F | TRUE |
| 0.5% | 2000 / 8000 / 32000 | 0.8459 / 0.8551 / 0.8552 | 187.38 | same | F / F / F | TRUE |
| 1% | 2000 | 1.4879 | 81.11 | 0.8199 | FALSE | FALSE |
| 1% | 8000 | 1.5393 | 81.11 | 0.9980 | **TRUE** (plan 1.5202) | FALSE |
| 1% | 32000 | 0.8552 | 187.38 (fallback) | -0.7915 | FALSE | FALSE |
| 2% | 2000 / 8000 / 32000 | 1.4879 / 1.5393 / 1.5409 | 81.11 | 0.8199 / 0.9980 / 1.0040 | F / F / F (plan 1.7365) | TRUE |

At 32,000 the 1% grid point (lambda 81.11) has alpha 1.0040%, outside the budget, so the construction falls back to lambda 187.38 (alpha -0.7915%, index 0.8552): FALSE by a different mechanism, as in the verdict. The verdict's one-multiplier series (0.8199 / 0.9980 / 1.0040 at 2,000 / 8,000 / 32,000) is chunk 2's first three rows (index 1.4879 / 1.5393 / 1.5409). Lagrangian form on the same grid: 1.5355 (2,000) and 1.5399 (8,000 and 32,000) at 1%, valid in every row.

### Left for quant-writer (prose, not touched)
- 1434-1442: "FALSE in every row", "four rows ... distinct relaxation points", "alpha = ... strictly inside the budget" describe the 2,000 rows only (`cmp`); the 1% row is VALID at 8,000 and FALSE at 32,000 by a fallback; name the robust budgets from `cmp_all[["robust"]]` (0.25, 0.5, 2%).
- 1488-1506 (Interpretation, point at the budget): the contrast "0.8199 -> 0.9921" is now shown against the same multiplier at three counts; the "4000-iteration relaxation not tested for convergence" limit applies to the bisected row only.
- Caption/prose mentions of the column `lagrangian_2000`: the printed column is now `lagrangian` (per count); `cmp[["lagrangian_2000"]]` still exists. `tbl-advanced-bound-grids` is unchanged.
- Freeze/downloads/docs of 10b stale (`make_downloads.R`, render): close step.

Incident, reported: my first scripted edit of chunk 2 duplicated about 700 lines of the chapter (an `index()` on an earlier occurrence of the string "Interpretation, and what limits it."). Detected on the first run, the duplicate block removed by markers; the file has no duplicated labels (53 chunks) and its tail is the original. Worth a `git diff` glance at the region 1382-1500 only.

## quant-writer

Scope: prose of `book/10b-advanced-selection.qmd` only. Two hidden chunks added (`bound-experiment-numbers`, `bound-point-numbers`) that assert every verdict the prose states and compute every inline number from `cmp_all`, `grid_pts`, `pt_budget`. No other file edited. Whole chapter knitted in a scratch session (`R CMD INSTALL`ed package of it3, 111 chunks, 7.2 min, no Error, every `stopifnot()` passes, including the new ones). No render, no `make_downloads.R`. Labels, heading ids and `@` keys: no duplicates (106 -> 110 fences = the two new chunks; the only new labels are those two; 74 `@sec/@tbl/@fig/@eq` keys, all resolve).

| ID | Status | Where (line numbers of the edited file) | What changed / evidence |
|---|---|---|---|
| 10b-D19 (prose half) | fixed | 1370 (heading), 1371-1377 (intro), 1455-1493 (hidden chunk + Result), 1532-1539 (hidden chunk), 1540-1590 (second Result, Interpretation, the theory paragraph, the `lagrangian` paragraph) | Heading is now "A grid construction that is not a bound" (id `sec-bound` unchanged). Result states: 2,000 iterations (under-converged, direction of the refutation) four FALSE; 8,000: 1% VALID (old_bound 1.5393 vs plan 1.5202, alpha 0.998%), 0.25/0.5/2% FALSE; 32,000: the 1% multiplier (81.11) is at alpha 1.004%, outside, fallback lambda 187.38, alpha -0.792%, index 0.8552, FALSE by another mechanism. `robust` names 0.25%, 0.5%, 2% (computed from `cmp_all[["robust"]]`); 1% is FALSE, TRUE, FALSE across the counts. "All four budgets", "strictly inside by 0.18 pp" and `lagrangian_2000` wording removed: the 0.18 pp is stated as a property of the iteration count (0.002 pp inside at 8,000, outside at 32,000); the alpha-crossing between 8,000 and 32,000 at one multiplier is given as the limit of the stalling criterion; the bisected-versus-grid contrast is declared not attributable to position alone (multiplier and 4,000 vs 2,000 iterations differ); column is `lagrangian` (1.5355 / 1.5399 / 1.5399 at 1%, valid in all twelve rows, asserted). A paragraph states that the theory (weak duality at equal diversity, @eq-ocs-weak, tangent argument of @sec-relaxation) does not rest on the experiment and that the conclusion (grid construction is a bound only if a point sits at the budget and is converged; hence the Lagrangian form) is unchanged. |
| 10b-M40 | fixed | 2444-2455 | The rule "small multiple of the mean -> budget is decoration" removed. States: ratio 2.08 (cap 5, mean 2.4, book) and 2 (cap 4, mean 2, production) from `cap_b`, `cap_p`, `n_sel`, `n_p`; capped truncation loses 0.886% of the 1% budget at the book scale (`ws_tab`, live B = 400; best capped greedy plan 0.98% for +0.0041) and 0.31% at production (`alpha_p(tr_p)`); the ratio predicts nothing about the size of the loss, the realised alpha decides; one simulator, two instances. The "tightening the budget does not change the plan" sentence is now conditional on the capped plan not spending the budget. Row 2 of `tbl-advanced-which` and the earlier "compare 2n/L with the cap" sentence (about 1330) are phrased as a first check, not as a rule about the budget; left unchanged. |
| 10b-M41 | fixed | 213-227 | The sentence after @eq-advanced-maxsum now identifies the pair sum only as the max-sum objective of Borodin et al.; the objective is that plus the modular term -n tr(f_S) (derived from the identity: -sum_ij f_ij = sum_{i<j} psi_ij - n tr(f_S)); the trace is not constant (diagonal of f over the N candidates 0.804 to 0.832, inline); structure unchanged. The identity assertion was already in chunk `submatrix-sum` (checked, passes in the knit); no assertion added. |

Not edited (outside scope, noted): lines 65 and 92 ("a grid construction was not [a bound]", "an invalid construction") are supported by the argument and by three of four budgets at every count, but the 1% row at the converged count is not a refutation; I left them as they are. CLAUDE.md ("measured invalid at all four budgets") is the owner's wording, as the verdict says.
