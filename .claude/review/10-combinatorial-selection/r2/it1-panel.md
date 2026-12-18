# 10-combinatorial-selection -- round 2, iteration 1, panel report (methodology focus)

Target: `book/10-combinatorial-selection.qmd` (1610 lines). Mode: `methodology-focus` of `academic-paper-reviewer`.
Findings are advisory; a separate adjudicator rules on each. IDs 10-P<n>.

## Assessment boundary

CHAPTER, NOT MANUSCRIPT. This is a bounded review of one chapter of a Quarto book. There is no abstract, novelty claim, journal-fit question, literature-coverage question or submission decision. The reviewed object is the chapter's inferential chain: (1) baselines, (2) greedy sweep on an omega grid, (3) encodings and the repair, (4) warm-started DE and its evaluation budget, (5) the bound, (6) the frontier and strategy table. What earlier chapters establish is taken from `.claude/review/THREAD.md` only (e.g. the Lagrangian bound of 09, `max_use` defined here, the soft penalty). The round-1 reports in this directory were NOT read before this view was formed. No code was executed and no frozen output was re-rendered: every number below is read from the chapter's own prose and from `R/03_de_select.R`.

## Panel-card confirmation

Skipped for the whole round, at the user's instruction (quote: "panel-card confirmation skipped for the round"). The Coverage section and the five seat cards are still recorded here.

## Coverage

| Area | Read | Not covered |
|---|---|---|
| Chapter prose and chunks, 10:1-1610 | all | numeric values of inline `r ...` expressions (not re-run) |
| `R/03_de_select.R` (`decode` 159-165, `make_fitness` 199-214, `sel_de` 252-275) | yes | `R/04_fast_metrics.R`, `R/12_search.R` internals |
| `book/data/de_constraints.csv`, `search_benchmark.csv` | no (read only as the chapter describes them) | values |
| THREAD.md | grep for the 10 and 09 entries | other chapters |

Checks that did NOT run, because the installed skill copy has no `shared/` and no `scripts/`: `scripts/check_panel_synthesis.py`, `check_acronyms.py`, `verify_panel_recommendations.py`, `audit_panel_claims.py` (reviewer claim check), `check_author_letter.py`; the bounded arithmetic recompute calculator behind the methodology seat's Phase 2E numeric extraction (p-from-statistic, GRIM, GRIMMER, n-from-df); the paper-blind Phase 1 sprint-contract schema and the typed panel-provenance artifact; `shared/references/*` (routing core, intent clarification, ground-truth isolation). Consequence: no seat commitment was made paper-blind, and no finding was machine-checked against the manuscript text. The one recompute-eligible statistic (10:943-944, t = d/se on 2 df, p from `pt`) is computed in the chapter's own chunk and was only read, not independently recomputed. All five seats ran inline in one context with full mutual visibility, so this is role separation, not independence.

## Seat cards

1. Journal-Fit Reviewer (internal EIC). Question: does the chapter state a claim it can support and scope it correctly? Verdict on scope: yes in the opening (10:41-70) and the closing summary (10:1587-1603); weaker in the strategy table and the six-step recipe (10-P6).
2. Reviewer 1, Methodology. Question: do the designs license the comparisons (DE vs greedy, warm vs cold, N-key vs line encoding)? Findings 10-P1, P2, P3, P4, P7.
3. Reviewer 2, Domain (quantitative genetics / OCS). Question: is the bound and the diversity budget used correctly? Findings 10-P5, P8.
4. Reviewer 3, Perspective (breeding practice). Question: does the recipe survive contact with a real programme? Findings 10-P6, P9.
5. Devil's Advocate. Strongest counter-argument: the chapter's headline ("DE below greedy at the chapter's budget, above it at four times that") compares a tuned-by-grid deterministic heuristic to a stochastic optimiser at confounded settings on one dataset, so it is better read as "one instance, one population-size change, one budget" than as a finding about the methods (10-P1, P2, P9). No CRITICAL issue is raised; the chapter already declares most limits, so findings below concern where the declaration and the use diverge.

## Findings

### 10-P1 (Major, design) The evaluation-budget effect is confounded with population size and seed share

10:1194-1202, 1206-1211, 1260-1264; `R/03_de_select.R:252` (`NP = 300, itermax = 2000`). The three budgets are (NP 120, itermax 250), (120, 1000), (300, 2000). Only the first two differ in a single factor. The third (the printed default) changes NP by 2.5x and itermax by 8x, and with a fixed eight seeds (10:1036; `R/03_de_select.R:264`) the share of the initial population that is warm falls from 8/120 to 8/300. The text says "changing only `NP` and `itermax`" (10:1198) and then reads the result as an effect of "evaluations" (10:1260-1264, 1591-1595). The chapter itself notes that gain from evaluations versus seeds "was not separated" (10:1271-1272) but does not name NP as a second unseparated factor. The "above in all 10 seeds at the default" verdict (10:1262-1264) therefore supports "this configuration", not "this evaluation count". A single added arm (NP = 300, itermax = 100 for 30,000 evaluations, or NP = 120, itermax = 5000) would separate the factors.

### 10-P2 (Major, inference) The "DE below greedy" thesis is a comparison against a stochastic optimiser on 10 seeds and one instance, with a deterministic comparator selected as the best of a grid

10:57-70, 1260-1264, 1442-1464. Seeds quantify optimiser variance only; the dataset (simulation seed 1, N = 625) is a single draw, so "above in 10 of 10 seeds" has no between-instance dispersion and the counts 0/10/10 (asserted by `stopifnot` at 10:1234) read stronger than n = 1 instance supports. The chapter says so in the closing paragraph (10:1587-1603) and at 10:1273-1274, but the two guards that fail the render if the pattern changes (10:1234, 1393) hard-code the outcome into the document, which makes the narrative depend on a fixed simulation seed. Suggest recording, at least once, the same comparison on a second simulation seed (even at the 1% budget only), or stating in the opening paragraph that the reversal is an n = 1 instance result.

### 10-P3 (Moderate, inference) The headline gain of the "default + best greedy" arm is stated unconditionally on feasibility

10:1113-1119, 1120-1127, 1136-1141. The mean gain "above that plan" and "positive in every seed" are computed over all 20 plans, including those over the 1% budget. With a soft penalty a plan can exceed the greedy plan in index by exceeding the budget; the chapter does report the number over budget but the size of the improvement is not recomputed within budget (compare 10:1252-1253, which does condition for the budget table). The trivially true statement that a DE cannot return a worse plan than its best seed (10:1137-1138) is correctly noted, but the claim then rests on the over-budget plans being few. Report the improvement restricted to within-budget plans, as 10:1252 already does for the budget table.

### 10-P4 (Moderate, design) The cold/warm ablation is unpaired by construction and tested with a variance-ratio F test

10:1021-1030, 1100-1105, 1133-1135. The arms do not share the random part of the initial population (admitted, 10:1026-1030), so seed-pairing is cosmetic; the standard errors of "differences by seed" understate or misstate dispersion by an unknown amount. The F test of equal variances (`var.test`, 10:1103-1104) is sensitive to non-normality and is run post hoc on 20 values per arm; the chapter does not draw a conclusion from it (10:1135-1136), which is the right reading, but quoting its p-value invites one. Suggest either dropping the p-value or replacing it with a seed-wise or bootstrap spread, and naming that "which feature of the seeds carries the effect" stays open (10:1143-1149), as already done.

### 10-P5 (Moderate, wording/logic) "Certified" bound versus "stalling criterion, not a certificate"

10:1288-1293 say the `converged` attribute is "a *stalling* criterion ... not a certificate"; 10:1327-1331 then speak of "where the bound is certified", of `bound_certified`, and of no gap "quoted" at production scale because the flag is FALSE. The stall criterion cannot certify validity (an under-converged V(lambda) is too small and the stall can occur before it is converged), so the chapter's own definition says "certified" is the wrong word. The assertion at 10:1301 (`stopifnot(attr(bound, "converged"))`) also treats the stall flag as a pass. Also unreported: whether lambda* is interior to `lam_grid` (10:1297, 1307), which governs tightness and, with the grid ending at 10^2.5, whether the printed gap is a gap to the Lagrangian minimum or to the grid edge. Suggest: reword to "stalled" throughout, and print whether lambda* is at an edge of the grid.

### 10-P6 (Moderate, scope) The strategy table and the six-step recipe generalise past the evidence

10:1543-1559, 1571-1583. Step 5 advises "an evaluation budget of the order of the printed default of `sel_de()`"; the evidence is one budget at one diversity budget at one scale and, per 10-P1, one population-size setting. Row 3 of the table recommends a greedy grid "that starts well below the crossover" and gives, at 10:1573, an instance-specific factor ("about X times below it") as general guidance, while the chapter itself states `w_crossover` was measured at one pick of one plan (10:434-437, 589-592). The caveat sits in the closing summary (10:1587-1603) but not in the numbered recipe. Suggest marking steps 4 and 5 as "on this dataset" inline.

### 10-P7 (Moderate, comparator) The claim that DE "buys the ability to hit a requested budget" is not tested against an adaptive greedy

10:595-604, 1186-1189, 1454-1456. The comparator is greedy on two fixed grids, and the chapter shows the verdict "reverses on a finer one" (10:1452-1454). The structural advantage claimed for DE (budget as interface) is not compared with the cheapest alternative that also takes the budget as an argument: bisect or secant on omega (cost a few dozen greedy calls) until the plan's alpha is as close below the budget as the plan steps allow. Since alpha(omega) is piecewise constant (10:595-602), the achievable gap is bounded by plan granularity and may be below the grid's. Without that arm, "what the DE offers is a budget as its interface" (10:68-69, 1187-1189) is a statement about the fixed grid. Also cost: wall-clock of DE versus the greedy sweep was not compared (10:1272-1273), yet the strategy table ranks "from cheapest to most expensive" (10:1542).

### 10-P8 (Minor, domain) Gap attribution and the reference sampling error

10:1312-1331. (a) "most of the DE's gap is the optimiser's" compares a gap at seed 9, 30,000 evaluations, B = 400 with the anneal gap from 3 seeds, B = 500 (acknowledged as "slightly different bound", 10:1324-1325); the logic (bound minus anneal is an upper bound on the relaxation shortfall) is sound, but the two gaps are on different gd_ref and are best presented as approximate. (b) Plans are judged over budget at the level of 1.000057% (per THREAD; the chapter reports a maximum excess at 10:1250-1251), while gd_ref itself is an estimate from B = 400 subsets with a reported sd (10:163); the sampling error of gd_ref, as a fraction of alpha_max, is not stated, so "within budget" is within budget of the estimated reference only. One sentence would do.

### 10-P9 (Minor, design) Repair bias measured on random vectors, not on the vectors the DE actually decodes

10:694-722. The bias is measured on uniform random vectors, which have about 2.8 duplicates in 60. A warm-started DE population concentrates near decoded seeds (several seeds are the same truncation plan, 10:1173-1175) and its trial vectors can carry far more collisions, so the share of repaired members landing on one B line may be much larger in the runs that matter. The chapter says "not measured" for the DE plans (10:721-722); the measurement on random vectors is therefore a lower anchor, not an estimate. Suggest saying so, and, if cheap, counting duplicates in the final populations.

### 10-P10 (Minor, inference) Interpretations stated with "usually" and "sign of"

10:1001-1006 ("the sign that the constraint is active and the penalty correctly scaled"; "usually means the opposite"), 10:874-878. These are plausible readings, not results; "correctly scaled" is not tested (the shadow price of the budget recorded in 09 is of the order 25 against `penalty = 1000`, which makes the penalty surface very steep near the boundary and is one candidate explanation for slow progress at small budgets, not examined). The three-seed non-overlapping range at 10:857-858 is the only support for the encoding comparison and is correctly flagged as a statement about one budget (10:891-892).

## What holds up (for the adjudicator)

The chapter's declared limits are numerous and mostly placed where the result is stated (10:1181-1190, 1260-1274, 1587-1603). The cached-run section is exact about what it compares and does not claim a verdict on `sel_de()` (10:807-822, 949-962). The decode arithmetic (10:637-647), the decode example (10:653-662) and the cap-feasibility argument (10:280-307) are correct as read. The Lagrangian statement of the bound (10:1278-1287) is consistent with 09 as recorded in THREAD.

## Not done

Nothing was edited. No code was run. The book, the CSVs and the round-1 reports were not read for this report.
