# 04f-sparse-testing, round 2, it1: nature-reviewer (external referee, advisory)

Input to quant-advice, which upholds or dismisses each ID. Chapter: `book/04f-sparse-testing.qmd` (2118 lines, branch review-round2). No file other than this report was written.

## Review setup

- **Input scope** One book chapter, not a manuscript.
- **Assessment boundary** Bounded review of one chapter of a book on quantitative genetics of hybrid breeding. The cached REML study (`sparse_*.csv` except the core sweep) is external and not reproducible here, so only its tabulated summaries could be audited. Cited papers were not re-read, so claims about them are not assessed. Journal-fit to Nature is not assessed (a book chapter). THREAD.md was used only for what earlier chapters establish (the 04e entry, owed items to 04f).
- **Shared claim summary** In one dense 20 x 20 factorial (80 % planted), a sparse allocation can come within 5 % of the complete design in one cell. Spreading a fixed number of plots over more locations raises accuracy. Parentage allocation is at best slightly better than random. The REML SCA variance is biased upward at small k. Covering more candidates in a two-stage design helps (4 replicates).
- **Visible evidence base** The chapter text and code, plus `sparse_scenarios.csv`, `sparse_contrasts.csv`, `sparse_validation.csv`, `sparse_min_allocation.csv`, `sparse_two_stage.csv` and `sparse_core_sweep.csv`.
- **Missing materials affecting confidence** Replicate-level cached data (pairing, unit of replication, convergence per fit). The code of the external study. The skill's `nature-shared/` and `scripts/` files and the `references/` files (taxonomy, forensic audit, domain gates) are not installed. None of those checks ran. The 12-axis taxonomy and the forensic audit were applied from the SKILL.md description only.

**Isolation statement.** The skill asks for three mutually blind reviewers in separate contexts. I ran one invocation and wrote the three lenses (R1 statistical validity and inference, R2 design and external validity, R3 reproducibility and presentation) in a shared context. **Mutual blindness is not guaranteed, and these are not three independent reviews.** Concerns are labelled by lens only to help triage. The tone of the chapter is already hedged and I have not repeated its own stated limits unless they are mis-stated or interact.

**What I ran** (R 4.x, base only, on tracked CSVs, scratch scripts outside the repo):

- Recomputed the result-1 margin, the result-2 z values, the contrasts table, the validation t and p, the two-stage paired t and p (df = 3), the convergence counts, the scenario medians of SCA bias, the reliability gap, and the cv1/cv2 counts.
- Did not render the chapter and did not run `regenerate.R`.

Arithmetic that passed: 2,630 fits; 22 contrasts and Bonferroni threshold 0.00227; min p 0.0031; k = 1 convergence 235/552; the `sparse_vc(0.4)` identities (Vg 2.25, VgxE 1.125, s2res 8.0 and 2.375, genetic correlation 0.667); validation t for SCA 2.16 and 1.02 with p = 0.039 and 0.32; structural minimum of disconnected pairs 25/45; 16 planted crosses per line (0.8 x 20); n_distinct 320 and 80.

## Reviewer 1 lens (statistical validity and inference)

**Overall assessment.** The chapter is unusually candid about what it cannot show. Most hedges are numerically correct. The remaining problems are cases where a headline sentence is firmer than the numbers behind it, or where a "not resolved after correction" conclusion depends on a multiplicity family that is not defended.

### Major Concerns

- **Concern ID** 04f-X1
  - **Severity** Major. **Blocking** No.
  - **Axis** technical soundness
  - **Claim pointer** 143-153 (result 1), 1364-1389, 1985-1987.
  - **Evidence pointer** `sparse_scenarios.csv`, 400 hybrids, low SCA, 10 locations, h2 0.4.
  - **Concern** The headline cell passes the 95 % line through a contrast that the chapter itself calls unresolved.
    - Complete reference 0.9410, 95 % line 0.8940.
    - Parentage k = 2 (640 plots) is 0.8973 and passes by 0.0033, which is 0.54 s.e.
    - Random k = 2 at the same 640 plots is 0.8915 and **fails** by 0.0025.
    - The pass/fail difference between the two is therefore the parentage-minus-random contrast, +0.0057, z about 0.74 (lines 1559-1565, "not resolved").
    - The chapter prints the 0.5 s.e. margin, but not that its own result 3 and 4 remove the only thing that separates the passing cell from a failing one at the same cost.
    - The stable statement in the data is different. At 960 plots (k = 3, 30 % of the plots) all three strategies sit at 0.912-0.914, about 97 % of the reference, with no strategy dependence. At 640 plots the outcome is strategy-dependent and indistinguishable from the threshold.
    - "Wider at higher heritability" also compares different winners: parentage k = 2 at h2 0.4 against random k = 5 at h2 0.2. At h2 0.2, parentage and random k = 2 are equal (0.8196 against 0.8192).
  - **Why it matters** Result 1 opens the list as the practical headline. A reader takes "20 % of the plots" away. The data support "30 % reliably, 20 % marginally".
  - **Resolution test** State the k = 3 cell, which has no strategy dependence, as the robust finding, and say that the k = 2 pass is carried by the unresolved parentage contrast. Or drop the "cheapest passing cell" framing for a table of relative accuracy with s.e. at every k.

- **Concern ID** 04f-X2
  - **Severity** Major. **Blocking** No.
  - **Axis** technical soundness
  - **Claim pointer** 163-171 and 1456-1519 (result 3), "does not survive a multiplicity correction".
  - **Evidence pointer** `sparse_contrasts.csv` rows 1-22.
  - **Concern** The negative conclusion depends on the family. The family is all 22 rows, which includes:
    - rows 10, 11, 13, 14, 16, 17 and 19, 20, subsets that nest inside the genomic "all" rows 9, 12, 15 and 18;
    - the exploratory k <= 2 rows 21 and 22.
    - The family counts nested subsets as separate tests. Yet it also omits the 36 "cheapest passing" selections, the overlap sweep and the spread contrasts, which are tests of the same chapter.
    - Parentage minus random on acc_cv2 has p = 0.0031. That fails the 0.00227 threshold of 22 rows. It passes the threshold of the 8 fast-layer "all" rows (0.00625). It also passes the threshold of the 4 parentage-minus-random fast-layer rows (0.0125).
    - So "no contrast is resolved after correction" is true for the chosen family and false for at least two other defensible ones.
    - Nothing in the text says why the 22-row family is the right one, and the replicate unit of the 791 pairs is unknown (lines 1503-1509).
  - **Why it matters** The multiplicity statement appears in the opening list (169-171), in the section title (1456), in the recommendation (1876-1877) and in Box 6 (1933). It is the chapter's most-repeated inferential claim.
  - **Resolution test** Report the verdict under two or three stated families (all 22; the 8 fast "all" rows; the 4 parentage rows) and say that the acc_cv2 contrast survives the narrower ones, or fix one family in advance and justify it. Either way, the 791 pairs remain unverifiable, so "small and uncertain" is the honest summary, not "unresolved after correction".

- **Concern ID** 04f-X3
  - **Severity** Major. **Blocking** No.
  - **Axis** technical soundness
  - **Claim pointer** 1282-1314 and 1692-1709 (validation and SCA bias), 191-195.
  - **Evidence pointer** `sparse_validation.csv` against `sparse_scenarios.csv`, complete rows.
  - **Concern** The estimator validation and the grid disagree about the same complete design, and the chapter does not reconcile them.
    - Validation (20 x 20, 6 locations, 30 replicates) gives SCA bias +39.9 % at h2 0.2 and +21.3 % at h2 0.4.
    - The grid's own complete 400-hybrid, 6-location, low-SCA cells give +20.2 % and −3.9 % (15 replicates each).
    - The same estimator at 10 locations gives +149 % and +80 %. At 4 locations it gives −7.8 % and +45 %.
    - Across the 18 complete scenario cells the SCA bias ranges from −19 % to +149 %, and the sign flips.
    - The chapter reads the validation as "sign agrees in both cells" (1307) and then summarises complete designs by a scenario median (+72 % at k = 2, +12 % at k = 4, tbl-sparse-s2s-spread). It does not say that the validation run and the grid cell are different replicate sets of the same design with different answers.
    - A mean of 15 replicates with a replicate s.e. of about 20 % cannot carry a +149 % cell. That is a heavy-tailed or boundary-driven estimate.
  - **Why it matters** The mechanism sentence (1310-1312, a component bounded at zero) is offered for a bias that the chapter's own complete cells do not show consistently. The result-5 headline ("upward median bias whose cause these data do not separate") is therefore safer than it needs to be in one direction (cause) and too tidy in the other (the size of "median").
  - **Resolution test** State that the validation and the 6-location grid cells are different draws of one design and give opposite signs at h2 0.4. Report the range of complete-cell biases beside the median. Say that a median over heterogeneous scenarios with per-cell s.e. of 20 % or more is not an estimate of a bias.

- **Concern ID** 04f-X4
  - **Severity** Major. **Blocking** No.
  - **Axis** technical soundness
  - **Claim pointer** 196-205 (result 6), 1805-1813, 1742-1781.
  - **Evidence pointer** `sparse_two_stage.csv`, recomputed matched-budget pairs.
  - **Concern** Two problems.
    1. The text says "resolved at the uncorrected level from 100 to 200 candidates" (1806). The four paired rows give p = 0.0505, 0.0582, 0.0421 and 0.0257 (t = 3.2, 3.0, 3.4, 4.1; df = 3). Two of four are below 0.05, and two are just above. "Resolved at the uncorrected level" is true of half the rows.
    2. The "same budget" contrast is not an N1 contrast. At 260 plots N1 = 100 is a mean over three settings (L1 2 k1 1, L1 2 k1 2, L1 4 k1 2; stage-2 locations 8, 3 and 3), whereas N1 = 200 is one setting (L1 2, k1 1, q 0.1, L2 3). At 460-560 plots the stage-2 locations are 8 against 3 in places. So N1 is confounded with stage-2 locations and with the stage-1 setting mix. The chapter says the mixture "is not controlled" (1759, 1811). It does not say that stage-2 locations differ between the arms. Pairing by replicate also assumes the same candidate pool per replicate in both N1 arms, and the file does not record it.
  - **Why it matters** The reading "cover more candidates with fewer plots each" (1808) is a causal reading of a contrast that varies several things at once, on four replicates.
  - **Resolution test** Say that p is below 0.05 in two of four rows, list the settings that differ between arms (L2 in particular), and restrict the reading to "a direction in a confounded comparison". Or compare only cells that share L2, q and k1.

### Minor Comments

- **04f-X5** (R1) Axis technical soundness. Affected element: Box 2 and Box 4, 464 and 980-987. Evidence pointer: `sparse_core_sweep.csv` (parts spread, k1), recomputed.
  - Issue: Box 2 calls 1 − mean PEV/σ²_G the expected squared correlation "if the components are right". In the chapter's own known-component sweep, acc_all² exceeds it by 0.038 (h2 0.2) and 0.051 (h2 0.4). It is positive in 25 of 26 cells, with a maximum of 0.080. That is a systematic offset of 8-10 % relative to a reliability of 0.50-0.67, with the components known. The text says the cause "is not investigated" (984). It is also unclear whether the PEV is for the TPE value, for the location-adjusted value, or for hybrids planted or not.
  - Required correction: soften the "in expectation" wording of Box 2 to what was measured, or locate the offset (location fixed effects, the planted/unplanted mix).

- **04f-X6** (R1) Axis technical soundness. Affected element: result 5, 180-184 and 1645-1668.
  - Issue: "dispersion near 1 where REML converged" conditions on a scenario-level outcome (all fits converged), and at k = 2 only 19 of 46 scenarios qualify (27 are non-converged). The slope per scenario is a mean over at most 15 replicates, so replicate dispersion is not shown. The chapter states the range 0.79-1.48 for the non-converged ones. It would help to say that converged scenarios are the ones with the larger h2 and more data, so the "no dispersion bias" claim is conditional on easy cases.
  - Required correction: add the conditioning statement to bullet 5 (180-184).

- **04f-X7** (R1) Axis technical soundness. Affected element: 639-645.
  - Issue: "neither is above the other in general" while acc_cv1 > acc_cv2 in 114 of 165 cells (69 %, median +0.026). The sentence also reports a count between two different estimands.
  - Required correction: reword to "different targets, not comparable", and drop "neither is above the other".

## Reviewer 2 lens (design and external validity)

**Overall assessment.** The simulation answers a narrow question (a dense 20 x 20 factorial, one calibration) and the chapter says so repeatedly. The two things I would add are that the calibration is anchored at the end of the cited range least relevant to yield, and that the headline "most actionable" result has no sensitivity analysis although one is cheap in this repository.

### Major Concerns

- **Concern ID** 04f-X8
  - **Severity** Major. **Blocking** No.
  - **Axis** scientific importance, technical soundness
  - **Claim pointer** 1255-1258 (calibration), 1417-1454 (result 2), 1864-1867.
  - **Evidence pointer** 731-733 (grain yield has no strong correlations), `sparse_vc()` identities.
  - **Concern** Result 2 (spread the same plots over more locations) is, in this model, a near-mechanical consequence of the GE variance ratio. The calibration fixes σ²_GE = 0.5 σ²_main for every term, so the genetic correlation between locations is 0.667. The text places this "inside" 0.36-0.67 for plant height (1257). It lies on the upper edge of the range, and the chapter says elsewhere that grain yield, the trait that drives stage-1 decisions, had "no strong correlations" (731-733). A lower correlation means a larger σ²_GE and a larger gain from spreading, so the result will be larger for yield. A higher one would shrink it. The chapter has one calibration and no sensitivity in σ²_GE or in the h2/GE split. `sparse_blup()` and `sparse_vc()` with known components make a grid over the GE ratio a minutes-long in-repo run, and the in-repo sweep already reproduces the result (tbl-sparse-reproduce).
  - **Why it matters** The recommendation "spread plots" (1863-1867) is the chapter's most actionable item and its dependence on σ²_GE is the whole mechanism. The chapter flags "one configuration" but not the direction or size of the dependence.
  - **Resolution test** Add a known-component sweep over the GE ratio (for example σ²_GE/σ²_G of 0.25, 0.5, 1, 2), or state the dependence qualitatively and say which way the calibration is biased relative to yield.

### Minor Comments

- **04f-X9** (R2) Axis technical soundness. Affected element: overlap experiment, 778-870, fig-sparse-overlap.
  - Issue: the experiment varies overlap and the number of distinct hybrids together (320 down to 80) and cannot separate them, as the chapter says (838-843). The conclusion is then a near-tautology: fewer distinct hybrids, lower accuracy. Its second half, "family size does not matter at this scale", is an absence of evidence with s.e. of 0.006-0.015 per point and a maximum z reported but no minimal detectable difference. The text moves from "not resolved" to "not supported" (845).
  - Required correction: state the smallest family-size difference the design could have resolved, or soften "is not supported" to "is not resolved here".

- **04f-X10** (R2) Axis originality. Affected element: 1511-1519.
  - Issue: "In my reading of the six texts ... none compares an allocation built to put every parent in every location with a random allocation" is a first-person novelty claim, the only one in the chapter, and it is carried by the six primary studies only. It is properly hedged. Note that the chapter has no priority claim to make, since the comparison is simulated and unresolved.
  - Required correction: optional. Replace "my reading" by a neutral formulation, as elsewhere in the book (also 1393 "chosen by the author").

- **04f-X11** (R2, continuity with THREAD.md) Axis technical soundness. Affected element: 305-308 and 407-408.
  - Issue: THREAD's 04e entry lists as owed to 04f that "$\sigma_A$ ... written $\sigma_g$ in @sec-mating" must say that σ_g is the square root of the mean GCA variance of two pools, not 02b's additive standard deviation. The text still says "the additive standard deviation of @sec-response (written $\sigma_g$ in @sec-mating)". The chapter's simulated accuracy is also defined on σ²_G = σ²_f + σ²_m + σ²_s of a hybrid (407-408), which includes SCA, so it is not the σ_A of @eq-sparse-breeder either.
  - Required correction: restate the mapping as the 04e entry requires, and say that the accuracy of the simulation is not the ρ of @eq-sparse-breeder in the sense of an additive σ_A.

## Reviewer 3 lens (reproducibility, provenance, presentation)

**Overall assessment.** Provenance is well labelled: live, cached, in-repo. The most important reproducibility point is correctly stated (the cached study cannot be rerun). The remaining issues are small and about the way results are presented.

### Minor Comments

- **04f-X12** (R3) Axis readability. Affected element: 143-206 (results list).
  - Issue: each of the six list items carries between five and ten inline statistics and two caveats. A non-specialist reader cannot find the claim. Result 5 alone is a 14-line sentence with five numbers.
  - Required correction: give each result one plain-language sentence, and move the s.e., z and bias figures to the section where they are derived.

- **04f-X13** (R3) Axis technical soundness (provenance). Affected element: 1469 and 1525.
  - Issue: the genomic layer is 32 "pairs" from 8 replicates (fig-sparse-genomic caption). The 32 are replicate x (nLoc, share) cells, so they share replicates and are not independent. The reported p = 0.0137 (acc_all, parentage minus random, row 9) treats them as independent. The text reports p_Bonf = 0.30 (1494), which already makes it harmless. The caption of the table should say the n is cells, not independent units.
  - Required correction: add "cells within 8 replicates" to the caption of tbl-sparse-contrasts.

- **04f-X14** (R3) Axis technical soundness. Affected element: 1568-1569.
  - Issue: arithmetic check passed (25 of 45 = 55.6 %), but the "twenty groups" statement assumes one location pair per group. State the assumption: two locations per hybrid, so a group touches exactly one pair.
  - Required correction: optional one-clause addition.

## Cross-review synthesis (post-review; not shown to reviewers, but one context, so not independent)

- **Consensus strengths.** Every inferential statement carries a source label (live, cached, in-repo). The `stopifnot()` guards tie figure captions and text counts to data. The chapter says openly that the cached REML study cannot be rerun. Most hedges are numerically right (verified list above).
- **Consensus blocking concerns.** None. No concern reaches "the central case cannot be established", because the chapter's central case is already "one configuration, direction not margin".
- **Other major concerns.** 04f-X1 (headline cell passes through an unresolved contrast), 04f-X2 (multiplicity verdict is family-dependent), 04f-X3 (validation and grid disagree on the complete-design SCA bias), 04f-X4 (two-stage contrast confounded, and "resolved" is true for two of four rows), 04f-X8 (no sensitivity in the GE ratio for the chapter's most actionable result).
- **Forensic consistency findings.**
  - Confirmed internal inconsistencies: 04f-X3 (validation +40 % / +21 % against grid cells +20 % / −4 % at the same design; the chapter never reconciles them), 04f-X4 (p-values 0.050 to 0.058 described as resolved).
  - Aggregation-level ambiguity: 04f-X2 (family choice), 04f-X6 (scenario means of replicate slopes).
  - Provenance gaps (acknowledged by the chapter, not new): the replicate-level cached file; the pairing of the 791 pairs; the cached parentage arm from the defective search.
  - Not assessable: anything in the cached REML code.
  - Passed: the arithmetic listed under "What I ran".
- **Minor revision checklist.** X5, X6, X7, X9, X10, X11, X12, X13, X14.
- **Broad-interest / significance readout.** Useful to hybrid programmes planning stage-1 trials. Its value is mostly the honest negative and conditional findings, plus the live known-component tools. The numerical claims do not carry a transferable "percentage of plots saved".
- **Most important issues before a strong case is established.** (1) State the k = 3 cell as the robust statement of result 1, and say what the 20 % pass depends on (X1). (2) Fix and defend one multiplicity family, or report the verdict under two (X2). (3) Reconcile the validation with the grid for SCA (X3). (4) Describe the two-stage contrast as confounded in L2 and correct "resolved" (X4). (5) Add a GE-ratio sensitivity for result 2 (X8).

## Risk / unsupported claims

- Result 1 as a statement about "20 % of the plots" (X1).
- "Does not survive a multiplicity correction" as a general statement (X2).
- "Complete design SCA bias is positive at both heritabilities" as evidence for an upward bias in the estimator (X3).
- "Resolved at the uncorrected level from 100 to 200 candidates" (X4).
- Box 2's "in expectation" equality for reliability (X5).
- Not assessable: all cached REML results (replicate-level data absent), and every statement about what the six primary papers say (not re-read).
