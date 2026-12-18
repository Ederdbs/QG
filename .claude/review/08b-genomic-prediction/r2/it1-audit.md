# 08b-genomic-prediction -- round 2, iteration 1: audit (read-only)

Chapter: `book/08b-genomic-prediction.qmd` (1286 lines, md5 89501dd5..., equals the `hash` in
`book/_freeze/08b-genomic-prediction/execute-results/html.json`, so the freeze is current).
Package used: installed `hybdiv` (built 2026-12-04), bWGR 2.2.18, R 4.6.2. The uncommitted diffs in `R/`
are documentation/comment changes plus non-numeric edits (`vanraden_G` roxygen, `stage2_select` messages);
none moves a number this chapter uses.

## What was run

1. Whole chapter knitted from a scratch copy (`knitr::knit`, wd = `book/`, 1.5 min). Every inline number,
   every table and every printed output is identical to the frozen HTML (word-level diff of prose and of
   code outputs: only figure markup and the kable of `head(s1[["hybrids"]])` differ in form). That includes
   all Gibbs fits (BayesA/BayesB/BayesC-pi/`wgr`), so the `set.seed()` before each fit does control the
   bWGR sampler (R's generator, no MaCS here).
2. `regenerate.R genpred` re-run in scratch, writing nothing to `book/data` (the producer code copied,
   all 60 accuracy rows and all 40 pi rows): max |new - cached| = 5.6e-16 for both CSVs; keys equal.
   `g_olig` rebuilt in the chapter (`vr$Z` from `ctx$X*2`) equals the producer's (`vr` from `L`) exactly
   (max abs diff 0, same QTL indices). So the claim "the run reproduces both exactly" (08b:953-955) holds
   on all rows, not a sample.
3. Independent oracle for the reliability `rel` of `gblup()` (not asserted in the chapter, see R2):
   Henderson PEV with a flat prior on mu, `diag(G*) - rowSums((G*_t V^-1) * G*_t) + k (G*_t V^-1 1)^2`:
   max |rel - oracle| = 3.9e-15.
4. Stochastic claims re-run on 20 fresh blocks of 20 replicates (400 `cv_split` seeds 2001-2400, 2.5 min).
5. Cross-checks: `0.10 to 0.15` (08b:1199) against `book/data/mating_scenarios_summary.csv`
   (GBLUP, 2000 plots, <= 100 lines, T0 > 0: 0.099 to 0.146); technow2014 figures against 04e:1048;
   all `@sec-`/`@tbl-`/`@eq-` targets and all 10 bib keys exist; r grid {1, 0.9, 0.7, 0.5} of 07
   (`07:868`) matches 08b:1185.

## Passes (no finding)

- Seeds: every draw that matters has `set.seed()` immediately before it (08b:92, 105, 167, 426-427, 498-506,
  571, 728-731, 769-774, 790-793, 820-823, 933, 1111-1113, 1218); `simulate_data()` seeds itself from
  `cfg$seed`. No AlphaSimR/MaCS in this chapter.
- Identities asserted with a stated tolerance: `var(g) == 1` (1e-12), `dev_G` < 1e-10 (0), `g` in span(Z)
  (1.2e-12 < 1e-8), linear identity (2.2e-13 < 1e-10), rank = L - 2 at three L, kernel vs MME (4.4e-14 <
  1e-8), GBLUP = marker ridge (1.3e-14 < 1e-10), parent-row scoring, `stage1_build` hand-off, 289/272/64,
  n = 15 per cell, 8 contrasts, `d + pi == 1`.
- The cached sweep: unit of replication (split + noise, one `g` per architecture) is declared in the
  `tbl-genpred-paired` caption; paired design is true in the producer (same `e`, same split for the three
  methods).
- Prose conclusions that depend on numbers are mostly computed inline and survive the 400-replicate check:
  CV2 block mean >= 0.9 in 20/20 blocks (0.907-0.927), CV1 in (0.5, 0.7) in 20/20 (0.654-0.700), implied
  accuracy under-states CV2 and CV1 in 20/20 blocks, all four adjacent-pi paired differences positive in
  8/8 splits (paired t 5.2-9.8).
- No chunk added or removed in this round: every figure chunk is labelled (`fig-genpred-*`), no
  `unnamed-chunk-*` figure exists in `docs/08b-genomic-prediction_files/` or `_freeze`.
- Typst/HTML widths of `tbl-genpred-paired` and `tbl-genpred-cv` (owed render item 08b-E4): not checked
  (no render run).

## Findings

### 08b-R1 (M) -- a factual error in the G_0.5 aside: the L - 2 bound does not hold for it
`08b:282-284`: "A G centred on a fixed base, such as G_0.5, need not satisfy eq-g-sum-zero, and the argument of
this paragraph does not apply to it; the factorial bound below still does." The bound below
(`eq-genpred-rank`, 08b:298) is `min(L - 2, m)`, and the "-2" is derived (08b:292-296) from the
centring on the hybrids' own frequencies, which removes the constant vector. For G_0.5 the constant is not
removed. Measured on `book_cfg` (L = 50): rank(G_0.5) = 49 = L - 1; rank(G centred) = 48 = L - 2;
`max|G_0.5 1|` = 4.5e5, nonzero. So "the factorial bound still does" is false as written; the valid statement
is rank <= min(L - 1, m) for a G on a fixed base. Fix: one clause ("the factorial bound holds with L - 1 in
place of L - 2"), ideally with the 49 asserted like `tbl-genpred-rank`.

### 08b-R2 (M) -- the reliability, the chapter's main "no-truth" output, has no oracle
`gblup()$rel` (08b:348) feeds `tbl-genpred-seeds`, `tbl-genpred-cv` and the "implied accuracy" argument
(08b:625-646, 1177-1180). `u` is checked against the kernel form (08b:362-373) and `mu` against GLS, but `rel`
is checked nowhere, although the kernel route gives it in three lines. I verified externally (item 3 above;
3.9e-15), so the number is right; the chapter should carry the check: Pu_ii/sigma_u^2 =
`G*_ii - G*_i,t V^-1 G*_t,i + (G*_i,t V^-1 1)^2 / (1' V^-1 1)`, `rel = 1 - Pu_ii / G*_ii`, `stopifnot(< 1e-8)`,
placed in chunk `genpred-gblup-oracle` (V, Vi1 already there). Note the intercept term: dropping it (treating
mu as known) is the natural wrong version and differs by up to ~8e-3 in `rel` on this split (my first
attempt had the wrong sign on the term and gave 7.8e-3).

### 08b-R3 (M) -- tracked macOS " 2" duplicates for this chapter (CLAUDE.md invariant broken)
`git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` must be empty; for 08b it lists
`book/_freeze/08b-genomic-prediction/execute-results/html 2.json`, `typ 2.json`,
`figure-html/fig-genpred-accuracy-1 2.png`, `figure-typst/fig-genpred-selection-1 2.svg`,
`docs/08b-genomic-prediction_files/figure-html/fig-genpred-accuracy-1 2.png`,
`docs/downloads/08b-genomic-prediction 2.R` (the book-wide list also has the `.claude/review/... 2.md`
files and `book/Rplots 2`). Need `git rm` (a sweep never touches tracked files). The working tree already
shows `typ 2.json` of chapter 03 as deleted, so someone is doing this chapter by chapter; 08b is not yet done.

### 08b-R4 (M) -- the paired t / s.e. treat 15 overlapping splits of one 625-hybrid population as independent
`tbl-genpred-paired`, `tbl-genpred-paired-values`, `tbl-genpred-pi` (08b:961-1012, 1066-1072): each cell's
15 (8) splits are random 60% subsets of the same 625 hybrids with the same `g`; two splits share about 36% of
their training set (0.6^2 x 625 = 225 of 375 expected) and 150 candidates share the same 625-hybrid
test universe. The differences BayesX - GBLUP are therefore positively correlated across splits and the s.e.
and the t statistics (the Bonferroni bookkeeping, 08b:1030-1045) are somewhat optimistic. The caption declares
"one g", not the split overlap. The headline contrast (BayesB, oligogenic, h2 = 0.5, t = 12.9) survives any
plausible inflation; the marginal ones (A oligogenic 0.2: p = 0.0068 against Bonferroni 0.00625;
A oligogenic 0.5: p = 0.014) do not, and the chapter already treats them as exploratory. One sentence in
the caption/section is enough; no re-run owed.

### 08b-R5 (M) -- hard-typed numbers in prose (audit criterion 1)
Every one agrees with the computation today, but none is computed or asserted, so they break silently when
`book_cfg` or the split changes:
- `08b:55-57`: N = 625, L = 50, m = 2000, seed 1 (no `stopifnot(N == 625, ctx$m == 2000, length(unique(ctx$ped$a)) + length(unique(ctx$ped$b)) == 50)`).
- `08b:471`: "each of the 250 candidates has both of its parents ... in the training set": 250 and the
  both-parents-seen property are not asserted (true here, P(a line unseen) = 0.4^25).
- `08b:487-490`: "8 lines", "289", "272", "64", "20 replicates": 289/272/64 are asserted (08b:521), 8 and 20 are not tied to `k`/`1:20`.
- `08b:578`, `08b:802` (caption), `08b:1130`, `08b:1146-1148`: "2000 markers", "375 training hybrids/records", "250", "625".
- `08b:1068`, `08b:1257`: "8 paired splits" for the pi sweep and "5 seeds" (computed at 08b:1062 as
  `length(unique(sens$rep))`, typed in the caption and in the limitations callout).
- `08b:1193`: "CV2 falls between 0.9 and 1 of Finding 5's grid and CV1 between 0.5 and 0.7; CV0 below": a
  comparison of computed means (0.905, 0.665, 0.144) with the grid written as typed words. The margins are
  thin at both edges: CV2 0.905 is 1 s.e. above 0.9; over 400 fresh replicates the 20-replicate block means
  of CV1 reach 0.6999 (limit 0.7). It held in 20/20 blocks, so not a seed accident, but it should be
  `if`-computed (as 08b:1042-1043 does for Bonferroni) or reworded as "about 0.9", "about 0.65".
- `08b:1198-1199`: 0.91/0.85/0.77 and "0.10 to 0.15" are 04e's numbers, typed (04e computes its own inline
  at 04e:1181-1184 from `data/mating_scenarios_summary.csv`; values agree today: 0.099-0.146).
- `08b:1262`: "about 1.11" (computed: 1/mean(diag(G)) = 1.114); the same quantity is inline at 08b:153, 260.

### 08b-R6 (L) -- Owed items naming 08b, still open
- THREAD 97 (introduction-C5, 00-C13): `08b:1146` "candidate pool of 250 hybrids"; 00 and the same chapter
  (`08b:98`, "candidate set") use "candidate set". Here "pool" also collides with the heterotic pools used at
  08b:485 and 08b:656. Change 1146 to "candidate set".
- THREAD 511 (03-C6 follower): `08b:27-28` "the `stage1_build()` contract every later chapter consumes" and
  `08b:1165` "`ctx$index`, which every later chapter selects on" overstate (not every later chapter selects
  on `ctx$index`; the cycles, mating and sparse chapters have their own objects). Not edited.
- Settled/kept-true items re-checked and still true: `vanraden_G()` paraphrase (08b:30-32; the new roxygen
  still limits `G` to prediction, now as a convention), "dominance effects" for `d_k`
  (`grep -i deviation` in 08b returns only "standard deviation"), SCA absent (08b:177-179, 1247-1251),
  no back-citation of `@sec-response`, `@eq-era-rank` cited (08b:289), Finding 5 stated as nominal against
  realised (08b:1184-1190), 953-955 reproducibility claim (now verified in full, see above).
- THREAD 845 (-> 09, not 08b): 08b hand-off is one `trait1` column (08b:1154), as 09:25-27 should say.

### 08b-R7 (L) -- `rank_train == L_t - 1` is not explained against `L - 2`
`08b:562-575`: the training block of G has rank 33 = 2 x 17 - 1 (asserted), against a bound of
`L - 2 = 32` that the chapter has just derived for a complete factorial of 17 + 17 lines. It is not a
contradiction (the sub-block `G[tr, tr]` is cut from the G centred on all 625 hybrids, so it is not
re-centred and the constant vector is not removed; `-1`), but the text says only "that number minus one",
and a reader who has just read eq-genpred-rank will see 33 > 32. One clause fixes it, and it is the same
point as 08b-R1.

### 08b-R8 (L) -- the BayesA figure fit lies outside the eight-chain range the text uses to qualify it
`08b:838-839`: the eight chains give `vb_ratio` 1.4 to 31.7 (median 8.3, table), while the fit in the figure
(seed 13) has 47.5 (0.1408 / 0.00296 from the output). The text prints the 47.5 but the figure and its
caption ("raised at the circled marker", 08b:802) present the most dramatic chain as the example. Say so in
the caption ("above all eight refits") or plot a median chain; the prose "unstable by a factor" is accurate,
the figure is not representative.

### 08b-R9 (L) -- "not distinguishable from exact" for CV1/CV0 gaps is a power statement, not agreement
`08b:638-640`: the gap CV0 is -0.017 with s.e. 0.035 (0.127 implied vs 0.144), CV1 -0.021 with s.e. 0.015.
With the s.e. of the order of the whole mean the replicates cannot distinguish "exact" from "understates by
0.07". Across the 20 fresh blocks the sign of the CV0 gap is negative in only 8/20 and positive in 12/20,
and the block mean CV0 itself goes from -0.033 to 0.192 (CV0 mean > 0 in 19/20; sd > mean in 18/20); the
"4.2 standard errors from zero" and "20% non-positive" (08b:544-547) are single-block values (non-positive
share ranges 10%-60% across blocks). The chapter's qualitative reading (CV0 collapses, one holdout of 64 is
not reliable) holds in every block; the 4.2 and 20% should be read as one draw. Suggest "consistent with
exact at this replication" and one clause that the 4.2 s.e. is one block of 20.

### 08b-R10 (L) -- Daetwyler check: the unit and M_e choice is not tied to the rank result just shown
`08b:583-623`: the "lines" unit uses M_e = 2000 markers; the chapter has just shown (eq-genpred-rank) that
the data span L - 2 dimensions, so 2000 is not the number of independent segments carried by the training
rows either. It is stated that the unit was chosen with the collapse in view and the test is weak
(measured 0.062, 0.119, 0.093 +/- 0.065, 0.046, 0.023 against 0.102, 0.092, 0.080; not monotone in k).
Also h2 = 0.5 is the record-level heritability, while a line unit would carry a line-mean heritability.
Acceptable as hedged; flag only that the section reads more like a confirmation in its first sentence
("the explanation proposed here") than the table supports (all |measured - lines| < 0.6 s.e., but every
|measured - records| >= 3.1 s.e. is driven by one choice of unit).

### 08b-R11 (L) -- seeds shared between tables
Noise seeds 101-130 of the Daetwyler loop (`cv_split(100 + 1:30, k)`, 08b:601) are the same noise streams as
`tbl-genpred-seeds` (101-140, 08b:440), and `set.seed(1001)` at 08b:570 is replicate 1 of `tbl-genpred-cv`
(seed 1 + 1000). No claim relies on independence between these, and the rank-train chunk is deliberately
replicate 1; mention only that the three tables are not independent evidence. At 08b:92 and 105 the noise and
the split are both drawn after `set.seed(9)` (same stream start); harmless.

### 08b-R12 (L) -- code hygiene
- `08b:965`: `pt <- do.call(...)` masks `stats::pt`, which is then called at 08b:1004 (`pt(-abs(tt), df = ...)`).
  Works because R skips non-function bindings in call position; rename (`ptab`).
- `gblup()` (08b:337) closes over the globals `G`, `N`, `lambda`; `rep_seed` (08b:431) closes over the
  global `lambda`. It is chapter-local code with no test in `tests/testthat/` (the oracle is inline, which is
  adequate); the downloadable script carries it, so the globals must stay in that order.
- `tbl-genpred-seeds` (08b:423) is the one table chunk without `#| echo: false`; shows its code.
- `docs/08b-genomic-prediction.html` and the `book/downloads` / `docs/downloads` scripts differ from HEAD
  only in the figure `data-fig-align` attribute position and the added "It also calls 'bWGR', 'knitr'" header
  line; the numbers in the published HTML equal the frozen ones (spot-checked 0.905, 0.665, 0.144, 0.435).

## What I could not verify

- The literature claims the chapter itself flags as unverified (Henderson 1975 joint-density derivation;
  Daetwyler Eq. 1 form; the bWGR paper's Metropolis-Hastings statement; Habier 2007, Gianola 2009 readings).
- Typst rendering (owed 08b-E4: widths of the two 7-8 column tables, legend and two-panel figure) and the
  `typ.json` freeze; no render was run (read-only round).
- `devtools::test()`/`check()`: not run (nothing under `R/` was edited by this audit; `gblup()` is not a
  package function and no test file covers 08b).
- Cross-platform reproducibility of the Gibbs samplers: confirmed on this machine, same R and bWGR as the
  freeze; not on another BLAS/R version.
- That the 400-replicate rerun was done with a chapter-equivalent copy of `gblup()`/`cv_split()` (copied
  verbatim into scratch, not sourced from the chapter), under the installed package.

Scratch scripts and the knit copy: `/private/tmp/claude-501/s/400852665412/scratchpad/` (`k1/`, `chk_full.R`,
`chk_rel.R`, `chk_seeds.R`).
