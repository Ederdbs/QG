# 05b-heterosis-dominance -- response, round 2, iteration 2 (writer step)

Edits uncommitted in the main checkout. Knit and purl of a scratch copy against the installed `hybdiv`: both run to the end, every `stopifnot()` passes (10.7 s). Not rendered. `make_downloads.R` rerun; only the 05b script changed.

| ID | State | What changed / evidence |
|---|---|---|
| 05b-D28 (a) h | fixed | No new symbol. h_k, h-bar, cov(d, h) replaced by the expression 2 pbar qbar + y^2/2; chunk `h_f1` -> `het_f1`, column `cov_d_h` -> `cov_d_F1het`, rows `max on h`/`min on h` -> `max on F1 het`/`min on F1 het`. h of the Step 1 factor removed: the factor is stated as a fraction of the F1 parents' heterozygosity; `h_rel` -> `het_frac`, columns `h=...` -> `parent het ...`. h_i (heterozygous fraction) is the only h besides the UC formula. |
| 05b-D28 (b) u, (c) w | fixed | Expected total written in p*, q*, F_BN; u and w keep only their 90 meanings. Chunk-internal `w`, `u`, `wu` of `chk-het-var-bn` do not surface and are unchanged. |
| 05b-D28 (same class, not listed) | fixed | W = sum d (pAqA + pBqB) (collides with the aggregate genotype W of 90) replaced by sum d H_{S,k}; r/(1+r) written in words; replicate index r removed from the parent-draws caption. |
| 05b-D29 (prose) | fixed in prose; chunk side open, programmer | Text states: ties of the table broken by locus order; range of the ratio over all placements satisfying the rules; extremes are the within-group sorts on 2 pbar (1 - pbar). Tie qualification added at the figure caption, after tbl-het-alignment-cov's first citation, in "Where this connects", and in the cov-table caption. Until `mk()`, `place()` and `tie_ratio` change, the render prints 1.50-1.60 and a table ratio of 1.55: both false against the new text. |
| 05b-M21 | fixed | Inbred check of step 1, steps 2 and 5: genotypes and pool labels. Pricing a failed check needs the weights of step 3 (stated as the exception to the order; not priced with no d); step 1 Call points to step 3. "Nothing below step 4 can be computed without a weight per locus" (contradicted step 5) replaced by the list of what needs one. |
| 05b-M27 | fixed | Chapter pool pair identified once (seed 1, fst 0.15; one-draw sweeps seed 5); factor-table caption and prose name seed 1 and say which row is the chapter's pair; seed 5 no longer called "the chapter's" (two code comments, two sentences). Setup `stopifnot` pins seed and fst. |
| 05b-M28 | fixed | Text and caption say the capped index-weight-1 sets are capped index truncation; `setequal` against `sel_truncation_cap()` asserted at caps 4, 6, 10, 15 (equal as sets; pick order differs at 6, 10, 15). Rows renamed `greedy, index weight 0/1` (no w in the table). |
| 05b-M29 | fixed | Re-pairing: product pair shares w_{A,i} w_{B,j} stated as sufficient, necessity not claimed; assertion added on a 5 x 8 sub-factorial. Additive effects: independence of d from additive effects, genotypes and noise stated as sufficient. Same class, also fixed: "on a selected subset it holds only approximately" (false for a sub-factorial), "agree only if ... usage-weighted" (Step 5), "otherwise it is not" (Step 2), "not the heterozygosity of the chosen hybrids" (opening). |
| 05b-M30 | fixed | Counts over all 100 seeds are in their own sentence, apart from the 89. |

## Programmer

Edits uncommitted. Chunks knitted and purled from a scratch copy against the installed `hybdiv` (every function identical to the working tree); every `stopifnot()` passes, 10.7 s. Not rendered. `make_downloads.R` rerun; only the 05b download changed. No change under `R/`.

| ID | State | What changed / evidence |
|---|---|---|
| 05b-D29 (chunks) | fixed | `mk()` and `place()` order on `round(., 9)`; `tie_ratio` = c(smallest aligned / largest anti-aligned, largest aligned / smallest anti-aligned). Added assertions: table ratio inside `tie_ratio`; stratified excess below half the table excess ("most of ... does not come through it"); `max on F1 het` has strictly smaller cov(d, y^2) than `aligned`. "Most of the difference is in the shared term" was already asserted (shared share 98.6 of 153.6). |
| 05b-D28 (chunk side) | nothing left | grep for `cov_d_h`, `h_f1`, `h_rel`, `h=`, h_k, h-bar, cov(d, h), `max/min on h` returns nothing. |

Independent check (exact integer tie groups from allele counts, literal sum over loci): 23 groups (raw doubles 58); locus-order totals 435.99 / 282.37, ratio 1.5440; swap hill climb from 3 random valid starts per extreme reaches aligned 430.51 and 441.96, anti-aligned 266.84 and 297.72, ratio range 1.4460 to 1.6563, equal to `tie_ratio`; 20000 random tie permutations per rule stay inside it (ratio 1.530 to 1.569, so random search alone does not approach the extremes).

Printed values: table totals 282.373 / 355.669 / 435.990, relative 0.794 / 1 / 1.226; ratio 1.54; aligned minus anti-aligned 153.6 = shared 98.6 + divergence 55.0; excess 54 % against 13 % stratified; 23 distinct y^2; range 1.45 to 1.66.
