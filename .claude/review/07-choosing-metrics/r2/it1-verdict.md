# 07-choosing-metrics -- round 2, iteration 1, verdict (quant-head)

Text judged: `book/07-choosing-metrics.qmd` (1095 lines, unedited since the audit; the audit's md5 identity with the frozen render was taken as given, not re-checked). Read in full, with `THREAD.md` (07 entry and Owed lines), the audit (R), refs (B, 07-B1 WRONG), continuity (C), nature (X, advisory), panel (P, advisory), and the closed 05 (it3) and 06 (it4) verdicts and current text where 07 leans on them (06:515-535, 06:1225-1252, 05:1115-1135, 09:665-682, 10:120-140, 10:770-800, 10b:374, `R/12_search.R:262-300`, `R/04_fast_metrics.R:395-430`). Scratch under `.../scratchpad/h07v/`. No Quarto render, nothing in `book/` edited.

VERDICT: REJECTED

## DISQUALIFYING FAILURES

- **07-D1** [criteria 1, 5; = 07-C1 (H, owner 07, cannot be waived) = 07-R2; owed by 06 to 07] `07:995-1000` -- "a constraint on `GD` alone fails to flag capped truncation on some draws and not on others". 06 (it4-approved, `06:1228-1250`) separates two things: a threshold at z = -2 on GD flags capped truncation on `n_gd_loss` of 20 draws, whereas the book's constraint, a one-sided budget on alpha (`eq-catalogue-alpha`, the constraint 07 itself recommends at `07:942-947`), is below 1 % on all 40 draws and so a budget of 1 % or more flags it on none, whatever its z. 07 attributes to 06 a result about "a constraint on GD" that 06 withholds for the alpha constraint. The constraint form is not stated, so the sentence is true of one reading and false of the other, and it is cited to @tbl-catalogue-z and @tbl-catalogue-seeds-z, which carry z, not alpha. The A-NE half (A-NE beyond 2 null s.d. on 20 of 20) is right and is not what fails.

- **07-D2** [criterion 7; = 07-B1 (WRONG) = 07-C3 = 07-R5; owed 09-M12a] `07:1053-1056` -- "@gomezromano2016, as reported in @sec-ocs, find it biased downward ... by roughly a factor of two in their simulations with small candidate sets". The source (refs, full text) supports the direction and the N-dependence; "about double" is one analysis (Fig. 2, N = 20, regional coancestry); against the restriction the realised rate is about 14x, 3x, 2x at N = 20, 100, 200 (Fig. 1). The chapter it cites for the report, 09 (`09:673-678`, read), says "No single factor of two follows from these" and that the bias concerns regional, not whole-genome, coancestry. 07 attributes to the authors, and to 09, what neither says. "Small candidate sets" is also not what the paper reports as a factor.

- **07-D3** [criteria 3, 4; = 07-R13 (first bullet) = 07-C12 (second part) = X3] `07:925-930` -- "the choice between two diversity metrics is worth a fraction of a percent of index, and prediction accuracy is worth tens of percent". Nothing in 07 (or in 05, 06, 09, 10) computes the index consequence of choosing between two diversity metrics; Finding 3 sets `mean_index` aside; Finding 5 reports no such contrast; the chapter says the realised-gain difference between error kinds "is not a result" (`07:892`). The second half is supported (knit, seed set as in chunk: truncation realised 1.9919 at r = 1 against 0.9163 at nominal r = 0.5, correlated error), the first is a quantitative claim with no computation behind it and it is what "reorders the priorities" of the book. An interpretation presented as a result.

- **07-D4** [criteria 1, 5; = 07-R8 = P8] `07:46-53` (first two rows of @tbl-choosing-recommendation) and `07:956` -- the row "Constraint ... inside DE, every evaluation ... **5 us** (incremental swap) / 106 us (full line route)" and the sentence "Represent the plan by line usage, so that every evaluation is the line route". The incremental swap is not an operation of DE (it needs a method that moves in the space of selections, `theta_swap()`); a DE evaluation on line weights also pays `decode_lines()`, which sorts all N candidates. I measured, in scratch (`v3.R`; synthetic pools `simulate_pools(60, 60, m = 2000, seed = 4)`, N = 3600, L = 120, n = 50, `make_fitness_fast(..., ne_par_min = 50, max_use = 6, pool_tol = 0.05)`, timer repeated until 0.4 s, one run): line-encoded fitness 98.6 us (of which `decode_lines` 87.3 us), hybrid-key fitness 71.2 us, `fast_theta` 9.6 us. The package's own chapter 10b says the same (`10b:374`, "The line encoding is *slower* per evaluation"). So the table prices a DE evaluation at the cost of the theta quadratic form or of a swap that DE cannot use, and the sentence implies a cheap evaluation; 07 contradicts 10b on a number. Indicative single run, direction not in doubt.

- **07-D5** [criteria 1, 2, 5, 6; = 07-R6 = 07-C4 (pool part) = 07-C5; package side owed to 10b-D6] `07:548-551`, `07:598-604`, `07:948-954`, `07:1062-1069`.
  (a) Pool balance. 07's own margins (`07:100-103`, `07:146`: every set of A x B crosses has exactly n slots in each pool) make |share_A - 1/2| = 0 identically; `10:777-793` states and asserts this over 500 plans and `R/12_search.R:274-281` documents it. 07 lists "heterotic-pool balance within 5 %" as one of "four simultaneous restrictions" (`07:548-551`), reads the 0 as "slack in every configuration" and says the restrictions "bind on two of four at most" (`07:598-604`). A restriction that cannot bind is vacuous, not slack; 10 says "at most three". And "two at most" is not an upper bound either: the line arm's loss is 0.4974 % of a 0.5 % ceiling in seed 1 (`de_constraints.csv`, read), so it may bind in that seed; the file cannot show it.
  (b) Drop-in and recommendation. `07:1062-1069` says the code "carries all four restrictions of Finding 4" and passes `pool_tol = 0.05`; `07:951` says N_e,par "blocks concentration". `sel_de_fast()` enters `ne_par_min` and `pool_tol` as penalties only (`R/12_search.R:274-281`, `R/04_fast_metrics.R:416-419`); `pool_tol` can never bind and `ne_par_min` is not guaranteed met. I ran the chunk as written (scratch `v2.R`; `simulate_pools(60, 60, m = 2000, seed = 4)`, n_sel = 50 assumed because the chunk does not define it, `NP = 10 L = 1200`, `itermax = 300`, `set.seed(1)` and `set.seed(2)`): N_e,par 40.98 and 41.67 against `ne_par_min = 50`, max use 6 and 6, loss -0.17 % and +0.14 %, share_A 0.5000 both. The audit's four runs (41.0, 41.7, 42.7, 40.3) agree. The text recommends executable code whose own output violates the stated floor and does not say so (known limit omitted, criterion 6), and presents a vacuous restriction as one the code "carries" (criterion 1). Ruling on the precedent: the package behaviour is 10b's to settle (Owed, not blocking); what 07 says about it is 07's text and must be corrected here, together with "package's simulation scale" at `07:1066` (10 says book scale, 30,000 evaluations, 1 % budget) and the claim at `07:951`.

- **07-D6** [criteria 1, 5; = 07-R1 = 07-C2; owed by 06 to 07] `07:384-387` and `07:1023-1027` -- "An uncentred ratio re-measures theta by construction (Rayleigh bound)" / "which re-measures theta ... by construction". 06 (approved, `06:520-528`) says "largely ... 'Largely' and not 'only': the rank correlation is not -1, and the Rayleigh bound fixes the leading eigenvalue, not the ratio" (-0.76 against -0.44 over 300 random subsets). 07's own @tbl-redundancy-residual gives the uncentred `eff_dim` a rank correlation of 0.967 and a residual fraction of 0.250, not 0 (reproduced, `v1.R`: 0.250). "By construction" is a false theoretical statement and contradicts both the approved chapter and 07's own table in the same paragraph. The conclusion that nothing is said about the package's centred form stands.

- **07-D7** [criteria 1, 3; = 07-R11 = X2 (part) = P1 (upheld) = P4 (threshold)] `07:410-450`, `07:978-982`. Three defects of the one residual test that justifies the validation set.
  (a) Components of theta read as independent evidence. In `metric_redundancy.csv`, theta = 0.25 theta_within_A + 0.25 theta_within_B + 0.5 theta_between to 1.0e-15 over all 621 rows (`v1.R`). The three pool columns are the algebraic components of theta (the same identity as `eq-catalogue-theta-pools`), so they keep rank variation at fixed theta whenever the other components vary; the residual fraction of theta_between (0.653) is structural. `07:980-982` gives that fraction as "the reason to look at it" (item 4 of the recommendation), and `07:430` counts all three among the metrics that "keep at least 0.35". The biological reason stated in the same item (degrading pool separation) stands without the test; the test cannot be the reason.
  (b) The threshold 0.35 is unjustified and not declared exploratory (criterion 3, exploratory vs confirmatory). It sits 0.002 under the smallest member (alleles_lost_MAF 0.352) and separates only `eff_dim` (0.250) from nine others: 9 of 10 pass, 6 of 7 without the three components. Over 500 row-bootstrap resamples (`v1.R`, seed 1) the count of metrics at or above 0.35 is 5 (2), 6 (35), 7 (77), 8 (122), 9 (264): the headline count and the list of members at `07:430-443` are not stable. No uncertainty is attached to any fraction.
  (c) The test conditions on theta alone while the recommendation puts theta and N_e,par in the optimiser (R11 reports the conditional fractions: the conclusion survives, but the table that justifies the validation set is not the one that matches the constraint set). Reported as a limit to state, not recomputed here.
  The direction of the conclusion (allelic richness is one of several metrics with variation at fixed theta) is not what fails; the count, the threshold and the use of the components do.

## NON-DISQUALIFYING OBSERVATIONS (counted; 12, so the accumulation rule rejects independently of D1-D7)

- **07-M1** (X2 part, P4) `07:327` heading "the metric space is nearly one-dimensional" -- states the PC1 share (87.6 / 85.4 %) of a designed mix (300 random, 120 truncation, 113 restricted, 88 greedy), which the scope paragraph itself says is a property of the mix, and which the body calls "the wrong test" two paragraphs later (9 of 10 metrics keep at least 0.35 of rank s.d.). The headline contradicts the section's own finding.
- **07-M2** (R10, X6, P3) `07:444-450`, `07:952-954`, `07:512-520` -- the band spans (171 alleles; N_e,par 30.1 to 55.8) are ranges over a band holding 399 selections: 293 random, 67 restricted-line-pool, 27 truncation, 12 greedy (reproduced). N_e,par minima: restricted pool 30.1, truncation 35.8, greedy 37.1, random 40.7; alleles minimum 11,680 is restricted-pool. The extremes are set by the 67 selections designed to concentrate, and a range grows with n. Within the band theta is not fixed (rho(theta, N_e,par) = -0.74, reproduced). The text reports the random count only. At the teaching scale the 62 band points are 59 random plus 3 greedy (audit), so the factor "1.83" rests on 3 points. Strategy split or random-only span owed.
- **07-M3** (C6) `07:372-373` -- "the greedy ones are 11 index weights `w` from 0 to 1". In the cached file the mean index falls from 2.293 at w = 0 to -0.142 at w = 1 and theta falls from 0.677 to 0.663 (reproduced): w is a diversity weight, the reverse of the index weight 07 defines at `07:495-498`. Same symbol, opposite direction; the cached truncation mean index (1.59) is also below greedy w = 0 (2.29). The text describes the file as the package would, not as the file reads.
- **07-M4** (R12, X5, P6) `07:669-702`, `07:894-899` -- (i) "a matrix of exactly that structure" overstates: by the chapter's own `eq-collapse-f`, f = (1/4) B f^L B' has rank at most L, so the "correlated" error is a pure parent (line-level) effect and the "independent" error a pure hybrid-level one; real prediction error has both, and the two kinds are the two extremes. (ii) The error covariance and the quantity alpha is measured on are the same matrix f, so the finding that correlated error keeps the price is partly by construction; it is a result under an f-structured generator, at one scale, with the mechanism (families) declared untested. The claim is scoped by the chapter (generating model, one scale); the coupling is not declared.
- **07-M5** (R4, C10) `07:669-671` -- "Everywhere in this book `ctx$index` is built from known marker effects" is false for every chapter that uses `ctx_from_pools()` (`R/09_reference.R:64-68` copies the noisy `sim$index`). Scope it.
- **07-M6** (C9; owed 01-C10) `07:88-90` -- identity in state "with no base population", where 01 (`01:317-347`) says unrelated lines sit at a floor set by the panel's base frequencies and 07 itself uses that floor at `07:983-985` (N_s in [1/2, 1]).
- **07-M7** (R9, X8, P5) (i) `07:1010-1012` "an O(Nn) pass per evaluation ... (not timed here)": `cost_per_eval.csv` carries A-NE rows (e.g. 416.99 us at N = 625, n = 50; 69,450 us at N = 10,000, n = 1,000; read) and the live `tbl-choosing-live-cost` has an ANE row; only the benchmark scale has none. (ii) `07:300-310` "the line route is cheaper than the matrix route only when n is large": the file does support it at fixed N (n = 50 against 200 at N = 2,500 and N = 625), but the two points quoted differ in N and n, and the n = 50 "slower" case is 6.9 against 10.0 us, about one timer step of the file, which the chapter's own caption (`07:260-261`) says is not an ordering.
- **07-M8** (R15, P9) (i) `07:28-31`, `07:983-984` "three at validation" counts status number, which item 5 says adds no information and is free; A-NE is then offered as a further item on the returned plan. (ii) `07:1051-1053` "these diverge, and a plan optimal on one is not optimal on the other" is unscoped; 05 (`05:1115-1135`, read) finds, at one scale for the max-diversity plan read on the full panel, a measurable divergence (the covariance) and no measurable drift excess over random sampling.
- **07-M9** (C8, C11, C12, C13, B6) notation and pointers: the index weight is written $w$ in the formula and $\omega$ beside it, and "written `w` in @sec-combinatorial" is wrong for the mathematics of 10 (`07:495-498`); scale names "benchmark / book / production scale" differ from 10's names for the same two rows of `search_benchmark.csv` and 05's reservation of "production"; forward pointers to @sec-ocs (`07:148`, `1016`, `1054`) and @sec-case-study (`07:926`) are not marked later; N_e,par appears in a second parameterisation (`07:949`) without citing `eq-catalogue-ne-par` and the identity sum k = 2n; `07:1042-1044` says @sec-plant-literature reports matrix choice "changing allele-frequency trajectories", where 11 (`11:545-575`) lists differences in inbreeding, variability, IBD accuracy and a mate-allocation result and says the records do not rank the matrices.
- **07-M10** (R3, C7; form, owed to editor, content loss) `07:368` -- the line begins `(@sec-genomic-era) `; Pandoc reads it as an example-list marker (confirmed here: `pandoc -f markdown -t native` on `07:366-370` gives `OrderedList (1, Decimal, Period)` ... and the published `docs/07-choosing-metrics.html:1161` has `<li>are not among them ...`). The citation disappears and the sentence breaks.
- **07-M11** (R13 remainder, B7, X7 part) prose: revision-log and first-person language in published text (`07:357-360`, `386`, `394`, `656-662`); hand-typed values that the chunks could compute (`07:382-383` 1.47 and 26.19, `07:906-907` 4.129 %, `07:416` R^2 about 0.73, `07:817` "this value is negative": all reproduce, none live); status number has no source key (06 owns, `caballero2000`/`lacy1989` exist in the bib).
- **07-M12** (C4 redundancy part, C14, R7) Finding 4 (`07:534-662`) is developed in full again at `10:811-940` (same file, same table, same sentences); 07 declares itself a preview and 10 declares it defines the restrictions once. And 07 never cites 04b (`@sec-backcross`) for what the alpha budget does and does not charge for converted lines. Redundancy is non-blocking; the content of the restrictions is under 07-D5.

## DISPOSITIONS

### R (audit)
| ID | Disposition |
|---|---|
| 07-R1 | required fix -> 07-D6 |
| 07-R2 | required fix -> 07-D1 |
| 07-R3 | non-blocking in itself, content fix owed to editor -> 07-M10 |
| 07-R4 | non-blocking -> 07-M5 |
| 07-R5 | required fix -> 07-D2 |
| 07-R6 | required fix of 07's text -> 07-D5; the package behaviour (`sel_de_fast` does not enforce `ne_par_min`, `pool_tol` vacuous) is 10b-D6, Owed, does not block |
| 07-R7 | owed, non-blocking; owner 10 (it owns the `max_use` definition), a clause in 07 acceptable -> 07-M12 |
| 07-E8 | carried, render batch (Typst widths); not judged |
| 07-R8 | required fix -> 07-D4 (graded D, not M: contradicts 10b on a measured number) |
| 07-R9 | non-blocking -> 07-M7 |
| 07-R10 | non-blocking -> 07-M2 (and context for 07-D7) |
| 07-R11 | required fix -> 07-D7 |
| 07-R12 | non-blocking -> 07-M4 |
| 07-R13 | first bullet required -> 07-D3; the rest non-blocking -> 07-M11 |
| 07-R14 | non-blocking, no ID: the cached identity table is declared as such (`07:156-169`, caption `07:174`); `ref_alleles_fixed` exists in `R/09_reference.R:132` (so the "literal oracle" for the bitset is plausible, not shown wrong); no test of `alleles_retained_fast` under `tests/testthat` (grep empty), already Owed by 06 |
| 07-R15 | non-blocking -> 07-M8 |
| 07-N1 | form, editor |

### B (refs)
| ID | Disposition |
|---|---|
| 07-B1 | required fix -> 07-D2 (WRONG upheld) |
| 07-B2 | non-blocking, not decisive: the chapter does not attribute the 2n/(2n-1) factor to Nei 1973; listed under NOT VERIFIED |
| 07-B3, B4, B5 | OK, nothing owed |
| 07-B6 | non-blocking -> 07-M9 |
| 07-B7 | non-blocking -> 07-M11 (06 owns the citation) |
| 07-B8 | not a reference issue |

### C (continuity)
| ID | Disposition |
|---|---|
| 07-C1 (H, owner 07) | required fix -> 07-D1; not waived |
| 07-C2 | required fix -> 07-D6 |
| 07-C3 | required fix -> 07-D2 |
| 07-C4 | pool-balance part required -> 07-D5; redundancy part non-blocking -> 07-M12 |
| 07-C5 | required fix -> 07-D5 |
| 07-C6 | non-blocking -> 07-M3 |
| 07-C7 | non-blocking, content fix -> 07-M10 |
| 07-C8 | non-blocking -> 07-M9 |
| 07-C9 | non-blocking -> 07-M6 |
| 07-C10 | non-blocking -> 07-M5 |
| 07-C11, C12, C13 | non-blocking -> 07-M9 (C12's unsupported sentence is 07-D3) |
| 07-C14 | owed, non-blocking -> 07-M12 |
| Owed outward (to 10, 90, 92, 11, 12, 08b) | not 07's text; `90:161-164` (F_BN written F_ST) is already Owed H to 90 and does not block here |

### X (nature-reviewer, advisory)
| ID | Ruling |
|---|---|
| 07-X1 | DISMISSED as blocking: already a declared limit. The setting-unrecorded status of the redundancy file, the inference 12,000 = 2m and "re-run on real genotypes before treating the recommendation as final" are declared at `07:66-77`, `07:355-364`, `07:522-532`, `07:934-936`. What is not declared (the count, the threshold, the components) is 07-D7. |
| 07-X2 | UPHELD IN PART -> 07-D7 (threshold, no uncertainty, components) and 07-M1 (heading); the demand for within-strategy residual fractions with bootstrap intervals is dismissed: the chapter scopes the statistics to the mix (`07:370-378`) |
| 07-X3 | UPHELD -> 07-D3 |
| 07-X4 | DISMISSED: Finding 4 is declared a preview, "one setup", three seeds, no interval, neither arm `sel_de()`, `NP` unrecorded, decoder satisfies the cap by construction (`07:534-541`, `606-662`, `960-964`); the part that is not declared (what the code and table claim) is 07-D4, 07-D5 |
| 07-X5 | UPHELD, graded non-disqualifying -> 07-M4 (the generator is described exactly and the conclusion scoped to it) |
| 07-X6 | UPHELD -> 07-M2 |
| 07-X7 | DISMISSED as a failure: seeds are set before each draw and no random draw follows `predicted()`; B = 400 against 2000 is stated at `07:906`; the 20 to 60 seed extension is disclosed with its reason (`07:834-835`, `891-892`). Hard-coded numbers go to 07-M11 |
| 07-X8 | UPHELD IN PART -> 07-M7 (the file supports the claim at fixed N; the quoted points confound N and n) |
| 07-X9 | DISMISSED: the two columns without producer, the thirty replicates and the cached status are declared (`07:156-169`) and the caption says cached external data |
| 07-X10 | DISMISSED: the f^L / centred-matrix caveat exists (`07:1040-1049`); a different position adds nothing the criteria require |
| X minor checklist | revision-log language -> 07-M11; the others are form or wording, not judged (e.g. R^2 = 1 - 0.52^2 is the R^2 of the quadratic fit the chunk runs, 0.730, so the sentence is correct) |

### P (panel, advisory)
| ID | Ruling |
|---|---|
| 07-P1 | UPHELD -> 07-D7(a); identity verified to 1.0e-15 |
| 07-P2 | DISMISSED as disqualifying: the chapter says the residual criterion is "a necessary condition ... not a sufficient one" (`07:454-457`) and gives the reason for the choice (`07:975-977`); that the table's Role column reads as an outcome is covered by the declared scope at `07:934-936` |
| 07-P3 | UPHELD -> 07-M2 |
| 07-P4 | UPHELD -> 07-M1 (heading) and 07-D7(b) (threshold) |
| 07-P5 | UPHELD IN PART -> 07-M7 (alt-text hours are form, editor) |
| 07-P6 | UPHELD -> 07-M4 |
| 07-P7 | DISMISSED: each of the three mechanisms is labelled untested and none is used downstream (`07:810-812`, `822-825`, `898-899`); no winner is chosen among comparisons |
| 07-P8 | UPHELD -> 07-D4 |
| 07-P9 | UPHELD -> 07-M8 |
| 07-P10 | DISMISSED: the table caption says "cached external data" (`07:174`); the chapter declares what the tolerance is asserted on |

## WHAT WAS VERIFIED

- Finding 1 algebra (`eq-collapse-f`, `eq-collapse-theta`, w_a = k_a/(2n)) re-derived by hand; the live chunks pass in a scratch knit.
- Scratch knit of a copy of the qmd (`h07v/book/ch.Rmd`, installed `hybdiv`, `knitr::knit`, 5 s, no Quarto): no error, every `stopifnot()` passes; Finding 5 table reproduces (truncation alpha 4.12, 4.16, 3.96, 3.79 % under correlated error; realised 1.9919 -> 0.9163; greedy independent alpha -0.0066 at r = 0.5).
- `metric_redundancy.csv` (`v1.R`): theta = 0.25 wA + 0.25 wB + 0.5 between, max deviation 9.99e-16 over 621 rows; residual fractions 0.653, 0.556, 0.523, 0.521, 0.503, 0.391, 0.373, 0.364, 0.352, 0.250; 9 of 10 at least 0.35 (6 of 7 without the three components); bootstrap (500, seed 1) count 5-9; band 399 = 293/67/27/12, strategy ranges of N_e,par and alleles; rho(theta, N_e,par) in band -0.74; cached greedy `w` direction (mean index 2.29 at w = 0, -0.14 at w = 1).
- `cost_per_eval.csv` (`v4.R`): matrix against line route by (N, n); A-NE rows present; f_matrix_GB.
- Timing (`v3.R`): line-encoded fitness 98.6 us, hybrid-key 71.2 us, `fast_theta` 9.6 us, `decode_lines` 87.3 us (N = 3600, L = 120, n = 50, synthetic pools, one run).
- Drop-in chunk (`v2.R`), seeds 1 and 2: N_e,par 40.98 and 41.67 against floor 50; max use 6; share_A 0.5.
- `de_constraints.csv`: pool_imbalance 0 in 9 rows; line-arm loss 0.4974, 0.4172, 0.4280 against 0.5; line-arm N_e,par 50.25, 50.00, 50.00.
- Pandoc native parse of `07:366-370`: example-list marker; `docs/07-choosing-metrics.html:1161`.
- Text of 06 (`06:515-535`, `1225-1252`), 05 (`05:1115-1135`), 09 (`09:665-682`), 10 (`10:120-140`, `770-800`), 10b (`10b:374`), `R/12_search.R:262-300`, `R/04_fast_metrics.R:395-430` read; 07's statements checked against them.

## NOT VERIFIED

- Rendered HTML/Typst, Typst widths of `tbl-choosing-recommendation` and `tbl-choosing-accuracy` (07-E8), `_freeze` and `docs/` beyond the one grep above.
- The cached external files have no producer: cost, redundancy, DE and identity (declared in the chapter); the statement that the cached `eff_dim` is the uncentred ratio is an inference of the chapter.
- Nei (1973) at page level (07-B2, source unreachable); `search_benchmark.csv` not regenerated (15 min); Gomez-Romano 2016 read through the refs report and 09 only, not re-read.
- Drop-in runs 3 and 4 and the package-level 10b measurement not re-run; the two runs here agree with the audit's four.
- The conditional residual fractions of R11 (theta and N_e,par together) and the A-NE assembly from f^L (R9) not recomputed here.
- Whole-suite `devtools::test()`, `R CMD check`.

REJECTED: 07-D1, 07-D2, 07-D3, 07-D4, 07-D5, 07-D6, 07-D7 (disqualifying, must be fixed); 07-M1 to 07-M11 to be fixed with them, 07-M12 owed non-blocking.
