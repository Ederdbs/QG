# 04e-mating-design -- round 2, iteration 1 audit (read-only)

Chapter `book/04e-mating-design.qmd` (1,653 lines, clean against HEAD; freeze hash `2bcef3f4...` matches the file for both `html.json` and `typ.json`, so `_freeze` is current; `docs/04e-mating-design.html` differs from HEAD only in attribute order). Severity: H = a stated claim is false against the chapter's own data or code; M = unsupported, mis-stated or fragile; L = wording or housekeeping.

## Method and what ran

| Check | Result |
|---|---|
| `knitr::purl` + `source` of the whole chapter, and `knitr::knit` to scratch (31 s each, installed `hybdiv`) | no error, every `stopifnot()` passes |
| `devtools::test(filter = "mating")` | FAIL 0, WARN 0, SKIP 0, PASS 30 |
| `regenerate.R mating` block, rerun into scratch (seed 4242) | `mating_core_sweep.csv` **byte-identical** to the tracked file (md5 `e31f767abb14b677b9efc970c80c21a2`). The "November 2026" claim (04e:146-148) is reproduced today |
| All 45 `@sec/@tbl/@fig/@eq` targets and 51 citation keys of the chapter | all resolve (labels in `book/*.qmd`, keys in `references.bib`) |
| Working-tree `R/13_dominance.R` (modified in round 2) against the identity chunk | diff is comments only; identity chunk gives 2.04e-14 with `pkgload::load_all` as with the installed package |
| Chapter reads only `book/data`, `book/figs`, installed package | ok (criterion 4); exported functions exist (criterion 5) |
| Seeds | `set.seed` precedes every draw: 3, 7, 2026, 42, 99, 8 (criterion 2). Chunk `tbl-mating-ls-blup` reuses `plans` from the seed-2026 chunk (order dependency, stable). No AlphaSimR call, so MaCS does not apply to the live chunks |
| Cached files against the external study's on-disk outputs (`reference/new_mating_design/`, gitignored, local only) | `mating_scenarios_summary.csv`, `mating_optimizer_frontier.csv`, `mating_validation.csv`, `mating_core_findings.csv` and the `fig1`/`fig5` PNGs are byte-identical to the `sparsex` outputs. Used only to check descriptive claims about the external run; the chapter must not and does not cite that path |

Cached external results (the three `mating_*` files and five `mating_*.png`) are nowhere presented as reproducible from this repo (04e:139-144, 1512-1514, 1523-1526). Only `mating_core_sweep.csv` is regenerable, and that was just confirmed.

## Findings

**04e-R1 (M) 04e:1557-1565 (and R/16_mating_design.R:96) -- the circulant c = 10 least-squares gap that the chapter leaves "unexplained" has an in-repo cause, and the candidate list omits it.**
`design_circulant()` builds offsets from `seq(0, nB, length.out = c + 1)`; the external generator uses `seq(0, nB - 1, ...)`. At nB = 200: in-repo c = 10 offsets are 0,20,...,160,181 (multiples of 20 plus one nudge for gcd), external ones are 0,20,40,60,80,100,119,139,159,179 (already gcd 1). The in-repo graph is 20 near-complete 10 x 10 blocks joined by one cross per line. In-repo simulation, 30 replicates, 2,000 plots, known components, same model as the core sweep:

| c | LS, in-repo offsets | LS, external offsets | cached LS (04e table) | BLUP in-repo / external offsets |
|---|---|---|---|---|
| 5 | 0.485 (se 0.017) | 0.562 (0.017) | 0.541 | 0.752 / 0.753 |
| 10 | 0.640 (0.014) | 0.698 (0.012) | 0.707 | 0.776 / 0.778 |

With the external offsets the in-repo LS accuracy at c = 10 matches the cached 0.707 within the s.e.; BLUP is insensitive. The chapter's candidate explanations (coalescent founders, linkage, finite QTL, realised factorial; 04e:1562-1565, "none tested here") are therefore not the first-order cause for this cell. The chapter's reason that REML cannot explain it (constant weights) is correct. The remaining in-repo circulant LS cells (c = 3: z -1.7, c = 5: z -1.3) point the same way. Not explained by this: circulant c = 3 BLUP z = -2.6 (offsets differ by one unit there), NC II LS z = +3.8.

**04e-R2 (M) 04e:1463-1464, 1438-1439, 449-450 -- "connected" is treated as sufficient; the chapter's own c = 10 circulant says it is not.**
Decision step 3 says to "confirm with `design_diagnostics()` that it is one component". `connected` is TRUE for both c = 10 layouts of R1 (1 component, degree 10), yet LS accuracy differs by 0.058 (about 3 s.e.). Connectivity strength (the structure behind the circulant-versus-random gaps at c = 5 and 10 that 04e:855-858 says are unexplained) is not measured by the rank rule. State that one component is necessary, not sufficient, or report a strength measure. Also `design_circulant()`'s roxygen (R/16:80-85) promises only one component.

**04e-R3 (M) 04e:547 -- the guard `stopifnot(max(abs(tester_mc$z)) < 2)` is miscalibrated and passes by seed.**
10 cells, 12 replicates each. Twenty seeds (1001-1020), same code: the guard passes in **9 of 20**; max |z| ranges 1.25 to 4.68 (seed 1005: three cells above 2); 14 of 200 cells have |z| > 2 (7 %, what a t(11) gives); mean z over cells 0.24. The claim "within about 0.02, resolved no smaller" (566-571) is fine; the assertion will fail on a render whenever RNG consumption changes (about 55 % of draws). Set the bound from theory (about 3.5 to 4 for 10 cells) or assert on the mean z. The text "at this seed ... within 0.88 s.e." is honest about the seed.

**04e-R4 (M) 04e:1292-1296 -- "within 13.7 % once the cost common to all four is removed" is false: plot cost (60,000) is also common.**
All four plans have 2,000 plots (`cost_plots` = 60,000). Removing fixed cost and genotyping (30,000) leaves 78,504 / 72,300 / 82,200 / 82,200 (13.7 %), but the cost that differs between plans is pollination plus nursery: 18,504 / 12,300 / 22,200 / 22,200, a spread of 80 % (max/min 1.81). Round-1 R8 asked for the plan-specific part; the sentence still names only two of the three common terms. Compute from `cost_pollination + cost_nursery` (columns exist in `cross_cost()`), or say "total".

**04e-R5 (M) 04e:777-806, 1241 -- "the designs that win the higher targets ... use markers" is an artefact of a sub-hybrid tie.**
`fewest_of()` orders on the replicate-mean `n_crosses`, which is not an integer for the stochastic designs: relationship-guided c = 3 is 599.6 hybrids, circulant c = 3 is 600.0; relationship-guided c = 5 is 998.9, circulant c = 5 1,000. Rows 2-3 and 4-5 therefore name the marker design for a 0.4 to 1.1 hybrid advantage, while at the same plots its accuracy is no higher (c = 3: 0.7221 against 0.7267; c = 5 at 2,000: 0.7638 against 0.7587, 3,000: 0.8148 against 0.8091, differences within 1 to 3 s.e.). The row-level hybrids column prints equal rounded values (600 / 600; 999 / 1000). The sentence at 805-807 invites the reading that markers buy hybrids. Round `n_crosses` before ranking or drop the sentence.

**04e-R6 (M) 04e:109-113, 1167-1193, 318-320 -- the genomic interpretation is described as unquantified, but the chapter's own estimand quantifies part of it, and the result is null.**
The estimand is stated as GCA accuracy "over **all** candidates of a pool, crossed or not" (318-320). For the 50-line designs, BLUP all-lines accuracy is 0.440 (c = 10 random) and 0.397 (c = 5 random) with tested-line accuracy 0.893 / 0.806, i.e. about sqrt(1/4) x tested accuracy, unfielded lines contributing nothing; GBLUP all-lines is 0.428 and 0.386 (difference -0.012 and -0.011, both within about 1.3 s.e.). That is, with 75 % of lines unfielded, genomic prediction of the unfielded lines added no measurable GCA accuracy. The chapter says "the sweep does not quantify a gain for them, only ... T0" and calls the value-for-never-crossed-lines reading "the interpretation, not a result". It is untested at the hybrid level (T0 0.10 to 0.15) but its GCA-level counterpart is measured here and is not supported. Add this reading, or say the estimand mixes fielded and unfielded lines. (Derived from `acc_gca_mean` against `acc_gca_all` in the cached file; the decomposition itself is approximate.)

**04e-R7 (M) 04e:1337-1340, 1349-1399, 1345, 1347, 1066 -- round-1 D19 and D20 are still open in the text.**
(a) D20: `R = i rho sigma_g` is defined and tabulated but the selected number is not stated anywhere in the chapter. The external code fixes `n_sel = 20` lines per pool (`p = 20 / n_test`, `i = dnorm(qnorm(1 - p)) / p`), so the frontier ordering of c and of n_test depends on a number the reader cannot see. (b) D19: `mating_frontier.png` still carries "beyond it extra money should enlarge the candidate set or the field, not the plot count" and "the frontier is sparse factorials throughout" in the image; the chapter text says the opposite (grid stops at 200; equality of the two families is by construction of the scorer). `mating_genomic_tlevel.png` is titled "Genomic information pays on hybrids whose parents were never crossed, not on re-ranking tested lines", which the chapter labels an interpretation; the image has no phenotypic T0, and one T0 point at about -0.10 is plotted. (c) Captions: `fig-mating-genomic` says "(left) ... (right)" and `fig-mating-gain-cost` "Left ... Right"; both images are single-panel. (d) `fig-mating-acc-hybrids`, `-genomic`, `-gain-cost` and `-frontier` are never cited in the text (only `fig-mating-acc-c` is, 1463). Embedded figures are part of the text: either disown the annotations in the caption or drop them.

**04e-R8 (M) 04e:1569-1578, 1186-1192 -- the replicate unit and the fixed-design caveat are determinable from the study's code and are not in the chapter.**
The chapter: "whether a cached replicate is a new founder set or new phenotypes on one founder set is not recorded". From `06_scenarios.R` (local `sparsex` source): one founder set (`runMacs`, 10 chromosomes, 600 segregating sites, 300 QTL, 1,000 markers, divergence 100 generations, seed set before the call, so the draw is not reproducible); replicate = new plot noise plus a new draw for the stochastic designs; circulant, NC II and A-optimal designs are generated **once** and reused in all 30 replicates (their SD is phenotypic only); the seed per replicate index is the same in every scenario (paired noise at equal `rep`). Consequences for the text: (i) "none of the cross-budget or cross-design results is replicated across founder sets" (1577-1578) is right and can be stated as fact rather than as unknown; (ii) the circulant-against-random z (matched-c table, 4.1 / 8.7 / 3.16) compares a one-layout arm with a design-resampled arm; (iii) NC II's "lines assigned to blocks at random" (04e:475-478) is one fixed assignment; (iv) the unpaired z are conservative. Checked on the raw replicate file: paired z against unpaired z are 3.28 / 3.16 (circulant c = 10 against random c = 10), 4.89 / 4.12 (c = 5), 6.92 / 6.39 (c = 2), 16.7 / 17.0 and 21.9 / 22.5 for tester against sparse, and 7.05 / 4.52, 6.07 / 4.25 for GBLUP against BLUP in the two 50-line designs. The chapter's directions hold; the c = 10 margin (z = 3.2) is not rescued by pairing (3.3). Wording only; NOT checkable from this repository.

**04e-R9 (M) 04e:619-651, 666-... , 866-874 -- the SCA:GCA ratio table has no dispersion, and the real dispersion is larger than "a few percent".**
`vc_ratio_obs` is confirmed (external `03_estimation.R:444`) to be `theta[3] / mean(theta[1:2])` per replicate, averaged: the caption's description is right. Per-replicate SD of the ratio is 0.35 (circulant c = 2), 0.18 (c = 3), 0.24 (c = 5), 0.36 (tester k = 2), 0.40 (k = 4), against the reference 0.378. The s.e. of each `mean_of_ratios` entry is therefore about 16 to 19 percentage points (0.065-0.073 on 0.378), so even the largest, +34.4 % at c = 2, is about 2 s.e.; no row of the table is resolved. The chapter says only that "differences of a few percent cannot be called resolved" (649-650). "As they must" (645) is right for the sign of the Jensen gap but not for a 14-point size, which is what a heavy-tailed replicate ratio (near-boundary REML estimates) gives. The conclusion "no tester-specific inflation is shown" stands. The repository holds no per-replicate file, so the s.e. above is NOT VERIFIED from repo data.

**04e-R10 (L) 04e:386 -- "for k = 1, 2, 4, 8 testers" but the V4 table prints k = 1, 2, 3, 4, 8.** The largest relative error 1.1 % is over all ten rows.

**04e-R11 (L) 04e:752 -- caption "best of 4 tester or 8 sparse cells" is right at 2,000 and 3,000 plots only.** At 1,000 plots tester k = 3, 4 are infeasible: 2 tester and 6 sparse cells. Winner's-curse comment is slightly overstated for that row.

**04e-R12 (L) 04e:1163-1165, 1156-1163 -- T0 range excludes the cells the sentence about the negative value refers to.** The range filter is `lines_tested <= 100`; the "negative value in the random sparse rows" is in rows with 173 to 200 lines, which the filter excludes and the table (`head(gb, 6)`) does not show. The sentence explains a number the reader cannot see. Also, T0 min/max print as "0.1" and "0.7" (`fmt(, 2)` drops trailing zeros), and the relationship-guided difference prints "0.07" beside three-decimal values.

**04e-R13 (L) 04e:1612-1613 -- "T0, about 0.14" is the mean of the two 50-line CDmean cells (0.146, 0.136), the highest two of the eight T0 values (0.099 to 0.146; mean 0.125).** It is offered as what the Optimisation part receives; that part uses 200-line pools.

**04e-R14 (L) 04e:1048 -- the T2/T1/T0 numbers 0.91 / 0.85 / 0.77 (and the "gap 0.14") are Technow 2014 Table 2 for BayesB (it1-refs.md:134 read PMC4125404); GBLUP T0 is 0.78 (gap 0.13).** The chapter does not name the model. Closes the THREAD 08b-M32 "NOT VERIFIED" for 04e: verified in round 1 at table level, model unnamed in the text. Row of @tbl-mating-crosscheck builds its "Tension" verdict on it.

**04e-R15 (L) 04e:1523-1525, 162 -- typed numbers.** "seed 4242, 30 replicates" matches `regenerate.R:738-742`; "2.5 to 7.5 %" (162) and "1,584", "1,584 crosses" (772, 1308) are typed while neighbours are inline; `n` = 200 and 0.3 are typed in chunk and prose. All checked equal to the data. The identity chunk `mating-estimable` (458-465) still has no `stopifnot()` (residuals 3.8e-16 and 0.2236 are printed and discussed); the `df_sca = 0` claim for k = 1 (450-452) is asserted only in the test file.

**04e-R16 (M) R/16_mating_design.R, tests/testthat/test-mating.R -- no slow literal oracle, and one doc sentence contradicts the chapter.**
(a) There is no `ref_*` oracle for `fit_gca()`, `design_components()` or `cross_cost()` in `R/09_reference.R` (grep: none); the only BLUP test is convergence to LS at s2 = 1e8. I checked `fit_gca(method = "blup")` against a literal GLS formula (`mu` by GLS, `g = G Z' V^-1 (y - mu)`, V = ZGZ' + diag(sS + se/r)) on a 15 x 12 random sparse design: max abs difference 3.1e-15. Add it as a test. `cross_cost()` nursery rows were checked by hand for circulant c = 5 (400) and tester k = 4 (552), both equal to the chapter's table; the test file checks only ears, pollinations and total for a one-tester plan. (b) `test-mating.R:62` tolerance 0.08 is undeclared; the observed deviation is 1.6 % with a relative MC s.e. of 1.0 %, so it is 7.7 s.e. wide, not wrong. (c) roxygen R/16:235 and `man/gca_accuracy_theory.Rd:24`: "BLUP on a connected design exceeds it". The chapter's @tbl-mating-formula-sparse shows the opposite for every sparse design: the formula is above BLUP by 0.009 to 0.086. Same family of claim as round-1 R1; the chapter was corrected, the function doc was not. (d) R/16:116 and `man/design_nc2.Rd:20` attribute NC II to Comstock and Robinson 1948 without the "not verified" hedge the chapter carries.

**04e-R17 (L) 04e:1430 vs 1448-1450 (round-1 M24) -- node 1 of `fig-mating-decision` still reads "Avoid c <= 3 layouts; c = 10 or NC II still beat testers under LS"; step 1 adds circulant c = 5 (below the best LS tester, z = -7.2).** Same for 04e:1007-1011.

**04e-R18 (L) 04e:1619-1625 -- "line selection, stage S3 of @tbl-hp-stages" for a CDmean choice of fielded lines (THREAD 00-C7, open).** `00-hybrid-programme.qmd:233` defines S3 as "selecting lines per se"; CDmean is not a per-se criterion. The paragraph says no diversity metric is computed, so the severity is low; say "line choice before testing, which S3 does not cover".

**04e-R19 (L) 04e:232-247 -- restates @eq-hp-gca-sca and every symbol inline (THREAD 00-C25, Low, open).** Acceptable as a declared reminder if the sentence says so.

**04e-R20 (L) 04e:258-262 -- "evaluated at pool B's frequencies" next to an equation in testers' frequencies (THREAD 00-C1, 04e part).** Largely settled: 269-272 says over the candidate lines, not the pool, and the chunk shows 0.95 against 2.17 with pool frequencies. Residue: state that v-bar equals p_B only when the testers are all of pool B (00:149-154 says so).

**04e-R21 (L) housekeeping.** (a) Four tracked duplicates for this chapter, against the CLAUDE.md invariant: `book/_freeze/04e-mating-design/figure-html/fig-mating-{decision,testers}-1 2.png` and the same two under `docs/04e-mating-design_files/figure-html/` (not referenced by the HTML; 96 non-review duplicates are tracked repo-wide). They need `git rm`. (b) `book/Rplots.pdf` is tracked. (c) No chunk is unlabelled that produces a figure (3 figure chunks labelled), so the chapter orphans no `unnamed-chunk-*` file. (d) `book/downloads/04e-mating-design.R` is current (regenerated at the same time as the qmd).

## THREAD.md owed items naming 04e

| Owed | State |
|---|---|
| kernels 08b does not fit (08b-C5) | settled (04e:1032-1035, 1639-1641) |
| "dominance deviation" for d_k (04e:176) | settled: phrase gone from 04e (grep) |
| Comstock 1949 | settled: title and existence only (226-228) |
| `mating_*.csv` wildcard | settled (139-149) |
| 09's per-hybrid c | settled: 1220-1224 and 1644-1646 |
| sigma^2_g / sigma^2_u mapping | settled: 90-notation.qmd:510-523, 553 |
| 0.91 / 0.85 / 0.77 (08b-M32) | verified at table level in it1-refs (R14), model unnamed |
| 04e:67 quotes the 04c heading | true: 04c:1123 exists, text does not promise locations |
| 04e S3 wording (00-C7) | open, R18 |
| 04e restates @eq-hp-gca-sca (00-C25) | open, Low, R19 |
| GCA frequency (00-C1) | mostly settled, residue R20 |
| 03-C10 "derived populations" | settled: 04e:63-64 |

## NOT VERIFIED

- The external `sparsex` numbers themselves (accuracies, frontier, validation) cannot be regenerated here. Only the descriptive claims were checked, against its local source: founders from `runMacs`, 1,000 markers, 100 generations, one founder set, designs fixed for circulant/NC II, `vc_ratio_obs`, `n_sel = 20`, no G x L in the phenotype model (so the chapter's "folded into plot error" assumption is, for the cached run, "absent").
- Per-replicate dispersion of `vc_ratio_obs` (R9) and pairing z (R8) come from `reference/new_mating_design/scenarios_raw.csv`, which is not in `book/data` and which the chapter may not read.
- Literature figures (Thomsen, Guo, Lorenzi, Burdo, Chaingeni, Melchinger DS1/DS2, Technow 2014/2019, Lehermeier, Lian, Gorjanc, Fritsche-Neto) were not re-read; they rest on `it1-refs.md` and `it3-verdict.md`. Seye 2020 has no row in `mating_core_findings.csv`. Comstock and Robinson 1948, Sprague, Griffing and Hull: unverified, as the chapter says.
- The mechanism for circulant losing more than random under LS (1003-1005, "chains") is stated as unisolated and I did not isolate it.
- No render (HTML or Typst) was run; `docs/` was inspected, not rebuilt.

## What was verified and holds

Rank rule rows (rank = n' - components; NC II 380, random sparse c = 2: 53 untested, 11 components); k = 1 saturation; estimability residuals 3.8e-16 and 0.2236; GCA identity 2.0e-14 against 0.95 with pool frequencies; V4 relative error 1.1 %; sparse-minus-tester 0.125 / 0.107 / 0.082 (z 17, 22, 22); matched-c gaps and z (6.4, 8.7, 4.1, 3.16); LS-versus-tester table (5 above with z > 3, 7 below, circulant c = 10 in-repo 0.615); BLUP penalties (0.498, 0.472; testers 0.001-0.007); genomic cells (6 rows, 3 distinct cells, z 2.46, 4.52, 4.25; CDmean-minus-random genomic z 0.21, 0.17, 0.03, -0.02); frontier optima (60,000: 150/5/1; 80,000-125,000: 200/3/2-4; 150,000 and 200,000 identical at 8.086, cost 132,300, equal to the sweep's cost for circulant c = 5 at 3,000 plots); 64 matched tester/sparse pairs with response difference 0; cost table (4,752 / 3,000 / 6,000 pollinations, nursery rows 552 / 400 / 600 hand-checked); in-repo against cached: 20 of 22 cells |z| < 3, BLUP all within 2.6 (sum z^2 = 19.8 on 11 df, p = 0.048, so not pure sampling noise either); 37 validation checks; V6 relative error 1.4e-5.

Cost: chapter 31 s; `regenerate.R mating` about 13 min wall-clock with other jobs running; 20-seed tester check about 8 min.
