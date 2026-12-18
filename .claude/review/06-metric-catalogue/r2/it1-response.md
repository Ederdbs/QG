# 06-metric-catalogue -- round 2, iteration 1, response (writer)

Files edited: `book/06-metric-catalogue.qmd`; one sentence of `book/05-genomic-era.qmd` (line 337, per 06-D1). `R/`, CLAUDE.md, `07`, `book/Rplots.pdf` untouched. `Rscript book/scripts/make_downloads.R` run at the end (it rewrites the downloads of every chapter, as before; the ones for 06 and 05 are the ones that follow from this change). No render, no commit.

Verification: the edited chapter was knitted end to end in a scratch copy (`.../scratchpad/h06b/book/ch.Rmd`, installed `hybdiv`, `_common.R` and `data/` linked): exit 0, about 32 s, every `stopifnot()` passes, including the new ones. The live values equal the ones in the verdict (shares 81 / 49 / 27 %; N_e,lines 4.5 and 11.8; z on GD of the capped truncation -4.16 to -0.35, 12 of 20; ANE 14.0 to 18.8; null z -17.1 / 9.4 / 35.1 with the now explicit `seed = 7`).

## ID -> fixed | contested

| ID | Status | What was done / evidence |
|---|---|---|
| 06-D1 | fixed | Opening (06:12-17): "eight of them ... are read against it (@tbl-catalogue-z in @sec-catalogue-null, which also lists the metrics it does not read against it)". Section renamed "Reading the metrics against the null" (label `@sec-catalogue-null` unchanged; no other chapter quotes the heading). Section opening lists the eight columns and the metrics not read against the null here (off-diagonal mean, A_ret, D_eff, theta_A, theta_B, theta_AB, GD_BS, GD_WI_hyb), says that 05 reads `cov_diag` and `rare_retained` (@tbl-era-signature-z) and GD_BS, F_hom, realised F1 heterozygosity (@tbl-era-hom-two-levels-null) against the same null (checked against 05's chunks), and that absence from the table only means this chapter does not report its z. Caption of @tbl-catalogue-z: "z-score of eight metrics". 05:337 edited: "reads every metric against it" -> "reads eight of the metrics against it" (that sentence only). |
| 06-D2 | fixed | New chunks `gdbs-permutation` (2000 permutations of the truncation usage counts among the lines of each pool, `set.seed(41)`, same method as `step6_draw()` in 05; `GD_BS` from usage weights and `fL`, asserted equal to `gd_partition()`) and `tbl-catalogue-gdbs-shares`. Result on this draw: random mean 0.0358 (s.e. 3.4e-5, 300 draws, seed 5), truncation 0.0524, permutation mean 0.0511 (s.d. 0.00119): share reproduced by usage profile alone 92 % (s.e. 0.2 %, delta method on control mean and random mean; the truncation selection is one selection and carries none), z = 1.1, two-sided permutation p = 0.25. The three equal-usage shares now carry s.e. (81 % +- 0.4, 49 % +- 0.4, 27 % +- 0.3) and are reframed as sensitivity to the number of lines, not as the control ("which of the three rules is the right control was not settled" and "the matched rule" removed). Single baseline everywhere: the 300-draw random mean (the single random set's 0.0374 is stated as one subset). Interpretation aligned with 05: "mostly the concentration of usage, with a smaller contribution of which lines" that the twenty draws of @tbl-era-step6-seeds do not size; the 8 % remainder is not distinguishable from permutation noise on this draw and that does not show it is zero. `stopifnot` guards: share > 0.5, |z| < 2, permutation share above the equal-usage share. Runs made: prototype with permutation seeds 41, 1, 2 (shares 0.919, 0.920, 0.920; z 1.13, 1.11, 1.12; p 0.253, 0.261, 0.258), the chunk keeps seed 41 (05's seed). The audit's 4000-permutation run gave 0.918, z 1.14, p 0.25: same. |
| 06-D3 | fixed | New chunk `alpha-draws` (data seeds 1 to 40, `null_distribution(B = 300, B_full = 10, seed = 7)` per draw): alpha of truncation 2.00 % to 5.83 %, median 3.82 %, at least 5 % on 3 of 40 (none among seeds 1-20), so the 5 % limit is inoperative on 37 and binds on 3. Text now states the draw-1 value as one draw and the range; asserted: draw 1 within 0.002 of the 2000-subset `attainable`, `attainable < 0.05`. All 40 draws reported (no dropped seed; the same 40 as the verdict's check). |
| 06-D4 | fixed | Text and evidence separated. z side: `z < -2` on 12 of 20 draws, all of them losses (asserted equal to the two-sided count), exact 95 % interval 0.36 to 0.81 (`binom.test`); ANE beyond 2 on 20 of 20 (asserted). alpha side (the constraint): capped truncation alpha 0.03 % to 0.94 %, median 0.44 %, below 1 % on 40 of 40 (asserted), null s.d. of GD 0.20 % to 0.30 % of GD_ref, so z = -2 corresponds to alpha of about 0.49 % at the median. Conclusion rewritten: "a constraint on GD alone would not flag it" holds for a budget on alpha of the size the chapter discusses and fails for a threshold at z = -2 on 12 of 20 draws; the stable contrast is GD vs ANE in magnitude, stated as detectability, not as size of loss or gain. Limits (20 draws for z, 40 for alpha, one n, one scale, smaller nulls) in the same paragraph. |
| 06-M1 | fixed | "would only re-measure theta" -> "largely"; chunk of `tbl-catalogue-deff` computes, over 300 random subsets of 60 (seed 3), the Spearman of theta with the uncentred ratio (-0.76) and with `eff_dim()` (-0.44); asserted |rho_unc| > |rho_cen| and < 1. 07:1024 repeats "re-measures theta": Owed to 07, not edited. |
| 06-M2 | fixed | A-NE: contribution stated as the smaller of the self-distance and the distance to the nearest other selected hybrid; gap = N^-1 sum_S min_j eta_ij asserted (`all.equal`); the self-distance is the nearest entry for 60 of 60 in each selection (asserted), so the gap equals N^-1 sum_S eta_ii (asserted), a near-constant 0.0174-0.0178, which is why the ranking survives here; stated that with another f it need not. |
| 06-M3 | fixed | "at fixed f^L and fixed theta_AB (exactly so only at fixed theta_AB, which also moves with the usage weights, as @sec-era-step6 states)". |
| 06-M4 | fixed | New paragraph after the z table: CV of the null over the 1000 full draws, 0.0012 for theta and 0.053 for N_e,par (from `null[["full"]]`, asserted theta < N_e,par and |z_GD| > |z_Ne| on the draw); the +2.01 % of theta is 17.1 null s.d. against 12.2 for the -62 % of N_e,par; z "says how detectable ... neither sizes a loss (alpha) nor says anything about gain". The forward reference at the N_e,par section points to it. Caption of @tbl-catalogue-z gets the same clause. |
| 06-M5 | fixed | `fL` described as molecular coancestry between lines, weighted by the usage the pedigree gives. |
| 06-M6 | fixed | First F1-heterozygosity statement (06 section on N_s) now carries "inbred parent lines (assumption A2, @sec-era-programme) and the complete factorial". |
| 06-M7 | fixed | "fuel" sentence replaced by what @sec-response-genic derives (additive trait, inbred parents, complete factorial: genic variance contains the within-pool part and not the between-pool part; genic variance is not response); the closing clause now says the chapter does not demonstrate that within-pool diversity delivers response. |
| 06-M8 | fixed | Frequency group says `freq_metrics()` also returns `cov_diag` and `rare_retained`, defined in @sec-era-step2 and @sec-era-step3. The 90 rows are Owed to 90. |
| 06-M9 | fixed | "population" / "pool" for the hybrid set -> "candidate set" in 06 (MAF^(pop) gloss, A-NE definition, @sec-baseline heading and text, `tbl-catalogue-gd-baseline` caption and the row name `GD_population` -> `GD_candidates`, "full pool"). Residue in 08b:1146, 10b:303/456/578/1748/1804, 11b:368, 12:171 Owed to those chapters. |
| 06-M10 | fixed | "N_s = 1 at the lower bound and N_s = 1/2 at the upper, not 5". |
| 06-M11 | fixed | "The off-diagonal metric ranks correctly" -> "On these five selections ... ranks the sets as theta does, under the condition stated above; this chapter does not show that it does so when that condition fails". |
| 06-M12 | fixed | `null_distribution(..., seed = 7)` explicit; result unchanged (z -17.1 / 9.4 / 35.1). |
| 06-M13 | fixed | The "rate-based N_e = 1/(2 Delta F)" gloss moved out of the sentence reporting the abstract and marked as the book's gloss; the two "UNVERIFIED" labels (Lacy, Bell & Dean) rewritten as plain statements of what was not checked. |
| 06-M14 | fixed | Opening: "called the same way, f(idx, ctx)", except A_ret; scalar for most, named vectors for `theta_pools()`, `gd_partition()`, `ne_lines_pool()`, `freq_metrics()`. N_e,par: "a natural second metric to compute inside an optimiser alongside theta -- and @sec-choosing-recommendation recommends it there" (07:938-947, "Use two metrics" inside the optimiser). The garbled matrix/frequency sentence replaced: matrix route cheaper at n < m (O(n^2) vs O(nm)), the frequency route took 15.8 times as long on the one unreplicated run (asserted > 1). |
| 06-M15 | fixed (declared second-hand) | Crossref searched (title/author, "Breed conservation priorities", Oldenbroek volume): no record of a Bennewitz & Meuwissen 2006 item found (the nearest hits are Bennewitz, Kantanen, Tapio et al. 2006, GSE, and the 2007 Oldenbroek volume chapters, none by Bennewitz & Meuwissen with that title). Text now says the reference is second-hand (as reported in @lopezcortegano2019 p. 3, title beginning "Breed conservation priorities" in a volume edited by K. Oldenbroek), that no verifiable record was found, and that therefore it has no bibliography entry. No bib entry added. |
| 06-R1, R2, R5, R6, R7 | fixed | = D2, D3, M1, M12, D4. |
| 06-R8 | fixed | The garbled sentence (M14). The `fmt()` of `tbl-catalogue-ns-edge` and the `$`/`sapply` style items are form, not touched. |
| 06-R3, R4 | not counted | Left as the verdict says. |
| 06-R9 | Owed (package) | No `ref_` oracle or test for `alleles_retained()` / `alleles_retained_fast()`; not touched (no `R/` edit). |
| 06-B1, B2, B3, B4, B5, B7 | no change beyond M13 | Verdict: non-blocking; B4 handled in M13. |
| 06-B6 | = M15 | See above. |
| 06-C1 | fixed | = D1. |
| 06-C2 | fixed | = D2 (cites @tbl-era-step6-seeds, says what each control does) and M3. |
| 06-C3, C4, C5, C6, C7, C8, C14 | fixed | = M7, M8, M9, M6, M14, M5, M14. |
| 06-C9, C10, C11 | not counted | Left as the verdict says. |
| 06-C12 | Owed (90) | H_lambda, A_lambda, B_full, theta_N, S_L rows. |
| 06-C13 | no edit owed | Decision in the verdict (keep 03's table). |
| X1..X4, P1..P8 | per verdict | X1/P4 = D4, X2/P8 = M4, X3/P3 = D2, P1 = M2, P2 = M1, X-m1 = M1, X-m5 = M10, X-m7 = M3, X-m9 = M11; X4, P5, P6, P7 and the dismissed minors untouched. |

## Contested

None.

## Items I would flag to the verdict

- 07:991-993 (`sec-choosing-ane`) says "a constraint on GD alone fails to flag capped truncation on some draws and not on others". After D4, 06 says this holds for a z threshold at -2 (12 of 20 draws) and not for a budget on alpha (capped truncation below 1 % on 40 of 40). 07 is not edited here; the sentence now needs the same qualification (Owed to 07, with 07:1024 for M1).
- The 92 % permutation share is one draw. The twenty-draw version is 05's `tbl-era-step6-seeds`; 06 cites it and types none of its counts.
- The s.e. on the shares are Monte Carlo errors of the draws (300 random subsets, 300 equal-usage draws, 2000 permutations). They do not include the founder-draw variance nor the fact that the truncation is a single selection (stated in the caption).

## Owed, not edited

- 05 (done here): 05:337 only.
- 07: 07:1024 ("re-measures theta", M1); 07:991-993 (alpha vs z, above).
- 90: rows for `rare_retained`, `cov_diag`; symbols H_lambda, A_lambda, B_full, theta_N, S_L (C4, C12).
- package: oracle and test for `alleles_retained()` (R9).
- 08b, 10b, 11b, 12: "candidate pool" residue (M9).
- render batch: `book/_freeze/06-metric-catalogue` and `docs/` are stale until the batch render; orphan check of figure files is moot (the chapter has no figure chunk).

## Assumptions, identities, references

- Assumptions declared before use: inbred parents (A2) now at the first F1 heterozygosity statement; frequency base `ctx[["p0"]]`; coding 0/0.5/1; reference for loss = random subsets of the same size (`GD_ref`); baseline of every GD_BS rise = the 300-draw random mean (seed 5).
- Identities asserted in chunks: GD_BS from usage weights and `fL` equals `gd_partition()` (permutation chunk); A-NE gap = N^-1 sum_S min_j eta_ij and = N^-1 sum_S eta_ii on these data; shares > 0.5 etc. as above.
- References used: Caballero & Toro 2002 (GD_BS = f_tilde - f_bar, as in 05); Lopez-Cortegano et al. 2019 p. 3 (Bennewitz & Meuwissen, second-hand); 05's `tbl-era-step6-seeds` for the permutation control.
