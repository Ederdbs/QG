# 05b-heterosis-dominance -- response, round 2, iteration 1 (writer step)

Edits uncommitted in the main checkout. "P:" marks what the programmer step still owes for that ID (evidence chunks, hand-typed values, package comments).

| ID | State | What changed / evidence |
|---|---|---|
| 05b-D1 | fixed (opening); closing paragraph under D24 batch | Opening rewritten: no "repeated claim without proof", no "maintain"; GD_BS monitored, not minimised, not a target (index:63-65, 00:854-857, tbl-keystone); 02 credited with the sum identity and neutral trade; on a selected set the sum is stated as the re-pairing expectation. Callout "The divergence term and GD_BS" no longer calls the engine slogan an identity. |
| 05b-C3, B6, C9, M1 | fixed | Same opening edit; first paragraph says why the chapter follows @sec-response. |
| 05b-C10, B7, M2 | fixed | d_k and @eq-het-value credited to @sec-hybrid-programme; derivation hand-over sent to @sec-heterosis-hybrid-identity. P: R18. |
| 05b-C21, M3 | fixed | a_k = beta_k/2 at d_k = 0, scoped to gv of @sec-response (02b:788-794). |
| 05b-C11, M4 | fixed | False "other chapters still use the older name" deleted; @sec-response removed from the list. P: R9 (test comment naming, test-dominance.R:160). |
| 05b-C19, M5 | fixed | w_A, w_B declared rescaled within pool at first use. |
| 05b-C14, C20, M6 | fixed | No "heterosis row"; partition-level derivation credited to @sec-keystone, this section adds the per-locus form. Second half (neutral accounting) shortened in the D2 batch. |
| 05b-M7 | fixed (part 1) | "none of them an optimiser's output" replaced by "none the output of a search under the alpha budget". "Predictable" sentence fixed in the GCA batch. Hand-typed test sizes/tolerances deleted (M15). P: R23. |
| 05b-D5, B5 | fixed | Mackay et al. reported as "to a considerable extent, opposite sides of the same coin", basis dispersion + directional dominance (read in the local PDF under reference/AlphaSimR_Course); identity attributed to the chapter. |
| 05b-D6, C1 | fixed | Budgeted quantity is GD_T = 1 - theta_S of the selected hybrids against random same-size subsets. |
| 05b-D7 | fixed | "Constant" claim and "not a yield loss / no immediate dominance cost" deleted; callout states alpha fixes neither sign nor size of the change in a plan's heterosis (algebra only; no number written). P: R-evidence optional (verdict v2.R (c) not in the chapter). |
| 05b-D8, C2 | fixed | @sec-response-genic reported with additive-trait, inbred, factorial conditions; condition sufficient not necessary, includes trait-locus mean; not established with dominance. |
| 05b-M8 | fixed (here and at SCA/DC paragraph below) | "only case" and "precisely the condition" removed. P: R21. |
| 05b-D9 | fixed | "No conclusion here depends on the difference" deleted; F_BN is a parameter of the draw, expectations are at given F_BN, management statements are about the realised statistic. |
| 05b-D2 | fixed | Comparator stated at the opening, callout and "What actually buys heterosis": invariance is for the inbred mid-parent of A x B; between minus within-pool (or random-mating mid-parent) = sum d y^2 rises under neutral drift for d>0 (identity already asserted in tbl-het-falconer-ch14). "Real pools are not diverged at random" deleted, declared empirical with no data. No ratio typed. P: R1 (optional chunk for between/within along sweep), R/13_dominance.R:75. Dependents to re-read (not edited): index:67-69, 00:73-82, 02 end of keystone, 03:375-377. |
| 05b-M10 | fixed (prose) | Rows said to differ in F_BN and in the random draw; "that is not drift, it is estimation" replaced (one draw cannot separate). P: M10/R7 replication of both neutral sweeps; code comment at tbl-het-sweep. |
| 05b-M13 | fixed | "number of lines sampled per pool is small". |
| 05b-C14 (second half), M6 | fixed | GD_WS accounting shortened to a pointer to @sec-keystone. |
| 05b-D10 a, b, c | fixed (prose) | (a) only y2-bar is frequency information. (b) split of aligned - anti-aligned (total, shared, divergence) now inline from `al`; stratified contrast set beside the three-placement one; caption says three placements, not the range. (c) new paragraph: E[H] = m[dbar hbar + cov(d,h)], ordering by cov(d,h), maximum by sorting d on h (checked in scratch: 464.04, cov(d,y2) 0.0290, vs aligned 436.45; not typed in the text). P: assert the cov(d,h) identity and add the sorted-on-h and fixed-cov permutation evidence. |
| 05b-D12, C5 | fixed | 08 reported as logging the whole s1_monitor panel and watching mean_sq_delta_p; "stand-ins" and "already being logged" deleted. |
| 05b-M11 | fixed (prose) | 0.9/0.1 threshold stated; zero up to 0.10 scoped to this draw. P: M11/R6 replication over pool seeds; comment above stopifnot in tbl-het-sweep. |
| 05b-M12 | fixed | mean_abs_delta_p assessed algebraically: brackets y2-bar, does not determine it. P: optional assertion. |
| 05b-D4, B3, B4 | fixed | Lamkey and Edwards (1999, p. 34) cited at @eq-het-split with both mid-parents (new bib entry lamkey1999; page content taken from refcheck's full-text reading, not reread by me); @reif2007 Eqs. 1-2 at a = 0 cited after @eq-het-var-components (checked by algebra); "The exact orthogonal split is the book's own" deleted. |
| 05b-D3, C4, B8 | fixed | Testers' frequencies v_k at the opening, the GCA-of-cross-mean sentence, the testcross row-effect paragraph and the protocol intro (protocol edit below); "no epistasis" restored. New identity g_i + s_iT = sum d (1 - 2 v_T) du checked in scratch (all.equal TRUE, T = first 3 testers). P: assert it; R14; test/R comments. |
| 05b-D13 | fixed | Tester count in the tester-mean derivation written |T|; no second use of k outside Step 6. |
| 05b-D14 | fixed | "Covariance up to 1/m" replaced; states why it is not a covariance. P: R/13_dominance.R:159. |
| 05b-C23, M16 | fixed | Attribution as in 00:257-265 (kadoumi2025, hull1945, comstock1949 title only). |
| 05b-M7 (part 2) | fixed | "Predictable from the pool-A parent" restricted to that locus's contribution. |
| 05b-M17 | fixed | Within-pool diversity is not isolated by the budget. |
| 05b-D15 | fixed (prose) | "Mean stays fixed" replaced (realised means 343.97 to 359.33 in scratch, not typed); direction stated for expectations only, with expected total per locus 2 d^2 w u (1 - 2wu) (identity checked in scratch, all.equal TRUE); rows 4 -> 5 rise shown inline; "denominator recovers" replaced. P: assert the expected-total identity; add realised mean H to the reloc table; optionally monotonicity over pool seeds. |
| 05b-D16, B2 | fixed | Reif et al. theorem scoped (one biallelic locus, divergent pair vs synthetic samples); at a = 0 the share is r/(1+r) of their ratio; differences restated. |
| 05b-D17 | fixed | "Additive model looks better" deleted; alignment zero in expectation only. P: R20 (realised relative covariance per row, if shown). |
| 05b-M19 | fixed | Table and figure captions say the grid of @tbl-het-sweep plus fst = 0.15. |
| 05b-M20 | fixed | SCA majority/minority scoped to the ancestral U(0.05, 0.95) spectrum (scratch: expected share 0.66 at F_BN 0.02, 0.30 under U(0.05, 0.2); not typed). P: optional assertion. |
| 05b-D18 | fixed (prose) | Premise paragraph narrowed to one configuration and one parent draw; gamete s.d. no longer used as the yardstick; false "each replicate's mid-parent" sentence replaced by the algebra E[gain] = sum d y^2 over parent and gamete draws; warning sign and threshold made consistent (error rate, no value supplied). P: D18/R2 replicate over parent draws (verdict: s.d. 8.85 over 1000) and over fst / parental heterozygosity; show gain dispersion beside the factor; assert the expectation. |
| 05b-C13, D19 | fixed | Uniform-usage condition stated; failure on the truncation selection reported. |
| 05b-M21 | fixed | Data needs of steps 1-5 restated. |
| 05b-D20 | fixed | Step 3: only option "of the three"; no fit, data requirements, identifiability or uncertainty of d_k treated. Lambda section and Step 8 edited in the next batch. P: R15. |
| 05b-D21 | fixed (prose) | "Expect tens of per cent", "usage cap sits between", "discrepancy is not small" deleted/scoped to one truncation set. P: D21/R3 random sets, diversity greedy, max_use, other sizes. |
| 05b-D22, M22 | fixed (prose) | "Exact at k = 1" and Jensen/cov reasons deleted; finite enumerable population stated; "from five testers" replaced (no k = 4; values at 3 and 5 inline); standard errors above 0.85 deleted. P: D22/R4 exact enumeration k = 1..5 (then replace the Monte Carlo wording). |
| 05b-D23 | fixed (prose) | Protocol intro: nothing exercised on data with error, missing crosses or unknown d; aliasing of SCA, error and GxE (Step 6, Step 7); centred effects instead of default lm contrasts; reconstruction check void on lm route; tester threshold declared error-free, error term of @sec-mating-tester stated; single-tester value includes s_it. P: D23/R22 chunks for noisy residual (1.88, 0.71), default-contrast means, rho_5 with sigma2_e = sigma2_SCA (0.74; k = 10), single-tester omitted term. |
| 05b-D10 d, e | fixed | Step 8 rewritten: present-state statistics do not decide a change; dE[H]/dp_A = d(1 - 2 p_B); counterexample values 0.42 -> 0.41 inline from heterosis_expected(). Plans with equal alpha also differ in the d-weighted shared term (m times the difference in cov(d, 2 pbar qbar)). P: optional assertion of the derivative and the two-plan identity. |
| 05b-D11 | fixed | Band: only the upper side argued, at Trap 3 report, relocation callout, Step 5 and "Where this connects"; Step 8 retitled, no threshold; no longer says alignment replaces the band; reconciled with @tbl-keystone (GD_BS not a target). Follower sites in 03/05/09/10/04g/90 are Owed. |
| 05b-D1 (closing), C3 | fixed | "Singled out for protection" deleted. |
| 05b-D20 (cont.) | fixed | "A programme does not need per-locus effects ... not much" deleted; dependence on two covariances stated as algebra, no estimator given. |
| 05b-C12, M23 | fixed | SCA "among" what 08b does not model. |
| 05b-D24, B1 | fixed | "Not recoverable" claim and white2020 sentence deleted; narrowed to: divergence statistics do not fix the expected heterosis of a pair when d varies; experiment varies d on one pair; flat d gives 1 - theta_AB. |
| 05b-D25, C22 | fixed | Independence of d and additive effects declared; 04c draws d = delta abs(a) (04c:420-423); "only process" deleted. P: none. |
| 05b-M18 | fixed (captions) | "units of $d$" in captions replaced by "trait units of the $d_k$"; squared likewise. P: same wording in fig-heterosis-alignment and fig-heterosis-relocation ylab strings and the `unit` column of tbl-het-step1-noninbred (code, not touched). |
| 05b-M15 | partly fixed | Deleted typed test sizes/tolerances (hybrid-identity section) and "about 5e-55" in the tbl-het-step7-spread caption. P: R19 remainder (0.05/0.95 constants in inline E[2p*q*] and F_peak, seed ranges, 0.85 threshold, 0.9/0.1 in the new thr sentence, caption numbers). |
| 05b-M9 | fixed | Opening: selection is on cross performance, heterosis one part. |
| 05b-C6, D26 (02b) | fixed | gv split now in the notation of @eq-hp-gca-sca (genetic values, no plot error); @sec-heterosis-gca-sca described as the split of the mid-parent heterosis, a different quantity; priority claim "the book's own" removed. |
| 05b-C15, M25 (02b) | fixed | h_k -> H_{S,k}, bar h -> bar H_S (02b only). 90 row Owed. |
| 05b-C16, M26 (02b) | fixed | p^S_Ak -> p_{Ak,w} (02b only), tied to p_{A,w} of @sec-heterosis-step4. 05 and 90 Owed. |
| 05b-C7, D27 (02) | fixed | End of @sec-keystone: neutral invariance holds for any d not depending on the frequencies, flat or not; flat d needed only to read GD_BS/GD_T as the two terms; the trade need not hold under association with d. |
| 05b-C5 | fixed | See D12. |
| 05b-M14 | open, programmer | No prose change required. P: R16 assertions for tbl-het-cancellation, @eq-het-var-bn, @eq-het-gca-peak, @eq-het-sca-gca-ratio, the variance split, the 0.365 level; plus the new identities listed under P in the D rows. |
| 05b-B9, B10, B11 | no change | As the verdict rules (NOT VERIFIED, non-decisive). |
| 05b-M24 | open, programmer | Tracked "typ 2.json" under book/_freeze not touched (no git command run). |

## Programmer

Final qmd md5 `07b03edfb9c985ececba09331e430adc`. `knitr::knit` of a scratch copy against the reinstalled package: all `stopifnot()` pass, 10.8 s (writer's text: 9.0 s; +1.8 s). Not rendered: the 05b freeze and `docs/` are stale. 12 labelled chunks added, none draws; unnamed chunks unchanged (4). `devtools::document()` rewrote `man/heterosis_{partition,gca_sca}.Rd`, `man/inbreeding_depression.Rd`; `devtools::test()` 131 tests, 867 expectations, 0 failed/errors/skipped/warnings; installed; `make_downloads.R` changed only the 05b script, which runs in an empty directory (exit 0).

| ID | State | Evidence |
|---|---|---|
| 05b-R1, D2 | fixed | tbl-het-falconer-ch14: literal mean of all within-pool crosses == random-mating mid-parent; R/13 `heterosis_partition` roxygen scoped to the inbred mid-parent. |
| 05b-R2, D18 | fixed | tbl-het-step1-parent-draws (1000 parent draws; gain 66.08, s.d. 8.85; 17 % within one gamete s.d.; factor 80 % range 4.5-6.5; oracle loop; 4 s.e. assertion against sum d y^2) and tbl-het-step1-factor (ratio of expectations by fst and parental heterozygosity: 17.4 / 5.40 / 2.10 at h = 1; the verdict's 21.1 / 5.6 / 2.1 are medians of per-draw ratios). Premise paragraph and Step 1 text updated. |
| 05b-R3, D21 | fixed | tbl-het-step4-selections: truncation 30/60/120, greedy w = 0, max_use 4/6/10/15, 500 random sets (divergence error -10.2 to -2.6 %, median -6.1 %). Step 4 text, threshold and Step 5 updated. |
| 05b-R4, D22, M22 | fixed | All tester sets enumerated for k = 1..5 (literal check of one set per k); residual -0.0022 at k = 1, +0.0019 to +0.0030 at k = 2..5; Monte Carlo wording replaced; k = 4 shown. The signs are asserted and labelled "this realisation": over pool seeds 1-40 k = 1 is negative in 23, k = 2..5 all positive in 33. |
| 05b-R5, R8, D15 | fixed | chk-het-var-bn asserts 2 d^2 wu(1-2wu) and monotonicity; `mean_H` in tbl-het-relocation; over pool seeds 1-20 total monotone 16, end below start 20, SCA monotone 20, mean H end change -3.3 to +3.3 %; "numerator falls proportionally more" asserted. Prose "not tabulated here" and "no dispersion reported" adjusted. |
| 05b-R6, M11 | fixed | Comment above the `stopifnot` in tbl-het-sweep; tbl-het-sweep-replicates: zero up to 0.10 in 89 of 100 seeds, first > 1 % at 0.3 in 66, 0.45 in 34; threshold read from `formals(pool_complementarity)`. |
| 05b-R7, M10 | fixed | tbl-het-sweep-replicates (100 pool seeds): mean gaps = offset and mean total = E[2p*q*] within 4 s.e. (20 independent blocks of 100: 0 fail, max abs z 2.9); change difference median 5.3 %, max 21 %; both signs in 75 seeds. Relocation sweep: see D15 (20 seeds; the four percentages themselves remain one draw, said so). |
| 05b-R9, M4 | fixed | grep: "dominance deviation" only in 05b and 04c:406 (both Fisher's); test comment now "dominance effects". |
| 05b-R10, D12 | fixed | Writer text checked against 08 (S1 panel paragraph and Trap 3). |
| 05b-R11, D19 | fixed | Writer text checked against the 05 table caption (uniform sets asserted, truncation fails). |
| 05b-R12, M23 | fixed | Checked: SCA is the second item of the 08b callout; text no longer says "first". |
| 05b-R13, D8 | fixed | Writer text checked against 02b (sufficient condition; not established with dominance). |
| 05b-R14, D3 | fixed | chk-het-tester-set: g_i + s_iT == sum d (1 - 2 v_T) du and the testcross mean, for 3 testers and all 25. |
| 05b-R15, D20 | fixed | Writer text; no estimator is claimed anywhere in the edited chunks. |
| 05b-R16, M14 | fixed | Assertions: tbl-het-cancellation; chk-het-var-bn (@eq-het-var-bn against numerical integration over Beta, tol 1e-6, p* in {.1,.3,.5,.8}, F in {.02,.1,.2,.45}); tbl-het-gca-peak (per-locus and weighted maximiser, 8pq = 1 edge, F_peak by `optimise`); chk-het-sca-gca-ratio; variance split in tbl-het-var-components; E[2p*q*] against `integrate` and the replicate totals; ranks/df in tbl-het-step6-layout. |
| 05b-R17, D1, D11 | fixed | grep: no "maintain"/"singled out" left in 05b; R/13 file header rewritten. |
| 05b-R18, M2 | fixed | Writer text checked (00 introduces d_k and @eq-het-value). |
| 05b-R19, M15 | fixed | `anc`/`Ep` defined once and inline; "25 lines per pool" inline; 0.9/0.1 from formals; 0.85 is `rho_min` inline. Captions keep 625 / 25 + 25 / 2000, now pinned by a `stopifnot` in the setup chunk; caption seeds mirror literals in their own chunk. |
| 05b-R20, D17 | fixed | `rel_cov` column in tbl-het-relocation, range inline (-0.045 to 0.038). |
| 05b-R21, M8 | fixed | grep: "only case" / "precisely the condition" gone. |
| 05b-R22, D23 | fixed | tbl-het-step7-noise: uncentred coefficient mean -4.49, centred and `contr.sum` == `gca_A`; seed 11 residual ratio 1.88, cor 0.71; 200 draws 1.93 vs expected 1.92 (4 s.e.); s_i1 max 20.4; rho_5 0.74 and k = 10 at sigma_e^2 = sigma_SCA^2 in Step 6. cor 0.42 is of H_i1 (not s_i1, which is -0.15) with g^A: written that way. Protocol intro and Step 7 "not exercised on data with error" adjusted for the added draws. |
| 05b-R23, M7, M13, D21 | fixed | Writer wording; the capped plans are now computed (R3). |
| 05b-R24, M24 | fixed | `typ 2.json` removed with plain `rm` (shows as unstaged deletion). Gitignored orphan svg under `docs/` untouched. |
| 05b-D7 | fixed | R/13 `inbreeding_depression` roxygen: "constant" claim removed. Optional selected-set chunk not added (text says it is not measured). |
| 05b-D10 | fixed | tbl-het-alignment-cov: E[H] = m[dbar hbar + cov(d,h)], split of cov(d,h), ordering, sorts on h (235.7 / 464.0), equal-y^2 permutations (280.3 / 425.4); chk-het-step8-derivative; chk-het-plan-split (two selections, GD_T == 1 - theta_S). "The chapter does not search for the extremes" replaced (they are the sorts on h). New: `aligned`/`anti-aligned` are not unique (23 distinct y^2); tie-breaking by shared weight moves the ratio 1.50-1.62 (1.55 by locus order); one sentence added after the table. |
| 05b-D14 | fixed | R/13 `heterosis_gca_sca` roxygen: inner product, not covariance. |
| 05b-M12 | fixed | Both bracket inequalities asserted in tbl-het-msdp. |
| 05b-M18 | fixed | Two figure ylab strings and the `unit` column. The flat-d sweep ylab ("units of d, d_k = 1") kept: correct there. |
| 05b-M20 | fixed | chk-het-sca-share asserts majority/minority; shares inline (0.66, 0.30). |
| tests (THREAD) | fixed | `test-dominance.R`: comment and two test descriptions scoped; no expectation, tolerance or seed changed. |

Open, outside this list (not edited): `R/01_metrics.R` roxygen of `theta_pools()` and `gd_partition()` still calls GD_BS "the engine of heterosis ... must be preserved" (THREAD Owed, 02).
