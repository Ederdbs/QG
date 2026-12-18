# External advisory panel, round 2, iteration 1 -- book/04-population-sizing.qmd

Skill: academic-paper-reviewer v1.11.1, mode `methodology-focus` (seats: Journal-Fit Reviewer `EIC` + Methodology Reviewer; panel of 2).
Material: `book/04-population-sizing.qmd` (1191 lines), `R/06_f2size.R`, cached `book/data/f2_results.csv`, `f2_multilocus.csv`, the frozen render `book/_freeze/04-population-sizing/execute-results/html.json` (its hash equals the md5 of the current .qmd, so the frozen output is the current text).
Record of earlier chapters: searched in `.claude/review/THREAD.md` only (entries 04, 04b); no other file under `.claude/review/` read.

## Assessment boundary

- This is a bounded review of ONE CHAPTER of a scientific book, not a journal paper. Journal-fit criteria (venue scope, novelty against a readership, article-type length) are not applied as defects; the Journal-Fit seat is used as a structural-coherence and positioning reader (`criteria_binding_unavailable`: no author-confirmed target, no venue named).
- The installed copy of the skill lacks `shared/`, `scripts/` and the sprint-contract files. These did NOT run: the sprint-contract two-call protocol (`check_sprint_contract.py`, `check_phase_conformance.py`, `check_panel_synthesis.py`), the typed panel-provenance artifact, the acronym check, the suggested-reference check, the reviewer claim check, the author letter and its checker, any cross-model track. The two seats ran as sequential role-separated passes in ONE context (not independent error processes), in the skill's standard-mode report format, with `NOT_CALIBRATED`.
- No external lookup was made, nothing was sent outside the machine. Citations (`references.bib`, Lee 2002, Falque 2009, Sedcole 1977 ...) were not checked; that is the refcheck's job.
- Computations were run in the scratchpad (`.../scratchpad/ch04/methpanel/a.R, b.R, c.R`), sourcing `R/06_f2size.R` and reading the cached CSVs; R was never run with `book/` as working directory; nothing in the repository was changed except this file.
- Reproducibility check: `f2_run_experiment(f2_opt)` re-run with the current `R/06_f2size.R` (R 4.6.2, 40 s) returns `all.equal(..., tolerance = 1e-8) == TRUE` for both `f2_results.csv` and `f2_multilocus.csv`. The cached grid is reproducible bit for bit. My own re-runs use fresh seeds and the same replicate counts as the cached rows.

## Coverage

| Part | Status |
|---|---|
| Intro, SA1-SA9 (lines 1-236) | read |
| Verification section, tbl-sizing-verify-het/-diversity/-expected-junctions/-verify-junctions/-verify-spacing (238-404) | read (code, caption, frozen output); junction identities partly re-derived |
| Results: tbl-sizing-ssd-grid, tbl-sizing-twin, tbl-sizing-bulk-vs-ssd, tbl-sizing-block-length, tbl-sizing-saturation, tbl-sizing-steps (406-934) | read, and re-tested (see concerns) |
| fig-sizing-ancestry (image) | read (image viewed) |
| fig-sizing-diversity, fig-sizing-multilocus (images) | caption, alt text and code read; image NOT viewed |
| Sizing the F1, tbl-sizing-f1 (936-1012) | read; formulas re-checked |
| Working numbers, tbl-sizing-working-numbers (1014-1072) | read |
| Bridge, tbl-sizing-bridge, tbl-sizing-bridge-subsets (1074-1183) | read; live chunk logic re-checked |
| Appendices | none |
| `R/06_f2size.R` (all) and cached CSVs | read / re-run |
| Bibliography entries | not read |
| `book/90-notation.qmd`, other chapters | not read, except searched lines of 04b/04c/05b cited below |

Nothing is listed `not readable`.

## Reviewer Configuration Cards (shown, not confirmed: the user chose to skip the card pause for this round)

Field analysis: primary discipline quantitative genetics / plant breeding (population sizing under selfing); secondary: simulation methodology, statistical estimation; paradigm quantitative, simulation study with analytic checks; methodology type statistical modelling / Monte Carlo experiment with cached grid; target tier `criteria_binding_unavailable` (field-general: a teaching-book chapter, a revised draft at pre-publication stage, with in-text self-review already done).

### Card #1 -- Journal-Fit Reviewer (source ID EIC)
**Identity**: senior plant-breeding methodologist with editorial experience in a quantitative-genetics series; names no venue.
**Review focus**: (1) check whether the chapter's stated central result [lines 42-45, 699-707] is the one its tables support; (2) check whether the opening promise ("how many plants?") [lines 15-21] is answered in the working numbers [lines 1014-1058]; (3) check how the chapter positions itself against A1-A8 and its sibling chapters [lines 23-30, 1074-1092].
**Will care about**: whether a reader can take a number from the chapter without reading the assumptions first.
**Possible blind spots**: simulator-level correctness.

### Card #2 -- Peer Reviewer 1, Methodology
**Identity**: statistician / simulation-study designer with population-genetic Monte Carlo experience (estimators, replication design, closed-form oracles).
**Review focus**: (1) check whether the saturation criterion [lines 703-712, 784-797] depends on the grid design; (2) check which factors are bundled in each scheme comparison [lines 160-182, 583-642]; (3) check whether averages over random locus sets answer the sizing question [lines 713-776, 849-876]; (4) check the F1 criterion [lines 1002-1012]; (5) check the bridge comparison's reference set [lines 1145-1162].
**Will care about**: whether each reported contrast isolates the factor it names.
**Possible blind spots**: field practice, cost.

### Card #3 -- Peer Reviewer 2, Domain (no seat run in methodology-focus mode)
**Identity**: maize quantitative geneticist, recombination and segregation distortion. **Review focus**: check the map and distorter inputs against maize literature [lines 60-133]; the claim that linkage drag is moved by intercrossing [lines 695-697] against the backcross chapter. **Blind spots**: statistics.

### Card #4 -- Peer Reviewer 3, Perspective (no seat run)
**Identity**: applied breeding-programme manager (field area, seed multiplication). **Review focus**: check what a programme would plant from the working numbers [lines 1014-1058]. **Blind spots**: simulator internals.

## Stakeholder Coverage
Seat: Card #4 (Peer Reviewer 3, Perspective), Review Focus item on who uses the working numbers. NOT dispatched in this mode.
Check: who is assumed to act on the working-numbers table [lines 1014-1058] (a breeder sizing field area), who bears the cost of plants, and whether any cost is stated [lines 1178-1183].
Competence basis: applied programme management. Gap: the Methodology and Journal-Fit seats cover this only as scope, not as a practitioner would.

---

# EIC report (Journal-Fit Reviewer pass)

**Overall recommendation**: Major Revision (chapter level: the structure and honesty are good; the headline contrast needs re-stating). **Confidence**: 4 (breeding methodology). **Calibration status**: `NOT_CALIBRATED`.

**Summary.** The chapter does what few simulation chapters do: it lists nine assumptions, verifies the neutral identities live, labels one contrast as exploratory (lines 631-639), and shows a 2-s.e. bracket that exposes that its own min(p, 1-p) saturation is not located (lines 878-886). Its framing, however, rests on a sentence the data do not support in the form written: "the objectives saturate at very different N" (lines 42-45, 699-707), which the methodology pass (04-P1) shows is an effect of how the grid was built for the diversity and worst-region rows. Two practical recommendations (intercrossing against drag, 04-P5/P6; the F1 minimum, 04-P4) are stronger than what was measured. Positioning against A1-A8 is careful but dense (04-P13).

**Strengths**
- S1. Assumption ledger SA1-SA9 with explicit "plausible, not measured" warning. Anchor: `text: callout at 148-158 "plausible, not measured"`. (Confidence 4)
- S2. Exploratory contrast declared as such, with the denominators. Anchor: `text: §Bulk, 631-639 "therefore exploratory"`. (4)

(The EIC seat's weaknesses are the ones carried by 04-P1, 04-P5, 04-P6, 04-P13 below; they are not repeated.)

---

# Methodology report (Peer Reviewer 1 pass)

**Overall recommendation**: Major Revision. **Confidence**: 4 (every Major below was re-computed from the cached CSVs or a fresh simulation, not argued). **Calibration status**: `NOT_CALIBRATED`.

**Summary.** The simulator is sound where it is tested (heterozygosity halving, E[D] = 1 - (1-H)/N within 4 s.e., all re-derived by me: Var(dose) = (1-H)/4 and the 1/N loss are correct) and the cached grid regenerates exactly. The weaknesses are in the inference layer built on it: one criterion that is an artefact of the grid, two comparisons that bundle factors, an average that hides the quantity a breeder needs, and a recommendation (F1 minimum) at a weak threshold. None invalidates the simulator; several change what the working-numbers table may say.

**Strengths**
- S1. Neutral identities verified against replicate means with a stated tolerance. Anchor: `table: tbl-sizing-verify-diversity, z column, |z| < 4 asserted at 321`.
- S2. The F1 monomorphic-loci formula is checked against an independent genotype-class enumeration (lines 981-993). Anchor: `text: "checked in the chunk against an enumeration of the parental genotype classes"`.
- S3. Recovery was replicated (20 populations per N) after noticing that a one-population first-crossing is biased low (lines 832-844). Anchor: `text: "the first crossing of a noisy curve is biased low"`.
- S4. Cached grid is reproducible (my re-run; see boundary).

## Weaknesses

### 04-P1: The N90 "saturation" of D and of min(p, 1-p) is set by the lowest grid size, not by the cross
**Severity**: Major (the highest priority of this report; it reaches the chapter's stated central result for two of its four objectives, and the claim survives only through the k-dependence of recovery) | **Evidence Anchor**: `text: §metrics saturate, 702-712 "smallest grid $N$ whose replicate mean has reached 90% of the gain from the smallest to the largest $N$ tested"` | **Confidence**: 5 (computed on the cached SSD rows and on the 1/N law)
Under the chapter's own identity E[D] = 1 - 0.875/N, the 90%-of-gain point satisfies 1/N <= 1/N_max + 0.1(1/N_min - 1/N_max), so for N_max >> N_min it is about 10 x N_min. The chapter discloses dependence on the upper end (lines 705-707) but not the lower end, and the 2-s.e. bracket (784-797) does not capture it because the end means themselves are the definition. Re-computed on the cached SSD means (N_max = 390): N90 of D is 90 for N_min = 10 (the book), 210 for N_min = 30, 270 for N_min = 50 and 270 for N_min = 70; N90 of min(p, 1-p) is 90, 170, 170, 210. With N_min = 50, D "saturates" at 270, the same N as the k = 5 recovery row (tbl-sizing-saturation, line 926). The contrast "diversity saturates early, recovery late" (04b:1071-1074 repeats it; working numbers row at 1034 and 1049-1051 use "N90 for D = 90") is therefore a statement about a grid starting at 10, while recovery N95 is an absolute criterion. What survives: the absolute-threshold rows (k = 3: 50; k = 5: 270; k = 8, 10: not reached) differ by an order of magnitude, which is the closed-form k-dependence. Remedy: define saturation on an absolute criterion common to all objectives (for D, an absolute tolerance such as 1 - D <= 0.01, whose crossing is read off the replicate means with a bracket), or drop the D/min(p) rows from the contrast and say so.

### 04-P2: "Under selection for P1 ancestry, the bulk retains the least diversity" confounds selection with resampling drift
**Severity**: Major | **Evidence Anchor**: `text: 618-620 "so the loss of P2 ancestry is built into the scheme"` | **Confidence**: 5 (fresh simulation, same replicate counts and map as the cached rows)
The bulk samples parents with replacement (`R/06_f2size.R:373`), which adds drift even with no selection; the chapter attributes the whole deficit to beta (613-621, heading at 583). Control run, bulk at beta = 0, 2 cM, distortion active (SSD and bulk beta = 6 from the cache): N = 10: D = 0.797 (s.e. 0.0095) against SSD 0.903 and bulk beta = 6 0.738, so 64% of the bulk-SSD gap is present at beta = 0; N = 30: 0.926 (0.0026) against 0.961 and 0.886, 47%; N = 110: 0.9735 (0.0014), 20%; N = 390: 0.9840 (0.0007), 13%. At N = 10 and 30 the bulk at beta = 0 is already below every other scheme in the cached table (syn2: 0.847, 0.939), so "lowest at every grid size" (713-716) would hold with no selection at small N. Remedy: add the beta = 0 arm, report the decomposition (resampling drift, selection against P2), and retitle the subsection.

### 04-P3: "N95 = 270 at k = 5" is an average over random locus sets, not a requirement for any set of loci
**Severity**: Major | **Evidence Anchor**: `text: 954-955 "on loci drawn at random on distinct chromosomes, whatever their distance from a distorter"` | **Confidence**: 5 (per-marker q from 20 x 5000 simulated SSD lines; independence across chromosomes is exact here because both rejection weights are multiplicative)
The criterion is mean over 300 random locus sets of P(at least one line P2P2) >= 0.95 (721-723, 849-876). Per-marker P(P2P2) ranges 0.173-0.441 (neutral 0.4375; mean 0.414); at the three distorters 0.173, 0.251, 0.282, which an exact one-locus recursion reproduces (0.175, 0.250, 0.280). Over 20 000 random k = 5 locus sets the per-set N95 has quantiles (5, 25, 50, 75, 90, 95, 99%) 188, 203, 229, 276, 348, 406, 529, maximum 937. At N = 270 the mean P is 0.955, but only 72.5% of locus sets reach 0.95; 95% of sets need N of about 407. For k = 3 at N = 50, 86% of sets reach 0.95 and 95% need about 64; the three loci that sit on the distorters need 243 plants (closed form without distortion: 34). A breeder targets specific loci, so the table's "270" (also line 1030 and the closed-form contrast 950-955) answers "a random set, on average". Remedy: report per-set N95 quantiles, or N for 95% of sets, and state which loci (distorter-linked or not) the number covers.

### 04-P4: The F1 minimum uses "expected loss below one", which leaves a 62% chance of a loss
**Severity**: Major | **Evidence Anchor**: `text: 1002-1004 "is the smallest number that puts the expected number of parental alleles lost below one"` | **Confidence**: 5 (closed form under the chapter's own independence assumption)
With 500 heterozygous (parent, locus) pairs, P(no allele lost) = (1 - 2 x 0.5^n)^500 = 0.376 at n = 10 (expected 0.977), so P(at least one lost) = 0.62; for the loci criterion at n = 9, P(no locus made monomorphic) = 0.395. A probability target of 0.95, the one the chapter uses for recovery, gives n = 15 (0.970; n = 14 gives 0.941) for alleles. The working numbers table (1033-1038, "10 F1 plants, minimum") inherits it, and the chapter calls it "the whole F1 sizing argument" (1010-1012). The scenario values (h_res, n_loc) are declared as such; the threshold is not a scenario. Remedy: use a probability criterion, show both, and keep the "expected below one" row only as a labelled lower bound.

### 04-P5: "Against linkage drag the instrument is an intercrossing cycle, not field area" is not measured and conflicts with the backcross chapter
**Severity**: Major | **Evidence Anchor**: `text: 695-697 "Against linkage drag the instrument is an **intercrossing cycle, not field area**"` | **Confidence**: 4
The chapter measures only the mean number of junctions per haplotype, averaged over all unselected lines (644-697). Junctions per haplotype in an unselected panel do not depend on N by construction (no selection acts on them), so a flat slope in tbl-sizing-block-length is expected, not a finding (see 04-P12). Linkage drag is the donor segment retained around a selected target; that is a property of the best recombinant among N plants and falls with N: `04b-backcross-introgression.qmd:568` (alt text of fig-bc-policies) reads "mean linkage drag at BC3 falls with population size". The qualifier "for this grid" (696) restricts the sentence to the grid, but the grid contains no drag. Remedy: restrict the sentence to what is measured (genome-wide mean block length, intercrossing shortens it 18%/30%), and point to 04b for drag under selection.

### 04-P6: The cost of the recommended intercrossing cycle is in the chapter's own data and not reported
**Severity**: Major | **Evidence Anchor**: `table: tbl-sizing-bulk-vs-ssd, column "lowest other" is syn2 in all ten rows` | **Confidence**: 5
Syn2 has lower D than SSD at 20 of 20 grid sizes (mean difference -0.0124, every difference more than 2 s.e.), Syn1 at 20 of 20 (-0.0058). Fresh runs at 2 cM, 20 populations: k = 5 recovery at N = 270 is 0.959 (s.e. 0.004) for SSD, 0.951 (0.003) Syn1, 0.942 (0.003) Syn2; at N = 110, 0.723, 0.730, 0.696. Neutral D at N = 270 is 0.9966, 0.9958, 0.9951, so the cost is mostly the extra random-mating generation at finite N plus extra rounds of distortion. The dashed curve of fig-sizing-diversity (437, 452) is the SSD-neutral identity drawn against all five schemes, so it is not the neutral expectation for the Syn and bulk lines. The chapter treats SA6 schemes as "directly comparable" (160) and recommends the cycle (801-802) without this cost. Remedy: report the Syn cost in D and in recovery next to the junction benefit, and either drop the dashed curve for non-SSD schemes or label it.

### 04-P7: The bridge compares a 10-line subset with the whole panel, which the book's own finite-set bias makes uninformative
**Severity**: Major | **Evidence Anchor**: `text: 1288-1289 "In these three panels the greedy subset did not exceed the $GD$ of its panel."` | **Confidence**: 5
GD of a subset of 10 lines carries a diagonal weight 1/10 against 1/N in the panel, so a random subset is lower by (1/10 - 1/N)(f_d - f_o) (@sec-baseline, the formula the chapter cites at 228 and 1291-1293). With f_d about 0.9375 and f_o about 0.5 this predicts 0.029, 0.040, 0.043 for N = 30, 120, 480; the table shows panel minus random 0.0281, 0.0395, 0.0431 (tbl-sizing-bridge-subsets). The greedy subset is 0.025-0.037 above random, so it cannot exceed the panel because of the subset size, not because of the panel's alleles. The section's stated purpose is "what a selection of lines from the panel can and cannot do to GD" (1181-1183); the right comparator is the random subset of the same size (alpha), as 00:328-382 states. The conditional statement (1294-1295) stays true. Remedy: report alpha against same-size random subsets and drop the panel comparison.

### 04-P8: The weighted slope of the gap on N has the wrong functional form
**Severity**: Minor | **Evidence Anchor**: `text: 533-535 "taken at face value, removes a small fraction of the gap across the whole grid"` | **Confidence**: 4
The neutral part of the gap is a/N, so a straight line on N (464-469, 478-487) mixes two shapes, and the weights use s from 10-40 replicates as known (467-469). The asymptote is computable: D_inf = mean_j 4 q_j (1 - q_j) with q the one-population P1 frequency; from 20 x 5000-line panels the limit gap is 0.0093. Fitting gap = a + b/N on the cached rows gives a = 0.00927 (s.e. 0.00016), b = 0.0176 (s.e. 0.0196). The gap does not go to zero; the chapter's conclusion (more plants buy little distortion protection) is correct and stronger than stated, and "No limit of D ... was computed" (486-487) can be replaced by the limit. Also "-2 standard errors from zero" (484) reads oddly.

### 04-P9: The distortion engine is never verified, an exact oracle exists, and "SSD = neutral, H = 0.125" is not true under distortion
**Severity**: Minor | **Evidence Anchor**: `absence: §Verifying the identities, 238-404 -- expected a check of the distorted engine against single-locus expectations; checked tbl-sizing-verify-het, -diversity, -junctions, -spacing (all neutral or junction-only)` | **Confidence**: 5
All verification is neutral (lines 252-257); the headline results (gap, k = 5 recovery) depend on the distorters. A single-locus recursion is exact: selfing a plant that starts heterozygous gives P(P2P2) in F4 of 0.175 (k = 0.80), 0.2498 (w11 = 0.45) and 0.28 (k = 0.68); simulation gave 0.173, 0.251, 0.282, so the engine is right, but the chapter does not show it. Related wording: SSD is called the "neutral reference, no selection" (161-163, `R/06_f2size.R:339-341`) while the grid is run with distortion on; and "all ending with H = 0.125" (160) is false at the zygotic locus (H there is 0.195 in F4 by the same recursion). The 60-try fallback to unselected meiosis (`R/06_f2size.R:202-204`) makes "exact" (121) approximate only for the highly improbable cases, negligible here. Remedy: add the one-locus table.

### 04-P10: The junction-deficit comparison uses the wrong yardstick
**Severity**: Minor | **Evidence Anchor**: `text: 400-404 "against a between-panel s.d."` | **Confidence**: 4
The neutral 2 cM mean (-4.24%) is compared with the grid row (-3.78%) against the between-panel s.d. (0.84) rather than the standard error of the difference. From the cached rows I estimate s.e. of the grid mean about 0.3, so the difference is about 1.2 s.e.; the verdict "not resolvable" stands, but for the `ssd_attr` row the same comparison gives about 3.5 s.e. The text at 421-426 is an inference; the F4 expectation of observed junctions at spacing d is computable from the two-locus recursion (not done here).

### 04-P11: Two rows of the working-numbers table are not working numbers
**Severity**: Minor | **Evidence Anchor**: `text: 1032-1033 "set by the precision required for p_hat"` | **Confidence**: 4
No precision target for p-hat is ever stated, so the row gives no N; and the F2 sizes (270, 390) are SSD with zero attrition while the chapter's own ssd_attr scenario keeps 70-75% of plants (634-638), so 270 F2 plants yield about 190-200 lines. State both as conditions or convert.

### 04-P12: The block-length table tests nothing it could fail, and its slope s.e. is unweighted
**Severity**: Minor | **Evidence Anchor**: `table: tbl-sizing-block-length, column junc_slope_per_100` | **Confidence**: 4
See 04-P5: independence from N is by construction. The s.e. comes from an unweighted `lm` on replicate means of 10-40 replicates (656-659), and the largest slope (syn2) is 2.0 s.e. while the text says the slopes are "within" -0.2 to 2 s.e. of zero (793-794).

### 04-P13: Positioning and wording (EIC-level)
**Severity**: Minor | **Evidence Anchor**: `text: 23-30 "this chapter uses A2 for the parents (SA2), meets A3 only if the cross is within a pool"` | **Confidence**: 3
The A1-A8 mapping paragraph (23-30) comes before the reader has the model and is hard to parse. The package file says the opposite of the chapter on two points: `R/06_f2size.R:3-9` calls the ancestry abstraction "the right abstraction" for a cross "between two divergent heterotic groups", which chapter lines 18-22 place outside the programme; `R/06_f2size.R:17-20` and 467-469 say mean block lengths and allele frequencies "are unaffected" by interference, which SA4 (111-113) narrows. fig-sizing-ancestry: the legend text "N = 20" is crossed by the dotted line of the first distorter (image viewed); at N = 300 the broad rise around chromosome 1-2 and the right end of chromosome 10 are not at a distorter, single population. For quant-Rwrite/editor, not a chapter-science defect.

---

## Counts

Critical 0, Major 7 (04-P1 to 04-P7), Minor 6 (04-P8 to 04-P13). Strengths: 4 (methodology) + 2 (EIC).

Most serious: 04-P1 (N90 is about 10 x the smallest grid N; the D vs recovery contrast changes with N_min = 10 -> 50), 04-P3 (270 plants is a mean over locus sets; 95% of k = 5 sets need about 407), 04-P2 (bulk deficit is 13-64% resampling drift), 04-P4 (F1 "10 plants" leaves a 62% chance of loss).
