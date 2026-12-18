# 04b-backcross-introgression: writer response to editor.md (round 2)

File touched: book/04b-backcross-introgression.qmd (+ regenerated book/downloads/04b-backcross-introgression.R). No label added, renamed or removed. book/data/mabc_*.csv and book/figs/mabc_*.png untouched; run_mabc.R not run. No git command changing state.

| ID | Status | Change (old -> new) |
|----|--------|---------------------|
| 04b-E1 | fixed | Chunk `fig-bc-sizing` moved before chunk `fig-bc-f2` (after tbl-bc-fixation). Cited order (sizing 04b:~1003, f2 ~1010) now equals figure order. Chunk text unchanged. |
| 04b-E2 | fixed | Flow diagram note: "(see the limits)" -> "(see Assumptions)" (one string in the chunk; fig-bc-flow redrawn without error in the scratch knit, note is shorter than its first line). |
| 04b-E3 | fixed | cap_pol: "uniform schedule, s = %.2f." -> adds "(the image labels the x axis 'balanced schedule': balanced = uniform)". cap_siz: appends "In the image the red group is labelled 'BCnF2 selfing' (here n = 3, BC3F2) and the groups '1 gene(s)' to '4 gene(s)' (k = 1 to 4)." PNGs not regenerated. |
| 04b-E4 | fixed | Callout "Two rules the tables follow" (warning) split in two: "Select on the interval, not the point estimate" (callout-warning) and "Never type a number into the prose" (callout-important). Body text unchanged. Title not quoted elsewhere (grep over book/*.qmd). |
| 04b-E5 | fixed | "the candidate set of the later chapters" -> "the candidate set of the selection chapters (@sec-ocs, @sec-combinatorial)"; "the set the rest of the book selects from" -> "the set that @sec-ocs and @sec-combinatorial select from". Targets exist (09-optimal-contributions, 10-combinatorial-selection). |
| 04b-E6 | no action | No caption contains a reference (as stated by the editor). |
| 04b-E7 | not mine | Chapter 90. |
| 04b-E8 | fixed | "136 000" -> "136000", the convention of the chapter (1000, 4000, 1610, 777000). |

Verification: all chunks and inline expressions of the chapter executed with knitr::knit() against the installed hybdiv, in a scratch copy of book/ (scratchpad .../r2w/book), no error, about 104 s. `Rscript book/scripts/make_downloads.R` run from the repo root; only book/downloads/04b-backcross-introgression.R shows as modified among the 04b downloads. Stale until the render batch: book/_freeze/04b-backcross-introgression/ and docs/04b-backcross-introgression.html.
