# 04c-alphasimr-pipeline -- round 2, iteration 1, writer response

Edits are in `book/04c-alphasimr-pipeline.qmd` only (plus regenerated `book/downloads/04c-alphasimr-pipeline.R`). Nothing committed. No number in the prose was copied from a report: every figure is an inline expression on the chunk objects. Line numbers below refer to the file after the edits.

## Disqualifying

| ID | Status | What was done |
|---|---|---|
| 04c-D1 | fixed | The "Step 8 -> @sec-heterosis" paragraph now reports what 05b:2869-2884 says: the alignment $\operatorname{cov}(d,y^2)$ can be built or eroded because cross-performance selection responds to $d$ directly; per-line selection is independent of $d$ only under the stated sufficient condition, which fails for $d_k=\delta_k|a_k|$ (Step 2), so per-line selection can also depend on $d$. "The only process" is gone. States that the chapter's control (random elites) does not separate the two kinds of selection and that the inference stays untested. |
| 04c-D2 | fixed | Step 7 now states the 02b result with its scope: joint multi-trait BLP, means and covariance matrices known; not BLUP with estimated effects/covariances, not non-joint predictors; says nothing for the particular $a_j = 1/\mathrm{sd}$ of the default; "does not by itself exonerate `weights = NULL`". "Not a defect of the default" removed. |
| 04c-D3 | fixed | `GD_T_other` is now described as a sum over non-fixed sites divided by all sites. Inline: per-site mean `GD_T_other/(1 - fixed_diff)` at splits 0, 100, 1000 (ratio of table means), and an exact split of the fall of `GD_T_other` (0 -> 1000) into composition and per-site parts, asserted to add up in the helper chunk (`stopifnot(all.equal(...))`). The direction sentence on the per-site mean and the drift reading are conditional on the render. "Rise of `GD_T` from fixed-difference sites" is kept and supported inline (rise of `GD_T_fixed` against rise of `GD_T`). |
| 04c-D4 | fixed (text route, plus one unused helper removed) | Withdrawn: the `gca_only()` ranking sentence, its inline numbers and its mention in the multiplicity paragraph; the helper itself is deleted. Added: the trait of Step 8 is rescaled per draw (`mean = 0, var = 1` written into the declared call, and the consequence for absolute components and for the paired response differences stated at the declaration); between-draw CV of `GCA_var` at splits 0 and 1000 inline; the scale-free statistics are named (`GCA_dominance_share`, `cor_perse_GCA`); no attribution of the ratio's rise to either part; endpoint-only limit of the `GCA_var_dom` contrast stated; caption (d) of the sweep marks the units. No chunk computing a reported number was changed, so no new draw-level interval is claimed; a draw-level bootstrap interval was not added. |
| 04c-D5 | fixed | Caption `cap_pipeline`: `alpha` is the realised loss $(gd_{ref} - GD)/gd_{ref}$; the budget `alpha_max` is not printed and is carried in the scenario name as a percentage. |
| 04c-D6 | fixed | Mackay et al. (2020) attribution: transgressive segregation by dispersion of favourable alleles; heterosis by the same dispersion with directional dominance. Inbreeding depression no longer attributed to the one mechanism. |

## Non-disqualifying

| ID | Status | What was done |
|---|---|---|
| 04c-M1 | fixed | "dominance trait behind it" -> "carries directional dominance by construction"; states that the role of dominance in the Step 8 response is untested (no arm removes dominance or selects per se) and gives the per se vs GCA correlation inline (sweep, splits 0 and 1000). The assumptions paragraph no longer says "so that testcross selection has something real to select on". |
| 04c-M2 | fixed | After the accuracy table: standard errors of the cell means (inline range) against the gap between corrected and textbook forms; "the 20 draws cannot tell the two forms apart", so "no cell is shown to differ" is not evidence that the factors are needed; count of negative `z` (inline) and shared tester draws. The Jensen paragraph now says the Monte Carlo is a surrogate (independent Gaussian noise; the $\bar s_i$ sum to zero over candidates), no longer "the design actually run". |
| 04c-M3 | fixed (text + inline) | Opening and heading text: "accepts it without modification", a smoke test of the interface; the value-range/symmetry checks are named as living in `tests/testthat/test-alphasimr.R`. The ceiling branch is now inline from `sel[["ref"]]` (value, number of distinct `DE_alpha` values of `alpha`, and which branch this render has, including that the warning is not displayed); in the non-positive branch the table is said to be a smoke test, not a test of the constraint. No chunk change. The heading "..., unchanged" was kept (no inbound reference to it changes). |
| 04c-M4 | fixed | The autogamous contrast is scoped to the released inbred line as the product; segregating generations (F2-F5, `sdG > 0`) and hybrid rice/sorghum named as outside it; "`varD = 0` for the whole life of the programme" -> "among released lines"; "selecting throughout" removed; Mackay's "easy to find" kept and the caution that epistasis can also give inbreeding depression added (the chapter's own caution, not attributed). |
| 04c-M5 | fixed | "that same disequilibrium" and "the gametic-phase disequilibrium @sec-response defines" removed. The residual ratio is described as not decomposed; `varA/genicVarA` is distinguished from the covariance term of @eq-response-ld. |
| 04c-M6 | fixed (one-line chunk addition) | `split_draw` records `mono_pooled` (fraction of sites monomorphic in the pooled sample, no RNG use); the prose reports its maximum over all draws inline, branches on whether it is zero, and says what `runMacs2()` documents about returned sites was not looked up. |
| 04c-M7 | fixed | "the supported reading" -> "the reading the correction allows, within the exploratory status declared above". |
| 04c-M8 | fixed | Sentence in the "What was measured" paragraph stating that `mean_tc_*` carry cycle-3 pools (inline `n_cycles - 1` rounds) and the rest `n_cycles` rounds. |
| 04c-M9 | fixed | The five prose occurrences of `t_crit` replaced by the value (inline) or "the unadjusted point". |
| 04c-M10 | fixed (all seven sub-items) | (a) @sec-hp-inbreeding -> @sec-hp-cycle for the selfing halving; (b) "does not treat" -> names the case, does not measure the gap; (c) Kempthorne: problem statement read, solution not; (d) A5/A7 wording: the linkage half of A5 is relaxed, every site a QTL is the collapse A5 keeps; A7: only the trait carries dominance, metrics do not; (e) ceiling: "Setting the budget" of @sec-ocs and @sec-baseline, `ref_truncation` in @sec-case-study, @sec-combinatorial removed; (f) "whole subject of @sec-limits" -> "the quantity @sec-limits measures across cycles"; (g) asymmetry cited to A3 / @sec-hp-cycle. |
| 04c-M11 | fixed | `[@bulmer1971; see @sec-limits]` added; the maize F2 sentence now says what the simulation shows (F2 mean falls by half the F1 heterosis) and that no field yield loss is cited. |
| 04c-M12 | fixed | `reps`: stated as replicate plots of one environment at its introduction (Step 2), at $r$ in Step 6, in the accuracy-table caption, in the cycle list and in the limits sentence; $\sigma^2_e/(t\,r)$ holds because there is no location effect. Heading "How many testers, how many locations" unchanged. `n_sel` of `rrs_cfg` (lines) vs `n_sel` of `stage2_select()` (hybrids): sentence added before the final section. "three-object contract" -> the stage-1 contract with `fL` named. `cor_with_H` renamed `cor_with_W` (chunk, caption, prose; $W$ as in 90-notation; used only in 04c). |
| 04c-M13 | not edited | Non-binding per the verdict (clarity, economy, repeated `founder_note`); touching it would move the target without a defect to fix. |
| 04c-M14 | programmer | See "Needed from the programmer". |
| 04c-M15 | programmer | See "Needed from the programmer". |

## Other IDs owned by 04c

| ID | Status | What was done |
|---|---|---|
| B1 = R1 = C1 | fixed | = D1. |
| B2 = R2 = C6 | fixed | = M10(a). |
| B3 | fixed | = D6. |
| B4, B5, B6 | no change | Declared unread/unchecked in the text; the verdict dismissed them as non-decisive. |
| B7 | no change | Information for the 02b owner. |
| B8, B9 | fixed | = M11. |
| B10, B11 | not edited | Bibliographic form / optional; not writer-owned. |
| R3 = C2 | fixed | = D2. |
| R4 = C3, R5 = C4, C8, C9, C15, C16 | fixed | = M10. |
| R6 = C5 | fixed | = M5. |
| R7 | no change in 04c | The chapter text is not changed (verdict); roxygen is M14. |
| R8 | fixed | = D3. |
| R9 (i), (ii) | fixed | = D5, M3. |
| R10 | no change | Dismissed. |
| R11 | programmer | = M15. |
| R12 | fixed | = M9. |
| R13 | fixed | = M8. |
| C7, C10, C14, C18 | not edited | Owed to 05, 04d/11c/index/CLAUDE.md, 90; C18 no action. |
| C11, C12, C13, C17 | fixed | = M12. |

## Earlier-chapter fix-now item

| Item | Status | Note |
|---|---|---|
| `book/04-population-sizing.qmd` ~1413, wrong `@sec-hp-inbreeding` pointer | already correct in the working tree, no edit | The sentence now reads "in the convention of @sec-hp-cycle ... (the coefficient itself is defined in @sec-hp-inbreeding)", i.e. the convention points at 00:86-95 and the *definition of $F_i$* at 00:643 (which does define it). The only remaining `@sec-hp-inbreeding` in 04 is that one and it is correct. The report's "same wrong pointer" describes the HEAD version (`git show HEAD:book/04-population-sizing.qmd`, line 1061). 11b:642 is later and not edited. |

## Needed from the programmer

- **M14**: roxygen of `alphasimr_founder_pools()` (`R/13_alphasimr_bridge.R:47-64`): narrow "two calls with the same `cfg` return different founder haplotypes (measured on AlphaSimR 2.1.0)" and "`runMacs()` behaves the same way, measured in `04c-alphasimr-pipeline`" to what was measured (first MaCS call of a process differs from later same-seed calls; later calls repeat inside the process in most processes; across processes founders differ; R's stream is consumed by a fixed amount, which the chapter asserts per render). Then `devtools::document()`, `devtools::test()`, `devtools::install()` before the final render.
- **M15**: after the final render, remove the five tracked `" 2"` duplicates listed in the verdict, and re-run `Rscript book/scripts/make_downloads.R` after any further `.qmd` edit (I ran it once at the end of this iteration).
- Nothing chunk-side is required: the one chunk addition (`mono_pooled`) and the removal of the unused `gca_only()` helper are in the file; `cor_with_H` was renamed in the chapter only.

## Verification of the edited chapter

Method: the chapter was knitted with `knitr::knit()` from a copy in the scratchpad (`scratchpad/ch04c/it1/k1 ... k7`, each a fresh `Rscript` process, `_common.R` as in `book/`), so every `stopifnot` in the chunks ran, including the new one (the composition + per-site split of the fall of `GD_T_other` adds up to the fall). k1-k4 were knitted on the text before the last wording edits (ceiling sentence, `reps` bullet order, two clauses); k5, k6, k7 on the final text. Founders are not reproducible across processes, and not always different either: k2, k3, k4 gave different sweep and paired-arm results; k5 and k6 (started together) gave identical results except wall-clock seconds; k7 reproduced k1's sweep and paired-arm results exactly but its final `alphasimr_pipeline()` call differed from k1's (ceiling 0.0202 in k1, -0.0001 in k7). So there are five distinct sweep/arm executions (k1 = k7, k2, k3, k4, k5 = k6) and six distinct final-pipeline calls. All knits finished with no warning and no error.

Branches seen across the executions (read against the printed prose each time):

- Ceiling of `stage2_select()`: positive in k1-k6 (0.0202, 0.0057, 0.0229, 0.0245, 0.0240, 0.0240); **non-positive in k7 (-0.0001, one distinct `alpha` among the `DE_alpha` rows)**. Both inline branches rendered correctly and the sentence "in the non-positive branch ... smoke test" is true in both.
- Covariance term of the sweep: within the 5 percent point at every split in k1, k3, k4, k7; beyond it at `split = 100` in k2 and k5/k6. The sentence "in this render that term is ..." followed the data and the following sentences ("a term within that point is not shown to differ ...", "no inference ... depends on which side") remain true in both.
- `GCA_var_dom` end-split contrast: not distinguishable from zero in k1, k2, k3, k7 (t = 1.8, 0.2, 0.8, 1.8), beyond the unadjusted point in k4 and k5/k6 (t = 2.4, 2.2); the added endpoint-only sentence is true in both.
- Response and pooled diversity statistics: beyond both the unadjusted and the Bonferroni point in every execution (smallest response |t| 11.8-16.2 over k1-k5; pooled elite-line gene-diversity t from -3.6 to -6.8); the "not beyond" branch of those inline sentences was not exercised. The per-draw ratio sentence ("a single draw does not settle its sign") held with values 0.5-1.
- D3 per-site mean `GD_T_other/(1 - fixed_diff)`: lower at split 1000 than at split 0 in every execution (about 0.31 -> 0.29); composition share of the fall 78-81 percent; the "not lower" branch was not exercised. `mono_pooled` maximum over the 80 draws: 0 in every execution.
- Typed directions that are not inline-conditional and held in all executions read: "both correlations are below" the Step 6 value (sweep 0.947-0.956 -> 0.889-0.895 against 0.997); `GD_T` rise from split 100 to 1000; `fixed_diff` 0 at split 0; the resolution-limit sentence (inline counts of cells where the s.e. exceeds the corrected-textbook gap; negative `z` count; both deterministic, `quickHaplo()` only).

What I did not do: no draw-level interval was computed for the D4 contrast, because the claim it would qualify was withdrawn; the per-site decomposition of `GD_T_other` is a decomposition of table means and says so. `book/downloads/04c-alphasimr-pipeline.R` was regenerated with `Rscript book/scripts/make_downloads.R` after the last `.qmd` edit; the script touched every other chapter's download too (they were already modified in the tree). Quarto render, `docs/` and `_freeze/` were not touched.

## Programmer

| ID | Status | What was done |
|---|---|---|
| 04c-M14 | fixed | `R/13_alphasimr_bridge.R` roxygen of `alphasimr_founder_pools()` (lines 51-70) narrowed: "two calls with the same `cfg` return different founder haplotypes" and "`runMacs()` behaves the same way, measured in 04c" removed. Now says: measured outside the package (AlphaSimR 2.1.0, fresh processes, `set.seed()` before each call) the first MaCS call of a process differs from later same-seed calls, later same-seed calls repeat each other within a process in most processes, founders differ across processes; no cause or rate established; R's stream consumed by a fixed amount (asserted per render in 04c, `.Random.seed` identical). No other sentence in `R/`, `man/`, `inst/scripts/`, `tests/` states the old claim (grep). `devtools::document()` rewrote only `man/alphasimr_founder_pools.Rd` (other `man/*.Rd` show M in git from earlier edits, not from this run). `devtools::test()`: FAIL 0, WARN 0, SKIP 0, PASS 870. `devtools::install()` done. ASCII-only checked. M15 (duplicates, downloads) stays open until after the final render. |
