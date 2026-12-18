# 03-simulating-crosses -- verdict, round 2, iteration 3 (re-review, last content iteration)

Text judged: `book/03-simulating-crosses.qmd`, md5 `50a20cbe36b610b606215a5eb7322d23`, branch `review-round2` (working tree, not re-rendered). `03:N` is line N of that file.
Inputs consumed: it2-verdict, it2-response, the diff of the judged text against the iteration-2 text (md5 `8622bd3d`, scratch copy), the passages of 05b and 90 and the R code that the changed text depends on. No new specialist report was supplied.

VERDICT: APPROVED

## PREVIOUS IDS

- 03-D20 -- CLOSED -- `03:517-535`: the excess is written in the sampled line frequencies $\tilde p_{Ak}$, $\tilde p_{Bk}$, declared and set apart from the Beta draws of @eq-balding-nichols. $\sum_k d_k(\tilde p_{Ak}-\tilde p_{Bk})^2$ equals the literal mean over all crosses for signed random $d$ at the six grid points (largest deviation 1.5e-14). The expectation $E[(\tilde p_{Ak}-\tilde p_{Bk})^2 \mid p^*_k] = 2p^*_kq^*_k[F_{BN}+(1-F_{BN})/n_A]$ is not asserted in a chunk; it is correct: $n_A\tilde p_{Ak}$ is beta-binomial with intra-class correlation $1/(a+b+1) = F_{BN}$, so each pool has variance $p^*q^*[F_{BN}+(1-F_{BN})/n_A]$ and the two are independent with equal mean. Verified by exact pmf and by Monte Carlo on the chapter's generator (below). It rises with $F_{BN}$ for $n_A > 1$ and is flat at $n_A = 1$, as stated. No criterion requires the assertion for an identity derived in this way.
- 03-M28 -- CLOSED -- `03:90-95`: open interval for the model, closed interval as computed; the assertion runs; at seed 1 and $F_{BN}$ = 0.40, 3 draws of pool A and 4 of pool B are exactly 1, none at the other grid points, and the redraw reproduces the lines at all six. Agrees with `03:156-164`.
- 03-M29 -- CLOSED -- `03:802-809`: requirement declared and asserted; agrees with `line_weights()`, `theta_pools()`, `gd_partition()`. Exchange in every second row, in one row, in all rows and in five random subsets: no warning, no error.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- 03-M30 `03:525-527` -- "@sec-heterosis writes $p_{Ak}$, $p_{Bk}$ for the frequencies over a pool's lines" holds for the declaration at `05b-heterosis-dominance.qmd:276-277` and for the identity sections, where the excess formula lives, but not for the whole chapter referred to: @sec-heterosis-flat uses $p_A$, $p_B$ for the Balding-Nichols draws and $\hat p$ for the line frequencies (`05b:756-770`, `05b:821-828`). No result of 03 depends on the unqualified reading (`03:467-476` keeps the two apart). The double use of the symbol belongs to 05b.

One open non-disqualifying observation; below the accumulation threshold.

## WHAT WAS VERIFIED

Scripts and outputs in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch03/it3/` (working-tree package, `pkgload::load_all`; R 4.6.2).

- Whole chapter -- `knit.R` (`knitr::knit` of a scratch copy with a copy of `book/_common.R`): ran to the end in 4.6 s with `error = FALSE`, hence all `stopifnot()` passed, including the new ones of `divergence-conditional`, `divergence-trade` and `stage1-unchecked-inputs`; rendered paragraph read, 0.0213 to 0.1562 as before.
- D20, identity -- `ver.R` part A, $d$ drawn N(0,1) at seed 777: literal excess against $\sum_k d_k \tilde y_k^2$ at the six $F_{BN}$: -1.9715, 2.6407, 0.3348, 1.0676, -11.3810, -3.4550, deviations 2.0e-15, 3.1e-15, 3.4e-15, 2.4e-15, 0, 1.5e-14. Mean $\tilde y^2$ = $2GD_{BS}$: 0.02135, 0.03208, 0.05340, 0.06719, 0.10734, 0.15619.
- D20, expectation -- part B, exact beta-binomial pmf over $p^*$ in {0.05, 0.3, 0.5, 0.77, 0.95}, $F$ in {0.001, 0.02, 0.15, 0.4, 0.9}, $n$ in {1, 2, 25, 71}: 100 cases, largest absolute deviation 5.9e-14, relative 1.4e-13. $p^*$ = 0.3, $n$ = 25: 0.024864 at 0.02, 0.17808 at 0.40. $n$ = 1: 0.42 at $F$ = 0.02, 0.4, 0.9.
- D20, Monte Carlo -- part B2, $p^*$ of seed 1 held, mean over markers, 4000 redraws, seed 20261130: $F$ = 0.02, 0.021400 (s.e. 1.1e-05) against 0.021405; 0.15, 0.066553 (3.5e-05) against 0.066528; 0.40, 0.153458 (7.7e-05) against 0.153305 (z = -0.44, 0.72, 1.99).
- M29 -- part D: reference $GD_{BS}$ 0.0335968, $\theta_{AB}$ 0.6383; every second row 9.8176e-06 (ratio 0.00029), 0.6719; all rows swaps $\theta_A$ and $\theta_B$; one row 0.0333775; random subsets 0.0010 to 0.0259; zero warnings, `n_lines` 50 in every case.
- Download script -- `rundl.R`: the 150 expressions of `book/downloads/03-simulating-crosses.R` run in an empty directory; `purl.R`: it differs from a fresh purl of the current qmd only in `source("_common.R")` being inlined.
- Dependencies of the changed text -- `05b:74-80`, `05b:276-283`, `05b:302-394`, @sec-heterosis-flat, @sec-heterosis-alignment opening; `90-notation.qmd` rows for $\tilde p_A$, $\tilde p_B$ and for $p_{Ak}$, $p_{Bk}$; `R/00_data.R`, `R/01_metrics.R`, `R/10_stage1.R`, `R/11_stage2.R`.
- References -- the 59 `@sec-`, `@tbl-`, `@fig-`, `@eq-` keys of 03 each have a label in `book/*.qmd`.

## NOT VERIFIED

All non-decisive, unchanged from iteration 2.

- Full text and erratum of @balding1995 -- not available; the chapter declares the text unread and attributes no formula.
- @vanraden2008 primary text -- abstract and secondary only (it1-refs).
- `sel_exact()` non-convergence at the teaching scale and `ocs_bound()` validity (callout) -- not re-run; owned by 10b.
- Quarto HTML and Typst render, `docs/`, freeze -- not run; stale until the batch render.
