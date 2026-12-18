# 04c-alphasimr-pipeline -- round 2, iteration 1, verdict

Chapter: `book/04c-alphasimr-pipeline.qmd` (2367 lines). IDs below are round-2 IDs (`04c-D*`, `04c-M*`) and are independent of the round-1 IDs that THREAD.md still carries (04c-M10, M16, E6, D1 ...). Consumed: `it1-audit.md` (R), `it1-refs.md` (B), `it1-continuity.md` (C), `it1-nature.md` (X), `it1-panel.md` (P). The audit's saved objects (`scratchpad/ch04c/run1..run12/out.rds`) were reloaded and recomputed here; they are evidence of what the chapter produces over 12 executions, not of the chapter's own text.

VERDICT: REJECTED

Founders from MaCS are not reproducible across processes, so the verdicts are judged as statements that must stay true under any render. The conditional wording of the Step 8 verdicts is the correct response to that and is not itself a finding; the findings below are the places where the prose is false or unsupported under every draw (D1, D2, D6), where a quantity does not mean what the prose says (D3, D5), or where an inference has no uncertainty although the draw-level data to supply it exist (D4).

## DISQUALIFYING FAILURES

- **04c-D1** [criterion 7, 5] 04c:2182-2189 (merges R1, B1, C1, foundations-C1) -- "@sec-heterosis infers, and says it has not shown, that selection on cross performance is the only process considered there that can move frequencies according to where the dominance is". 05b:2869-2878 does not say it: it says drift is independent of $d$, per-line selection is independent of $d$ only if $d$ is independent of the additive effects, genotypes and noise (sufficient, not shown necessary), that this condition "does not hold in the generating model of the loop that @sec-alphasimr runs, where $d_k = \delta_k|a_k|$", so per-line selection "can move frequencies in a way that depends on $d$", and cross-performance selection "responds to $d$ directly". No exclusivity is stated; `grep "only process"` finds the phrase in 04c alone. The source is attributed something it withdrew, and 04c's own generator (04c:420-423, `R/13_alphasimr_bridge.R:85`) is the case 05b names. The second clause (alignment $\operatorname{cov}(d,y^2)$ built or eroded cycle by cycle, untested here) matches 05b:2880-2882 and is not part of the failure. Fix type: TEXT-ONLY.

- **04c-D2** [criterion 1, 2] 04c:1318-1322 (merges R3, C2) -- "when the criteria are multi-trait best linear unbiased prediction (BLUP) predictions of the genetic values that index is the optimum, so the Smith-Hazel gap is a property of an index on phenotypic records and not a defect of the default". 02b:880-911 proves $\mathbf b = \mathbf a$ for the joint multi-trait best linear PREDICTOR with means and covariance matrices KNOWN, and states "The argument does not cover best linear unbiased prediction (BLUP) with estimated fixed effects, nor estimated covariance matrices" and that it fails for non-joint (single-trait) predictors; 02b:988-991 adds that it says nothing in favour of the particular $\mathbf a$ of the default. The sentence drops all three conditions and uses the result to exonerate `weights = NULL` (Lynch & Walsh / Smith-Hazel: the optimum is $\mathbf P^{-1}\mathbf G\mathbf a$ with the covariances of the criteria actually used). The step also estimates nothing. Fix type: TEXT-ONLY.

- **04c-D3** [criterion 1, 4] 04c:1664-1690 (R8; part of X16) -- the prose reads `GD_T_other` as "diversity at every other site falls with divergence" and builds on it ("the direction is the one @sec-heterosis gives for drift"). `GD_T_other = sum(h[!fixed]) / length(h)` (chunk, 04c:1573) has all sites in the denominator, so moving a site into the `fixed` class lowers it with no change at any other site. Recomputed from the 12 saved executions: the fall of `GD_T_other` from split 0 to 1000 is 0.070-0.076 and the composition term `GD_T_other(0) * fixed_diff(1000)` is 0.056-0.059, i.e. 77-84 % of the fall (12/12); the per-site mean over non-fixed sites, `GD_T_other/(1 - fixed_diff)` on the table means, goes 0.308-0.314 (split 0) -> 0.294-0.298 (split 100) -> 0.292-0.294 (split 1000): a real fall of about 5 % between 0 and 100, then flat. The printed quantity overstates the fall about five-fold and the sentence describes a per-site quantity the table does not hold. "The rise in `GD_T` comes entirely from sites fixed for opposite alleles" survives (`GD_T_fixed` exceeds the net rise), and the direction of the per-site mean holds in 12/12 executions, so the repair is of what is said, not of the conclusion. Fix type: TEXT-ONLY (the per-site mean is computable inline from `sw_mean`).

- **04c-D4** [criterion 3, 2] 04c:1714-1717, 1749-1754 and the Step 8 trait declaration at 1462-1466 (merges P1, X2, the scale half of X14, AUD-05) -- the sentence "the fall of the additive part of the GCA variance accounts for more of the rise in the ratio than the growth of the dominance part" is a qualitative comparative claim with no dispersion, built on `gca_only()`: absolute components of different splits are mixed (additive at one split, dominance at another), the counterfactuals leave about a third of the change as an unreported interaction (0.16 + 0.098 vs 0.094 -> 0.202 in the freeze), and the covariance term is frozen at its split-0 value. Two things make it fragile. (a) The trait of Step 8 is rescaled per draw (`addTraitAD(mean = 0, var = 1)` on that draw's pooled founders, `R/13_alphasimr_bridge.R:85`) and the chapter never says so (04c:1462-1466 writes the call without `mean`/`var`); `sum(a^2)` over 12 draws I generated ranges 0.82-6.5, and the between-draw coefficient of variation of `GCA_var` is 0.19-0.34 at split 0 and 0.62-0.81 at split 1000 (12 executions), so means of absolute components are dominated by scale outliers: an undeclared assumption that the inference uses. (b) Draw-level resampling of the same 20 + 20 draws (1000 bootstrap replicates per execution, seed 1) gives a 95 % interval for `gca_only("add") - gca_only("dom")` that includes zero in 9 of the 12 saved executions (lower limits -0.067 to +0.013; several executions share draws), although the point estimate is positive in 12/12. The audit's "12/12" rests on point estimates only. The scale-free quantities are not affected: `GCA_var_dom/GCA_var` rises (about 0.09-0.11 -> 0.19-0.24) and the additive fraction falls (0.88-0.94 -> 0.74-0.88) in every execution, which is why the ratio and the per se-GCA correlation can stay. Also, a two-point contrast (splits 0 and 1000) cannot see a rise-then-fall of `GCA_var_dom` (AUD-05: 0.046, 0.045, 0.076, 0.050), so "not distinguishable from zero" at 1781 is a statement about the endpoints only. Fix type: TEXT-ONLY (withdraw the ranking and the `gca_only()` sentence, keep the measured changes, state the normalisation) or small CHUNK (about 6 lines: each component as a fraction of that draw's `GCA_var`, draw-level interval); either is sufficient, the claim cannot stay as it is.

- **04c-D5** [criterion 5] 04c:42-44, `cap_pipeline` (R9 (i)) -- the caption defines the printed column `alpha` as "the diversity-loss budget". `R/11_stage2.R:138` computes `alpha = (gd_ref - GD) / gd_ref`, the realised loss; the budget is `alpha_max` (`:137`), not printed (the scenario name carries it in percent). In the frozen render the budget "0.63" shows `alpha` 0.0050. Same symbol, two quantities, in the one table the reader compares with "the attainable ceiling" of 04c:2236-2241. Fix type: TEXT-ONLY (caption).

- **04c-D6** [criterion 7] 04c:767-770 (B3) -- "@mackay2020 treat [transgressive segregation], with heterosis and inbreeding depression, as consequences of one mechanism: favourable alleles dispersed between the parents, plus directional dominance". Read in the local PDF (extracted text, points 3 and 4 and the conclusions): "Transgressive segregation results from the dispersion of favorable alleles between parents. With directional dominance, heterosis is likely to occur"; "Both are most simply explained by dispersion of favorable alleles, which in the case of heterosis must also show directional dominance". Transgressive segregation needs dispersion alone; directional dominance is added for heterosis (and inbreeding depression is its evidence). The attribution adds a condition to the case where the source does not. Fix type: TEXT-ONLY.

## NON-DISQUALIFYING OBSERVATIONS (record; fifteen accumulated, which alone would reject)

- **04c-M1** 04c:2147-2150, 2260-2263 (X1, X13, X25) -- "with a dominance trait behind it" and "so that testcross selection has something real to select on" are design intent, but the chapter's own measures give a per se genetic value that correlates 0.90-0.997 with GCA (0.954 -> 0.901 in the sweep, 0.997 in Step 6) and a dominance share of GCA variance of 0.6-20 %, and no Step 8 arm removes dominance or selects per se. The role of dominance in the Step 8 response is untested; the sentence is placed under "What is inferred" but is not labelled untested. The arms requested by X1/X13 are not required (see dismissals). TEXT-ONLY.
- **04c-M2** 04c:1139-1140, 1213-1242 (X4, X15, X30, P3) -- "What this chapter adds is the finite-pool and sample-variance factors": the corrected and textbook forms differ by at most 0.007 (audit/chapter) against cell s.e. of observed means 0.004-0.037, so the 20-draw check cannot discriminate them (max |z| 1.63 vs 1.91, neither near the Bonferroni point); six of eight z are negative and the cells share tester draws; the Jensen Monte Carlo adds independent Gaussian noise to a fixed GCA vector, a surrogate for sbar_i that sum to zero over candidates, and is described as "the design actually run". The chapter claims only "no cell is shown to differ", which is true; the resolution limit and the surrogate nature are not stated. TEXT-ONLY.
- **04c-M3** 04c:68-71, 2198-2256 (X5, X26, R9 (ii)) -- "runs on it exactly as it does on the book's own simulated data" and the heading "unchanged" rest on `nrow(X) == 36` and the call returning. The contract checks (`X` in [0,1], `f` symmetric in [0,1], row counts, `fL` square) exist in `tests/testthat/test-alphasimr.R:8-20`, not in the chapter. In 5 of 12 executions the attainable ceiling (`ref_truncation` alpha) is <= 0 (-0.0175 ... -0.0001) and the five `DE_alpha` rows are identical, so the table does not exercise the constraint; the prose covers that branch conditionally ("Depending on the draw ... may warn") and `warning: false` (`_quarto.yml:109`) hides the warning it refers to, so the reader of a render does not know which branch they have. Acknowledged and circumscribed, hence not disqualifying; the table is a smoke test and the text should not call it more. TEXT-ONLY; optional small CHUNK (print `alpha_max`, make the branch inline).
- **04c-M4** 04c:73-96, 567-576 (X7, P7) -- the autogamous contrast ("None of Steps 2, 4 and 6 would have a job there", "`varD = 0` for the whole life of the programme", "selecting throughout on a line's own phenotype") is exact for fully inbred lines and not for the segregating generations that Step 5's own table shows (F2-F5 `sdG > 0`, dominance deviations present), nor for hybrid rice or sorghum, which are autogamous hybrid crops with testcrosses and combining ability; "is itself the evidence for [directional dominance]" (04c:427) omits that epistasis can also produce inbreeding depression (Mackay's wording is "easy to find", which the sentence strengthens). Scope the identity to released inbred lines. TEXT-ONLY.
- **04c-M5** 04c:558-565 (R6, C5, X9) -- "that same disequilibrium" remains after three random matings and "the gametic-phase disequilibrium @sec-response defines": 02b:415-424 defines the covariance term of @eq-response-ld whatever produced it and calls it gametic-phase disequilibrium when selection produced it; 04c's ratio is `varA/genicVarA` (the HW expectation with $\alpha_k$), a different object, as 04c:534-543 itself separates; no measurement of the sampling disequilibrium or its decay is given for the residual ratio. TEXT-ONLY.
- **04c-M6** 04c:1678-1682 (X16) -- "`runMacs2()` returns the sites that segregate in the pooled sample" is stated as a software fact with no source, under "What is inferred", with no assertion in the chunk. In the 12 draws I generated (splits 0, 100, 1000, four seeds each, 750 sites) the number of pooled-monomorphic sites was 0 in every draw, so it holds in what was run; it is an observation of those draws, not a documented property. TEXT-ONLY (word as observed), or one-line assertion in `split_draw`.
- **04c-M7** 04c:2112-2117 vs 2160-2162 (P8, forking part of X10) -- the pooled gene-diversity means are declared constructed after looking at the data and every diversity conclusion "exploratory", then the text names a "supported reading" under the Bonferroni family that contains those same constructions. In the 12 executions all diversity and response statistics are beyond 2.98 (12/12), so the branch printed is the stable one, but the vocabulary contradicts itself. TEXT-ONLY.
- **04c-M8** 04c:37, 2066-2076, 1849-1856 (R13, P4) -- "at the last cycle" statistics carry different numbers of selection rounds: `mean_tc_*` three (lines drawn from the pool recombined from cycle-3 elites), `hybrid_meanG` and `gd_A/B` four, `gd_pool_*`, `GD_BS`, `F_ST` four. The asymmetry is stated for the figure (1849-1856) and not where the response (+2.78, +2.67 and +3.21) is summarised in one sentence. TEXT-ONLY.
- **04c-M9** 04c:2152, 2168, 2180, 2196, 2317 (R12, X24, P8) -- the R object name `t_crit` is printed in prose as a symbol; its value appears three paragraphs earlier (2085-2086). TEXT-ONLY (inline value).
- **04c-M10** cross-reference accuracy to earlier chapters, all fixable now in 04c: 04c:799-800 sends the halving of heterozygosity to @sec-hp-inbreeding (00:643-708 has no selfing; the statement is in @sec-hp-cycle, 00:88-95; R2, B2, C6, 00-C2); 04c:1331-1332 "that @sec-response does not treat" (02b:870-878, 981-986 names the AlphaSimR/phenotype case; what 02b does not do is measure the gap; R4, C3); 04c:1399-1402 "a paper that chapter did not read" (02b:1050-1052: problem statement read, solution not; R5, C4); 04c:2280-2282 "relaxes ... A5 (linked sites, every site a QTL) and A7 (directional dominance)" (05 keeps marker panel = causal set as A5's limit, 04c:446-447 itself says so; A7 is "no dominance enters any metric", and no 04c metric has dominance; C8); 04c:2242-2245 "the same ceiling @sec-combinatorial computes ... defined there and in @sec-baseline" (ceiling defined at 06:925-945 and in 09's "Setting the budget"; `ref_truncation` occurs only in 12-case-study and 04c by grep; C9); 04c:532-533 "Their ratio is the whole subject of @sec-limits" (11c has two questions; C15); 04c:1434-1436 rests the asymmetry on @sec-cycles although the principle is A3/@sec-hp-cycle, earlier (C16). TEXT-ONLY.
- **04c-M11** 04c:328 (Bulmer effect named with no source; `bulmer1971` is in the bib and cited in 02b:426; B8) and 04c:867-869 (maize F2 yield loss, no source beyond the 04c halving result; B9). TEXT-ONLY.
- **04c-M12** in-chapter term/symbol consistency: "`reps` is the plant idiom for locations" (04c:459-464, 1093-1099, 1266-1268) while 04c:2290-2292 and 04d:31-36, 139-146 say one environment and replicates of plot error only, so $\sigma^2_e/(t\,r)$ holds because there is no location effect (C11; heading "How many testers, how many locations" must stay, 04e:67 quotes it); `rrs_cfg[["n_sel"]]` = lines per pool at 2238-2239 vs `n_sel` = hybrids in the `stage2_select()` call (C12); `cor_with_H` vs 90:608, 646-647 ($W$ is the aggregate genotype, $H$ the heterosis vector of 04c:680-688; C13, rename optional); "same three-object contract" at 2333 vs the four of `{X, f, hybrids, fL}` at 47 and 70 (C17). TEXT-ONLY (the rename is an optional CHUNK change).
- **04c-M13** clarity, economy, redundancy (X12, X20, X21, X27, X28, C18) -- no stable statement of what the chapter found; ten captions repeat `founder_note`; Step 7 repeats 02b:920-1020 with declared additions; long conditional paragraphs. Non-disqualifying alone; listed for the accumulation rule. Not binding on the writer.
- **04c-M14** (programmer) `R/13_alphasimr_bridge.R:47-64`, roxygen of `alphasimr_founder_pools()` -- see "Ruling on the MaCS wording" below.
- **04c-M15** (programmer, after the final render) five tracked `" 2"` duplicates of this chapter (R11): `book/_freeze/04c-alphasimr-pipeline/execute-results/html 2.json`, `typ 2.json`, `figure-html/fig-alphasimr-cycles-1 2.png`, `docs/04c-alphasimr-pipeline 2.html`, `docs/04c-alphasimr-pipeline_files/figure-html/fig-alphasimr-cycles-1 2.png`; CLAUDE.md requires the `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` list to be empty. `book/downloads/04c-alphasimr-pipeline.R` must be regenerated after the last `.qmd` edit.

## RULING ON EVERY X ID (nature, advisory)

| ID | Ruling | Reason |
|---|---|---|
| X1 | upheld, reduced -> M1 | wording of what dominance does in Step 8; the additive-control and per se arms are not required: the chapter makes no claim that testcross selection beats per se selection |
| X2 | upheld -> D4 | ranking without uncertainty; my bootstrap includes zero in 9/12 executions; AUD-05 included |
| X3 | dismissed, scale part -> D4 | the claim is "the A x B hybrid level responds", and the selected-minus-control contrast removes the shared trend; whether divergence-induced heterosis contributes is stated untested (2181, 2189); cycle 0 has no testcross by construction (the NA row). The unstated unit goes into D4 |
| X4 | upheld -> M2 | |
| X5 | upheld -> M3 | |
| X6 | dismissed | the chapter states the pair as one pair; the claim at 304-320 holds: Steps 1-7 bit-identical in 12/12 fresh executions (audit), and `identical(rs_ma, rs_mb)` held in 12/12; structurally ensured by `set.seed()` before each founder draw |
| X7 | upheld -> M4 | |
| X8 | dismissed | the percentage depends on `mean = 10`, which is declared in Step 2, and the chapter says it "is not calibrated to a crop" (730-732) |
| X9 | upheld -> M5 | |
| X10 | dismissed, forking part -> M7 | paired difference, paired s.d., t and n are reported (the interval is derivable); the family of 11 and the exploratory status are declared; the t-scale dependence on n_rep is inherent to a paired t |
| X11 | dismissed | tolerance and its reason are stated (816-819, 861-865, "the check is statistical"); max |z| 1.24, deterministic (seed 55) in 12/12; the identity is derived algebraically, the chunk claims no more than |z| < 4 |
| X12 | -> M13 | clarity, non-binding |
| X13 | upheld, reduced -> M1 | as X1; the per se arm is not required |
| X14 | partly upheld -> D4 (undeclared normalisation) | the response/Step 6 comparison and the drift-dominated scale are dismissed: different population, scheme and accuracy, no claim made; the scale limit is declared (2191-2196) and the loss table gives the control's loss; the selected-minus-control diversity difference is exploratory and said so |
| X15 | upheld -> M2 | "increase replication" not required |
| X16 | upheld -> D3 and M6 | |
| X17 | dismissed | 04c:1724-1729 compares $\lvert 1-2\bar p\rvert$ with `mean(abs(1 - pA - pB))`, the same statistic (AUD-07); the Step 6 value 0.144 is a different statistic and is not the one compared |
| X18 | dismissed for the chapter; roxygen -> M14 | a `runMacs2()` pair inside the chapter would measure a position within a process, not a rate (see ruling below) |
| X19 | dismissed | 04c:1315-1336 already states what Step 7 is and is not and why it stays |
| X20 | -> M13 | non-binding |
| X21 | -> M13 | non-binding |
| X22 | dismissed | hard-wiring conclusions would make the prose depend on a draw; the audit shows every unconditional sentence held in 12/12 executions and the conditional ones 9-11/12, which is the design working. 04c:2105 already prints the smallest response |t| |
| X23 | dismissed, scale part -> D4 | the loss numbers are in @tbl-alphasimr-loss; the F_ST denominator is already said (2189-2191); generalisation limited by the scale is declared (2191-2196) |
| X24 | upheld -> M9 | |
| X25 | upheld -> M1 | |
| X26 | upheld -> M3 | |
| X27 | -> M13 | non-binding |
| X28 | dismissed | the overloaded symbols ($\alpha$, $r$, $t$) are each flagged where introduced (04c:596-597, 950, 1094-1096); the owner of the $t$ entry is 90 (C14) |
| X29 | dismissed | as X6 |
| X30 | upheld -> M2 | |

## RULING ON EVERY P ID (panel, advisory)

| ID | Ruling | Reason |
|---|---|---|
| P1 | upheld -> D4 | the effect-scale heterogeneity is reproduced (CV above); I found no systematic shift in `sum(a^2)` with split in 12 draws (0.82-6.5, no ordering shown), so it is heterogeneity, not bias, as P1 says; the ranking built on absolute components is what fails |
| P2 | dismissed | the Bonferroni verdict printed in the earlier renders is not the current behaviour: all response and diversity statistics are beyond 2.98 in 12/12 executions; the wording is conditional; mean, s.d. and n are reported; raising `n_rep` is not required |
| P3 | upheld -> M2 | |
| P4 | upheld -> M8 | |
| P5 | dismissed | I ran 200 draws of the chapter's `be_draw()` at q = 0.05 (same population, seeds 501-700): mean gap -0.0082 (s.e. 0.0056), -1.3 % of the prediction, z = -1.47; the panel's hand estimate of several percent is not supported; "both small" holds at the resolution of the check |
| P6 | dismissed | as X11 |
| P7 | upheld -> M4 | |
| P8 | upheld -> M7 and M9 | |
| P9 | dismissed | a fixed internal seed would make the 48 paired draws identical; the sweep tables show between-draw s.d. > 0 and the paired s.d. in the tables are non-zero; in my 12 draws the seeds gave 12 different genotype hashes |
| P10 | dismissed | the scale limit is declared at 2191-2196 and 2303-2319, and the control's loss is in @tbl-alphasimr-loss; no claim is made at another `n_sel` |

## RULING ON THE REF CHECK (B) AND CONTINUITY (C) IDS

| ID | Ruling |
|---|---|
| B1 = R1 = C1 | -> D1 |
| B2 = R2 = C6 | -> M10 |
| B3 | -> D6 (verified by me against the local PDF) |
| B4, B5, B6 | UNVERIFIED, non-decisive: locators and unread sources are declared as such in the text (04c:400-401, 429-430, 1014-1015, 1373-1374); each quantity attributed is asserted in a chunk or derived (see NOT VERIFIED) |
| B7 | information for the 02b owner; nothing false in 04c |
| B8, B9 | -> M11 |
| B10 | bibliographic form (missing URL of `gorjanc2022`): quant-editor / quant-refcheck, not mine |
| B11 | dismissed, optional |
| R3 = C2 | -> D2 |
| R4 = C3, R5 = C4, C8, C9, C15, C16 | -> M10 |
| R6 = C5 | -> M5 |
| R7 | see ruling below; dismissed as a chapter finding, M14 for the roxygen |
| R8 | -> D3 |
| R9 | (i) -> D5, (ii) -> M3 |
| R10 | dismissed: HTML and PDF are separate executions, hence separate founders; the audit found no unconditional sentence that flips sign across 12 executions |
| R11 | -> M15 |
| R12 | -> M9 |
| R13 | -> M8 |
| C7 | OWED to 05 (05:19-22 says 03 and 04c do not map onto A1-A8; 04c:2277-2282 and 03:183-186 do) |
| C10 | OWED, user decision carried (index, 04d, 11c, CLAUDE.md); not a 04c finding; see ruling below |
| C11, C12, C13, C17 | -> M12 |
| C14 | OWED to 90 |
| C18 | -> M13, no action |

## RULING ON THE MaCS WORDING

Measured here, six fresh `Rscript` processes, `runMacs2(nInd = 24, nChr = 5, segSites = 150, split = 100)` called four times after `set.seed(7)`: the first call differs from the second in 6/6 processes, calls 2-4 are identical to each other in 6/6, and the value of calls 2-4 differs across processes in four of six (three processes gave the same hash). That reproduces the audit (first call differs in 26/26 for `runMacs2`, 18/24 for `runMacs()`; later calls identical to each other in 19/26 and 24/24 respectively). The chapter's stream claim (`.Random.seed` identical after both calls) is asserted in the chunk and held in 12/12 executions.

- **The chapter text**: no change is required. It claims one pair, a count of one, a rate not established, `runMacs2()` not measured, a mechanism not established, the thread-scheduling hypothesis labelled untested; every one of those statements is true under the measurement. The audit's request to replace "a pair is a count of one" and the hypothesis by "the first call of a session differs from later calls (measured, k/n in the scratch log)" is not upheld as a requirement: the k/n lives in a scratch log outside the repository, so stating it in the chapter would present an unreproducible measurement without provenance (criterion 3, provenance), and a `runMacs2()` pair added to the chapter would measure a position inside a process rather than a rate, with `ma` vs `mb` already doing that for `runMacs()`. If the author chooses to add the nuance, it must carry that provenance and must not become a rate. The three rules of the callout stay right and sufficient, and the hard-coded direction statements of Step 8 hold in 12/12 executions, so nothing in the prose depends on a particular draw.
- **`R/13_alphasimr_bridge.R:47-64` (04c-M14, package code)**: narrow it. "two calls with the same `cfg` return different founder haplotypes (measured on AlphaSimR 2.1.0)" and "`runMacs()` behaves the same way, measured in `04c-alphasimr-pipeline`" are stronger than what was measured: the first MaCS call of a process differs from later calls with the same seed; later same-seed calls repeat inside the process in most processes; across processes founders differ. "R's own stream is consumed by a fixed amount" is correct and is consistent with the chapter. 04c:229-232 cites this help page as treating founders as not reproducible, so the two must say the same thing. Any new wording should claim what the repository can show (the asserted stream identity, per render) and label the first-call pattern as measured outside the render.
- **CLAUDE.md** (the user's file; not a condition of this verdict): "consumes an unpredictable amount of R's own random stream, so every later draw in the same session inherits an unpredictable seed" is contradicted by the chapter's own asserted `identical(rs_ma, rs_mb)` (12/12) and by the audit's 80+ pairs; "two calls with the same seed return different founders (measured in 04c)" is true across processes and for the first call, false for later calls in a process, and 04c measured one pair, not that. The operating advice (seed immediately before each founder draw, found once and branch, `saveRDS`) is unaffected. Narrowing is recommended.
- **C10 (cross-chapter)**: index:241-242, 04d:420-422 and 11c:193-205 say the founders are not reproducible from `set.seed()`. That is true across sessions and unqualified within a session; it contradicts 04c only if read as a within-session rate. Open for the owners, user decision carried.

## OPEN IDs, BY OWNER

Writer, chapter 04c (all text-only unless marked):
- Disqualifying (block approval): D1, D2, D3, D4 (text-only or small chunk), D5, D6.
- Non-disqualifying, fixable now: M1, M2, M3 (optional chunk), M4, M5, M6 (text-only or one assertion), M7, M8, M9, M10, M11, M12 (rename optional). M13 non-binding.

Programmer:
- M14 roxygen of `alphasimr_founder_pools()` (then `devtools::document()`, `devtools::test()`), M15 duplicates and downloads after the final render, `devtools::install()` before the render.
- The render batch must be one execution of 04c; because every edit re-draws the `runMacs2()` founders, the inline Step 8 values will move and the conditional verdicts must be re-read in the new render, not copied from this report.

Chunk changes, kept to the minimum: D4 is the only one that may need a chunk (about 6 lines), and it need not (withdrawal is sufficient); M3 and M6 are optional (print `alpha_max` and make the ceiling branch inline, about 3 lines; one `stopifnot` in `split_draw`). If any chunk change is made, check it over several fresh executions; both branches of the ceiling (5/12 non-positive in the audit) and both signs of the covariance term (10/12 within the 5 % point) occur.

Owed to chapters that are not earlier (not fixable now):
- C7 -> 05 (05:19-22 contradicts 04c:2277-2282 and 03:183-186).
- C10 -> 04d (04d:420-422), 11c (11c:193-205); index:241-242 is an earlier chapter but the item is a user decision; CLAUDE.md is the user's.
- C14 -> 90 (the $t$ row: selfing generation).
- Knock-on of M12 -> 04e:67 quotes the heading "How many testers, how many locations"; the heading must not change.

Earlier chapters (index, 00, 01, 02, 02b, 03, 04, 04b, 05b): no item is open against them from this chapter; D1, D2 and the M10 items are repaired in 04c because the sources (05b, 02b, 00) are already correct. 04:1413 and 11b:642 carry the same wrong `@sec-hp-inbreeding` pointer as 04c:799 (C6): 04 is an earlier chapter, 11b is later (Owed).

## WHAT WAS VERIFIED

- Read in full: the chapter (1-2367), the five round-2 reports, 05b:2855-2890, 02b:866-915, `R/13_alphasimr_bridge.R:45-95`, `R/11_stage2.R:93-145`, THREAD.md 04c entry.
- MaCS first-call pattern: `p.R` (scratchpad `ch04c/v/`), six fresh processes, `runMacs2(24, 5, 150, split = 100)` x 4 after `set.seed(7)`; output: first call differs from calls 2-4 in 6/6; calls 2-4 identical to each other 6/6; later value differs across processes (457350/12332, 452555/12332, 133669/782195, 245098/12332, 642198/535619, 937176/818963; first/later hashes).
- D3: `r8.R` over `run1..run12/out.rds`: fall of `GD_T_other` split 0 -> 1000 = 0.0696-0.0762; composition term 0.0557-0.0590; fraction 0.771-0.836 (12/12); per-site `GD_T_other/(1 - fixed_diff)`: 0.3084-0.3138 -> 0.2938-0.2980 (100) -> 0.2924-0.2941 (1000).
- D4: `p1.R`: `sw` of the 12 executions; point `gca_only("add")` 0.142-0.198, `gca_only("dom")` 0.104-0.141 (positive difference in 12/12); bootstrap 95 % interval of the difference, 1000 resamples per split, seed 1: lower limit > 0 in 3 of 12 executions (two of them share draws), interval contains 0 in 9; CV of `GCA_var` 0.19-0.34 (split 0), 0.62-0.81 (split 1000); mean dominance fraction 0.09-0.11 -> 0.19-0.24 and additive fraction 0.88-0.94 -> 0.74-0.88 in every execution.
- Scale and ascertainment: `asc.R`, 12 `alphasimr_founder_pools()` draws (splits 0, 100, 1000, seeds 1-4; 750 sites each): pooled-monomorphic sites 0 in all; `sum(a^2)` 0.82-6.49; 12 distinct genotype hashes.
- R9: from `out.rds`, `ref_truncation` alpha <= 0 in 5 of 12 executions.
- P5: `p5.R`, 200 draws of the chapter's breeder's-equation draw at q = 0.05: mean gap -0.0082, s.e. 0.0056, -1.3 % of the prediction, z = -1.47.
- D6: extracted text of the local Mackay et al. (2020) PDF: lines giving "Transgressive segregation results from the dispersion of favorable alleles between parents", "With directional dominance, heterosis is likely to occur" and the conclusion "which in the case of heterosis must also show directional dominance".
- D5: `R/11_stage2.R:137-138` read.
- D1, D2: 05b:2869-2884 and 02b:880-911, 988-991 read and compared with 04c:2182-2189 and 1318-1322.
- M10: `grep` over 00:643-708 (no selfing/halving; statement at 00:88-95), `grep "ref_truncation" book/*.qmd` (only 12-case-study and 04c), 06:925-945, 09's budget section, `tests/testthat/test-alphasimr.R:8-20`.
- Algebra, by hand: heterosis of the F1 between two random-mating populations $d[p_Aq_B + p_Bq_A - p_Aq_A - p_Bq_B] = d(p_A - p_B)^2$, so $H_{F1} = \sum d\,y^2$ as the chapter quotes; the chapter asserts @eq-alphasimr-hbar against AlphaSimR in-chunk.
- Consumed, not re-run by me: the audit's 12 full executions (Steps 1-7 bit-identical, every `stopifnot` held, runtime 111 s); the panel's hand derivations of @eq-alphasimr-gca, -hbar, -selfing and the accuracy variance terms; refcheck's FULL TEXT attributions (caballero2002, mackay2020 other than D6, michel2019, meuwissen2020, gorjanc2022, kempthorne1959 via a third-party scan).

## NOT VERIFIED

- Falconer & Mackay chapter locators (7, 8, 14) and the F2-retains-half statement as Falconer's: refcheck found the table of contents only; the chapter declares them unchecked and each formula is asserted in-chunk against AlphaSimR or follows from the algebra above. Non-decisive.
- Hallauer et al. (2010) on large maize inbreeding depression and as the tester reference; Sprague & Tatum (1942) for GCA/SCA; Smith (1936), Hazel (1943) for $\mathbf b = \mathbf P^{-1}\mathbf G\mathbf a$ (secondary FULL TEXT support via Kempthorne & Nordskog p. 11); Comstock et al. (1949), cited for the name only (user pending). The chapter says for each that it is not read or not quoted. Non-decisive.
- A full fresh execution of the chapter by me: not run (111 s, but every edit re-draws founders); the 12 saved executions were used instead, and are not 12 independent draws.
- The figure image of `fig-alphasimr-cycles` (not viewed; caption and code read).
- Whether a `runMacs()` / `runMacs2()` pair inside one process shares the hidden state across the two engines (which would make a `runMacs2()` pair placed after Step 1 repeat): not tested; it bears on the ruling that an added pair would not measure a rate, which therefore rests on the audit's sequence probe and my six-process run for `runMacs2()` alone.
