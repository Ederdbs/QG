# Round 2, iteration 1: nature-reviewer, chapter 10 (combinatorial selection)

Advisory only. A separate adjudicator rules on each finding. Line numbers refer to
`book/10-combinatorial-selection.qmd` in the working tree (review-round2, uncommitted).

## Review setup

- **Input scope**: one Quarto chapter (1610 lines), `book/10-combinatorial-selection.qmd`.
- **Assessment boundary**: CHAPTER, NOT MANUSCRIPT. This is a bounded review of one chapter of a book. I did not assess the book as a whole, the package code beyond what the chapter prints, or the other chapters. Nature-style "originality" and "broad interest" are read as significance to the book's readers, not as journal fit. No claim is made about fit to any journal.
- **Evidence base**: the chapter text and its executable chunks. I re-ran the chapter's own setup (book scale, seed 1, n = 60) for four numbers: capped-truncation alpha = 0.326%; index spread 6.056 vs theta spread 3.29e-4 (ratio 5.4e-5); the seed-9 DE plan alpha = 0.9775%, index 1.330; Lagrangian bound 1.553 with lambda* = 68.1 (interior to the 1 to 316 grid). I did not read the cached CSVs directly beyond what the chunks print, and I did not re-run the 20-seed ablation, the budget sweep or the frontier.
- **Used only as a record of what earlier chapters establish**: `.claude/review/THREAD.md` (not read in depth). Round-1 reports were not read.
- **Reviewer isolation**: NOT GUARANTEED. I could not launch three isolated invocations from inside this subagent. The three emphasis lenses below (validity and statistics; reproducibility and provenance; significance and readability) were written in one context, in sequence. Treat them as three lenses of one reviewer, not as mutually blind reports. Overlap between them is therefore not evidence of independent agreement. IDs are consolidated as 10-X<n>.
- **Checks that did not run**: the installed skill lacks the `../nature-shared/` tree (`core/consistency-sweep.md` and the other shared files) and any `scripts/` directory. So the shared consistency-sweep checks (headline counts vs Methods, one metric at two precisions, superlatives against the paper's own table, overlapping-error-bar advantages) did not run from the shared definition. I substituted a manual pass using `references/forensic-consistency-audit.md` (present locally); it is described under Forensic findings and is narrower than the shared sweep. No domain gate in `domain-specific-review-gates.md` covers quantitative genetics or optimisation benchmarks, so none was applied.
- **Missing materials affecting confidence**: `de_constraints.csv` has no producer in the repository (lines 811-815); the rendered tables (frontier, budget, warm-start) were not inspected as rendered output, so statements that depend on printed values (for example which seeds are over budget) are assessed from the code, not from the numbers.

## Shared claim summary

The chapter claims, for one simulated dataset (N = 625, n = 60): (i) capped truncation meets a 1% diversity budget by counting alone (lines 351-359); (ii) a greedy sweep is only informative on a grid that straddles a measured crossover, and round-number grids collapse to truncation (lines 413-493); (iii) at 18,000 to 30,000 evaluations `sel_de()` is below the best feasible fine-grid greedy plan at all five budgets, but at 120,000 and at the printed default it is above it at the 1% budget (lines 57-70, 1260-1264, 1587-1598); (iv) the default warm start is worth a measured amount over a cold start at 30,000 evaluations (lines 1094-1149); (v) a cached external run cannot show that an N-key encoding is infeasible (lines 809-962).

## Strengths (all three lenses)

- The chapter is unusually self-limiting. Almost every claim carries its budget, scale, seed count and what was not run (lines 57-70, 1260-1274, 1587-1603). This is the main reason I raise no blocking concern.
- Structural claims are backed by executable guards: `stopifnot` on the greedy collapse (208), on capped-feasibility failure rate (299-306), on the pool-balance identity (796), on the budget table against the warm-start table (1216-1217), on the frontier verdict (1393), on the capped-cell zero spread (1506).
- Numbers I spot-checked hold: the "four orders of magnitude" claim at line 421 (measured ratio 5.4e-5), the "capped plan feasible at 1% while truncation is not" at lines 358-359 (0.326% vs a truncation alpha above 1%), and "just inside the budget" at line 1001 (0.9775%).
- The earlier-retracted bound construction is handled correctly (lines 1276-1331): `lambda*` is interior, `converged` is asserted, and the gap is not quoted where uncertified.

## Major Concerns

### 10-X1 (Major, Blocking: No). Soft-constraint plans are compared with feasible greedy plans, and the summary reports the mean over all seeds

- **Axis**: statistical-rigor / claim-moderation.
- **Claim pointer**: "at the 1% diversity budget ... the DE's mean index is above the best fine greedy plan at 120,000 evaluations and at the printed default" (lines 1591-1594; also 1260-1264, 1553-1558).
- **Evidence pointer**: the `de-budget` chunk computes `above fine greedy` as `d$index > gf_best` with no feasibility filter (line 1225) and asserts `c(0, 10, 10)` on it (line 1234). The feasibility-adjusted column exists (1228) but the strategy table and the closing summary quote the unadjusted mean. The `sel_de()` constraint is a penalty (lines 978-981), and the frontier shows plans exceeding budget (1430-1434). `gf_best` is a plan whose own alpha is within budget (455-458).
- **Concern**: an infeasible plan can exceed a feasible one in index simply by spending more diversity than allowed. The mean index over 10 seeds, which includes any over-budget plans, is then compared with a feasible greedy ceiling. The chapter does report within-budget counts (1252-1253) and the maximum excess (1251), so the problem is partly disclosed, but the headline sentences and the strategy table row (1553-1558) carry the unadjusted comparison. I could not see the rendered counts, so I do not know whether the reversal survives the feasibility filter at 120,000 evaluations.
- **Why it matters**: the reversal at larger budgets is the chapter's one result that changes a recommendation (step 5, lines 1577-1583). If part of it is constraint slack, the advice to run `sel_de()` at that budget is weaker than stated.
- **Resolution test**: state the reversal on the feasibility-filtered column (index of within-budget plans only, or index after repairing every returned plan to alpha <= alpha_max), in the strategy table and the closing summary as well as in the Result paragraph. If the filtered claim fails, narrow the sentence at lines 1591-1594.

### 10-X2 (Major, Blocking: No). The DE-versus-greedy comparison is made on evaluations, not on cost, against a comparator tuned by grid choice

- **Axis**: experimental-design / claim-moderation.
- **Claim pointer**: "a fine greedy sweep reaches a higher index than `sel_de()` at each of five budgets"; "the DE buys the ability to hit a requested budget, not a better plan than a fine greedy sweep" (lines 1454-1457, 1587-1591).
- **Evidence pointer**: lines 1272-1273 concede that wall-clock of a DE run "was not compared here with that of the greedy sweep"; the best greedy plan is chosen post hoc as the best feasible point of a 60-value grid that the chapter itself shows moves the verdict (1452-1454, 1463-1464); the budget table gives seconds per DE run only (1256-1258).
- **Concern**: "greedy beats DE" and "DE beats greedy at 4x budget" are each statements about one grid and one evaluation count. The grid is a free parameter whose density is chosen by the author; a 60-point sweep costs 60 greedy runs, whose cost is never reported next to the DE's. Neither a cost-matched nor an interface-matched (given only alpha_max) comparison is shown. The chapter says this in prose (1260-1274) but then issues a ranked recommendation in the order-of-operations list (1571-1583).
- **Why it matters**: the practical question the chapter exists to answer is which method to use for a given effort. Evaluation count alone does not answer it.
- **Resolution test**: add the wall-clock of the 60-value and 20-value greedy sweeps beside the DE seconds in `tbl-combinatorial-budget`, or state in step 4/5 that no cost-matched comparison was made and drop the ordering as a recommendation.

### 10-X3 (Major, Blocking: No). About 150 lines interpret a cached external run that cannot be reproduced, whose key parameters are unrecorded, and which tests neither package route

- **Axis**: reproducibility / data-resource-quality.
- **Claim pointer**: "one random key per hybrid reaches far less than one weight per line under four restrictions" (lines 957-962; interpretation 854-905).
- **Evidence pointer**: `de_constraints.csv` has "no producer in this repository" (811-813); n, NP, iterations and penalty multiplier are not recorded (821-822, 889-890); candidate-set size is inferred as 60 + 60 lines from N = 3600 (801-803); limits of the run are reconstructed from another chapter because "the file records outcomes, not limits" (767); three seeds, range-only (827, 904); the penalty-equals-repair identity is unexplained and a mechanism is conjectured without test (894-900); neither arm is `sel_de()` (816-817).
- **Concern**: the chapter handles this honestly, and the final blockquote is carefully narrowed. Still, a section that cannot be re-run, cannot be parameterised, and reports "non-overlapping seed ranges" from n = 3 (857-858) occupies a large share of the encoding discussion and sets up the claim that the N-key encoding is "under-powered by construction" (891-892), which is itself derived from an unrecorded NP via a help-page rule of thumb.
- **Why it matters**: provenance gap in a section that a reader will otherwise treat as an experiment. The reproducible benchmark that actually answers the question is in the next chapter, and the table at 913-928 is regenerable here.
- **Resolution test**: either shorten the cached-run discussion to the narrow statement already made at lines 957-962 and move the detail to a clearly marked provenance note, or regenerate `de_constraints.csv` in-repo. Do not retain the "under-powered by construction" sentence unless NP is known.

## Minor Comments

### 10-X4 (Minor). Warm-start ablation: arms differ in more than the feature named, and "improves on greedy" is not feasibility-adjusted

- **Axis**: experimental-design.
- **Affected element**: lines 1021-1031, 1136-1149, `tbl-combinatorial-warm`.
- **Evidence pointer**: the cold arm seeds a single random plan while other arms overwrite up to 9 rows (1038-1042, 1045); the chapter notes pairing by seed removes no variance (1027-1030) and that no arm varies the number of truncation copies (1146-1149). The sentence that the DE "can improve on a greedy plan when that plan is among its seeds ... positive in every seed" (1136-1140) is followed by a count of over-budget plans, so part of the improvement may be violation.
- **Issue**: the ablation cannot identify what carries the warm-start effect, which the chapter says, and the improvement-over-greedy statistic is not restricted to feasible plans.
- **Required correction**: report the improvement over best greedy on within-budget plans only (same remedy as 10-X1), and keep the "not identified" wording.

### 10-X5 (Minor). Inference from three seeds and from a variance-ratio test on non-normal data

- **Axis**: statistical-rigor.
- **Affected element**: lines 940-948 (t on 2 d.f.), 1101-1104 (`var.test`).
- **Evidence pointer**: `var.test` assumes normality and is notoriously sensitive to its violation; the preceding table shows the index distributions are bounded and skewed by penalty effects (not inspected rendered). The 2-d.f. t-test at 943-944 is itself hedged ("not resolved by three seeds").
- **Issue**: a p-value from a variance-ratio test is reported on 20 bounded-outcome seeds; the chapter then correctly declines to claim reduced spread (1135-1136), so the test adds little.
- **Required correction**: drop the p-value, or replace by a rank-based or bootstrap interval for the standard-deviation ratio.

### 10-X6 (Minor). Gap decomposition mixes sources

- **Axis**: claim-moderation.
- **Affected element**: lines 1312-1331.
- **Evidence pointer**: the DE gap uses this chapter's bound (B = 400); the annealing gap is the benchmark's 3-seed value against its own bound (B = 500), as the text admits (1323-1325). The conclusion "most of the DE's gap is the optimiser's" is stated without a number for either gap in the prose.
- **Issue**: two bounds of different reference construction are used to apportion one gap.
- **Required correction**: compute the annealing plan's gap against this chapter's own bound, or put both numbers in the sentence and say the apportionment is approximate.

### 10-X7 (Minor). Two narrative claims have no executable guard

- **Axis**: reproducibility.
- **Affected element**: lines 358-359 and 1001-1002.
- **Evidence pointer**: both claims verified true in my re-run (capped alpha 0.326%; seed-9 DE alpha 0.9775%) but neither is asserted, unlike the other structural claims listed above. Line 1001 ("sits just inside the budget") is also a statement about one seed, while the frontier shows other runs exceed budget (1430-1434).
- **Issue**: the chapter's own convention (assert what the prose claims) is not applied here, so the claims could silently go stale on re-execution.
- **Required correction**: add `stopifnot(alpha_loss(sels$trunc_cap, ...) <= alpha_max, alpha_loss(de_idx, ...) <= alpha_max)` or soften line 1001 to "for this seed".

### 10-X8 (Minor). Practical size of the index differences is never stated

- **Axis**: significance / claim-moderation.
- **Affected element**: assumption 2 (lines 98-105), the comparisons at 1244-1262 and 1442-1464.
- **Evidence pointer**: index is computed from known effects, "not a prediction" (98-102); differences between methods are reported in index s.d. with no reference to a size that would matter under prediction error (the chapter points to another section for the error scenario but does not use it).
- **Issue**: the DE-versus-greedy gaps are likely small relative to any realistic estimation error, which would make the ranking of methods immaterial in practice. This is a significance statement the reader needs.
- **Required correction**: add one sentence placing the gaps on a scale (for example against the spread of the greedy frontier, or against the error scenario of the later section).

### 10-X9 (Minor). Readability for non-specialists

- **Axis**: writing-clarity.
- **Affected element**: introduction (lines 41-70), scale paragraph (116-132), first-person hedges (622-623, 1012, 1016, 1149-1155).
- **Evidence pointer**: the introduction carries about ten numbers and a nested chain of conditions before the first example; five distinct "scales" are defined before the reader meets the problem; sentences such as "I did not test the 0/1 form" and "I did not rerun it" recur.
- **Issue**: the honesty is valuable but the density makes the central result hard to find. A reader who wants the decision rule must reach line 1562.
- **Required correction**: move the ordered decision list (1562-1585) or a two-sentence version of it to the opening; keep limits where measured.

## Technical failings to address before the case is fully established

10-X1 and 10-X2 (neither blocking). Nothing in the chapter is blocked, because every claim is already narrowed to what was run; the remaining risk is that the closing summary and strategy table read more strongly than the filtered, cost-matched evidence would.

## Assessment against Nature-style axes (read as chapter-level)

- **Originality**: the measured crossover of the greedy index weight and the grid trap are a useful, specific contribution; the encoding discussion adds little beyond the next chapter.
- **Scientific importance**: moderate, for breeders choosing a selection routine; limited by the one-dataset, index-as-truth setting (10-X8).
- **Interdisciplinary readership**: limited; the chapter assumes the earlier machinery.
- **Technical soundness**: good, with the specific gaps 10-X1 to 10-X3.
- **Readability**: adequate for specialists, heavy for others (10-X9).

## Forensic consistency findings (manual pass; shared sweep unavailable)

- **Confirmed internal error**: none found.
- **Passed**: 'four orders of magnitude' (line 421); capped plan feasible at 1% (358); seed-9 DE alpha 0.9775% inside budget (1001); Lagrangian `lambda*` interior and `converged` asserted (1301); stopifnot identity of the 10-seed budget table with the 20-seed warm-start table (1216-1217); the table-versus-text counts for frontier (1393, 1430-1450) are computed inline, not hard-coded.
- **Aggregation ambiguity**: "the DE's mean index is above ..." (1591-1594) aggregates over seeds including over-budget plans (see 10-X1). The "standard deviation 0" capped cells (947-948, 1506) are real but the chapter says it did not examine why three seeds agree exactly; this could indicate a deterministic route or a seeding artefact. Flagged as unresolved, not an error.
- **Provenance gap**: `de_constraints.csv` (10-X3); also the limits of that run (line 767).
- **Suspected duplication**: `de_hybrid_cap` equals `tempering_cap` and `de_lines_cap` equals `ocs_round_cap` to four decimals (1507-1512, 1525-1527). The chapter asserts it but offers no explanation; two independent optimisers returning identical plan values is plausible only if both reach the same optimum of a cap-bound problem. Unresolved input needed from the author.
- **Not assessable**: rendered table values and the 20-seed and 10-seed results, which I did not re-run.

## Cross-lens notes (emphasis, not independent consensus)

All three lenses point to the same single risk, the strength of the closing recommendation relative to the evidence. This is shared-context agreement and is not counted as consensus.

## Risk / unsupported claims

- The reversal "DE passes fine greedy at 120,000 evaluations" is unsupported as stated until feasibility-filtered (10-X1).
- "Under-powered by construction" for the N-key arm (891-892) rests on an unrecorded NP.
- The apportionment of the DE gap between optimiser and relaxation (1325-1326) rests on mismatched references.
