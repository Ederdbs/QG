# 10-combinatorial-selection -- round 2, it1 -- continuity (chapter mode)

Read: CLAUDE.md, `book/_quarto.yml`, `book/90-notation.qmd`, THREAD.md (`## 09`, the PROVISIONAL
`## 10`, `## 10b`, and every Owed line naming 10 in the 02b, 04b, 05b, 06, 07, 08, 10b, 12 entries),
the whole of `book/10-combinatorial-selection.qmd` (1610 lines; unmodified in the working tree,
`git status` lists only the two `downloads/*.R` files), and the passages of 02, 02b, 03, 05, 05b,
06, 07, 09, 10b, 11, 11b, 12, 04b-04e, 90 that cite or are cited by it. Read-only: nothing edited.
Numbers re-computed by running the chapter's own calls (teaching scale, seed 1, `B = 400`,
`B_full = 60`): bound 1.553244, `lambda*` 68.129, 8000 iterations, converged TRUE (09 and
`search_benchmark.csv` agree: 1.5543 certified term, 1.554323 benchmark bound at `B = 500`); seed-9
DE plan index 1.3299, alpha 0.9775% (inside the 1% budget, as 10:1001 says); `w_crossover`
5.438e-5; greedy equals truncation from omega = 0.0158; `de_constraints.csv` means 0.351 and
1.988 (07 and 10 agree). Round-1 numbering continues (10-C1..C19 are round 1), so IDs start at 10-C20.

Severity: H = contradiction of notation, definition, number, assumption or result between this
chapter and another, or a broken promise; M; L. "Owner" = the chapter that should change.

## Findings

### 10-C20 (H) -- "preserve" for the between-pool divergence, against "monitored, not a target"
- Locations: 10:112-114 ("the between-pool divergence that generates heterosis is a quantity to
  *preserve*, not to minimise (@sec-heterosis)"); 09:55-60 (assumption 5, "monitored in this book
  and not a target (@tbl-keystone)"); 02:1509-1510 ("Holding $GD_{BS}$ is thus neither necessary
  nor sufficient for holding [heterozygosity]"); 90:126 ("maintain, do not maximise").
- 09 replaced "preserved" by "monitored, not a target" at its round-2 close (09-D12) and 05b-C3
  carried 10:112-114 to this chapter. The sentence is unchanged. It is also the only place where 10
  speaks of heterosis, and it cites @sec-heterosis for a claim 05b makes only for flat dominance
  and inbred parents (05b-C7 conditions in 06:472-479).
- Owner: **10** (match 09's wording and scope). **90:126** ("maintain") reads like a target and
  should be reconciled with 09 in the same pass (appendix, later).

### 10-C21 (H) -- 10-D19: the omega grid that `sel_de()` hard-codes is described wrongly (still open, user arbitration)
- Locations: 10:489-493 ("a grid of round numbers such as {0.25, 0.5, ..., 30} -- the one this
  chapter used before it was measured, and the one `sel_de()` hard-codes ... lies entirely above the
  weight from which the plan is truncation and returns the *same* selection at every value, which
  makes greedy look an order of magnitude worse than it is") against 10:1036 (`seed_w <- c(0, 0.25,
  0.5, 1, 2, 4, 8, 16)`), 10:1141-1142 ("above the crossover except for omega = 0"), 10:1173-1179
  (n_trunc_seeds truncation plans, `n_distinct_seeds` distinct, "the one feasible seed is the
  omega = 0 plan"), `R/03_de_select.R:238, 264` (same eight values).
- Internal contradiction: the hard-coded grid contains omega = 0 (so it returns two distinct plans,
  not one), tops at 16 not 30, and 10:489 mixes "the grid this chapter used before" (history, not
  something a reader can check) with "the grid `sel_de()` hard-codes". The two later passages
  (1141, 1173) are right.
- Data for the arbitration, not in the chapter (my run): omega >= 0.25 returns truncation (index
  1.9919, alpha 4.12%); omega = 0 returns index 0.1343, alpha -1.35%. On that grid the best
  *feasible* greedy plan at the 1% budget is the omega = 0 plan, 0.134, against 1.4227 on the fine
  grid: a factor 10.6. So "an order of magnitude worse" is supportable, but only for index and only
  for that grid at that budget, and the sentence as written describes a grid that is not the one in
  the package. The truncation onset is 0.0158 here.
- Owner: **10**, after the user's decision (THREAD says nothing may be cited as established until
  then).

### 10-C22 (H) -- the assumption list states "markers are neutral" and "dominance is already inside the index", against 03, 05, 09
- Locations: 10:95-114 against 05:128-132 (A5: "the statement 'markers are neutral' is not made
  without that qualification, and it is not true of this chapter's own data in general"), 03:190-196
  (the traits give every marker an effect, so "the markers the metrics read are themselves under
  selection"), 03:222 and 00:36 (no dominance in the traits or in any diversity metric, A7),
  09:39-62 (assumption 2 "No dominance, an additive index (A7)"; assumption 4 "The marker panel is
  the causal set (A5)").
- (a) 10:99 "Markers are treated as neutral" is unqualified, and contradicts 10:100-102 in the next
  item (the index is computed from known marker effects, so every marker is causal). 09's item 4
  (panel = causal set) is not carried over at all.
  (b) 10:112-113 "Dominance appears nowhere in the objective: it is already inside the predicted
  hybrid performance". In this chapter `ctx$index` is additive (03:222, 09 assumption 2); dominance
  is absent from it, not inside it. The sentence describes what a real prediction would carry, which
  is 05b's point (the index is not additive under dominance), not what this chapter runs.
  (c) 10:95-96 "They are those of @sec-ocs, restated": the list is renumbered (10 has 5 items, 09 has
  6; the one-lens item is 3 here and 5 there) and drops 09's items 2 and 4. 10b:1832 cites both
  numbers correctly, so renumbering is safe for 10b, but "those of @sec-ocs" is not accurate.
- Owner: **10**.

### 10-C23 (H) -- recommendation for an N_e,par floor contradicts what 10b measured (10b-D6, carried)
- Locations: 10:1553-1558 (strategy table, last row: "`sel_de_fast()` for an $N_{e,\text{par}}$
  floor, the only route of @sec-advanced with an argument for it"), 10:1577-1578 (step 5: "Only if a
  specific budget has to be hit, or an N_e,par floor applies, run an optimiser"), 10:1601-1603 ("a
  restriction a greedy cannot test (an N_e,par floor) rules the cheap routes out rests on the
  argument of @sec-advanced") against 10b:920-929 (the floor of 30 binds and `sel_de_fast()` did not
  meet it, also at five times the iterations), 10b:954-966 (a capped greedy sweep over the benchmark
  grid contains plans with alpha <= 1% and N_e,par >= 30; the DE plan is worse on its own penalised
  objective than a one-line greedy plan), 10b:973-985 ("the recommendation therefore narrows";
  that the swap neighbourhood "cannot test" a floor "is not a structural limit").
- 10b measured the opposite of the argument 10 says it rests on. The pool_tol recommendation the
  THREAD listed against 10:874 is gone (10:783-805 now says pool balance cannot bind), so that half is
  settled; the N_e,par half is not. 07:1049-1077 (drop-in code with `ne_par_min`) is the same
  tension on the 07 side (10b-D6).
- Owner: **10** (rewrite table row, step 5 and the closing sentence to what 10b measured: the
  routine that returned a plan meeting the floor was the filtered greedy sweep). **07:1049-1077**:
  earlier, now.

### 10-C24 (M) -- no pointer from the strategy table to the local search that 10b finds ahead of the DE (10b-M8)
- Locations: 10:1553-1558 (row "A budget the omega grid steps over, or an N_e,par floor" offers only
  `sel_de()` and `sel_de_fast()`), 10:1190, 1478 (bare "@sec-advanced"), 10:1587-1603 (summary).
  10b:1843+ has the row; 10b:700-720 (`sel_local_search()` above both DE in less time at both
  benchmark scales; at the book scale `anneal` 1.528 and `hill` 1.527 against `de_hybrid` 1.360 from
  `search_benchmark.csv`), 10b:315 (the chapter that "recommends local search").
- A reader who follows 10's table stops at the DE row; the part's measured best for "a budget the
  grid steps over" is in the next chapter, and 10:1587-1603 says nothing of it.
- Owner: **10** (a pointer to @sec-localsearch / @sec-advanced-lsvsde in that row and in step 5).

### 10-C25 (M) -- "certified" is used for the stalling flag, and 09's certificate is not carried
- Locations: 10:1290-1291 ("a *stalling* criterion on that doubling, not a certificate"), 10:1316
  ("Here the stalling flag is TRUE"), 10:1325-1331 ("that reading holds only where the bound is
  certified ... the flag is FALSE in k of n rows" from the csv column `bound_certified`) against
  09:411-456 (chunk `ocs-certificate`: the Frank-Wolfe duality gap, 0.0011 at this `lambda*`, this
  budget, 8000 iterations, this draw; "not certified" for every other multiplier, draw and N).
- Two senses of the same word inside one chapter: 10:1290 says `converged` is not a certificate,
  10:1325 and 1329 call it "certified". The csv column carries the same overloaded name. 09's
  Owed item ("09 certifies one lambda* at N = 625; 10 states the limits at larger N") is only half
  met: 10 states that the flag is FALSE at the benchmark production scale (36 of 36 rows) and
  points to @sec-scaling, but never says that the N = 625 gap it quotes (10:1312-1319) rests on a
  bound that 09 certified for one multiplier, and the "most of the DE's gap is the optimiser's"
  reading is drawn from 10b's annealing gap (3 seeds), not from that certificate.
- Owner: **10** (one word for the flag, one sentence on what 09 certified and what it did not);
  the column name `bound_certified` is the package's (`regenerate.R`), noted in the CLAUDE.md
  entry for `ocs_bound()`.

### 10-C26 (M) -- the cached `de_constraints.csv` run is developed in full in 07 and in 10
- Locations: 07:648-745 (Finding 4: table `tbl-choosing-de`, the `hk`/`hr`/`lw` chunk with the same
  assertion, a full Result paragraph, three limits, the benchmark comparison) and
  10:807-962 (`tbl-combinatorial-de-cached`, the same chunk and assertion, Result, four limits,
  `tbl-combinatorial-de-lines`).
- 07 declares itself a preview (07:648-657) and 10 the owner, but 07 keeps the whole result and the
  reading (slack restrictions, pool imbalance, handler arm). The two readings are consistent
  (07:709-720 / 10:854-872; 1.64 index units; seed ranges 0.343-0.358 and 1.956-2.017) and both
  say "three limits"/"four limits" with the same content, so a reader meets the argument twice. It
  is round-1 10-C16 (L); 07-M7 asked 07 to stop duplicating the definition, which it did, not the
  result.
- Owner: **07** (cut Finding 4 to the pointer plus the one figure), earlier chapter, now; 10 owns.

### 10-C27 (M) -- "without the warm start the DE finishes below a plain greedy" (90, 07) against what 10 measured
- Locations: 90:742-744 ("Warm start ... Not optional here: without it the differential evolution
  finishes below a plain greedy"); 07:1245-1248 ("a direct call to `DEoptim::DEoptim()` without an
  `initialpop` would start cold, which @sec-combinatorial (later) reports finishing below plain
  greedy at its book scale (30,000 evaluations, a 1 % budget)") against 10:1010-1019 (the 4.5e5
  claim is historical, not rerun, not used), 10:1181-1190 (the *warm-started* DE is also below the best
  feasible greedy at 30,000 evaluations), 10:1192-1274 (above it at 120,000 and 600,000 at the 1%
  budget), 10:1268-1270 (whether the warm start is worth anything at 600,000 is not known),
  `R/03_de_select.R:224-236` (same).
- At the budget where 07 says the cold DE is below greedy, the warm DE is below it too, so the
  contrast does not support "not optional" as 90 words it; what 10 supports is "worth +0.139 index at
  30,000 evaluations, 20 seeds, the only budget where a cold start was run". 10 never states cold
  against greedy (the cold arm seeds one random plan, which is not a bare `DEoptim()` call), so 07's
  attribution to 10 is by implication.
- Owner: **90** (Terms entry) and **07:1245-1248** (earlier chapter, now); 10 is right.

### 10-C28 (M) -- "crossover" names two quantities (05 against 10)
- Locations: 05:1155-1181 (`w_cross`, the first weight at which the greedy returns the truncation
  set; "w = 1 is about 1/w_cross times the first full-overlap weight"; "the crossover is bracketed to
  a factor of about three") against 10:434-437 and 1141 (`w_crossover`, the weight at which the two
  score terms have equal range, 5.4e-5; "a scale for the sweep and not a threshold"; the truncation
  onset, 0.0158, is "flat_from"), 10:215-216 ("far above the crossover measured in the `w-units`
  chunk"), 10b:1860 and 10:1571-1573 ("a grid that begins well below the crossover").
- The two differ by a factor of about 300 on the same data (05's half-decade grid gives 0.0316; 10's
  `w_crossover` is 5.4e-5), and 07:588-590 adds a third grid ("switches between 1e-5 and 1e-2"). 10:438 says "Two grids appear in this book"; 05:1166 (half-decade,
  1e-5..1), 07:589 (30 values, 1e-5..1e-2), 07:1297 and 10b:616, 940 (the 20-value benchmark grid)
  and 09:347 (60 values) are at least four.
- Owner: one of **05:1155-1181** or **10:434-437** must rename; 10 is the later chapter and has
  already said "not a threshold" (10-D16), so **05** should say "first full-overlap weight" where it
  means that. 10:438 "Two grids" should be qualified (L).

### 10-C29 (M) -- 10b retells 10 in two places in terms 10 does not use
- Locations: 10b:1515 ("one key per hybrid, the encoding @sec-combinatorial rejects") against
  10:625-629 and 957-962 (10 says the N-key encoding's infeasibility "is not settled by anything in
  the book" and that the cached run "does not show that an N-dimensional encoding is infeasible");
  10b:315-316 ("@sec-combinatorial even ends with a callout recommending local search") against
  10:1333-1359 (the callout sits in the DE section, before "The full frontier", and says the result
  "transfers as a prior about where effort pays", "no reason at all to expect a DE to be the right
  one" -- not a recommendation).
- Owner: **10b** (later chapter).

### 10-C30 (M) -- de Beukelaer et al. (2018) is read twice, differently
- Locations: 10:1333-1359 (parallel tempering first, genetic algorithm second, random descent third;
  all twelve pairwise comparisons significant under Holm-adjusted Wilcoxon; E-NE only) and
  10b:722-745 ("a basic stochastic hill-climber already yields high-quality cores and ... their
  genetic algorithm gave no further advantage over it as a global optimiser; the genetic algorithm
  did outperform random descent").
- Same paper, same result, developed in full in two chapters, and 10b's sentence says both "no further
  advantage over [the hill-climber]" and "did outperform random descent" for what 10 reads as one
  ordering. 10 owns the earlier and fuller reading.
- Owner: **10b** cross-references 10 or restates only what it uses; 10b to resolve its own sentence.

### 10-C31 (M) -- 10-M19, still open: "all 10 seeds" omits the one plan over budget at 120,000 evaluations
- Locations: 10:1262-1264 ("at four times the chapter's budget and at the printed default the DE is
  above that plan in all 10 seeds"), 10:1553-1558 and 1591-1596 ("above it at 120,000 and at the
  default") against 10:1219-1232, 1250-1253 (the `over budget` column: one plan at 120,000,
  alpha 1.000057%, so only 9 of 9 within-budget plans are above the best *feasible* greedy plan).
- The Result paragraph prints the within-budget count; the Interpretation and the strategy table
  use the unqualified one. Compare `R/03_de_select.R:230-233` ("10 of 10 above").
- Owner: **10**.

### 10-C32 (L) -- `s_j` for a coancestry sum clashes with 90's `s`
- Locations: 10:368-369 ("$s_j$ is the sum of $f_{ij}$ over the already-chosen"); 90:77, 86 ($s_i$
  = self-coancestry, "$F_i = 2s_i - 1$"), 90:329 ($s = 2n$, "not the self-coancestry $s_i$").
  A third meaning of `s`; the code names it `s`.
- Owner: **10** (or add the row to 90:329 as a third "not").

### 10-C33 (L) -- the part leans on 10b's data without the opening saying so
- Locations: 10:106-129, 906-960, 1320-1337, 1482-1537 use `search_benchmark.csv` (owned by 10b,
  regenerated by `regenerate.R search`) and cite @sec-advanced, @sec-scaling, @sec-bound as targets.
  Each use is marked where it occurs, but the opening (10:41-70) does not tell a reader of the
  Optimisation part that the closing sections read results of the next chapter (part order
  09 -> 10 -> 10b).
- Owner: **10** (one clause in the opening).

### 10-C34 (L) -- 04d and 10 disagree on what the n crosses are for
- Locations: 04d:1016 ("Not a constraint on which hybrids to sell, as in @sec-combinatorial");
  10:72-81 (the `n` crosses "go forward: into multi-location testing, into seed increase, and ... into
  the next recycling cycle"). Also 04c:2411 cites @sec-combinatorial for the "random-subset null of the
  same size" (true: 10:110-111 restates it; owner of the definition is 09/06).
- Owner: **04d** (earlier chapter, now) or leave; wording only.

### 10-C35 (L) -- omega and lambda: the one-line link between 09's multiplier and 10's grid is available and not made
- Locations: 10:417-421 ("how the numerical values of the two relate is not examined here");
  09:333-335 (`lambda*` = 68.1).
- Not a contradiction. 1/68.13 = 0.0147 sits just under the onset of truncation (0.0158) on 10's
  grid, which is where 09's bound is tight; the chapter has both numbers.
- Owner: **10**, optional.

### 10-C36 (L) -- 10 and 11b measure the DE against greedy at different budgets and do not meet
- Locations: 10:63, 1266-1268 ("the other four diversity budgets were not run above 18,000";
  "position at a larger budget not known"); 11b:509-520, 575-584 (DE at NP 300, itermax 1000, 3e5
  evaluations at a 2% budget, per cycle, cites @sec-advanced for the budget statement and not
  @sec-combinatorial-budget).
- 11b's claim ("no evidence that DE finds better per-cycle plans than the greedy sweep, at this
  evaluation budget, on this one seed") is consistent with 10's reversal at 120,000 only if read as a
  different candidate set and budget; neither points to the other.
- Owner: **11b** (cite 10's @sec-combinatorial-budget, 3 inbound only from 10b).

### 10-C37 (L) -- process (10-M5, still open)
- `git ls-files` still lists the macOS duplicates of this chapter: `book/_freeze/10-combinatorial-selection/
  execute-results/html 2.json`, `figure-html/greedy-frontier-1 2.png`, `figure-html/warm-start-1 2.png`,
  `figure-typst/fig-combinatorial-frontier-1 2.svg`, `figure-typst/warm-start-1 2.svg`,
  `docs/10-combinatorial-selection_files/figure-html/*  2.png` (3), `docs/downloads/10-combinatorial-
  selection 2.R`, `book/downloads/10-combinatorial-selection 2.R` (CLAUDE.md: the list must stay
  empty). `book/_freeze/10-combinatorial-selection/` is dated Nov 16 (html only; no `typ.json` entry
  in the directory listing besides the figures) and `docs/10-combinatorial-selection.html` Dec 4;
  the chapter has not been re-executed since its last text change.
- Owner: render batch.

## Settlement of the Owed items naming 10

| Item (source) | Status | Evidence |
|---|---|---|
| 09: `max_use` and `decode()` defined and enforced in @sec-combinatorial (09:95-97, 118-119, 972-973) | **settled** | 10:134-150 (one quantity, two argument names, NULL default, cap term as slots above `k_max` over `2n`, matches `R/03_de_select.R:210-213`), 10:615-662 (`decode()`, box, repair), 10:741-756 |
| 09: `make_fitness()` absolute excess vs `make_fitness_fast()` / `ls_objective()` divided by the budget (09:104-113) | **settled** | 10:975-977 (absolute, penalty 1000), 10:1002-1003 (0.1 pp costs 1 index unit, correct), 10:767 caption (divided by the limit, cap over `2n`, multiplier of the cached run not recorded), `R/04_fast_metrics.R:410-415` |
| 09 / 02b:1186-1194: "a returned plan is not guaranteed feasible" (10:975-981) | **settled**, keep | 10:978-981 and 1430-1434; 02b:1191-1194 and 09:136-139 cite it correctly |
| 09: 09 certifies one lambda* at N = 625, 10 states the limits at larger N | **partly settled** -> 10-C25 | flag FALSE at the benchmark production scale (10:1327-1331), @sec-scaling pointer (10:1293); the scope of 09's certificate is not carried, and "certified" is overloaded |
| 09 / 05b-C3 / 02:1509-1510: GD_BS "monitored, not a target" | **still owed** -> 10-C20 | 10:112-114 "preserve" |
| 10-D19 (the sentence at 10:489-493) | **still open, user** -> 10-C21 | text unchanged; the grid is `c(0, 0.25, ..., 16)` |
| 10b -> 10: pool_tol recommendation (10:874) | **settled** | 10:783-805 says the fourth restriction cannot bind; no pool_tol recommendation left |
| 10b -> 10: N_e,par floor recommendation, "rests on the argument of @sec-advanced" (10:1558, 1602) | **still owed** -> 10-C23 | 10:1553-1558, 1577, 1601-1603 |
| 10b-M8: pointer to @sec-localsearch for "a budget the omega grid steps over" | **still owed** -> 10-C24 | row 5 has none |
| 10b -> 10: 10:962 "which of two viable encodings wins ... @sec-advanced measures it" (one owner of the paired numbers) | **settled in substance** | 10:909-952 owns the per-seed table, 10b:761-765 points to it and keeps the summary; the two are consistent (same csv); no change needed |
| 07-M7: 10 owns the restrictions table, stop citing 07 for the definition | **settled on 10's side** | 10:758-781 (`sec-combinatorial-restrictions`, defined once), 10:761-763; 07:664-668 cites it; the copy of the result remains in 07 -> 10-C26 |
| 04b: 10 owes its side of `max_use` | **settled** | 10:134-150; 04b:1565 cites both chapters |
| 06: forward promise "@sec-combinatorial gives the recipe" (06:910-912, 1100-1101) | **kept** | 10:1562-1585 (six steps); step 4 and the knee wording match 06:1097-1101 and 12-C22 |
| 07: line route cheaper at n >= 200, not ordered at n = 50 (07:316-337) | **settled** (no conflict) | 10 makes no per-route claim; 10:954-955 ("one evaluation is not cheaper") agrees with 10b:352-376 and 07:1108-1112; the "matrix route vs line route" comparison is the cost of the *metric*, not of a DE evaluation |
| 08 / 12: 10:36 now points to @sec-simulating-crosses for the three-object contract | **settled** | 10:84, 93 |
| 12-C22: "knee" wording at 10:1575-1576 | **settled** | 10:1575-1576 |
| 05 / 10: "candidate pool" | **settled** | no occurrence in 10 |
| 10-M19 ("all 10 seeds") | **still owed** -> 10-C31 | 10:1262-1264 |
| 10-M5 (orphans, stale freeze/docs/downloads) | **still owed** -> 10-C37 | render batch |
| 11b:201 / 11:306 / 12:222 "the encoding, not the algorithm, decides" (round 1) | **settled** | 11:654-659, 12:565-568 state the verdict on the N-key encoding at its budget |
| 90: `k_max`, `max_use` row sits under the "Advanced selection" table (90:330) while 10 defines it | **no change needed**; noted | 10:136 cites @sec-notation for `k_a` correctly |

## Checks with no finding

- Notation: `N_{e,\text{par}}` (no bare `N_e`), `\theta`, `GD`, `\alpha`, `\alpha_{\max}`, `\alpha_{\text{trunc}}`,
  `GD_{\text{ref}}`, `\theta_{\max}`, `V(\lambda)`, `\bar u_S`, `\omega`, `\lambda`, `\mathbf f` (hybrids) all as in 90;
  `\mathbf f^L` appears only in the line-route sentences (10:727). `\omega = \Delta\theta/\Delta u` is the
  reciprocal dimension of `\lambda` (10:413-421). `N_s` described as in 06/90 (10:228-231).
  The `\varepsilon`-constraint (10:1363) is a method name, not the ridge `\varepsilon` of 90:278.
- Numbers carried from 09 agree with 09 and with the csv: best feasible fine greedy 1.4227 (09:367-381;
  `R/03_de_select.R:231` writes 1.4226, the rounding of 1.42265), bound 1.5532 and `lambda* = 68.13`
  (live run), the 60-value grid (`10^seq(-6, -1, length.out = 60)`, 09:347 = 10:445), 16 multipliers
  (`10^seq(0, 2.5, by = 1/6)`), budgets 1.334 / 1.438 / 1.481 in the package roxygen, `B = 500` in the
  benchmark against 400 here (10:1325, 10b:1262), the 0.351 / 1.988 / 1.64 of 07 against the csv.
- Definitions: alpha against a same-size random subset (10:110-111 = 09:22-29 = 06 @sec-baseline);
  budget and ceiling (10:971-972, 176-178 = 09); the constraint is a penalty, not guaranteed met
  (10:978-981, 1430-1434 = 09:136-139, 02b:1186-1194); the line-encoded evaluation is not cheaper
  (10:954-955 = 10b:352-376 = CLAUDE.md).
- 10:210-218 (`greedy_w1` and `greedy_w3` equal truncation) agrees with 05b:468 and 05:1150-1160;
  the chunk asserts it and `sel_greedy()` at omega = 1 and 3 is above 0.0158.
- Promises 10 makes to later chapters, all kept: @sec-advanced verifies `decode_lines(rep(0, L))` =
  capped truncation (10:754-756; 10b:785-792), the partition matroid (10:398; 10b:229-250), @sec-bound
  (10:1476; 10b:990), @sec-scaling for the `converged` read at N = 10,000 (10:1293; 10b:1462-1470 and the
  non-converged bound), @sec-case-study (10:1585; 12 has the validation checklist).
- Opening: 10:41-48 says why it follows 09 (the discrete side, the decoder, `max_use`, the order of
  methods) and 09:95-97 hands exactly those over.

## Inbound `@sec-` citations of 10 (self-citations discarded; grep over `book/*.qmd`, one count per mention)

| Anchor in 10 | Mentions | From |
|---|---|---|
| `sec-combinatorial` | 52 in 17 files | `00:234, 879`; `02b:1194`; `04b:79, 1392, 1565`; `04c:1032, 2415`; `04d:891, 1016, 1020`; `04e:61, 1605`; `05:301`; `05b:472, 2759`; `06:1101`; `07:648, 654, 662, 736, 1113, 1245`; `09:96, 119, 138, 972`; `10b:50, 64, 66, 74, 115, 132, 203, 255, 315, 609, 652, 756, 799, 994, 1177, 1179, 1515, 1832, 1860`; `11b:805`; `12:565, 587`; `91:64`; `92:238`; `index:143` |
| `sec-combinatorial-restrictions` | 2 | `07:664, 668` |
| `sec-combinatorial-warm` | 1 | `12:570` |
| `sec-combinatorial-budget` | 3 | `10b:109, 717, 1878` |
| `sec-combinatorial-frontier` | 0 | (cited inside 10 only) |
| `tbl-combinatorial-budget`, `tbl-combinatorial-de-lines` | 1 each | `10b:717, 761` |

Total 60 mentions from other files (17 files; counting the table/figure labels). No broken `@sec-`
target from 10 (every `@sec-`/`@eq-` in 10 resolves: `eq-ocs-V, -alpha, -bound, -problem, -theta-max,
-weak`, `sec-ocs, -relaxation, -advanced, -bound, -scaling, -case-study, -choosing, -choosing-cost, -choosing-error,
-choosing-search, -collapse, -genomic-era, -heterosis, -notation, -ns, -baseline, -simulating-crosses, -why-not-g`).
The `tbl-`/`fig-` references that a plain grep for `{#` misses are defined by `#| label:` in the
chunks and resolve. Weak spots: `sec-combinatorial-frontier` has 0 inbound (the frontier numbers
are not quoted elsewhere), `-warm` and `-restrictions` 1-2 (12 and 07). The 16 unresolved targets in
a whole-book scan are 04c's `tbl-alphasimr-split-N` / `-paired-N` / `-pipeline-2` subtables and
04e's `fig-mating-acc-c`, not 10's.

### Inbound count per chapter (other files citing a `{#sec-|eq-|tbl-|fig-}` anchor the chapter owns; mentions / distinct files)

| Chapter | Mentions | Files | Chapter | Mentions | Files |
|---|---|---|---|---|---|
| 00 | 163 | 21 | 08b | 47 | 20 |
| 01 | 65 | 17 | 09 | 110 | 21 |
| 02 | 113 | 19 | **10** | **60** | **17** |
| 02b | 75 | 18 | 10b | 63 | 15 |
| 03 | 62 | 22 | 11 | 22 | 9 |
| 04 | 44 | 13 | 11b | 64 | 20 |
| 04b | 23 | 12 | 11c | 23 | 10 |
| 04c | 36 | 13 | 12 | 23 | 15 |
| 04d | 33 | 10 | 90 | 49 | 14 |
| 04e | 103 | 18 | 91 | 0 | 0 |
| 04f | 62 | 12 | 92 | 7 | 7 |
| 04g | 26 | 11 | 93 | 7 | 2 |
| 05 | 126 | 23 | 99 / index | 0 | 0 |
| 05b | 162 | 22 | | | |
| 06 | 137 | 24 | | | |
| 07 | 111 | 21 | | | |
| 08 | 63 | 19 | | | |

`91-package` has zero inbound citations: an appendix that the book never sends a reader to (only
its own entries, `index:...` lists the appendices). Not 10's. Chapter 10 has a job in the book (17
files, of which 10b is 19 of the 52 mentions of its main anchor and the rest are scope statements
in 00, 04b-04e, 05, 05b, 06; the results used by others are `max_use` (07, 11b, 04b), the warm-start
and budget findings (10b, 12) and the definition of the four restrictions (07)).

## Notes for the THREAD entry (when 10 is approved)

- "Takes from" lists `02b`; the text cites none of 02b. It does cite `01` (@sec-why-not-g), `03`
  (@sec-simulating-crosses), `05` (@sec-genomic-era), `05b` (@sec-heterosis), `06` (@sec-baseline,
  @sec-ns), `07` (@sec-choosing, -choosing-search, -choosing-cost, -choosing-error, @sec-collapse),
  `09` (@sec-ocs, @sec-relaxation and the six equations), `90`, and, forward, `10b` (@sec-advanced,
  @sec-bound, @sec-scaling).
- The assumption list is renumbered against 09 (one lens = 3 here, 5 in 09); 10b cites both.
- All figures of the three budgets are produced by the chapter's own calls (the only external file
  is `de_constraints.csv`, no producer); `search_benchmark.csv` is regenerated in this repository.
