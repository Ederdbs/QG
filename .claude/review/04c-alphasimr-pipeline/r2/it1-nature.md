# Nature-style bounded review, chapter 04c (AlphaSimR from the ground up), round 2, iteration 1

Concern IDs are numbered 04c-X1 to 04c-X30 in report order (Reviewer 1, then 2, then 3, Major before Minor within each). The skill's own reviewer-local ID is kept in brackets beside each number. The numbering was assigned mechanically after the three reports were frozen; no report text was changed.

## Review setup

- **Input scope** One chapter of a scientific book, `book/04c-alphasimr-pipeline.qmd` (2367 lines; Steps 1 to 7 verify AlphaSimR primitives against closed forms, Step 8 assembles reciprocal recurrent selection with a paired no-selection control and hands the result to `stage2_select()`).
- **Assessment boundary** This is a BOUNDED review of a chapter of a scientific book, not a manuscript submitted to a journal. The five Nature-style axes (originality, scientific importance, interdisciplinary readership, technical soundness, readability for nonspecialists) are applied by analogy to the chapter's own claims. No editorial decision is stated or implied, and nothing here says the chapter belongs in any journal. Other chapters are not under review and were consulted only to test statements this chapter makes about them. Non-reproducibility of the MaCS founders from `set.seed()` was ruled out as a concern in itself; reviewers judged only robustness of the claims and the strength of their wording.
- **Shared manuscript claim summary** The chapter claims that (i) the closed forms of the dominance model, heterosis, selfing, GCA/SCA and the testcross accuracy hold against AlphaSimR output; (ii) founder ascertainment in `runMacs2(split = )` raises total gene diversity with split time through sites fixed for opposite alleles while diversity at other sites falls, and the dominance share of GCA variance rises while the per se to GCA correlation falls; (iii) over 48 paired founder draws, reciprocal recurrent selection raises the A x B hybrid level and, exploratorily, spends more within-pool gene diversity than a random-elite bottleneck, while raising GD_BS and F_ST; (iv) the resulting stage-1 contract runs through `stage2_select()` unchanged.
- **Visible evidence base** The chapter source; a mechanical text extraction of its render (`docs/04c-alphasimr-pipeline.html` in the working tree, with code echoes, table values and figure alt text; the figure image itself was not viewed); `R/13_alphasimr_bridge.R`; searches of `.claude/review/THREAD.md` for statements about earlier chapters. Reviewers did their own hand arithmetic; the editor's audit below re-checked a subset.
- **Missing materials affecting confidence** The figure image; cycle-0 testcross levels (reported as NA); the bridge test file and `inst/scripts/run_alphasimr.R`; the external literature the chapter cites (Falconer and Mackay, Hallauer, Sprague and Tatum, Smith, Hazel, Kempthorne and Nordskog, Comstock et al., all declared unread or unchecked by the chapter itself); production-scale output.

## Execution notes and limitations

- **Isolation** Each reviewer ran as a separate subagent invocation (model sonnet), given the same immutable packet and only its own emphasis brief (Reviewer 1 technical validity; Reviewer 2 originality and significance; Reviewer 3 interdisciplinary readership and readability). Mutual blindness is therefore as strong as the separate invocations make it. One residual point to disclose: the three reviewers wrote working files (R scripts and logs from independent checks) into a shared scratch directory instead of their assigned subfolders. A search of that directory found no concern ledger or report text outside the three frozen reports, so no leakage was found, but the editor cannot rule out that a reviewer could have listed another's working files.
- **Interruption** All three reviewer runs were cut off by a usage limit before returning a report. No partial report existed, so nothing was frozen or rewritten. Each reviewer was resumed from its own transcript with a one-line instruction to finish its report; the resumed runs completed and returned. A resumed context is the same context, so isolation is unaffected, but each report was produced under a stop and restart.
- **Consistency sweep** The shared `nature-shared/core/consistency-sweep.md` check did NOT run: the installed skill lacks the `nature-shared/` folder. The forensic audit below covers some of the same ground (headline numbers against tables, one metric at two precisions) but is not a substitute.
- **Re-execution** The chapter was not re-run, because MaCS founders cannot be reproduced; the reproduction gate of the forensic audit is therefore recorded as not run. Values were taken from the render of the working tree (`docs/04c-alphasimr-pipeline.html`), which differs from its committed version by 5 changed lines (markup level, not inspected one by one); the committed `_freeze` json carries the same headline values.
- **Reviewer scope notes** Reviewer 3 could not verify the chapter's statements about other chapters (its THREAD.md search was cut short) and marked them not assessable. Reviewer 2 read only a truncated preview of one THREAD.md search. Reviewer 1 checked those statements and found them consistent.

---

## Reviewer reports (frozen)


### Reviewer 1 (frozen as returned; setup lines first)

Review setup lines

- **Input scope** One chapter of a book, 04c-alphasimr-pipeline.qmd (Steps 1 to 8, AlphaSimR simulation of a hybrid programme). I reviewed it as a bounded methods-and-teaching chapter, with the technical-validity lens weighted most heavily and all five Nature-style axes covered briefly.
- **Assessment boundary** This is a bounded review of a book chapter, not a journal submission. The Nature-style axes are applied by analogy to the chapter's own claims. No editorial decision is stated or implied. MaCS output is not controlled by `set.seed()`, so non-reproducibility of the numbers is not counted as a concern. I judged only whether the claims are robust to it and worded at the right strength. No forensic audit or cross-review synthesis was run.
- **Visible evidence base** The full chapter source (all 2367 lines read). The committed render values in render_text.txt, including Tables 9.1 to 9.24 and Figure 9.1. R/13_alphasimr_bridge.R (236 lines, read in full). Targeted searches of THREAD.md, used to check the chapter's statements about other chapters. I found those statements consistent with it: the no-random-arm statements about chapters 11b and 04d, the alignment inference in 05b, and the cov(d, y^2) alignment. I ran no independent R checks beyond hand arithmetic on rendered values.
- **Missing materials affecting confidence** The test file for the bridge (`test-alphasimr.R`) and `run_alphasimr.R` were not supplied. Correctness of the stage-1 mapping (line ids, `fL`, coding) is therefore only partly assessable. The chunk outputs are rendered once, so the stability of the Step 8 verdicts across founder draws cannot be checked. The cited external works (Falconer and Mackay, Hallauer, and others) are not available, and the chapter itself declines to attribute equation numbers.

Reviewer 1

- **Overall assessment**
  - The chapter is technically careful, and its first seven steps are largely well established.
    - Closed-form identities (Eq. 9.1 to 9.6) are checked against AlphaSimR output with `stopifnot` assertions.
    - Quantities such as `varD` for inbred founders, inbreeding depression, heterosis on the factorial and GCA/SCA are checked as exact identities.
    - The breeder's equation is checked over replicated draws with a stated tolerance.
    - The testcross accuracy formula is compared with simulation, and the second-order bias is measured rather than assumed away.
    - The reproducibility limit of MaCS is stated openly and used to shape the design (found once then branch, paired arms, replicated draws).
  - The weaker parts are Step 8 inferences that go beyond what the design isolates.
    - The role of dominance and of testcross-based selection is asserted but not isolated.
    - The meaning of the "response" statistic is not fully pinned down.
    - A one-part-at-a-time decomposition of the GCA dominance share is interpreted without uncertainty or an interaction term.
  - The stage-2 "same contract" demonstration is a smoke test.
  - I identify no blocking failing. The central teaching and verification claims of Steps 1 to 7 are supported. The central Step 8 claims (response and diversity loss against a paired control) are supported in direction, but their attribution and strength need tightening.

- **Who would be interested in the results, and why**
  - Breeders and quantitative geneticists who build AlphaSimR pipelines for hybrid crops, and teachers of such pipelines. The chapter gives a worked, verified path from primitives to a stage-1 contract.
  - Simulation methodologists. The explicit paired-control design and the documentation of non-seedable founders are reusable lessons.
  - Conservation and diversity-management readers, who see diversity loss under reciprocal recurrent selection (RRS) separated from the bottleneck.
  - Interest outside the field is moderate. The identities and the paired-arm design travel, but the Step 8 numbers are specific to a very small configuration.

- **Major strengths**
  - Identity checks are stated with their tolerance and asserted in code.
    - Examples are the genetic value (Eq. 9.1), `mu_HW` and inbreeding depression, `genicVarA`, heterosis (Eq. 9.3 and 9.4), and the GCA and SCA decomposition (Table 9.12).
  - The `varA_LE`, `varA_LD` and ratio decomposition of the founder variance ratio is verified arithmetically in the chapter (1.9875 + 0.3522 = 2.3397).
  - The breeder's equation is tested over 20 draws with the gap expressed in standard errors.
    - The reported gaps, largest 2.5 percent of the prediction and 1.1 standard errors, are consistent with the table values.
  - The accuracy prediction is derived with its finite-pool and sample-variance factors and compared with the textbook form.
    - The Jensen term is measured, at most 0.003.
  - The single-draw founder anecdote is replaced by 48 paired founder draws branched into both arms. Pairing is asserted at cycle 1. The chapter says openly that the arms' streams part after that.
  - Multiplicity is counted and Bonferroni points are reported.
  - Pool pooling is not assumed free. The correlation of 0.92 for `mean_tc` is measured and used to reject the noise-reduction story for that statistic.
  - The ascertainment bookkeeping explains the rise of `GD_T` with split time. It is numerically consistent, since 0.186 of sites fixed at 0.5 contributes 0.093.
  - Limits and non-measured items are declared (testers, one location, the scale, no calibration to a named pair of pools).

- **Major Concerns**

#### 04c-X1 (R1-M1) [mechanism-evidence]
- **Severity** Major
- **Blocking** No
- **Axis** mechanism-evidence
- **Claim pointer** With real meiosis and a dominance trait behind it, the A x B hybrid level responds to reciprocal recurrent selection, and the trait carries directional dominance so that testcross selection has something real to select on.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:2147-2150, 2260-2263, 1009-1011. render_text.txt Table 9.18 (d) (`GCA_dominance_share` 0.094 to 0.202, `cor_perse_GCA` 0.954 to 0.901) and Table 9.12 (0.9973).
- **Concern**
  - In the chapter's own measurements, the additive part carries 80 to 99 percent of the GCA variance. A line's own genetic value correlates 0.90 to 0.997 with its GCA.
  - Step 8 has no arm that isolates the role of dominance (an additive trait with `meanDD = 0`) and no arm that selects per se. The observed response and diversity loss are therefore equally compatible with selection that works mainly through additive merit.
  - The phrase "with a dominance trait behind it" and the claim that testcross selection "has something real to select on" carry no evidential weight in the Step 8 results.
  - The Step 6 and Step 8 sweep results point in the opposite direction, because per se value ranks combining ability closely.
  - Step 2 and Step 6 motivate the hybrid programme as one where "there is nothing a testcross can see that the line per se could not" without dominance. That motivation is not tested for its operational importance in this model.
- **Why it matters** The chapter presents the machinery as specific to dominance-driven hybrid breeding. A reader could conclude that dominance is what makes RRS work in the simulation, and the evidence does not show that.
- **Resolution test** Either add the two arms (additive control, per se arm) on the same founder draws, or reword the claims so that dominance is stated as present in the model but untested as a driver, and note that per se value already ranks GCA with r of 0.90 or more.

#### 04c-X2 (R1-M2) [statistical-rigor]
- **Severity** Major
- **Blocking** No
- **Axis** statistical-rigor
- **Claim pointer** In the split sweep, the fall of the additive part of the GCA variance accounts for more of the rise in the dominance share than the growth of the dominance part, and the covariance term is within the 5 percent point so the ratio is a partition.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1619-1646 (`gca_only`), 1714-1717, 1749-1771. render_text.txt Table 9.18 (d) and (e), Table 9.19.
- **Concern**
  - The counterfactual ratios are 0.16 (additive moved) and 0.098 (dominance moved), against endpoints 0.094 and 0.202. The two single-part contributions are about 0.066 and 0.004, summing to 0.070 of the 0.108 total. About 0.038, roughly a third, is an unreported interaction.
  - A one-at-a-time decomposition of a ratio is order dependent, and no uncertainty is given for the counterfactuals. The covariance term is held at its split-0 value, 0.026, although it is about -0.001 at split 1000.
  - The covariance term is judged negligible because its mean over 20 draws has |t| at most 1.93. Its between-draw s.d. is 0.061 at split 0, which exceeds the mean dominance variance of 0.046 there. In a single draw the covariance term is therefore of the same size as the dominance part.
  - The text itself states that |2cov| is 0.58 times `GCA_var_dom`. Non-significance with 20 draws is used as support for treating the ratio as a partition, although the chapter acknowledges it is not a bound.
  - The table's `GCA_dominance_share` (mean of ratios, 0.094) differs from the ratio of means (0.091) in the prose.
- **Why it matters** The ranked statement about which component drives the shift is one of the chapter's few mechanistic conclusions about divergence.
- **Resolution test** Report the decomposition with a draw-level bootstrap interval. Use a symmetric (Shapley-type or log-ratio) attribution that includes the interaction. Alternatively, drop the ranking and describe only the measured changes in `GCA_var_add`, `GCA_var_dom` and `GCA_cov2`.

#### 04c-X3 (R1-M3) [experimental-design]
- **Severity** Major
- **Blocking** No
- **Axis** experimental-design
- **Claim pointer** The A x B hybrid level responds to RRS, and the paired no-selection control separates the selection component from the bottleneck (drift) component.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1893-1894, 1943-1988, 2066-2117, 2147-2196. render_text.txt Table 9.21 (cycle 0 NA), Table 9.22 (control `mean_tc_A` 2.157, `mean_tc_B` 2.226, F_ST 0.558 versus 0.627), Figure 9.1.
- **Concern**
  - The response statistic `mean_tc` has no cycle-0 baseline (NA). The control's value at cycle 4 is positive and large (2.16 and 2.23) with no explanation. The founders' scale is not stated, so the reader cannot tell how much of the 4.94 in the selected arm is selection and how much is the unselected trend.
  - A natural reading is that drift-induced divergence between pools under directional dominance raises testcross value. The control's F_ST rises from about 0.24 to 0.56, and the selected arm's is higher still (0.627). The chapter says that "whether that raises heterosis is not tested".
  - The selected-minus-control difference removes this only if the effects are additive. The selected arm also differs in divergence, so part of the measured "response" may be heterosis from selection-induced divergence rather than gain in GCA.
  - Testers and pools change every cycle (acknowledged at 2284-2289), so `mean_tc` is not a fixed-reference response.
  - The direction of the response is well supported (t about 13 to 15 on 47 d.f.). The magnitude, and the attribution to gain in combining ability, are not established.
- **Why it matters** The headline of Step 8 is that RRS moves the hybrid level. Without a baseline and a decomposition, readers cannot compare the magnitude with theory or with the control's own trend.
- **Resolution test** Report cycle-0 and cycle-1 baselines. Report the control trajectory with an interpretation. Add the F_ST and GD_BS covariate to the contrast, or decompose heterosis with `heterosis_partition()` across cycles. Otherwise, narrow the wording to the sign of the contrast.

- **Minor Comments**

#### 04c-X4 (R1-m1) [statistical-rigor]
- **Severity** Minor
- **Axis** statistical-rigor
- **Affected element** Validation of Eq. 9.7 by simulation
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1142-1189, 1244-1264, 1121. render_text.txt Tables 9.13 and 9.14.
- **Issue** The corrected and textbook predictions differ by at most 0.007. The per-cell standard errors of the observed means are about 0.004 to 0.037 (from the `observed_sd` over 20 draws), so the finite-pool factors cannot be resolved by this experiment. Six of eight cells have observed below predicted, which the cell dependence (shared tester draws) may explain but the chapter does not discuss. "No cell is shown to differ" is a non-rejection at n = 20, not evidence of equivalence. The sentence at 1139-1140 ("What this chapter adds is the finite-pool and sample-variance factors") describes a refinement the data cannot discriminate.
- **Required correction** State that the experiment does not distinguish the two forms. Either report an equivalence margin or soften "adds" to "derives".

#### 04c-X5 (R1-m2) [claim-moderation]
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** The statement that the stage-1 contract comes out of Step 8 so that `stage2_select()` runs exactly as on book data
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:68-71, 2216-2256; R/13_alphasimr_bridge.R:187-200. render_text.txt Table 9.24.
- **Issue** The chapter checks only `nrow(X) == 36` and that `stage2_select()` returns. Coding of `X`, consistency of `f` with `X`, and the mapping of `ped$a`/`ped$b` onto `fL` are not shown. Table 9.24 (b) has a tiny dynamic range (GD 0.2296 to 0.2419; alpha -0.0271 to 0.0253), and its index mixes selected trait 1 with an unselected trait 2. The chapter notes that the draw may not be the same founders as replicate 1. The content is therefore a smoke test, not a contract verification.
- **Required correction** Reword as "runs without modification" and cite or add an explicit contract check, for example `all(X %in% c(0, .5, 1))` and `f` against `molecular_coancestry(X)`.

#### 04c-X6 (R1-m3) [reproducibility]
- **Severity** Minor
- **Axis** reproducibility
- **Affected element** Extrapolation from one pair of MaCS calls
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:304-320, 361-362; render_text.txt Table 9.1.
- **Issue** One pair of `runMacs()` calls supports the statements that "each runMacs() call consumes a fixed amount" of R's stream and that "two independent executions agree on every number in Steps 1 to 7 except ...". The chapter hedges elsewhere, but these two statements go beyond the single observation and are phrased as established.
- **Required correction** Qualify them as "in the pair measured".

#### 04c-X7 (R1-m4) [claim-moderation]
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** The autogamous contrast ("dominance invisible by construction", "stops at per se selection")
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:73-96, 349-358, 567-575; render_text.txt Table 9.10.
- **Issue** `varD = 0` holds for fully homozygous lines. The chapter's own Table 9.10 shows F2 to F4 means and variances that include heterosis. Selection on segregating generations in a self-pollinated programme therefore sees dominance deviations. The sentence "selecting throughout on a line's own (per se) phenotype" is true for the released line, not for every stage.
- **Required correction** Restrict the identity to fully inbred lines and mention early-generation selection.

#### 04c-X8 (R1-m5) [figures-and-tables]
- **Severity** Minor
- **Axis** figures-and-tables
- **Affected element** Heterosis size as "44.3 percent of the mid-parent" and the 4.4-unit inbreeding depression
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:728-732, 369-371; render_text.txt Tables 9.6 and 9.9.
- **Issue** The percentage depends on the arbitrary intercept `mean = 10`. The depression of 4.355 is about four founder genetic s.d. (founder varA is 1), which is far larger than typical maize inbreeding depression expressed in genetic s.d. The chapter says "not calibrated", but the percentage invites a comparison with crops.
- **Required correction** Express the effect in genetic s.d. or delete the percentage.

#### 04c-X9 (R1-m6) [mechanism-evidence]
- **Severity** Minor
- **Axis** mechanism-evidence
- **Affected element** Attribution of the residual ratio of 1.056 after three random matings to the same sampling disequilibrium
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:558-565; render_text.txt Table 9.5.
- **Issue** The residual is attributed to "that same disequilibrium" without a measurement of LD or an expectation of its decay under the map.
- **Required correction** Mark as an expectation, or add the measurement.

#### 04c-X10 (R1-m7) [statistical-rigor]
- **Severity** Minor
- **Axis** statistical-rigor
- **Affected element** Significance framing of simulation output
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1731-1747, 2066-2117, 2147-2196; render_text.txt Tables 9.19 and 9.22.
- **Issue** Verdicts (such as "beyond it") are produced by inline conditionals on `t` whose size is a function of the arbitrary number of replicates, 48 or 20. Interval estimates of effect size would be more informative and would not change the narrative between formats. Pooled gene-diversity statistics were defined after looking at the data, as the chapter states, so the Bonferroni family of 11 understates the forking. The 11 tested statistics are heavily redundant.
- **Required correction** Report paired differences with confidence intervals as the primary result and keep the verdict sentences secondary.

#### 04c-X11 (R1-m8) [figures-and-tables]
- **Severity** Minor
- **Axis** figures-and-tables
- **Affected element** The `|z| < 4` check for Table 9.10
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:812-847; render_text.txt Table 9.10.
- **Issue** A tolerance of 4 standard errors is a permissive test of an expectation identity over eight correlated rows. The values (largest |z| 1.24) show the identity holds, but the stated assertion would pass a visible bias.
- **Required correction** State the tolerance rationale, or use a joint test.

#### 04c-X12 (R1-m9) [writing-clarity]
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Readability of Step 8 paragraphs and the five-panel Table 9.18
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1648-1796, 2066-2196, 1517-1601 (and `cap_split` at 25-28).
- **Issue** The key inferences are embedded in very long paragraphs with stacked qualifications and conditionals generated from the render. A nonspecialist cannot readily extract the three or four findings, and Table 9.18 spans five panels with a long caption.
- **Required correction** Add a short "What this shows" summary box per sub-section and move the hedges into a limits list.

- **Technical failings that need to be addressed before the case is established** None is blocking. The three non-blocking Major Concerns (R1-M1 on dominance attribution, R1-M2 on the decomposition and covariance inference, R1-M3 on the baseline and attribution of the response) concern the strength of Step 8 inferences. Steps 1 to 7 are supported.

- **Assessment against Nature-style criteria**
  - **Originality** The chapter is a pedagogical assembly of known primitives with careful verification (identities, the finite-pool accuracy formula, the measured Jensen term, the paired control with the ascertainment bookkeeping). It makes no claim of a new discovery, and the distinction from prior work is stated as scope rather than as novelty.
  - **Scientific importance** The value is methodological and educational. Importance for a broad audience is limited by the small scale (12 + 12 founders, 2 testers, one location, 4 cycles) and the lack of calibration to a real pair of pools. The strongest result is the reliability of the verification and the documented MaCS caveat.
  - **Interdisciplinary readership** Moderate. The design lessons (branch from a single founder object, count tests, report spread) generalise. The biological findings are field-internal.
  - **Technical soundness** Sound for the identities, the breeder's equation and the accuracy formula. Weaker for Step 8 attribution (R1-M1 to R1-M3) and the stage-2 demonstration (R1-m2).
  - **Readability for nonspecialists** The chapter is explicit about assumptions but dense and heavily hedged, and the main findings are buried (R1-m9).

- **Recommendation posture** Supportive if the Step 8 attribution and decomposition concerns are addressed or the claims are narrowed. Steps 1 to 7 are established as they stand.


### Reviewer 2 (frozen as returned; setup lines first)

Review setup

- **Input scope** One chapter of a scientific book, 04c-alphasimr-pipeline.qmd (2367 lines). It is a step-by-step AlphaSimR construction (Steps 1 to 7) followed by an assembled reciprocal recurrent selection (RRS) experiment with a paired no-selection control (Step 8). Step 8 ends in a handoff to stage2_select().
- **Assessment boundary** This is a bounded review of a methods-and-teaching chapter, not a journal manuscript. The Nature-style axes are applied by analogy to the chapter's own claims. No editorial decision is stated or implied. The non-seedability of runMacs()/runMacs2() is not counted as a concern. I judge only whether the claims are robust to it, whether the wording matches what was measured, and whether conclusions are stated at the right strength. The consistency-sweep and forensic audit were not run by me.
- **Visible evidence base** The chapter source, the render text extraction (render_text.txt, with the book's table numbering), R/13_alphasimr_bridge.R, and keyword searches of THREAD.md (only a truncated preview of one search was read). I did a few hand arithmetic checks against the rendered tables and ran no R. Table 9.11 gaps, Table 9.13 z values, Table 9.18 contrasts and the Table 9.5 ratio decomposition reproduce from the printed numbers. Table 9.22 and Table 9.23 are also consistent with the text.
- **Missing materials affecting confidence** The figure image is not available, only its caption and alt text, so figure encoding is not assessable. The earlier chapters (5, 18, 4, 23, 24) were not read. Cross-chapter statements are taken as the chapter states them, with only a partial THREAD.md check. Production-scale outputs from inst/scripts/run_alphasimr.R are not part of the packet.

Reviewer 2

- **Overall assessment** The chapter is an honest, carefully hedged tutorial that wires AlphaSimR primitives to the book's stage-1 contract. Its algebraic checks against AlphaSimR (Steps 3, 4, 6) are asserted in code and agree with the printed numbers.

  The original and potentially useful content is concentrated in Step 8. It has three parts. The first is a founder-split sweep showing that GD_T moves with divergence through sites fixed for opposite alleles. The second is a paired no-selection control branched from one founder draw. The third is the demonstration that an AlphaSimR pipeline feeds stage2_select() unchanged.

  Originality is modest, because much of the content is textbook identities verified in software. The importance of the Step 8 findings is largely asserted through paired t statistics at a very small scale (12+12 founders, 6 elites). It is not established through effect sizes tied to anything the chapter predicts. The chapter's own motivating claim, that testcross-based selection is the hybrid-specific operation that matters, is never tested against per se selection, and the chapter's own numbers suggest that comparison is not a foregone conclusion.

- **Who would be interested in the results, and why** Readers learning AlphaSimR for hybrid programmes would use Steps 1 to 6 as a worked, verified template. Simulation users of runMacs2(split=) have a specific reason for interest. They would learn that pooled-segregating-site ascertainment can inflate total gene diversity as divergence grows, and that GCA variance falls with divergence. Breeders and population geneticists interested in diversity under RRS would care about the selection-versus-bottleneck contrast. Its interest is limited by the tiny scale and by the lack of any comparison with theory or with an alternative scheme. Outside the specialty the appeal is mainly pedagogical.

- **Major strengths**
  - Design discipline. The chapter founds pools once and branches both arms from that object (04c-alphasimr-pipeline.qmd:1866-1877, 1907-1915), and it asserts the pairing.
  - Exact identities are asserted against AlphaSimR's own genParam, gv and bv (:410-418, :600-612, :1049-1068). The Step 3 decomposition of the varA/genicVarA ratio of 2.34 into 1.99 plus 0.35 reproduces (render_text.txt, Table 9.5 and the echo).
  - Multiplicity and exploratory status are declared (:1731-1747, :2096-2117), and non-reproducibility from the seed is handled by conditional wording.
  - The Jensen term for the fixed-candidate design is measured, not waved away (Table 9.14).
  - Step 8 reports where pooling the two pools does and does not reduce noise (Table 9.22b, cor 0.92 for mean_tc, -0.21 for gd).
  - The pipeline-to-contract handoff (:2198-2256) demonstrates the seam the book is built around.

- **Major Concerns**

#### 04c-X13 (R2-M1) [novelty-significance]
- **Severity** Major
- **Blocking** No
- **Axis** novelty-significance
- **Claim pointer** The chapter presents testcross-based selection and combining-ability machinery as the hybrid-specific operation with no autogamous counterpart, and frames a line's breeding value as depending on the pool it is crossed to, not on itself alone.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:73-96; :1002-1022; :1070-1089; tbl-alphasimr-gca (:1049-1068); tbl-alphasimr-split part (d) and tbl-alphasimr-contrast (:1517-1617); tbl-alphasimr-accuracy (:1142-1189); :1266-1271; R/13_alphasimr_bridge.R:137-148.
- **Concern** The chapter's own measurements show per se genetic value correlating with exact GCA at 0.997 (Table 9.12, undifferentiated halves) and at 0.954 (split 0) falling to 0.901 (split 1000) (Table 9.18d and Table 9.19). Dominance carries 0.6 percent of GCA variance in Step 6 and 9 to 20 percent in the sweep. On these numbers per se value ranks combining ability closely, even under strong divergence.

  The scheme actually run uses two outbred testers at one location, which the chapter itself places in the "low-accuracy corner" (predicted accuracy about 0.39 to 0.51; :1266-1271, Table 9.13). A back-of-envelope calculation from the chapter's own numbers gives a per se plot phenotype accuracy against GCA of roughly 0.997 times sqrt(0.383), about 0.62 (h2_realised, Table 9.4). That is comparable to or above the 0.51 predicted for two testers at one location. This is my arithmetic, not a chapter result, and it ignores DH-versus-outbred differences.

  No arm of Step 8 selects on per se phenotype, so the experiment cannot show that testcross RRS gains anything over the simpler per se scheme the introduction contrasts it with. The "why this machinery" argument is therefore conceptual (varD is zero in inbred lines) and not demonstrated as consequential at the chapter's own parameters (meanDD 0.4, a modest directional dominance).
- **Why it matters** The significance claim of the chapter, why a hybrid programme needs this machinery, rests on a comparison that is neither run nor supported by the chapter's own correlations.
- **Resolution test** Add a per se selection arm branched from the same founder draws (the same paired design) and report the response of both arms. Alternatively, restate the introduction's claim as conceptual and say plainly that at these parameters per se value and GCA are strongly correlated and that testcross selection is not shown to outperform per se selection.

#### 04c-X14 (R2-M2) [claim-moderation]
- **Severity** Major
- **Blocking** No
- **Axis** claim-moderation
- **Claim pointer** The paired design shows that RRS responds and that selection spends more within-pool diversity than the bottleneck alone, with the correction; the control separates the selection component of the loss from the bottleneck component.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:2066-2196; tbl-alphasimr-paired (:1943-1988); tbl-alphasimr-loss (:1990-2000); render_text.txt Tables 9.22 and 9.23; R/13_alphasimr_bridge.R:85-86 (trait mean 0, var 1, not stated in the chapter at :1462-1466).
- **Concern** Importance is conveyed by paired t values (13.4 to 14.6 for response, -7.1 for gd_elite_mean, 9.5 for GD_BS). These scale with the number of founder draws the author chose (48), so they say little about whether an effect matters.
  - The response (+2.78 and +2.67 trait units) is not related to the founders' genetic standard deviation. The chapter does not state it in Step 8; the bridge sets var = 1.
  - The response is not compared with the breeder's-equation prediction that Step 6 built and verified (Tables 9.11 and 9.13). That would have closed the loop between the chapter's two halves.
  - There is no cycle-0 baseline for mean_tc (the cycle-0 row is NA, :1893). Gain per cycle is therefore visible only in the figure, which I cannot assess.
  - The diversity contrast is small against the shared loss. Relative loss is 0.579 and 0.611 (selected) against 0.508 and 0.524 (control) in pools of 12 with 6 elites from 36 DH lines. Both arms lose more than half their gene diversity in four cycles, so the setting is drift-dominated. The chapter acknowledges the scale (:2191-2196) but still words the selection-versus-bottleneck contrast as a finding.
  - The mechanism is not examined, for example how many distinct parents the elites come from.
  - The chapter states no expectation for the direction or size of the selection component, so a reader cannot tell whether the result is surprising.
- **Why it matters** The significance of the headline experiment is asserted through significance tests whose strength is set by design, and it cannot be judged against theory or the chapter's own predictions.
- **Resolution test** Report the responses as effect sizes in founder genetic standard deviations, and compare them with the Step 6 prediction using the realised intensity and accuracy. Give the selected-minus-control diversity difference as a proportion of the control's loss with an interval. State whether the direction was expected. Qualify the diversity statement as specific to this bottleneck scale.

#### 04c-X15 (R2-M3) [novelty-significance]
- **Severity** Major
- **Blocking** No
- **Axis** novelty-significance
- **Claim pointer** The chapter adds, over earlier chapters, the finite-tester-pool and sample-variance factors in the accuracy expression (Equation 9.7) and the measured Jensen term.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1133-1140; :1244-1264; tbl-alphasimr-accuracy (:1142-1189); alphasimr-accuracy-check; render_text.txt Table 9.13 and echo (max gap 0.007, max |z| 1.625 versus 1.913); tbl-alphasimr-jensen (max 0.0032).
- **Concern** The corrected and textbook predictions differ by at most 0.007 (and by 0.004 in the t8_r4 cell, 0.918 versus 0.914). The simulation's resolution is the standard error of each cell mean, observed_sd/sqrt(20). That is about 0.030 (t1_r1), 0.019 (t2_r1), 0.0098 (t8_r1) and 0.004 (t8_r4) in the printed table.

  The check cannot distinguish the corrected form from the textbook form in most cells, so it cannot show the correction is an improvement. Six of eight z values are negative, which the chapter does not discuss. The Jensen term of at most 0.003 is likewise below the resolution of the simulation it qualifies. The chapter itself says the expression is held in two earlier chapters and not repeated (:1133-1139).

  The Step 6 accuracy section is therefore a verification of a known form, not an advance. Its framing as "what this chapter adds" overstates what the design can show.
- **Why it matters** It affects how much of the chapter's claimed originality is real, and a reader may take the corrected factors as validated improvements.
- **Resolution test** Either rephrase the contribution as a consistency check on a known expression, or increase the replication (or use a formal discrimination test between the two forms) so the difference is resolvable. Alternatively state that the two forms are indistinguishable at this design.

- **Minor Comments**

#### 04c-X16 (R2-m1) [mechanism-evidence]
- **Severity** Minor
- **Axis** mechanism-evidence
- **Affected element** The ascertainment explanation of the rise of GD_T with split time.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1678-1690; chunk comments :1538-1542; render_text.txt Table 9.18 parts (a) and (c).
- **Issue** This is arguably the chapter's most reusable finding, but it is inferred and not checked directly. The statement that runMacs2() returns only sites segregating in the pooled sample is presented as a software fact with no source or direct check. The pooled-monomorphic fraction is never reported. "Entirely" is also loose. GD_T_fixed rises by about 0.088 and GD_T_other falls by about 0.058 (split 100 to split 1000), so the net rise of 0.03 is the sum of two opposing changes. The other-site decline is attributed to drift without a test.
- **Required correction** Report the fraction of sites monomorphic in the pooled sample, state the source of the ascertainment rule or verify it, and word the net rise as the sum of the two components.

#### 04c-X17 (R2-m2) [figures-and-tables]
- **Severity** Minor
- **Axis** figures-and-tables
- **Affected element** The comparison of the allele-frequency spectrum at split = 0 with Step 6.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1075-1076 (mean |1 - 2 pB| = 0.144) against :1724-1729 (0.098, computed as mean|1 - pA - pB|, pooled); render_text.txt lines 891 and 1604.
- **Issue** The two quantities differ (tester-pool frequency versus pooled frequency), yet the text sets 0.543 against 0.098 as "Step 6's two halves". Step 6's own figure was 0.144.
- **Required correction** Compare like with like (report mean |1 - 2 pB| for both), or label the statistic used at :1729.

#### 04c-X18 (R2-m3) [reproducibility]
- **Severity** Minor
- **Axis** reproducibility
- **Affected element** The Step 1 and Step 8 hedging about whether runMacs2() founders repeat from the seed.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:198-213; :220-262; :1480-1485; R/13_alphasimr_bridge.R:51-59 (the bridge documentation says the non-reproducibility was measured for two calls with the same configuration).
- **Issue** The chapter says repeatedly that runMacs2() reproducibility was not established, and attaches a "not established" note to most captions. A single additional chunk calling runMacs2() twice would settle it. The bridge documentation already states it was measured, so the chapter and the code documentation disagree about what is known.
- **Required correction** Measure runMacs2() twice in the chapter, or cite the existing measurement, and shorten the caption hedging accordingly.

#### 04c-X19 (R2-m4) [novelty-significance]
- **Severity** Minor
- **Axis** novelty-significance
- **Affected element** Step 7 (two traits and the index).
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:1273-1423; :1315-1336; :1407-1418; :1420-1423.
- **Issue** The step's added value is a numerical check that Smith-Hazel maximises the correlation (BFGS recovers it to 1e-15), which is true by definition. The step does not feed Step 8, where only trait 1 is selected, and the chapter itself states it is not about the weights = NULL default. Its contribution to the chapter's case is small and its role could be stated as illustration.
- **Required correction** State explicitly that Step 7 is illustrative, or connect it to the selection index used in Step 8's stage-2 call.

#### 04c-X20 (R2-m5) [writing-clarity]
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Opening and Step 8 prose for nonspecialist readers.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:58-71; :1648-1796; :2066-2196.
- **Issue** The chapter never states up front what the reader should take away from the eight steps. Step 8's results are written as long conditional inline text (verdict phrases generated from the render's own t), so no stable sentence says what the chapter found. Dense qualifiers, such as the multiplicity and sign-conditional wording, make the main findings hard to extract for a reader outside the specialty.
- **Required correction** Add a short summary of findings (in one paragraph) near the opening or at the end of Step 8, giving the stable conclusions with their magnitudes. Keep the render-conditional verdicts secondary.

- **Technical failings that need to be addressed before the case is established** None of the Major Concerns is Blocking Yes. R2-M1 (testcross versus per se never tested), R2-M2 (effect sizes unanchored, response not compared with the Step 6 prediction, drift-dominated scale) and R2-M3 (claimed addition not resolvable by the design) all concern the strength of the significance and novelty claims. The identity checks and the paired design are technically sound as far as the supplied material shows.

- **Assessment against Nature-style criteria**
  - **Originality** Mostly verification of known identities in AlphaSimR. The founder-split ascertainment finding and the paired-control diversity contrast are the original elements. The distinction from earlier book chapters is stated openly, but several claimed additions (Equation 9.7 factors, the Step 7 optimiser check) are not substantive.
  - **Scientific importance** Not established beyond pedagogy. The scheme is small and its comparisons are against random elites only. The effect-size anchoring and the comparison with the chapter's own predictions are missing.
  - **Interdisciplinary readership** Limited. AlphaSimR users and diversity-oriented breeders gain most.
  - **Technical soundness** Good for the asserted identities, and mostly appropriately worded for the stochastic Step 8 results. The weak points are the claimed advances (R2-M1, R2-M3) and an inference that rests on the number of replicates (R2-M2).
  - **Readability for nonspecialists** The chapter is long and heavily hedged, with no summary of findings. Formulas are clearly stated, but the conditional wording dilutes the conclusions.

- **Recommendation posture** Useful and carefully hedged teaching chapter. The significance and novelty claims need moderation or the missing per se comparison and effect-size anchoring before they are established.


### Reviewer 3 (frozen as returned; setup lines first)

Review setup

- **Input scope** One book chapter (Quarto source `04c-alphasimr-pipeline.qmd`, 2367 lines, Steps 1 to 8 plus assumptions and connections), read in full. Computed values were read from the committed render text. `R/13_alphasimr_bridge.R` was not needed for the points below.
- **Assessment boundary** This is a bounded review of a methods-and-teaching chapter. The five Nature-style axes are applied by analogy to the chapter's own claims. No editorial decision is stated or implied. The MaCS (`runMacs()`/`runMacs2()`) non-reproducibility from `set.seed()` is not itself treated as a concern. Only the wording of claims and their robustness to it are judged. The forensic consistency audit and cross-review synthesis were not run. The shared consistency-sweep folder is absent from the installed skill.
- **Visible evidence base** The chapter source, `render_text.txt` (tables 9.1 to 9.24, figure 9.1 caption and alt text, rendered inline values), and a few small arithmetic spot checks. I recomputed the following from rendered values and all agreed.
  - Paired t for mean_tc_A (13.4).
  - GD_T rise from split 100 to 1000 (about 16 standard errors).
  - The `gca_only()` ratios (0.16 and 0.098).
  - Step 7 percentages and ratios (0.2, 15, 4.1 and 4.6).
  - The breeder's-equation gap in standard-error units (1.1).
- **Missing materials affecting confidence** Figure 9.1 itself was not viewed (only caption and alt text). No cycle-0 baseline for the testcross response appears in the rendered tables (cycle 0 is NA in Table 9.21). The cross-chapter statements about chapters 22, 23 and 24 (lines 2170 to 2179) were not verified, because the targeted THREAD.md search was cut short. They are marked not assessable here.

Reviewer 3

- **Overall assessment**
  - The chapter is carefully hedged and unusually candid about what it has and has not established.
  - Its checks are repeated, and the rendered numbers I spot-checked are internally consistent.
  - Its weakness, for anyone outside quantitative genetics, is communication.
    - There is no statement anywhere of what the chapter finds.
    - Tutorial verification (Steps 1 to 7) and original-looking measurements (Step 8) are not distinguished.
    - Conclusions are written as render-dependent templates.
    - Headline effects are given in units a nonspecialist cannot anchor.
  - The evidence is, in places, stronger than the prose lets the reader see. The prose also does not separate robust results from the single borderline term.
  - No concern identified here blocks the chapter's central case.

- **Who would be interested in the results, and why**
  - Computational scientists who use stochastic simulators with external binaries. The finding that two same-seed `runMacs()` calls gave different haplotypes while R's random stream stayed identical is a generalisable silent-failure warning. The "found once, then branch" paired design is also transferable (lines 220 to 262, 1866 to 1877).
  - Population and conservation geneticists interested in how much diversity directed selection costs beyond an unselected bottleneck (Table 9.22, Table 9.23).
  - Plant and animal breeders and instructors who want a worked, checkable bridge from AlphaSimR to a diversity-constrained selection pipeline.
  - The chapter itself never says who should care or why. A broad reader must infer it.

- **Major strengths**
  - Each step reports what was measured against what was inferred, and says so explicitly.
  - Identities are asserted against AlphaSimR's own output and the tolerances are stated.
  - Replication is over 48 or 20 founder draws, with a paired no-selection control branched from one founder object.
  - The multiplicity treatment is explicit.
  - The ascertainment explanation for the GD_T rise at large split times (Table 9.18 (c)) is a clear and non-obvious reading.
  - The autogamous versus allogamous framing (lines 73 to 96) gives an outside reader a real entry point.
  - Limits of scale and calibration are stated (lines 1791 to 1796, 2284 to 2319).

- **Major Concerns**

#### 04c-X21 (R3-M1) [writing-clarity]
- **Severity** Major
- **Blocking** No
- **Axis** writing-clarity
- **Claim pointer** The chapter presents itself as a step-by-step construction (Steps 1 to 7) that Step 8 assembles into replicated reciprocal recurrent selection feeding `stage2_select()`. It does not say which parts are verification of known theory and which are new measurements.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:47-111 (opening), 1648-1796 (split sweep results), 2066-2196 (RRS results), 2258-2282 (assumptions). No summary or findings statement exists anywhere in the chapter.
- **Concern**
  - A nonspecialist cannot find, in one place, what was done, what was found and how far it extends.
  - The findings are spread through long paragraphs deep in Step 8. The split-sweep results are one paragraph and the cycle results another.
  - Steps 2 to 6 are mostly confirmations of textbook identities against AlphaSimR (equations 9.1 to 9.6). Step 8 contains new quantities such as the ascertainment decomposition of GD_T, the dominance share of GCA variance across split times, and the diversity cost relative to a paired control.
  - Nothing signals which of these is a check and which is a result.
  - Step 7 (index theory) and the accuracy grid with its Jensen correction (equation 9.7, Tables 9.13 and 9.14) are lengthy and are not used by Step 8. The chapter admits only trait 1 enters selection and that the scheme sits in the "low-accuracy corner" (lines 1266 to 1271, 1420 to 1423, 1841 to 1842).
  - Notation depends on roughly fifteen other chapters through cross-references (for example lines 1133 to 1140, 1500 to 1510).
- **Why it matters** An interdisciplinary reader cannot assess the chapter's contribution or reuse its conclusions, even though the content may be sound. The chapter's actual findings are easy to miss.
- **Resolution test** A short upfront summary would suffice. It would give the question, the design, the three or four headline results with effect sizes, the limits, and which steps are verification versus new measurement. It would also say how Steps 7 and 6.3 relate to Step 8.

#### 04c-X22 (R3-M2) [claim-moderation]
- **Severity** Major
- **Blocking** No
- **Axis** claim-moderation / writing-clarity
- **Claim pointer** Every Step 8 inference is conditional on the render. Verdict wording is generated by inline R conditionals, and the chapter says no conclusion should rest on a statistic near a critical value because founders may not repeat.
- **Evidence pointer**
  - 04c-alphasimr-pipeline.qmd:247-257 (consequence for the book).
  - 1749-1796, 2062-2064, 2086-2117, 2144-2162, 2316-2319 (conditional prose and repeated "in this render").
  - render_text.txt: Table 9.22 (a), where t = 13.4, 13.1, 14.6, -7.1, -7.0, 9.5 and 8.2 against a Bonferroni point of 2.98 and an unadjusted point of 2.01.
  - render_text.txt: Table 9.19, where t = 5.5 and -6.1 against 3.01.
  - render_text.txt: the covariance term, at 1.93 against 2.09.
- **Concern**
  - The caveat is applied uniformly. Every headline Step 8 statistic except one is far from any critical value, so the chapter's own stated rule (line 257) implies those results are robust to a redraw of founders. The chapter never says this.
  - The single borderline quantity is the GCA covariance term (|t| up to 1.93 against 2.09). That is the only place where the render-dependence actually bites.
  - Because every conclusion is hedged identically, the reader cannot tell robust from fragile.
  - The source itself does not contain the conclusions. Whole sentences are produced by `r if ...` branches. Examples are the response verdict (2088 to 2094), the Bonferroni verdicts (2104 to 2112), the "supported reading" for diversity (2160 to 2162), and the covariance and dominance wording (1750, 1756, 1781, 1784).
  - Branches the render did not take occupy the text as well. See the alternative wording for "within the two-sided 5 percent point" and for "attainable alpha ceiling at or below zero" (2236 to 2241).
  - The rendered sentence "the supported reading is therefore that selection spends more within-pool diversity than the bottleneck alone, with the correction" (render 2006) is the only reading the reader sees. Its qualifier "with the correction" is unclear.
- **Why it matters**
  - The evidence is stated at a weaker strength than it supports, while the one fragile term is lost in the general hedging.
  - Conditional templating makes the chapter harder to read, review and cite.
  - The prose can disagree with the source in an alternative render.
- **Resolution test**
  - State plainly which Step 8 conclusions sit far from critical values and are robust to a founder redraw, and which single quantity sits near one.
  - Write the conclusions as fixed prose, with numbers pulled in by inline values only.
  - Keep any conditional verdict wording out of the headline sentences.

#### 04c-X23 (R3-M3) [claim-moderation]
- **Severity** Major
- **Blocking** No
- **Axis** claim-moderation / writing-clarity
- **Claim pointer** Reciprocal recurrent selection raises the hybrid level and costs more within-pool diversity than a random-elite bottleneck alone. Divergence between pools is larger under selection (GD_BS and F_ST).
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:2066-2117, 2140-2162, 2179-2196. render_text.txt: Table 9.22 (a), Table 9.23, Table 9.21 (cycle 0 is NA).
- **Concern**
  - Magnitudes are given only in raw units that an outsider cannot read.
    - The response is "+2.78 trait units". Nothing relates this to the trait's genetic standard deviation, to a per-cycle gain, or to the cycle-0 level (not reported).
    - The diversity effect is "-0.018" in units of 1 - mean coancestry.
  - Table 9.23 gives the relative loss (selected 0.579 and 0.611 against control 0.508 and 0.524). Its numbers are never quoted in prose, and no test is attached to that table. The inference rests on the pooled t of Table 9.22.
  - The control itself loses roughly half of the pool's gene diversity in four cycles. That signals that the scale of the bottleneck (12 founders, 6 elites kept, 2 testers at one location) dominates, which the chapter acknowledges only as a general scale limit (lines 2191 to 2196).
  - The result "selection spends more diversity than drift" is expected in direction. Its practical size relative to the bottleneck is what an outsider would want, and it is not stated.
  - The larger GD_BS and F_ST under selection are not shown to relate to heterosis. The chapter says so (2181 to 2189), but F_ST falls out partly mechanically as within-pool diversity falls faster in the selected arm (F_ST = GD_BS / GD_T, and GD_T is not recorded).
- **Why it matters** A reader from conservation genetics or breeding management cannot judge whether the diversity cost is large, small or an artefact of the miniature design. Raw-unit differences invite over- or under-reading.
- **Resolution test**
  - Report the response as a multiple of the genetic standard deviation and per cycle, with the cycle-0 level.
  - Quote the relative diversity losses from Table 9.23 in the text.
  - State explicitly how far the diversity result can be generalised given the miniature scale.
  - Give GD_T next to GD_BS so F_ST is interpretable.

- **Minor Comments**

#### 04c-X24 (R3-m1) [writing-clarity]
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Literal `t_crit` tokens in rendered prose.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:2152, 2168, 2180, 2195, 2317; render_text.txt "that response is beyond t_crit", "the GD_BS difference is beyond t_crit".
- **Issue** The backticked name `t_crit` is printed as an undefined symbol in several sentences, although its value (2.01) is quoted elsewhere.
- **Required correction** Replace the literal token with the inline value, or define the symbol once at first use.

#### 04c-X25 (R3-m2) [claim-moderation]
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** How strongly the testcross is motivated versus what the simulated numbers show.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:349-357, 567-576, 1007-1010 against 1070-1086 and render_text.txt Table 9.12 (0.997), Tables 9.18 (d) and 9.19 (0.954 to 0.901; dominance share 0.094 to 0.202).
- **Issue** The prose presents the testcross as what per se selection cannot see. In the simulated regime a line's own genetic value correlates 0.90 to 0.997 with its GCA, and the dominance part is 0.6 to 20 percent of GCA variance. The chapter notes this for Step 6 (line 1081). It is never carried into a stated take-home. An outsider could read the 0.90 to 0.997 values as typical of maize, although the model has directional dominance only, no epistasis and no G x E, and uses true genetic values.
- **Required correction** Add one sentence at the opening or in Step 8 saying that in this model per se value predicts GCA well, that the testcross adds a modest share, and that the figures are model-specific.

#### 04c-X26 (R3-m3) [figures-and-tables]
- **Severity** Minor
- **Axis** figures-and-tables / writing-clarity
- **Affected element** Table 9.24 (b) interpretation.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:2216-2256; render_text.txt Table 9.24 (b).
- **Issue** The table is shown, and the text then discusses the case where the alpha ceiling is at or below zero. This render has a positive ceiling (0.0253), with the DE_alpha rows differing from truncation and the ceiling row equal to ref_truncation. Nothing explains what the rows show (index 1.165 to 1.218 against GD 0.236 to 0.230), nor why alpha is labelled in percent while the column shows fractions.
- **Required correction** Add two sentences reading the table as rendered, and clarify the alpha labelling.

#### 04c-X27 (R3-m4) [writing-clarity]
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Repeated "founders... reproducible... not established" boilerplate.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:20-21, 33, 35, 38, 41, 43, 1452, 2001-2010; rendered in the captions of Tables 9.17, 9.18, 9.20 to 9.24 and Figure 9.1.
- **Issue** The same sentence is appended to roughly ten captions, which dilutes the real point in the Step 1 callout.
- **Required correction** State it once, with a pointer, and keep a short symbol or footnote in captions.

#### 04c-X28 (R3-m5) [writing-clarity]
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Jargon and symbol load.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:61 (RRS), 1012 (GCA, SCA), 596-597 (alpha overloaded), 950 (r), 1094-1096 (t).
- **Issue** Heterosis, testcross, tester, DH, GCA/SCA, F_ST, Bonferroni and Jensen appear before or without lay definitions. Alpha, r and t each carry two meanings in the chapter, which the text flags but does not remove.
- **Required correction** Add a short glossary or first-use callout, and consider renaming the overloaded symbols.

#### 04c-X29 (R3-m6) [claim-moderation]
- **Severity** Minor
- **Axis** claim-moderation / reproducibility
- **Affected element** Claim that two executions agree on every number in Steps 1 to 7.
- **Evidence pointer** 04c-alphasimr-pipeline.qmd:318-320; render_text.txt Table 9.1.
- **Issue** The claim rests on one same-seed pair of `quickHaplo()` calls plus chunk-order reasoning. No second execution is reported.
- **Required correction** Word it as expected and reasoned, or report a second execution.

#### 04c-X30 (R3-m7) [statistical-rigor]
- **Severity** Minor
- **Axis** statistical-rigor
- **Affected element** Sign pattern of z in Table 9.13.
- **Evidence pointer** render_text.txt Table 9.13 (z = -0.61, 0.20, -1.39, -1.63, -0.26, -1.03, -0.92, 0.91); 04c-alphasimr-pipeline.qmd:1253-1259.
- **Issue** Six of eight cells have the observed mean below the prediction, and the cells share tester draws. The text concludes only that "no cell is shown to differ" and does not discuss a consistent sign.
- **Required correction** One sentence noting the sign pattern and that cells are not independent.

- **Technical failings that need to be addressed before the case is established**
  - None are Blocking Yes. R3-M1 to R3-M3 are Major, non-blocking, concerning clarity, calibration of hedging, and anchoring of effect sizes.

- **Assessment against Nature-style criteria**
  - Originality: some Step 8 measurements are new in kind (ascertainment decomposition of GD_T, dominance share of GCA variance across split times, paired-control diversity cost). Steps 1 to 7 are largely reconstruction and verification. The chapter does not distinguish the two (R3-M1).
  - Scientific importance: the reproducibility lesson and the paired "found once, then branch" design are broadly useful. The breeding results are field-internal and small-scale. Importance beyond the specialty is plausible but not argued.
  - Interdisciplinary readership: interest exists (R3 audiences above) but is not framed, and the chapter depends on many cross-references.
  - Technical soundness: what I checked is consistent and conservatively stated. The main technical gaps are interpretive (magnitudes, F_ST denominator, effect anchoring).
  - Readability for nonspecialists: the weakest axis. It is hampered by a missing summary, conditional render-driven prose, a literal `t_crit` token, boilerplate captions and uniform hedging.

- **Recommendation posture** Technically careful but not yet accessible. Supportive if a plain summary of findings and limits is added, conditional prose is replaced by fixed conclusions, and effect sizes are put on interpretable scales.


---

## Cross-review synthesis (post-review; not shown to reviewers)

Counts over the three frozen reports. Major Concerns 9 (Reviewer 1 three, Reviewer 2 three, Reviewer 3 three). Minor Comments 21 (nine, five, seven). Blocking Yes 0. No reviewer marked any concern blocking and no consensus blocking concern exists.

Mapping of IDs. Reviewer 1 is 04c-X1 to X3 (R1-M1 to M3) and X4 to X12 (R1-m1 to m9). Reviewer 2 is 04c-X13 to X15 (R2-M1 to M3) and X16 to X20 (R2-m1 to m5). Reviewer 3 is 04c-X21 to X23 (R3-M1 to M3) and X24 to X30 (R3-m1 to m7).

- **Consensus strengths** All three reviewers independently credit the same four things. Closed forms (genetic value, inbreeding depression, genic variance, heterosis, GCA and SCA) are asserted in code against AlphaSimR's own output with stated tolerances. The founder object is drawn once and both arms are branched from it, with the pairing asserted at cycle 1. Multiplicity is counted, Bonferroni points are given, and diversity conclusions are labelled exploratory. Limits of scale and calibration are declared. Reviewers 1 and 3 also single out the ascertainment bookkeeping for the rise of GD_T with split time as a clear reading, and Reviewer 2 calls it the chapter's most reusable finding.
- **Consensus blocking concerns** None identified. No concern was marked Blocking Yes by any reviewer.
- **Other consensus major concerns** Five underlying concerns were raised independently by at least two reports.
  1. **Testcross and dominance are not shown to matter in the chapter's own model.** Per se genetic value correlates 0.997 with exact GCA in Step 6 and 0.954 falling to 0.901 across the split sweep, the dominance part is 0.6 to 20 percent of GCA variance, and no Step 8 arm selects per se or removes dominance. Raised as Major by 04c-X1 (R1-M1) and 04c-X13 (R2-M1), as Minor by 04c-X25 (R3-m2). Non-blocking.
  2. **Step 8's headline effects are not anchored.** No cycle-0 testcross baseline, no scale in genetic standard deviations, no comparison with the breeder's-equation prediction built in Step 6, a control that itself loses more than half its gene diversity (drift-dominated at 12 founders and 6 elites), and an F_ST that moves with its unreported denominator. 04c-X3 (R1-M3), 04c-X14 (R2-M2), 04c-X23 (R3-M3). All Major, non-blocking.
  3. **No stable statement of findings, and uniform render-conditional hedging.** The chapter has no summary of what was found, steps that verify known identities are not separated from steps that measure something new, and Step 8 conclusions are produced by inline conditionals applied with equal hedging to results far from any critical value and to the one borderline term. 04c-X21 (R3-M1), 04c-X22 (R3-M2) Major; 04c-X20 (R2-m5), 04c-X12 (R1-m9), 04c-X10 (R1-m7) Minor.
  4. **The finite-pool and sample-variance correction of the accuracy expression cannot be resolved by the design.** Corrected and textbook predictions differ by at most 0.006 to 0.007, cell standard errors run from about 0.004 to 0.036, six of eight z values are negative, and "what this chapter adds" overstates what 20 draws can show. 04c-X15 (R2-M3) Major; 04c-X4 (R1-m1), 04c-X30 (R3-m7) Minor.
  5. **One pair of MaCS calls carries more than it can.** The claim that two executions agree on every Step 1 to 7 number and that each MaCS call consumes a fixed amount of R's stream are stated as established from one pair. 04c-X6 (R1-m3), 04c-X29 (R3-m6). Related single-reviewer items are the ten-caption boilerplate (04c-X27) and the unmeasured `runMacs2()` repeatability against the bridge documentation (04c-X18).
- **Where emphasis differs across reviewers**
  - Reviewer 1 alone examined the statistics of the split sweep and the stage-2 handoff. 04c-X2 (R1-M2) holds that the one-part-at-a-time ranking of what drives the dominance share has no uncertainty, leaves about a third of the change as an unreported interaction, and rests on a covariance term whose between-draw s.d. (0.061) exceeds the mean dominance variance (0.046) at split 0. 04c-X5 (R1-m2) calls the stage-2 demonstration a smoke test. Also single-reviewer: the autogamous contrast ignores early-generation selection (04c-X7), heterosis of 44 percent and an inbreeding depression near four genetic s.d. invite crop comparisons (04c-X8), the residual variance ratio is attributed to disequilibrium without a measurement (04c-X9), and the `|z| < 4` assertion is permissive (04c-X11).
  - Reviewer 2 alone asks whether the ascertainment rule of `runMacs2()` is a checked fact (04c-X16), calls Step 7 illustrative rather than load-bearing (04c-X19), and flags the spectrum comparison at the start of the sweep prose (04c-X17; see the audit reconciliation below).
  - Reviewer 3 alone reports the literal `t_crit` token in rendered prose (04c-X24, confirmed by the audit), reads Table 9.24 (b) against the not-taken branch of the text (04c-X26), and lists jargon and overloaded symbols (04c-X28).
  - Weighting differs on item 1 above. Reviewers 1 and 2 treat it as a Major validity or significance concern, Reviewer 3 as a Minor wording point. Reviewer 3 weights readability more heavily and Reviewer 1 weights inference on Step 8 more heavily, as their briefs direct.
- **Forensic consistency findings** (editor pass, run after the reports were frozen; kept separate from consensus)

  | Audit ID | Status | Location | Check and result | Reviewer overlap |
  |---|---|---|---|---|
  | AUD-01 | passed | Table 9.22 and Table 9.23; qmd 2066-2145 | Paired t equals diff_mean over diff_sd/sqrt(48) (13.4 for mean_tc_A); selected minus control reproduces from the arm means (gd_A 0.093 - 0.109); the pooled s.d. reproduces from the two per-pool s.d. and correlation (0.0173 for gd_elite with r = -0.21; 1.40 for mean_tc with r = 0.92); both loss rows imply the same cycle-0 value (0.221 and 0.2185); 11 statistics, critical points 2.01 and 2.98 recomputed | none needed |
  | AUD-02 | passed | Table 9.18 (a) to (c); qmd 1648-1690 | 0.186 x 0.5 = 0.093; 0.093 + 0.237 = 0.330 = GD_T at split 1000; 0.007/0.31 and 0.187/0.33 reproduce F_ST; the 16 standard errors from split 100 to 1000 reproduce | none needed |
  | AUD-03 | passed | Table 9.18 (d), Table 9.19; qmd 1692-1796 | add + dom + cov2 equals GCA_var at split 0 and split 1000; the `gca_only()` ratios 0.16 and 0.098 reproduce from the means; 2 of 7 statistics beyond 3.01 and the 1.93 against 2.09 statement reproduce | 04c-X2 (R1-M2) rests on these numbers |
  | AUD-04 | passed with note | Table 9.13; qmd 1244-1264 | Six of eight z are negative (-0.61, 0.20, -1.39, -1.63, -0.26, -1.03, -0.92, 0.91); maximum corrected-versus-textbook gap 0.006 to 0.007; cell s.e. from observed_sd/sqrt(20) range 0.004 to 0.036 | 04c-X4, X15, X30 confirmed |
  | AUD-05 | unresolved_input_needed | Table 9.18 (d) and (e), Table 9.19; qmd 1772-1783 | `GCA_var_dom` is 0.046, 0.045, 0.076, 0.050 at splits 0, 10, 100, 1000 (s.d. 0.016, 0.021, 0.041, 0.042). The chapter tests only the extremes (t = 0.4, "not distinguishable from zero"). From the rounded table, split 100 against split 0 gives t of about 3.0 for the dominance variance and about 4.1 for the dominance share, about at the declared Bonferroni point 3.01 for the first. The non-monotone shape is what the chapter's own algebra (weights up, p q down) predicts, and a two-point contrast cannot see it. Per-draw values are needed to settle it. | none; not raised by any reviewer |
  | AUD-06 | confirmed_internal_error (presentation) | qmd 2152, 2168, 2180, 2195, 2317; render text | The backticked token `t_crit` is printed literally in prose ("beyond t_crit") and is only given a value at 2168. A defect of the render, not of any number | 04c-X24 (R3-m1) |
  | AUD-07 | aggregation_ambiguity | qmd 1075-1076 against 1724-1729 | Two different statistics both described as Step 6's allele-frequency spread, mean |1 - 2 pB| = 0.144 (tester pool) and mean |1 - pA - pB| = 0.098 (pooled). The comparison at 1728-1729 (0.543 against 0.098) is like for like, so it is not an error. The chapter does not say that the two Step 6 numbers are different statistics | 04c-X17 (R2-m2), partly |
  | AUD-08 | passed | qmd 1721 | "Both correlations are below the 0.997" holds (0.954, 0.901); the sentence is hard-coded, not conditional | none needed |
  | AUD-09 | not_assessable | whole chapter | Reproduction gate not run. MaCS founders do not repeat, so the headline numbers cannot be regenerated; values were read from the render in the working tree (`docs/04c-alphasimr-pipeline.html`, whose last commit post-dates the last commit of the chapter source and the bridge; the working copy carries 5 uncommitted changed lines, markup level, not inspected one by one, and the committed `_freeze` json shows the same paired t of -7.1) | none |

  Audit-driven reconciliation. (a) 04c-X17 (R2-m2) is partly mistaken in its premise, because the sweep comparison is like for like; the live residual is that two Step 6 spread statistics appear without a note that they differ (AUD-07). (b) 04c-X3 (R1-M3) states that the control's F_ST rises from about 0.24 to 0.56; replicate 1 gives 0.239 at cycle 0 and the 48-draw control mean at cycle 4 is 0.558, so the figure holds (the 0.24 is one draw's cycle 0). (c) AUD-05 bears on 04c-X2 (R1-M2): a two-point contrast hides a rise-then-fall of the dominance part of GCA variance, which strengthens the case for reporting the decomposition at all four splits with intervals. (d) Reviewer 2's back-of-envelope accuracy of about 0.62 for a per se plot phenotype (04c-X13) is the reviewer's own arithmetic, not a chapter result, and was not re-verified.
- **Minor revision checklist** (deduplicated; original IDs kept)
  - Add one paragraph of stable findings near the opening or at the end of Step 8, say which steps verify known identities and which measure something new, and keep render-conditional verdict wording secondary (04c-X20, X12, X21, X22).
  - Report paired differences with intervals as the primary Step 8 result (04c-X10); put the response in genetic standard deviations, with the cycle-0 level and the control's own trajectory (04c-X3, X14, X23).
  - Replace the literal `t_crit` token with its value or define it at first use (04c-X24).
  - Say once, with a pointer, that founders from `runMacs2()` are not shown to repeat, and shorten the ten captions that repeat it (04c-X27); qualify the two statements that extrapolate from one pair (04c-X6, X29); reconcile with the bridge documentation or measure `runMacs2()` (04c-X18).
  - Reword "what this chapter adds" for the accuracy expression as a consistency check and note the sign pattern of z (04c-X4, X15, X30).
  - Read Table 9.24 (b) as rendered (the ceiling is positive here) and reword "runs unchanged" as a smoke test unless a contract check is added (04c-X5, X26).
  - Restrict `varD = 0` to fully inbred lines and mention early-generation selection (04c-X7); express heterosis and depression in genetic standard deviations (04c-X8).
  - Verify or cite the pooled-sample ascertainment rule and word the GD_T rise as the sum of two opposing components (04c-X16).
  - Say that the two Step 6 spread statistics differ (04c-X17); mark the disequilibrium attribution as an expectation (04c-X9); justify the `|z| < 4` tolerance (04c-X11); add a short glossary and consider renaming overloaded symbols (04c-X28); state that Step 7 is illustrative (04c-X19).
- **Broad-interest / significance readout** Potentially interesting, not demonstrated as of broad importance. Outside quantitative genetics the transferable pieces are the silent-failure lesson for simulators that hand work to an external binary and the design of founding once and branching both arms. The breeding results (response to selection, diversity cost against a bottleneck, the divergence sweep) are specific to a miniature configuration of 12 founders per pool, 6 elites, 2 testers and 4 cycles, and are not anchored to a prediction or to a calibrated pool pair. The chapter does not itself say who should care or why.
- **Most important issues to resolve before a strong Nature-style case is established**
  1. Show or withdraw the implication that testcross selection and dominance matter in this model, with a per se arm and an additive control on the same founder draws, or reword (04c-X1, X13, X25).
  2. Anchor the Step 8 response and diversity effects against a baseline, a genetic standard deviation, the Step 6 prediction and the drift-dominated scale (04c-X3, X14, X23).
  3. Put the findings in stable prose with effect sizes and intervals, and separate robust results from the one borderline term (04c-X21, X22, X20, X12, X10).
  4. Report the sweep decomposition and the dominance variance at all four split times with intervals before ranking what drives the dominance share (04c-X2, AUD-05).
  5. Moderate the claimed addition in the accuracy expression and the stage-2 "unchanged" wording (04c-X15, X4, X30, X5, X26).

## Risk / unsupported claims

- **Significance claims not established by the supplied evidence** That testcross-based selection is what a hybrid programme needs, in this model (04c-X1, X13, X25); that selection spends more within-pool diversity than a bottleneck alone, which the chapter itself calls exploratory and which is measured only at 12 founders per pool and 6 elites (04c-X14, X23).
- **Missing controls or comparisons** No per se selection arm, no additive-trait arm, no comparison of the observed response with the Step 6 breeder's-equation prediction, no cycle-0 testcross baseline, no draw-level interval on the sweep decomposition, no contrast at the intermediate split times (AUD-05).
- **Claimed novelty that the design cannot resolve** The finite-pool and sample-variance factors of the accuracy expression (04c-X15, X4).
- **Not verified from the supplied material** That `runMacs2()` returns only sites segregating in the pooled sample (04c-X16); the stage-1 coding and `fL` mapping beyond a row count (04c-X5); the chapter's statements about other chapters, which Reviewer 1 found consistent and Reviewer 3 could not check; the figure image; every external citation, which the chapter declares unread.
- **Readability claims that cannot be assessed from the excerpt** Figure legibility and the HTML and Typst rendering of subtable references and caption expressions.
- **Partial material** This review relied on the committed render for every computed value and did not re-execute the chapter. The consistency sweep did not run. Each reviewer report was produced across a usage-limit interruption and resumption.
