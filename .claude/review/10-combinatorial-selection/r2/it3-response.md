# Chapter 10, round 2, iteration 3 -- response (M34, M35)

Only book/10-combinatorial-selection.qmd edited. Whole chapter knitted in scratch (knitr::knit, root.dir = book/, ~8 min): "KNIT DONE", no error, no warning, every stopifnot passed. No render, no make_downloads.R. The last two prose-only edits to the paragraph after "cost of the cap" (wording of the 10b cross-reference) were made after the knit started; no chunk changed after it.

| ID | status | where (working-tree lines) | what |
|---|---|---|---|
| 10-M34 (c(0,10,10) count) | fixed | 1415 | per-seed count assertion replaced by the invariant behind the reading: mean index at 30,000 evaluations below the 60-value plan, means at the two larger budgets above it, means rising with budget. Counts stay printed inline from `bud_tab`. 1483: the hard-typed "10 of 10" is now `bud_tab[["above fine greedy"]][3]`. |
| 10-M34 (1e-8 equality with search_benchmark.csv) | fixed | 1058-1068, 1081 | CSV agreement now only `csv_dev < 0.05` (order of magnitude, index units); structural facts asserted as `>=` (a seeded DE cannot return less than its best feasible seed; the lines route starts from capped truncation). Equality with the starting plans is computed (`cap_is_start`) and raises a `warning()` instead of halting. Prose quotes the measured deviation inline (`csv_dev`, 2.7e-15 on this machine) instead of "to 1e-8". |
| 10-M34 (de-budget vs `wa`) | fixed | 1395 | `tolerance = 1e-6` (same seeds, same session; consistency, not a seed outcome). |
| 10-M35a (row 6 sign) | fixed | 1784, 1794, 2082 | row 6 computed: "below ... at the two smaller budgets" now asserted (`[1:2] < 0`); at 600,000 the sign (`dir500`), size, seeds above (5 of 10), seed s.d. and the word "a tie within Monte Carlo error" are computed (`tie500`: |difference| < s.d./sqrt(10); otherwise the row reads "a difference larger than one standard error"). Knit output: "below it by 0.0000098 index standard deviations (5 of the 10 seeds above it; seed standard deviation 0.0028, so a tie within Monte Carlo error)". |
| 10-M35b (0.999% wording) | fixed | grid Interpretation, "spent ... of $\alpha$ against the budget of 1%" | now the Result paragraph's wording. |
| 10-M35c (row 5 and summary depend on the cap) | fixed | 1953-1956 (third arm `cap 5` = ceiling(4 n/L) = 5 in `ne-par-floor`), 1999-2004 (asserts: floor of 30 binds at cap 5, plans and index), 2035-2041, 2067, 2152 | computed from the chunk, not typed: cap 5, floor 30: 5 of 20 plans, best 0.673 against 1.112 with no floor; uncapped 1.378 -> 0.499. Row 5 and the summary now say a floor's binding depends on the cap. Cross-checked against 10b's frozen output (@sec-defast-restrictions, tbl-advanced-ne-floor-greedy: 5 plans, best index 0.673); 10b does not print the no-floor value, and the text says so. |

Contested: none.

Not changed: the Interpretation of `capped-seeds` still states "the capped DE rows are the value of a starting plan"; that is now guarded by the `cap_is_start` warning, not by an assertion.

## quant-writer (E12 follow-up)

Only book/10-combinatorial-selection.qmd edited (plus `make_downloads.R` regenerated the downloads). No render, no commit. Whole chapter knitted in scratch (k10e: `knitr::knit`, "KNIT DONE", every stopifnot passed, no warning); `bud_tab` and every number of the prose are identical to the previous knit (k10c) except the wall-clock seconds, which are timing-dependent (0.8258/2.7854/12.3188 -> 0.8232/2.7799/12.3564; prose "0.8 to 12.3" -> "0.8 to 12.4"). Typst: the two tables rendered through `quarto render` of a scratch document with the same chunks (k10f/t.qmd, legible at A4 text width, digits no longer run together) and the knit output pushed through `quarto pandoc -t typst` (two separate `#table` with 8 and 7 columns).

| ID | status | where (working-tree lines) | what |
|---|---|---|---|
| 10-E12 (14 columns) | fixed | 1457-1481 | split exactly along the editor's proposal: `tbl-combinatorial-budget` = NP, itermax, evaluations, mean index, sd, min, max, mean seconds (8 columns); new `tbl-combinatorial-budget-position` = evaluations, above fine greedy, above benchmark greedy, over budget, above fine greedy within budget, max excess (pp), mean alpha (%) (7 columns). All 14 original quantities kept; `bud_tab` unchanged, so every `bud_tab[[...]]` read in the prose is untouched (`over budget` stays a name). Each table has its own caption and `tbl-colwidths`. |
| 10-E12 (max excess printing) | fixed | 1476 | column printed with `sprintf("%.5f", .)`: 0.00000 / 0.00006 / 0.00000 instead of 0e+00 / 6e-05 / 0e+00; values unchanged (the inline prose still uses `format(..., scientific = FALSE)` on the raw value). |
| 10-E12 (@tbl- references) | fixed | 1396, 1519, 1526, 2096, 2127, 2178 | every reference to `tbl-combinatorial-budget` now names both tables where it points at the counts or at the seeds (outcome/position), or stays single where only the index or the wall-clock is meant (the 10b pointer at 10b line 723 is the wall-clock, which is in the first table; 10b not edited). The pointer in `@sec-combinatorial-grid` ("`over budget` column", line 1177) concerns the warm-start table `wtab`, unaffected. |
| 10-E16 | not applied | -- | left as the editor left it: no equation label added (not trivial: would need to be cited somewhere to be useful). |

Contested: none. Residual cosmetics: Typst hyphenates "sec-onds" in the first table header and "ex-cess"/"al-pha" in the second at the chosen widths; legible, not tuned further.
