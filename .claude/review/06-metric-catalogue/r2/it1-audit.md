# 06-metric-catalogue -- round 2, iteration 1, audit (read-only)

Text audited: `book/06-metric-catalogue.qmd` as in the working tree (identical to HEAD, `git diff` empty), 1028 lines, branch `review-round2`. Nothing under `book/`, `R/`, `tests/` edited; `book/Rplots.pdf` untouched; no `quarto render`, no `run_mabc.R`. Scratch: `.../scratchpad/k06/` (knit), `a1.R` ... `a8.R`.

## Method (what was run)

- Installed `hybdiv` == working tree: `deparse()` of all 229 namespace objects, installed vs `pkgload::load_all()`, identical. The knit below therefore uses the code in `R/` (which has uncommitted round-2 edits).
- Chapter knitted with `knitr::knit` on a scratch copy (23 s): every `stopifnot()` passes. All numbers with >= 3 decimals compared with the committed freeze (`book/_freeze/06-metric-catalogue/execute-results/html.json`; its `hash` == md5 of the qmd): identical (only code-text `0.001`). `docs/06-metric-catalogue.html` carries the same inline values (4.13 %, 12 of 20, 1.32 s.e.). `book/downloads/06-metric-catalogue.R`: every chunk code line present (only `source("_common.R")` replaced by the generator header).
- Slow literal oracles (loops over the definitions) against the package, on the five chapter selections: `theta_group` (double loop over `f`), `f` itself (5 x 5 entries from the marker formula, diff 0), `theta_from_freq` (diff <= 1e-16), `status_number`, `ne_parents` (p_i = k_i/(2n), sum p = 1, diff 0), `alleles_lost` (and `ctx$maf_pop` == `colMeans(X)` of the 625 candidates), `ene`, `ane` (diff 0), `eff_dim` (explicit centering matrix, diff <= 3e-14), `GD_BS = mean((pA-pB)^2)/2`, `GD_T`, `1 - theta_AB == mean(pA(1-pB) + pB(1-pA))` (diff <= 2e-16), `GD_WI_hyb == mean(X == 0.5)/2` (diff <= 6e-17), `alleles_retained()` vs the literal sum over markers on 5 set sizes (exact). `Lh <- simulate_lines(book_cfg)/2` reproduces `ctx$X` and `ctx$fL` (all.equal TRUE).
- Independent null for the z column: own loop, own seed, 1000 random subsets, own F_drift/F_hom (`keep` markers): truncation GD z -17.15 (chapter -17.06), F_drift 36.60 (35.08; two nulls with s.e. ~0.8 each, 1.9 s.e. of the difference is not reached: 1.5 / 1.1), F_hom 9.67 (9.41), alleles_lost 15.4 (14.9), Ne_par -12.3 (-12.2), capped GD -1.42 (-1.4), capped ANE 16.0 (16.4). Same signs, same order.
- Stochastic claims rerun (see 06-R2, 06-R7 below): 20 other data seeds, three other null seeds, 40 data seeds for the attainable alpha, bootstrap s.e. of the concentration shares.
- Tests: `devtools::test(filter = "metrics|lenses|stage-metrics|dominance")`: 0 failures.
- All `@sec-/@eq-/@tbl-` targets resolve (0 unresolved); all 13 cite keys are in `references.bib`; the chapter is pure ASCII. It reads only `book/data/metric_redundancy.csv` (via `book_data()`, labelled cached external data, no producer in the repository: correct). No figure chunk: no `unnamed-chunk-*` figure in `docs/` or `book/_freeze/06-metric-catalogue/` (only `execute-results/`). Nothing added/removed/relabelled by this audit.
- Sources read: `reference/papers/` Lopez-Cortegano et al. (2019) (pp. 1-3, 6-8: the lambda values 1, 0, 1000, 0.5 and the Bennewitz & Meuwissen attribution, `H_T = D_G + lambda H_S`, five subpopulations, A_T beats H_T except at lambda = 1000, the Fernandez et al. mechanism "rare alleles ... maintained at low frequencies ... more likely to be eventually lost"); De Beukelaer et al. (2018) (E-NE closest *other* entry; A-NE over the whole collection). All as the chapter reports them.

Severity: H = claim the evidence does not support; M = wrong or misleading wording/number, or an Owed item still open; L = hygiene.

## Findings

### 06-R1 (M) -- the "right control" of the GD_BS concentration share is available and the text says it is not (Owed 06-M24(a), open)
- `06:597-645`, `tbl-catalogue-gdbs-conc`, chunk `gdbs-matching`: three controls give 81 % / 49 % / 27 % of the rise in GD_BS; "which of the three rules is the right control was not settled here" (06:639), then "Under the matched rule most of the rise is the usage-concentration effect" (06:639-641). "The matched rule" is not defined at that point (the reader has three rules and has just been told none is right).
- The exact control exists and is the one `05:1955-1960` and `tbl-era-step6-seeds` already use: permute truncation's own usage counts among the lines of each pool (keeps the concentration profile, discards line identity). On this draw (my `a5.R`; `GD_BS` from `w_A, w_B` and `fL`, equal to `gd_partition()` to 0): truncation 0.05241, random mean 0.03580 (300 draws, seed 5, as the chapter), permutation mean 0.05105 (4000 permutations, within-pool, seed 1), sd 0.00120. Share reproduced by usage profile alone: **0.918**; truncation vs permutation distribution z = 1.1, two-sided permutation p = 0.25 (2.5-97.5 %: 0.0486-0.0533). So the 81 % is a lower bound from a control that is slightly less concentrated (as the chunk comment says), the 49 % and 27 % come from controls that spread usage over more lines than truncation does, and the "not settled" can be settled.
- The Monte Carlo s.e. of the three shares (06-M24, "not computed"): bootstrap over the 300 draws of both arms, 2000 resamples: 0.0046 (5 x 12), 0.0041 (7 x 17), 0.0036 (10 x 23), i.e. 0.4-0.5 percentage points. The spread between rules (81 / 49 / 27) is therefore control mismatch, not noise; the chapter's "one draw" caveat is the only real limit.
- Fix: replace the three-rule paragraph by (or add) the usage-profile permutation, cite @sec-era-step6 / @tbl-era-step6-seeds for the twenty-draw version, and say "matched" only for it. One live chunk, cheap (3 ms per permutation).

### 06-R2 (M) -- "a 5 % limit would be inoperative" rests on one founder draw, with no range
- `06:934-936`: "truncation reaches alpha = 4.13 %, so a 5 % limit would `r if (attainable < 0.05) "be inoperative" else "bind"`". The inline switch makes the sentence follow the draw. The text limits transfer to other scales (06:937-939) but not across draws at this scale.
- `a6b.R`: `simulate_data(seed = 1..40)`, `null_distribution(B = 2000, seed = 7)`, `alpha_loss(sel_truncation)`: range 0.0202 to 0.0585, median 0.0384; alpha >= 0.05 on **3 of 40** draws (seeds 26, 30, 36: 0.0517, 0.0585, 0.0507); seeds 1-20 all below 0.0473 (so round 1's 0.027-0.047 stands). At the `sim_config` default (50 + 50, 5000) with n = 60, one draw, 400 subsets: 0.048 (a number the chapter says "is not computed"; it is cheap).
- The claim "the value does not transfer to either [scale]" is supported by the draw-to-draw spread alone, which the chapter does not show. Criterion 7/8: unit of replication = founder draw, 1 of 40 shown.
- Fix: one sentence with the range over 20 draws from a live chunk (B = 200 is enough: the s.e. of GD_ref is 1.7e-5 at B = 2000).

### 06-R3 (L) -- typed numbers that a loaded object or an assertion already supplies
- `06:487` "12,000 alleles ... m = 6,000": the cache is already read in `red-cache`; `unique(red$alleles_retained + red$alleles_fixed)` is 12000 on all 621 rows (07:344 asserts it). Compute it or cite 07.
- `06:937-938` "71 + 71, 25000" and "50 + 50, 5000": the second pair is `sim_config$n_pool_A/n_pool_B/m` (installed object, 50/50/5000); the first exists only in the roxygen of `sim_config` (no object), so it stays typed, which is acceptable if it says where it comes from (it does: A8).
- `06:836, 857` "400 subsets" and "within 4": literals typed in prose and in the chunk; `06:598` "300 draws" is `R_conc`. Minor: make them one variable each.
- Not findings: all numbers that depend on a computation (Ne_par reduction 62.2 %, theta +2.01 %, 0.727-0.747, 0.0174-0.0178, 0.017 %, 26.19 / 1.47 / 18, 0.0043, 0.505-0.512, 1.32 s.e., 2.2 %, 12 of 20, ...) are inline `r ...`. Typed and not computed elsewhere: the hypothetical 200 hybrids / 12 lines (06:261, declared "constructed, not computed") and the "5 %" illustrations.

### 06-R4 (L) -- identities stated in prose and not asserted
- `06:785` comment "same draw as ctx" (`Lh <- simulate_lines(book_cfg) / 2`): the lambda_d table is only right if `Lh` is the line matrix behind `ctx`. True here (`all.equal((Lh[ped$a,] + Lh[ped$b,]) / 2, ctx[["X"]])`, `Lh` against `ctx[["fL"]]`), not asserted. One `stopifnot()`.
- `06:189-191` "theta_S in [1/2, 1] and N_s in [1/2, 1] for every set" and `06:205` "Five individuals give N_s = 1, not 5": the first is printed (0.727-0.747 on the five selections), the second is a table of two numbers; neither is a `stopifnot()` (`lo[["Ns"]] == 1`, `hi[["theta"]] == 1`, `all(cmp[, "theta"] >= 0.5)`).
- `06:264-266` "bounded above by the number of lines": not asserted (`ne_parents <= ctx$n_lines`, true on the five).

### 06-R5 (L) -- "would only re-measure theta" is not shown
- `06:477-479` (and the `eff_dim()` roxygen, `R/01_metrics.R`, "only re-measures theta"). On the five selections the uncentered ratio is 1.472, 1.466, 1.422, 1.477, 1.410 and `(mean diag f / theta)^2` is 1.4746, 1.4692, 1.4263, 1.4795, 1.4143 (max abs diff 0.0044): when the leading eigenvalue dominates, `(sum l)^2 / sum l^2 ~ (tr f)^2 / l_1^2` and `l_1 >= n theta`, so the quantity is a function of the diagonal-to-theta ratio, not of theta, and it moves by 5 % over selections whose theta spans 2.7 %. The Rayleigh assertion the chunk makes supports "its leading eigenvalue is about n theta", not "it re-measures theta". The cached column's rho = -0.967 with theta (reproduced) is the evidence for the practical consequence. Reword to what the chunk shows.

### 06-R6 (L) -- `null_distribution()` seed is taken from the default
- `06:885`: `null_distribution(ctx, n_sel, B = 2000, B_full = 1000)` with comment "seed 7" and captions (`tbl-catalogue-gd-baseline`, `tbl-catalogue-z`) naming `seed = 7`; the call omits `seed`. It works because `R/02_benchmark.R:17` defaults to 7. 05 passes it (`05:346`). Pass `seed = 7` explicitly, so the identity with @tbl-era-signature-z (same call, 06:980-982) does not depend on a default.

### 06-R7 (L, observation) -- the 12 of 20 is not a stable proportion; the contrast is
- `tbl-catalogue-seeds-z`, `06:1000-1021`. Rerun with the chapter's protocol (`a4.R`): data seeds 1-20 (chapter): capped-truncation GD |z| > 2 on 12/20; data seeds 21-40: 7/20; seeds 1-20 with null seed 8: 12/20, seed 9: 11/20. ANE_cap z > 2: 20/20 in all four runs (min |z_ANE| / |z_GD| = 3.8, 4.7, 4.0, 3.3). |z F_drift| > |z GD| for truncation: 20/20 in all four. |z Ne_par| < |z GD|: 18, 19, 18, 17 of 20. So the text's "robust statement is the contrast" holds; the count "12 of 20" (06:1002, 1013) and "fails on the rest" describe these twenty draws only, and a 7-12 range at n = 20 is the binomial s.e. (0.11). The caption/limits already say one subset size, one scale, smaller null; add that the count moves between 7 and 12 on other 20 draws, or drop it from the interpretation.

### 06-R8 (L) -- wording and form
- `06:172-173` "The matrix route is the one that belongs in an optimiser's inner loop, against the frequency route." Garbled; the next sentence (defers to @sec-choosing-cost) is right (07:300-310: cheaper than the line route only at large n).
- `06:290-296`, eq. `alleles-lost`: "polymorphic in the population" is MAF >= 0.05 in `ctx$maf_pop`, and "(pop)" is the N = 625 candidate hybrids (verified identical to `colMeans(X)`), not the founder population. One clause.
- `06:193-202` `tbl-catalogue-ns-edge` still prints its data frame without `fmt()` (06-M26 of round 1, open, form only; values are exact 0.5 and 1).
- `06:77, 265` `ctx$n_lines`, `ctx$m`; `ctx[["ped"]]$a`, `$b`; `null$cheap`, `null$full`, `null$gd_ref`, `null$gd_sd` use `$` where the repository rule is `[["name"]]` for `ctx`. Every name is exact, no partial match occurs today (checked `names(ctx)`, `names(ctx$ped)`). `sapply` is used where `vapply` is the rule (06:86, 206-207, 271, 304, 311, 411, 457, 524, 533, 662, 957); results are numeric vectors, so no silent type change.
- `tbl-catalogue-timing` ratio 15.8 against the operation-count ratio m / n = 33: the text claims no ratio, so no finding; the caption already says unreplicated.

### 06-R9 (L, package) -- no test or `ref_*` oracle for `alleles_retained()` / `alleles_retained_fast()`
- `06:317-331` defines `A_ret` and names both functions. `grep -rn "alleles_retained" tests/ R/09_reference.R` finds nothing; `ref_alleles_lost` and `ref_alleles_fixed` exist, a retained oracle does not. I checked `alleles_retained()` against the literal loop (5 set sizes, exact, `a8.R`); `alleles_retained_fast()` not run (needs `pack_lines()` bits; `simulate_data()` leaves `ctx$bits` NULL) -- NOT VERIFIED here. Owner: package (`R/09_reference.R` + `test-metrics.R`), not 06's text. 91/90 list both functions as exported.

## Owed items addressed to 06 (status)

| Item | Status |
|---|---|
| "production scale" wording (THREAD, 00-C22 / 05-R11 / 05-C21) | SETTLED. `06:936-939` names "package's production scale (71 + 71 lines, 25000 markers, as in A8 of @sec-era-programme)" and "the `sim_config` default (50 + 50, 5000)" as two scales, computes neither, and does not call the `sim_config` default "production". Agrees with `05:171-177` (A8) and with `12:57-58`. `sim_config` = 50/50/5000 verified. No residue. Residual: 06-R2 (the teaching-scale value itself is one draw). |
| 06-M24(a) right control / s.e. of the shares | OPEN, now decidable: 06-R1. |
| 06-M26(b) `fmt()` on `tbl-catalogue-ns-edge` | OPEN, form only: 06-R8. |
| 06-C13 / 10b:1245 "@sec-catalogue's rule" | Settled in 10b per THREAD (10b:1829-1832); not in 06. |
| 03's `tbl-gd-baseline` as a pointer (part-simulation-r2, redundancy table) | For the 03/06 decision: 06 owns the bias (`eq-catalogue-bias`) and its check (residual 1.32 s.e., asserted < 4) and says 03's 0.681 % differs from its own 0.680 % by the draw of the subsets (checked: GD_ref 0.32586 in both to 5 digits, apparent loss 0.6797 here). 06 would stand without 03's table; reducing 03 to a pointer loses nothing 06 does not have. Not 06's edit. |
| 11b statement at 06:501-505 (what 11b logs / plots / tabulates) | Still true: `cycles_*.csv` carry `theta_A, theta_B, GD_T, GD_BS`; 11b plots index, `GD`, `F_drift`, tabulates `GD_WS` at cycles 0 and 15 and asserts `GD_WS == 1 - (theta_A + theta_B)/2` (11b:110, 985-987). |
| 05's `@tbl-era-seeds-z` "no consistent sign" (06:239-241) | True against the frozen 05 table: z_trunc_F1het negative in 7 of 20, above 2 in 4, below -2 in 2. 06's own draw (seed 1) is a positive one. |
| 05's `@tbl-era-signature-z` "same null call, same selection" (06:980-982) | True: same call (`B = 2000, B_full = 1000, seed = 7`), 05 prints -17.06 / 9.41 / 35.08 for truncation, 06 prints -17.1 / 9.4 / 35.1. |

## What was verified and holds (no finding)

- `eq-catalogue-split` (asserted on 5 selections); `eq-catalogue-theta-freq` (diff 0); `GD == He_Nei`; `eq-catalogue-bias` re-derived by hand (`E[theta_S] - theta_N = (1/n - 1/N)(f_d - f_o)`), predicted 2.222e-3, observed 2.277e-3, s.e. 4.1e-5, residual 1.32 s.e.; Spearman(theta, off-diagonal) is 1 on the five selections and **0.99991 over 1000 random subsets** (supports "rank almost identically", 06:61-63).
- `tbl-catalogue-het-identity`: `1 - theta_AB == GD_T + GD_BS` (diff <= 2e-16), realised F1 het differs by up to 0.0043, as stated; `eq-catalogue-lambda-d` algebra re-derived (`sum d(H_S + 2 D_G) / m = 2 dbar_D (D_G + lambda_d H_S)`), `lambda_d` 0.505-0.512 and `heterosis_expected()/m` as asserted; per-locus `D_G = (pA - pB)^2/2` and `H_T = H_S + D_G` checked.
- Redundancy numbers from the cache: Spearman with theta 0.932 / -0.925 / -0.967 over 621 rows; residual rank s.d. after a quadratic fit on rank(theta): alleles_retained 0.521, E_NE 0.523, A_NE 0.556, theta_between 0.653, alleles_lost_MAF 0.352, Ne_parents 0.364 -- the "more than half" / "about a third, as much as N_e,par" statements hold. `alleles_retained + alleles_fixed == 12000` on 621 rows.
- `ane()` self-distance statement (06:427-433): on all five selections each selected hybrid's nearest selected entry is itself (60 of 60), so "each selected individual contributes its own self-distance instead of 0" is exact on these data (in general it contributes the minimum of its self-distance and its distance to another selected hybrid; not stated, harmless). Gap = (n/N) x mean(1 - f_ii) = 0.0174-0.0178.
- Attainable alpha 4.129 % on seed 1 (chapter) = my `a6b.R` seed 1 (0.0413).
- `set.seed()` immediately before each draw that matters: 41 (idx), 42 (`sel_random`, first in the list), 5 (random arm, concentration arm, every `share_k` call), 3, 8, 11; `null_distribution()` seeds itself (default 7, 06-R6). No AlphaSimR/MaCS here.
- Timing table is one unreplicated run (caption says so); no text number depends on it.

## NOT VERIFIED

- Toro et al. (2020) abstract claim (negative N_e under optimal management, no asymptote; 06:212-216): no PDF in `reference/papers/`; the chapter says only the abstract was read.
- Cockerham (1967) via Caballero & Toro 2002 p. 290; Lacy (1989); Bell & Dean (1970); Nei (1973) (abstract only) -- UNVERIFIED in the text and left so. Caballero & Toro (2002) is in `reference/papers/` and was not re-read here (the `theta_S` all-pairs definition is the chapter's and the code's).
- Whether Nei's own D_G for two subpopulations carries the (n-1)/n factor (the chapter's `D_G = H_T - H_S = y^2/2` is self-consistent and is what `H_T = H_S + D_G` requires; Lopez-Cortegano's wording "average Nei minimum distance" would give `y^2` per locus without it). Not decisive; no number depends on it.
- `alleles_retained_fast()` against the literal definition (06-R9).
- Typst/HTML rendering of this chapter: no render run.

## Cost

Chapter knit 23 s at the teaching scale (the 20-draw `tbl-catalogue-seeds-z` loop and the 2000 + 1000 null dominate). New chunks proposed in 06-R1/R2 are of the order of 1-5 s. The two routes to theta are O(n^2) and O(n m); measured ratio frequency/matrix 15.8 at n = 60, m = 2000 (one run).
