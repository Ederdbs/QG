# 04c-alphasimr-pipeline -- round 2, iteration 1, audit (read-only)

Chapter: `book/04c-alphasimr-pipeline.qmd` (2367 lines, 8 steps + assumptions). Installed `hybdiv` 0.1.0 equals the working tree (deparse of every export compared), AlphaSimR 2.1.0. Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch04c` (`ch.R` = `knitr::purl` of the chapter + a save block; `run1`..`run12/out.rds`; `tab.R` tabulates; `repro*.R`, `first*.R`, `seq.R` MaCS probes).

## Runtime

Whole chapter, one process, quiet machine (18 cores): **111 s wall** (110.5 s user). Twelve concurrent copies took several minutes each. One `runMacs()` call 2.6-3.4 s, `quickHaplo()` 0.27-0.59 ms (the table values). Steps 1-7 cost about 15 s; Step 8 (80 sweep founders + 48 x (founders + 2 arms) + pipeline) the rest.

## Method

12 full executions of the chapter code in 12 separate processes (no chunk failed; every `stopifnot` held 12/12). Each execution saved the objects behind every inline number and verdict. Qualitative statements tabulated as k/12 below. Caveat on independence: MaCS founders are not 12 independent draws (see 04c-R7): several runs share identical sweep/arm draws, so k/12 understates the between-founder variation. Judge the table as "no flip observed in 12 executions covering 10 distinct sweep outcomes", not as 12 independent trials.

## Verdict table by finding ID

| ID | Sev | Kind | Where | One line |
|---|---|---|---|---|
| 04c-R1 | H | Owed, open (foundations-C1) | 2181-2189 | attributes to @sec-heterosis an exclusivity 05b withdrew |
| 04c-R2 | M | Owed, open (00-C2) | 799-800 | @sec-hp-inbreeding cited for text that is in @sec-hp-cycle |
| 04c-R3 | M | Owed, open (02b) | 1318-1321 | BLUP optimum quoted without its scope |
| 04c-R4 | M | Owed, open (02b) | 1331-1332 | "that @sec-response does not treat" is no longer true |
| 04c-R5 | L | Owed, open (02b-C6) | 1399-1402 | "a paper that chapter did not read" |
| 04c-R6 | L | Owed, open (02b-C17) | 562-565 | "the gametic-phase disequilibrium @sec-response defines" |
| 04c-R7 | M | New, advisory | 198-262, 304-320 | MaCS: the Step-1 pair always compares the first call of the process; measured |
| 04c-R8 | M | New | 1678-1690 | `GD_T_other` "falls": ~80 % of the fall is bookkeeping |
| 04c-R9 | M | New | 2216-2246 | stage-2 table: caption mislabels `alpha`; the ceiling is <= 0 in 5/12 executions |
| 04c-R10 | L | New | 1648-1796 | HTML and PDF freeze print different Step-8 numbers; which statements flip |
| 04c-R11 | L | New | tracked files | 5 tracked `" 2"` duplicates for this chapter |
| 04c-R12 | L | New | 2152, 2180, 2196, 2317 | R object name `t_crit` in prose |
| 04c-R13 | L | New | 2066-2084 | "last cycle" statistics carry 3 or 4 selection rounds; unstated |

## Owed items carried into this round (all still open at the lines named)

**04c-R1 (H) foundations-C1.** 04c:2181-2186: "@sec-heterosis infers, and says it has not shown, that selection on cross performance is the only process considered there that can move frequencies according to where the dominance is". 05b:2869-2878 now says per-line selection leaves the frequency changes independent of $d$ only if $d$ is independent of the additive effects, genotypes and noise, a condition that "does not hold in the generating model of the loop that @sec-alphasimr runs, where $d_k = \delta_k|a_k|$"; cross-performance selection "responds to $d$ directly". No exclusivity is stated. The generator is 04c:420-423 and `R/13_alphasimr_bridge.R:79-86` (`addTraitAD(meanDD, varDD)`; AlphaSimR sets $d_k = \delta_k|a_k|$). False for 04c's own model; 05b is the true side. Fix: say that 05b infers that the alignment between divergence and dominance may be built or eroded cycle by cycle, that under this generator per-line selection can also move frequencies depending on $d$, and keep "this chapter computes neither the alignment nor the divergence share across cycles". `grep "only process"` finds it in 04c only. Binding: 04c cannot pass with it open.

**04c-R2 (M) 00-C2.** 04c:799-800 "the halving of heterozygosity per selfing of @sec-hp-inbreeding". `sec-hp-inbreeding` is 00:643-708 and has no selfing or halving text (grep for self/halv/half empty). The statement $1 - F^{(t)} = (1/2)^t$ is in `sec-hp-cycle` (00:67; text at 00:86-102, "Inbred parent lines"), whose superscript counts selfings, not filial generations -- exactly the index shift 04c names. Retarget to @sec-hp-cycle. `@sec-sizing-verify` (04:297) exists.

**04c-R3 (M).** 04c:1318-1320 says @sec-response "shows that when the criteria are multi-trait best linear unbiased prediction (BLUP) predictions of the genetic values that index is the optimum". 02b:892-911 states the joint best linear predictor with means and covariances known, says the argument "does not cover BLUP with estimated fixed effects, nor estimated covariance matrices", and that it fails for non-joint (single-trait) predictors. Quote the scope: "multi-trait best linear predictor with known means and covariances". The same change removes "BLUP" from a chapter that does not estimate anything.

**04c-R4 (M).** 04c:1331-1332 "the phenotypic-criteria case that @sec-response does not treat". 02b:873-876 names the AlphaSimR route ("Step 8 of @sec-alphasimr runs the default on them") and 02b:981-986 states that the default is then an index on records with $b_j = 1/\mathrm{sd}(y_j)$. What 02b does not do is measure the gap to Smith-Hazel on that route; 04c correctly says the same. Replace "does not treat" with "names but does not measure". The adjacent claim (04c:1334-1335) that a numerical Smith-Hazel-maximiser check is this chapter's addition is true (02b has no `optim` check; grep).

**04c-R5 (L).** 04c:1399-1402 "a paper that chapter did not read". 02b:1050-1052 and 02b:1218: the problem statement was read in full text, the solution was not. Write "whose solution that chapter did not read".

**04c-R6 (L).** 04c:562-565 "A ratio away from 1 in an *outbred* population is the gametic-phase disequilibrium @sec-response defines". 02b:415-424 defines "the covariance term" as the right-hand side of @eq-response-ld whatever produced it, and calls it gametic-phase disequilibrium when selection produced it. In Step 3 the population is three random-mating rounds from 60 founders (sampling and linkage disequilibrium, no selection). Say "the covariance term of @eq-response-ld".

## New findings

**04c-R7 (M, advisory) -- the Step-1 MaCS pair measures a first-call effect, not a rate.** The chapter's blanket statement (and `R/13_alphasimr_bridge.R:51-59`, CLAUDE.md) is that two calls with the same seed return different founders. Measured here, fresh `Rscript` processes, same seed repeated:

- `runMacs()` (chapter arguments): in 24 processes (8 calls each or 5 calls), the first call differed from every later call in 18/24; calls 2..8 were identical to each other in 24/24 (6/24 processes were identical throughout).
- `runMacs2()` (chapter `rrs_cfg` size, split = 100): first call differed in 26/26. Calls 2..8 identical to each other in 19/26; in 7/26 every call differed (fully irreproducible process).
- `nThreads = 1` gives the same pattern (8 processes each: runMacs first call differs in 7/8; runMacs2 first call differs in 8/8, 6/8 stable after warm-up, 2/8 fully random). The thread-scheduling hypothesis of 04c:211-213 is not supported.
- Sequence probe, seeds 1,2,3,1,2,3,1, `runMacs2`, 8 processes: in 7/8 the output at a given seed from position 2 on is a deterministic function of the seed within the process (pos5 = pos2, pos6 = pos3, pos7 = pos4), but pos4 (seed 1) differs from pos1 (seed 1), and the value at pos2 differs between processes (6 distinct values). So MaCS output = f(seed, hidden per-process state fixed at the first call).
- R's stream after the call is identical for every pair (`same_stream` 20/20 in each of four configurations in `repro.R`; the chunk's `stopifnot(identical(rs_ma, rs_mb))` held in 12/12 executions). This contradicts CLAUDE.md's "unpredictable amount of R's own random stream" and agrees with the chapter and the Step 2 comment.

Consequences. (a) `ma` vs `mb` in `tbl-alphasimr-engines` always compares the first call of the process with a later one; `same_twice = FALSE` (9/12 of my executions, and in both freezes) is the expected outcome of that design and says nothing on a repetition rate. (b) Chapter rules 1-3 stay right and sufficient; the measured nuance is that same-seed draws are repeatable inside a process after the first call and never across processes, which is exactly why HTML and PDF differ (04c-R10) and why `saveRDS()` (rule 3) is the only cross-session route. (c) The rate request was contested and upheld at round 1 (THREAD, it2 D1); this is not a request to write a rate into the chapter, but the sentence "a pair is a count of one" (04c:207-208) and the untested hypothesis (04c:211-213) could be replaced by "the first call of a session differs from later calls with the same seed (measured, k/n in the scratch log); thread scheduling is not the cause (`nThreads = 1`)". Needs the coordinator's decision; cross-document note: CLAUDE.md ("unpredictable amount of R's stream") and the roxygen of `alphasimr_founder_pools()` ("two calls with the same `cfg` return different founder haplotypes") should be narrowed the same way.

**04c-R8 (M) -- the `GD_T_other` argument is mostly bookkeeping.** 04c:1672-1676 and 1684-1688 read "diversity at every other site falls with divergence ... (`GD_T_other` falls in @tbl-alphasimr-split-3)". `GD_T_other` is `sum(h[!fixed]) / length(h)`: the denominator is all sites, so moving a site into the `fixed` class lowers it with no change in any other site. In 12/12 executions 77-84 % of the fall from split 0 to 1000 (0.071-0.076 in total) equals `GD_T_other(0) * fixed_diff(1000)` (0.056-0.059), i.e. composition. The per-site mean over the non-fixed sites, `GD_T_other / (1 - fixed_diff)`, falls from 0.308-0.314 (split 0) to 0.292-0.298 (split 100), a real drop of about 5 %, and then is flat: split 100 -> 1000 changes by -0.0009 to -0.0043 (12/12 negative, but 1-3 % of the level). The qualitative direction (diversity within non-fixed sites does not rise) holds 12/12; "falls with divergence" is carried by the 0 -> 100 step, and `GD_T_other` as printed overstates it by a factor of about 5. Fix: add the per-site mean as a column (one line in `split_draw`) and quote it; keep "rise in `GD_T` comes from sites fixed for opposite alleles" (it holds: `GD_T_fixed` rises monotonically 12/12 and exceeds the total rise).

**04c-R9 (M) -- stage-2 table: caption and degenerate branch.** (i) `cap_pipeline` (04c:42-44) says "`alpha`, the diversity-loss budget". The printed column `alpha` is the *realised* loss `(gd_ref - GD) / gd_ref` (`R/11_stage2.R:138`); the budget is `alpha_max` (`R/11_stage2.R:137`), not printed (the scenario name carries it in percent). In the frozen HTML: budget "0.63" shows `alpha` 0.0050. (ii) The 04c:2236-2241 sentence is written for one branch, "Depending on the draw ... may warn that the ceiling is at or below zero". Frequency in 12 executions: `ref_truncation` alpha (the ceiling) <= 0 in 5/12 (-0.0175, -0.0037, -0.0001 x3); then all `DE_alpha` rows have the `ref_truncation` index (5/12) and the table has five identical rows; positive in 7/12 (0.003-0.041), as in the freeze (0.0253). `warning: false` in `_quarto.yml:109`, so a reader never sees the warning the prose refers to. Make the branch inline (`r if (sel[["ref"]][["alpha_max"]] <= 0) ...`) and print `alpha_max` next to `alpha`.

**04c-R10 (L) -- HTML and PDF freezes disagree on Step 8; what flips.** `html.json` vs `typ.json` print different numbers throughout Step 8 (e.g. tbl-alphasimr-founders 0.217/0.227 vs 0.221/0.219; `|2 cov|` / `GCA_var_dom` at split 0 = 0.58 vs 0.04; the ratio `GCA_dominance_share` t = 5.5 vs 3.7; the correlation contrast t = -6.1 vs -3.6; "13 times the floor" vs "12"). Consistent with 04c-R7 (two processes). The chapter hedges this at length and no hand-written verdict changes sign between them. Over my 12 executions (10 distinct sweep outcomes, 11 distinct paired outcomes) the hand-written, unconditional statements hold as follows.

| Statement (line) | Holds |
|---|---|
| `F_ST`, `GD_BS`, divergence share rise monotonically over 4 splits; each step 4.7-7.7 pooled s.d. ("many standard deviations", 1651-1655) | 12/12 |
| `GD_T` dips from split 0 to 100 and rises to 1000 (1656-1662); rise = 15-19 s.e. | 12/12 |
| `GD_T_fixed` rises, `mono_A` rises, `GD_T_other` falls (1664-1676) | 12/12 (but see R8) |
| `GCA_var_add` falls with split (1751) | 12/12 |
| `GCA_dominance_share` rises (t 4.4-7.4) and `cor_perse_GCA` falls (t -4.4 to -7.0); both means below Step 6's 0.997 (1710-1722) | 12/12 |
| additive fall dominates the dominance growth in the ratio (1750) | 12/12 |
| 7 tests, 2 beyond Bonferroni (3.01) (1739-1741) | 12/12 |
| covariance term "within the 5 % point at every split" (1756) | 10/12 (max cov t 0.96-2.82) |
| `GCA_var_dom` change "not distinguishable from zero" (1781) | 11/12 (t -0.02 to 2.39) |
| count beyond the unadjusted point = 2 (1741) | 10/12 (3 and 5 in the others) |
| `|2 cov|` / `GCA_var_dom` at split 0 | 0.03-0.42 (a single value is not a constant) |
| paired: mean_tc_A/B, hybrid_meanG, `gd_elite_mean`, `gd_pool_mean`, `GD_BS`, `F_ST` all beyond unadjusted 2.01 and Bonferroni 2.98 (2086-2112) | 12/12 |
| per-pool `gd_A`, `gd_B`, `gd_pool_A`, `gd_pool_B` beyond Bonferroni | 8-9/12 (not used in prose) |
| signs: gd diffs negative, `GD_BS`/`F_ST` positive (2144, 2179-2181) | 12/12 |
| control loses gene diversity in both pools; selected loses more (2140-2145) | 12/12 |
| `gd_elite` cor_AB -0.36..0.21, pooled s.d. / independent s.d. 0.80-1.10: "pooling does what it should" (2122-2126) | 12/12 |
| `mean_tc` cor_AB 0.85-0.94, pooled/independent 1.36-1.39: "pooling does not reduce that noise" (2126-2130) | 12/12 |
| `|diff_mean|/diff_sd` of `gd_elite_mean` 0.49-0.98: "a single draw does not settle its sign" (2163-2166) | 12/12 |

The weakest margins are the two conditional sentences flagged in the chapter itself (covariance term, `GCA_var_dom`), and they are conditional in the text. No unconditional sentence flipped.

Deterministic part: Steps 1-7 (everything but the `runMacs` LD row and the wall-clock column) are bit-identical across the 12 executions (`vtab`, `lottery`, `H`, `fact_tab`, `traj`, `sweep_q`, `grid`, `idx_tab`, `jensen`, `acc_max_z`, `lq`), so the claim at 04c:318-320 holds. The `runMacs` adjacent/noise ratio ranged 12.4-13.6 (`overall` 1.18-1.21): "barely above the floor" (04c:296-298) held 12/12.

**04c-R11 (L) -- tracked duplicates.** `git ls-files` lists, for this chapter: `book/_freeze/04c-alphasimr-pipeline/execute-results/html 2.json`, `.../typ 2.json`, `.../figure-html/fig-alphasimr-cycles-1 2.png`, `docs/04c-alphasimr-pipeline 2.html`, `docs/04c-alphasimr-pipeline_files/figure-html/fig-alphasimr-cycles-1 2.png`. CLAUDE.md requires `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` to be empty (the working tree already deletes the 03 and 05b ones). Needs `git rm` after the chapter's final render.

**04c-R12 (L).** The R object name `t_crit` appears in prose as code at 04c:2152, 2180, 2196, 2317 (and 2168 before its value). At 2152 and 2180 the reader has only the value given at 2085-2086 (3 paragraphs earlier). Use "the 5 percent point" or an inline `r fmt(t_crit, 2)`.

**04c-R13 (L).** "At the last cycle" compares statistics with different numbers of selection rounds behind them: `mean_tc_*` at cycle 4 is measured on lines drawn from the pool recombined from cycle-3 elites (3 rounds), `hybrid_meanG` and `gd_A/B` use cycle-4 elites (4 rounds), `gd_pool_*` and `GD_BS`/`F_ST` the pools recombined from them (4 rounds). One sentence in 04c:2066 would say so (cf. 04c:1849-1856, which already notes the pre/post-selection asymmetry).

## Audit criteria

1. Hand-typed numbers. No hand-typed result found: every result in prose is inline `r ...` or table. Typed design constants in captions (60 founders, 1000 QTL, 30 lines, 200/400 plants, seeds 501-520, 301-320, 600, 20 pairs of `quickHaplo` of 100 calls, requested -0.4 / 0.6 / 0.1) all agree with the code (read against the chunks) but are not tied to it (e.g. `tbl-alphasimr-dd` "1000 QTL" while `length(a)` exists); a typo risk only.
2. `set.seed()` placement. Before every founder draw: `quickHaplo` 1, 7, 3, 101, 202; `runMacs` 7 x 2 and 3; Step 8 through `alphasimr_founder_pools()` (`set.seed(cfg$seed)` inside, `R/13_alphasimr_bridge.R:79`) for the founders table, 80 sweep draws (seed 100 s + r), 48 arms and the pipeline; each arm `run_rrs(seed = s)` reseeds, `set.seed(11)` before cycle 1. The timing call `t_m` is unseeded and discarded. Downstream of founders: Steps 5-7 and 6 reseed (55, 500+r, 300+r, 600, 202). Satisfied. Seeds do not make MaCS founders reproducible (R7), and the chapter says so.
3. Paired designs. The 48 arms branch from one `fp_s` per draw (`arms <- lapply(...)`), both arms reseeded with the same seed, pairing asserted at cycle 1 (`mean_tc_A/B` row 2), paired t on 47 d.f. The two arms share the mutable R6 `SimParam` (id counter only; no effect on results). The split sweep is unpaired by design and the contrast uses the unpaired s.e. with 19 d.f. (conservative against Welch). Satisfied.
4. `quickHaplo()` vs MaCS. Steps 2-7 and the tiny example use `quickHaplo()`, correct (LD not the point; bit-reproducible, confirmed 12/12). Step 8 needs `runMacs2(split = )` because the split time is the object of study; no `quickHaplo` substitute produces pool divergence. The paired RRS-vs-control experiment could not use it without losing the between-pool partition it reports. The remaining use of `runMacs()` (engines table, LD table) is the point of those tables. Nothing to change; the cost is the cross-process irreproducibility of R7/R10.
5. Reads. The chapter reads no file (`grep` for `report/`, `data/`, `reference/`, `readRDS`, `book_data`, `book_fig`: empty). Every exported function it calls exists in the installed package (the full code ran). All 79 `@sec-/@eq-/@tbl-/@fig-` targets and all bib keys resolve (script `refs.R`).
6. Chunk edits. No edit proposed changes chunk labels. The only figure chunk is labelled (`fig-alphasimr-cycles`), so no `unnamed-chunk-*` orphans arise; the five duplicates of R11 are the only stray tracked artefacts.
7. Stochastic assertions. Step 5 `|z| < 4`: deterministic (seed 55), max |z| = 1.24. Step 6 accuracy: max |z| 1.63 against Bonferroni 3.2. Step 8 identities (`GD_T` = sum of parts, `GD_T` = mean 2pq, GCA = add + dom, pairing, `sd_pooled` identity): held in all 12 executions x 128 draws. The render-time `stopifnot(identical(rs_ma, rs_mb))` rests on an external binary; held 12/12 here and 80+ pairs in the probes (note only).
8. Comparisons. Unit of replication = founder draw (48 paired, 20 per split); dispersion reported (sd of paired difference, between-draw sd tables); pooled statistics declared exploratory and the `cor_AB` of the pooling measured; multiplicity stated (11 and 7 tests). Adequate. Residual: 04c-R13.
9. `book/data`. None read.

## Cross-document notes for the coordinator (not 04c findings)

- CLAUDE.md "MaCS ... consumes an unpredictable amount of R's own random stream" is contradicted by 12/12 asserted identical `.Random.seed` pairs in the chapter and by the `same_stream` column in all probes; and "two calls with the same seed return different founders" is true across processes and for the first call of a process, false for later same-seed calls in a process (04c-R7). The roxygen of `alphasimr_founder_pools()` carries the first wording.
- `book/downloads/04c-alphasimr-pipeline.R` and `docs/downloads/` are modified in the working tree; the chapter source itself is not (git status), so they are consistent with it only if regenerated after the last `.qmd` edit.
