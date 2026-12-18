# 10b-advanced-selection, round 2, iteration 2: nature-reviewer (advisory)

Chapter: `book/10b-advanced-selection.qmd` (2583 lines, current working tree). IDs 10b-X20 onward (X1-X15 were the first pass). Findings are advisory; no file other than this report was written.

## Review setup

- **Input scope.** One chapter of a Quarto book (R package `hybdiv`), second pass after the round-2 rewrite (dense greedy sweeps, exact capped LP, warm-start tables, rewritten protocol).
- **Assessment boundary.** CHAPTER, NOT MANUSCRIPT. This is not a verdict on the book, on `hybdiv`, or on fit to any journal. Claims that rest on other chapters (`@sec-combinatorial`, `@sec-relaxation`, `@sec-ocs`) are taken as stated there and are not re-audited. The Nature-style axes are applied to the chapter's own claims only; "interdisciplinary readership" is read as "a breeder-reader who is not an optimisation specialist".
- **Shared claim summary.** (a) The problem has exploitable structure (Gram `f`, max-sum diversification, partition matroids, line collapse with an O(L) swap). (b) A swap-based local search beats a warm-started DE at equal wall-clock, and its margin over a greedy sweep depends on the sweep's density. (c) The earlier "best relaxation point inside the budget" bound is not a bound; the Lagrangian form is. (d) An outer-approximation oracle proves optimality only at N = 36. (e) At N = 10,000 the `f`-free subset runs, nothing is certified, and the capped problem has an exact b-matching LP solution. (f) A route table and protocol.
- **Visible evidence base.** The qmd (prose, chunk code, assertions, captions); cached `book/data/search_benchmark.csv`, `search_exact_gap.csv`, `search_scaling.csv` (read directly to check prose against data); `.claude/review/THREAD.md` for what chapter 10 establishes.
- **Missing materials affecting confidence.**
  - Live-chunk numbers (hill/anneal/tempering means, `tbl-advanced-dense`, warm-start tables, tiny-instance table) were NOT verified: the rendered `docs/10b-advanced-selection.html` is stale against this qmd (it still says "paired", "an earlier version of this chapter", and has different limit paragraphs), and I did not re-render. Statements below about live values are read from code and prose only.
  - Figures `search_anytime.png` and `search_scaling.png` were not viewed.
  - `regenerate.R` was not read beyond a grep, so the provenance of the cached CSVs rests on the chapter's own description.
- **Isolation statement.** I ran in one context and produced all three reports in one invocation. MUTUAL BLINDNESS IS NOT GUARANTEED. The three emphases below (R1 evidence chain and design; R2 statistics and claim moderation; R3 reproducibility, figures, readability) were fixed before drafting, and each concern is placed with one reviewer only. Overlap between reviewers cannot therefore be read as independent consensus, and the synthesis claims none.
- **Shared-file gaps in the installed copy.** `~/.agents/skills/nature-shared/` does not exist (no `core/`, no `scripts/`). The skill's `../nature-shared/core/consistency-sweep.md` was therefore not available, and no shared script ran. Consequences: (i) the formal consistency-sweep protocol did not run; I substituted a manual check of prose numbers against the three CSVs (below), which is narrower; (ii) no automated punctuation or reviewer-contract check ran (`tests/test_reviewer_instruction_contracts.py` was not executed); (iii) the domain-specific gates file has no gate for combinatorial optimisation or quantitative genetics, so none was applied beyond the 12-axis taxonomy.

## Reviewer 1 (emphasis: evidence chain and experimental design)

**Overall assessment.** The chapter is unusually candid about what it did not measure, and the round-2 additions (dense sweeps, exact capped LP, warm-start tables) removed the first-pass weaknesses. What remains is a gap between the strength of the headline comparisons and the calibration of the comparators, plus one section whose headline is confounded.

**Who would be interested, and why.** Programme managers and breeding-informatics developers choosing a selection engine under a diversity budget; optimisation people interested in a small, structured instance of max-sum diversification with a modular term.

**Major strengths.** Explicit registry of replication units (seed vs dataset); assertions that break the render when prose signs flip; the exact LP for the capped problem is a genuinely decisive calibration; the finding that four capped rows are one starting plan is correctly turned against the chapter's own table; tempering and cap results are reported against the chapter's thesis.

### Major Concerns

**10b-X20 | Major | Blocking: No | Axis: experimental-design**
- **Claim pointer.** "A swap-based local search is ahead of a warm-started DE at equal wall-clock" (lines 88-91); "reaches a higher index than both DE in less time" (1051-1053).
- **Evidence pointer.** Lines 324-339 (DE budget NP 100, itermax 300), 992-996 ("the eight seeds of `sel_de()` are ... plans over the budget or of near-zero index, so its warm start supplies no competitive plan; why the DE sits below the denser sweeps is therefore not diagnosed"), 1060-1070, 2550-2556. In `search_benchmark.csv` the book-scale `de_hybrid` mean is 1.360, below the 20-value greedy plan (1.378) that is supposed to be among its seeds' neighbours; at production, `de_hybrid` 1.446 vs `hill` 1.816.
- **Concern.** The opening sentence names the comparator "warm-started", but by the chapter's own account the warm start contributes nothing competitive at this scale, and the benchmark DE runs at 100 x 300 evaluations, below the 10 x dimension rule the chapter itself quotes (600 at n = 60; 2,000 at n = 200). At production the 0.37 index margin (about 20%) is therefore a comparison with a DE at roughly one fifteenth of its recommended population for a 200-dimensional vector. The chapter states this limit, and reports one book-scale run at the printed default, but the production DE at an adequate budget was "not run", and the summary sentence carries none of the qualifiers.
- **Why it matters.** This is the chapter's second headline result and the reason the route table sends readers to local search first.
- **Resolution test.** Run `sel_de()` and `sel_de_fast()` at production with NP at or above 10 x n (a few seeds, hours not days) and report next to the 30,000-evaluation rows; or restate the opening sentence as "ahead of a DE run at 30,000 evaluations, below its documented population size". Diagnose, or drop the word "warm-started", given line 992-994.

**10b-X21 | Major | Blocking: No | Axis: experimental-design**
- **Claim pointer.** Section "The bound was not a bound": "old_bound is below feasible_plan at all four budgets" shows the old construction invalid (1410-1416, 1447-1461).
- **Evidence pointer.** Lines 1384-1406 (12-value lambda grid, `iters = 2000`, relaxation not converged), 1461 ("a 4000-iteration relaxation that is not tested for convergence here"), and the chapter's own statement at 1534-1539 and 2335-2338 that an under-converged relaxation reports a value too small.
- **Concern.** Two mechanisms can each put `old_bound` below `feasible_plan`: the structural one the section argues (the last grid point is strictly inside the budget, so the tangent lies above it), and under-convergence of a 2,000-iteration relaxation, which the chapter says biases the value downward. The experiment as built does not separate them. The bisected point (4,000 iterations, index 1.5373 at alpha 0.992%) shows the relaxation can exceed the plan, but that is a different, un-converged computation. The argument from the tangent is sound in principle, so the conclusion is probably right; the demonstration is confounded, in a section whose title is a strong claim.
- **Resolution test.** Recompute the four-row table with the doubling-to-stall relaxation used by `ocs_bound()`, so each grid point is converged, and show `old_valid` is still FALSE; or soften the title and say the experiment is consistent with, not proof of, invalidity.

**10b-X22 | Major | Blocking: No | Axis: mechanism-evidence / claim-moderation**
- **Claim pointer.** "Under a cap the search routes mostly return their starting plan"; "This is a result against the chapter's thesis that the swap neighbourhood is the better engine" (90-91, 642-644).
- **Evidence pointer.** Lines 620-644: `hill` returns its start in the stated share of 20 runs from both starts; two candidate causes (20-attempt entrant rule; budget already binding at the start, `ws_tab$start_alpha_pct[3]`) are listed as "not tested".
- **Concern.** The two candidate causes are cheap to separate (count accepted, rejected-by-cap and rejected-by-budget proposals; raise the attempt limit), and the difference matters. If the driver cannot leave a start that is both cap-bound and budget-bound, that is a property of the penalty design (violations are penalised at slope 500), not of the swap neighbourhood, and the sentence "result against the chapter's thesis" overstates what a defect-or-property-ambiguous result shows. The same ambiguity underlies the production reading that four capped routes equal capped truncation (2229-2358).
- **Resolution test.** Log proposal outcomes for one capped run, vary the attempt limit once, and report which cause holds; or label the result "undiagnosed, possibly an implementation limit".

### Minor Comments

**10b-X23 | Minor | Axis: experimental-design.** Affected element: protocol step 5 and the table row "You need to know whether to keep optimising" (2522-2533, 2471). Evidence: 1885-1900, one instance (N = 36, n = 8, 6 + 6 lines, seed 5), three budgets that share one dataset, no cap. Issue: the sentence "on the tiny instance the whole gap ... was the second, so a large gap is not by itself a reason to search longer" is advice for N = 625 and 10,000 built on one 36-candidate dataset; the text at 1896-1900 correctly limits it, the protocol drops the limit. The relative size of an integrality gap plausibly depends on n and on whether f is dense enough that fractional contributions are near-feasible. Required correction: carry the "one instance, N = 36" qualifier into step 5 and the route table, or add a small family of tiny instances (several seeds, n = 8 to 12) to show the gap's spread.

**10b-X24 | Minor | Axis: claim-moderation.** Affected element: "the schedule is a second-order choice" (763-766) and protocol "otherwise the least consequential choice in this list" (2517-2521). Evidence: the chapter's own `tbl-advanced-ls-vs-de` (1044-1046) prints a schedule spread at production; from `search_benchmark.csv` the production means are hill 1.816, anneal 1.814, tempering 1.689, a spread of 0.127 (7%), against 0.014 at book scale. Issue: the 20-seed panel is book scale only and the production spread is an order of magnitude larger and driven by tempering. Required correction: scope "second-order" to book scale and to hill versus anneal.

## Reviewer 2 (emphasis: statistics and claim moderation)

**Overall assessment.** Statistical hygiene is well above the norm for a methods chapter: seeds are labelled as optimiser replication, unpaired differences are not called paired, "tie" is defined as a convention. The residual issue is that the LS-over-greedy margin is small and its noise floor is not shown.

**Who would be interested.** Readers who need to know whether to spend CPU on a search or on a denser greedy grid.

**Major strengths.** Honest standard errors with the seed's non-coupling stated (lines 24-35, 663-667); the 20-seed rerun that overturns the three-seed hill-minus-anneal gap (747-750); the asserted signs (926-930).

### Major Concerns

**10b-X25 | Major | Blocking: No | Axis: statistical-rigor**
- **Claim pointer.** "The local search is ahead of the densest sweep by a small margin at a fraction of its time" (982-984); route table row for a sparse omega grid (2456-2465).
- **Evidence pointer.** Lines 940-996: hill mean 30,000 moves against the 5,000-value greedy plan (the margin is roughly 0.006 index units, about 0.4%, by the cross-chapter value 1.5177 that line 845 asserts for the 5,000-value sweep and the hill mean of about 1.524 in the first-pass text); `gd_se` printed at 18 and 986-987; hill plans over budget counted at 959-962; the sweep range was "read off this dataset" (987-988).
- **Concern.** (i) The greedy value is the maximum over 5,000 plans scored and filtered on the same B = 400 reference that defines feasibility, so it is selected on that reference's noise; the local search optimises against it too, so both are conditional on the same draw, but the margin is never shown to exceed the effect of re-drawing `gd_ref`. (ii) The hill mean includes plans that exceed the budget by construction (penalised, not forbidden); the within-budget mean is quoted as a robustness note, which is good, but the headline percentage in the table and route row uses the all-plan mean. (iii) The sweep's range was tuned on the same dataset. With a margin of a few thousandths, these three are of the same order.
- **Resolution test.** Rescore the 5,000-value best plan, the 20 hill plans and the DE plans on an independent, larger reference draw (B = 2,000 or more) and report the margin and the budget violations again; quote the within-budget hill mean in the route row.

**10b-X26 | Major | Blocking: No | Axis: statistical-rigor**
- **Claim pointer.** "At these budgets the swap-based local search reaches a higher index than both DE ... by a margin larger than the spread among its own schedules" (1051-1053), with s.e. from three seeds (1039-1043, 1181-1188, 2553-2556).
- **Evidence pointer.** `tbl-advanced-ls-vs-de`, `tbl-advanced-de-pair`; bench file has seeds 1-3 only, one dataset per scale.
- **Concern.** A standard error computed from n = 3 has two degrees of freedom; "s.e. 0.009" is itself uncertain by a large factor, and the chapter's own earlier lesson (the 3-seed hill-minus-anneal difference of about 6 thousandths that 20 seeds did not repeat, 747-750) applies to the DE contrasts. The hill-minus-DE margins are large enough to survive that, but the production `sel_de()` minus `sel_de_fast()` contrast is quoted with an s.e. and then correctly described as "not resolved by three seeds", so the same table mixes resolved and unresolved rows under one format.
- **Resolution test.** Report the three per-seed values (or range) in these tables instead of s.e. and a mean, or run 10 seeds for the DE arms, which are the cheap-to-run side at book scale.

### Minor Comments

**10b-X27 | Minor | Axis: claim-moderation.** Affected element: lines 341-364 ("What lazy greedy would not buy"). Evidence: "I expect it to buy little ... I did not time a lazy variant"; the 5,000-sweep cost at production is an extrapolation (362-364). Issue: a whole section asserts a negative on an untimed variant while a lazy greedy is a short implementation; the later route row recommends a 5,000-value sweep whose production cost is unmeasured (2496-2497). Required correction: time the sweep at production (about a minute per the chapter's own per-plan cost) and either time a lazy variant or shrink the section to one sentence.

**10b-X28 | Minor | Axis: statistical-rigor.** Affected element: the budget-versus-realised comparison at line 725-727 ("the constraint is binding and the search is spending the diversity it was allowed"). Evidence: `tbl-advanced-ls-realised` reports mean alpha_pct; the dense table shows some hill/anneal plans above 1%. Issue: a mean near 1% mixes feasible and over-budget plans; "binding" is not shown per plan. Required correction: add the count over budget to `tbl-advanced-ls-realised` (it is already computed for `tbl-advanced-dense`).

## Reviewer 3 (emphasis: reproducibility, figures and tables, readability for non-specialists)

**Overall assessment.** Reproducibility is strong in mechanism (data rebuilt at line level and anchored to cached rows, assertions on every typed number) and the cache/live distinction is declared in the opening conventions. Weaknesses are scale-dependence of the evidence base, a few hard-coded literals, and density of the exposition for a breeder-reader.

**Who would be interested.** Maintainers of the book who must re-render; readers who will run the downloaded script.

**Major strengths.** `stopifnot` guards that make prose and table agree; the explicit list of what the chapter measured and did not (2538-2561); the production dataset reconstruction checked against cached capped rows to 1e-6 (2247-2286).

### Major Concerns

**10b-X29 | Major | Blocking: No | Axis: data-resource-quality / reproducibility**
- **Claim pointer.** The production-scale results ("Scaling to 200 of 10,000", 1923-2358) and the statement that nothing at N = 10,000 is certified.
- **Evidence pointer.** Lines 2329-2358 and `search_benchmark.csv` (`bound_certified` FALSE at production, gaps NA); the explanation "the step size ... grows with N" is "not tested by running more doublings" (2333-2338).
- **Concern.** For the uncapped production rows the chapter has no calibration of any kind: no gap, no optimum, and the only greedy comparator is the 20-value sweep that the chapter itself shows is a weak baseline (1003-1010). Index orderings there (hill 1.816, ocs_round 1.789, tempering 1.689, de_hybrid 1.446 in the CSV) are comparisons among heuristics. The reason the bound fails is offered as a hypothesis that one extra doubling (the 0.745 GiB `f` fits in memory, as the chapter itself forms it) would test. Leaving a cheap test undone in the section whose job is to say what scales weakens "nothing is certified" from a finding to an unexplained outcome.
- **Resolution test.** Run `ocs_bound(max_doublings = ...)` at production until it stalls or report the iteration count and wall-clock at which it does not; if it converges, report the gaps the benchmark withheld, with the converged-only rule intact.

### Minor Comments

**10b-X30 | Minor | Axis: figures-and-tables / reproducibility.** Affected element: the caption of `tbl-advanced-benchmark-production` (2143). Evidence: it hard-codes "tempering seeds 1 and 3, de_lines seed 2", while the opening (310-311) computes the same list and a `stopifnot(nrow(over) == 3, all(over$scale == "production"))` guards it (21). CSV check: the three over-budget rows are exactly those, so the text is correct today. Issue: the caption cannot follow a regenerated file. Required correction: inline-compute it as at line 310.

**10b-X31 | Minor | Axis: reproducibility.** Affected element: whole chapter versus the committed `docs/`. Evidence: `docs/10b-advanced-selection.html` text differs from this qmd (for example "paired over the 20 seeds", "an earlier version of this chapter read", and a different DE limit paragraph), and the qmd carries uncommitted modifications. Issue: if the freeze is stale, any number I could not verify live (see Missing materials) may not match the published page. Required correction: re-render and re-run the sweep of the sort `CLAUDE.md` prescribes before this chapter is signed off, and re-check the assertions that depend on the cached files.

**10b-X32 | Minor | Axis: figures-and-tables.** Affected element: `tbl-advanced-scaling` and the text at 1997-2003 ("a factor of ... between N = 1,600 and N = 3,600, which I did not diagnose"). Evidence from the CSV: `us_hybrid` rises from 7.72 to 39.92 (5.17x) while `n_sel` rises from 32 to 72, whose square ratio is 5.06; the neighbouring steps (3,600 to 6,400, 6,400 to 10,000) rise 1.96x and 1.69x against square ratios of 3.16 and 2.44. Issue: the jump is of the size an n-squared law would give at that step only, so a cache or memory-layout effect of `f[idx, idx]` crossing a size threshold is as plausible as pure n-squared growth; N and `n_sel` are confounded by design (acknowledged in the caption), so the data cannot say. Required correction: add one timing sweep at fixed `n_sel` (for example 72) over N, which costs seconds, and drop "not diagnosed".

**10b-X33 | Minor | Axis: claim-moderation.** Affected element: "The line encoding is slower per evaluation" (458-462) and the closing "more, not less" (2564-2569). Evidence: CSV ratio line/hybrid across the five timed sizes is 2.7, 4.7, 2.1, 1.9, 1.3 (N = 400 to 10,000), falling over the last four; N = 22,500 has no timing (1961, 1925). Issue: the statement is true across the measured range but the trend toward parity is not mentioned, and a reader will extrapolate it either way. Required correction: say "at N up to 10,000 and n up to 200" and note the ratio's decline.

**10b-X34 | Minor | Axis: writing-clarity.** Affected element: opening (58-98) and the density of "Interpretation, and what limits it" paragraphs throughout. Issue: the opening is a single paragraph with about ten forward `@sec-` references and several undefined terms (PTAS, negative type, matroid, outer approximation are defined later or by citation only); the many "was not tested / not measured / not diagnosed" statements (I count more than twenty) are scattered, with the summary at 2538-2561 listing only part of them. A breeder-reader cannot tell which untested items matter for the recommendation. Required correction: one short table of "untested and what it would change" (cap causes X22, DE budget X20, production bound X29, lazy greedy X27, tempering ladder), and move the matroid/PTAS material in "Three facts" behind a sentence stating what it changes in practice, as the callout at 271-284 already does for some.

**10b-X35 | Minor | Axis: reproducibility.** Affected element: `index_from_lines` (2247-2256). Evidence: it replays `simulate_data()`'s random stream with `set.seed(cfg$seed + 99)` and a hard-coded correlation matrix; the anchors are the book-scale equality (2256) and equality of capped-truncation index and alpha with the cached production rows (2269-2270). Issue: the anchors are strong for the capped plans but would not catch drift that leaves capped truncation unchanged while changing the rest of the index vector; the exact LP optimum depends on the whole vector. Required correction: add one more anchor, for example the index of the cached `greedy_cap` plan or the vector's mean and variance of top-200 values, or read the line-level index from the package function if one exists.

## Technical-concern taxonomy coverage (all reviewers, advisory)

novelty-significance: applicable, chapter is explicit that no prior-literature screen was run (217-220). mechanism-evidence: applicable (X22, X21). experimental-design: applicable (X20, X21, X23). statistical-rigor: applicable (X25, X26, X28). reproducibility: applicable (X29, X30, X31, X35). clinical-validity, ethical-governance: not applicable. data-resource-quality: applicable (X29). figures-and-tables: applicable (X32, X30). writing-clarity: applicable (X34). claim-moderation: applicable (X24, X27, X33). causal-vs-correlative: not applicable.

## Forensic consistency audit (post-review editorial pass, separate from the reports)

Run manually against the three CSVs and the chapter's arithmetic (the shared consistency-sweep protocol did not run).

| Check | Status | Note |
|---|---|---|
| Over-budget production rows: 3 rows, tempering seeds 1 and 3, de_lines seed 2 (310-311, 2143) | passed | matches CSV (alpha 0.0100005, 0.0100114, 0.0100004) |
| Oracle table: tiny cuts 20 to 73, book cuts 4 at both budgets, book gap 10.1% (1820-1830) | passed | CSV cuts 40, 73, 20; 4, 4; gap 10.09% |
| Lagrangian gap of the book plan, 1.7% (1834) | passed | (1.5543 - 1.528) / 1.5543 = 1.69% |
| `hill` minus `de_hybrid` 0.168 book, 0.37 production | passed | from CSV: 1.527 - 1.360, 1.816 - 1.446 |
| `de_hybrid` minus `de_lines` uncapped book 0.30 larger than 0.168 (1190-1193) | passed | 1.360 - 1.059 = 0.301 |
| Scaling growth 20x (hybrid), 9.4x (lines), swap 2.7 to 4.2 us (caption 1959) | passed | 132.19 / 6.57 = 20.1; 168.75 / 17.91 = 9.42 |
| Caps: default ceiling(2n/L) + 1 = 4 and benchmark ceiling(4n/L) = 5 at n = 60, L = 50 (1142-1143) | passed | arithmetic checked |
| Capped production rows all 1.1223 with greedy_cap 1.1225, alpha 0.0031 | passed | CSV; consistent with "tie within 0.001" |
| Production greedy 20-value alpha 0.23%, "steps over most of the budget" (1003-1005) | passed | CSV alpha 0.002267 |
| Hybrid-route jump 1,600 to 3,600 | aggregation_ambiguity | see X32; N and n_sel move together |
| Live-chunk values (dense table, warm-start, tiny table, ls-modes) | not_assessable | not re-rendered; docs HTML stale (X31) |
| Cached CSV provenance (`regenerate.R search`, about 15 min) | provenance_gap (unverified here) | chapter describes it; script not audited |
| DPP monotonicity argument (2403-2407) | passed | Schur-complement reasoning is correct for `I + beta f` with PSD `f`; eigenvalue assertion at 2419-2421 |
| Fisher et al. 1/(p+1) with p = 3 and the hypotheses stated (366-386) | passed | chapter correctly says the guarantees are for a different, monotone objective |

No confirmed internal arithmetic error was found in the parts I could check.

## Cross-review synthesis (post-review; not shown to reviewers)

Reviewer independence was not achieved (one context), so no item below is a "consensus" in the skill's sense; overlap is listed only as a pointer.

- **Consensus strengths (shared-context, not independent).** Replication units are named; untested causes are labelled; assertions tie prose to data; the exact capped LP and the "four rows are one start" diagnosis are decisive and correctly used against the chapter's own table.
- **Consensus blocking concerns.** None. No concern prevents the chapter's case, because the chapter already narrows each claim in the body; the issues are that the summary sentences and the protocol drop those narrowings.
- **Other major concerns (all non-blocking).**
  1. X20 DE comparator under-resourced and not warm-started in effect, at the scale where the margin is biggest.
  2. X21 old-bound demonstration confounded with under-convergence.
  3. X22 capped local-search result undiagnosed (property of the swap versus a driver limit).
  4. X25 LS-over-greedy margin has no noise floor against the reference draw.
  5. X26 three-seed s.e. mixed with unresolved contrasts.
  6. X29 production uncapped rows carry no calibration and the bound's failure explanation is untested.
- **Where emphasis differs.** R1 weights comparator calibration (X20, X21, X22); R2 weights the size of the margins (X25, X26); R3 weights what a re-renderer can verify (X29, X31, X32). X20 and X29 touch the same production-scale gap from different sides.
- **Forensic findings.** See the audit table; one aggregation ambiguity (X32), one stale-render caveat (X31), no confirmed errors.
- **Minor revision checklist.** X23, X24, X27, X28, X30, X31, X32, X33, X34, X35.
- **Broad-interest readout.** Useful and honest as a worked case of "name the structure", with a durable lesson (the bound that was not a bound). Demonstrated: the Lagrangian bound's validity argument, the exact capped solution, the N = 36 optimality. Potentially interesting but not demonstrated: local-search superiority at production, and any statement about the line encoding's effect on index.
- **Most important issues to resolve before the chapter's case is fully established.** (1) Run or concede the DE at its documented budget at production (X20). (2) Make the old-bound refutation converged (X21). (3) Give the 0.4% margin a noise floor on an independent reference (X25). (4) Test the one-doubling hypothesis at N = 10,000 and diagnose the capped no-move result (X29, X22). (5) Re-render so the live numbers can be checked (X31).

## Risk / unsupported claims

- "Ahead of a warm-started DE" (88-91) is supported only for a DE at 30,000 evaluations whose warm start the chapter says supplies no competitive plan (X20).
- "Schedule is a second-order choice" is supported at book scale only (X24).
- "The line encoding is slower per evaluation" holds in the measured range with a narrowing ratio (X33).
- The gap-interpretation advice rests on one N = 36 instance (X23).
- Not assessable from the supplied material: live-chunk values, the two PNG figures, the cached files' regeneration script, and any claim about other datasets (the chapter itself says one dataset per scale).
