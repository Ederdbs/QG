# 09-optimal-contributions -- continuity check, round 2, iteration 1 (chapter mode)

Chapter: `book/09-optimal-contributions.qmd` (766 lines; ids `sec-ocs`, `sec-relaxation`). First chapter of Optimisation (09 -> 10 -> 10b). Read: CLAUDE.md, `_quarto.yml`, 90-notation, THREAD entry of 09 (round 1) and every Owed line naming 09, `part-metrics-and-prediction-r2-verdict.md`, and the text of 02, 02b, 05, 06, 07, 08b, 10, 10b, 04e, 12 at the lines cited. Read-only: nothing edited, THREAD.md untouched. Not run: `quarto render`, the chunks of 09. Lines are `file:line` in the current working tree. IDs continue the round-1 numbering (round-1 it1 ended at 09-C25).

Owner key: THIS = chapter 09 changes; EARLIER-NOW = an earlier chapter is edited now; OWED-LATER = goes to the Owed list of a later chapter or to the user.

## 1. Owed items naming 09: state at this iteration

| Owed item (source) | State | Where |
|---|---|---|
| metrics-C14c / part-metrics-C5 / 08b-C5: 09:25-28 promises a `traits` matrix and "what accuracy to expect" | STILL OWED, text unchanged | 09-C26 (H) |
| 02 / 03 / 05b / 04g "wants preserved": 09:49-51 against 02:1411 "not a target either" (02 it3-verdict) | STILL OWED, text unchanged | 09-C27 (H) |
| 09-M13 (L): `tbl-ocs-thin` caption "one for rel_sd" (09:577); `seed1` raw label (09:541, 548-549) | STILL OWED | 09-C40 |
| 09-M14 (L): "checks the change in the bound value at each lambda grid it is given" (09:432-434) | STILL OWED | 09-C40 |
| metrics-C9 (cost paragraph; no richness/A-NE/G_st promise) | settled for richness and A-NE; NOT settled for G_st (the pointer sends the reader to chapters that never compute it) and the line-route sentence misquotes 07 | 09-C28, 09-C29 |
| 02b "keep true": restricted direction written R in 09, Q in 02b | STILL OPEN, and 90 sides with 09 | 09-C34 |
| 04c-E2 (optional): no id on "Setting the budget" (09:436) | STILL OPEN, optional | 09-C40 |
| 04b / 07 `max_use` against `upper` ("same in kind, not the same constraint", 09:721-733) | KEPT TRUE (04b:1565-1566 says "analogue") | - |
| 07 (09-M12a) factor of two: 07:1226-1231 now says "no single factor ... about 2 in one resampling analysis at N = 20 ... about 14, 3 and 2" | SETTLED, matches 09:664-679 | - |
| 10b (09-M12b, c) "at that diversity"; `one diversity lens` | SETTLED: 10b:999-1006 states weak duality correctly; 10b:1832 cites 09 assumption 5; 10b:1188 says 09 "has been rewritten" and that is true | - |
| 02b (09-M12c) Kempthorne and Nordskog read status | SETTLED in 02b:1053-1054, 1220 | - |
| 10 side of `max_use` / `decode()` (09:87-89, 103-105, 724, 732) | SETTLED: 10:41-45, 139-145, 395, 615-632 | - |
| 10b pointers: closing the gap (09:351 -> `sec-advanced`), N = 10,000 (09:269 -> `sec-scaling`), `sec-bound` (09:245) | KEPT: 10b:1527 "at N = 10,000 that value did not converge"; 10b:1445; `sec-bound` at 10b:990 | - |
| 04e: contributions attach to hybrids, optimal cross selection concerns within-pool crosses (09:196-204) | KEPT: 04e:61, 1221-1222, 1644-1645 | - |
| 06:1099-1100 "@sec-ocs shows the frontier ... finds no sharp knee" ; 02:14, 1137-1141 "lambda sweep" ; 12:41, 88, 554, 559 | KEPT | - |
| `quant-Rwrite`: "proportional penalty" wording at R/04:368 and R/12:24,126 | PREMISE WRONG, strike it: `make_fitness_fast` divides the violation by `alpha_max` (R/04_fast_metrics.R:410) and `ls_objective` by `scale_a` (R/12_search.R:32), so those functions ARE proportional; only `make_fitness` is absolute (R/03_de_select.R:209) and its roxygen already says so (R/03:183-190) | 09-C37 |
| CLAUDE.md "same diversity can beat it" (09-M12d) and "proportional penalty ... `sel_de`'s fitness" | STILL OWED to the USER (not touched) | table 4 |
| render batch / `docs/` / downloads; `ocs_panel_sweep.csv` untracked | CSV is now tracked (`git ls-files` returns it); `book/downloads/09-optimal-contributions.R` shows `M`; freeze and `docs/` not judged here | - |

## 2. Findings

### H

- **09-C26 (H) THIS. 09 promises what 08b disclaims (metrics-C14c, part-metrics-C5; blocks 09's close).**
  - 09:25-28: "@sec-genomic-prediction shows how a real programme obtains a `traits` matrix to hand to `stage1_build()` and what accuracy to expect."
  - 08b hands over one column: `traits_G <- data.frame(trait1 = as.numeric(scale(u_hat[cand])))` (08b:1468) and the contract text "`traits` an N x n_traits matrix" is cut to one column (08b:1450-1455). 08b:1478-1483: "First, it is one trait ... the multi-trait fit that would give it ... is not run here". 08b:1592-1595: multivariate prediction named as not done.
  - 08b:1514-1518: the CV0 figure "is not a forecast for a real programme, and nothing here says that the low end of Finding 5's grid is the realistic one". What 08b gives for accuracy is a measurement on a simulated factorial and a published range (Technow), explicitly not an expectation.
  - So "a `traits` matrix" (multi-trait) and "what accuracy to expect" are both promised by 09 and withheld by 08b. The promise is 09's; 08b's text is correct.
  - Fix in 09 only: one trait, and what accuracy depends on (training set design, 08b's CV0/CV1/CV2), not what to expect. No change to 08b.

- **09-C27 (H) THIS. "the between-pool term GD_BS that a hybrid programme wants preserved" contradicts the book's stance on GD_BS.**
  - 09:47-52 (assumption 5): "With inbred parents alpha acts on the total GD_T, which contains the between-pool term GD_BS that a hybrid programme wants preserved, so a budget on alpha does not isolate the within-pool loss."
  - 02:1411 (@tbl-keystone): GD_BS is "monitored, not minimised as a symptom of drift, and not a target either", and 02:1509-1510: holding GD_BS "is thus neither necessary nor sufficient" for holding the heterozygosity. 00 and index say "monitored" (index:64). 03 and 05b were corrected to this wording in round 2 (their Owed items are marked settled). The Owed line "-> 09: 09:50-51 ... the direct contrary of 02:1411" is the only one of the five still unsettled.
  - The part of the sentence that is true and supported (alpha acts on GD_T, so it does not isolate the within-pool loss; 02:1410, 02b:1196-1203, item 3 of the 02b list) does not need "wants preserved".
  - Not mine to change but to be recorded for the user: CLAUDE.md ("to be *preserved*, not minimised") and `R/01_metrics.R` roxygen carry the "preserve" wording the book has dropped.

### M

- **09-C28 (M) THIS. The line-route sentence quotes 07 as saying more than 07 says.**
  - 09:748-754: @sec-choosing-cost "reports ... that the line route is slower per call at N = 2,500, n = 50 and cheaper only for large n".
  - 07:319-337 (the fourth reading of the cost table): "The line route is cheaper than the matrix route at n = 200 and above, and the two are not ordered at n = 50"; at N = 2,500, n = 50 the cached values (6.9 against 10.0 us, `book/data/cost_per_eval.csv`) are "a few microseconds of a single cached run, against a timer that resolves about 1 us: not an ordering". 09 turns a non-ordering into "slower".
  - The conclusion 09 draws ("the route that scales, not a faster call at the scale of this chapter") is what 07 supports; the intermediate clause is not. N = 22,500 "only the line route exists" is right (07:332-333).
  - Also 09:748: "the matrix route and the line route of @sec-collapse agree to numerical precision" is 07's identity (07:117-127); fine.
  - Owner: 09 (replace "slower ... at N = 2,500, n = 50" by 07's wording).

- **09-C29 (M) THIS. The chapter says it states the problem 07 recommends, and states half of it.**
  - 09:11-15: "@sec-choosing-recommendation recommends putting theta (computed on lines) and N_e,par into the optimiser ... This chapter states the optimisation problem that recommendation defines".
  - 07:1086-1104: the two metrics are the proportional loss alpha (item 1, "compute it by the line route") and N_e,par (item 2, a floor entering `make_fitness_fast()` as a penalty). 09 says theta where 07 says alpha (alpha is a function of theta and `gd_ref`, but it is the quantity 07 recommends and 09 constrains).
  - The problem of @eq-ocs-problem has no N_e,par, and the printed `make_fitness` (09:87-93) carries no N_e,par term. The reader learns this only at 09:736-739 ("the fitness printed above carries only the budget (and, when set, `max_use`), not N_e,par"), about 725 lines after the opening. Part of what the opening promises is not stated by the chapter, and the chapter's only definition of the problem is the alpha half.
  - Also 09 never says why it follows 08b (the previous chapter). The opening picks up 07 across 08 and 08b, which is acceptable as the opening of a part, but the Optimisation part opens without one sentence saying that the Metrics-and-prediction part has delivered a metric set and a source of values (08b) and this part spends them. The only link to 08b is the traits/accuracy sentence of 09-C26.
  - Owner: 09. Say in the opening that the problem stated is the alpha half of 07's recommendation and N_e,par is a second restriction discussed at 09:736-739.

- **09-C30 (M) THIS (+ 91/01 pointer). The "G_st" clause sends the reader where it is not computed, and spells the symbol differently.**
  - 09:757-759: "This chapter computes none of them, nor Nei's G_st (`gst()`); where they are computed, and at what cost, is @sec-choosing-cost and @sec-choosing-recommendation."
  - `grep` of 07 for `gst`, `G_{st}`, `G_{ST}`: no match. 07's validation list is A_ret, the decomposition, N_s, F_drift/F_hom (07:1119-1146), with A-NE as an added item (07:1148-1186). `gst()` is described only in 01:721-723 and 91:149 ("Nei's Gst, selected against non-selected"). So for G_st the pointer is false, which is the round-1 metrics-C9 defect reduced to one term.
  - Symbol: 09 writes $G_{st}$ (09:758); 90:268 writes $G_{ST}$ (Nei's between-pool share), 00:696 and 08:181 $G_{ST}$. The `gst()` function computes "selected against non-selected" (91:149), which is not the between-pool `Gst_Nei` of 90:277. Two quantities, one name; 09's use is the first and is spelled as the second.
  - Owner: 09 (drop `gst()` from the sentence, or point to @sec-coancestry / @sec-package for it, and spell it as 90 does). The allelic-richness and A-NE half is now true.

- **09-C31 (M) EARLIER-NOW (08b) + THIS. The predicted-value hand-off to 09's QP does not connect.**
  - 08b:1485-1490: "The second consumer of predicted values is `ocs_quadprog(f, gebv, lambda, ...)` of @sec-ocs ... `s1[["f"]]` and the 250 predictions have that shape".
  - 09:693-700 and the chunk at 703-719 run `ocs_quadprog(ctx$fL, line_merit, ...)`: a 50 x 50 LINE matrix and a merit per LINE (mean index of the hybrids using it), on the truth. The hybrid-level contribution problem of 09 is the 0/1 problem of @eq-ocs-problem, and 09:181-187 restricts hybrid contributions to {0, 1/n} on purpose. A continuous QP over `s1[["f"]]` and per-hybrid predictions (what 08b describes) is not demonstrated in 09 and is not what 09 recommends.
  - 09 never says how a predicted line merit is formed from `u_hat` (the same mean over a line's hybrids, with the prediction error of 07 Finding 5 attached). 09:739-741 says only that "the merit here has no correlated prediction error" and points to @sec-choosing-error.
  - Owner: 08b (EARLIER-NOW, one clause: the QP of 09 takes `fL` and a merit per line) and 09 (one sentence in the QP section: a predicted merit is the mean of `u_hat` over the hybrids that use the line, same call).

- **09-C32 (M) THIS. Forward dependencies not marked as later.**
  - 07:167, 07:1184, 07:1226 and 08b:1486 mark `@sec-ocs (later)` / `(a later chapter)`. 09 marks none of its own forward references, although several claims rest on a later result:
    - 09:245 "@sec-bound shows it falling below a feasible plan" (10b:990-1050; the experiment is 10b's).
    - 09:263-269 "the iteration count that converges at this scale does not at N = 10,000 (@sec-scaling)": the claim is 10b's measurement (10b:1527, 1445), and 09 itself says at 430-434 that it "does not measure larger lambda or larger N".
    - 09:343-351 "closing it is the subject of @sec-advanced".
    - 09:87-89, 103-105, 724, 732 `decode()`, `max_use` "defined and enforced in @sec-combinatorial".
    - 09:196-204 @sec-mating.
  - The convention the book uses is "(later)"; the part reordering (parts no longer lean on later ones) makes 09 the place where a reader meets 10 and 10b for the first time. Same defect class as part-metrics-C3.
  - Owner: 09. Mark 09:245 and 09:269 at least (they carry a result, not a pointer).

- **09-C33 (M) THIS. The penalty paragraph describes `make_fitness()` only, and 07 recommends `make_fitness_fast()`.**
  - 09:96-105 and @tbl-ocs-penalty: "the price per unit of alpha is the same at every budget", `penalty = 1000`, absolute excess (matches R/03_de_select.R:209).
  - The objective 07 puts in the optimiser (07:1086-1104; 10b:421, 934-935) is `make_fitness_fast()`: violation divided by `alpha_max` (R/04_fast_metrics.R:410), `penalty = 5`; and `sel_local_search()` divides by `scale_a` (R/12_search.R:32). In those, a 10% overshoot costs `5 * 0.1` index units at every budget, i.e. the price is NOT budget-dependent; the statement of 09:99-101 is false of them.
  - 09 never says that it describes one of two fitness functions with opposite scaling. 10b:421 says it ("expressed in units of the budget"), so the information exists, but 09 states the property as one of "the constraint" (09:121 "the constraint is enforced by a linear penalty"). 09:99 should name `make_fitness()` as the one described and note the other.
  - Owner: 09 (one sentence). The round-1 Owed to `quant-Rwrite` (R/04:368, R/12:24,126 "absolute excess") is wrong and is to be struck: those functions are proportional.

### L

- **09-C34 (L) 02b / 90 / THIS. The restricted direction has three symbols.** 09:137-140 and chunk 143-146: `\mathbf{R}` and code `R`; 02b:1053-1067, 1092-1163: `\mathbf{Q}` (`R` is the response there, 02b:1056-1057); 90:608, 632: `\mathbf{R}` (restriction matrix) next to scalar `R` (response, 90:604). 09 follows 90 and the code argument; 02b departs from both on purpose to avoid the clash with `R`. One quantity, two symbols across 02b and 09/90. Owner: 90 and 09 adopt `\mathbf{Q}` as 02b (EARLIER-NOW 90, one row), or 02b is changed; not decided here. Same "keep true" Owed as in round 1, still unfixed.

- **09-C35 (L) THIS. N_e,par is used in a table and three places without definition or pointer.** 09:11-13, 471-474 (@tbl-ocs-frontier column, plotted from `ne_parents()`), 736-739, 755. 09 never cites @eq-catalogue-ne-par, @sec-catalogue-neparents or 07:1096-1100. The symbol is the same everywhere (no `N_e` plain appears in 09; checked), and 90:75 has the row. What is missing is the definition a reader of a table needs: lines, usage counts, (sum k)^2 / sum k^2. One cross-reference.

- **09-C36 (L) THIS. The caveat section keeps the paper's symbols while the chapter says it renamed them.** 09:172-175: Gomez-Romano's G "is written f here, because G is the VanRaden matrix of this book". Then @eq-ocs-gr-delta (09:657-662) writes `\mathbf{G}_{x,t}` and `f_t` again; 09:661-662 says "(written f and f-bar elsewhere in this book)", but `\Delta f` is not a symbol of 90 (90:77 has `\Delta F`, the rate of inbreeding, and `\bar f` is the mean of the matrix, 90:81). Same quantity (a coancestry matrix) with two symbols inside one chapter and one scalar (a rate of coancestry) with a symbol 90 does not carry. Either keep the paper's symbols and say so once, or rename.

- **09-C37 (L) THIS. QP cap and discrete cap are not on one scale in the example.** 09:726-729: `upper = 0.20` at n = 60 is `max_use` = 24, while the default cap used by every discrete plan of 10 is `ceiling(2 * n_sel / n_lines) + 1` = 4 (10:132-145, 320, 333). The table at 703-719 (at least 5 lines at the 20% cap, 09:735-736) therefore shows a concentration that no plan of 10 or 10b can reach. The text says "same in kind, not the same constraint", which is true; it does not say the example's cap is six times the book's default. 04b:1565-1566 depends on the analogue wording and stays true.

- **09-C38 (L) 05 + THIS. 05:2345 sends the reader to 09 for something 09 does not say.** 05:2340-2345: `optimal_contributions()` and `ocs_quadprog()` add `diag(1e-8)` and "its effect on the optimum is not measured here. See @sec-ocs and @sec-g-singular." 09 mentions neither the ridge nor `1e-8` (grep: only 09:254 "positive semi-definite" and 09:415 a tolerance). Owner 05 (drop `@sec-ocs` from the pointer) or 09 (one clause on the ridge in the QP paragraph). Not a broken label.

- **09-C39 (L) THIS. The four differences are listed in other words than 02b's.** 09:132-135: "equality against inequality, expectation against realisation, a trait against GD_T, closed form against search". 02b:1176-1210: (1) Form: equality, linear, closed form against inequality on a discrete selection solved by search; (2) expectation against realisation; (3) which quantity is restricted; (4) equality against inequality (not worked out). 09 splits item 1 into two and keeps the fourth as a duplicate of its first. Same content, different count; a reader checking against 02b finds a mismatch. Owner 09 (cite the four as 02b numbers them or say "the four of @sec-response").

- **09-C40 (L) THIS. Carried form items.** (a) 09-M13: `tbl-ocs-thin` caption (09:577) "one for rel_sd" against the header "rel. s.d."; @tbl-ocs-panel-spread prints the raw row label `seed1` (09:541, 548-549) for "the value of seed 1". (b) 09-M14: 09:432-434 says `ocs_bound()` "checks the change in the bound value at each lambda grid it is given"; it tests the change of the minimum over the grid between iteration counts (R/12_search.R:336-352) -- 10:1287-1290 words it as "until the value changes by less than". (c) 04c-E2 optional: "Setting the budget" (09:436) has no id; 04c:2376-2382 cites it in words. (d) 09:699 "value of the line against a tester" does not cite the combining-ability section it comes from (@sec-heterosis-gca-sca, 05b) although 10b:1206-1209 does. (e) 02:1137-1141 cites @sec-ocs as where "the multi-trait index u_i" is; 09 defines nothing of u_i and sends the reader to @sec-simulating-crosses (09:26-27): point 02 at 03 or 09 at 02.

### Observations (checked, consistent; no finding)

- Notation: theta, GD, alpha, alpha_max, alpha_trunc, theta_max, gd_ref, V(lambda), omega, u_i, c, w_a = k_a/(2n), f and f^L are each one quantity, with 90 rows (90:285-318), in 09 and in 10, 10b, 12. `N_e` plain does not appear in 09. `\bar H_ref` (round 1) is gone. lambda in 09 is the OCS penalty and is the one 90:226, 08b:1488 disambiguate.
- Definitions: the ceiling alpha_trunc is "the alpha at which the constraint stops binding, not the largest alpha any n-subset reaches" in 09:438-443 and 06:1052-1056 and 10:240-243; the budget alpha_max is the policy value in 09, 90:296, 12:88-90. 06's chunks call it `attainable` in code; the book's word is "ceiling" (04c:2364, 10b:1902, 12:554). Same quantity, consistent use.
- Numbers: nothing quoted in 09 is hard-coded; the factor-of-two figures (09:664-679) match 07:1226-1231; 12:41 `n = 60` matches. The 20-draw alpha_trunc mean 0.037 (09:612-613) and the 40-draw range of 06:1090-1092 are different nulls (B = 250 against 300) and the chapters do not compare them.
- Assumptions: A2, A5, A7, A8 cited as `@sec-era-programme` resolve to 05:62 (THREAD's "Takes from: 00" should read 05); A5 as stated in 05:128-150 is a statement about the marker panel being the causal set for `simulate_data()`, and 09 drops it in the panel experiment and says so (09:499-503). 10b:1832 cites assumption 5 of 09; matches. 05b:2755-2762 ("the diversity constraint stays additive") matches 09 assumption 2.
- Lineage: 02b:1031-1039, 1220-1224 and 09:125-161, 176-179 agree on what was read (Methods of Meuwissen 2020; K&N problem statement only).
- Keys `kempthorne1959`, `gomezromano2016`, `meuwissen1997`, `meuwissen2020`, `gorjanc2018`, `boyd2004` are in `book/references.bib`.

## 3. Cross-reference graph

Owner map of the ids 09 defines: `sec-ocs` (09:1), `sec-relaxation` (09:207), equations `eq-ocs-alpha`, `eq-ocs-problem`, `eq-ocs-theta-max`, `eq-ocs-gr`, `eq-ocs-V`, `eq-ocs-weak`, `eq-ocs-bound`, `eq-ocs-gr-delta`. No `fig-ocs-*` or `tbl-ocs-*` is cited from another chapter (they are chunk labels).

Outbound (09 -> other files), all 31 distinct targets resolve, none broken:
05: `sec-era-programme`, `sec-genomic-era`; 06: `sec-baseline`, `sec-catalogue`, `eq-catalogue-alpha`; 07: `sec-choosing-recommendation`, `sec-collapse`, `sec-choosing-cost`, `sec-choosing-error`; 08b: `sec-genomic-prediction`; 02: `sec-subdivided`; 02b: `sec-response`, `sec-response-genic`, `tbl-response-restricted`; 03: `sec-simulating-crosses`; 04e: `sec-mating`; 10: `sec-combinatorial`; 10b: `sec-advanced`, `sec-bound`, `sec-scaling`. Cited zero times from 09: 05b (gca/dominance), 01.

Inbound (self-citations discarded; one count per file, from `grep` at this iteration):

| Label | Total | Files | Per file |
|---|---|---|---|
| `sec-ocs` | 75 | 21 | 10: 9; 02b: 8; 10b: 7; 12: 7; 11: 6; 02: 4; 04b: 4; 04d: 4; 04e: 4; 04f: 4; 07: 4; 00: 2; 06: 2; 92: 2; index: 2; 04c: 1; 05: 1; 05b: 1; 08b: 1; 11b: 1; 90: 1 |
| `sec-relaxation` | 11 | 2 | 10: 6; 10b: 5 |
| `eq-ocs-weak` | 8 | 2 | 10b: 7; 10: 1 |
| `eq-ocs-bound` | 6 | 2 | 10: 4; 10b: 2 |
| `eq-ocs-problem` | 3 | 2 | 10: 2; 90: 1 |
| `eq-ocs-theta-max` | 3 | 3 | 10: 1; 10b: 1; 90: 1 |
| `eq-ocs-V` | 3 | 3 | 10: 1; 10b: 1; 90: 1 |
| `eq-ocs-alpha` | 1 | 1 | 10: 1 |
| `eq-ocs-gr`, `eq-ocs-gr-delta` | 0 | 0 | inside 09 only |

Reading: the chapter has a job (75 inbound in 21 files; every Optimisation, Mating, Evidence and Foundations chapter that needs the constraint cites it). Not cited from 01, 03, 04, 05-adjacent 06 beyond two, 08, 04g, 11c, 91, 93. `sec-relaxation` is read only by the two Optimisation successors, which is where it belongs. The two key results (@eq-ocs-weak, @eq-ocs-bound) are cited by 10 and 10b only, so no chapter before 09 depends on them; no forward dependency from an earlier chapter on 09 beyond the pointers `(later)` of 07 and 08b (07:167, 1184, 1226-1231; 08b:1486) and the pointers of 02, 05 that read `@sec-ocs` without "later" (02:14, 1137; 05:2345; 06:1099-1100; both are forward references from earlier chapters, unmarked in 02 and 06; not 09's to fix).

## 4. Owed items to carry (for the THREAD entry, once 09 is approved)

- To 09 (this chapter): 09-C26, C27 (H); C28, C29, C30, C32, C33 (M); C35, C36, C37, C39, C40 (L).
- To 08b (EARLIER-NOW, one clause): 09-C31.
- To 90: 09-C34 (`\mathbf R` against 02b's `\mathbf Q`); a row or note for the local symbols of the relaxation if the user wants them ($\bar u_\lambda$, $\theta_\lambda$, $\mathbf c_\lambda$ appear at 09:215-217 and are not in 90; optional).
- To 05: 09-C38 (pointer).
- To the USER (not touched): CLAUDE.md "same diversity can beat it" and "a proportional penalty inside `sel_de`'s fitness" (09-M12d), the "to be *preserved*" wording about `GD_BS` (09-C27 note), and the missing `regenerate.R ocs_panel` entry in the command list (neither CLAUDE.md nor 91/92 lists it, although 09:535-537 calls it reproducible).
- Strike: the round-1 Owed to `quant-Rwrite` (R/04:368, R/12:24,126) -- premise wrong (09-C33).
- Render batch: unchanged from round 1 (freeze and `docs/` of 09, 10, 10b, 90; the 08b clause above; legend collision of @fig-ocs-relaxation; Typst widths of @tbl-ocs-relaxation and @tbl-ocs-thin).
