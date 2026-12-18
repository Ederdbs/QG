# 04-population-sizing -- round 2, iteration 1, audit (read-only)

Chapter `book/04-population-sizing.qmd` (1191 lines), branch `review-round2`. Nothing in the repository was edited,
rendered or installed; all computation ran in the scratchpad (`.../scratchpad/ch04`), never with `book/` as working
directory. Round-1 reports were not read.

## What was run

- Chapter knitted in scratch against the INSTALLED package (`devtools::install()` not run). Installed `hybdiv`
  equals `R/*.R` (229 objects compared with `all.equal`, 0 differ). Chapter wall time 35 s, one core.
- Producer rerun (criterion 9): `f2_run_experiment(f2_opt)` into scratch, 72 s. `f2_results.csv` and
  `f2_multilocus.csv` are byte-identical (md5) to `book/data`. Producer: `regenerate.R f2size`; no external file read.
- Freeze: md5 of the qmd (`1c7f5191...`) equals the `hash` of `_freeze/04-population-sizing/execute-results/html.json`
  and `typ.json`; the frozen HTML contains the current numbers ("14 of them", `0.5$L$`). `typ 2.json` carries a stale hash.
- Monte Carlo over other seeds (all cheap, 6 cores): het lineage 40 seeds; diversity identity 20 seed sets x 4 N;
  closed form k=5, N=110 neutral and distorted, 40 seed pairs; fig-ancestry 40 seed pairs; bridge 20 seeds x 3 N;
  alt-text assertions 40 seed sets; twin 20 sets; spacing 20 sets x 40 panels; recovery grid (20 sizes x 20
  populations) 20 seed sets.

## Passes (no finding)

- Criterion 4: only `book_data()` files and the installed package are read. Criterion 5: every function used is
  exported and installed. Criterion 2: every random chunk has `set.seed()` immediately before its draw; no AlphaSimR.
- Stochastic assertions that hold across seeds: het F2-F4 within 4 s.e. (max |z| 2.92 over 40 seeds, 0 fail);
  diversity identity (max |z| 2.42 over 20 seed sets, 0 fail); neutral closed form k=5,N=110 (max |z| 2.41 over 40,
  0 fail); distorted arm is 5.6 to 11.8 s.e. below closed form in all 40 (mean P 0.745, sd 0.0115 against mean
  within-arm s.e. 0.0109: s.e. calibrated, so the arm-to-arm worry of round-1 04-M19 is not supported; the "6.1" is a
  one-seed value inside that range); spacing: deficit negative and 1 cM > 2 cM in 20 of 20 sets (m2 -4.4 to -3.9, m1
  -2.6 to -1.6); recovery k=3 first crossing 50 and bracket 30-50 in 20 of 20 seed sets; k=5 first crossing 270 in 18
  of 20 (290 in 2), bracket lo 230 (250 in 2), hi 270 or 290; k=8, 10 never reach 0.95 in 20 of 20; points more than
  2 s.e. below closed form (k>=5) 51 to 60 of 60 (59 on the chapter's seed).
- Exact identities asserted in-chunk with a stated tolerance: `GD == D/2`, `Ns == 1/(2-D)`, bound, `p_mono` oracle
  for the F1 monomorphic count.
- Cross-references: every `@sec-`, `@tbl-`, `@fig-`, `@eq-` target exists; all nine citation keys exist in the bib.

## Findings

### 04-R1 (High) -- `round()` where the definition needs `ceiling()`: every closed-form N95 is one plant short
`04:844`, `04:867`, `04:1044` print `round(n95_closed(k))`. @eq-sizing-n95 gives the smallest N with P >= 0.95, an
integer, so it is a ceiling. Oracle (explicit search of `P(k,N) = 1 - (1 - 0.4375^k)^N`):

| k | formula | round (printed) | smallest N with P >= 0.95 | P at printed N |
|---|---|---|---|---|
| 3 | 34.254 | 34 | 35 | 0.948875 |
| 5 | 185.400 | 185 | 186 | 0.949676 |
| 8 | 2230.42 | 2230 | 2231 | 0.949972 |
| 10 | 11659.14 | 11659 | 11660 | 0.949998 |

All four printed values are below the 0.95 the table header ("mean P >= 0.95", "Closed form N95") says they reach.
Affects the saturation table (column "Closed form N95"), the sentence "at k = 5 the closed form gives 185 plants"
(04:866-867) and the working-numbers rationale "closed form without distortion: 185" (04:1043-1044). The conclusion
(closed form understates, 186 against 270) survives; the numbers do not. No oracle exists in the chapter for
@eq-sizing-n95 (the closed form is checked only as `P_closed_f` at k=5, N=110). Fix: `ceiling()`, and a
`stopifnot` against a literal loop (smallest N with `P_closed_f(k, N) >= 0.95`) for the four k. Downstream: 90-notation
row 446 and 04b (04b:56, 756, 1011-1012) cite the equation, not a number; THREAD 04 entry quotes "closed form 185".

### 04-R2 (Medium) -- 04:930-934 contradicts its own steps table
"14 of them are within two standard errors of zero. The grid cannot resolve the marginal gain of a single step of 20
plants there." Of the 15 steps past N90, the step 250 -> 270 is +0.00195 with s.e. 0.00063: 3.1 s.e., resolved. The
sentence is true of 14 of 15 steps; a blanket "cannot resolve" is not. (With 15 steps one beyond 2 s.e. is
unremarkable, but the prose should say "14 of 15" and not claim a general inability, or drop the claim to "a single
step is mostly within noise"). THREAD 04 entry's "within 2 s.e. of zero step by step" has the same overreach.

### 04-R3 (Medium) -- alt-text assertions on a live stochastic quantity hold on a minority of seed sets
`04:893-895`: `round(P[k=3,N=10],1) == 0.5`, `round(P_end[k=5],1) == 1`, `round(P_end[k=8],1) == 0.3`,
`round(P_end[k=10],2) == 0.06`. Rerun over 40 independent seed sets (20 populations each, same design): pass fractions
0.90, 1.00, 1.00, 0.725; all four together in 25 of 40 (62%). Values: k=3,N=10 mean 0.527 (range 0.479-0.553); k=10,N=390
mean 0.0589 (range 0.0513-0.0683). They pass on `20261108 + N` because that seed gives 0.498 and 0.0573. Deterministic
today, but any edit that shifts the stream (or a change of `multilocus_recovery` draw order) turns a render into a
failure with no scientific cause, and the alt text asserts digits the data do not support to that precision. Do not
change the seed. Assert a band of two s.e. around the value and word the alt text as "about 0.5" and "about 0.06" (already
so worded); the same applies to the `round(min(f2$div), 2)` guard at 04:440 only in that it is cached (that one is safe).

### 04-R4 (Medium) -- "the greedy subset did not exceed the GD of its panel" is a one-seed statement, asserted nowhere
`04:1155-1156`. Rerun over 20 seeds x 3 panels (same chunk): greedy GD exceeds the whole panel's GD in 3 of 60 panels
(all at n_F2 = 30; maximum excess 0.0015, 0.3% of GD). The chapter says "in these three panels" and calls it not a
ceiling, so the claim is honest, but the chunk has no `stopifnot(greedy <= GD)` while the sentence is a result; if the
seed moved, the sentence would be silently false. Either assert it on the chapter's seeds or report it with the
20-seed rate. Same passage, `04:1158-1159`: "The book's own results show that ... a selection can have alpha < 0
(@sec-baseline)" -- round-1 04-M18 (06 defines alpha < 0 but does not display one) is still open; reword to "defines".

### 04-R5 (Medium) -- results asserted in headings or prose but not in a `stopifnot`
- `04:603` computes `bulk_lowest_all <- all(bk$margin > 0)` and never uses it. The heading at 04:583 and the sentence
  at 04:613-614 ("lowest mean D of the five schemes at 20 of the 20") are results; add `stopifnot(bulk_lowest_all)`.
  (True on the cache: 20 of 20, margin 6.7 to 20.9 s.e.)
- Heading `04:430` "Diversity stays below the distortion-free curve at every N tested" and the fig-alt "curve lying
  above them": no assertion. True on the cache for all five schemes (minimum gap 0.0087 ssd, 0.0094 ssd_attr, 0.012
  syn1, 0.017 syn2, 0.042 bulk); add `stopifnot(all(f2$div < 1 - 0.875 / f2$N))`. Note the dashed curve is the SSD
  expectation, not that of Syn or bulk; the heading is about the curve, fine.
- `04:871-872`, `04:1032-1033` "no grid N reaches the target" for k >= 8: not asserted
  (`all(is.na(mlr_first[kk >= 8]))`); true in 20 of 20 seed sets.
- `04:535-550` "the per-point ratio ranges widely" is a result with no number: range -4.6 to 17.7 over the 20
  grid points (computed here, not in the chapter).

### 04-R6 (Medium) -- 00-C2, still open: citation of the selfing convention
`04:1060-1061` "the convention of @sec-hp-inbreeding: $F^{(t)}$ after $t$ selfings". The $F^{(t)}$ series and the
"superscript counts generations of the mating system" convention are in `00:86-102` (@sec-hp-cycle); @sec-hp-inbreeding
(00:643-707) defines $F_i$ and the quantities sharing its letter, not the selfing series. Retarget to @sec-hp-cycle
(THREAD owed `-> 04`, 00-C2). Value in the table row is right: F = 0.75, (1+F)/2 = 0.875.

### 04-R7 (Medium) -- tracked `" N"` duplicates in the repository, 14 of them for this chapter
`git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` is not empty (288 repo-wide), against the CLAUDE.md invariant.
Chapter 04: `.claude/review/04-population-sizing/{editor,editor-response,it1-audit,it1-continuity,it1-refs,it1-response,
it1-verdict,it2-verdict,it3-verdict} 2.md`; `book/_freeze/04-population-sizing/execute-results/typ 2.json` (stale
hash `db56562b...`, differs from the live `typ.json`), `figure-html/fig-sizing-multilocus-1 2.png`,
`figure-typst/fig-sizing-diversity-1 2.svg`, `figure-typst/fig-sizing-multilocus-1 2.svg`;
`docs/04-population-sizing 2.html`, `docs/04-population-sizing_files/figure-html/fig-sizing-multilocus-1 2.png`.
Needs `git rm` (a sweep never touches tracked files). Also: `docs/04-population-sizing_files/figure-typst/
unnamed-chunk-{9,11,13}-1.svg` (dated Oct 5, untracked, referenced by no rendered file; the chunks are labelled now) are
orphans and may be deleted. Chunk relabelling: none is proposed here (R1-R5 add `stopifnot`s inside existing chunks,
no chunk added or removed), so no `unnamed-chunk-*` is orphaned by these fixes. Editing the qmd changes its hash and
re-executes the chapter (~35 s per format), then `make_downloads.R` and a full render. Uncommitted:
`book/downloads/04-population-sizing.R` (+1 line, the knitr requirement note) and its `docs/downloads` copy.

### 04-R8 (Low) -- comparisons without dispersion on one arm
- `@tbl-sizing-verify-junctions` (04:328-340): pooled deficits with no s.e. Recomputed from the grid (between-N scatter,
  replicate weighted): ssd -3.78 (s.e. 0.27), ssd_attr -3.35 (0.19), bulk -5.61 (0.24), syn1 -5.14 (0.15), syn2 -6.36
  (0.21). The ordering SSD > Syn1 > Syn2 is resolved (4.4 and 4.6 s.e.), and bulk below SSD by 5.1 s.e., so the prose
  holds; the table should carry the s.e.
- `@tbl-sizing-twin` (04:501-519): the neutral arm has `se_neutral`, the grid arm has none (s.e. 0.00071 at N=110,
  0.00055 at N=390, against gaps 0.0101 and 0.0091). Conclusion unaffected. Over 20 other seed sets the neutral gap is
  -7% to +9% of the grid gap at N=110 (z of the neutral gap -2.9 to 2.2) and -1.4% to +1.4% at N=390: "5%" and
  "within 1.1 s.e." are single-seed values; the claim "small against the gap" holds in all 20.
- `ssd_attr` (04:539-550): the summed difference 0.077 has no s.e. (0.0074 from the grid dispersions); residual after
  the smaller-panel prediction is -0.27 s.e. Add the s.e. next to the 103%.
- `04:397-404`: the 2 cM neutral panels (-4.24, s.e. 0.19) are compared with the grid SSD row (-3.78) using the
  between-panel s.d. 0.84 as yardstick. The right yardstick is the s.e. of the difference (about 0.33, from the grid
  scatter 0.27 and 0.19): the difference 0.46 is 1.4 s.e. The conclusion ("no effect the replication can resolve")
  stands; the stated yardstick does not.

### 04-R9 (Low) -- identities of the prose not asserted
- SA3 `04:78-83`: $(2 + g/2)L$, "4L at g = 4, 4.5L at g = 5, L for an F2 haplotype, 2L for selfing to fixation". The
  recursion gives it (L + gL/2 + L), but no chunk checks it; `expected_junctions()` has no `g` argument. A three-line
  `stopifnot` on the recursion `A <- L; for (i in seq_len(g)) A <- A + L/2; A <- A + L*(1/2 + 1/4 + ...)` closes it.
- `04:313-318` "Each Syn cycle adds 0.5 L ... factor of two": inline value is computed (0.5), the factor of two is
  typed; assert `diff(ej[, "junctions"]) == Lm/2`.
- `@tbl-sizing-f4-identities` rows Var(dosage) = (1-H)/4, SE(p_hat) = 0.5 sqrt((1-H)/N) and P(P2 homozygote) =
  (1-H)/2 are not asserted against any simulation of the chapter (only the D row and, indirectly, P2 homozygote through
  `P_closed_f` at k=5). The cached `se_p` x sqrt(N) is 0.43-0.48 against 0.4677 (distortion active), consistent but
  not a check; a neutral 10 cM panel would give one.
- `04:552-566` fig-ancestry: "the departures from 0.5 that remain sit at the three distorters" and the fig-alt are
  one-population statements. Over 40 seed pairs (N=300, 4 cM): the smallest departure at a distorter (0.10-0.18) exceeds
  the largest departure on the seven distorter-free chromosomes (0.055-0.105) in 39 of 40; on 3 of 40 a free
  chromosome exceeds 0.10. The caption's "so no error band" already declares it; add the count or soften "sit".
- `04:676-677` "absolute lengths are too long by about the size of that deficit": the bias in block length is 2.9% for a
  3.8% junction deficit (block = L/(J + chromosomes)); "somewhat less than" is accurate. The block-length slopes are
  ordinary least squares on per-N means with n_rep 10 to 40 (heteroscedastic); syn2 is z = 1.99 and is printed "2".

### 04-R10 (Low) -- bracket construction: caption and code differ, no numerical effect
`04:784-797` `n90_bracket` restricts `below` to N < the crossing and `above` to N >= it; the caption of
@tbl-sizing-saturation (04:783) says "last grid N below -2 s.e. and first above +2 s.e." with no restriction, and the
recovery brackets (04:765-771) are unrestricted. Rerun without the restriction: same brackets (D 70-110, min(p,1-p)
30-350). The threshold variance `0.01 se[1]^2 + 0.81 se[n]^2` ignores that the end means are the points themselves
(covariance); with the exact variance at the end points the brackets are unchanged. State the restriction in the caption.
`mlr` is non-monotone at k=3 (1 downward step) and k=8 and 10 (1 and 4); the first-crossing and brackets are unaffected.

### 04-R11 (Low) -- typed values duplicating chunk constants
`04:521` "At N = 110 and 390" and `04:631`, `04:633` "N = 30" are typed while the chunks use `c(110, 390)` and
`ssd$N == 30`; `04:475` "from N = 110". They agree today (the chunk-level `stopifnot`s at 04:505, 04:562 guard other
constants only). Use inline values from the same vector.

### 04-R12 (Low) -- package documentation contradicts the chapter (outside the chapter, same topic)
- `R/06_f2size.R:19-20` "Mean block lengths and allele frequencies are unaffected" (by interference) against SA4
  (04:107-119: holds for the expected crossover number, not for the observed count or the drag).
- `R/06_f2size.R:1-8` "wide biparental cross between two divergent heterotic groups" against the chapter's opening
  (04:23-40: the simulator carries ancestry only).
- `R/06_f2size.R` roxygen of `min_minor_freq()` "it saturates earlier than diversity retained" against 04:878-886 (the
  grid does not locate N90 for min(p,1-p); bracket 30-350). `block_lengths()` "depends only on the number of meioses,
  not on N" against "changes little with N in this grid".
- SA5 `04:121-122` "exact rather than approximate" while `meiosis_sel()`/`cross_indices()` fall back to an unselected
  meiosis after `max_try = 60` rejections (R/06_f2size.R:202, 250). The frequency of the fallback was not measured; say
  "exact up to the 60-try fallback" or measure it.

## Owed items naming 04 (THREAD)
- `-> 04` 04:1060-1062 retarget (00-C2): OPEN, 04-R6.
- 04 entry owes are outbound (`index`, `04d`, `04e`, `11c`, `90`, quant-Rwrite, render batch). Not checked here:
  they belong to those chapters. Still-open items that touch this chapter's text: 04-M18 (04-R4), 04-M19
  (resolved by the 40-seed rerun, see Passes), `f1_sizing()` roxygen (checked: 0.928 against 0.977 at n=9, correct).
- THREAD 04 entry locators (04:399-927 etc.) predate the current file (sections now start at 04:406, 04:936,
  04:1074); refresh when the entry is next edited.

## Cost and scale
Chapter execution 35 s (O(sum over live arms of N*m*generations); the live arms are 400 + 80 + 40 + 400 + 40 + 6
populations at 2-10 cM). Cached producer `f2size` 72 s on one core (100 grid rows, 20 sizes x 5 schemes x 10-40
replicates). No part of the audit needed `Rprof`; no compiled code is involved.

## Summary table
| ID | sev | locator | state |
|---|---|---|---|
| 04-R1 | High | 04:844, 867, 1044 | open |
| 04-R2 | Medium | 04:930-934 | open |
| 04-R3 | Medium | 04:893-895 | open |
| 04-R4 | Medium | 04:1155-1159 | open |
| 04-R5 | Medium | 04:430, 583, 603, 613, 871, 550 | open |
| 04-R6 | Medium | 04:1060-1061 | open (00-C2) |
| 04-R7 | Medium | tracked duplicates, orphan svgs | open |
| 04-R8 | Low | 04:328, 501, 539, 397 | open |
| 04-R9 | Low | 04:78, 313, 185, 552, 676 | open |
| 04-R10 | Low | 04:783-797 | open |
| 04-R11 | Low | 04:475, 521, 631 | open |
| 04-R12 | Low | R/06_f2size.R | open |
