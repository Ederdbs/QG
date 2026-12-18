# 08-pipeline-stages, round 2, iteration 1: response (writer)

Edited: `book/08-pipeline-stages.qmd` only (plus `Rscript book/scripts/make_downloads.R`, which regenerated `book/downloads/*.R`). `R/`, `docs/`, `CLAUDE.md`, `book/Rplots.pdf` untouched; no render, no `run_mabc.R`, no commit.
Verification: scratch knit of a copy against the installed package, `knitr::knit` with `root.dir = book/`, 5.4 s, no error, every `stopifnot()` passes (old and new). Scratch: `.../scratchpad/it1fix/ch.md`, `.../scratchpad/arch.R`.

## ID -> status

| ID | Status | Evidence / where |
|---|---|---|
| 08-D1 | fixed | `08:~452-460`: maps of @sec-sizing and @sec-backcross (03:202-204); @sec-simulating-crosses and `simulate_pools()` have none; `dh_draw()` is free recombination; "exact for this chapter's data, the linkage case is not run here"; recombination model of the cached Trap 4 study "not recorded". |
| 08-D2 | fixed, one number unverified by me | Parenthetical (08:~351-360) now: the Weir and Cockerham/PLINK index 0.178 to 0.223 "is not this chapter's F_ST = GD_BS/GD_T and is not read on that scale" (00:411-416); Hamming within group 16.1 % NSS, 1.4 % SS "concentrated in NSS"; "merged others" removed. The 16.1 / 1.4 % come from refcheck B4 (it1-refs.md, full text of Kadoumi); I did not re-open the paper. 00 gives the H_e figures, not these. |
| 08-D3 | fixed | New chunk `cost-cached` reads `cost_per_eval.csv` with the same filter as 07's `mvl()`; text: not ordered at n = 50 (7.2 vs 6.9 us at N = 625, 6.9 vs 10.0 at N = 2,500, opposite signs, one run per cell, timer about 1 us), cheaper at n = 200 (7 vs 78, 16 vs 88, 46 vs 85 us at N = 625, 2,500, 10,000); `stopifnot` on the three n = 200 orderings; saving per evaluation = incremental swap, as in 07:319-327. |
| 08-D4 | fixed | `sum_loss` in `ledger-stats` (asserted UC only > UC + div): 12.21 vs 9.89 %; final GD higher in 7 of 8 pools (inline from `endp`); e2e 13.1 vs 10.7 % (inline); "rather than removing it" deleted; the text says re-based losses do not add, the sum is not an end-to-end loss, `tbl-endpoints` intervals are wide, and whether S2 diversity is reclaimed or not lost "is not something the file records". Checklist 6 left: "moved loss between stages" is the observation of the sign (S2 lower in 8 of 8, S3/S4 higher in 8 and 8) and the verdict says it stands. |
| 08-D5 | fixed | Trap 3 sentence now "Do not push F_ST up as a target ... arguments against a high value only (@sec-heterosis-flat; @sec-era-step6); no lower edge, no width and no procedure for a band is established in this book, and this chapter does not supply one". Checklist 2 likewise (maximise: no; report GD_BS and GD_T beside it; one-sided). |
| 08-M1 | fixed | S1 intro: @sec-subdivided derives the drift opposition, @sec-hp-cycle states that it does not cover selection. |
| 08-M2 | fixed | Trap 3 heading "a rising F_ST is paid for in GD_WS, and the frequency-side statistics repeat it"; ledger heading "Where the diversity went in one cached simulation study" (`{#sec-stages-ledger}` kept; no other chapter cites the old title). |
| 08-M3 | fixed | New `tbl-stages-key` (symbol -> code name, incl. `theta_B` clash) after the partition. |
| 08-M4 | fixed | `trap4-scale` chunk + new `tbl-trap4-arch` (live, seeds 1-5 per setting, 30+30 lines, m = 3000, all 435 A x A crosses, n_qtl 100/300/3000): mean R^2 0.014 / 0.033 / 0.340 (range 0.004-0.38), asserted increasing; text: percentages depend on architecture and on range restriction (within-stratum MRD sd 0.0054-0.0059, range width 0.034-0.038), "distance is not a proxy" survives qualitatively (all R^2 < 0.5), percentages do not; recommendation rests on the algebra. Limits stated: one simulator, 5 worlds, one marker number, crosses share parents. I did not reproduce the verdict's 71+71 / m = 4000 numbers (0.024/0.055/0.315); the chapter's own chunk is at book scale. |
| 08-M5 | fixed | `trap4-scale`: `n_seg/MRD^2` = 4000 in all 600 rows (asserted), `frac_opp` x 4000 integer (asserted); scale paragraph (08:50-60) and fig caption updated; `cor_MRD_nseg` called the Trap 1 identity (count against its square root), not a finding. |
| 08-M6 | fixed | Ledger provenance: subtitle of the figure gives 120 lines, 6,000 markers, F_BN = 0.15; "20 crosses of 40" inferred from `n_out = 800`, not recorded; "quoted from it" removed. |
| 08-M7 | fixed (wording) | "expected" added in the S2 opening, (c) and the callout. No new realised-pool check (verdict: wording defect only). |
| 08-M8 | fixed | loop variable `sd` -> `sd_seed` in `tbl-trap3-sweep` and `tbl-trap5-worlds`; seeds unchanged (values identical to the frozen ones: 10 of 20, 0.0412 etc. reproduced). |
| 08-M9 | fixed | (ii) "20 of 20 is its stopping rule; distance to the best constrained set not assessed"; (iii) new `tbl-trap5-ceiling` (ceiling seeds 1-50, same 20 worlds): s.d. of the ceiling in world 12 1.3e-4 against permitted loss 1.6e-3 (8 %); violators 10 to 12 over seeds, 10 with seed 1, 10 worlds violate for all 50 seeds, 2 change status; `stopifnot` that seed 1 reproduces `t5$top_violates`. Result and interpretation in separate sentences. Count "10 of 20" in the Trap 5 text is now stated as dependent on the ceiling draw. |
| 08-M10 | fixed | "@sec-response compares it with a finite-N Monte Carlo; this chapter does not assert it against that formula." |
| 08-M11 | Owed (R/ code-fix pass), not edited | `R/05_pipeline_metrics.R`: roxygen `theta_decompose` :52-57 (withdrawn "two incompatible F_ST definitions in common use"); :153-155 `s1_monitor` "band" (D5); :205, :238-245 `D`/`(i, j)` for n_DH/(a, b); :269-278 `h` as "square root of heritability" vs the chapter's accuracy r (now stated in 08, M19); :449 `u` for k; :453-454 "measured slower" (D3); `theta_B` clash (`theta_decompose` vs `theta_pools`; now in `tbl-stages-key`); also `hybrid_theta_from_usage` roxygen :~447 states the same. |
| 08-M12 | fixed | S4 sentence now lists @sec-genomic-prediction. |
| 08-M13 | fixed in 08 | `{#sec-stages-trap1}`, `{#sec-stages-trap3}`, `{#sec-stages-trap4}` added. 05b/05/11 still cite "@sec-stages Trap N" by words; repointing is theirs (see below). |
| 08-M14 | Owed (05b first) | not edited: 08 cites the "Reading the S1 panel" of 05b by title; the heading has no id and the verdict gives 05b priority. |
| 08-M15 | fixed | `run_cycles()` writes 17 columns (`R/14_cycles.R:136-153`); text lists the relevant ones and the three panel quantities it lacks (`mean_abs_delta_p`, `mean_sq_delta_p`, `frac_opposite_fixed`); "does not show this panel as a time series" kept. |
| 08-M16 | fixed | body text after `fig-theta-by-size` with the exact expectation 1/n + (1 - 1/n) f_off, computed (`n_cross` = 19, asserted < 20, and that every plotted size < 20 is above the ceiling); claim limited to the sizes in the plot (largest 12). |
| 08-M17 | fixed | `stopifnot`: theta of one line = 1 and of a pair = (1 + f_ij)/2 (`s3_theta`), `ne_parents_from_counts(k) == sum(k)^2/sum(k^2)` and `sum(k) == 200`. The sigma_DH check on one cross is stated as such in the existing text. |
| 08-M18 | fixed | Trap 4 opening cites @lehermeier2017 (earlier attempts used the molecular distance of the parents). |
| 08-M19 | fixed | note: in Lehermeier / Schnell and Utz the factor is the square root of the heritability of the unit selected, equal to the accuracy r of @eq-response-breeders only for selection on the phenotypic value of that unit; the chapter's h is the general r. Schnell and Utz (1975) remains absent from the bibliography (declared). |
| 08-M20 | fixed | "8 of 8" now `s3_pair[["pools higher"]]` and `s4_pair[["pools higher"]]` inline. |
| R1 = C1, R2, R3 = C2, R5 = C3 | fixed | = D1, D3, D2, D5. |
| R4 = C4 | fixed | = M1. |
| R6, R7 = C8, R8 = C7, R9, R11, R12 | fixed | = M12, M10, M13, M15, M16, M17. |
| R10 | fixed | = M5. |
| R13 | fixed | = M6 (the typed numbers 4e-15, 1.96/1.59, 0.76, 0.0125 etc. were verified correct by the audit; I did not convert them to inline). |
| R14 | Owed to R | = M11. |
| R15 | not mine | process: tracked ` 2` duplicates (`git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'`) and `docs/` currency; no render run here. `book/downloads/08-pipeline-stages.R` regenerated. |
| C5 | Owed 05b first | = M14. |
| B1, B2, B3, B7, B8 | no action | as in the verdict. |
| B4 | folded into D2 | |
| B5, B6 | fixed | = M19, M18. |
| X1-X14, P1-P8 | as the verdict | X1/P1 -> M2; X2/P3 -> M4; X3/P2 -> D4 and M2; X5 -> M7; X6 -> M3; X10/P8 -> M8; P4 -> M9; P5(ii) -> M20; the rest dismissed by the verdict, nothing done. |

## Stale pointers in earlier chapters (not edited: closed text, freeze cost; orchestrator's call)

08 no longer recommends a band, so these misdescribe it and should be reworded to "do not maximise F_ST; arguments against a high value only":
- `05-genomic-era.qmd:2085-2087` ("Trap 3 says to hold F_ST in a band ... The recommendation is one-sided").
- `05b-heterosis-dominance.qmd:932` ("F_ST should be held in a band"), `:1854` ("the upper side of the band that @sec-stages Trap 3 will recommend"), `:2843-2844` ("Trap 3, later, recommends holding F_ST in a band").
- `11-plant-literature.qmd:409`, `:709-710` ("Hold between-pool divergence in a band ... the width of the band is a programme decision").
Also they can now cite `@sec-stages-trap1/-trap3/-trap4`.

## Not done / limits

- 16.1 % / 1.4 % (Kadoumi) taken from refcheck B4, not re-read in the paper.
- `tbl-trap4-arch` is at the chapter's teaching scale (30 + 30, m = 3000), not at the cached study's (m = 4000); I state that the cached percentages are consistent with, not identified as, a sparse architecture.
- No render; layout of `tbl-stages-key`, `tbl-trap4-arch`, `tbl-trap5-ceiling` unchecked in HTML/Typst (form for quant-editor). `docs/` and `_freeze/` of 08 are stale until the next render; new chunks have labels, explicit seeds and `stopifnot` where an identity or a monotone claim is made.

## Code-fix pass (R/05_pipeline_metrics.R, roxygen only)

| ID | Status | Note |
|---|---|---|
| 08-M11 / R14 (`theta_decompose` :52-57) | fixed | "Two incompatible F_ST definitions both in common use" withdrawn. Now: two statistics from one coancestry matrix can both be written F_ST and differ by up to 2x (ratio 2 - F^btw_ST); `Gst_Nei` = book's F_ST = GD_BS/GD_T (Nei 1973; Caballero & Toro 2002); `Fst_Wright` = F^btw_ST, "Wright" is the code's label, no published-use claim. |
| 08-M11 (`theta_B` clash) | fixed (wording) | `theta_decompose` roxygen states its `theta_B` is the between-pool coancestry (`theta_AB` in the book, `tbl-stages-key`), not the pool-B within coancestry of `theta_pools()`. Code names unchanged (renaming a returned list element would change behaviour). |
| 08-M11 (`s1_monitor` "band") | fixed | "held inside a band" -> F_ST should not be maximised; arguments are one-sided (against a high value), no lower edge, width or procedure established. |
| 08-M11 (`D`, `(i, j)`) | fixed | `dh_pool_theta` roxygen uses `theta_S`, `n_DH` (`D` named as the code variable), `w_a = k_a/(2 n_DH)`; `sigma2_dh` `i,j` documented as the book's `a, b` and not the selection intensity. Argument names unchanged (exported API). `dh_cross_coancestry` `(i, j), (k, l)` kept: the book (b) uses the same. |
| 08-M11 (`u` for k) | fixed (wording) | `hybrid_theta_from_usage` roxygen writes `k` (argument `u`). |
| 08-M11 (`h`) | fixed | `usefulness_criterion` `@param h`: accuracy r; in Schnell & Utz / Lehermeier it is sqrt(heritability of the unit selected), equal to r only for phenotypic selection; 0.6 is illustrative. Schnell & Utz 1975 attribution kept (unchecked, as in 08). |
| 08-D3 echo (`hybrid_theta_from_usage` "measured slower") | fixed | "not ordered at n = 50 (few us of a single cached run vs ~1 us timer), cheaper from n = 200" (07:319-327). |

Checks: `devtools::document()` rewrote 6 Rd files (theta_decompose, s1_monitor, dh_pool_theta, sigma2_dh, usefulness_criterion, hybrid_theta_from_usage); it deleted no `man/* 2.Rd` (12 tracked duplicates already showed ` D` in `git status` before the run, unchanged by it; not `git rm`-ed). `devtools::test(filter = "stage-metrics|metrics|lenses")`: FAIL 0, WARN 0, SKIP 0, PASS 232. File is ASCII. Book chapters and CLAUDE.md untouched.
