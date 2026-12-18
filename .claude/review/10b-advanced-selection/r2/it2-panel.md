# 10b-advanced-selection, round 2, iteration 2: methodology-focus panel (second pass)

Reviewer skill: `academic-paper-reviewer` v1.11.1, mode `methodology-focus`, run as a bounded chapter review.
Chapter: `book/10b-advanced-selection.qmd` (2,583 lines, current working tree). IDs `10b-P20` onward (P1-P12 were the first pass).

## Assessment boundary

This is an assessment of **one chapter, not a manuscript**. There is no abstract, no journal target, no novelty claim against a literature and no submission decision. The panel judges only whether the chapter's methodological claims are supported by what the chapter itself computes or caches, and whether its limits are stated where the claims are made. `.claude/review/THREAD.md` was used only as the record of what earlier chapters (09, 10) establish. No other round-2 report of this chapter (`r2/it1-*`, `it2-*`) was read before this view was formed. Findings are advisory. Nothing in the book or elsewhere was edited.

Panel-card confirmation was skipped for the whole round (user decision). The cards are recorded below.

## Checks that did not run

The installed copy of the skill has `agents/`, `references/`, `templates/` and `examples/`, but no `shared/` and no `scripts/`. Therefore:

- No `shared/contracts/reviewer/methodology_focus.json` sprint contract, so the two-call hard gate (paper-blind Phase 1, paper-visible Phase 2) did not run. The seats below were executed as role-separated passes by one model in one context. They are not independent error processes.
- No provenance or panel-package validators, no reviewer-claim check, no acronym check, no suggested-reference check, no review-target criteria binding.
- No cross-model verification track, no calibration profile. The review is `NOT_CALIBRATED`.
- No R code was executed. Everything chunk-derived was read from source. Cached numbers were read from `book/data/search_benchmark.csv` and `search_exact_gap.csv`. The only rendered numbers consulted were from `docs/10b-advanced-selection.html` (dated 4 Dec), which may predate the rewrite. They are used below only for orders of magnitude and are marked.
- Bibliographic correctness of citations was not checked (that is `quant-refcheck`'s job).

## Coverage

Read in full: all 2,583 lines. Mathematics checked by hand: Gram form and negative type (133-181), the trace identity (212), outer-approximation cut (1731-1745), Lagrangian bound (1470-1476), DPP monotonicity argument (2397-2413), bipartite b-matching integrality (2229-2236). Data checked: the benchmark and oracle CSVs. Not checked: the package source of `sel_local_search`, `ocs_bound` and `sel_exact` beyond grep; the figures `search_anytime.png` and `search_scaling.png` (not viewed).

## Panel cards

| Seat | Role in this review | Focus | Verdict on the chapter |
|---|---|---|---|
| Journal-Fit Reviewer (internal `EIC`) | Does a chapter-length methods text of this kind earn its place, are the claims scoped to the evidence | scope, claim-to-evidence calibration | Fit. The rewrite's hedging is the strongest feature: nearly every comparison names its comparator, replicate unit and limit. Remaining over-reach is in the guidance paragraphs (P24, P25), not the results. |
| Reviewer 1, Methodology | Design, statistics, reproducibility | bounds, oracles, replication, confounds | Sound core with one avoidable gap (P20) and two evidential weaknesses (P21, P22). |
| Reviewer 2, Domain (combinatorial optimisation and OCS) | Is the optimisation theory used correctly | submodularity, matroids, duality, MILP, flow | Theory is correct where checked. Two places where existing machinery would settle a stated "not measured" (P20, P23). |
| Reviewer 3, Perspective | What a breeder or programme designer takes away | transfer from simulated scale to practice | Guidance leans on one simulator family and one N = 36 oracle (P24, P25). |
| Devil's Advocate | Strongest counter-argument | what would make the headline wrong | See the section after the findings. |

## What the round-2 rewrite got right

Stated so that the findings are read in proportion.

- The comparator-density lesson (greedy sweep of 20, 60, 500, 5,000 values; 940-1010) removes a real over-claim. The text now says a 20-value sweep "steps over most of the budget" (881) and refuses to extrapolate to production (995-1010).
- The old-bound refutation is correctly scoped as a statement about finite grids (1447-1461), and the chapter does not claim that a relaxation point at the budget fails.
- The exact capped LP (2229-2316) is the best addition. The flow argument for integrality is right (a bipartite node-edge incidence matrix with a source-supply row is a network matrix) and integrality is also asserted (2280). The anchoring to the cached rows (2269-2270) is the right way to show the rebuilt data are the same data.
- "A standard error of 0 does not mean the difference is known" (1189, 2576), and "agreement between routes that share a starting plan is not evidence about search" (2358, 2531-2533), are exactly the right cautions.
- Static numbers are mostly tied to chunks by `stopifnot` (447-449, 1943-1949, 2284-2286).

## Findings

Severity: **M** = should be addressed before the chapter is called closed; **m** = moderate, improves the evidence; **n** = minor or wording.

### 10b-P20 (M) No certified bound exists at production scale, and none exists for any capped problem, although the chapter's own tools can produce both

Where: 2329-2358 (non-convergence at N = 10,000, "no gap is reported"), 851 and 1696-1697 (capped gaps "include the price of the cap"; the bound "goes loose"), 1709-1730 (HiGHS accepts a quadratic objective with continuous variables, shown to return Optimal).

The relaxation V(lambda) maximises c'u - lambda c'fc with c in the capped simplex. Because theta = w'f^L w with w = Ac (line usage, an L-vector), V can be written with 200 extra variables w, 200 linear equalities w = Ac, and a quadratic term only on w (a 200 x 200 PSD block). That is a convex QP with about 10,200 variables and sparse constraints. The chunk at 1722-1726 already shows that this HiGHS build solves a convex QP with continuous variables to Optimal. This route gives an exact, certifiable V(lambda) at N = 10,000 without forming the N x N matrix, so the chapter's headline limit ("nothing is certified at N = 10,000", 2350) is a limit of `ocs_bound()`'s first-order solver, not of the problem. The same lifted formulation takes line bounds w_l <= cap/(2n) directly, so a **capped Lagrangian bound** is available at both scales, and the capped rows of the benchmark table (28 percent gap at book scale, `search_benchmark.csv`) would get a gap that does not mix search headroom with the price of the cap. I have not run this. It is a suggestion from reading, and the claim to check is that HiGHS handles the 10,000-variable QP in reasonable time.

Recommendation: either run it (a regenerate.R piece plus one table), or state in the section that the missing certificate is a limitation of the current solver and name this formulation as the route. As written, 2349-2352 reads as a property of the scale.

### 10b-P21 (m) The gap columns of the benchmark rest on a stalling criterion, and the certificate quoted for them belongs to a different draw

Where: 851 (caption: bound "converged by its stalling criterion"), 1485-1497, 1831-1833, 2556-2559.

`gap_pct` in `search_benchmark.csv` is computed against the B = 500 bound. The Frank-Wolfe certificate of @sec-relaxation (THREAD, 09) is at one multiplier, one budget, the B = 400 live draw, N = 625. The chapter says so, and says the B = 500 bound is certified "by the stalling criterion of the benchmark" (1831-1832). That is an honest statement but a thin one for the number the chapter's central gap statements use (the 1.5-3 percent hill/anneal/tempering gaps, the 28 percent capped gaps). Two cheap improvements exist: (i) the tiny chunk already computes V exactly with `ocs_quadprog()` on a 200-multiplier grid (1851-1853), and the same call is feasible at N = 625 (a 625-variable QP), giving an exact V on the same B for the book scale; (ii) `regenerate.R` could store the Frank-Wolfe term at the minimiser next to `bound_certified`.

Related, small: 1487-1489 asserts that the projected-gradient value "rises monotonically with iterations". THREAD records the 09 measurement at one lambda (4000 to 16000 iterations); monotonicity for a fixed-step projected gradient is not asserted in this chapter. Taking the minimum over a grid of computed values selects the most under-converged multiplier, so the failure mode the chapter describes is also the one the minimum favours. That strengthens the case for (i).

### 10b-P22 (m) The old-construction refutation is run at 2,000 iterations, which the chapter itself calls under-converged

Where: 1383-1416 (iters = 2000), 1463-1468 (the chapter says 2,000 iterations do not guarantee convergence of V, for the Lagrangian column only).

`old_bound` is the *index* of a relaxation point computed at 2,000 iterations. An under-converged point has a lower index, so the cheap setting biases `old_bound` downward, which is the direction of the refutation. The chapter applies the under-convergence caveat to `lagrangian_2000` but not to `old_bound`. In the rendered older HTML (4 Dec, may predate the rewrite) the 0.25 and 0.5 percent rows use a point at alpha about -0.8 percent (more diverse than random), index 0.85 against a plan at 1.28 and 1.36: there the coarse grid is plainly the cause, and the experiment is clean. At 1 and 2 percent the margin is 1.488 against 1.520 and 1.737 and could be partly convergence. The theoretical argument (1371-1380, THREAD 09 item 3) does not depend on the experiment, so the conclusion stands. What is needed is one sentence, or a re-run at the converged iteration count (the count `ocs_bound()` reaches, available at 1515), stating which rows show the grid effect and which could show convergence.

### 10b-P23 (m) The capped-search findings are the chapter's most surprising result and rest on untested causes that are cheap to test

Where: 595-644 (cause untested, 637-641), 611-616 (capped greedy comparator), 1894-1895 (no oracle run is capped), 1760 and 1781 (`sel_exact` has the cap rows), 2218-2227, 2317-2318, 2511-2521.

(a) At book scale (cached rows), the capped routes lie at 1.106-1.112 against 1.53 uncapped, a 28 percent price for the cap, and "hill returned its starting plan in all 20 runs" (620-626). Two untested explanations are named (the 20-draw give-up in the swap proposal; a budget that already binds at the start). Both are diagnosable with counters the driver can return (share of proposals abandoned after 20 draws, acceptance rate). The chapter calls this "a result against the chapter's thesis" (642-644), so it is worth one diagnostic run before it is carried into the closing recommendations (2511-2521).
(b) The capped greedy comparator uses the 20-value grid (611-612) and the benchmark `greedy_cap` does too. The chapter's own lesson (940-1010) is that this density under-reports greedy. "The local search does not improve on a capped greedy sweep" (637-638) therefore compares against a weak comparator, which strengthens the sentence, but the capped dense sweep is not shown and the book-scale ordering of capped rows (2218-2227, three starting plans) is conditional on it.
(c) `sel_exact()` already writes the per-line rows (1781), yet the oracle is never run with `max_use` (1894-1895). A capped tiny-instance oracle (N = 36) would test directly whether the swap search, under a cap, reaches an optimum it can reach uncapped, which separates "search failure" from "cap leaves nothing to improve".
(d) At book scale the LP of 2229-2236 without the budget is an *upper bound* on every capped row, as 2317-2318 notes, but it is not computed there. It is one `highs_solve` call (the matrix at N = 625 is small) and would say how far the 1.106-1.112 plans are from the cap-only optimum.

### 10b-P24 (m) "The cap binds, the budget does not" and the production head-to-head are properties of one simulator draw presented as guidance

Where: 2153-2160, 2229-2232, 2257-2258 (`simulate_lines`, 100 + 100 lines, m = 5,000), 2323-2327, 2444-2451.

The capped production plans lose 0.31 percent of gene diversity against a 1 percent budget (`alpha` in the CSV). In the simulator the lines are drawn from two drifted pools with no family structure, so coancestry between lines is nearly homogeneous and the diversity budget is slack as soon as any cap is imposed. Real heterotic-pool lines (families, founder sibs) have heavy-tailed `f^L`. The sentence "the diversity budget is decoration" (2326) and the recommended order of the protocol (solve the cap exactly first, 2498-2500) are stated as general advice but supported by one slack-budget instance. The honest conditional (the budget is slack when the capped plan loses much less than alpha_max; check that first) is in 2158-2159 and 2323-2325. Recommendation: say in the same place that the slackness itself is a property of the simulated pools, and that on structured pools the same LP is only an upper bound (as 2317-2318 already says for the binding case). Optionally one structured-pool run (more founders per family, larger fst) as a sensitivity, not a new chapter.

### 10b-P25 (m) The N = 36 oracle is used to guide decisions at N = 625 and N = 10,000, and its stall is described as undiagnosed though its own numbers explain it

Where: 1884-1911, 2525-2531, 2471.

(a) Tiny is N = 36, n = 8, L = 12, no cap. The inference "a large converged gap is not by itself a reason to search longer" (1888-1890, 2526-2529) is valid as a possibility proof. The protocol step 5, however, gives the reader no operational way to apportion a large gap, and the book-scale gap (hill 1.8-3.0 percent against the Lagrangian bound) is of exactly the size where this matters. The tiny instance cannot say how the integrality gap scales with n/N, with the cap, or with L. A short series (N about 36, 64, 100, 150) would show whether the oracle proves optimality and how the gap to the Lagrangian bound moves; `sel_exact()` already took 7-15 s at N = 36.
(b) 1900-1904 says it is not diagnosed why the loop stalls at 625. The file shows 4 cuts in 300 s (search_exact_gap.csv: `cuts` = 4, `secs` about 300). That is a few cuts, not a growing cut count: each MILP with 625 binaries and a convex-quadratic cut takes tens of seconds, so the limit is MILP time, not cut generation. The sentence "does not say how the number of cuts needed grows" is correct but the more direct reading is available.

### 10b-P26 (n) Standard errors over three seeds, and "resolve" language

Where: 1020-1049, 1053-1055, 1179-1196, 2572-2573.

Tables report "se over three seeds" (2 degrees of freedom). The current text avoids p-values and says the production difference is "not resolved by three seeds", which is right. At the book scale "which three seeds resolve" (2572) is supported by a difference near 0.3 against an s.e. near 0.009, so the verdict is safe. The remaining softness is that an s.e. from three values is itself very uncertain, so values such as "hill ahead of DE by 0.168 (s.e. x)" invite more precision than the replication gives. Running these local-search and DE arms at book scale for 10-20 seeds is within the chapter's own budget (the DE arm at 30,000 evaluations is seconds). Alternatively, give the range of the three per-seed differences, as 1183-1184 already does for the production row.

### 10b-P27 (n) The claim that the bound failed at N = 10,000 "within the one doubling the benchmark allowed (4,000 and 8,000 iterations, 9 multipliers)" cannot be traced in the chapter's data

Where: 2331-2347.

`search_benchmark.csv` carries `bound`, `bound_certified` and `gap_pct` but no iteration count, doubling count or number of multipliers. The numbers 4,000, 8,000 and 9 are typed prose. In the CSV every production row has `bound_certified` FALSE and the stored bound is 1.8378, while the best uncapped production plans (hill about 1.82, anneal about 1.81) are within about 1 percent of it. The stored value is uncertified and, by the chapter's own account, possibly too small, so that proximity is not evidence. The step-size explanation (2334-2337) is stated as untested; one extra doubling at N = 10,000 would test it. Suggest tying the iteration facts to a column or a `stopifnot`.

### 10b-P28 (n) The max-sum-diversification identification omits the modular trace term

Where: 203-221, 179-180.

Equation @eq-advanced-maxsum, sum over pairs of psi = n tr(f_S) - n^2 theta_S, is correct (checked by hand and asserted). Minimising theta_S at fixed n is then max-sum diversification *plus the modular term n tr(f_S)*. For hybrids from inbred parents f_ii is not constant, so the trace is not a constant and the identification at 215-221 is of the diversity part only. The chapter already says the index is "an extra modular term" at 179-180, so this is a one-clause correction: the trace term is modular too and can be absorbed into the merit side, so the structure claim (modular plus a negative-type max-sum term) is unaffected.

### 10b-P29 (n) Small unasserted statements

- 1659: "index falls monotonically with lambda, so the plan returned is the smallest feasible lambda". After rounding and mate allocation monotonicity is not guaranteed. The function takes the best feasible row, so the claim should say that, with the frontier table as evidence.
- 794 (alt text) carries numbers (1.14, 1.45, 1.52, 0.002-2 s) that are not tied to `anyt` by an assertion, unlike the scaling figure's alt text at 1943-1949.
- 1688-1697: "usage correlates with line merit ... and it does" reports a correlation with no comparison value, and the capped case is left to the reader.

## Devil's Advocate

Strongest counter-argument to the chapter's three headline claims.

1. *"A swap-based local search is ahead of a warm-started DE at equal wall-clock"* (88-90). Counter: the local-search driver is R code and starts from a good plan; `DEoptim` starts from eight greedy seeds that, at this scale, are over the budget or of near-zero index (992-996). The comparison is of whole algorithms, as the chapter says (1053-1060). It is also at NP = 100, a third to a sixth of the documented minimum (1061-1063, 990-992), and the best DE budget (600,000 evaluations) is below the hill climber (1066-1068). The honest reading is "this local search beats this DE configuration on this simulator". The chapter says that. The risk is only in the first paragraph's compression.
2. *"The Lagrangian bound replaces an invalid construction"* (91-92). Counter: the old construction is called "not valid" while the experiment that shows it is under-converged (P22), and the replacement is itself quoted at benchmark scale with a stalling criterion, not a certificate (P21). The chapter is careful in the text, and the abstract-level summary at 91-93 is where the strength of "replaces" exceeds the evidence, though less so than in round 1.
3. *"At 10,000 the capped problem has an exact solution"* (94-95). Counter: it has one because the simulator makes the budget slack (P24). On pools where the budget binds, the exact route is a bound only. The chapter says so at 2317-2318. A reader who stops at the summary line does not see it.

What would make the headline wrong: a structured-pool dataset where the budget binds at production scale, the local search leaves its start under a cap for an implementation reason (P23a), and the converged bound at N = 625 is a few percent lower than the true V. None is demonstrated; all three are cheap to rule out.

## Summary of recommendations (advisory, in order of value per effort)

1. P23(a), (c), (d): add diagnostic counters to the capped local-search runs, run one capped N = 36 oracle, compute the cap-only LP upper bound at N = 625.
2. P20: try the lifted QP in HiGHS for V(lambda) at N = 10,000 and with caps; if it works, the chapter's biggest "not measured" disappears.
3. P21 and P22: re-run the old-construction experiment at the converged iteration count; use `ocs_quadprog()` to compute exact V at N = 625.
4. P24, P25: add the one-sentence scope conditions; optionally a small oracle series and one structured-pool sensitivity.
5. P26-P29: wording and traceability.

No finding is a correctness error in the mathematics or in an asserted number. The panel found none of the hand-checked identities wrong. The main open risks are evidential (what a stalling criterion, one simulator and one N = 36 instance can support), not computational.
