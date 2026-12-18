# 04f-sparse-testing -- round 2, iteration 1, chapter audit (read-only)

Tree: /Users/ederdbs/Documents/SB_quanti_gen, branch review-round2. `book/04f-sparse-testing.qmd` is unmodified against HEAD (`git diff --stat` empty); `R/17_sparse_testing.R` last modified Oct 20; `book/downloads/04f-sparse-testing.R` differs only by the generator's header line ("It also calls 'knitr'").
Nothing under `book/`, `R/` or `tests/` was edited. Scratch work is in the session scratchpad.

## Summary

No high-severity finding. Chapter executes end to end; every inline number I recomputed matches the cached CSV or the live code; the in-repo producer reproduces byte for byte. Open items: one reader-visible rendering defect (example list at 04f:238 and :913), two owed text corrections (04f:307-308, 04f:355-357), one overstated sentence (04f:1805-1807) and one seed-dependent categorical claim (04f:831-838).

| ID | Severity | One line |
|---|---|---|
| 04f-R1 | medium | Example-list hazard confirmed at 04f:238 and 04f:913 (published HTML broken); 04f:1592 refuted |
| 04f-R2 | medium | 04f:307-308 equates sigma_A with sigma_g of 04e (owed item i, still open) |
| 04f-R3 | low-medium | 04f:355-357 "grows with the mean degree of dominance" is not in 05b (05b-C8, still open) |
| 04f-R4 | low | 04f:351-353 "opposite pool's frequencies" is the testers' frequencies (05b-C24, still open) |
| 04f-R5 | medium | 04f:1805-1807 "resolved at the uncorrected level from 100 to 200": true at 2 of 4 budgets |
| 04f-R6 | medium | 04f:831-838 which family sizes are "resolved" is a one-seed outcome (20-seed rerun) |
| 04f-R7 | low | `regenerate.R sparse` seeds once (4040); part (c) inherits the stream |
| 04f-R8 | low | `ref_sparse_blup` shares `sparse_terms()`/`sparse_target_map()` with the fast route; independent oracle written here agrees |
| 04f-R9 | low | `test-sparse.R:58` tolerance 0.1 not derived; measured margin given |
| 04f-R10 | low | Hand-typed numbers in prose/captions (all equal the data) |
| 04f-R11 | low | `tbl-sparse-recipe` caption says 6 locations for all three designs; complete uses 2 |
| 04f-R12 | info | Candidate cause for the r^2-vs-reliability offset (04f:980-987), exploratory |
| 04f-R13 | info | Installed package is stale (no `span`); 04f unaffected; render needs `devtools::install()` for 04e/04g only |

## Findings

### 04f-R1 (medium) example-list hazard: confirmed at :238 and :913, refuted at :1592
- `quarto pandoc -f markdown -t native book/04f-sparse-testing.qmd` yields exactly two `OrderedList (.., Example, Period)`: an empty item after "The two are compared in" (source line 238, `  @sec-sparse-reproduce.`) and an item numbered 2 (source line 913, `   @sec-sparse-foundations. This is not Cullis' ...`). 04f:1592 (`(@sec-sparse-overlap) has no coverage arm either`) produces no example list: NOT a hazard (the editor's report was right to flag it unconfirmed).
- The committed `docs/04f-sparse-testing.html` shows the damage: `...The two are compared in <ol class="example"><li></li></ol>` (the cross-reference is lost, the sentence ends in an empty list) and, in Box 4 step 4, `the genetic variance of <ol start="2" class="example"><li>This is not Cullis' ...`.
- Fix (not applied): reflow so neither line begins with `@sec-...` followed by `.` (e.g. join the line to the previous one, or start the line with a word). Re-run the native check afterwards.

### 04f-R2 (medium) 04f:307-308: sigma_A "written sigma_g in @sec-mating" (owed item, THREAD line 1011 (i))
- 04e:305-310 defines sigma^2_g = (sigma^2_gA + sigma^2_gB)/2, the mean of the two pools' GCA variances; it is not 02b's additive standard deviation of a hybrid. At the `sparse_vc()` calibration sigma^2_f + sigma^2_m = 2 = 2 sigma^2_g (and sigma^2_G = 2.25), so the identification is off by a factor of sqrt(2) on the SD even in the symmetric case.
- 04f:398-409 and 90-notation (T row, 90:553) already state the correct mapping of sigma^2_f, sigma^2_m, sigma^2_g, sigma^2_G; only the parenthesis at 04f:307-308 contradicts them. Fix: drop "(written sigma_g in @sec-mating)" or say that sigma_g is the root of the mean pool GCA variance and is not sigma_A.

### 04f-R3 (low-medium) 04f:355-357 dominance statement (THREAD line 432)
- "in the dominance-only model of @sec-heterosis-gca-sca the corresponding quantity grows with the mean degree of dominance and with how close the pools are". 05b eq-het-var-components (05b:1454-1458): sigma^2_GCA_A = sum_k d_k^2 (1-2pB_k)^2 pA qA, sigma^2_SCA = 4 sum_k d_k^2 pA qA pB qB. Both are homogeneous in d^2, so rescaling d leaves the ratio unchanged: the model has no "mean degree of dominance" dependence; only the dependence on divergence (pB toward 0.5) is in 05b. The 0.05/0.23/0.50 of the cited paper (04f:360-361) belong to a different model and are external (NOT VERIFIED here).
- Still present at HEAD. Fix: keep only the divergence half, and attribute the d dependence to the cited simulation.

### 04f-R4 (low) 04f:351-353 "the opposite pool's frequencies" (THREAD line 433)
- 05b:1362-1366: the weights are the testers' frequencies (v_bar of T), equal to the pool's only when the testers are all its lines. Still present. Fix: "the testers' frequencies (the opposite pool's when the testers are all of it)".

### 04f-R5 (medium) 04f:1805-1807 overstates the two-stage result
- Text: "a larger N1 gave a larger realised gain in every one of the eight comparisons, resolved at the uncorrected level from 100 to 200 candidates and not from 200 to 400".
- `mt` (recomputed from `sparse_two_stage.csv`, 4 replicates, 3 df): 100->200 at budgets 260/360/460/560 plots: t = 3.17, 2.99, 3.41, 4.14; uncorrected p = 0.0505, 0.0582, 0.0421, 0.0257. Only two of four budgets are below 0.05. 200->400: p = 0.19, 0.15, 0.17, 0.15; all eight differences are positive (that part is true).
- Items 6 (04f:196-205) and 04f:1769-1773 report the ranges and the smallest p correctly; only the sentence at 1805-1807 generalises. Fix: "at two of the four budgets".

### 04f-R6 (medium) 04f:831-838 (fig-sparse-overlap): which family sizes are "resolved" is one seed
- Text, computed inline from the committed CSV (seed 4040): drop 0 -> 1 overlap exceeds 2 s.e. for family sizes 1 and 10 (z = 4.66, 4.14), not for 4 (z = 1.61).
- I reran the overlap endpoints (overlap 0 and 1, three family sizes, 30 replicates, known components, same one_fit/allocation code as `regenerate.R:801-827,844-858`) over seeds 1..20 (48 s, 10 cores):

| family size | seeds with drop > 0 | seeds with z > 2 | mean z (min to max) | mean drop |
|---|---|---|---|---|
| 1 (unrelated) | 20/20 | 17/20 | 3.13 (1.39 to 5.17) | 0.038 |
| 4 | 20/20 | 16/20 | 2.71 (0.37 to 4.65) | 0.036 |
| 10 | 20/20 | 12/20 | 2.45 (0.35 to 5.10) | 0.033 |

- The direction (accuracy falls with overlap at fixed training size) holds on every seed and is the defensible claim; the split "resolved for 1 and 10, not for 4" is an artefact of the 4040 draw (size 4 is resolved in 16 of 20). Fix: say direction robust over 20 reruns and drop the per-size split, or print the 20-seed counts (a stored column would need a producer change).
- Same rerun, endpoints only, for "the family-size curves do not differ" (04f:845-850): 120 pair-tests over 20 seeds x 2 overlaps x 3 pairs; 10 exceed 2 s.e. (null expectation about 5.5) and 2 exceed 3 (null about 0.3). The statement "not supported at this scale" is soft but not clearly wrong; a small family-size effect cannot be excluded. Not a defect; worth one hedge word.

### 04f-R7 (low) seeds in `regenerate.R sparse`
- `regenerate.R:828` `set.seed(4040)` once, before parts (a)/(b); part (c) (the overlap experiment feeding fig-sparse-overlap and R6) draws from whatever stream (a)/(b) leave. Changing the grid in (a)/(b) silently moves the overlap figure. Rule 5 of the working rules asks for a seed immediately before each draw that matters. Not changed: it would regenerate `sparse_core_sweep.csv` and every in-repo number.
- Chapter chunks are fine: `set.seed(11)` before fig-sparse-genealogy, `set.seed(5)` before fig-sparse-taxonomy, `set.seed(8)` before the recipe, `set.seed(9)` and `set.seed(100 + r)` in the check chunk (seeds 101 to 110, as the text says), `set.seed(3)` before the oracle check. No MaCS/AlphaSimR draw in 04f.

### 04f-R8 (low) oracle relation: what `ref_sparse_blup` does and does not check
- `ref_sparse_blup` (`R/09_reference.R:266-287`) builds V = Z G Z' + s2res I and solves GLS literally, but takes Z, G, X and the target map from `sparse_terms()` / `sparse_target_map()`, the same helpers `sparse_blup()` uses. So `test-sparse.R:33-45` and the chapter check (04f:2053-2065) verify the Henderson solve against GLS, not the incidence/Kronecker construction (male-fastest convention, `fl`/`ml` indexing, the target map).
- Independent check written for this audit (scratchpad `t3.R`): covariances by definition in explicit loops (Cov(y_a,y_b) = s2f Af[f,f'] + s2m Am[m,m'] + s2s Af Am + [same loc](s2fl Af + s2ml Am) + s2res I; BLUP = Cov(g,y) V^-1 (y - Xb); PEV = Cov(g,g) - Cov(g,y) P Cov(g,y)'), on the chapter's own case (seed 3, 4 x 3 factorial, 3 locations, hybrids 2 and 7 untested, non-trivial Af, Am). Max |BLUP diff| = 1.5e-13, max |PEV diff| = 1.6e-15 against `sparse_blup()`. The chapter's printed deviations (1.5e-13, 1.8e-15) are of the same size. Suggest adding this loop oracle as a test; it closes the shared-helper gap.
- `sparse_simulate()` covariance: 4000 draws of `g_target` (10 x 10, family structure) against the theoretical Af/Am/Kronecker covariance: max |dev| 0.18 over 5050 entries, entry s.e. up to 0.05 (3.6 s.e. at the maximum of 5050 entries): consistent with Monte Carlo noise, not a rigorous test.

### 04f-R9 (low) `test-sparse.R:58`
- `expect_lt(abs(mean(b1) - 1), 0.1)` (20 replicates, seed 4): over seeds 1..20 the statistic has mean 0.996, s.d. 0.022, worst deviation 0.072 (-3.2 s.d.); 20/20 inside 0.1. Passes, but the 0.1 is not derived from the s.d. of the statistic; the margin to the worst of 20 seeds is 1.4x. `devtools::test(filter = "sparse")`: FAIL 0, WARN 0, SKIP 0, PASS 19.

### 04f-R10 (low) hand-typed numbers (criterion 1); all equal the data
- 04f:229-232 and :1316 "2,630 fits" (= sum(nrep) = 2630); :1318-1324 "100 and 400 hybrids", "15 replicates per cell at 400, 9 to 15 at 100" (table of nrep: 400 hybrids all 15 over 103 cells; 100 hybrids 9 to 15); :1469 caption "791 pairs, 385, 32 pairs" (= `ct$n`); :1497-1498 "0.005 to 0.009" (diffs 0.0046 to 0.0086); :1364 "3,200 plots" (`n_plots_mean` = 3200); :1568-1569 "twenty groups ... 20 of the 45 pairs" (nM = 20, choose(10,2) = 45; the structural minimum 55.6 % against 61.8 % observed); :852 "20 hybrids ... 16 to 4"; :1388 "a fifth to a half" (cost_rel 0.2 and 0.5); :1197 "8.1 (1.13/0.14)" = 8.07; :1816-1817 "eight limitations" (8). Suggest `r`-inline for the first four. No number contradicts the data.

### 04f-R11 (low) 04f:942 caption
- "three designs of 20 x 20 hybrids in 6 locations": the complete design is `sparse_alloc(nF, nM, 2, strategy = "complete")` (2 locations; 04f:971 says so; `pev_of()` passes L = 6 only as the dimension of the location-interaction terms). Reword "in 6 locations (the complete design in 2 of them)".

### 04f-R12 (info) candidate cause for the offset at 04f:980-987 ("cause not investigated")
- Exploratory, not the chapter's configuration (10 x 10, 4 locations, random k = 2, h2 = 0.4, 150 draws, seed 3): mean realised r^2 0.723; 1 - mean(PEV)/Vg 0.654; 1 - mean((e - mean e)^2)/var(g) with e = g - blup (error centred, as a correlation is) 0.712. The correlation is invariant to a common shift of the error that the PEV counts, which accounts for most of the offset in this configuration. Offered only as a testable explanation for the author; no edit demanded.

### 04f-R13 (info) installed package and `design_circulant`
- 04f never calls `design_circulant()` (grep over the qmd and the sparse section of `regenerate.R:794-878`), so the new `span` argument (default `nB`, `R/16_mating_design.R:102`) is not used at the chapter's n = 20 or anywhere in 04f. The circulant default at n = 20 is a 04g / 04e matter (owed items stay there).
- The installed `hybdiv` (packaged 2026-12-04) is stale: `args(design_circulant)` is `(nA, nB, c)`. The seven functions 04f uses (`sparse_blup`, `sparse_alloc`, `sparse_simulate`, `sparse_connectivity`, `sparse_vc`, `relmat_halfsib`, `ref_sparse_blup`) plus their helpers deparse identically in the installed package and the working tree, so 04f renders the same either way; `devtools::install()` is still required before the render for 04e/04g.

## Checks that passed

1. **Chunks run.** `knitr::purl` of the qmd, sourced from `book/` against the installed package: exit 0, 6.4 s, every `stopifnot()` passes (stage-1 identities at 04f:36-40, fig-sparse-estimates counts and ranges at 1611-1613, the fixed-plot-count assertions at 1411-1414, the oracle at 2064, the PEV-independence check at 952). All 59 `@sec-/@tbl-/@fig-/@eq-` targets resolve to a label somewhere in `book/*.qmd`; all 65 citation keys exist in the `.bib`.
2. **Frozen output equals live output.** Values spot-checked in `book/_freeze/04f-sparse-testing/execute-results/html.json` (0.0033 margin, 0.7025/0.7050 reliabilities, 22 p-values, smallest 0.0031, threshold 0.0023, oracle deviations 1.5e-13 and 1.8e-15) equal the recomputation. No `unnamed-chunk-*` figures: every figure chunk has a label; no chunk added, removed or relabelled in this audit.
3. **Cached vs live labelling.** Callout 04f:220-249 and 2079-2082 separate live (R/17 functions, the `ref_sparse_blup` check, tbl-sparse-recipe, taxonomy/genealogy draws), cached (`sparse_scenarios`, `min_allocation`, `contrasts`, `two_stage`, `genomic_layer`, `validation`, plus the compiled literature CSVs) and in-repo (`sparse_core_sweep.csv`: fig-sparse-overlap, tbl-sparse-reproduce, the gap/rank-correlation paragraph at 980-987). The captions of every cached table/figure say "Cached study". I found nothing presented as reproducible that is cached. `regenerate.R:36-48` lists the same split.
4. **Chapter reads only `book/data` (via `book_data()`).** No `report/`, `data/`, `reference/` path.
5. **Producer.** `regenerate.R sparse` (lines 794-878) re-run into a scratch `data_dir`: 3 min 28 s; `sparse_core_sweep.csv` md5 7eab8aa2a69983cb1fcb9b0f5c96472b identical to the tracked file (`all.equal` TRUE).
6. **Cached numbers recomputed from the CSVs** (inline chunks): result 1 (cost_rel 0.2 and 0.5, margin 0.0033 = 0.5 s.e., 12 candidates, coincidence drop), result 2 (z of 2 to 4/6/10 locations: 2.3, 4.7, 6.4 at h2 0.4; 1.2, 3.5, 3.3 at 0.2; 6 to 10: 0.82 and 0.15, which is what 04f:1989-1993 and 1866-1867 print), result 3 (22 contrasts, min p 0.0031 > 0.0023; acc_cv2 parentage - random p = 0.0031 is the minimum; resolved at 5 % uncorrected on acc_cv1 and acc_cv2 only: p = 0.026, 0.0031, acc_all 0.077, coincidence 0.50), result 5 (convergence 42.6 / 88.5 / 97.0 / 100 % at k = 1, 2, 3, 4+; sparse SCA medians +220, +26, +24, +11, +16, +21 %; complete median not below sparse at k = 2 (+72 vs +26) and 4 (+12 vs +11), IQRs overlap), tbl-sparse-s2s-spread, tbl-sparse-reproduce (k = 2 one cell beyond 2 s.e., z = 4.06; k = 1 mean difference +0.017).
7. **In-repo statements at 04f:2038-2051.** Dispersion slopes of the in-repo sweep range 0.953 to 1.032 ("all sit near 1"); parentage - random at k = 1 has s.e. 0.006 to 0.017 against differences -0.015 to +0.031 ("same size as the effect").
8. **04e dependence on 04f result 2.** 04e:1978-1984 (two plots per hybrid fixed, 2 to 10 locations raise accuracy, G x L matters) matches 04f:154-162 and :1417-1454; the 6-to-10 step is unresolved in 04f, and 04e does not claim it. 04e:1046-1047 and :2003-2004 promise the environment axis on its own, which 04f:117-135 delivers. 04f:309-310 ("not the GCA accuracy of @sec-mating") agrees with 04e. 04f-D1 (parameter-table ranges taken from tbl-sparse-primary, 04f:1188) is as the THREAD says.

## NOT VERIFIED

- Every literature number and attribution (Li 2026 0.418/0.479-0.504, 44 of 264, 3.5-5.4 %; Atanda 42-989 %; Lubanga; Hildaono 0.995-0.997; Werner; Gonzalez-Dieguez 0.05/0.23/0.50, 5.3 %, +3/+11/+23 %, Nei 0.17, Kadoumi F_ST 0.223; Sprague/Hull/Rawlings attributions): not re-read against the papers in this audit (refcheck's task). `sparse_primary_studies.csv` and `sparse_literature_parameters.csv` are compiled, no producer exists, and they are labelled external at `regenerate.R:47-48`.
- The cached REML/AlphaSimR study (`sparse_scenarios`, `min_allocation`, `contrasts`, `two_stage`, `genomic_layer`, `validation`): cannot be rerun here; the replicate-level files are not in the repository, so pairing, unit of replication and the s.e. in tbl-sparse-contrasts cannot be rechecked. Criterion 7 (20 seeds) is therefore possible only for the in-repo sweep (done for the overlap endpoints, R6) and not for any cached claim.
- 04f:1263-1266 (what plot heritability means in 04e and 08b): not read against 08b in this pass.
- Quarto HTML/Typst render of 04f (figure widths, table placement, the 04f-E8/E9 items owed to the render batch): no render run.
- That `book/downloads/04f-sparse-testing.R` is current after the next qmd edit: regenerate with `make_downloads.R` after R1-R6 are edited.
