# Part close, round 2: "Optimisation"

Scope: the three chapters `_quarto.yml` lists in this part, in order: `09-optimal-contributions`, `10-combinatorial-selection`, `10b-advanced-selection`. All APPROVED in STATUS-r2.md, each with a rewritten THREAD.md entry. Read-only on the book and on THREAD.md; `CLAUDE.md` is the user's and is listed, not edited. Line numbers are of the working tree on 2026-12-16 (09: 1005 lines, 10: 2209, 10b: 2733). I read the three chapters in full, the three THREAD entries with every `Owed` line naming them, `90-notation.qmd` (symbol tables), and the passages of 07, 11, 11b, 12, 90, 91 named in the task. One computation was run (below, C15); nothing was rendered.

Checks run: 1 notation, 2 names, 3 numbers, 4 redundancy, 5 reference graph, 6 transitions and promises, 7 part structure, 8 assumptions across chapters. Every `@sec-` of the whole book resolves to an owning file (script over `book/*.qmd`: no broken target in or into the part).

## Verdict

**No blocking finding inside the part.** Between the three chapters the contradictions that the earlier rounds opened are closed: the density of the greedy comparator (60 / 500 / 5,000 values) is named at every comparison in 10 and 10b; the capped-start mechanism is told the same way in 10 and 10b; the $N_{e,\text{par}}$ floor reads the same in `tbl-combinatorial-floor` and in 10b's cap-5 runs; the Frank-Wolfe certificate of 09 is declared for one multiplier, one budget, one draw, $N = 625$, and 10b says nothing is certified at $N = 10{,}000$; the assumption numbers 10b cites (09 item 5, 10 item 3, 10b:2561-2562) are the right ones.

Two **H** findings exist, both **outside the part** (owners 90/91 and 12), so the part does not wait on a fix in 09, 10 or 10b: part-optimisation-C1, C2. Everything else is M or L. Two items concern a decision of the user (C8 and the `CLAUDE.md` list at the end).

## Findings

### part-optimisation-C1 (H, owner 90 and 91) -- truncation called "the floor on diversity" after 10 asserts it is not
- 90-notation.qmd:740 ("Truncation selection ... The ceiling on gain and the floor on diversity"); 91-package.qmd:180 (`sel_truncation()` -- "ceiling on gain, floor on diversity").
- 10-combinatorial-selection.qmd:264-269 and 282-288: "It is not the $n$-subset of lowest diversity ... a plan confined to fewer lines loses more ... truncation is not the floor on diversity", asserted by chunk `truncation-not-floor` (10:271-280, `stopifnot(a_three > a_trunc)`); 09:594-598 says the same ("a minimum-diversity selection would exceed it").
- The glossary and the package page contradict a result the part asserts. Owners: **90**, **91** (reword to "the reference a gain-maximising plan never needs to go beyond", 10:287-288). Not owned by a chapter of the part.

### part-optimisation-C2 (H, owner 12) -- "converged and the gap large, keep going" contradicts 10b's protocol step 5
- 12-case-study.qmd:584-585 ("converged and the gap large, keep going (@sec-advanced)").
- 10b-advanced-selection.qmd:2675-2683 (step 5: "Converged and the gap large: the gap is the search headroom plus the integrality gap ... so a large gap is not by itself a reason to search longer"), 10b:2024-2031 (tiny instance: gaps 5.4 / 8.5 / 5.1 % "all of it integrality") and 10b:2621 (row 5 of `tbl-advanced-which`). 12 cites 10b for the opposite instruction. Same item in THREAD 10b Owed (`12`), still open. The same 12 passage also says "a gap is the sum of the optimiser's shortfall and the relaxation's" (12:585-587), which agrees with 10:1570-1573.
- Owner: **12** (the sentence), at its next review.

### part-optimisation-C3 (M, owner 10b) -- the grid construction at the 1% budget: failing in 09 and 10, "valid" in 10b, with neither chapter aware of the other's grid
- 09-optimal-contributions.qmd:261-267 (statement 3: the height of the best relaxation point inside the budget "is not an upper bound", "@sec-bound shows it falling below a feasible plan") and 09:367-377, 385 (live, 16-multiplier grid, `ocs_bound()` converged at 8,000 iterations: best relaxation point inside the 1% budget 1.3473, best greedy plan 1.4226); 10-combinatorial-selection.qmd:1746-1750 (same instance, "below the best feasible greedy plan").
- 10b-advanced-selection.qmd:1487-1503, 1566-1570, 1593-1595: on a **12-multiplier** grid the 1% row is **valid at 8,000 iterations** (1.5393 against a plan of 1.5202, point at $\alpha = 0.998\%$), "does not show that the construction fails there", and the failure is established only at 0.25 / 0.5 / 2 %. 10b does not mention that 09's 16-multiplier grid, at the same iteration count and the same budget, does fail.
- Both are true (different grids; 10b's plan set also differs). A reader of 09 then 10b finds "fails at 1%, converged" and then "does not fail at 1%, converged". The dependence on the grid, not only on the iteration count, is the missing sentence. 09's "@sec-bound shows it falling below a feasible plan" (09:266-267) is kept for three budgets of four, not for the 1% row of 10b.
- Owner: **10b** (one sentence at 10b:1566-1581 pointing to 09's 16-value instance; say the 1% row at 8,000 is grid-specific). 09:266-267 may add "at three of the four budgets of @sec-bound".

### part-optimisation-C4 (M, owner 10b) -- "the same" nominal budgets, different (`NP`, `itermax`) and seeds, so the numbers differ and 10b does not say so
- 10-combinatorial-selection.qmd:33-36 (`NP` x `itermax` = 120 x 250, 120 x 1000, 300 x 2000; seeds 1-10) against 10b-advanced-selection.qmd:908-911 (100 x 300, 100 x 1,200, 300 x 2000; seeds 1-3); 10b:341-345 says it runs `sel_de()` at 30,000 / 120,000 / the default "as @sec-combinatorial-budget does", and 10b:992-993 "which is what @sec-combinatorial-grid finds with seeds 1 to 10".
- DE means at 30,000 / 120,000 / 600,000 evaluations: 10, as recorded in THREAD, 1.3343 / 1.4384 / 1.4814 (10 seeds); 10b 1.3424 / 1.4502 / 1.4803 (3 seeds; recorded in THREAD, not re-run). Same conclusions, different digits: below the 60-value plan at the first budget, above it at the other two, level with the 500-value plan at the default, below the 5,000-value plan at all three. 10b's caption names its pairs; 10b's prose says "as 10 does".
- Owner: **10b** (one clause: "same nominal budgets, `NP` of 100 against 10's 120, three seeds against ten"); 10 needs nothing.

### part-optimisation-C5 (M, owner 11b) -- 11b's DE comparison still scoped to 10b's old 30,000 and to an unnamed greedy
- 11b-diversity-across-cycles.qmd:509-520 (DE `NP` 300, `itermax` 1000, 3e5 evaluations; "@sec-advanced states that its statements about the DE are statements about the budgets it runs, 30,000 evaluations in its benchmark"; the greedy is `sel_greedy_budget()`, density not named) against 10-combinatorial-selection.qmd:55-72 and 1754-1924 (DE at 30,000 / 120,000 / 600,000; passes the 60-value sweep from 120,000, not the 500- or 5,000-value sweeps) and 10b-advanced-selection.qmd:341-345 (also 120,000 and 600,000).
- 11b's result ("no evidence that DE finds better per-cycle plans than the greedy sweep", 11b THREAD) is compatible, but its framing "30,000 evaluations in its benchmark" is stale and 11b cites neither `@sec-combinatorial-budget` nor `@sec-combinatorial-grid`. Open since the 10 and 10b entries. Owner: **11b**.

### part-optimisation-C6 (M, owner 90 and 07) -- the warm-start sentences state more than 10 measured
- 90-notation.qmd:742-744 ("Warm start ... Not optional here: without it the differential evolution finishes below a plain greedy"); 07-choosing-metrics.qmd:1245-1246 (a cold `DEoptim` call "which @sec-combinatorial (later) reports finishing below plain greedy at its book scale (30,000 evaluations, a 1 % budget)").
- 10-combinatorial-selection.qmd:1182-1193, 1304-1330, 1356-1364: the cold-versus-warm effect was run at 30,000 evaluations only (cold 1.2011 against default 1.3401, THREAD); the warm-started DE is **also below** the 60-value sweep at that budget, above it at 120,000 and 600,000, and below the denser sweeps at all budgets; the $4.5 \times 10^5$ figure is "historical, no run recorded" (10:1185-1189). So "without it the DE finishes below greedy" is true of both arms at 30,000 and does not isolate the warm start. Open since the 10 entry. Owners: **90** (glossary), **07** (:1245-1246, scope to 30,000 and to the 60-value comparator).

### part-optimisation-C7 (M, owner 90, with 09 for one symbol) -- symbols the part uses that 90 lacks or clashes with
- $\omega$: 10-combinatorial-selection.qmd:440-449 and 10b-advanced-selection.qmd:204-206 give the unit (group coancestry per index standard deviation, reciprocal dimension of $\lambda$) and cite @sec-notation for the symbol; 90-notation.qmd:304 gives "index weight of the greedy score $\omega u_i - \theta$" with no unit. Open since the 10 and 10b entries.
- $B$ = number of random subsets resampled: 09:316 (caption), 09:603-628, 10:8, 10b:18, 10b:312-315, 12:41-50 and the whole of 05/06; 90-notation.qmd:573 has $B$ = field budget (joint allocation) and 90:53 $\mathbf{B}$ the parent-usage incidence matrix; no row for $B$ as a resampling count. Three meanings, one unlisted.
- $\varphi$: 09:415-419 (the concave objective of the duality gap) against 90:604, 611 ($\varphi$ in the selection-intensity table). $\Delta f$ (09:877-879, the paper's symbol; 90 has $\Delta F$, noted in 09). $F(\theta)$, $\bar u_g$, $\bar u_\lambda$, $\theta_\lambda$, $\theta_g$, $\mathbf{f}_{x,t}$, $\bar f_t$, $\mathbf s$, $\mathbf d$ of 09 (@eq-ocs-gap, @eq-ocs-gr, @eq-ocs-gr-delta): not in 90 (THREAD 09 Owed `90`).
- $\lambda$ = OCS penalty is consistent across 09 (:80, 234), 10 (:445), 10b (:1390) and 90:300 (with cross-warnings at 90:226, 90:380); $\theta_{\max}$, $V(\lambda)$, $\bar u_S$, $\alpha_{\text{trunc}}$ are in 90 (:293, 306-309) and used with those meanings; $k_{\max}$ (90:330) equals 10:159-175's `max_use`; $N_{e,\text{par}}$ is the same quantity in 09:13, 10:861, 10b:1371 and 90:75. No second symbol for any of these.
- Owner: **90** (rows for $\omega$'s unit, $B$ as resamples, the 09 symbols); **09** (rename $\varphi$ or accept the 90 note).

### part-optimisation-C8 (M, USER decision) -- the restricted direction: $\mathbf{R}$ in 09 and 90, $\mathbf{Q}$ in 02b
- 09-optimal-contributions.qmd:159 ("$\mathbf{R}$ the restricted direction") and chunk 09:166 (`R <- cbind(c(0, 1))`); 90-notation.qmd:608, 632 ($\mathbf{R}$, "restriction matrix ($n_t \times n_r$)"); 02b-response.qmd:1056-1092 ($\mathbf{Q}$, the same matrix, because $R$ is the response there, 02b:1053-1057). The matrices agree; the symbol does not. THREAD 09-M25. After the decision: `quant-writer` on 09 and 90, or on 02b. I did not pick one.

### part-optimisation-C9 (L, owner 10b) -- "candidate pool" against "candidate set"
- 10b-advanced-selection.qmd:387, 688, 810, 1277, 1983, 2476, 2534 write "candidate pool" (7 lines), and 3 lines write "candidate set"; 10 writes "candidate set" only (9 lines), 09 writes neither. The Metrics-and-prediction part settled "candidate set" (part-metrics-r2, "Checked"), and "pool" is also the heterotic pool, which matters in 10b:2534 ("a fixed candidate pool"). THREAD 10b Owed lists it. Owner: **10b**.

### part-optimisation-C10 (L, owner 09 or 10b) -- `ocs_bound()` has a 25-value default grid; 09 and 10 print a 16-value one, 10b says "every bound ... on that grid"
- 09-optimal-contributions.qmd:297-300, 385 and 10-combinatorial-selection.qmd:1551 pass `lambdas = 10^seq(0, 2.5, by = 1/6)` (16 values, 1 to 316); 10b-advanced-selection.qmd:1633-1638, 1643 reads the default (25 values, 0.1 to 1000; I confirmed `length(formals(ocs_bound)$lambdas) == 25`) and says "every bound quoted in this chapter is on that grid unless stated". The 16-value grid is a subset of the 25-value one (steps of $10^{1/6}$), so the minimiser ($\lambda^* = 68.13$, 8,000 iterations, 1.5532) is the same and the numbers agree; I recomputed bound 1.553244, $\lambda^*$ 68.129, 8,000 iterations. 09:286-290 reads as if the function's grid were the 16-value one. Owner: **09** (say the grid is passed, the default is 25 and contains it), or **10b**.

### part-optimisation-C11 (L, owner 10b) -- two different 1.5543 within 10b's reach
- 09-optimal-contributions.qmd:445-451: the certified bound term at $\lambda^*$ (B = 400) is 1.5543 (1.554325), duality gap 0.0011, against the computed 1.5532. 10b-advanced-selection.qmd:1763-1783 and 1963-1970: the benchmark's bound (B = 500, `search_benchmark.csv`, 1.554323) is also 1.5543, and 1.5543 minus 1.5532 is also 0.0011, there because of the draw of `gd_ref`. Two different mechanisms agree to five decimals. 10b:1967-1969 says the bound is "certified at one multiplier for the live B = 400 draw", which is right, but a reader can take the benchmark's 1.5543 for 09's certified one. Owner: **10b** (one sentence in the text under `tbl-advanced-round-reconcile`, 10b:1775-1789).

### part-optimisation-C12 (L, owner 10) -- what 09 "left to" 10
- 10-combinatorial-selection.qmd:43-45: 09 "left to this chapter ... the decoder ..., the per-line cap `max_use`, and the order in which to try methods". 09 hands over the first two (09:95-97, 118-119, 972-973) and the cost question (09:983-998) and sends "what a better search recovers" to @sec-advanced (09:513); it does not hand over an order of methods. Owner: **10** (drop or reword the third item).

### part-optimisation-C13 (L, owner 10b) -- the gap split of 09 is closed in numbers, not in words
- 09-optimal-contributions.qmd:505-513 promises that how much of the unspent budget (67 %) and of the remainder (23 %) a better search recovers "is the subject of @sec-advanced". 10b-advanced-selection.qmd:1690-1698 states hill closes 78 % and the 5,000-value sweep 73 % of the 0.131 gap; 10-combinatorial-selection.qmd:1860-1891 gives the unspent budget of the 5,000-value sweep (0.9993 % of 1 %). Together they say that the 5,000-value sweep recovers more than 09's unspent-budget share (73 % against 67 %) and so some of the "remainder"; no sentence relates the two. Promise kept in substance. Owner: **10b** (link to @tbl-ocs-gap), optional.

### part-optimisation-C14 (L, owners 09, 10, 10b) -- forward pointers inside the part are not marked
- 07 marks later chapters ("(later)", 10 times) and 08b "a later chapter"; 09, 10 and 10b use neither (grep: 0, 0, 0). 09 states results of 10 and 10b as present facts: 09:138-139 (10 "states that its returned plan is not guaranteed feasible"), 09:266-267 (@sec-bound), 09:292 and 453 (@sec-scaling), 09:513 (@sec-advanced); 10 states 10b's: 10:843-844, 1124, 1132, 1621-1623; 10b:58-62 states 10's results, backwards, correctly. All are kept in the target (checked, table below). Nothing is false; same pattern as part-metrics-C3. Owners: **09**, **10**.

### part-optimisation-C15 (L, owner 10b; THREAD) -- a 4-decimal assertion on a rounding tie
- 10b-advanced-selection.qmd:861-862 asserts `sprintf("%.4f", c(g_fine, g_500, g_5000)) == c("1.4226", "1.4814", "1.5177")`. I recomputed the 60-value plan on the live instance: 1.4226500 (seven decimals), $\alpha$ 0.006855, which is a tie at four decimals. `fmt(., 4)` and `sprintf` both gave 1.4226 here; THREAD (09 entry) records 1.4227 and 10's entry 1.42265. The assertion can flip on another platform's `sprintf` or BLAS; 09 and 10b print the value. Owner: **10b** (assert at five decimals or on a tolerance); the 1.4227 in the 09 THREAD entry is a slip of the file, not of the chapter (the chapter prints `fmt()`, frozen output is 1.4226).

### part-optimisation-C16 (L, owner 10) -- the strategy table of 10 does not point forward to the exact capped programme of 10b
- 10-combinatorial-selection.qmd:2107 (row "A cap and a budget, large candidate set": `sel_greedy(max_use = cap)`; "capped routes tie on index and differ in cost") and 2192-2194 ("something simpler is as good on index") against 10b-advanced-selection.qmd:2368-2460, 2594-2605 (the capped problem is a b-matching with an exact LP optimum; `greedy_cap` is 0.000142 below it and four of five rows are capped truncation, 0.000337 below). 10's reading holds (within 0.03 %); 10b's row 2 is the fuller advice, and 10 carries no pointer to it. Owner: **10** (one forward pointer, @sec-advanced-headtohead, marked later).

### part-optimisation-C17 (L, owner 10b, optional) -- redundancy between 10 and 10b
- The 60 / 500 / 5,000-value comparison is developed in full in 10-combinatorial-selection.qmd:1754-1924 and again, with the local searches added, in 10b-advanced-selection.qmd:957-1027 (the values are asserted equal at 10b:860-862, so no number differs). The capped starting-plan mechanism is developed in 10:1036-1121 (the DE) and in 10b:530-661, 2357-2366 (the local search), and 10b cross-references 10 (10b:1308, 2365). Penalty units are stated in 09:104-141, 10:1138-1151 and 10b:516-522, consistently. Ownership as it stands is defensible (10 owns the DE-against-sweep result, 10b the local search); 10b:990-1000 repeats 10's interpretation and could cite it. No finding beyond cross-reference.

## Items outside the part that the part's results touch, checked

| Statement | Location | Reads against | State |
|---|---|---|---|
| truncation "floor on diversity" | 90:740, 91:180 | 10:264-288 | false: C1 |
| "converged and the gap large, keep going" | 12:584-585 | 10b:2672-2683 | contradicted: C2 |
| warm start "not optional ... below a plain greedy" | 90:742-744; 07:1245-1246 | 10:1182-1376 | over-stated: C6 |
| DE of 11b at 3e5 evaluations, "30,000 in its benchmark" | 11b:509-520 | 10:55-72, 10b:341-345 | stale scoping: C5 |
| `ocs_quadprog(f, gebv, lambda)` on the hybrid `s1[["f"]]` | 08b:1485-1490 | 09:936-959 (QP on the 50 x 50 line matrix) | open, 08b (THREAD 09-C31) |
| "the multi-trait index $u_i$ in @sec-ocs" | 02:1137-1141 | 09:30-31 (takes `ctx$index` from 03, defines none) | open, 02 |
| "See @sec-ocs and @sec-g-singular" for the `1e-8` ridge | 05:2345 | 09 (no ridge statement) | open, 05 |
| `w_cross` of the half-decade grid is 10's `flat_from` | 05:1170-1178; 10:464-467 | 10:521-527 | open, 05 (rename), then 10 drops the clause |
| "Not a constraint on which hybrids to sell, as in @sec-combinatorial" | 04d:1016 | 10:82-91 (the $n$ crosses go forward into testing, increase and the next cycle) | open, 04d |
| capped DE rows "a few thousandths" stated without the starting-plan fact | 07:733-742, 1105-1120 | 10:1036-1121, 10b:530-599 | 07:1114-1117 now says "only without a cap and at one of two scales", true against 10b:1137, 1197-1217; the starting-plan fact itself is still not in 07 (M, 07) |
| Finding 4 "every restriction slack" | 07:648-745 | 10:896-1132 | 07:707-737 now says diversity and $N_{e,\text{par}}$ slack, cap reached in 2 of 3, pool balance 0, neither arm `sel_de()`: settled |
| "no sharp knee" / "gives the recipe" | 06:1099-1101; 12:459-462, 554-559 | 09:669-670, 10:2137-2169 | settled |
| the Lagrangian bound, the stalling criterion | 12:580-587 ("not a certificate"), 11:500, 647-659 | 10b:1621-1633, 2478-2507 | agree |
| $\alpha_{\text{trunc}}$ and $\theta_{\max}$ rows of 90 | 90:306-307 | 09:595-603, @eq-ocs-theta-max | agree |
| $GD_{BS}$ "maintain, do not maximise" | 90:126 | 09:58-60, 10:136-139 ("monitored ... not a target") | open, 90 (THREAD) |

## Promises and their keepers (09 -> 10 -> 10b)

| Promise | Where made | Keeper | State |
|---|---|---|---|
| decoder, `max_use`, "returned plan not guaranteed feasible" | 09:95-97, 118-119, 136-139, 972-973 | 10:159-175, 695-844, 1148-1151, 1170-1180 | kept (10 says it three times) |
| "the iteration count that converges here does not at $N = 10{,}000$" | 09:290-292, 453 | 10b:2478-2507; 10:1586-1590 (flag FALSE in k of n production rows) | kept; 10b does not report a gap for uncapped rows |
| certificate only at $\lambda^*$, B = 400, 1% budget, $N = 625$ | 09:451-453 | 10:1579-1583; 10b:1627-1633, 1966-1969, 2706-2709 | kept, same scope in all three |
| "what a better search recovers is the subject of @sec-advanced" | 09:511-513 | 10b:1690-1698 and 10:1860-1891 | kept in numbers (C13) |
| "@sec-bound shows it falling below a feasible plan" | 09:266-267 | 10b:1487-1503 | kept for 3 of 4 budgets at the converged count; 1% row grid-dependent (C3) |
| bound as a convergence check, gap = optimiser + relaxation | 09:379-381 | 10:1566-1590; 10b:1685-1698, 2672-2683 | kept |
| greedy sweep at 60 values scoped in 09 | 09:337-343, 505-511 | 10:556-577, 1754-1924; 10b:957-1027 | kept: "60-value" named at every comparison in 10 and 10b |
| local search "before the DE" | 10:1356-1376, 2120, 2163 | 10b:786-1087, 2651-2671 | kept (the 10 numbers are the 3-seed, B = 500 cached ones, labelled) |
| $N_{e,\text{par}}$ floor: binds with no cap and under cap 5, slack under cap 4 | 10:1989-2090 | 10b:1302-1366, 2616-2620 | kept; both give 5 plans and best 0.673 under cap 5 and floor 30, the seed at 25.714 against 30 |
| "$N_{e,\text{par}}$ is a second restriction ... the end of @sec-ocs-qp says where it enters" | 09:14-17, 975-979 | 10:857-869 (table of four restrictions), 10b:1219-1379 | kept: the discrete problem carries it only through `make_fitness_fast()` / `sel_de_fast()` |
| capped DE rows are starting plans | 10:1085-1121 | 10b:530-661, 2357-2366 | kept; the two chapters name the same plans (best greedy of eight seeds = 1.1097, capped truncation 1.1056 at cap 5) |

## Checked and consistent (so the next reader need not redo it)
- **Assumption list.** 09:42-63 items 1-6; 10:105-139 restates them in another order and says so (10:105-111: "the index is the truth" is 2 here and 3 there; one lens 3 and 5; no dominance 5 and 2; the causal panel, item 4 there, is inside item 1 here; the same-size reference, item 4 here, is not in 09's list). 10b cites "@sec-ocs, assumption 5; @sec-combinatorial, assumption 3" (10b:2561-2562) for the one-lens item: correct on both. 10b:117-122 restates "unchanged" the two load-bearing ones (inbred parents, `f` a Gram matrix). The 10b-only scales (tiny instance, seed 5, 6 + 6 lines, B = 2000; the 100 x 100 production factorial) are named as such.
- **Penalty.** `make_fitness()` absolute excess times 1000 (09:104-113, 10:1138-1151, 10b:519-522); `make_fitness_fast()` and `ls_objective()` divide by the budget (09:110-112, 10:856, 10b:519-522, 1322). Three statements, one fact.
- **Names.** "Stalling criterion, not a certificate" for `converged` in 09:289-290, 10:1542-1547 (and the file column `bound_certified` named "more strongly than it deserves"), 10b:1626-1628, 2492; $N_e$ never appears in the part (all $N_{e,\text{par}}$); `max_use` = `cap` = $k_{\max}$ defined once (10:159-175), used with that meaning in 09:116-119, 09:965-968 and 10b:269-271, 1729; "benchmark book scale" / "benchmark production scale" / "package production scale" / "cached-run scale" defined in 10:141-157 and used with those meanings by 10b:69-84, 298-309; $\theta_{\max}$ in 09:76, 10:1531, 10b:1619, 1890.
- **Numbers read across.** $\alpha_{\text{trunc}}$ 4.12 % (09:603 prints it live; 10:198-203; 10b:538-599: infeasible truncation 1.992 at 4.12 %); truncation $N_{e,\text{par}}$ 13.0, capped (cap 4) index 0.820 at 0.326 %; bound 1.5532 at $\lambda^* = 68.13$, 8,000 iterations in 09, 10:1561-1563, 10b:1661-1665 (recomputed here); 60-value best plan 1.4226 at $\alpha$ 0.6855 % (C15), 500-value 1.4814, 5,000-value 1.5177 in 10 and 10b (asserted at 10b:860-862); the 0.131 gap (09:449-451, 10b:1690-1698, 0.1306); 20-value greedy 1.378 (10:570-573, 10b:853-859, 2662). The values quoted for `search_benchmark.csv` are labelled with $B = 500$ wherever they stand beside live ones (10:1366, 1578; 10b:312-319, 1775-1783).
- **Window of $\omega$.** 09:337-343 says "$\omega$ above about $10^{-2}$ returns truncation, below about $10^{-5}$ nearly the maximum-diversity plan"; 10's chunk `window-ends` gives truncation from about 260 times `w_crossover` (5.4e-5, so about 1.4e-2) and the first rise at about 0.03 times it (1.8e-6): "about" holds at the upper end and is loose at the lower (from frozen output, stale; not re-run).
- **Transitions.** 09 opens from @sec-choosing-recommendation and says it states the $\alpha$ half (09:11-20); 10 opens from 09 (10:41-49; C12 for one item); 10b opens from 10 (10b:58-67), names its own two scales against 10's package scale (10b:69-84) and spends the 09 pointers to @sec-advanced, @sec-bound and @sec-scaling (all three ids intact; `sec-bound` retitled).
- **Part structure.** 09 -> 10 -> 10b progress: 09 poses, bounds and does not search; 10 searches heuristically on a 60 / 500 / 5,000-value comparator; 10b adds structure, a valid bound, an oracle and scale. 09 uses 10 and 10b as forward pointers only (C14); 10 reads 10b's cached file (`search_benchmark.csv`) and says so (10:146-147, 1366-1376); nothing in 09 depends on a number of a later chapter.

## Carried Owed items between the part's chapters, and from it

| Item | State |
|---|---|
| 09 -> 10: decoder, `max_use`, feasibility sentence | settled (10) |
| 09 -> 10b: limits of bound and certificate at larger $N$ | settled (10b:1627-1633, 2478-2507, 2706-2709) |
| 10 -> 10b: density of the greedy comparator everywhere | settled (10b) |
| 10 -> 05: rename `w_cross`, then drop 10:464-467 | open, owner 05 |
| 10 -> 07: Finding 4, the drop-in code, cold `DEoptim` sentence | Finding 4 settled; the starting-plan fact and the cold sentence open (C6, table), owner 07 |
| 10 -> 11b: pointer to `@sec-combinatorial-grid` and sweep scoping | open (C5), owner 11b |
| 10 -> 11, 12: "the encoding, not the algorithm, decides" | settled in 11:644-659 and 12:565-568 (read true against 10b) |
| 10 -> 90, 10b -> 90: $\omega$ unit, $p = 3$, $\mathcal A$, warm-start glossary | open (C6, C7), owner 90 |
| 10 -> 04d (:1016) | open, owner 04d |
| 10b -> 12: "converged and the gap large, keep going" | open (C2), owner 12 |
| 09 -> 08b (:1485-1490, `ocs_quadprog` on the hybrid `s1[["f"]]`) | open, owner 08b |
| 09 -> 05 (:2345 ridge), 09 -> 02 (:1137-1141 index) | open, owners 05, 02 |
| 09-M25 $\mathbf R$ against $\mathbf Q$ | open (C8), USER |
| 09 -> `quant-Rwrite`: "proportional penalty" wording in `R/03_de_select.R:189`, `R/04_fast_metrics.R:389`, `R/12_search.R:24, 133`; optional `ocs_bound()` duality-gap attribute | open, `R/` |
| 10 -> render batch, 09 -> render batch, 10b -> render batch (`_freeze` of 09 is dated Nov 16, of 10 Nov 16, of 10b Nov 15; `" 2"` duplicates `typ 2.json` in `_freeze/09-...`, `html 2.json` in `_freeze/10-...` and `10b-...`, `typ 2.json` in `_freeze/10b-...` are present on disk; `devtools::install()`; `make_downloads.R`; Typst widths of `tbl-ocs-relaxation`, `-thin`, the 10 grid/floor/strategy tables and the 10b header hyphenation; the `mclapply` chunks of 10b) | pending for all three; not evidence about content |

For the user, not edited (`CLAUDE.md`): (1) the `ocs_bound()` bullet: "measured invalid at all four budgets tested at book scale" holds at 2,000 and at 8,000 iterations on three of four (the 1% row is valid at 8,000 on 10b's 12-value grid, 10b:1487-1503, C3), and "a discrete plan at the same diversity can beat it" is imprecise by @eq-ocs-weak (09:257-260); (2) `CLAUDE.md:109` "4.5e5 evaluations aren't enough to beat greedy on ~100 integer dimensions", without budget or comparator (10:1185-1189 calls it historical); (3) "HiGHS cannot solve MIQP" against the chapter's version-scoped statement (10b:1845-1865); (4) "A violation becomes a proportional penalty inside `sel_de`'s fitness": absolute excess in `make_fitness()`, divided by the budget in `make_fitness_fast()` and `ls_objective()` (09:104-113); (5) `regenerate.R ocs_panel` is missing from the command list; (6) the `CLAUDE.md` bullet that `regenerate.R` records `bound_certified` and writes `NA` gaps where it is FALSE agrees with 10b:2498-2507; the file column keeps its stronger name (10:1543-1545).

NOT VERIFIED by me: any rendered HTML or Typst; the THREAD numbers I quote for the DE means (C4) and for the cold arm (C6), which I took from the entries and did not re-run; the 3-seed benchmark means in 10:1366-1376 and 10b:1052-1066, read from the files by the chapters; the claim that 10b's tiny-instance and production results hold on another machine.

## Inbound `@sec-` count table

Count = occurrences of `@sec-<id>` in another file, for every `{#sec-...}` the chapter owns (script over `book/*.qmd`, self-citations discarded, a citation followed by a non-identifier character; appendices and `index` included). A raw grep over-counts: `grep @sec-advanced` also matches `@sec-advanced-lsvsde`, `-conventions`, etc. and 10b's own citations.

| Chapter | Inbound | Files | From the other two chapters of the part | From outside the part | Ids with 0 inbound (any file) |
|---|---|---|---|---|---|
| 09-optimal-contributions | 92 | 21 | 10: 16, 10b: 17 (33) | 59 in 19 files | `sec-ocs-constraint`, `sec-ocs-qp`; `sec-ocs-assumptions` 1 (10:106), `sec-ocs-budget` 1 (04c) |
| 10-combinatorial-selection | 63 | 17 | 09: 4, 10b: 27 (31) | 32 in 15 files | `sec-combinatorial-greedy`, `-de`, `-frontier`; `-restrictions` 2 (07), `-cached` 2, `-grid` 7, `-strategy` 2, `-budget` 1, `-bound` 1, `-warm` 1 (12) |
| 10b-advanced-selection | 72 | 15 | 09: 4, 10: 33 (37) | 35 in 13 files | `sec-advanced-facts`, `-gram`, `-maxsum`, `-matroid`, `-conventions`, `-lazy`, `-defast`, `-rounding`, `-multiobjective`, `-which`, `-headtohead`, `sec-ffree`, `sec-notreach`; `sec-localsearch` 3 (all 10), `sec-bound` 5, `sec-scaling` 4, `sec-oa` 2, `sec-advanced-lsvsde` 2, `sec-defast-restrictions` 10 |

By id, outside and inside the part: `sec-ocs` 73, `sec-relaxation` 17 (10: 7, 10b: 10); `sec-combinatorial` 47; `sec-advanced` 46. No chapter has zero or one inbound reference; 09 is cited from 21 files, 10b from 15. The thinnest links are 10 <- 09 (4 citations, all pointers forward), 10b <- 09 (4: @sec-relaxation, @sec-bound, @sec-scaling, @sec-advanced), and 09 <- 07 and 08b (07: 4, 08b: 1); each is a pointer that does its job. Within 10b, the thirteen sections with no inbound id are form ids cited inside the chapter only (its own `sec-advanced-which`, `-headtohead`, `-conventions` are cited from within 10b and from no other file; no other chapter needs to). **Broken `@sec-` targets: none** in the part or from any file into it (the script resolved every id of the book).
