# 04c-alphasimr-pipeline -- external advisory panel, round 2, iteration 1

Skill: academic-paper-reviewer, `methodology-focus` mode (field_analyst + eic = Journal-Fit Reviewer + methodology_reviewer). Advisory only; the book was not edited.

## Assessment boundary

- This is a BOUNDED review of one chapter of a scientific book (`book/04c-alphasimr-pipeline.qmd`, 2367 lines), not of a journal paper. Journal-fit criteria (venue, novelty, length) are not applied as defects. The Journal-Fit seat judged only whether the chapter's positioning is clear and whether its claims are scoped to what it measures.
- `criteria_binding_unavailable`: no author-confirmed review target was supplied, so no venue-alignment claim is made.
- Checks that did NOT run, because the installed copy lacks the files: everything under `shared/` (sprint-contract schema, contracts), `scripts/` (`check_phase_conformance.py`, `check_panel_synthesis.py`, `check_acronyms.py`, `verify_panel_recommendations.py`, `audit_panel_claims.py`, `check_author_letter.py`, the recompute calculator) and the sprint-contract files. No sprint-contract two-call split, no arithmetic-recompute receipts, no Devil's Advocate seat (not part of this mode), no editorial synthesis, no author letter, no suggested-reference or claim-check attachments. The report below is a single-pass methodology review written to the Phase 2 grammar by hand (severity by decision impact, typed anchors, no manufactured findings).
- No external lookup was made; nothing about the project was sent out.
- MaCS non-reproducibility (per the coordinator): numbers are not expected to re-run identically; robustness of claims to that is judged in the section "Robustness to non-reproducible founders".
- `.claude/review/THREAD.md` was searched only for the 04c entry and its inbound items (lines 603-635). No other file under `.claude/review/` was read.
- What was run: R probes in the scratchpad (`.../scratchpad/ch04c/t1.R`, `t2.R`), never with `book/` as working directory. The chapter was not re-rendered. The rendered numbers quoted come from `book/_freeze/04c-alphasimr-pipeline/execute-results/html.json` (the frozen render), not from a re-run.

## Coverage (Phase 0, #1075)

| Part | Status |
|---|---|
| Body, Steps 1-8, assumptions, "Where this connects" (qmd:1-2367) | read |
| Setup chunk and caption helpers (qmd:3-45) | read |
| Code chunks and their asserted checks (all) | read |
| Tables, rendered values (accuracy, split sweep, paired, loss, pipeline, breeder gap) | read from the frozen render's markdown; not every table was inspected |
| Figure `fig-alphasimr-cycles` (qmd:2013-2057) | not read as an image; code and caption read; rendered numbers read |
| Equations eq-alphasimr-gv, -mhw, -hij, -hbar, -selfing, -gca, -accuracy | read, hand-derived (see "Verified") |
| Appendices | none (the chapter has none) |
| `R/13_alphasimr_bridge.R` (what the chapter wraps) | read, as the object the chapter describes |
| `references.bib`, `book/downloads/04c-alphasimr-pipeline.R`, the cited sources | not read; no reference check is attempted |

No part was `not readable`, so no readable copy is requested.

## Reviewer Configuration Cards (shown, confirmation skipped for the round by the user's own instruction "Pular em toda a rodada")

Field: quantitative genetics / plant breeding (primary), computational simulation (secondary: coalescent and breeding-programme simulation), statistics (secondary). Paradigm: quantitative / simulation. Methodology: simulation study with analytical verification and replicated paired contrasts. Maturity: pre-submission-grade book chapter, heavily revised (round 2).

**Card #1 -- Journal-Fit Reviewer (serialized ID EIC).** Senior editor-level reader of quantitative-genetics teaching texts, no venue named. Review focus: (1) check that each claim in the Step 8 "What is inferred" paragraphs is scoped to what the replicated design measures [qmd:2147-2196]; (2) check that the chapter's stated contribution over the contract of the simulator chapter is delivered [qmd:2258-2301]; (3) check whether the framing of the autogamous contrast matches what is demonstrated [qmd:73-96]. Will particularly care about: scoping honesty and the consistency of the "measured / inferred / not established" vocabulary. Possible blind spots: algebra and simulation mechanics.

**Card #2 -- Peer Reviewer 1 (Methodology).** Statistician with simulation-experiment design and quantitative-genetics background (variance components, selection theory). Review focus: (1) check the paired selection-versus-control design and its multiplicity handling [qmd:1907-1916, 1949-1972, 2096-2117]; (2) check the founder-draw sweep, its trait normalisation and its decomposition of GCA variance [qmd:1526-1646, 1692-1796]; (3) check what the verification chunks can and cannot discriminate (accuracy, breeder's equation, selfing) [qmd:898-974, 1142-1264, 810-847]; (4) check the founder-reproducibility treatment [qmd:154-262]. Will particularly care about: whether an assertion has the resolution to fail when the formula is wrong. Possible blind spots: crop-specific breeding practice.

**Card #3 -- Peer Reviewer 2 (Domain).** Maize hybrid breeder with population-genetics background. Review focus: check the autogamous contrast [qmd:73-96, 567-576] and the realism of the Step 8 scale and bottleneck [qmd:2284-2319]. Possible blind spots: coalescent software internals.

**Card #4 -- Peer Reviewer 3 (Cross-disciplinary).** Scientific-computing and reproducible-research specialist. Review focus: check the render-conditional prose machinery and its failure modes [qmd:1750, 1756, 1781-1784, 2062-2064, 2086-2094, 2144-2162]. Possible blind spots: breeding theory.

Stakeholder Coverage: Seat: none. Check: none. Competence basis: the chapter is a methods text with no population of people affected; the stakeholder check does not apply. The gap is recorded and no card was given a check it lacks the competence for.

## Summary assessment

The chapter is unusually careful for a simulation tutorial. Closed forms are asserted against AlphaSimR (qmd:417, 508, 524-525, 605-608, 653, 684, 719, 1054-1062, 1565), the paired control is built so the arms share cycle 1 (asserted, qmd:1912-1915), multiplicity is declared in the text with the test count fixed in advance (qmd:1731-1747, 2096-2117), and the prose is written to remain true when founders move. I re-derived eq-alphasimr-gca, -hbar, -selfing and the first-order accuracy formula's variance terms (finite-pool factor, n_A/(n_A-1)) and found them correct. The core Step 8 result, that selection moves the A x B hybrid level, is overwhelmingly robust (frozen render t = 13.1 to 14.6 against a Bonferroni point of 2.98, qmd:2105 via the frozen text).

What remains is a short list of resolution and scoping weaknesses: one inference (the one-part-at-a-time GCA decomposition) that compares absolute variance components across draws whose trait scale is set per draw; a diversity verdict that is known to flip between executions; verification assertions that cannot distinguish the chapter's added corrections from the textbook forms; and a few overstatements. None invalidates a core claim.

Counts: Critical 0, Major 1, Minor 9.

## Verified (no concern raised)

- eq-alphasimr-gca: `alpha^(B)_k = a_k + d_k(1 - 2 p_Bk)` follows from differentiating the pool-B mean of G_ij with respect to u_ik, and is asserted against the factorial (qmd:1054).
- eq-alphasimr-hbar and the Falconer reconciliation (qmd:733-740): `d[pA(1-pB)+pB(1-pA) - pA qA - pB qB] = d (pA-pB)^2` reproduces `H_F1 = sum d y^2`.
- eq-alphasimr-selfing: expected heterozygosity halves per generation at each locus irrespective of linkage, so the expectation is exact; the checks are on lineages that are independent given one F1 genotype (qmd:857-865).
- eq-alphasimr-accuracy: with common testers, the sample variance of the candidates' mean SCA has expectation `var_sca * n_A/(n_A-1) * (n_B-t)/(n_B-1) / t`, as claimed (qmd:1158-1171); `Sum_i sbar_i = 0` holds exactly.
- The index identities (qmd:1356-1359) are algebraically exact: aggregate = `b'Ga / sqrt(b'Pb)` = cor_with_H x sd(H).
- Unadjusted-versus-Bonferroni reporting is honest about direction ("permissive for a difference, strict for not distinguishable", qmd:1736-1738).

## Concerns

### 04c-P1 -- Major -- the GCA decomposition compares absolute variance components across draws whose trait scale is set per draw

- Problem. `alphasimr_founder_pools()` scales each draw's trait to additive variance 1 on that draw's pooled founders (`R/13_alphasimr_bridge.R:93-94`, `var = 1`, `mean = 0`), so the scale of `a_k`, `d_k` differs from draw to draw and, through the pooled-frequency spectrum, with `split`. The chapter then compares absolute components across split times and builds an inference on them: `GCA_var`, `GCA_var_add`, `GCA_var_dom` and `GCA_cov2` are reported as split-0-versus-split-1000 means (qmd:1698-1705); `gca_only()` mixes the additive part at one split with the dominance part at another (qmd:1624-1629, 1714-1717); and the paragraph "What is inferred" concludes that the fall of the additive part "accounts for more" of the rise in the ratio, with a mechanism (sites fixing within a pool, qmd:1749-1754).
- Why it matters. The ratio `GCA_dominance_share` and the correlation are scale-free and are not affected. The decomposition is: if both parts are multiplied by a draw-specific `c^2`, moving one part across scales changes the ratio by construction. My probe (scratchpad `t2.R`, 30 draws per split at 24 founders, 5 x 150 sites, the chapter's `addTraitAD` call): mean squared additive effect 0.00455 (split 0), 0.00429 (100), 0.00516 (1000); between-draw s.d. 0.0016, 0.0019, 0.0034, i.e. a coefficient of variation of 34 to 66 percent. There is no systematic shift in the mean that I can show (an earlier 10-draw probe suggested a decrease; the 30-draw probe does not support it and I withdraw that impression). The concern is therefore heterogeneity, not bias: the 20-draw means of absolute components are dominated by scale outliers (CV 66 percent at split 1000), and the one-part-at-a-time ratios (0.16 against 0.098 in the frozen render) have no stated uncertainty.
- Evidence Anchor: text: qmd:1749-1754 "the fall of the *additive* part of the GCA variance accounts for more of the rise in the ratio".
- Suggestion. Compute the decomposition per draw on scale-free fractions (each component divided by that draw's `GCA_var`, or by its pooled-founder `varA`), then average and give a standard error; or drop `gca_only()` and keep the scale-free ratio and correlation. If the absolute components stay, say that the trait is rescaled per draw and per split.
- Confidence: 3, core expertise: variance-component simulation. (Severity set by decision impact: one stated inference weakened, core claims survive; it is the only inference whose reading depends on an unnormalised quantity.)

### 04c-P2 -- Minor -- the Step 8 diversity verdict is known to flip between executions, and the text then asserts a "supported reading"

- Problem. The paired gene-diversity statistic is reported as a `t` against the Bonferroni point (qmd:2096-2117, 2156-2162). The 04c thread records committed t = -2.9, a check run at -5.3, another at -3.5 (THREAD.md:633, 621), and the frozen render now reads -7.1 (qmd:2167 via the frozen text). Bonferroni for 11 tests is 2.98, so the verdict "supported with the correction" held in some executions and not in the first. A spread of about 4 t-units across four executions is larger than the roughly one unit of sampling spread expected for a non-central t with df 47 and non-centrality 5, so either founder non-reproducibility or something else is contributing. The text is written to branch (qmd:2160-2162), which keeps it true, but the reader of any single render gets a firm sentence.
- Why it matters. The branching protects truth, not stability. A quantity that does not depend on a critical value is available: the paired difference (-0.018, paired s.d. 0.017) with a confidence interval, and the per-draw proportion of draws with the same sign (about 0.85 at a ratio of 1.06).
- Evidence Anchor: text: qmd:2160-2162 "the supported reading is therefore" together with THREAD.md:633 for the earlier values.
- Suggestion. Report the interval, not only the verdict; consider raising `n_rep` (qmd:11) so that the verdict does not sit at the edge in some executions (the cost is two arms of a 12 + 12 founder loop per draw).
- Confidence: 3, core expertise.

### 04c-P3 -- Minor -- the accuracy check cannot discriminate the chapter's added corrections from the textbook form

- Problem. The chapter presents the finite-tester-pool and sample-variance factors in `v_s` as what it adds (qmd:1139-1140). The corrected and textbook predictions differ by at most 0.007 (frozen text, qmd:1248-1249 rendered), whereas the standard error of each cell's mean is `observed_sd / sqrt(20)`, 0.004 to 0.037. The largest |z| is 1.63 against the corrected form and 1.91 against the textbook form; neither is near the Bonferroni point 3.07. Six of the eight z values are negative (-0.61, +0.20, -1.39, -1.63, -0.26, -1.03, -0.92, +0.91), mean about -0.6; the cells share tester draws, so no joint inference is available, and none is claimed. The text says only that no cell is "shown to differ" (qmd:1257-1258), which is correct, but the check supports neither form over the other.
- The Jensen Monte Carlo (qmd:1213-1227) adds Gaussian noise independent across the 30 candidates with variance `v_s + v_e`. The real `sbar_i` are not independent (sum exactly zero across candidates for a fixed tester set, shared tester draw) and at t = 1 are a single non-Gaussian column. The 0.003 maximum is therefore a surrogate-design bound.
- Evidence Anchor: text: qmd:1139-1140 "What this chapter adds is the finite-pool and sample-variance factors in $v_s$".
- Suggestion. State that the simulation has no power to separate the two forms (the derivation is what supports the correction), and either simulate the Jensen term by resampling tester sets directly or label it as a surrogate.
- Confidence: 4, core expertise.

### 04c-P4 -- Minor -- the "response" and "diversity" contrasts are at different selection depths and are read together

- Problem. `mean_tc_*` at the last cycle is measured before that cycle's selection, so it reflects three rounds of selection; `hybrid_meanG`, `gd_elite_*` and `gd_pool_*` at the same cycle reflect four (qmd:1849-1856, 1949). The summary sentence reports +2.78 and +2.67 (testcross phenotype of all DH lines, three rounds) and +3.21 (elite factorial genetic value, four rounds) in one run (qmd:2066-2076) without saying that the three quantities differ in depth and in kind (phenotype mean over 36 lines against genetic value of 6 x 6 elites). The caption of the paired table says "at the last cycle" (qmd:37).
- Evidence Anchor: text: qmd:2074-2076 "the elite factorial's genetic value -- the product -- differs by".
- Suggestion. Add the selection depth to the caption and to that sentence.
- Confidence: 4, core expertise.

### 04c-P5 -- Minor -- the breeder's-equation check has limited resolution and attributes the residual without measuring it

- Problem. `R_S_h2` and `R_i_r_sdA` are the same quantity up to sampling of the accuracy (`r_emp^2` x `varP` is `varA` up to sampling), so their agreement (qmd:928) is near-algebraic and is not a second confirmation. The residual against `R_observed` is -0.5 percent at q = 0.05 and +2.5 percent at q = 0.20, largest gap 1.1 standard errors (frozen text, qmd:955-960), while one draw scatters by 11 percent. With 20 draws, the standard error of the mean gap is about 2.5 percent, so a systematic term of a few percent is not detectable. The text attributes the residual to second-order terms and the "dominance contribution of the progeny's departure from Hardy-Weinberg proportions, both small" (qmd:966-969), but the one signed candidate under directional dominance (`meanDD` 0.4), drift-induced inbreeding depression among 50 to 200 parents, is not measured. A rough hand estimate (inbreeding depression at F = 1 of several trait units, F near 1/(2 x 50)) puts it at several percent of R at q = 0.05; this is an estimate, not a run.
- Evidence Anchor: text: qmd:966-969 "both small with `r n_prog` progeny".
- Suggestion. Say the check resolves gaps of about 2.5 percent only, and either compute the expected inbreeding-depression term from `inbreeding_depression()` for the selected parents or drop "both small".
- Confidence: 2, adjacent (the hand estimate is unverified).

### 04c-P6 -- Minor -- the selfing check is a 4-sigma statistical test where an exact check is available

- Problem. `stopifnot(all(abs(traj$z) < 4))` (qmd:845-846) passes any bias below four standard errors in each of eight correlated rows; the chapter says so (qmd:861-865) but reports the identity as "checked". The `homozygosity` column has an exact expectation (the fraction of F1-heterozygous sites remaining is `(1/2)^(t-1)`) that is not compared with theory. The seed (55) is fixed so the render will not fail, but the check would pass for a bias of a few percent of H.
- Evidence Anchor: text: qmd:845-846 "stopifnot(all(abs(traj[[\"z\"]]) < 4)".
- Suggestion. Add the homozygosity comparison with a binomial tolerance, or state the smallest bias the |z| < 4 rule could detect.
- Confidence: 3, core expertise.

### 04c-P7 -- Minor -- the autogamous contrast is stated more strongly than the crop list supports

- Problem. The chapter groups wheat, rice, soybean and common bean and states that none of Steps 2, 4 and 6 "would have a job there": no tester, no GCA or SCA (qmd:73-96); and that a programme's lines have `varD = 0` "for the whole life of the programme" (qmd:567-576). Hybrid rice (two- and three-line systems) and hybrid sorghum are autogamous hybrid-product crops that use testcrosses and combining ability; and segregating generations (F2 to F5) before fixation do carry dominance variance. The identity `varD = 0` on a homozygous panel is exact and is what the chapter demonstrates; the generalisation to "autogamous crops" is where it overreaches. Separately, "the presence of inbreeding depression is itself the evidence for [directional dominance]" (qmd:427) leaves out that epistasis can also produce it.
- Evidence Anchor: text: qmd:73-75 "In an autogamous (self-pollinated) crop -- wheat, rice, soybean, common bean".
- Suggestion. Qualify as "inbred-line-variety programmes" and note hybrid rice and sorghum as exceptions; soften "the evidence for".
- Confidence: 3, adjacent (breeding practice).

### 04c-P8 -- Minor -- "exploratory" and "supported reading" are in tension; a code literal leaks into prose

- Problem. The pooled diversity statistics are described as constructions not declared before looking at the data, so the conclusions are "exploratory" (qmd:2112-2117), and the paragraph at qmd:2156-2162 then states a "supported reading" that selection spends more diversity, conditional on a Bonferroni comparison. The family for the correction contains the 11 listed statistics (qmd:16-18), which include the per-pool rows, so the pooled variants are inside the family; the tension is in wording, not in arithmetic. Also, the literal `` `t_crit` `` appears as code in the prose where a value is meant (qmd:2152, 2168, 2180, 2196, 2317; rendered as "is beyond `t_crit`").
- Evidence Anchor: text: qmd:2152 "`t_crit`." and qmd:2112-2117 "so every conclusion about diversity in this section is **exploratory**".
- Suggestion. Replace "supported reading" with "the exploratory reading"; replace the literals by `r fmt(t_crit, 2)` or the words "the 5 percent point".
- Confidence: 4, core expertise.

### 04c-P9 -- Minor -- independence of the 48 founder draws is assumed, not asserted

- Problem. Each draw calls `alphasimr_founder_pools()` with `seed = s` (qmd:1907-1911), which seeds R and calls MaCS. If MaCS were driven by the seed, distinct seeds give distinct founders; if it is not, draws are independent anyway. The only failure case is a seed that does not reach MaCS and a fixed internal seed, which would return 48 identical founder sets and make the paired `t` wildly overconfident. The thread records that `runMacs2()` probes returned identical output from the same seed (THREAD.md:621), so the reader cannot tell which regime a render is in. A one-line check that the 48 founder sets are not identical (for example a digest of each draw's `pullSegSiteGeno()` matrix) would settle it for every render.
- Evidence Anchor: absence: qmd:1907-1911 -- expected a check that the founder sets differ across draws; checked the `arms` chunk, the setup chunk, the callout at qmd:220-262.
- Confidence: 2, adjacent.

### 04c-P10 -- Minor -- the bottleneck dominates the diversity loss, so the sign of the selection component is specific to this scale

- Problem. Six elites recombined into 12 individuals per pool lose 51 to 52 percent of pool gene diversity in the control and 58 to 61 percent in the selected arm over four cycles (frozen `loss_tab`: 0.508 and 0.524 control; 0.579 and 0.611 selected). The selection-specific part is about 7 to 9 points of relative loss on top of a bottleneck that removes half. The chapter declares the scale (qmd:2191-2196, 2303-2319), but not that the result is for a bottleneck this severe; whether selection's extra loss is larger or smaller at a programme-like n_sel and pool size is not claimed and not tested. `split_gen = 100` with the AlphaSimR default effective size is also a far deeper divergence than typical maize heterotic pools; the chapter says "not calibrated to any named pair" (qmd:1793-1795), which is adequate.
- Evidence Anchor: table: `tbl-alphasimr-loss` (qmd:1990-2000), rows "pool A, selected" 0.579 and "pool A, control" 0.508 in the frozen render.
- Suggestion. Add one sentence giving the control's loss as the baseline severity; optionally a second `n_sel`.
- Confidence: 3, adjacent.

## Robustness to non-reproducible founders

- Robust: the sign and the order of magnitude of the response (t of 13 to 15, +2.7 to +3.2 trait units, qmd:2066-2076 frozen), the scale-free sweep contrasts (dominance share, per se-GCA correlation, F_ST and GD_BS rising with split, GD_T rising through fixed-difference sites), the direction of the diversity contrast.
- Not robust, and written as render-dependent in the chapter: the Bonferroni verdict on diversity (P2), the covariance term near the unadjusted point (largest |t| 1.93 against 2.09, qmd:1707-1709), the count of sweep tests beyond Bonferroni (2 of 7 in the frozen render). The chapter's branching text handles these correctly; I found no sentence that states a render-dependent number as fixed.
- The first-person policy (found once and branch; seed before each draw; save what cannot be reseeded, qmd:233-245) is correct under either reading of the MaCS question.
- Steps 1 to 7 use `quickHaplo()` and are reproducible from the seed in the chapter's own assertion (qmd:177-178).

## Items checked and left alone

- The stage-2 demonstration (qmd:2198-2256) uses single-plot phenotypes as the contract's trait columns; the chapter says so and says the gap to Smith-Hazel is not measured (qmd:1328-1335). In the frozen render the ceiling is positive and the `DE_alpha` rows are distinct from truncation at the lower budgets, so the seam demonstration exercises the constraint. Not raised.
- Comstock et al. (1949) is cited for the title only, as the thread records as a pending user decision. Not raised.
- Falconer and Mackay chapter locators are declared unchecked in the text. Not raised.

## Question for the authors

Is the per-draw trait rescaling (`var = 1` on the pooled founders, `R/13_alphasimr_bridge.R:93-94`) intended as the common scale for across-split comparisons, or would fixing the effect scale across splits (so that variance components are comparable in absolute terms) be preferred?
