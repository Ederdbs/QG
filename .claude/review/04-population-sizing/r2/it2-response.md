# 04-population-sizing -- round 2, iteration 2, response

## Programmer

| ID | Status | What was done / evidence |
|---|---|---|
| 04-M8 (reopened) | fixed | `R/06_f2size.R` `run_scheme()` roxygen (lines 347-352): "the neutral reference -- no selection, no drift beyond the meiotic" replaced by "the reference scheme -- no selection by the breeder; its loss of diversity is the drift of sampling `N` plants, E[D] = 1 - (1 - H)/N without distortion, and it runs with whatever distorters `dist` carries, so 'reference' does not mean distortion-free", in line with SA6 (04:206-210) and eq-sizing-div. Comments/roxygen only, ASCII (0 non-ASCII bytes). `devtools::document()` changed `man/run_scheme.Rd` only (the other modified man/*.Rd are the it1 changes). `devtools::install(quick = TRUE)` done; `devtools::test(filter = "f2size")`: FAIL 0, WARN 0, SKIP 0, PASS 20. No git state-changing command; no book/ file touched. |
# 04-population-sizing -- round 2, iteration 2, writer response

File edited: `book/04-population-sizing.qmd` only. Cached `book/data/f2_results.csv`, `f2_multilocus.csv` unchanged (md5 2ead873d..., cd03bed3...).
Verified: chapter purled/knitted from a copy in `scratchpad/ch04/it3` (cwd not `book/`, installed `hybdiv`), 39 s, no error, every `stopifnot` passes.
`Rscript book/scripts/make_downloads.R` run. No render (part close), no R/ file touched, nothing committed.

| ID | Status | Old -> new |
|---|---|---|
| 04-M16 (opening order) | fixed | Opening used H, D, SSD before SA6/SA7 (and `H = 0.125` at "Where the cross sits"). Now H is defined at its first use ("residual heterozygosity H = 0.125, the fraction of loci at which an F4 plant is heterozygous, SA7") and D, SSD and p in the "Two laws" paragraph (D = mean over markers of 2p(1-p)/0.5, equal to 1 at p = 1/2; SSD = one seed per plant per generation, SA6; expected D falls short of 1 by (1-H)/N). Junction and N90 are not used in the opening (grep of lines 22-62). |
| 04-M16 (caption length) | fixed | Caption of `tbl-sizing-saturation` ~230 words -> ~70 words (what the rows are, that D / min(p,1-p) are properties of the grid ends, that recovery rows are computed in the chapter). Column definitions (grid-N criterion, 2-s.e. bracket, value at largest N, closed-form N95) moved to a paragraph after the table. |
| 04-M19(a) | fixed | "at 20 of the 20 sizes of @tbl-sizing-bulk-vs-ssd" -> "at 20 of the 20 grid sizes (computed on all of them; @tbl-sizing-bulk-vs-ssd prints ten)"; the 20 is now `nrow(bk)`. |
| 04-M19(b) | fixed | `below_others` was `D_bulk0 < min(cached others)` with no dispersion. Now `z_below_other` = (lowest cached other - D_bulk0)/sqrt(se_bulk0^2 + sd^2/n_rep of that cached scheme), `below_others` = z > 2. Result (knit): z = 4.5, 5.3, 2.1, -3.8 at N = 10, 30, 110, 390, so the sentence is restricted to N = 10, 30, 110 and states z; N = 390 reported as not below (control above the comparator). Thinnest margin named from the chunk (N = 110, z = 2.1, comparator syn2, 18 cached replicates against 30 control populations); the comparator being the lowest of four means makes z conservative for the direction of the claim. Normal approximation declared. The verdict's 2.2 is from rounded inputs (0.9699, 0.0011); the chunk's unrounded z is 2.1. Caption of `tbl-sizing-bulk-control` defines the two new columns. |
