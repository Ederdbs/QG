# 04c-alphasimr-pipeline -- round 2, iteration 1, continuity (chapter mode)

Scope: `book/04c-alphasimr-pipeline.qmd` (2367 lines, last chapter of Simulation) against index, 00, 01, 02, 02b, 05b, 03, 04, 04b (earlier, approved, uncommitted) and against what later chapters (05, 04d, 04e, 11b, 11c, 90, index) take from it. Checks 1-4, 6, 8, plus the opening, imported results and the `Owed` items naming 04c. Fresh pass; round-1 04c reports not read. Line numbers are those of the working tree read now; THREAD.md line numbers for 04c are stale in places.

Re-execution note (applies to EVERY finding below). All fixes are prose-only: none changes a chunk, an assertion or a number's definition. But `execute: freeze: auto` hashes the source, so ANY edit of 04c re-executes the whole chapter, re-draws the `runMacs()` rows of Step 1 and every `runMacs2()` founder set of Step 8, and so moves every inline Step 8 value (paired `t`, split-sweep means, verdict branches in the prose, Bonferroni counts). The wording of those verdicts is conditional on the render by construction, so the text stays true; batch all 04c edits into one render. Steps 2-7 are `quickHaplo()` with `set.seed()` before the founder draw and do not move.

## Verdict in one line

Two H findings open in 04c (04c-C1 = foundations-C1, still unsettled; 04c-C2 = BLUP scope, still unsettled), five M, the rest L. No broken `@sec-`, `@eq-`, `@tbl-`, `@fig-` target. No hard-coded result in 04c's prose is stale (every result is inline R). The opening is sound.

## Findings

- **04c-C1 (H) -- imported result withdrawn by its source (checks 6, 8). Owner: 04c. Prose only.** (= foundations-C1; part-foundations-r2-verdict: "04c cannot pass with C1 unfixed".)
  - 04c:2182-2189: "@sec-heterosis infers, and says it has not shown, that selection on cross performance is the only process considered there that can move frequencies according to where the dominance is".
  - 05b:2869-2884 (read in full): drift moves frequencies independently of $d$; per-line selection does so only if $d$ is independent of the additive effects, the genotypes selected on and the noise (stated as sufficient, not shown necessary); that condition "does not hold" in the generator of @sec-alphasimr, $d_k = \delta_k|a_k|$ (04c:420-423), "so per-line selection there can move frequencies in a way that depends on $d$"; cross-performance selection "responds to $d$ directly". No exclusivity; `grep "only process"` finds it in 04c alone.
  - The second half of the 04c sentence (alignment $\operatorname{cov}(d, y^2)$ "built or eroded cycle by cycle", untested here) matches 05b:2880-2882 ("suggests", "an inference ... not a result shown in it") and can stay. Also true and to keep: 05b:2884-2886 says @sec-cycles runs an additive index and does not test the inference; 04c:2160-2168 does not claim to either.
  - Side effect: 04c:420-423 already says $d_k = \delta_k|a_k|$; the corrected sentence can use that, so no new claim is needed.

- **04c-C2 (H) -- assumption dropped on import (check 8). Owner: 04c. Prose only.** (02b item "BLUP optimum without its scope", still open.)
  - 04c:1318-1322: "when the criteria are multi-trait best linear unbiased prediction (BLUP) predictions of the genetic values that index is the optimum, so the Smith-Hazel gap is a property of an index on phenotypic records and not a defect of the default."
  - 02b:880-911 establishes it for the joint multi-trait best linear PREDICTOR with means and covariance matrices KNOWN (and records $\mathbf y$ entering $\hat{\mathbf g}$ linearly); 02b:909-912: "The argument does not cover best linear unbiased prediction (BLUP) with estimated fixed effects, nor estimated covariance matrices: the property is not shown here for either", and $\mathbf b = \mathbf a$ "fails in general for predictors that are not joint over the traits". 02b:988-991: $\mathbf b = \mathbf a$ "says nothing in favour of the particular $\mathbf a$ of the default".
  - The sentence that uses the result to exonerate the default drops all three conditions. The conditions are the ones that fail for predictions with estimated effects, which is what the stage-1 contract documents (02b:869-872). 04c:1315-1317 (default = $a_j = 1/\mathrm{sd}$) matches 02b:866-878 and can stay.

- **04c-C3 (M) -- attribution false after 02b changed (checks 2, 6). Owner: 04c. Prose only.**
  - 04c:1330-1332: the phenotypic-criteria case is one "that @sec-response does not treat, and whose gap to the Smith-Hazel index is not measured here".
  - 02b:870-878 names it ("The AlphaSimR route of this book passes phenotypes ... Step 8 of @sec-alphasimr runs the default on them") and 02b:981-986 states the consequence ("It does bear on `weights = NULL` when the columns are phenotypes ... an index on records with $b_j = 1/\mathrm{sd}(y_j)$"). What 02b does NOT do is measure the gap: that half of the 04c sentence stays true. 04c:1333-1335 ("a numerical check that Smith-Hazel is the maximiser, which @sec-response does not give") is true: 02b:891-897 states the maximiser by algebra and 02b:1068-1069 says the restricted index is not derived as a maximiser; keep.

- **04c-C4 (L) -- reported source status (check 3-6 family). Owner: 04c. Prose only.** (02b item, open.)
  - 04c:1399-1402: the restricted index "that @sec-response reports from @kempthorne1959, a paper that chapter did not read".
  - 02b:1048-1052: "The problem statement was read in the full text by the reference check of @sec-ocs; their solution was not read for this book". Restate as problem read, solution not (02b:1215-1219 uses the same split).

- **04c-C5 (L) -- definition borrowed with the wrong scope (check 2). Owner: 04c. Prose only.** (02b item, open.)
  - 04c:562-565: a ratio away from 1 in an outbred population "is the gametic-phase disequilibrium @sec-response defines and @sec-limits measures".
  - 02b:419-424: "the covariance term" is the right side of @eq-response-ld "whatever produced it"; it is called gametic-phase disequilibrium "when it is produced by selection". In 04c's own case (after three random matings of 60 founders) the source is sampling, which 04c:558-560 itself says. And 04c's ratio is `varA/genicVarA` (HW expectation with $\alpha_k$), not 02b's observed-variance covariance term; 04c:534-543 already says the two "genic variances" differ. So the sentence conflates two objects 04c has just separated.

- **04c-C6 (M) -- wrong cross-reference target (check 6). Owner: 04c. Prose only.** (00-C2 from part-introduction-r2; THREAD "04-C1" and Owed.)
  - 04c:798-801: "the halving of heterozygosity per selfing of @sec-hp-inbreeding with its index shifted by one".
  - 00:643-708 (`sec-hp-inbreeding`) contains no selfing and no halving (grep: none). The halving and the $F^{(t)}$ convention ($1 - F^{(t)} = (1/2)^t$, superscript counts selfings, F$_{t+1}$ has $F^{(t)}$) are at 00:86-95, i.e. @sec-hp-cycle. 04c's "index shifted by one" is exactly that convention. Retarget to @sec-hp-cycle; keep @sec-sizing-verify (04:297-330: per-plant heterozygosity $(1/2)^{t-1}$, true). The same wrong target is in 04:1413 and 11b:642 (their owners).

- **04c-C7 (M) -- contradicted statement about 04c in a later chapter (check 6). Owner: 05 (Owed, 05 not yet reviewed in r2). Prose only.**
  - 05:19-22: A1-A8 "are this chapter's list, not a list the Simulation part uses (@sec-sizing and @sec-backcross map their departures onto it; @sec-simulating-crosses and @sec-alphasimr do not)".
  - 04c:2277-2282 maps Step 8 onto A1-A8 label by label ("Against the labels A1--A8 (listed in @sec-hybrid-programme; @sec-backcross maps all eight), Step 8 keeps A1, A3, A4, A6 ... relaxes A2, A5, A7; A8 does not apply"), and 03:183-186 does the same for 03. The THREAD note "05:19-22 says 03 and 04c do not map" is therefore live. 05 should say 03 and 04c do (with 04b's wording in 04b:68-85 as the model), or say they do so in their own words. 04c:2277 "@sec-backcross maps all eight" stays true (04b names all eight; A5, A7, A8 split main body / last section, 04b:80-85).

- **04c-C8 (L) -- label mapping slightly off against 05's A5 and A7 (checks 2, 8). Owner: 04c. Prose only.**
  - 04c:2280-2282: "it relaxes ... A5 (linked sites, every site a QTL) and A7 (directional dominance)".
  - A5 in 05:109-135 (and 00:30-34): biallelic 0/0.5/1 markers, neutrality qualified, linkage equilibrium within pool in the founding draw, and, as a stated LIMIT, marker panel = causal set wherever `simulate_data()` is the source. 03:193-198 meets A5 including "every marker an effect". So "every site a QTL" is the same collapse A5 already keeps, as 04c:446-447 itself says ("@sec-genomic-era (assumption A5) states the same collapse as a limit"); only the linkage half is relaxed.
  - A7 in 05:145-148: "No dominance enters any metric". 04c's diversity metrics (`gd`, `GD_BS`, `F_ST`) have none; dominance enters the trait, and one reported statistic (`heterosis_divergence_share`) is $d$-weighted. 03:183 says 03 "meets" A7 and 04b:82-84 treats A7 as "no dominance enters $\theta$". "Relaxes A7" should say what is relaxed (trait carries dominance; metrics unchanged).

- **04c-C9 (M) -- pointer to the wrong owner (checks 2, 6). Owner: 04c. Prose only.**
  - 04c:2242-2245: the attainable ceiling is "the same ceiling @sec-combinatorial computes on the book's own data" and "the `DE_alpha` and `ref_truncation` scenarios and the ceiling are defined there and in @sec-baseline".
  - The ceiling $\alpha_{\text{trunc}}$ is defined in @sec-baseline (06:925-945, `attainable`) and in "Setting the budget" of @sec-ocs (09:436-452, which also names the `DE_alpha_*` label and the `stage2_select()` warning); @sec-case-study repeats it (12:87-94, 12:553). 10 computes truncation's $\alpha$ as a comparison (10:164, 10:254) but does not define the ceiling or the scenario names. `ref_truncation` occurs in no chapter before 12-case-study (12:84, 142, 345...): grep over `book/*.qmd`. Retarget @sec-combinatorial -> @sec-ocs; send `ref_truncation` to @sec-case-study or drop the claim that it is "defined" earlier. The statement that the ceiling is positive on the book's own data is true (06:935, 09:451).

- **04c-C10 (M) -- same statement stated two ways across chapters (check 2/3; USER DECISION carried, no change in 04c). Owner: 04d, index (and 11c, CLAUDE.md, `R/13` per THREAD).**
  - 04c:225-257 and 1480-1485: one pair of `runMacs()` calls per render, R's stream identical after both; "Not established: a rate for `runMacs()`, anything for `runMacs2()`".
  - 04d:420-422: "@sec-alphasimr's Step 8, whose `runMacs2()` founders are not reproducible"; index:241-242: "founders drawn through MaCS are not reproducible from `set.seed()`". 11c:807-811 is consistent with 04c (not measured; cached CSV treated as non-reproducible). 04c:229-232 says these chapters "treat [them] as not reproducible"; true of 04d, and of 11c only as a cached-file policy.
  - 04c is written to stay true under either outcome; keep it. Listed because the contradiction is live and 04d:422 is the sentence 04d's paired-comparison argument leans on (04d:427-432 keeps "same seed, same founders" for `quickHaplo()`, which holds).

- **04c-C11 (L) -- "locations" is replicates of one environment here; 04d says so (checks 2, 8). Owner: 04c. Prose only; knock-on 04e:67.**
  - 04c:459-464 ("`reps` is the plant idiom for locations"), 1093-1099 ($t$ testers, $r$ locations), the `reps` "locations" of @tbl-alphasimr-accuracy, 1266-1268 and 90:665 ("testers, locations"), against 04c:2290-2292 ("one phenotyping environment ... no genotype-by-environment term -- @sec-programme adds one") and 04d:31-36, 04d:139-146, 04d:1042-1046 ("they are not locations here"; a replicate is "an independent draw of plot error only and not an independent location"; `reps` does not average the shared G x E deviate). 04d:141 cites 04c Step 2 as the place that flagged the idiom.
  - $\sigma^2_e/(t\,r)$ in @eq-alphasimr-accuracy holds because there is no location effect; say so where the idiom is introduced (04c:459-464) or at 04c:1093.
  - Do NOT rename the heading "How many testers, how many locations": 04e:67 quotes it.

- **04c-C12 (L) -- one name, two quantities, in one section (check 1). Owner: 04c (prose); `R/13` unchanged.**
  - `rrs_cfg[["n_sel"]]` = DH lines kept per pool (04c:1843, 2203-2204, 2238-2239) against `stage2_select(n_sel = n_hyb_sel)` = hybrids selected (04c:2227, caption `cap_pipeline`) and 90:17 ($n$, $n_{sel}$: hybrids selected). The chunk avoids the clash with `n_hyb_sel`; prose at 2238-2239 ("`rrs_cfg[["n_sel"]] * rrs_cfg[["n_sel"]]` hybrids over `2 * rrs_cfg[["n_sel"]]` lines") does not. One sentence stating that `n_sel` of the config counts lines, not hybrids, closes it.

- **04c-C13 (L) -- one quantity, a second symbol (check 1). Owner: 04c (rename) or 90 (note). Changes a table column key and code identifiers, no value.**
  - 04c:1341, 1354, 1357, 1364, 1383, 1413-1416 and the caption at 1340: `cor_with_H` = correlation of the index with the aggregate genotype. 90:608 ($W$) and 90:646-647 ("$H$ in @sec-response is the heterosis value $H_i$ ..., not the aggregate genotype, which is $W$"); `H` is also the heterosis vector of 04c:680-688. Candidate: `cor_with_W`.

- **04c-C14 (L) -- symbol $t$ with three uses; 90 declares one (check 1). Owner: 90 (add the selfing-generation use) or 04c.**
  - 04c:796-798 ($t$ = filial generation, $F_t$, $M_{F_t}$), 1094-1096 and @eq-alphasimr-accuracy ($t$ = testers; 04c flags the clash and Student's $t$), 90:210 (cycle index $t$), 90:656 and 90:665 (declares testers only). 04c:1094-1096 already warns; the 90 AlphaSimR row lists $M_{F_t}$ but not $t$ for selfing. No number touched.

- **04c-C15 (L) -- overstated pointer (check 2). Owner: 04c. Prose only.**
  - 04c:532-533: "Their ratio is the whole subject of @sec-limits". 11c has two questions: Robertson's forecast (11c:81-440) and what the metrics cannot see (11c:442-860, which holds the variance-ratio test). 04c:2341-2342 ("where Step 3's gap becomes the subject rather than a diagnostic") and 04c:2349-2351 are accurate and 11c:700-733 confirms the linked arm uses `alphasimr_founder_pools()` and AlphaSimR's `varA`/`genicVarA`.

- **04c-C16 (L) -- unflagged dependence on a later chapter for a principle owned earlier (checks 6, 7). Owner: 04c. Prose only.**
  - 04c:1434-1436: "It is exactly the asymmetry @sec-cycles argues for: selection happens on the hybrid, recycling happens within pool." The principle is A3 / @sec-hp-cycle (00:24-27, 00:270-283), earlier in the book; 11b states and implements it (11b:61-64), later. The Simulation part is otherwise self-contained from Foundations; this and the forward pointers of C9 are the only rest-on-later-chapter statements, and only @sec-programme is announced as later (04c:80-81).

- **04c-C17 (L) -- contract named as three objects (check 2). Owner: 04c. Prose only.**
  - 04c:2333-2335 "the same three-object contract"; 04c:47 and 04c:70 write `{X, f, hybrids, fL}`; 03:52-53 "the three objects, and the optional fourth"; `alphasimr_to_stage1()` returns all four (04c:2206-2213). Say "three-object plus `fL`" or "stage-1 contract".

- **04c-C18 (L) -- redundancy with 02b (check 4). Owner: 02b owns, 04c may cross-reference. No change required.**
  - 04c:1337-1405 (Step 7: equal weights against Smith-Hazel against the restricted index, trait gains, aggregate cost) repeats in full the comparison of 02b:920-1020 (@tbl-response-smith-hazel, restricted index, expected gain) on a simulated covariance pair. 04c:1323-1336 declares what it adds (realised covariance pair, numerical optimum) and, after C2-C4, would be accurate about scope. If a trim is ever wanted, the `optim` check and the covariance pair are the part 02b lacks.

## Checked and found consistent (no finding)

- Opening, 04c:47-56: says why it follows ("returns to the contract of @sec-simulating-crosses and replaces its generator") and that 04 and 04b are not prerequisites; true (04 and 04b run `build_map`/meiosis simulators, no AlphaSimR: 04b:94-95; neither cites @sec-alphasimr). 03:46 and 03:204, 03:223 promise "@sec-alphasimr replaces the generator / relaxes this too, adding outbred founders, directional dominance and several generations of selection": kept (Steps 2, 8). 04c:2358-2360 hands on to @sec-genomic-era; 05:14-22 says what it takes from the Simulation part and why it does not measure the AlphaSimR cycles: consistent.
- Promises into 04c, all kept: 00:277-283 (AlphaSimR loop recombines on testcross merit; commercial hybrids from last cycle's elites; 04c:1860-1864); 02b:132, 02b:395-398 (replicated breeder's-equation check on a different object, $r$ against breeding value: 04c:929-951, `R_observed` transmitted change); 02b:878 (Step 8 runs the default on phenotypes: 04c:1328-1331, 2227); 05b:602-604 (inbreeding depression at $F=1$ = shared term: 04c:585-598, `inbreeding_depression(p, d, F_coef = 1)` asserted); 04e:67 (section "How many testers, how many locations": exists, 04c:1091); 04d:141 (`reps` flagged in Step 2); 11b:47, 11b:159, 11c:702-733, 11c:807-811, 11c:851 (Step 8 trajectories; `alphasimr_founder_pools()`; `varA`/`genicVarA`; one `runMacs()` pair per render, no `runMacs2()` call): all match.
- Imported results that match their source: @eq-alphasimr-hij = @eq-het-value (05b:227) and @eq-alphasimr-hbar = @eq-het-expected (05b:283) on AlphaSimR's coding; @eq-alphasimr-gca dominance part = `gca_A` of @eq-het-gca-sca-terms (05b:1239) with the two $g^A_i$ separated (04c:1042-1045); finite-pool correction and $c = k$ reading of @eq-het-rho-k (05b:2368-2376) and @tbl-mating-quantities (04e:322-336), restated correctly at 04c:1133-1140; Falconer-Mackay $H_{F1} = \sum d_k y_k^2$ as twice the divergence term (05b $y_k^2/2$); partition identities @eq-gd-partition, @eq-ratio-identities (02:513-516), @eq-f-stats (02:399-401), @sec-ct-notation (02:33); $\mathrm{GD}_{WI}$ = half observed heterozygosity (90:231 for the hybrid analogue); default `weights = NULL` $a_j = 1/\mathrm{sd}$ (02b:866-878); Step 6 $r$ against `bv()` and not the $r$ of @eq-response-breeders unless $d = 0$ (02b:110-135); drift direction at the non-fixed sites (05b:610-614, 05b:905-917); "dominance effect", not "dominance deviation", for $d_k$ (04c:403-408, settled).
- `04c:2311-2313` ("no caching is needed, unlike the MABC scans in @sec-backcross"): true of the six cached `mabc_*.csv` (04b:94-95, 04b:1186-1200); 04b now also has live chunks (04b:429, 04b:653), but they are not the scans. Keep. `04c:53` and `04c:2277` ("maps all eight") keep true.
- Every `@sec-` (13 distinct) and every `@eq-`, `@tbl-`, `@fig-` in 04c, including the subtable forms `@tbl-alphasimr-split-1..5` and `@tbl-alphasimr-paired-1,-2`, resolves to a label (script over `book/*.qmd`, labels from `{#...}` and `#| label:`). Book-wide: no `@sec-` target is broken.
- Numbers: nothing in 04c's prose is a hard-coded result; the only literals are design constants (0.4, 0.6, 0.1, -0.4, 60, 80 founders, seeds) and they equal their chunk calls and `rrs_config` (`R/13_alphasimr_bridge.R:26-41`: `mean_dd` 0.4, `var_dd` 0.1, `h2` 0.4). Fragile but not wrong: the caption of @tbl-alphasimr-varcomp writes "`meanDD` = 0.4, `varDD` = 0.1" as literals while the chunk reads `rrs_cfg`; the caption would go stale if `rrs_config` changed. The Step 8 scale (12 + 12 founders, 5 x 150 sites, 4 cycles, 3 DH, 6 elites, 2 testers, 48 draws) differs from `rrs_config` (20 + 20, 5 x 100, 8 elites, `n_traits` 1) by override, declared at 04c:2303-2311.
- Not re-raised: Comstock et al. (1949) cited for existence and title only (04c:61-63, 1020-1022; user PENDING); `R/13_alphasimr_bridge.R:114` roxygen; the 04c MaCS economy item (contested, upheld in round 1).

## Settling of the `Owed` items naming 04c

| Owed item | Status |
|---|---|
| 04c:799-800 retarget @sec-hp-inbreeding -> @sec-hp-cycle | OPEN (04c-C6) |
| foundations-C1 (04c:2182-2186) | OPEN, H (04c-C1) |
| BLUP scope (02b) | OPEN, H (04c-C2) |
| "does not treat" the phenotypic-criteria case (02b) | OPEN (04c-C3) |
| "a paper that chapter did not read" (02b-C6) | OPEN (04c-C4) |
| gametic-phase disequilibrium "@sec-response defines" (02b-C17) | OPEN (04c-C5) |
| 04c:53, 04c:2277, 04c:2312-2313 (keep true) | true, no change |
| A1-A8 "maps all eight" label | true of 04b; 04c's own mapping inexact (04c-C8); 05:19-22 contradicts it (04c-C7) |
| MaCS wording across chapters (USER DECISION) | still contradictory outside 04c (04c-C10) |

## Inbound `@sec-` citations (self-citations discarded; every occurrence counted; script over `book/*.qmd` against the `{#sec-...}` owner of each label)

04c owns one section label, `sec-alphasimr`. Inbound: **36 occurrences from 13 files**: `04d` 9, `index` 4, `11c` 4, `02b` 3, `03` 3, `05b` 3, `00` 2, `05` 2, `11b` 2, `04e` 1, `04f` 1, `90` 1, `92` 1. No other chapter cites an `@eq-`, `@tbl-` or `@fig-` of 04c. 04c is well used; the one citation that misdescribes the chapter is 05:19-22 (04c-C7).

| Chapter | inbound occurrences | citing files |
|---|---|---|
| 00-hybrid-programme | 109 | 20 |
| 01-coancestry | 44 | 16 |
| 02-subdivided | 74 | 18 |
| 02b-response | 60 | 16 |
| 03-simulating-crosses | 48 | 21 |
| 04-population-sizing | 36 | 13 |
| 04b-backcross-introgression | 18 | 10 |
| **04c-alphasimr-pipeline** | **36** | **13** |
| 04d-breeding-programme | 30 | 9 |
| 04e-mating-design | 96 | 18 |
| 04f-sparse-testing | 60 | 12 |
| 04g-joint-allocation | 26 | 11 |
| 05-genomic-era | 95 | 23 |
| 05b-heterosis-dominance | 123 | 22 |
| 06-metric-catalogue | 93 | 24 |
| 07-choosing-metrics | 103 | 21 |
| 08-pipeline-stages | 58 | 19 |
| 08b-genomic-prediction | 43 | 19 |
| 09-optimal-contributions | 85 | 20 |
| 10-combinatorial-selection | 56 | 15 |
| 10b-advanced-selection | 55 | 15 |
| 11-plant-literature | 19 | 9 |
| 11b-diversity-across-cycles | 65 | 20 |
| 11c-limits | 23 | 10 |
| 12-case-study | 22 | 14 |
| 90-notation | 42 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |

Counts include every `{#sec-...}` of a chapter, not only its chapter label. Chapters with zero or one inbound reference: none among the chapters; `91-package` has none (appendix, no `@sec-` target is its own in `_quarto.yml` use). Broken `@sec-` targets: none.
