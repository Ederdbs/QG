# 02b-response -- round 2, iteration 2 -- response

Writer. Files edited (uncommitted): `book/02b-response.qmd` (prose and one caption string pair,
`cap_gap` and `cap_rep`; no computation, assertion or table label changed), `book/index.qmd`
(item 3, the effect-size condition only; the 11c-D16 wording is untouched).
`Rscript book/scripts/make_downloads.R` re-run: only `downloads/02b-response.R` changed.
A copy of the chapter knits and purls against the installed `hybdiv` outside `book/`
(`scratchpad/ch02b/it2fix/run/`), every `stopifnot()` passes, and the regenerated download script
runs top to bottom. Not rendered by quarto.

| ID | Status | Note |
|---|---|---|
| 02b-M10 | fixed | "The two sizes" paragraph removed (0.032, 1.42, 1.43 gone); "Limits of scope" stands alone. Error-rate prose around chunk `response-gap-error-rates` condensed: kept the rule, normality (unchecked), central and non-central t, false alarm 5.5 percent, power 0.8 at $\lvert\mu_{gap}\rvert$ = 0.046 with $s_{gap}$ = 0.088, "a passing assertion does not exclude a gap of that size", pointer to the interval. Dropped "one seed set in 18", the 0.200 (= 1 - power) and the repeated gloss. |
| 02b-M13 | fixed | One orientation: gap = predicted minus realised, positive for overprediction, declared before @tbl-response-gap. Seed-1 split now +0.791 = +0.245 ($(i - i_{real})r\sigma_A$) + 0.546 ($-\bar\nu_{sel}$), residual part 69 percent; relative gap stated as gap / predicted, so +0.041 and +0.092 are those parts divided by the prediction. "Regression part" renamed "residual part" (text and `cap_gap`); `cap_rep` states orientation and division. Identity (2) sentence signs the non-intensity part $-\bar\nu_{sel}$. Table row labels unchanged. |
| 02b-M14 | fixed | "$\mathbf b = \mathbf a$ holds for any fixed $\mathbf a$" and the accuracy sentence are now both restricted to the joint best linear predictor with known means and covariance matrices. |
| 02b-M15 | fixed | "They do not derive what selection buys, its response. The nearest result there is a variance, and for one case only". Neighbouring "@sec-response-genic carries both" replaced: it carries the A x B case and takes the $GD_{BI}$-response dependence only as far as genic variance. |
| 02b-M16 | fixed | "Only if effect sizes are unrelated ..." removed in 02b and index item 3. 02b: gene diversity bears on genic variance only through $h_k$ (identity); proportionality to $GD_{WS}$ holds exactly when $\sum_k\beta_k^2h_k$ is in constant ratio to it; sufficient, not necessary: $\bar h$ over trait loci in constant ratio to $GD_{WS}$ and $\operatorname{Cov}(\beta_k^2,h_k)$ zero or in constant ratio (effects fixed); neither condition tested. Index item 3 states the same sufficient condition in words, "sufficient, though not necessary", "not tested". |
| 02b-M17 | fixed | Drift statement in the callout is now in expectation (half of what $GD_{WS}$ loses; expected fall of $GD_T$ understates the expected within-pool loss) and says a single trajectory need not satisfy it. |

## Owed (not edited; outside the findings)

- `02`: 02:1517-1521 and `05b`: 05b:511-517 still carry "only if effect sizes are unrelated to which
  loci lose diversity" (the M16 form), besides the missing additive/complete-factorial conditions
  already owed.
- `index` item 2: "under drift alone ... the first rises while the second falls" is not qualified
  "in expectation" (same shorthand as M17; item 2 was not in the verdict).
