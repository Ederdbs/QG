# 04f-sparse-testing, round 2, iteration 1: external referee (academic-paper-reviewer, methodology focus)

Advisory input to quant-advice, which upholds or dismisses each finding. No book file was edited.

## Assessment boundary

This is a bounded review of ONE chapter of a book (`book/04f-sparse-testing.qmd`, branch review-round2), not a manuscript. Mode: `methodology-focus` (Journal-Fit Reviewer role plus Methodology reviewer; the Devil's Advocate seat was not run separately, its role is folded into P1, P3 and P4). The chapter is judged as a self-contained empirical-methods text whose simulated results come from a cached external study (`book/data/sparse_*.csv`, not regenerable here) plus an in-repo known-component sweep. Literature claims (the six primary studies) were not rechecked; that is quant-refcheck's job. Nothing here is a venue-fit or novelty judgement.

## Coverage (Phase 0 output)

- Read in full: `04f-sparse-testing.qmd` lines 1-2117 (all code chunks, prose, callouts, captions).
- Read: all nine `book/data/sparse_*.csv` that the chapter loads (scenarios, min_allocation, contrasts, two_stage, genomic_layer, validation, primary_studies, literature_parameters, core_sweep). The genomic-layer CSV was used only for existence and shape.
- Not read / not readable: replicate-level files of the cached REML study (absent from the repo, as the chapter states, lines 214-216 and 1469); the external `sparsex` code; the full texts of the six primary papers.
- Installed-skill limit: the installed copy of academic-paper-reviewer lacks its `shared/` and `scripts/` files. These checks did NOT run: `check_phase_conformance.py`, `check_panel_synthesis.py`, `check_acronyms.py`, `verify_panel_recommendations.py` (suggested-reference check), `audit_panel_claims.py` (reviewer claim check), `check_author_letter.py`, the sprint-contract JSONs, and the provenance builder. No author letter or Editorial Decision Package was produced; this is a single report.
- Panel-card confirmation: skipped for the round on the user's instruction; cards recorded below.

### Reviewer configuration cards (recorded, not confirmed)

| Seat | Card |
|---|---|
| Journal-Fit | A methods-oriented quantitative-genetics textbook chapter; judged for whether claims match evidence and whether scope is stated. |
| Reviewer 1 (Methodology) | Experimental design of simulation studies, multiplicity, estimand definition, paired/unpaired inference, mixed-model variance-component estimation. Primary seat for this report. |
| Reviewer 2 (Domain) | Plant-breeding multi-environment trials, sparse testing literature. Not run (literature not rechecked). |
| Reviewer 3 (Perspective) | Programme-level decision use. Not run separately. |
| Devil's Advocate | Folded into P1, P3, P4. |

Stakeholder coverage: no card checks who bears the cost of an advised design (breeding programmes with unequal pools, money rather than plots); the chapter itself lists this as an open gap (lines 1972-1973).

## Verdict

The chapter is unusually honest about its limits, and most hedges are correct against the data. The remaining problems are not over-claims in the headline numbers but three places where a conclusion rests on a design confound or a choice of reference that the text does not state. None invalidates a number in the tables; P1, P3 and P4 change how a stated reading should be worded.

## What I ran (all from tracked files; nothing in the book was changed)

Scratch R scripts (kept outside the repo) computing, from `book/data/*.csv` and `library(hybdiv)`:
1. cell means and ratios at 400 hybrids, low SCA, 10 locations, k = 2 (`sparse_scenarios.csv`, `sparse_min_allocation.csv`);
2. the 22-row contrast table with its p-values, and alternative Bonferroni families;
3. the matched-budget two-stage paired t-tests (re-implementing the chapter's `mpair()`), and the stage-1 factorial shape, convergence flag and oracle by N1 (`sparse_two_stage.csv`);
4. convergence fractions, median relative biases, quartiles and the 2,630-fit total (`sparse_scenarios.csv`);
5. the in-repo vs cached reproduction table and the reliability-vs-accuracy gap (`sparse_core_sweep.csv`, `sparse_vc()`);
6. the overlap-sweep z-scores.

Reproduced as the chapter states: 2,630 fits; 20 % of hybrids unplanted; `n_plots` 640 and 3,200; result 1 cells (parentage k = 2 at 20 % of plots, 95.35 % relative accuracy; random k = 5 at 50 %, 96.74 %); the overlap z-scores (family size 1 and 10 above 2 s.e., 4 not); 8 two-stage rows, none below the Bonferroni threshold 0.00625 (smallest p = 0.0257); the 22-row family with smallest p = 0.0031 against 0.0023; the REML convergence fractions (42.6 %, 88.5 %, 97.0 %, then 100 %); the SCA validation t and p values.

## Findings

IDs are 04f-P<n>. Severity is the referee's; quant-advice decides.

### 04f-P1 (Major) Result 6 attributes the gain to "covering more candidates with fewer plots each", but N1 is confounded with factorial shape, selection availability and stage-1 convergence

Where: lines 196-205 (headline 6), 1742-1813 (result 6), 1805-1808 (the reading), 2101-2107.

What the cached file shows (`sparse_two_stage.csv`): the three N1 arms are different stage-1 factorials, not the same pool sampled more densely: `nF1` is 10, 20, 20 for N1 = 100, 200, 400 (so 10 x 10, 20 x 10, 20 x 20 given `nM1`), and `k1` and `L1` vary inside each arm. The oracle (`gain_max_sd_units`, top 10 of the full 400) is identical across N1 within a replicate, so realised gain rising with N1 is partly the plain fact that a 10 x 10 sub-factorial does not contain as many of the best hybrids as the 20 x 20 pool. Stage-1 REML converged in 144/191 fits at N1 = 100, 154/191 at 200 and 192/192 at 400 (`conv1`), and stage-2 convergence fails in 22/191 at N1 = 100 against 1/191 for the other two. The text mentions neither the factorial shape nor the convergence imbalance (it does say the mixture of strategies and settings is uncontrolled, lines 1758-1759, 1809-1810).

Why it matters: "a reading is that stage 1 should cover more candidates with fewer plots each" is a statement about plots per candidate. The data change candidates, parents, available top hybrids and fit failure together, with 4 replicates. The chapter's own mating-design caveat (the unmade crosses version, lines 2086-2094) is the right framing; the current reading in 1805-1808 goes past it.

Suggested resolution: state in the text that N1 changes the stage-1 factorial dimensions (give the table of nF1 x nM1 by N1 from the CSV) and the share of stage-1 fits that did not converge, and downgrade the "reading" to "N1, parents available and convergence move together; plots per candidate is not isolated". Efficiency (`gain_realized / gain_max`) is reported in the file and does not remove the availability confound, so do not substitute it silently.

### 04f-P2 (Minor) "Resolved at the uncorrected level from 100 to 200" holds for 2 of the 4 rows

Where: 1805-1807 (and the matching table, 1761-1767).

Computed: uncorrected two-sided p (3 df) for the four 100 to 200 rows is 0.0505, 0.0582, 0.0421, 0.0257. Only the last two are below 0.05. The sentence "in every one of the eight comparisons [larger], resolved at the uncorrected level from 100 to 200" reads as all four. Lines 1772-1773 give the smallest p only, which is accurate.

Suggested resolution: "two of the four rows pass 0.05 uncorrected (smallest 0.026)".

### 04f-P3 (Major) The multiplicity verdict "does not survive a correction" depends on counting nested and exploratory rows as members of the family

Where: 163-171 (headline 3), 1459-1465, 1486-1489, 1517-1519, 1876-1877, 2050-2051.

Computed from `sparse_contrasts.csv` (22 rows): rows 10, 11, 13, 14, 16, 17, 19, 20 are the `nLoc = 4` and `nLoc = 8` subsets of rows 9, 12, 15, 18 (genomic layer), and rows 21-22 are the exploratory `k <= 2` subset the chapter itself labels exploratory (1463-1465). Bonferroni over all 22 gives a threshold of 0.0023, and the smallest p (parentage minus random on `acc_cv2`, p = 0.0031) misses it. Over the 12 non-nested contrasts the threshold is 0.0042 and that contrast passes; over the 8 fast-layer rows it is 0.0063 and it passes. The text says the 22-row rule is conservative (1464-1465), but the headline and recommendations state "not resolved after multiplicity correction" without saying that the result flips under a defensible smaller family. The chapter also never states which test was pre-specified as primary; it says the operational metric is coincidence (1483-1486), where the effect is clearly null (+0.0046, p = 0.50).

Why it matters: the conclusion is correct as "small, not pre-specified, limited to non-operational metrics", but "does not survive correction" is a property of the family chosen after the fact.

Suggested resolution: give the corrected threshold and the verdict under the 12-test and 8-test families next to the 22-test one, or declare the primary contrast (parentage minus random on coincidence, or on `acc_all`) and treat the rest as secondary. State that `acc_cv2` is the single contrast that passes under the non-nested families.

### 04f-P4 (Major) Result 4's coverage-over-overlap reading leans on one cell and omits the pooled contrasts in the chapter's own table that cut against it

Where: 172-179 (headline 4), 1559-1597 (result and interpretation).

Computed from `sparse_contrasts.csv`: optimised blocks minus random is +0.0060 (s.e. 0.0023, p = 0.0103) on `acc_cv2`, almost as large as parentage's +0.0077 (p = 0.0031), and +0.0094 on top-5 % coincidence (s.e. 0.0064) against parentage's +0.0046 (s.e. 0.0069). The prose at 1497-1503 states that parentage is resolved at the uncorrected level on `acc_cv1` and `acc_cv2` "only" and does not say that optimised blocks is also resolved on `acc_cv2` (p = 0.010). In the single cell, parentage minus optimised blocks is +0.0101 with s.e. 0.0103 (z about 1.0): the pair of unresolved differences (parentage vs random, optimised vs random) is read as a contrast between them, yet the parentage-versus-optimised difference is never tested. The optimised arm also costs 644.4 plots against 640 (checks added), so "all at the same cost" (1268) is approximate.

Why it matters: the headline reads "parentage exceeded random ... while the optimised blocks ... did not". Pooled over 791 pairs the two structured designs are alike on the metrics where either shows a signal. The text's own caveat ("no arm varies one with the other fixed") is correct but does not mention the pooled evidence that the optimised layout (high overlap) matches parentage (low overlap, 62 % disconnected pairs, 1565-1568).

Suggested resolution: add the optimised-blocks `acc_cv2` result and the parentage-minus-optimised comparison (pooled and in the cell) to the interpretation, and phrase headline 4 as "the data show both structured allocations above random on `acc_cv2` and no separation between them".

### 04f-P5 (Moderate) The "within 5 %" headline names parentage because of a threshold crossing between unresolved neighbours

Where: 143-153 (headline 1), 1364-1389, 1859-1863 is not affected.

Computed (400 hybrids, low SCA, 10 locations, k = 2, h2 = 0.4): reference (complete) 0.9410; parentage 0.8973 (95.35 %), random 0.8915 (94.75 %), optimised blocks 0.8871 (94.27 %). The three k = 2 arms bracket the 95 % line within 1.1 percentage points; parentage minus random has z about 0.75 (the chapter's own result 4). So "the cheapest allocation within 5 % is the parentage design" is a statement about which arm lands on one side of an arbitrary line; the supportable statement is that k = 2 allocations of any of the three kinds reach about 94-95 % of the complete design at 20 % of the plots. The text already concedes the thinness (1374-1389); the improvement is to show it.

Suggested resolution: in the paragraph at 1364-1372 or in a small table, give all three k = 2 arms with accuracy, ratio to the reference and an s.e. of the ratio, and say that the named strategy is not distinguished. Note also that the 95 % ratio is a ratio of two correlations whose mean-of-ratios differs from the ratio-of-means used in the CSV; say which is reported.

### 04f-P6 (Minor) "More locations raised accuracy up to about six" implies a plateau the data do not show

Where: 1443-1447, 1864-1867, 1989-1995.

Computed from the cached cells (random, k = 2, h2 = 0.4): 0.8314 (2 locations, complete), 0.8601, 0.8833, 0.8915 for 2, 4, 6, 10. Unpaired z for 2 to 4 is 2.26, 4 to 6 is 1.76, 6 to 10 is 0.8. The step 4 to 6 is itself unresolved, so "resolved up to six, not beyond" is a difference-between-significant-and-not-significant argument (the chapter does say, at 1444-1447, that absence of a resolved step is not absence of gain). The in-repo known-component sweep shows 0.872 (4), 0.864 (6), 0.887 (10) at h2 = 0.4, which does not place a break at six either.

Suggested resolution: replace "up to about six" in the limitations and recommendation paragraphs by "from two to ten locations the accuracy increased monotonically in the cached cells, with the two-location contrast the only resolved step at every comparison", or add a trend test over the four points.

### 04f-P7 (Minor) The overlap sweep's fall in `acc_all` is largely the arithmetic of the observed share; `acc_cv1` is available and would show what is left

Where: 779-860.

At the fixed training size of 80 per location, overlap 0 observes 320 distinct hybrids (all planted ones) and overlap 1 observes 80 (`n_distinct`), so `acc_all` over all 400 hybrids mixes 80 versus 320 unobserved hybrids with the same decision. The text says overlap and distinct hybrids "move together by construction" (838-843) and then says the fall is "the pattern @lubanga2025 reported and the one the confound hypothesis predicts". The sweep file carries `acc_cv1` (never-planted hybrids) and `acc_cv2` for the overlap part, for example family size 1: `acc_cv1` 0.816 at overlap 0 and 0.758 at overlap 1. The set defining `acc_cv1` also changes with overlap, so it is not a clean control either, but it separates "fewer distinct observed" from "worse prediction of the unobserved".

Suggested resolution: report the overlap curves for `acc_cv1` alongside `acc_all`, or soften "the pattern the confound hypothesis predicts" to "consistent with, and not separable from, the loss of distinct hybrids".

### 04f-P8 (Minor) Reliability-versus-accuracy offset: the stated rank correlation is pooled across heritabilities, and a candidate cause is testable

Where: 958-987.

The pooled Spearman correlation of reliability with `acc_all` over the 26 cells is 0.970 (the chapter's `rho_b`). Within heritability it is 0.896 (h2 = 0.2, 13 cells) and 0.901 (h2 = 0.4, 13 cells), because the 26 cells mix two heritability levels whose reliabilities differ systematically. The advice "use it to rank designs at fixed components" is supported by the within-h2 figure, which is the number to quote. On the offset (mean `acc_all`^2 minus reliability = +0.038 and +0.051, up to +0.080; "cause not investigated"): the realised correlation is computed after centring over 400 hybrids built from 20 + 20 parents, so a common error in the mean (absorbed by the fixed intercept) does not enter it, while the PEV of the target values includes it; the offset would then be expected and would shrink with the number of parents. That is a hypothesis, not a measurement; a one-line check (reliability from the PEV of centred errors, as the Cullis row of Box 2 would) would settle it.

Suggested resolution: quote the within-heritability rank correlations, and either test or label the centring explanation as a candidate.

### 04f-P9 (Minor) One variance-component calibration underlies results 1-2, and the limitations list does not name it

Where: 207-216 (Scope names `sparse_vc()`), 1240-1262, 1817-1854 (limitations 1-8), 1195-1200.

The calibration fixes every interaction at half its main effect, giving a between-location genetic correlation of 0.667 (2.25 / 3.375). The text places this "inside" the 0.36 to 0.67 range measured for plant height (1257); 0.667 is the upper edge. The same chapter says yield correlations are weak and that scenarios "should be anchored on measured parameters" (1199-1200). Results 1 and 2 (the cost to reach 95 %, the gain from spreading) depend directly on this ratio and on the SCA ratio, and none of the eight limitations lists the single calibration (limitation 2 concerns the structure of G x E, not its size). The Scope paragraph mentions it, but a reader of the limitations alone does not see it.

Suggested resolution: add a ninth limitation, "one calibration: GCA x location at half the main effect (correlation 0.67) and SCA at a quarter; results 1 and 2 are not shown to hold at other values", and replace "inside" with "at the upper end of".

### 04f-P10 (Minor) Dispersion claim is stated for k >= 2 but conditions on convergence

Where: 1645-1668, 1599.

The slope range 0.845-1.076 (median 1.005) is over scenarios where every fit converged (`frac_conv == 1`), which at k = 2 and 3 selects a subset (REML converged in 88.5 % and 97.0 % of fits there, computed from `n_conv / nrep`). Non-converged scenarios at k >= 2 span 0.79-1.48 (stated in the figure caption, 1607-1608). The sentence at 1653-1655, "sparsity cost accuracy without a systematic dispersion bias at k >= 2", then drops the conditioning. The figure caption and the first sentence of the paragraph are correct; the summary sentence is not conditioned.

Suggested resolution: "at k >= 2, in the scenarios where every fit converged".

## Observations that are not defects

- The chapter's live and cached results are kept apart and labelled throughout; the 2,630-fit total, the 20 % unplanted share, the plot totals and the SCA validation arithmetic all reproduce from the CSVs.
- The Bonferroni and winner's-curse hedges in results 1 and 3, the "unpaired, conservative" treatment of cached standard errors, and the cached-parentage-search caveat (limitation 8) are appropriate.
- The identity checks (`stopifnot` on the variance-component sums, the PEV invariance to y, the 1e-8 oracle agreement) follow the book's convention of asserting rather than assuming.

## Items not covered

Literature numbers and citations; the genomic-layer figure beyond its existence; the cached REML study's replicate-level pairing (cannot be checked from the repo); code in `R/17_sparse_testing.R` beyond calling `sparse_vc()` and reading the CSVs.
