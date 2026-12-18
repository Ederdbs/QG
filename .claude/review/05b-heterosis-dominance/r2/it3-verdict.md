# 05b-heterosis-dominance -- verdict, round 2, iteration 3

Text judged: `book/05b-heterosis-dominance.qmd`, md5 `64c0536248d418200c2fff25bd33b1c2`, branch `review-round2`, compared line by line with the iteration-2 text (md5 `07b03edfb9c985ececba09331e430adc`). Bare `NNN` locators are lines of this file. No iteration-3 refcheck or continuity report was supplied.

VERDICT: APPROVED

## PREVIOUS IDS (re-review only)

- 05b-D28 -- CLOSED -- (a) h_k, h-bar, cov(d, h) are now the expression 2 pbar qbar + y^2/2 (1077-1090), rows `max on F1 het` / `min on F1 het`, column `cov_d_F1het`; the parental ratio is worded as a fraction with columns `parent het ...` (2019-2040); h_i keeps its meaning. (b) the expected total is in p*, q*, F_BN (1730-1734); u is the line genotype only. (c) w is the usage weight only; the `sel_greedy()` argument `w` is declared as a different thing in the caption. H_{S,k} agrees with 02b:608, 06:697 and 90:241. No stale name in `book/*.qmd` or the 05b download.
- 05b-D29 -- CLOSED -- placements order on rounded keys, so ties in the table are by locus order as stated (identical to an ordering on integer allele-count groups); the printed range 1.45 to 1.66 equals an independent group-by-group computation (1.4460 to 1.6563); table ratio 1.544; the tie qualification is at the figure caption, 1023-1025, 1147-1156 and 2849-2850.
- 05b-M21 -- CLOSED -- 1870-1877, 2059-2061 and 2095-2097 state which part of step 1 needs weights, that it follows step 3, and that without d it is not priced.
- 05b-M27 -- CLOSED -- 96-98 identify the chapter's pool pair (seed 1, fst 0.15); seed 5 is no longer called the chapter's; the factor-table caption names seed 1 and which row is the chapter's pair.
- 05b-M28 -- CLOSED -- text and caption say the capped index-weight-1 sets are capped index truncation; `setequal` asserted at the four caps.
- 05b-M29 -- CLOSED -- both conditions are stated as sufficient, necessity not claimed (571-574, 2859-2861).
- 05b-M30 -- CLOSED -- the counts over 100 seeds are in their own sentence (66 + 34).

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

None.

## WHAT WAS VERIFIED

Scripts in `<scratchpad>/ch05b/it3/` (`run.R`, `v1.R`, `v2.R`), package loaded from the working tree with `pkgload::load_all`, never run from `book/`.

- Chapter code: `knitr::knit` of a scratch copy, `error = FALSE` -- ran to the end in 10.9 s, so every `stopifnot()` passed; inline values of the changed passages read in the output.
- D29: `v1.R`, integer allele counts, literal sum over 2000 loci -- 23 tie groups (58 raw doubles); aligned totals 430.51 to 441.96, anti-aligned 266.84 to 297.72, ratio 1.446031 to 1.656282, equal to the chapter's `tie_ratio`; table totals 435.99 / 282.37, ratio 1.544019; 5000 random tie permutations (seed 99) give 1.533 to 1.564, inside the range; divergence difference 55.03 fixed, smallest shared difference over all pairs 77.76, so "most of the difference is in the shared term" holds under every tie-breaking; sorts on the expected F1 heterozygosity give the extremes 464.04 and 235.72; largest cov(d, y^2) over tie-breakings of `max on F1 het` 0.0291 against 0.0336 for `aligned`.
- Stratified placement: remaining ties are between loci with equal shared and divergence weights (read from the chunk), so 13 % does not depend on them.
- M29: product pair shares give 2 GD_WI_hyb = GD_T + GD_BS (by hand); `v2.R`, the asserted 5 x 8 subset has 40 hybrids, literal mean heterozygosity 0.3592125 = GD_T + GD_BS.
- M27: `v1.R` -- `pA`, `pB` equal the frequencies of `simulate_lines(book_cfg)` (seed 1, fst 0.15); factor row 0.15 literal 5.398, 1.687, 1.256, 1, as printed.
- M28: `sel_greedy()` and `sel_truncation_cap()` read in `R/03_de_select.R`; the chunk assertion passes.
- M30: `v2.R` -- first grid point above 1 %: 0.3 in 66, 0.45 in 34; zero up to 0.10 in 89 of 100.
- D28: expected-total expression at 1730-1734 is the previous one with w u substituted (by hand); r/(1+r) wording matches SCA share with a = 0 (by hand); scan of math spans for h, u, w, W, r; grep for the old names.
- Parent-draw seeds 10001-11000 and 20001-21000 against the chunk code; mean gain 66.08, s.d. 8.85.
- Download: `book/downloads/05b-heterosis-dominance.R` matches a fresh `knitr::purl` of the chapter from the first prose line to the footer, and runs to the end.
- Tests: `testthat::test_dir(filter = "dominance")` -- 12 tests, 30 expectations, 0 failed, 0 errors.

## NOT VERIFIED

All non-decisive.

- Falconer and Mackay Ch. 7 and 14 locators (B9) -- book not read; the algebra is checked.
- Balding and Nichols (1995) (B10); Comstock and Robinson (1948) (B11), declared in the text -- unread.
- Reif et al. (2007), Lamkey and Edwards (1999), Technow et al. (2014), Kadoumi, Hull, Comstock (1949, title) -- not reread; taken from the iteration-1 refcheck and 00; the attributions did not change.
- HTML and Typst render, figure images -- the chapter is not re-rendered (due at part close).
- Full `devtools::test()` and `check()` -- only the dominance filter run.

## OWED OUTSIDE THIS CHAPTER (not blocking)

- 12-case-study.qmd (iteration 2, line 644-650 then; not rechecked here): the claim about estimating the two covariances of d contradicts 05b @sec-heterosis-lambda and Step 3.
- `tests/testthat/test-dominance.R:171-179` orders on the raw `y2`, so its aligned / anti-aligned placements break ties on floating-point noise; the chapter cites no result from that assertion.
- Carried from iteration 1, not rechecked: 04f (C8, C24), 03 (C17, C3 follower), 05 (C3 follower, C16), 09, 10, 04g (C3 followers), 92 (C18), 90 (C3 follower, C15, C16); 90 row for M25 and 05 / 90 for M26.

## OPEN IDS FOR THE FIX STEP

None.
