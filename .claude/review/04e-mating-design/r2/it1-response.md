# 04e-mating-design -- round 2, iteration 1, response (code side; quant-Rwrite)

Touched: `R/16_mating_design.R`, `R/09_reference.R`, `tests/testthat/test-mating.R`, `man/` (document()), `book/scripts/regenerate.R`, `book/data/mating_core_sweep.csv`. NOT touched: `book/04e-mating-design.qmd`. `devtools::install()` not run.

Checks: `devtools::document()` clean; `devtools::test(filter = "mating")` FAIL 0 / PASS 50 (was 30); `devtools::test()` FAIL 0 / WARN 0 / PASS 890. Package files ASCII (grep for non-ASCII bytes empty). `document()` also removed tracked ` 2.Rd` duplicates in `man/` (CLAUDE.md invariant) and re-wrote Rd for other files already modified in this round; none from my edits.

## ID table

| ID | Status | Evidence |
|---|---|---|
| R1 / D21 | fixed (code); prose proposed-for-writer | `design_circulant(nA, nB, c, span = nB)`: new argument, default unchanged. `span = nB - 1` is the external generator (`02_designs.R:208`). Roxygen at R/16:78-92 previously said "spread over 0..nB-1" while the code used 0..nB: the doc already described the external rule. Offsets at nB = 200, `span = 199`: c = 3: 0,66,133; c = 5: 0,40,80,119,159; c = 10: 0,20,...,100,119,139,159,179 (asserted in test-mating.R, "span = nB - 1 is the external generator"); c = 2 identical to the default (asserted). Root cause: the default grid is exactly even, so gcd(nB, offsets) != 1 whenever c divides nB (c = 5, 10 at nB = 200); the nudge then moves only the last offset by 1 and the graph becomes nB/c near-complete blocks joined by one cross per line. Kept default for all other callers (`04g`, `joint_*`, other tests): zero numbers outside 04e move. `regenerate.R mating` now calls `design_circulant(n, n, c, span = n - 1)` (comment added). Rerun (seed 4242, ~13 min): `mating_core_sweep.csv` -- 58 rows, only the 16 circulant rows c = 3, 5, 10 change (circulant c = 2 and every tester / random / NC II row byte-equal in `acc_mean`, `n_crosses`); table below. Cached external data not relabelled. |
| R2 / M28 | contested as code item | no code change possible: `design_diagnostics()` reports components and rank, which is what the roxygen promises; "necessary, not sufficient" is prose (writer). Note the new evidence: with the external offsets LS c = 10 is 0.709 (se 0.008) vs 0.615 in-repo before, both "connected, degree 10": the two layouts differ only in offsets, which supports the verdict's M28. |
| R3 / M30 | proposed-for-writer | 20 seeds (2001-2020), the chunk's own code (n = 200, 5 k x 2 r cells, 12 replicates): `max|z| < 2` passes in **8 of 20**; per-seed max|z| 1.41 to 3.81; fraction of cells |z| > 2 = 0.075 (t(11) expects 0.071); mean z 0.30 (k = 8 cells 0.8 and 1.0, so a small positive bias exists and is not a seed effect). Bound from theory: Bonferroni over 10 cells at family-wise 1 %, `qt(1 - 0.01 / (2 * nrow(tester_mc)), df = 11)` = 4.437; passes 20 of 20 seeds (largest max|z| 3.81). The mean-z alternative (`abs(mean(z)) < 3/sqrt(10)`) passes only 19 of 20: not recommended. Replacement chunk text below. |
| R4 / M31 | not a code item | `cross_cost()` already returns `cost_pollination` and `cost_nursery`; writer should use `cost_pollination + cost_nursery` (plan-specific). Not touched. |
| R5 / M32 | not a code item (chunk-side `round(n_crosses)` before `fewest_of`) | -- |
| R6 / D23, R7 / D19-D20, R8, R9, R10-R15, R17-R21 | not code items | writer / editor; R21 duplicates in `man/` removed by document(); tracked `docs/` and `_freeze` duplicates are not mine. |
| R16a | fixed | `ref_fit_gca_blup()` (R/09_reference.R, exported, documented): explicit `V = ZGZ' + diag(s2S + s2e/reps)`, GLS `mu`, `g = G Z' V^-1 (y - mu)`; test "fit_gca BLUP equals the literal GLS formula" on a 15 x 12 random sparse plan with replicate weights, tolerance 1e-9 (exact linear algebra on 27 unknowns; auditor measured 3e-15). Also `ref_design_components()` (adjacency matrix, label propagation) with a partition-equality test over random sparse, circulant, NC II and tester plans including unused lines (labels are arbitrary in `design_components`, so the test canonicalises with `match(x, unique(x))`). `cross_cost()`: test recomputes ears, pollinations, nursery rows (per-line loops) and total from the definition on a random sparse plan with unequal replicates (previous test covered one tester plan only). |
| R16b | fixed (declared) | the 0.08 tolerance of the Sprague-Tatum test is left (7.7 s.e. wide per the audit; not loosened, not changed). |
| R16c | fixed | `gca_accuracy_theory` roxygen no longer says BLUP "exceeds" the formula: it now says BLUP on a sparse design falls below it (the chapter's formula-minus-BLUP table), and is not an upper bound in general. No number typed in the doc. `man/gca_accuracy_theory.Rd` regenerated. |
| R16d | fixed | `design_nc2` doc: "attributed to Comstock and Robinson 1948; original not verified here". |
| D22, D24, D25, M27, M29, M33-M35 | not code items | -- |

## What moves (cached core sweep, `mating_core_sweep.csv`, only circulant rows c = 3, 5, 10)

| plots | scenario | method | old | new | se new |
|---|---|---|---|---|---|
| 1000 | circulant c=3 | blup | 0.628 | 0.626 | 0.005 |
| 2000 | circulant c=3 | blup | 0.710 | 0.715 | 0.005 |
| 3000 | circulant c=3 | blup | 0.707 | 0.710 | 0.005 |
| 1000 | circulant c=3 | ls | 0.187 | 0.167 | 0.010 |
| 2000 | circulant c=3 | ls | 0.219 | 0.266 | 0.015 |
| 3000 | circulant c=3 | ls | 0.245 | 0.266 | 0.012 |
| 1000 | circulant c=5 | blup | 0.657 | 0.659 | 0.006 |
| 2000 | circulant c=5 | blup | 0.757 | 0.757 | 0.004 |
| 3000 | circulant c=5 | blup | 0.807 | 0.807 | 0.003 |
| 1000 | circulant c=5 | ls | 0.403 | 0.461 | 0.019 |
| 2000 | circulant c=5 | ls | 0.506 | 0.566 | 0.020 |
| 3000 | circulant c=5 | ls | 0.573 | 0.630 | 0.015 |
| 2000 | circulant c=10 | blup | 0.776 | 0.775 | 0.003 |
| 3000 | circulant c=10 | blup | 0.824 | 0.828 | 0.003 |
| 2000 | circulant c=10 | ls | 0.615 | 0.709 | 0.008 |
| 3000 | circulant c=10 | ls | 0.665 | 0.757 | 0.009 |

Cached LS at 2,000 plots: c = 10 0.707 (z now +0.19, was -5.2), c = 5 0.541 (+0.93, was -1.3), c = 3 0.255 (+0.49, was -1.7). BLUP circulant c = 10: -2.30 (was -1.76; the table row order swaps with random sparse c = 10).

## Numbers in the chapter text that move (found by knitting the chapter twice, old vs new CSV and `span = n - 1` in the live chunks; all other output byte-identical)

qmd lines are of the current file; the inline `r` values update by themselves, the verbal statements around them do not.

1. 04e:430-431 and 1278-1279 (live chunks): add `span = n - 1` to `design_circulant(n, n, 2|5|10)` (c = 2 and the cost chunk are unaffected by the value, but keep the four calls consistent with `regenerate.R`). Cost chunk output unchanged.
2. `ls_blup` table (04e:~901-925, circulant c = 5 row): LS 0.590 -> 0.576, BLUP 0.757 -> 0.765, advantage 0.166 -> 0.189 (live chunk, depends on item 1). Prose at 04e:936-944 quotes only c = 2 and c = 3 from the cached sweep: unchanged.
3. @tbl-mating-ls-vs-tester `in_repo` column (04e:~960-975): circulant c = 10 0.615 -> 0.709 (cached 0.707, z of the cached-minus-tester still 4.259); circulant c = 5 0.506 -> 0.566; circulant c = 3 0.219 -> 0.266.
4. 04e:983-986: "but not for circulant c = 10, which is 0.615 in-repo against 0.707 ..., below the in-repo tester; that disagreement is the one left unexplained" is now false: 0.709 in-repo, ABOVE the in-repo tester at 0.671. Rewrite: the in-repo sweep agrees for random c = 10, NC II and circulant c = 10 (with the external offsets).
5. 04e:96-101 (Result 2 clause "the in-repo sweep reproduces this for random c = 10 and NC II but not for circulant c = 10"), 04e:991-993 ("a circulant c = 10 row the in-repo sweep does not reproduce"), 04e:1450-1452 ("not reproduced in-repo"), 04e:1007-1011 area ("so is circulant c = 10 in the cached sweep only" -> in both): all become "reproduced" once the generator is aligned. State in the text which generator: `span = n - 1`, and that the default `span = nB` (even grid, nudged) gives 0.615 and is a worse layout (blocks), so offsets are a design parameter, not a detail (this also bears on M28).
6. @tbl-mating-reproduce (04e:~1520-1552, `cmp`): 22 comparisons, `|z| < 3` count 20 -> 21; only exception left is NC II by LS (0.756 in-repo vs 0.737, z = 3.8); the "2 do not" list loses circulant c = 10. Circulant rows: c = 3 LS z -1.68 -> +0.49, BLUP -2.59 -> -1.86; c = 5 LS -1.26 -> +0.93, BLUP -0.43 (was -0.43); c = 10 LS -5.24 -> +0.19, BLUP -1.76 -> -2.30. Max BLUP |z| (04e:1553-1554) 2.6 -> 2.5 (NC II, 2.534).
7. 04e:1555-1565 Interpretation: "the disagreement is largest in least squares at c = 10 (NC II, the other exception ...) ... candidate explanations, none tested here" -- replace by: with the external generator's offsets the c = 10 gap closes (z +0.19); the candidate causes (coalescent founders, linkage, finite QTL, realised factorial) are no longer needed for that cell and remain open only for NC II LS (z = +3.8, one fixed block assignment in the external run, audit R8-iii). Say that layout, not estimation, explained it; keep "no REML explanation" (constant weights) as it stands.
8. Caption/table "(table caption presents the two sweeps as the same designs)": now true only for `span = n - 1`; state it.
9. Anything that quotes the in-repo circulant c = 10 LS number elsewhere (04e:1007-1011, 1449-1452, decision node 1 at 04e:1430): the cached figures there are unchanged; only the "in-repo" words change.

Nothing in 04e from the live sparse-vs-tester, tester-MC, cost, rank-rule and genomic chunks moves (diff of the two knits has no other line).

Outside 04e: 04f, 04g and `regenerate.R joint` still call `design_circulant()` with the default span; at n = 20, c = 4 and 8 their offsets are the even grid nudged by gcd (blocks). Not changed here (it would move every 04g number and need the 30 min joint regeneration). Flag for the 04g reviewer: same structural weakness at c dividing n.

## R3 / M30 -- replacement for the chunk (writer)

In `fig-mating-testers` (04e:~547) replace

```r
stopifnot(max(abs(tester_mc$z)) < 2)
```

by

```r
# 10 cells, 12 replicates each: z is a t(11) variate under the null. Bonferroni at a
# 1 % family-wise level, a bound from theory rather than from this seed.
z_bound <- qt(1 - 0.01 / (2 * nrow(tester_mc)), df = 11)
stopifnot(max(abs(tester_mc$z)) < z_bound)
```

and in the Result paragraph (04e:~564-568) replace "(asserted below 2)" by
"(asserted below `r fmt(z_bound, 2)`, the 1 % family-wise bound for ten t(11) cells; over twenty seeds the largest |z| was 3.8, and the guard `|z| < 2` would have held in 8 of 20)". The twenty-seed numbers come from a check not in the book; if the writer wants them inline, they must be computed in a chunk (cost about 12 s per seed at n = 200; do not add 20 seeds to the render) or the sentence must be dropped. Also: the cells at k = 8 have mean z about +0.8 to +1.0 over 20 seeds (bias of the closed form with the (1 - 1/n) centring and the sample SCA at k = 8, not investigated); "resolves a bias of about 0.02 and no smaller" stays true.

## Cost and verification

`design_circulant` O(c * nB) nudge loop, unchanged. Oracles: `ref_fit_gca_blup` O(n_cross^3) dense solve, tested at 100 crosses; `ref_design_components` O((nA+nB)^2) per sweep, tested at 60 lines. `regenerate.R mating`: ~13 min wall at 30 replicates x 3 budgets x 11 designs (n = 200).

---

# Iteration 1, content side (quant-Rwrite as writer, step 3)

Touched: `book/04e-mating-design.qmd` (and `book/downloads/04e-mating-design.R` via `make_downloads.R`). NOT touched: `R/`, `tests/`, `docs/`, `_freeze/`, `references.bib`. No render. Check: `knitr::knit` of the chapter under `pkgload::load_all`, 67 s, no `## Error` / `## Warning` in the output, every `stopifnot()` passes (scratch copy outside `book/`). Diff 528 insertions, 193 deletions in the qmd.

New live chunks (all seeded, all asserted): `mating-uncrossed-zero` (`fit_gca()` returns 0 for an uncrossed line under LS and BLUP), `tbl-mating-offsets` (circulant `span = n` vs `span = n - 1`, c = 5 and 10, 20 replicates paired on one factorial, seed 77, LS and BLUP, algebraic connectivity; random sparse median of 10 draws, seed 5; about 35 s), `tbl-mating-tested` (50-line designs: crossed-lines vs all-lines accuracy), `mating-frontier-formula` (recomputes cached `resp` as `2 * i(20 / n_test) * rho * sqrt(s2g)`; max abs difference 6e-15). Top hidden chunk now also computes: cell counts (19/24/24, tester 2/4/4, sparse 6/8/8, asserted against the caption), equal-plots guard for the headline pairs, in-repo agreement for the three LS designs, `g50` (genomic decomposition), `t2_blup`, `t0_rng`.

Numbers read from the re-knit (not from memory): `ls_blup` circulant c = 5: LS 0.576, BLUP 0.765, advantage 0.189; `in_repo` column circulant c = 10 0.709 (cached 0.707), c = 5 0.566, c = 3 0.266; `tbl-mating-reproduce` 21 of 22 have |z| < 3, only NC II by LS (0.756 vs 0.737, z = 3.8) outside, BLUP max |z| 2.5; offsets table LS gain from the external offsets +0.086 (se 0.030) at c = 5 and +0.085 (se 0.017) at c = 10, BLUP +0.005 and +0.009; lambda2 circulant 0.010 / 0.015 / 0.044 / 0.118, random median 0.31 (c = 5) and 1.72 (c = 10); frontier `resp_gap` 6e-15, i = 0.97, 1.40, 1.61, 1.75 at n_test 50, 100, 150, 200; cost: 9.7 % total, 80.5 % in pollination + nursery; fewest: row 2-3 now circulant c = 3 (tie 600 vs 600 after rounding, higher accuracy wins), rows 4-5 relationship-guided c = 5 at 998.9 vs 1,000 (z 1.0).

## ID table (content side)

| ID | Status | Where (current qmd lines) and reason |
|---|---|---|
| D19 | fixed | 844, 1202, 1562, 1564: captions of `fig-mating-acc-hybrids`, `-genomic`, `-gain-cost`, `-frontier` rewritten as single-panel captions that disown the image titles/notes (frontier "sparse factorials throughout", "extra money should enlarge the candidate set"; genomic "pays on hybrids whose parents were never crossed"; acc-hybrids "At no more field hybrids"), each with the chapter's own reading; all four figures now cited in the text (842, 1198, 1523). |
| D20 | fixed | 1535-1555: $R = 2 i(p) \rho \sigma_g$ with $n_{sel}$ = 20 lines per pool, $p = 20/n_{test}$, $i$ defined, factor 2, $\sigma_g$ defined; chunk reproduces the cached `resp` to 6e-15 and asserts it (this is stronger than the figure subtitle); assumptions list 1913. |
| D21 | fixed | 4 live chunks and the 40 x 40 grid call `design_circulant(..., span = n - 1)` (the grid with `span = 39`); circulant bullet 696+ explains span, gcd and the block structure; 96-101, 983-1000, 1115-1120, 1450-1452 (decision step 1), `tbl-mating-reproduce` caption and Result/Interpretation 1762-1850; new live `tbl-mating-offsets` replaces "candidate causes, none tested" for the c = 10 cell with a measured layout effect. The callout (177-195) states that the file was regenerated in December 2026 and which rows moved (no longer the "byte for byte" claim of November). |
| D22 | fixed | 981-1000 ("What is lost"): "c = 2 to rank lines" removed; the c >= 3 rule kept for SCA only; accuracy by c (0.633, 0.727, 0.759, 0.784 circulant; random) inline; confound with plots (1,200 / 1,800 / 2,000 / 2,000) stated in the text and in the `tbl-mating-matched-c` caption and table (new `plots` column, equality asserted); flowchart node 3 and decision step 3 rewritten. |
| D23 | fixed | 102-113 Result 3, 318-330 (estimand: uncrossed lines carry zero; asserted for `fit_gca`; the cached scorer's treatment is declared not recorded, data consistent), genomic opener, `tbl-mating-tested`, Result tail and Interpretation (1264-1360), crosscheck row, decision step 4. The claim "the sweep does not quantify a gain" is replaced by the measured GBLUP-minus-BLUP on all lines (-0.012 to +0.017, sign set by the line-selection rule, 50-line genomic accuracy equal between CDmean and random, |z| <= 0.03), and the "phenotypic arm falls" statement is placed in the all-lines metric (crossed-lines accuracy falls by 0.002 and 0.017, all-lines by 0.023 and 0.028; ratio 0.47-0.49 against 0.5). The interpretation is written as not supported at GCA level, not as untested. |
| D24 | fixed | opening 104-111 (line-level GCA accuracy is what is measured; hybrid-level accuracies are T2/T1/T0 of one run); closing 1930-1950: no "T0 about 0.14"; T0 range 0.10-0.15 attributed to the genomic 50/100-line designs, BLUP T2 range 0.50-0.72 (0.57-0.72 without testers) for the 200-line designs computed from `acc_T2`, 200-line designs have no T0; "Finding 5" grammar fixed. |
| D25 | fixed | 1718-1723 tropical maize: comparative claim removed, rewritten as a not-tested statement with the two sources described by what they do; 1670 Riedelsheimer scoped to "balance", biparental DH cycle, abstract read only. |
| M13 | owed | render batch (docs/ duplicates, `_freeze`); not touched, not mine. |
| M24 | fixed | node 1 of `fig-mating-decision` and step 1 now include circulant c = 5; "(not reproduced in-repo)" removed. |
| M25 | fixed | 261-266: Comstock et al. (1949) cited for title and existence only, no attribution of the scheme. |
| M26 | fixed | 1562 caption single panel, estimand named (simulated gain among untested hybrids, 100 selected), stated to rest no claim of the text; cited at 1523. |
| M27 | fixed | 122-130 (reciprocal tester, k <= 4, one candidate vs two, k = 1, 2 at 1,000 plots), 177-185 and 1731 (67 cells), h2h caption (2/4/4 and 6/8/8, asserted), 936-945 (67 cells), equal-plots guard in the h2h chunk. Not changed: line 138's "24 designs x 3 budgets x 30 x 3" now reads "24 designs at 3 budgets (67 cells per model)". |
| M28 | fixed | "necessary, not sufficient" at the circulant bullet, decision step 3 and flowchart bottom node, `tbl-mating-offsets` (same components, different LS accuracy, lambda2), matched-c Interpretation (missing random regular comparator, one fixed circulant layout, one budget, 3,000 plots has random winning), estimator-contrast mechanism tied to lambda2. "Built, not sampled" now conditional ("in this sweep, at low c"). |
| M29 | fixed | 1880-1898: replicate unit from the study's scripts (one founder set, designs fixed for circulant/NC II/A-optimal, stochastic designs redrawn), declared as not in the repository; in-repo s.e. include truth resampling; the z > 3 rule called a reporting convention, comparisons not adjusted. |
| M30 | fixed | 625-632, 645-660: Bonferroni bound `qt(1 - 0.01/(2*10), 11)` = 4.44, passes; fixed-2 pass probability 0.48 inline. The 20-seed result (k = 8 mean z +0.8 to +1.0) is disclosed in the text as a check made outside the book, not reproducible from it; the 8-of-20 figure is not quoted. |
| M31 | fixed | 1453-1480: plot, genotyping and fixed cost asserted equal across plans; plan-specific part = pollination + nursery, spread 80.5 %; total 9.7 % kept. |
| M32 | fixed | 879-930: `n_crosses` rounded, ties broken by accuracy; rows 2-3 become circulant c = 3; the "which use markers" sentence replaced by the relationship-guided c = 5 vs circulant c = 5 comparison (998.9 vs 1,000 hybrids, 0.764 vs 0.759, z 1.0), asserted. |
| M33 | fixed | 1180-1195 (BayesB named, GBLUP 0.91/0.85/0.78, Kadam range "over methods and scenarios", T3 defined), crosscheck row (gap wording, two candidate causes), Interpretation fourth statement (small training set added as a second open cause). THREAD status "not verified" for 0.91/0.85/0.77 is stale (verified at Table 2, refs B4): not edited by me. |
| M34 | fixed | decades old (open problem 3); Kadam; B6 (about 20 % / up to 30 %); Lorenz 2013 conditions; k list 1, 2, 3, 4, 8; T0 range filter restated, negative T0 value located (random sparse c = 5, 199 lines) and excluded explicitly; `f2()` for fixed two decimals. |
| M35 | fixed / owed | fixed: S3 label (closing, hypothesis paragraph), "caution of this book's own" and step 6 (hypothesis, not tested), S2 pointer ("reviewed in one paragraph, not designed nor implemented"), `i` / `sigma_g` / `c` defined at the frontier formula and at the hand-off, `untested` column renamed `lines_uncrossed` (and its use in the text), "no epistasis" and v-bar = p_B condition at the identity, @eq-hp-gca-sca flagged as restated. Roxygen R16c-d done by the code side. Owed: tracked ` 2.png` duplicates and `book/Rplots.pdf` (R21) to the render/cleanup batch; the `n_A` vs `L_A` equivalence sentence (C7) and `\bar u_k`, `\bar v_k` rows (C5) to 90-notation; the 04f mapping of `\sigma_g` (C7) to 04f. |
| X1-X10, P1-P7 | fixed / dismissed as ruled | see the verdict; content items folded into D21-D23, M27-M30. |
| R1-R21 | as above | R9 and R15 dismissed in the verdict, unchanged. |
| B1, B5, B6, B7 | fixed | see M34. B2, B3 | fixed | see D25. B4 fixed | see M33. B9 | not blocking; `@hallauer2010` still invoked without page, unchanged. |
| C1 | fixed | see D24. C2 fixed | M33. C3, C4, C6, C7, C8, C9 fixed | M35 (C7 partial: owed to 90 and 04f). C5 | owed to 90-notation (04e correct). |

## Owed (later chapters) and requests

- 04f / 04g and `regenerate.R joint` still call `design_circulant()` with the default `span = nB`: at n = 20, c = 4, 8 the offsets are the even grid nudged by gcd (blocks). `tbl-mating-offsets` shows the layout effect on LS accuracy at c | n in 04e; 04f and 04g reviewers should check whether their circulant layouts have the same weakness (would move every 04g number; not touched).
- 90-notation: `\bar u_k`, `\bar v_k` rows; `n_A`, `n_B` against `L_A`, `L_B` (C5, C7).
- THREAD.md / part-metrics: the Technow 0.91/0.85/0.77 entry is verified at table level (BayesB; GBLUP T0 0.78).
- Render batch (M13): `docs/`, `_freeze` for 04e (the chapter has new chunks, `tbl-mating-offsets` takes about 35 s at render), the ` 2.png` duplicates, `book/Rplots.pdf`.
- Code request (none blocking): `design_diagnostics()` could return algebraic connectivity next to `components` if the 04g reviewer wants the necessary/sufficient point available outside 04e; not needed here (computed in the chunk in 8 lines).
