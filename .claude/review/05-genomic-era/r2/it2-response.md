# 05-genomic-era -- round 2, iteration 2, response (quant-Rwrite)

Edited: `book/05-genomic-era.qmd` only (prose and one table caption; no chunk code changed except two inline-R numbers added in the Step 6 result paragraph). Scratch knit (`knitr::knit` of the `.qmd` as `.Rmd`, installed `hybdiv`, scratchpad `ch05it2b/book`): EXIT 0, no error, every `stopifnot()` passed. No render, no `make_downloads.R` (E6, close-time).

| ID | Status | What changed |
|----|--------|--------------|
| 05-M12 | fixed | Step 6 opening: identity @eq-het-wi-hyb now stated as needing inbred parents and the complete factorial, no assumption on dominance; "a gain in GD_BS is not a gain in the total" is attributed to the neutral trade `GD_T + GD_BS = 1 - theta_AB` (@sec-heterosis-flat, flat dominance), with the reason the identity alone does not give it (GD_BS enters the sum with GD_T held). |
| 05-M13 | fixed | `~440`: "is, mostly, the usage-concentration effect ... checks on twenty draws, not all of which lie within 2 s.d. of the control". Step 6 Result now reports, from live `s6`, the departure of truncation GD_BS from the permutation mean as a share of its excess over the random-subset mean (live: -31% to 17%; the verdict's 2000-permutation run gave +18%, the chapter's 1000 permutations give 17%) and the count outside 2 s.d. (live: 4 of 20, against about one expected if line identity played no part). Interpretation: "mostly the concentration of usage, with a smaller contribution of which lines are concentrated on that these twenty draws do not size". "Not by which lines" removed. |
| 05-M14 | fixed | Warning sign: "not evidence of divergence" replaced by "a loss of within-pool diversity by drift in either pool can produce the same pattern, so on its own it is not evidence of divergence"; the unshown `Ne_lines` over-draws claim replaced by what @tbl-era-step6-seeds tabulates (sign of theta_A - theta_B, either way) and the statement that `Ne_lines` over draws is not tabulated. |
| 05-M15 | fixed | The 120 comparisons stated as inside the one founder draw (data seed 1), "repeats of the line choice and not replicates of the draw". The verdict's k = 2..20 check (4/2000 violations) is not added: it is my reviewer's run, not a chunk of the chapter, and the chapter already claims the pattern only for five lines on this data set. |
| 05-E5 | fixed | G_LA spelled out at first appearance, in the `tbl-era-lenses` caption: "the relationship matrix from linkage analysis of @meuwissen2020 (IBD inferred from markers along the pedigree)", consistent with the body at the "F_IBD via G_LA" paragraph. |
| 05-E1, E2, E3, E6 | not acted | Close-time checks, as instructed. |
| 05-M10(a), O1-O4 | not acted | Owed elsewhere / process. |

Labels kept: eq-era-expect, tbl-era-checklist, all paragraph breaks.
