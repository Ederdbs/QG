# Round 2, iteration 1: nature-reviewer (advisory), 07-choosing-metrics.qmd

## Review setup
- Input scope: one book chapter, `book/07-choosing-metrics.qmd` (1095 lines). Bounded review, not a manuscript.
- Assessment boundary: this chapter only. THREAD.md not used to import claims; no other chapter judged.
- Claim summary: (1) the line-usage collapse theta = w' f^L w makes the line route exact for diversity quantities (l.79-152); (2) a redundancy analysis supports "two metrics inside the optimiser, three at validation, one monitored" (l.28-59, 932-991); (3) a line encoding beats a key encoding under constraints (l.543-662); (4) correlated prediction error, not noise, is the worst case for alpha (l.697-930).
- Evidence base: chapter text, live chunks, three cached external files whose settings are unrecorded (l.66-77).
- Missing materials: `nature-shared/` and `scripts/` are absent from the installed copy, so the consistency-sweep and any scripted checks did NOT run. The forensic audit below was done by hand from reviewer reports and a spot check of l.428-431, 926-931, 1072.
- Isolation: three reviewers ran as separate sonnet subagents with the same packet and distinct emphasis (validity, reproducibility, scope). They did not see each other. I did not read their reports until all were frozen. Mutual blindness among reviewers holds; the synthesis pass is mine. Reviewers saw the same chapter, so overlap is natural evidence, not edited.

## Cross-review synthesis (concern IDs 07-X)

Consensus (raised independently by 2 or 3 reviewers) comes first.

**07-X1. Recommendation outruns an unrecorded-setting evidence base. BLOCKING. (R1-M2, R2-M1, R3-M1)**
Claim l.28-31, 33-58, 932-991. Evidence l.66-77, 355-364, 444-450, 527-531. The chapter concedes the redundancy file has no recorded N, L, m, n or F_BN, that 12,000 = 2m is an inference, and that the analysis should be rerun on real genotypes "before treating the recommendation as final". The table is not marked provisional. Resolution test: label table and l.28-31 provisional, or rerun in-repo (the chapter says half an hour) and show the ranking of metrics is stable across settings.

**07-X2. Residual-at-fixed-theta test is circular or arbitrary as an inclusion criterion. BLOCKING for the "nearly one-dimensional" heading, otherwise major. (R1-M1, R3-M2, R3-M5, R2-M7)**
Claim l.327, 399-404, 430-450, 978-982. The 621 selections mix random, truncation, restricted-pool and greedy sweeps (l.370-378), so marginal correlations and PC shares describe the mix. The residual fraction uses a quadratic in rank of theta, confounded with strategy clustering. The 0.35 cut (l.430) is unjustified, no uncertainty is given, and selections are clustered (greedy weights, 8 per weight, l.346-348). The chapter admits residual variation is "not relevance to a breeding objective" (l.455-458) and that the criterion does not determine the choice (l.454-457). Four of 16 columns are exact rescalings of theta (l.401-402), inflating PC1. Resolution test: within-strategy residual fractions with bootstrap intervals, a non-parametric fit, a threshold sensitivity run; retitle the heading to the lens-restricted, mixed-sample claim and lead with the 12-column share.

**07-X3. Closing priority claim has no computation behind it. BLOCKING. (R1-M4, R2-M4, R3-M4)**
Claim l.928-930: "the choice between two diversity metrics is worth a fraction of a percent of index, and prediction accuracy is worth tens of percent" (verified verbatim). Evidence: nothing in the chapter compares index outcomes across diversity metrics; the realised-gain difference between error kinds is "not a result" (l.888-892); accuracy effect is one scale, 20 to 60 seeds (l.825-828). Resolution test: compute both losses in one unit with standard errors, or delete the sentence.

**07-X4. Finding 4 is confounded with search effort yet feeds the prescription. Major, not blocking. (R1-M3, R2-M2, R3-M3)**
Claim l.583-604, 956-964, 1062-1069. Evidence l.554-556 (neither arm is `sel_de()`), l.606-662 (3 seeds, unconverged hybrid arm, NP unrecorded, line arm satisfies the cap by decoder construction, l.615-616, 650, 652-655). The drop-in code (l.1072 `eval: false`) uses undefined objects and a different budget from the benchmark; nothing checks it runs. Resolution test: soften "beat" (l.960) to "ahead at unequal effort", demote to a preview, or run a matched-NP arm and execute the drop-in once at teaching scale.

**07-X5. Finding 5 error generator builds in the conclusion; link to GBLUP unmeasured. Major, not blocking. (R1-M5, R2-M3, R3-M4)**
Claim l.880-887, 894-899, 902-920. Error is Cholesky of f (l.686-688, 702) and alpha is measured on the same f (l.730, 845). The "families" mechanism is untested (l.898-899); GBLUP link is "order of magnitude" only (l.675-681); r is nominal (l.690-692). One scale. Resolution test: add an arm with centred VanRaden G error covariance, or frame as "under an f-structured generator"; run the family-count diagnostic named at l.899.

**07-X6. Band result lacks the random-subset null the book otherwise demands. Major. (R1-M2 part, R2-M5)**
Claim l.444-450, 505, 952-954. n in band, share by strategy, span among random selections only, and span as fraction of 2m or as a z-score are not reported; the same median-centred band is applied at two scales and the factors printed side by side while declared non-comparable (l.517-520). Resolution test: report within-band n by strategy and the random-only span; fix the band on a quantile reference or drop the side-by-side.

**07-X7. Prose hard-codes values and seed handling needs tightening. Major-low. (R2-M6, R2-M7, R1-m7, R3-m3)**
l.817 "this value is negative"; l.431-443 list versus the computed count (l.430); l.247 fig-alt hours; l.907 4.129% at B = 2000 while other chunks use B = 400 (l.694, 699) and 500 (l.1076), with no Monte Carlo error on alpha; l.707 `set.seed()` inside `predicted()` resets the session RNG; the 20 to 60 seed extension (l.834, 891) is optional stopping. Frozen chunks hide drift. Resolution test: inline-compute or `stopifnot`, one B with its spread, explicit seeds, disclose the extension as exploratory.

## Single-reviewer concerns worth the ruling agent's attention
- 07-X8 (R2-M5, minor-major). Cost "line route cheaper only at large n" compares points at different (N, n, m), L unstated (l.300-310); timings machine-unrecorded (l.255, 269-276). State L, m, n per point or give order of magnitude only. Also R3-m4, that l.300-310 qualifies the "never needed" title of Finding 1 (l.79).
- 07-X9 (R2-m1, R2-m2). Two of ten identity columns have no producer (l.166-169) yet the table at l.175-191 reports them as verified; "thirty per row" is hearsay (l.163-164); the Finding 1 live check is one selection (l.199-208), the sweep is cached (l.156-163).
- 07-X10 (R3-m5). The caveat that f^L may not hold for centred matrices (VanRaden) and that the choice of f^L "remains open" (l.1042-1058) belongs near the table.

## Minor checklist (all reviewer minors, condensed)
- Revision-log and first-person language in published text: l.357-360, 386, 394, 561, 656-662 (R2-m5, R3-m2).
- Self-referential anchors "of @sec-choosing" inside the chapter, l.36, 63, 121 (R2-m6, R2-m7).
- Opening (l.24-31) uses undefined symbols before definitions; l.25-26 "answers with two questions" wording (R3-m1, R1-m10). "Two plus three" does not match six table rows (l.38-45; R1-m1).
- F_drift row labelled monitoring but untested here; mark "untested" (l.987-991; R3-m7). No real-data check; say so in caption (R3-m8).
- Spearman rho = 1 shows monotonicity only (l.340-344; R3-m9); R^2 = 1 - 0.52^2 holds for the linear fit only (l.416; R1-m5).
- Grid of weights written twice (l.476-477); matrix-size arithmetic vs file value (l.120-125, 1009); Ns in [1/2, 1] reason (l.983-985); He definition in table (l.1021-1022); long table cells (l.40-45); GitHub-raw dependency note (l.1090-1095); one-seed teaching-scale replication band is uninformative (l.472-520).
- Finding 5 text at l.782-805 says alpha "moves little" yet reports a paired decline not indistinguishable from zero; reword to one effect size (R2-m9).

## Forensic consistency audit (manual, post-freeze)
- Passed: l.928-930 text confirmed verbatim; l.430 computes the 0.35 count while l.431-443 lists the members by hand (aggregation ambiguity, see 07-X7); l.1072 confirmed `eval: false`.
- Provenance gaps: 07-X1, 07-X9. Duplicate display risk: B sizes at l.694/907/1076 (07-X7). Arithmetic not independently re-run; scripted audit did not run.
- Not assessable here: the cached CSVs and the external studies that produced them.

## Strengths (consensus)
Finding 1 is a correct, checkable derivation with explicit assumptions and limits (l.83-93, 127-136); candid cached-versus-live provenance and withdrawn claims (l.61-77, 656-662); identity checks to 1e-12 (l.187, 204, 219); the fixed-theta residual test asks the right question for a constrained metric (l.410-416); Finding 5 uses paired within-seed contrasts and reports a null on realised gain (l.760-766, 888-892).

## Overall readout
Original and durable: the collapse and its cost consequence. Provisional: the "which metrics" ranking, which is a useful hypothesis and method but not a general recommendation. Cheapest route to clear all three blockers is rewording plus labelling (X1, X2 heading, X3 delete or compute); the rest need small in-repo runs. Advisory only; the ruling agent decides.
