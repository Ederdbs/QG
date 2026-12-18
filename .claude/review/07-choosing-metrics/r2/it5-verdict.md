# 07-choosing-metrics -- round 2, iteration 5, narrow check (quant-head)

Scope: the two caption changes of it4 (`tbl-choosing-identity`, `fig-choosing-redundancy`) and confirmation that nothing else moved.

## PREVIOUS IDS

- 07-D9 -- CLOSED. The value "about 50" is gone. The caption now states the definition N_e,par = (sum k)^2 / sum k^2 over the line-use counts k, "a ratio of two sums", "bounded by the number of lines L and by 2n". No numerical value of N_e,par remains in the caption. The bound is true: sum k = 2n (n hybrids, two parental slots each) and at most min(L, 2n) of the k are nonzero, so Cauchy-Schwarz gives (sum k)^2 <= (number nonzero) * sum k^2, hence N_e,par <= min(L, 2n), with equality for even use. Checked in R: k = 1 on 40 slots gives 40; 5,000 random selections from 25 + 25 lines (seed 3, L = 50) give a maximum of 32.0 at n = 20 (bound 40) and 45.2 at n = 100 (bound 50); no draw exceeds its bound. The definition agrees with `R/01_metrics.R:91-95` (1/sum p^2, p = cnt/sum cnt) and with chapter line 1094. The sweep has n_sel in {20, 100} and L = 50 (`theta_identity_check.csv`), so the bound is non-vacuous at n = 20 (40 < 50) and equals L at n = 100. The claim that the largest deviation belongs to N_e,par holds: max_Neparents = 2.13e-14, the next is 1.2e-15 (max_theta_pools); all others are <= 4.4e-16.
- 07-M16 -- CLOSED. The caption now reads "among the 17 metric columns of the file (18 columns with `strategy`)". `book/data/metric_redundancy.csv` read in R: 621 rows, 18 columns (`strategy` plus 17 metrics, `mean_index` among them). The caption is accurate.
- 07-D8, 07-M13, 07-M14 -- CLOSED as in it3; not touched.
- 07-M15 -- unchanged, counted (below).
- 07-M12 -- OWED, not counted.

## FRESH CHANGES

Baseline: the it4 knit source `scratchpad/h07v4/ch.qmd` (md5 8c468a628432d739c45a09f5a2d994ec, 1336 lines), the exact text judged in it4. `diff` against the current `book/07-choosing-metrics.qmd` (md5 0486035633272cb9fea02dd8af7bd1df, 1336 lines) returns exactly two hunks, lines 193 and 428, and no others. The purl of both files (`knitr::purl`, documentation = 2) differs in exactly those two `#|` caption lines; no code, equation, number or cross-reference changed. (`book/downloads/07-choosing-metrics.R` was not used as the baseline: the author regenerated it, and its header format differs from the purl.)

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS (counted: 07-M15 = 1; below the threshold of 3)

- **07-M15** `07:45` -- caption of `tbl-choosing-recommendation` lists A-NE among "exceptions" to a universal ("redundant, too expensive for an inner loop, or both") that A-NE partly satisfies; the count of lines used is justified by a bound, not by redundancy. Unchanged since it3.

## WHAT WAS VERIFIED

- Diff it4 qmd vs current qmd: two hunks (193, 428), see above.
- Bound N_e,par <= min(L, 2n): Cauchy-Schwarz argument plus Rscript simulation (seed 3; maxima 32.0 at n = 20, 45.2 at n = 100; even-use case 40 of 40).
- Largest deviation of the identity sweep: `Rscript` over `book/data/theta_identity_check.csv`: max_Neparents 2.13e-14 is the largest of the ten columns; n_sel in {20, 100}; L = 50.
- `metric_redundancy.csv`: 621 rows x 18 columns, names listed, `strategy` first.
- Caption/text consistency: the 17-metric reading agrees with the it4 check of the cached PNG (17 x 17 heat map in panel A).

## NOT VERIFIED

- Rendered HTML/Typst: no render requested; the two edits are plain-text captions with no markup beyond backticks around `strategy`. Form is the editor's.
- The N_e,par values and selection scheme of the cached identity sweep: not in the repository. The caption no longer claims a value, so nothing decisive depends on it.

APPROVED
Open disqualifying IDs: none. Closed: 07-D9, 07-M16 (and 07-D8, 07-M13, 07-M14). Counted non-disqualifying: 07-M15. Owed, not counted: 07-M12.
