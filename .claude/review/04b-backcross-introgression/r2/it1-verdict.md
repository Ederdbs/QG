# 04b-backcross-introgression -- round 2, iteration 1, verdict

Chapter: `book/04b-backcross-introgression.qmd` (1215 lines, unchanged in the working tree).
Inputs read: it1-audit (R1-R7), it1-refs (B1-B4), it1-continuity (C1-C14), it1-nature (X1-X45), it1-panel (P1-P17), THREAD (searched), the chapter, `R/08_mabc.R`, `inst/scripts/run_mabc.R`, the six `book/data/mabc_*.csv`, `book/04-population-sizing.qmd` (lines cited by C1). Round-1 reports were not read. Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch04b/v1/` (`a.R`, `b.R`, `c2.R`, `d.R`). `run_mabc.R` was not run; every simulation below uses package functions (`run_bc_program`, `make_shared_ibd`, `drag_total`, `cp_lo`, `cp_hi`) with the paired-cell recipe of `run_mabc.R:231-252`.

VERDICT: REJECTED

PREVIOUS IDS (re-review only)
- Not applicable: iteration 1 of round 2.

## DISQUALIFYING FAILURES

- **04b-D1 [criterion 5, 1, 3] The drag criterion is described as "30 cM per gene" and computed as a pooled ceiling of 30 x k cM on summed drag.** 04b:42 (cap of fig-bc-index), 04b:49 (cap of fig-bc-policies), 04b:207-208 ("the ceiling of 30 cM per gene is 6 cells"), 04b:489 and 04b:634 (axis labels), 04b:983-984; `R/08_mabc.R:40` (roxygen "ceiling in cM **per gene**") against `R/08_mabc.R:570` (`dmax <- opt$drag_per_gene * k`, `ok$drag <= dmax`, `drag` = `drag_total`, the union over targets) and `inst/scripts/run_mabc.R:151-162`. Verified (a). The computed criterion equals "mean drag per gene <= 30 cM"; it lets one gene carry 100 cM if the others are near the 5 cM floor. A reader who takes the stated words as a ceiling on each gene is misled, and the effect on the headline is large: rec_drag, k = 4, s = 0.60, N = 400, paired recipe, 300 replicates, seed 777400 (my run): P(pooled drag <= 120 and IBD >= 0.90) = 0.987, which reproduces the cached paired cell (0.987 [0.978, 0.993]); P(max over genes of per-gene drag <= 30 and IBD >= 0.90) = 0.500 [0.442, 0.558]. At N = 1000: pooled 1.000, per-gene maximum 0.847 [0.80, 0.89]. Under rec_bg the same cells are 0.777 vs 0.193 (N = 400) and 0.883 vs 0.280 (N = 1000). So under the per-gene-maximum reading neither index reaches 0.95 at 1000 plants and "four genes certified at N = 400" is false; under the pooled reading it is true. The chapter nowhere says which it is. At k = 1 the two coincide and the 1-gene curves of fig-bc-policies sit on the 5 cM lattice floor (drag 5.0-5.4 cM from N = 60), which hides the difference. (X1, P3; R1-M1 of the nature report.)

- **04b-D2 [criterion 5] Contradiction with chapter 04 as revised in round 2.** 04b:1071-1073 ("of which the diversity retained saturates earlier than recovery of a homozygote at several loci") asserts an ordering that 04:62-67 and 04:1008-1017 withdraw ("does not rank diversity against recovery by the N at which each 'saturates'"; N_90 of D moves with the grid start, 90 to 270). 04b:53-54 and 04b:1071 ("sized a segregating population for four objectives") also overstate what 04 does: only the recovery rows carry a plants-needed figure (04:55-60, 04:1105, 04:1362). The continuity report holds this open as H (C1); an open H rejects. The lesson at 04b:1077-1078 ("size for the objective that binds") is compatible with 04 once the ordering is removed. Also fix with it: C2 (04b:54-55 "the minor allele frequency" for 04's min(p, 1-p) of the worst region). (R1, C1, C2.)

- **04b-D3 [criterion 1, 4, 6] The alpha consequence at 04b:1186-1191 is stated as a result "limited to what was measured" and is false in general.** "Conversions inside the candidate set lower the GD of the set and of that reference alike: the budget does not charge their cost, it changes the level of both." Nothing in the chapter measures alpha, and alpha is a relative shortfall `(GD_ref - GD_S)/GD_ref` against a random-subset mean that holds conversions only in proportion to their share of the set (06 @eq-catalogue-alpha). Verified (my run, `c2.R`, seed 101, exploratory, one draw, the chapter's own conversion model, s = 0.60, 32 unrelated lines + 8 conversions, n = 8, 2000 random subsets): GD_ref = 0.422; alpha of the 8 conversions = 0.959; alpha of 8 unrelated lines = -0.033. A selection that concentrates on near-copies is charged almost fully; one that avoids them is credited. The sentence reads as "conversions are free under the alpha budget", which the computation contradicts. Also 04b:1187 "shortfall" (not relative) and the line-level vs hybrid-level step (C4: diagonal is 1 only for inbred lines; alpha in 09 is on hybrids). The second consequence (near-copies must be recognised before `max_use`) is labelled "not tested" and stands. (R2, C4, X8(d), X35, P13.)

- **04b-D4 [criterion 7] An uncited claim about practice carries the structure of the section.** 04b:278-281: "A conversion programme is usually written with three success conditions at BC3: ...". No source is named; the refcheck found none in the chapter (B1; candidate sources Hospital 2001 in the bib, Hospital 2005 Phil Trans R Soc B 360:1503, Frisch et al. 1999 Crop Sci 39:1295 were located by DOI but not read, so I cannot confirm any of them supports the sentence). (B1.)

- **04b-D5 [criterion 3 (simulation design; methods identifiable), 2] The comparator that carries the headline ("the wall was a property of the index") has an undeclared tuning parameter on which the result depends strongly.** 04b:467-470, 526-555, 559-594. `rec_bg` truncates to `opt$rec_keep = 0.25` of the foreground-positive plants before choosing on background (`R/08_mabc.R:55, 439`); the chapter never states 0.25, and `rec_keep` is not varied. Verified (my run, `d.R`, k = 4, s = 0.60, N = 400, same seed and recipe as the rec_drag cell, pooled criterion, 300 replicates): P(both) under rec_bg = 0.777 at rec_keep = 0.25, 0.933 at 0.10, 0.977 at 0.05, 0.980 at 0.02 (rec_drag 0.987). The index "family" runs continuously from rec_bg to rec_drag as the fraction shrinks; the statement that the wall belonged to the index is true of rec_bg at 0.25 and of nothing more general, and the reader cannot tell which. The `rec12` step is compared unpaired in one cell, with no dispersion (04b:587-592, disclosed). Needed: the parameter stated and the claim scoped to it. (X31, X33; also R3-M3.)

## NON-DISQUALIFYING OBSERVATIONS (record; five D already settle the verdict)

- **04b-M1 [index-conditional "binds" at s = 0; cheap runs available].** 04b:433-441, 551-555, 1079-1085 (R3, X20, P2). The chapter is honest that the s = 0 run is rec_drag only and that "a background-priority stage ... not run" (04b:437-439). But the inference sentences ("at s = 0 the IBD criterion binds", "the second criterion is added to the first") are written as properties of the problem, after the chapter has taught that the wall at s = 0.60 was a property of the index. Verified (b), my run `b.R`, s = 0, k = 4, uniform schedule, pooled criterion, 300 replicates, paired seeds, exploratory, one seed scheme. P(IBD >= 0.90) under rec_drag: 0.867 [0.823, 0.903] (N = 400), 0.880 [0.838, 0.915] (1000), 0.937 [0.903, 0.961] (2000), 0.940 [0.907, 0.964] (4000); under rec_bg 1.000 [0.988, 1] at all four. Joint criterion: rec_drag 0.850, 0.880, 0.937, 0.940; rec_bg 0.737, 0.887, 0.953, 0.997. The rec_drag P(IBD) is not a plateau that is proved (it rises 0.87 to 0.94 and the 4000 interval contains 0.95), so the audit's "probably does not exist" is too strong; but it is slow, and the ordering of the two indices reverses between N = 1000 (0.880 vs 0.887, equal) and N = 4000 (0.940 vs 0.997, about 4 s.e.). At 400 plants rec_drag leads the joint criterion (0.850 vs 0.737); at s = 0 neither the IBD nor the drag criterion "binds" independently of the index. The chapter's own table (rec_drag, s = 0, N = 400: P(IBD) about 0.82) is within MC error of my 0.867 (unpaired, 300 vs 500 replicates, z about 1.6). Also the drag segments are part of the donor dosage, so the two criteria are not separable (X2, P2): the panel's number "IBD about 0.87 at the ceiling" double counts the unselected dosage that already contains drag, and I did not verify it.
- **04b-M2 ["Recovering the elite is free"; IBD arithmetic; s unanchored].** 04b:331, 351-352, 15-16, 953-956 (P1, P8, P15, X2, X32). Cached `rpg` (realised recurrent-parent genome) at k = 4, rec_drag, s = 0.60 is 0.893-0.928 (N = 20-400), i.e. 7-11% donor genome, not shown; the target 0.90 is reached by identity at s = 0.60 unless genes are lost (the chapter says so at 04b:338-352). "Before a single background marker is scored" sits next to means obtained under rec_drag, which scores background as the tie-break. The k = 1..4 targets are the first k rows of one fixed table of four positions, so k is confounded with position (R/08_mabc.R:29-36), and the shared-tract mask (25 cM blocks, +/-10 cM forced non-shared around targets, exact realised s) is not described in the chapter (X10). No way to estimate s from markers is given.
- **04b-M3 [conversion-cost ratio: "measurement" is a derivation; comparator; realised dosage].** 04b:1095-1100, 1115-1116, 1162-1184 (X8 a-c, X21, X35, P5, C5, R1-M8). Verified (c). Algebra re-derived: ratio of GD = ratio of off-diagonal (1 - theta) because GD = (1 - 1/n)(1 - theta_off), and the expectation is 2D(1-D)(1-s) = 0.046875 (s = 0.60), 0.1171875 (s = 0), as the chapter says; the simulation reproduces its own formula. (i) The s-dependence is produced by the comparator: the donor shares by descent with the recurrent parent at s, while the 8 unrelated lines share with each other at 0. A comparator sharing at the same s would give (1-s)/2 in the denominator and the ratio 2D(1-D) = 0.117 at every s (algebra, not simulated). The comparator is declared (04b:1183-1184); the inferential "smaller the larger s" (04b:1179-1180) is then the model's asymmetry, not a finding about conversions. (ii) D = 1/16 is the unselected dosage and is declared "without selection"; the chapter's own rec_drag programmes at four genes have realised D = 1 - rpg = 0.072 (N = 400) to 0.092 (N = 80), from the cached `mabc_uniform.csv` column `rpg`. With those, 2D(1-D)(1-s) = 0.054-0.067 (s = 0.60) and 2D(1-D) = 0.134-0.167 (s = 0); 0.047 and 0.117 are lower figures than the main body's programmes give. The inference "a small fraction" survives. (iii) "nearly identical everywhere except at the target" (04b:1177-1178) is not measured: no target loci enter theta in this model. (iv) `index.qmd:134-136` says @sec-backcross "measures that ratio"; it must follow the relabelling.
- **04b-M4 [criteria evaluated at BC3, not on the fixed line; plants vs DH lines; staggered scheme].** 04b:48, 740-819, 960-961 (X4, X40, X23, P4, P9, R5). Fixation counts (1610 BC3F2 plants, 99 DH lines at k = 4; I recomputed 1610 and 99, 401 and 99) size the target genotype only; drag and IBD of the fixed product are not measured, and no total budget is given although the chapter calls itself decision-relevant. "Plants" and "DH lines" are not like units (no DH efficiency). The staggered scheme sizes both stages at P = 0.95, so the chain succeeds with about 0.90; at sqrt(0.95) per stage `n_for_count` gives 459 and 113 (I recomputed); the ratio against 1610 survives (572), the wording "of hundreds" is generous, and the scheme is analytic only. This limit is not listed in 04b:958-1037.
- **04b-M5 [direction of the interference bias; "single lineage understates"; "used to decide field area"].** 04b:960-981, 992-996 (X7, X22, P6, P12). The argument for "every population size quoted for close-in trimming is a lower bound" concerns a double recombinant in two adjacent 5 cM flanks in one meiosis; the operative criterion is pooled drag across three meioses, which can trim one flank per generation. The direction for the sizes actually reported is not established ("by how much was not computed" is honest; the direction is asserted). "Understates achievable progress" depends on the plant-budget rule, which is not modelled. Not verified by me (needs a gamma-renewal sampler).
- **04b-M6 [allocation recheck: multiplicity and mechanism].** 04b:692-731 (X6, X25, P7). z recomputed from the CSV: 1.64 (top two, not separated), 3.86 (rec_drag, third-lowest vs second-lowest), 1.40 (rec_bg), as stated. The pairs were chosen after seeing the order; their number is not declared; the opening of the mechanism paragraph reads "The inference is" while the text says only "consistent with".
- **04b-M7 [what rests on which cached table].** 04b:914-934, 20-32 (X5, X24, X42, X11, R1-M5). `mabc_uniform.csv`, `mabc_allocation.csv`, `mabc_bcnf2.csv` and the two PNGs are from the predecessor driver, not re-diffed; the audit's plausibility checks passed (replicate counts equal `reps_for_N()`, 12 overlapping cells consistent, BC3F2 z-scores mean -0.23 sd 1.00); the paired tables were reproduced to 4e-13. The chapter discloses all this. What is missing is which prose statements depend on which table ("recovery is free" at k = 4 rests on the uniform scan; the paired tables independently give ibd 0.953-0.962 at k = 4). Provenance is labelled; this is a gap of mapping, not of honesty.
- **04b-M8 ["free in plants"; "wall"; genotyping].** 04b:49, 549-553, 593-594 (X3, X19, P16). `rec_drag` evaluates `drag_total` on the whole target-chromosome haplotype (error-free), whereas the text says the flanking markers suffice. rec_bg under the pooled criterion rises to 0.764 at N = 400 (cached) and 0.883 at N = 1000 (my run, rec_keep = 0.25), with no scan beyond 400 in the cached data: the data show a shift in required N, not a ceiling below 0.95, so "wall" is rhetoric. "Both changes are free in plants" follows a paragraph saying the first is unresolved.
- **04b-M9 [notation].** C6 (owner 90, Owed): d, q, r, P, unsubscripted theta/GD against 90:468-503; C7 (04b: n used for replicates, 04b:693-695); C13 (04b:972 "r^2"); X16, X36.
- **04b-M10 [stale or loose internal items].** C2 (merged into D2), C3 (04b:760-762, 1010-1013: "understated what the simulated cross needed at k = 5" without scope: one distorter configuration, mean over locus sets, closed form 186 vs 270, neutral eq-sizing-n95 elsewhere), C8 (04b:70-72: A2 claimed for a line "fixed by selfing" while the diagram stops at BC3F3), C9 (04b:76-80: A7 listed as "not used" and as "holds" in one sentence), C10 (04b:965-967 Falque at full-text strength, 04:150-155 at abstract level; the refcheck now has the full text: both are right, align the evidence-level wording), C11 and B3 (04b:197-199 "page-level attribution not verified" is out of date: Haldane eq. 3, p. 304, verified by the refcheck on the archive.org scan; 04:148-150 states the formula without caveat; give the caveat once), B2 (04 "four-fold" Lee 2002: the abstract gives a baseline), C12/X44/R3-m9 (04b:870 "the programme above": seed 7 vs seeds 5/6), R4 (04b:568 fig-alt "is lowest/highest under rec_drag": false at k = 3, N = 20: drag 116.5 vs 114.2 cM, p 0.263 vs 0.267; ties at k = 1), R7 (04b:229 "exact equality": `test-mabc.R:107` uses `expect_equal`, default tolerance; the 0.02 is exercised at seed 15 only).
- **04b-M11 [prose economy].** Repair history, verification status and build notes inside the argument and in captions: 04b:197-199, 443-452, 1016-1018, 1027-1029, 1039-1067, 48 (X9, X27, X30, X39, X41, P17). Clarity criterion.

Accumulation: M1-M11 are more than three non-disqualifying failures; they reject on their own as well.

## RULING ON EVERY X AND P ID

| ID | Ruling | Mine / reason |
|---|---|---|
| X1 | upheld | D1 |
| X2 | upheld | M1, M2 (operating point, rpg, fixed positions, mask); sensitivity grids optional |
| X3 | upheld in part | M8 (genotyping, "free"); the comparator point goes to D5; "optimiser vs rule that ignores it" is a framing the chapter already carries |
| X4 | upheld | M4 |
| X5 | upheld in part | M7 (mapping of statements to tables); regeneration not required |
| X6 | upheld | M6 |
| X7 | upheld in part | M5 (direction claim, decision-use sentence); "sizes cannot be used" dismissed, the chapter says they are conditional |
| X8 | upheld | D3 (d: alpha), M3 (a-c); (e) pedigree-vs-marker callout dismissed: it cites @sec-hp-ibd, @sec-coancestry, not claimed shown here |
| X9 | upheld | M11 |
| X10 | upheld | M2 (mask description) |
| X11 | dismissed | audit: 85 points, interior z mean -0.23, sd 1.00, max 2.25; caption states s.e. and "no interval drawn"; the typed n_rep is disclosed and asserted (M7) |
| X12 | dismissed | both tables labelled "one replicate: illustrative, no dispersion"; no claim rests on them; wording at 04b:870 goes to M10 |
| X13 | dismissed | declared "not evidence under the drag-priority index" (04b:43, 599-605); keeping the figure is an editorial call (counts under M11 only) |
| X14 | dismissed | the chapter claims no novelty against the literature; the defect corrected is that of "the first version of this simulator" (04b:446-450). The practice claim that lacks a source is D4 |
| X15 | dismissed | form; the prose reports the 200-draw mean and s.d. and the caption says "one draw" |
| X16 | upheld | M9 |
| X17 | dismissed | as X14: scoped to the book's simulator and to s = 0.60; no field-level claim is made |
| X18 | dismissed as separate failure | lattice/error-free direction is declared and circumscribed (04b:203-206, 988-990, 998); folded into M8 (genotype data needed) and M5 |
| X19 | upheld | M8 ("wall"); my run: rec_bg 0.883 at N = 1000, still rising |
| X20 | upheld | M1 |
| X21 | upheld | M3 |
| X22 | upheld | M5 |
| X23 | upheld | M4 |
| X24 | upheld in part | M7 |
| X25 | upheld | M6 |
| X26 | dismissed | as X13 |
| X27 | upheld | M11 |
| X28 | dismissed | the opening states the assumption bookkeeping the book requires; the internal inconsistency in it is C9 (M10) |
| X29 | upheld, minor | no rationale for n_keep = 3; place with M2 (design inputs). Non-decisive |
| X30 | upheld | M11 |
| X31 | upheld | D5 (rec_keep) ; the definitions-after-results ordering is prose (M11) |
| X32 | upheld | M2 |
| X33 | upheld | D5 |
| X34 | dismissed | simulator is checked against binomial p_lost (audit: all |z| < 1) and against `expected_ibd`/`expected_drag` in `test-mabc.R` (52 pass); the chapter says the sizes are conditional. The directional "lower bound" claim is M5 |
| X35 | upheld | D3 (alpha), M3 ("except at the target") |
| X36 | upheld | M9 |
| X37 | dismissed | "certified" is defined inline (04b:536 "Clopper-Pearson lower bound at or above P"); common random numbers is defined at 04b:472 and 865 |
| X38 | dismissed | as X13 |
| X39 | upheld | M11 |
| X40 | upheld | M4 |
| X41 | upheld | M11 |
| X42 | upheld | M7 |
| X43 | dismissed | a take-home sentence is style; not a content failure |
| X44 | upheld | M10 |
| X45 | dismissed | P_same is correct (Poisson, P(0)/P(even); `p_same_segment` agrees, 0.980328 at 20 cM) and the chapter says no reported number uses it |
| P1 | upheld | M2 |
| P2 | upheld | M1 (index-conditional; coupling is structural; the panel's 0.87 figure unverified) |
| P3 | upheld | D1 |
| P4 | upheld | M4 |
| P5 | upheld | M3 |
| P6 | upheld | M5 |
| P7 | upheld | M6 |
| P8 | upheld | M2 |
| P9 | upheld | M4 |
| P10 | dismissed | as X13 |
| P11 | dismissed | the chapter says (04b:541) that the grid does not locate the smallest certifying N between 250 and 400; the panel's reading equals the chapter's |
| P12 | upheld in part | M5 |
| P13 | upheld | D3 |
| P14 | dismissed | as X45 (single meiosis is the stated setting) |
| P15 | upheld | M2 |
| P16 | upheld | M8 |
| P17 | upheld | M11 |

Audit and refcheck items: R1 -> D2; R2 -> D3; R3 -> M1; R4 -> M10; R5 -> M4; R6 -> programmer hygiene (not a content finding); R7 -> M10; B1 -> D4; B2, B3 -> M10; B4 -> not a defect (declared deduction, 04b:1020-1029). C1 -> D2; C2 -> D2/M10; C3, C8, C9, C10, C11, C12, C13 -> M10; C4 -> D3 and M3; C5 -> M3; C6 -> M9 (owner 90); C7 -> M9; C14 -> no finding (pointer owed to 11).

## FINAL LIST OF OPEN IDs

Owner 04b (writer): D1, D2, D3, D4, D5, M1-M8, M9 (local part: d, n, r^2 declared at use), M10, M11.
Owner 04 (earlier, fixable now): B2 and C11 (give the Haldane caveat once; narrow the "four-fold" remark per the abstract); no other 04 item. `book/04-population-sizing.qmd` is the source of truth for D2, so 04b must follow it.
Owner index (earlier, fixable now): `index.qmd:134-136` follows the relabelling of M3 ("measures that ratio" -> derived and checked; the near-copy sentence stays) and the quoted figure follows realised dosage if the writer changes it.
Owner programmer: `R/08_mabc.R:40` roxygen and the regenerated `man/` page for `mabc_opt` (per-gene wording against `drag_per_gene * k`); `inst/scripts/run_mabc.R:389, 408, 921` text ("per gene", "not even 400 plants reach 95%"), which is stale for rec_drag (text of a driver report, no CSV changes); R6 (git rm of the ` 2` duplicates for 04b in the render batch); `make_downloads.R`, re-execution and the full render after the writer's edits; `docs/` and `_freeze` as usual.
Owed (later chapters): C6 -> 90 (d, q, r, P, theta_S entries in the notation note); C14 -> 11 (pointer to @sec-bc-connects, not an error). Nothing owed by 04b to a later chapter beyond these.

## FIX TYPE, finding by finding (text narrowing vs new computation)

| ID | Fix |
|---|---|
| D1 | TEXT: relabel as a pooled ceiling of 30 x k cM on summed drag (equivalently mean drag per gene <= 30 cM), say that a gene may exceed 30 cM, say that k = 1 coincides. A live chunk with its own `set.seed` (my `a.R`, 300 replicates, about 5 s per cell) may add the per-gene-maximum P(both) as a second criterion; not required. No cached CSV needs regeneration. |
| D2 | TEXT only. |
| D3 | TEXT only (delete the sentence or state it as unmeasured and conditional on composition; state line-level). A live chunk (my `c2.R`, a few seconds) is optional. |
| D4 | TEXT only (state the three conditions as this chapter's own, or cite after the refcheck confirms a source). |
| D5 | TEXT: state `mabc_opt$rec_keep` inline and scope "the wall" to it. Optional live chunk with its own `set.seed` (my `d.R`) for the sensitivity. |
| M1 | TEXT narrowing (name rec_drag in the inference sentences; say the ordering at s = 0 is not established). My runs can be put in a live chunk (extend `s0_grid` with rec_bg and N up to 4000; about 1 min). |
| M2 | TEXT, using the cached `rpg` column; describe the nested targets and the mask. |
| M3 | TEXT (relabel; comparator; realised D from cached `rpg`). |
| M4, M5, M6, M7, M8, M9, M10, M11 | TEXT. |

## WHAT NEEDS THE USER'S PERMISSION

Nothing is required. No upheld finding needs the cached `mabc_*.csv` regenerated through `inst/scripts/run_mabc.R`. The following are optional, would need that permission, and are not asked for by this verdict: (i) a full re-run of the driver to diff `mabc_uniform.csv`, `mabc_allocation.csv`, `mabc_bcnf2.csv` and the two PNGs (X5, M7; the text mapping of statements to tables removes the need); (ii) a per-gene-maximum column in the paired tables (D1; the live-chunk route avoids it); (iii) a finer grid, an interference sampler or multi-plant advance (X7, X18; engine features, outside this chapter's remit; the text narrowing M5 suffices).

## WHAT WAS VERIFIED

- (a) Criterion definition: `R/08_mabc.R:570` `dmax <- opt$drag_per_gene * k`, `drag = drag_total` (union); my paired recipe `a.R` (rec_drag, k = 4, s = 0.60, 300 replicates, seed 777400 + N): pooled P(both) 0.923 / 0.987 / 1.000 and per-gene-max 0.380 / 0.500 / 0.847 at N = 250 / 400 / 1000; rec_bg 0.653 / 0.777 / 0.883 vs 0.117 / 0.193 / 0.280. Intervals: 150/300 -> [0.442, 0.558]; 254/300 -> [0.801, 0.886]. The cached paired cell at N = 400 reproduced (0.987).
- (b) s = 0 (`b.R`, seeds 555000 + N, 300 replicates, paired): the P(IBD) and joint-criterion values quoted in M1; rec_drag P(IBD) rises 0.867 -> 0.940 over N = 400-4000 and does not reach 0.95; rec_bg P(IBD) = 1.000; joint-criterion ordering reverses between 1000 and 4000.
- (c) `d.R` and the cached CSV: realised D = 1 - rpg = 0.072-0.107 under rec_drag, k = 4, s = 0.60 (N = 20-400), giving ratios 0.054-0.067 at N >= 80 and 0.134-0.167 at s = 0; unselected values 0.046875 and 0.1171875 recomputed. The comparator-sharing algebra was derived line by line, not simulated.
- `c2.R` (seed 101): alpha of conversions 0.959, of unrelated lines -0.033, GD_ref 0.422.
- `d.R`: rec_bg at rec_keep 0.25 / 0.10 / 0.05 / 0.02 = 0.777 / 0.933 / 0.977 / 0.980 (k = 4, N = 400).
- `sizing_table(4, 5, .95, 3)`: 47 / 1006 / 766 / 1610 / 99; `(1 - (15/16)^47)^3 = 0.8623775`, 64 plants per generation for 0.95 over three; staggered 401 and 99 (459 and 113 at sqrt(0.95)); `p_same_segment(20)` = 0.980328 = exp(-L)/((1 + exp(-2L))/2).
- From the cached CSVs: z = 1.638 (top two rec_drag schedules), 3.856 (rec_drag 3rd vs 2nd lowest), 1.404 (rec_bg), as the chapter states; 3 of 44 uniform-scan cells (rec_drag, s = 0.60, BC3) with P(IBD) < 0.95.
- Read: 04:62-67, 04:1008-1017 against 04b:53-54, 1071-1073 (D2); `index.qmd:125-140`; the chapter in full, including all computed prose and assertions (the audit knitted the chapter: every `stopifnot` passes and `devtools::test(filter = "mabc")` gives 52 passes; I did not repeat that).
- Taken from the audit and not repeated by me: bit-for-bit match of four paired cells (<= 4e-13), plausibility checks of the three predecessor tables, the junction-count figures of 04, the sizing exhaustive search.

## NOT VERIFIED

- Whether any of Hospital 2005, Frisch et al. 1999 supports the three-conditions sentence (D4): located by DOI by the refcheck, not read by anyone.
- The Hospital 2001 scope sentence (04b:733-738), Lu 2002 and Holding 2008: abstract level only (refcheck); non-decisive, the chapter hedges them.
- The direction of the interference effect on the reported sizes (M5) and of the 5 cM lattice effect on drag: needs a gamma-renewal sampler and a finer-grid run; not run.
- The chapter's live `tbl-bc-s0` and `tbl-bc-conversion-cost` outputs: not re-run by me (my own s = 0 runs use other seeds); the audit reports the knit identical to the frozen values.
- The panel's arithmetic of IBD at the drag ceiling at s = 0 (M1): not reproduced and, as stated, partly double counts.
- That `rec_drag` is the best index at s = 0.60 against combined or minimax indices (X3, X17, R2-M4): not run; the chapter does not claim it.
- Per-gene-maximum results above are 300-replicate, single-seed, exploratory; they establish that the criteria differ materially, not the size of the gap to two digits.
