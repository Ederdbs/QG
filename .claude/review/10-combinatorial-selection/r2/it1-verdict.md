# Chapter 10 (book/10-combinatorial-selection.qmd, 1610 lines) -- ROUND 2, iteration 1, verdict

VERDICT: REJECTED

Working tree = HEAD for the qmd and for R/03_de_select.R (`git status --short` empty for both). Round 1 ended OPEN on 10-D19; the user arbitration owed there was owed only because round 1 hit its iteration cap. I rule 10-D19 below on evidence and close it as a factual matter (the sentence is wrong; the repair is the author's). Highest round-1 IDs were D19 and M19, so new IDs start at 10-D20 and 10-M20. Locators are the working-tree lines.

## PREVIOUS IDS

- 10-D19 -- OPEN -- ruled upheld on my own experiment (below); no user arbitration needed any more; the text at 10:489-493 is unchanged.
- 10-M5 -- OPEN -- process only (tracked " 2" duplicates, render batch); a close-step task, not a content failure (see "Process and owed" below).
- 10-M19 -- OPEN -- extended by the fresh-seed evidence (R26): the "all 10 seeds" sentence is seed-specific and omits the over-budget plan.
- All other round-1 IDs (D1-D18, M1-M4, M6-M18) were closed at it3 and are not re-raised.

## DISQUALIFYING FAILURES

### 10-D19 [criteria 5, 3] 10:489-493 -- the omega grid `sel_de()` hard-codes, and "an order of magnitude"
Sentence: "A grid of round numbers such as {0.25, 0.5, ..., 30} -- the one this chapter used before it was measured, and the one `sel_de()` hard-codes for its warm start -- lies entirely above the weight from which the plan is truncation and returns the *same* selection at every value, which makes greedy look an order of magnitude worse than it is."

My run (`/private/tmp/claude-501/s/400852665412/scratchpad/v10/d19.R`; book ctx, simulation seed 1, n = 60, `null_distribution(B = 400, B_full = 60)` after `set.seed(1)`; gd_ref 0.3258386, alpha_trunc 4.1216%, truncation index 1.9919, as in the frozen chapter):

| grid | values | distinct plans | return truncation | best feasible index at alpha_max 0 / 0.25 / 0.5 / 1 / 2 % |
|---|---|---|---|---|
| round, {0.25,...,16,30} | 8 | 1 | 8 | NA (no feasible plan at any budget) |
| round, `seq(0.25, 30, by = 0.25)` | 120 | 1 | 120 | NA |
| `sel_de()` hard-coded, `c(0, 0.25, 0.5, 1, 2, 4, 8, 16)` (`R/03_de_select.R:263-264`, printed at 10:1036) | 8 | 2 | 7 | 0.1343 at every budget |
| benchmark grid (0 and 19 log values) | 20 | 12 | 9 | 0.8672 / 0.8672 / 0.8672 / 1.3782 / 1.3782 |
| fine grid (60 log values 1e-6..1e-1) | 60 | 46 | 11 | 1.1765 / 1.1765 / 1.2856 / 1.4226 / 1.6841 |

The two plans of the `sel_de()` grid: omega = 0 (index 0.1343, alpha -1.352%) and truncation seven times (1.9919, +4.1216%). The ratio fine / `sel_de()`-grid best feasible index is 8.76, 8.76, 9.57, 10.59, 12.54 for the five budgets.

Ruling:
(i) Criterion 5. The grid `sel_de()` hard-codes is not the grid the sentence names: it contains omega = 0, stops at 16 and returns two distinct plans. The chapter itself says so at 10:1141-1142, 10:1173-1179 and in `tbl-combinatorial-seeds`. "Lies entirely above" and "the same selection at every value" are true of the round-number grid and false of the grid the sentence says `sel_de()` uses. The `stopifnot` at 10:472 tests only the benchmark and fine grids, not either round grid and not the `sel_de()` grid.
(ii) Criterion 3. "An order of magnitude worse" has no chunk behind it. For the round-number grid the comparison is undefined (no plan is feasible at any of the five budgets, because alpha_trunc 4.12% exceeds the largest budget 2%). For the benchmark grid the loss at 1% is 3.2% (1.378 against 1.423), not a factor of ten. A factor of about ten exists only as a ratio of index values on the `sel_de()` grid (8.8 to 12.5 by budget), and the chapter itself refuses ratios of the index at 10:859-860 ("the index has no natural zero"). "The one this chapter used before it was measured" is draft history, not a statement a reader can check.
What the sentence must carry (content, not wording): which grid is meant; that the round-number grid returns the truncation plan at every value and has no feasible plan at the 1% budget; that the `sel_de()` seed grid is the separate set {0, 0.25, ..., 16} with two distinct plans, of which the only feasible one at 1% is the omega = 0 plan (0.134, against 1.423 on the fine grid and 1.378 on the benchmark grid, a difference of 1.29 index s.d. at 1%); and any statement of "how much worse" has to be a number computed in a chunk, as a difference in index s.d. scoped to the grid and budget it was computed on, not a ratio of the index and not "an order of magnitude". Owner: quant-writer.

### 10-D20 [7] 10:1350-1353 -- callout "If the DE ever looks unconvincing on real data", the inference about a "single-solution" algorithm (refcheck B6)
"extra sophistication inside a *single-solution* algorithm bought a rank there and not the win". The "more elaborate" method of @debeukelaer2018 that beat random descent and lost to parallel tempering is the genetic algorithm. I read the paper (reference/papers/Core Hunter 3 flexible core subset selection.pdf, pdftotext): the GA starts from "a population of initially randomly generated solutions" and uses selection, crossover and random descent as the mutation operator (Algorithm 3); it is population-based, not single-solution. Parallel tempering is the multi-replica method (replicas of random descent exchanging solutions). The ranking in 10:1340-1348 is right; the characterisation of the paper's elaborate algorithm, on which the stated inference rests, is contradicted by the source. Owner: quant-writer.

### 10-D21 [5, 7] 10:1553-1558 (strategy table, last row), 10:1577-1578 (step 5), 10:1601-1603 (closing sentence) -- the N_e,par floor recommendation rests on an argument its cited chapter refutes (continuity C23, carried from 10b-D6)
The text recommends `sel_de_fast()` "for an N_e,par floor", advises an optimiser "if ... an N_e,par floor applies", and says that "a restriction a greedy cannot test (an N_e,par floor) rules the cheap routes out rests on the argument of @sec-advanced". 10b:954-987 measures the opposite: the floor of 30 binds, `sel_de_fast()` returned a plan with N_e,par below it at 30,000 and at 150,000 evaluations, a capped greedy sweep filtered on `ne_parents()` contained plans meeting budget and floor, and "that the swap neighbourhood 'cannot test' a floor is not a structural limit"; the 10b table row (10b:1880-1884) states that `sel_de_fast()` "did not meet a floor of 30" while "a capped greedy sweep filtered on `ne_parents()` did". I reran the 10b check on this chapter's ctx (`nepar.R`, cap 4, benchmark grid of 20 omega values): plans with alpha <= 1% and N_e,par >= 30 exist (N_e,par 30.5-32.1, index about 0.80-0.82, truncation N_e,par 13.0). This chapter's own baseline table prints `Ne_parents` for every greedy row, so "a greedy cannot test" a floor is also false inside this chapter (it is a one-line filter on the returned plans). The chapter cites 10b as the support of a claim 10b contradicts. Owner: quant-writer (07:1049-1077 is the same tension on the 07 side, owed to 07).

### 10-D22 [2, 1, 5] 10:95-101 -- assumption 1 "Markers are treated as neutral", declared and then contradicted by assumption 2 and by the chapter's data (continuity C22a)
The same list says (item 2) that the index is computed from known marker effects. In the generator of this chapter every marker carries an effect (03:190-196: "the traits of @sec-sim-traits give every marker an effect, so wherever the index is selected on, the markers the metrics read are themselves under selection"), and 05 A5 (05:128-132) says "the statement 'markers are neutral' is not made without that qualification, and it is not true of this chapter's own data in general". 09's assumption 4 ("the marker panel is the causal set") is the declared assumption of the problem this chapter solves, and it is dropped here. The lead-in "They are those of @sec-ocs, restated" is also inaccurate: the list has 5 items against 09's 6, drops 09's items 2 and 4 and renumbers the one-lens item (3 here, 5 in 09; 10b:1832 cites both numbers). A neutral panel is one of the assumptions the criteria require to be stated correctly; the one stated is not the one the numbers use. Owner: quant-writer.

### 10-D23 [5, 2] 10:112-114 -- assumption 5: "Dominance ... is already inside the predicted hybrid performance, and the between-pool divergence that generates heterosis is a quantity to *preserve* ... (@sec-heterosis)" (continuity C20, C22b; 05b-C3 carried from round 2 of 05b)
(a) In this chapter `ctx$index` is additive (03:222; 09 assumption 2 "No dominance, an additive index (A7)"; CLAUDE.md: `R/13_dominance.R` is called by no pipeline function). Dominance is absent from the index, not inside it; the sentence describes what a real prediction would carry, and the chapter's assumption 2 says there is none here.
(b) "Preserve" contradicts 09:57-60 ($GD_{BS}$ "monitored in this book and not a target", the wording 09 adopted at its round-2 close) and 02:1509-1512 ("Holding $GD_{BS}$ is thus neither necessary nor sufficient for holding [heterozygosity]. Reading $GD_{BS}$ as the divergence term of heterosis needs flat dominance as well"). The sentence cites @sec-heterosis for a claim that chapter makes only for flat dominance and inbred parents, which is not the index of this chapter. Owner: quant-writer (90:126 "maintain" is owed to the 90 review, later).

### 10-D24 [3, 4, 6] 10:57-62, 10:68-69, 10:1260-1264, 10:1453-1458, 10:1553-1558, 10:1577-1583, 10:1587-1596 -- the DE-versus-greedy comparison is against a comparator tuned by grid density, whose sensitivity is larger than the effect reported (nature X2, panel P7; my measurement)
The reversal ("the DE's mean index is above the best feasible greedy plan at 120,000 and at 600,000 evaluations"; "so the sentence does not hold at the budget of the printed defaults"), the thesis "what the DE offers ... is a budget as its interface" and the recommendation to run an optimiser at an evaluation budget of the order of the printed default are all stated against "the best feasible greedy plan", which in the Result and the table caption is the best feasible plan of the 60-value grid. The chapter says in passing that "the grid resolution is a tuning choice that moves the verdict" (10:1462-1463) and "reverses on a finer one" (10:1453-1454, said of 20 against 60 values). It never measures how far, and the size at which the grid matters is larger than the effects it reports.

My measurement (`dense2.R`, the chapter's own ctx, `sel_greedy()` over log-spaced omega in 1e-6..1e-1, 1% budget, gd_ref 0.32584, best feasible plan of the grid, true index):

| grid values | sweep time | best feasible index | its alpha |
|---|---|---|---|
| 60 (the chapter's) | 0.02 s | 1.4226 | 0.6855% |
| 500 | 0.14 s | 1.4814 | 0.8881% |
| 5000 | 1.38 s | 1.5177 | 0.9993% |

The chapter's DE means at the 1% budget: 1.3343 (30,000 evaluations, s.d. 0.0169, 0.8 s), 1.4384 (120,000, s.d. 0.0088, 2.8 s), 1.4814 (600,000, s.d. 0.0028, 12.4 s); bound 1.5532. A 500-value greedy sweep equals the DE at the printed default (1.4814 against 1.4814) in 0.14 s; a 5000-value sweep exceeds it by 0.036, about 13 of the DE's own seed s.d., in 1.4 s, with a plan at 99.93% of the budget. Consequences: (1) "the DE passes the best feasible greedy plan at 120,000 and 600,000 evaluations" is a property of a 60-value comparator whose best feasible plan leaves 0.31 percentage points of the budget unused (alpha 0.69%); it is not a property of greedy; (2) "the DE buys the ability to hit a requested budget" is not tested against the greedy that also takes the budget as the target (a dense or bisected omega sweep, which hits the budget to 0.0007 pp), so the interface claim is untested (the DE's own mean realised alpha at the 1% budget is 0.97-0.99%, with 1 of 10 and 2 of 50 plans over budget); (3) step 5 and the strategy row recommend an optimiser budget on the reversal. The limit is declared as a qualitative remark and not circumscribed by a sensitivity run on the comparator's one free parameter; a conclusion beyond the parameter values tested needs that run (criterion 3, Robustness; Stochastic optimisers: the comparator is a heuristic whose attainable value was not bounded by a denser run). What a repair needs (content): either every such sentence is scoped to the 60-value grid together with the measured size of the dependence on grid density, or the comparison is rerun against a dense sweep; and the "budget as interface" sentence has to be tested or reworded as untested. Owner: quant-writer (chunks use only `sel_greedy`, `alpha_loss`, `mean_index`, already in the chapter); the unqualified code comment in `sel_de()` ("it passes the best greedy plan by 120,000", `R/03_de_select.R` just above `if (is.null(seeds))`) goes with quant-Rwrite (comment only). Dependants to re-read after the fix: 10b (table row "A budget the omega grid steps over": "`sel_de()` needs a larger evaluation budget to pass the greedy plan"), 11b:509-520, 12:570, 90:742-744, 07:1245-1248.

## NON-DISQUALIFYING OBSERVATIONS

- 10-M19 (extended) 10:1262-1264, 10:60-62, 10:1234, 10:1457-1459, 10:1580-1583, 10:1591-1595 -- "above ... in all 10 seeds" is a property of seeds 1-10, with a margin of about 1.7 seed s.d. at 120,000; the `stopifnot(... == c(0, 10, 10))` hard-codes it. My fresh-seed run (`r26.R`, seeds 101-130, NP 120, itermax 1000, default warm start, 1% budget, best feasible 60-grid plan 1.42265): mean 1.4423, s.d. 0.0113, above 28 of 30, over budget 2 (114: alpha 1.00014%; 121: 1.00036%), above and within budget 26; the two below are 106 (1.4210) and 108 (1.4217); t = 9.5 on 29 df against the greedy value. The audit's R26 numbers reproduce exactly. The mean-level statement stands on this comparator (see D24 for the comparator); the count and the unqualified "all 10" do not carry the over-budget plan (the Result paragraph prints 9 of 9 within budget, the Interpretation, strategy table and summary do not). The excess, 5.7e-5 pp (price about 6e-4 index units, 0.0004 of the 0.016 effect), cannot move the conclusion. Folds in X1, P3, C31, R26.
- 10-M20 10:945-952, 10:1525-1527, 10:1535-1537 -- capped DE rows with seed s.d. 0 (R27). Reproduced (`capde_mine.R`, book-scale benchmark ctx, cap 5): the eight default capped seeds are 4 distinct plans (omega 0: 0.1343; omega 0.25-1: 1.1097, alpha 0.976%; omega 2-16: 1.1056 = capped truncation); `sel_de(max_use = 5)` returns index 1.109723, alpha 0.9757% in 3 of 3 seeds and each returned plan is one of its seed plans (identical or up to 2 hybrids with the same index and alpha); `sel_de_fast(max_use = 5)` returns 1.105585 = capped truncation by value (a different set of 16 hybrids, same line usage). So at the book scale the exact agreement of `de_hybrid_cap` with `tempering_cap` and `de_lines_cap` with `ocs_round_cap` is agreement of starting-point values, not independent convergence, and "why the seeds agree exactly was not examined" can now be answered; the "unjudged gap" 0.0041 is the difference between two seed plans. Production-scale mechanism is a hypothesis (half not rerun). The conclusion (tie, ranked by cost) is unaffected; the explanation must replace "not examined" and "ahead/behind" language for those rows.
- 10-M21 10:860-865, 10:957-959 -- "every restriction is slack" in the N-key arm against "reached [the cap of 6] in 2 of 3 seeds" in the same sentence and file (max_use 5, 6, 6). A use equal to the cap is on the boundary. Alpha and N_e,par are slack; the cap is not. The inference "slack at the end = unconverged search" is weaker for the cap (R28). The quoted block repeats "every restriction slack".
- 10-M22 10:1288-1293 against 10:1325-1331 -- one word, two senses: `converged` is "a stalling criterion ... not a certificate", and the next paragraph conditions the reading on "where the bound is certified" and speaks of `bound_certified`. 09 certified one multiplier at N = 625 (Frank-Wolfe duality gap, chunk `ocs-certificate`); this chapter does not say that the bound it quotes at N = 625 rests on that, nor that the "most of the gap is the optimiser's" reading uses the 3-seed annealing gap of another chapter's benchmark (P5, C25). lambda* (68.1) is interior to the grid 1..316 (printed), so the grid-edge worry of P5 does not arise.
- 10-M23 10:1553-1558, 10:1577-1583, 10:1587-1603 -- no pointer from the strategy row "a budget the omega grid steps over" to `sel_local_search()`, which 10b measures above both DEs at both scales (from `search_benchmark.csv`, my read: book anneal 1.5276 / hill 1.5274 against `de_hybrid` 1.3598; production hill 1.816 / anneal 1.814 against `de_hybrid` 1.446). A reader who follows this table stops at the DE row (C24, 10b-M8).
- 10-M24 10:437-438 -- "Two grids appear in this book": 05:1166 (half-decade grid 1e-5..1), 07:583-589 (30 values, 0 and 1e-5..1e-2), the 20-value benchmark grid and 09's 60-value grid are at least four. Also `w_crossover` here (equal-range scale, "not a threshold") and 05's `w_cross` (first weight returning truncation) name two quantities "crossover" a factor of about 300 apart; the rename is owed to 05 (C28).
- 10-M25 10:1001-1006 -- one seed (9) generalised: "the sign that the constraint is active and the penalty correctly scaled"; "usually means the opposite". "Correctly scaled" is untested and "usually" has no support; the frontier section later measures within-budget counts (48 of 50), which is where the claim belongs (X7, P10).
- 10-M26 10:1194-1202, 10:1260-1274, 10:1577-1583 -- the third budget configuration changes NP (120 to 300, 2.5x) as well as itermax (8x), so the share of warm rows falls from 8/120 to 8/300; the text names "evaluations or seeds" as unseparated but not NP, and step 5 reads the pair (NP, itermax) as one "evaluation budget" (P1). The 30,000 to 120,000 step differs in itermax only.
- 10-M27 10:48 or 10:964 -- the DE is introduced as the chapter's optimiser with no source of the algorithm; `storn1997` (Storn and Price 1997, J. Global Optim. 11:341-359; DOI 10.1023/A:1008202821328, checked at Crossref: correct) is in references.bib and cited nowhere in the book (B7). Owner: quant-writer.
- 10-M28 10:368-369 -- `s_j` for a coancestry sum clashes with 90's `s_i` (self-coancestry, `F_i = 2 s_i - 1`) (C32). Low.

Eleven non-disqualifying items open (M5, M19-M28); the count is at or above the threshold of three on its own.

## RULINGS ON EVERY X AND P ID (and the other round-2 reports)

Nature reviewer (X):
- X1 -- PARTLY UPHELD -> 10-M19. The over-budget plan(s) are real, and the tables already print the within-budget counts (0 of 10, 9 of 9, 10 of 10); the excess (5.7e-5 pp, price about 6e-4) is two orders below the effect, so the reversal does not depend on the slack; only the unqualified sentences need the qualifier. Not disqualifying on this point. (The reversal itself is D24.)
- X2 -- UPHELD in substance -> 10-D24 (comparator tuned by grid density). The cost half is dismissed as a separate failure: the chapter says the wall-clock was not compared (10:1272-1273), and my timing gives 0.02 s (60-value sweep) against 0.8 s (DE, 30,000) and 12.4 s (default), so the table's "cheapest to most expensive" order stands.
- X3 -- DISMISSED. The cached run is labelled external, unreproducible, with unrecorded NP and n (10:810-822); the narrow statement at 10:957-962 is what the chapter claims. "Under-powered by construction" does follow from the file without NP: 60,000 evaluations at dimension 3,600 give 1.67 generations if NP follows the 10 x dimension guidance, and a population below the guidance otherwise; either horn is under-powered, as 10:882-892 computes. The section length is an economy matter.
- X4 -- DISMISSED. In the frozen output the `default + best greedy` arm has 0 of 20 plans over budget (alpha 0.973-0.999%), so the improvement is within budget by construction; the non-identification of the warm-start mechanism is stated (10:1143-1149). (The "plan it improves on" is a 60-grid plan; see D24.)
- X5 -- DISMISSED. The variance-ratio p (0.27) is not load-bearing: the text says a smaller spread "is not established". The 2-d.f. t is hedged in the text.
- X6 -- DISMISSED. DE gap 14% (seed 9) against annealing gap 1.7% differ by an order of magnitude; the bound differs between B = 400 and B = 500 by about 0.001 and the text says so (10:1323-1325).
- X7 -- UPHELD -> 10-M25 (the seed-9 claim); the capped-truncation claim at 10:358-359 reads inline values and is true (0.326%).
- X8 -- DISMISSED. The limit (index is the truth; no prediction error; sensitivity to error not used here) is declared as assumption 2 and the chapter makes no claim about what is material under error.
- X9 -- DISMISSED. The opening states the finding and its limits at once; moving the decision list is editorial (quant-editor).

Panel (P):
- P1 -- UPHELD -> 10-M26 (not disqualifying: configurations are named and tabulated; the claim is about configurations, with NP omitted from the unseparated factors).
- P2 -- DISMISSED. One founder draw is declared in the opening (10:70), at 10:1273-1274 and in the summary (10:1587-1603); within that scope the replication unit (optimiser seed on a fixed dataset) is stated and the comparator is deterministic. A second simulation seed would widen the scope; it is not required to keep the existing claims. The hard-coded `stopifnot` outcomes are an editorial guard, not a statistical issue.
- P3 -- DISMISSED for the ablation (0 of 20 over budget, above); for the budget table it is M19.
- P4 -- DISMISSED. The s.e. of by-seed differences is valid for independent arms (the variance of the difference is estimated from the 20 observed differences); the p-value is not load-bearing and the claim is not made.
- P5 -- UPHELD -> 10-M22 (wording and one sentence); the grid-edge question is closed by the printed lambda*.
- P6 -- DISMISSED as a separate failure. The scope sits in step 5 ("at the 1% budget of this chapter's dataset ...", "measured at ... only") and step 4 says "here". The generalisation to the comparator is D24; the missing local-search pointer is M23.
- P7 -- UPHELD -> 10-D24 (adaptive/dense greedy arm; I ran it).
- P8 -- DISMISSED. (a) the two gaps differ by an order of magnitude and the text names the different B; (b) alpha is defined against the estimated gd_ref, common to all arms, and 10:171 prints its resampling s.d.; the standard error is a refinement, not a failure.
- P9 -- DISMISSED. The text says the bias is measured on random vectors and that the effect on the returned plans is "not measured" (10:721-722).
- P10 -- UPHELD -> 10-M25.

Audit (R), refcheck (B), continuity (C):
- R25 = D19 (ruled above). R26 -> M19. R27 -> M20. R28 -> M21. R29 = process. R30 -> owed to the user (CLAUDE.md:109 repeats the withdrawn "4.5e5 evaluations" claim without a budget qualifier; the chapter and `R/03_de_select.R` already call it historical).
- B6 -> D20. B7 -> M27. B8 -> NOT VERIFIED, non-decisive (no number depends on the name "epsilon-constraint"). B9 OK. B10 -> bib task for quant-writer (DOI of `carvalheiro2010` is wrong, see below); the entry is uncited, so it is not a chapter failure.
- C20 -> D23. C21 = D19. C22 -> D22 and D23. C23 -> D21. C24 -> M23. C25 -> M22. C28 -> M24 (rename owed to 05). C31 -> M19. C32 -> M28. C37 = process.
- Dismissed for this chapter, owed elsewhere: C26 (07's Finding 4 duplicates 10; owner 07), C27 (90 Terms entry and 07:1245-1248; 10's text is right), C29, C30 (10b retells 10 and de Beukelaer in other terms; owner 10b), C34 (04d:1016; owner 04d), C36 (11b:509-520 should cite @sec-combinatorial-budget; owner 11b, and re-read after D24), C33 and C35 (optional; the chapter marks each use of 10b's data where it occurs).

## WHAT WAS VERIFIED

- Omega grids (D19): `d19.R`, results in the table above; distinct plans, truncation counts, best feasible index per budget, ratios 8.76 / 8.76 / 9.57 / 10.59 / 12.54 (output seen).
- Frozen chapter numbers (read from `book/_freeze/.../html.json` `result$markdown`): gd_ref 0.32584, alpha_trunc 4.12162, warm-start table (cold 1.2011, default 1.3401, default + best greedy 1.4820, over budget 1/0/0/0/0, variance-ratio p 0.27), budget table (1.33432 / 1.43835 / 1.48135; above 0/10/10; over budget 0/1/0; sd 0.01689 -> 0.00275; seconds 0.8 / 2.8 / 12.4), frontier table (DE means 0.9595 ... 1.5755 against fine greedy 1.1765 ... 1.6841; 48 of 50 within budget). My recomputed best feasible 60-grid plan 1.42265 and gd_ref match them.
- Fresh-seed run (R26): `r26.R`, seeds 101-130, 28 of 30 above, 2 over budget, mean 1.4423, t 9.5 (output seen).
- Capped DE (R27): `capde_mine.R` (copy of the audit's script), 4 distinct default capped seeds, `sel_de(max_use = 5)` returns a seed plan 3 of 3, `sel_de_fast(max_use = 5)` = capped truncation by value (output seen).
- N_e,par floor (D21): `nepar.R`, capped greedy sweep on the benchmark grid contains plans with alpha <= 1% and N_e,par >= 30 (30.5-32.1); truncation N_e,par 13.0 (output seen). 10b:954-987 and 10b:1856-1881 read.
- Grid-density sensitivity (D24): `dense2.R`, table above (output seen); timings `tm.R` (0.025 s for 60 values, 0.006 s for 20, 0.80 s for the 30,000-evaluation DE).
- Assumptions and cross-chapter wording (D22, D23): read 09:38-62, 05:128-132, 03:186-196 and 216-226, 02:1500-1512, 06 and 90:120-128.
- B6: the Core Hunter 3 PDF in `reference/papers/` (pdftotext): GA "a population of initially randomly generated solutions", Algorithm 3 with crossover and random descent as mutation; PT replicas of random descent; ranking PT > GA > RD; "only for the E-NE measure".
- Cached run: `de_constraints.csv` read: 9 rows, dim 3600 and 120, 60,000 evaluations per run, max_use 5, 6, 6 for hybrid keys; the arithmetic of 10:882-892 follows (60,000 / 36,000 = 1.67).
- DOIs at Crossref: `10.1590/S1516-35982010000700004` is Stabile et al. (a forage-grass paper, Rev. Bras. Zootec. 39:1418-1428), not Carvalheiro et al.; `10.1590/s1516-35982010000700005` is "Optimum contribution selection using differential evolution" (Carvalheiro, Queiroz, Kinghorn; 39:1429-1436); `10.1023/A:1008202821328` is Storn and Price 1997 (correct).
- Algebra read line by line and found correct: the incremental update 2 s_j + f_jj and theta_new = (total + 2 s + d) / k^2; omega = Delta theta / Delta u from the score omega u_i - theta_new; theta_max = 1 - GD_ref (1 - alpha_max); the Lagrangian bound with the relaxation V(lambda); the necessary condition n <= k_max min(L_A, L_B); the penalty arithmetic (0.1 pp times 1000 = 1 index s.d.); N_s on molecular f in [1/2, 1] as a monotone rescaling of theta; N_e,par = (sum k_a)^2 / sum k_a^2.
- The audit's whole-chapter knit (7.3 min, every `stopifnot` passes, knit prose = frozen prose) is relied on, not rerun by me.

## NOT VERIFIED

- Haimes et al. (1971) as the source of the name "epsilon-constraint method" (10:1363-1364): full text not reachable; non-decisive (no number depends on it).
- Production half of `search_benchmark.csv` (N = 10,000; `regenerate.R search`, minutes and 0.745 GiB): not rerun; the audit reproduced the book half to 1e-14. The statements at 10:1516-1537 about production-scale capped rows are read from the file; the mechanism of M20 at that scale is a hypothesis.
- `de_constraints.csv`: external, no producer, unreproducible; only arithmetic on stored values checked.
- My own whole-chapter re-knit and the rendered HTML/Typst state: not run (instructed; the audit knitted).
- Cold-versus-warm and the five-arm ablation at budgets other than 30,000 evaluations, the other four diversity budgets above 18,000 evaluations, and the dense-sweep comparison at budgets other than 1% (D24 was measured at 1% only): not run, and the chapter does not claim them.
- The dependants named under D24 and the 07, 90, 05, 10b, 11b, 04d rows below: read only where cited above.

## IDs TO FIX (owner agent)

quant-writer (prose, chunks of the qmd, bib):
- 10-D19 -- 10:489-493 (content as listed under D19).
- 10-D20 -- 10:1350-1353.
- 10-D21 -- 10:1553-1558, 1577-1578, 1601-1603.
- 10-D22 -- 10:95-101.
- 10-D23 -- 10:112-114.
- 10-D24 -- 10:57-62, 68-69, 1260-1264, 1453-1458, 1553-1558, 1577-1583, 1587-1596 (sensitivity chunk or scope; "budget interface" tested or reworded).
- 10-M19, 10-M20, 10-M21, 10-M22, 10-M23, 10-M24 (10:437-438 only), 10-M25, 10-M26, 10-M27 (cite `storn1997`), 10-M28.
- 10-B10 (bib) -- `references.bib`, `carvalheiro2010`: DOI `...004` -> `10.1590/s1516-35982010000700005` (bib fixes by quant-writer are allowed; entry uncited).

quant-Rwrite (code):
- the comment in `sel_de()` (`R/03_de_select.R`, just above `if (is.null(seeds))`: "it passes the best greedy plan by 120,000") is unqualified by grid; comment only, to follow the D24 fix. No other code change is required by this verdict; no R edit is needed for D19 (the roxygen of `sel_de()` already describes the grid correctly).

Close-step (process, not content):
- 10-M5 and R29/C37: the 10 tracked " 2" duplicates of this chapter (`book/_freeze/10-combinatorial-selection/execute-results/html 2.json`, two `figure-html` and two `figure-typst` " 2" figures, `book/downloads/10-combinatorial-selection 2.R`, three `docs/10-combinatorial-selection_files/figure-html` " 2.png", `docs/downloads/10-combinatorial-selection 2.R`) and the eight `it*-* 2.md` files under `.claude/review/10-combinatorial-selection/` need `git rm`; then `book/scripts/make_downloads.R`, a full `inst/scripts/render_book.R` (every fix above changes the qmd hash: about 7 minutes of re-execution and the Typst freeze), and the sweep of untracked " N" duplicates last.

Owed to the user (not editable by an agent):
- CLAUDE.md:109 (R30): the sentence "4.5e5 evaluations aren't enough to beat greedy on ~100 integer dimensions" without a budget qualifier; the chapter and `R/03_de_select.R` call it a historical figure with no run in the repository.

Owed to other chapters (no change to 10): 05 (rename `w_cross`, M24; 05:1155-1181), 07 (Finding 4 pointer, 07:1049-1077 drop-in recommendation, 07:1245-1248), 90 (90:126 "maintain", 90:303, 90:742-744), 10b (retellings at 10b:315-316, 1515, 722-745, and its "sel_de() needs a larger evaluation budget to pass the greedy plan" after D24), 11b (11b:509-520), 04d (04d:1016), 11/12 (the DE-versus-greedy dependants after D24).
