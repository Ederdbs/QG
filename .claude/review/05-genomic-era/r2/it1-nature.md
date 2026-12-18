# Round 2, iteration 1: nature-reviewer (advisory) on book/05-genomic-era.qmd

## Review setup

- **Input scope.** One chapter, `book/05-genomic-era.qmd` (2175 lines), read in full as source. Frozen inline values were read only from `book/_freeze/05-genomic-era/execute-results/html.json` for a few passages (cited where used). Nothing was re-executed.
- **Assessment boundary.** A chapter of a Quarto book on hybrid selection under a diversity constraint (quantitative genetics), not a manuscript. Judged as a self-contained teaching-plus-evidence unit. `.claude/review/THREAD.md` was used only as the record of what earlier chapters establish (for example the F_hom/F_drift gap promised by 01, and the settled attributions). Journal-fit and "Nature breadth" axes are applied only loosely, as readability and significance for a mixed audience.
- **Shared claim summary.** (1) Constraining diversity through identity by state on a marker panel leaves an unmonitored price in the lens not constrained (opening, 05:31-39). (2) F_hom - F_drift equals an exact covariance term (05:512-528, verified on live data 05:537-579). (3) A seven-step monitoring protocol (frozen base, both lenses, covariance, log(1-F) regression, split-panel audit, pool-level reading, rank check) with a check and a failure mode per step. (4) Meuwissen et al. (2020) results are transcribed, not reproduced (05:830-831).
- **Visible evidence base.** The chapter's own R chunks and `stopifnot()` identities; a transcribed eight-scheme table (05:770-779); a few inline frozen values.
- **Missing materials affecting confidence.**
  - The installed copy of the skill lacks `nature-shared/` and `scripts/`. **Those checks did not run**, including the consistency-sweep that `SKILL.md` line 161 points to. The forensic pass below was done by hand from `references/forensic-consistency-audit.md` and is partial.
  - Meuwissen et al. (2020), Falconer & Mackay (1996), Wright (1922) and Caballero & Toro (2002) were not available to me. Quoted passages and the numbers of `ref_res` (05:775-778) are **not assessable** against source.
  - No rendered figure was inspected.
- **Reviewer isolation.** I did not spawn subagents. The three reviewers below are three emphasis passes by one invocation in one context. **Mutual blindness is not guaranteed.** Overlap between them is natural and not a consensus signal. Treat the "Reviewers" as lenses, not as independent referees.

Emphasis briefs, fixed before writing: R1 validity of the central inference; R2 statistics, reproducibility and scale of effects; R3 significance, scope and readability.

---

## Reviewer 1 (emphasis: validity of the central inference)

**Overall assessment.** The algebra is sound and checked at machine precision (05:537-579, 05:1880-1897). The chapter is unusually honest about what it did not measure. Its weakness is not error but a mismatch: the headline warning is stronger than anything the chapter's own runs show, and the one illustrative arm is an identity.

**Major strengths.** Identities enforced by `stopifnot()` on every render. The distinction between merged-pool gene diversity and realised F1 heterozygosity (05:254-305) is correct and useful. The seed-sweep discipline (twenty founder draws) is applied where a single draw would have misled (05:357-414, 05:1043-1068).

### Major concerns

- **Concern ID** 05-X1
  - **Severity** Major. **Blocking** No.
  - **Axis** Technical soundness.
  - **Claim pointer** 05:31-39 (the warning blockquote), 05:1812-1840 ("The diagnostic nobody runs"), 05:1114-1127 (Step 2 Check).
  - **Evidence pointer** 05:1070-1092 and frozen text (html.json): over twenty draws the max-diversity plan read on the full panel has an F_drift z between -1.6 and 1.5, above 0 on 11 of 20, above 2 on 0 of 20.
  - **Concern.** The opening says you "pay an unmonitored price in the metric you did not write" when you constrain a G-type matrix. The chapter runs no optimiser constrained on G_VR2 or any drift-lens matrix, so the claim for the scheme it names (05:36-39) is not exercised. The only scheme run is a single greedy step on molecular coancestry (a G_0.5 stand-in, 05:976-977). For that scheme the chapter finds a lens divergence (cov_diag negative, F_hom negative) and **no measurable drift excess** on the full panel. The Meuwissen drift overshoot of G_0.5 (dF_drift 0.0176 against 0.005, 05:1079-1082) is not reproduced. The covariance is real; the "hidden bill" in the lens not constrained is shown only on half panels (05:1605-1612), with no mechanism offered.
  - **Why it matters.** A reader leaves with the generic warning, and a practitioner may act on it for a case the chapter shows a null for. The text does say "not a general statement" (05:1078), but the framing sentences (05:31-39, 05:1118-1120, 05:1817-1820) are unqualified.
  - **Resolution test.** Either (a) restate the opening and the callout as a claim about Meuwissen's results plus an algebraic identity, with the chapter's own full-panel null stated beside it; or (b) add a recurrent run (a few cycles of constrained selection, even at teaching scale) where the constrained lens meets its target and the other lens is read on held-out loci. One of the two should be visible in the first screen of the chapter.

- **Concern ID** 05-X2
  - **Severity** Major. **Blocking** No.
  - **Axis** Technical soundness; originality of the evidence.
  - **Claim pointer** 05:1450-1459 ("a rule that pushes frequencies toward 0.5 generates exactly the negative covariance ... with no selection whatsoever"), figure caption 05:1376-1394 ("the divergence ... is produced by the management rule alone").
  - **Evidence pointer** 05:1190 (`p + pull * (0.5 - p)`), 05:642-643 (the same algebra asserted: `cov_diag = -2 * 0.05 * kappa`), 05:1083-1089.
  - **Concern.** In `pool_traj()` the pull is a deterministic displacement proportional to (0.5 - p). The covariance with (p0 - 0.5) is then negative by construction, and `tbl-era-maf-weight` already proves this to machine precision. The Step 4 managed arm and its figure panel therefore illustrate an identity; they do not test whether a diversity optimiser induces such a pull. The only empirical estimate of the pull in the chapter, the slope for the greedy plan (05:1004-1016, 05:1085-1089), is reported as roughly an order smaller than the stipulated 0.05 (value computed at render; the text says "about N times smaller"). So the stock ratio shown in the figure and caption (05:1388, 05:1442) is a property of the stipulated pull, and the caption's "the divergence is produced by the management rule alone" is true only of a rule that is itself the covariance.
  - **Why it matters.** The panel is the chapter's visual argument for the Meuwissen mechanism. It cannot discriminate that mechanism from its absence.
  - **Resolution test.** Re-run the managed arm with the pull set to the measured value, or show a panel in which the pull emerges from a stated optimiser acting on drifting frequencies. At minimum, change the caption so that it says the divergence is the algebraic consequence of a stipulated pull of that size and that the measured pull is smaller.

- **Concern ID** 05-X3
  - **Severity** Major. **Blocking** No.
  - **Axis** Technical soundness.
  - **Claim pointer** 05:1714-1734 ("Read as divergence, that looks like a gain in heterosis potential. It is not").
  - **Evidence pointer** 05:346-355 and frozen text: truncation on data seed 1 has realised F1 heterozygosity 0.3646 against a null mean of 0.3617, z = 2.51, 0.3% of subsets at or above; 05:377-383 (negative on 7 of 20 draws, above 2 on 4); 05:405-414.
  - **Concern.** Step 6 states flatly that the rise of GD_BS and F_ST under truncation "is not" a gain, because it is an artefact of usage concentration. But 05:405-414 says GD_BS is computed from line-usage weights and is "not evidence on the pairs actually kept", and the realised-pair measurement on the very draw used in Step 6 is **above** the null (z = 2.51), with a sign that changes across draws. So the realised data neither support nor refute "not a gain"; the algebra explains why the **statistic** moves, which is a different claim from what the **germplasm** does. Heterosis potential also depends on the dominance direction (A7, 05:145-148), which this chapter excludes by design.
  - **Why it matters.** "It is not" is the chapter's prescription in Trap-3 form (hold F_ST in a band). The prescription is plausible, but it is stated as measured when the chapter's own measurement is ambiguous.
  - **Resolution test.** Reword to "the rise is expected from line-usage weights alone and cannot be read as divergence; whether the selected pairs are in fact more heterozygous is draw-dependent (05:377-398) and not settled here". Or, better, show the effect on a pair-level quantity across the twenty draws next to the GD_BS change.

### Minor comments

- **Concern ID** 05-m1. **Affected element** Step 1 "exactly zero" (05:906-928) and `tbl-era-base-zero` (05:573-579). **Evidence pointer** the `stopifnot()` at 05:922 and 05:577. **Issue.** Scoring a set against a base computed from itself gives zero by definition. Presenting it as a measured "size of the mistake" (05:187-188) is rhetorically fine but is not a finding, and the word "measures" overstates. **Required correction.** Say it is an identity that shows why the check must be on the base, not that it quantifies erosion missed.
- **Concern ID** 05-m2. **Affected element** 05:1625-1628 (audit interpretation). **Evidence pointer** 05:1500-1568. **Issue.** An F_hom sign reversal between the managed half and the audit half is the expected regression of an optimiser fitted to noise on its own markers. The chapter reads it as the lens "not generalising"; no contrast is drawn with a drift-lens optimiser, so the audit shows that any optimiser overfits its panel, not that the homozygosity lens is specifically at fault. **Required correction.** One sentence naming this reading and scoping the conclusion.

**Technical failings to be addressed before the case is established.** 05-X1, 05-X2, 05-X3.

**Assessment against Nature-style criteria.** Originality: the covariance identity and the A1-A8 scoping are the chapter's own contribution; the lens algebra is Meuwissen's. Importance: high for practitioners who optimise on G. Validity: sound algebra, overextended inference. Readability for nonspecialists: see Reviewer 3.

**Recommendation posture.** Minor-to-moderate revision. No result is wrong; two framing statements and one figure caption claim more than the runs show.

---

## Reviewer 2 (emphasis: statistics, reproducibility, scale of effects)

**Overall assessment.** Reproducibility practice is above the norm (seeds, assertions, null sizes in captions, seed families). The statistical weaknesses are the transferability of the Step 4 threshold, small effect sizes behind large z-scores, and one unexplained scale dependence.

**Major strengths.** Uses a resampled null instead of a single random draw and shows why (05:1034-1041). Reports the 20-draw ranges, not only seed 1. Declares when a deviation statistic fails in some seed families (05:1275-1286, 05:1321-1330).

### Major concerns

- **Concern ID** 05-X4
  - **Severity** Major. **Blocking** No.
  - **Axis** Technical soundness; generality.
  - **Claim pointer** Step 4 Threshold (05:1472-1483), checklist row 05:2160, Check 05:1468.
  - **Evidence pointer** 05:1247-1252 (series are means over `n_rep = 20` replicates of m loci each), 05:1277 (R2 >= 0.999), 05:1372 (R2 < 0.995 asserted for the managed arm), 05:1478-1481 (thresholds "set from the same data they are read on").
  - **Concern.** The R^2 diagnostic is calibrated on a mean over 20 independent replicate trajectories, which suppresses between-replicate noise by roughly sqrt(20). A real programme has one trajectory per pool, of a few cycles, with far larger noise in log(1 - F). R^2 on such a series will be much lower even under a constant rate, so a rule "R^2 < 0.995 means non-constant rate" will fire on healthy programmes. The chapter limits the claim to "this scale only" but the checklist (05:2160) and the Step 4 Check present it as protocol. The threshold was also tuned on the data it is evaluated on (acknowledged, 05:1478-1481), and the two arms differ so strongly that any threshold between them would pass.
  - **Why it matters.** This is the one operational number a reader is likely to copy.
  - **Resolution test.** Compute R^2 on single-replicate trajectories (the 20 reps already exist) for both arms and report the distribution; give the threshold as a function of the replicate number, or replace the threshold by a curvature test (a quadratic term in the regression) with its null distribution under the constant-rate arm.

- **Concern ID** 05-X5
  - **Severity** Major. **Blocking** No.
  - **Axis** Technical soundness.
  - **Claim pointer** 05:1076-1079, 05:1605-1612 ("why is not explained here, and no mechanism is claimed").
  - **Evidence pointer** 05:1500-1578 (`tbl-era-audit-null`), 05:1043-1068 (full-panel run, same null size).
  - **Concern.** The only configuration in which the max-diversity plan pays a drift cost against random subsets is the half-panel one, and it does so on **both** halves, including the managed one. The full-panel plan pays none (z in -1.6 to 1.5). The chapter leaves this dependence unexplained although it governs whether the central warning bites at all. A cheap discriminating experiment is available: vary the managed fraction (for example m/8, m/4, m/2, m) with the same twenty draws and the same null machinery.
  - **Why it matters.** If the excess rises as the managed panel shrinks, the right reading is a panel-size effect that is relevant to real chips; if not, the half-panel result may be a feature of the odd/even split. Either way the chapter's headline depends on it.
  - **Resolution test.** A dose-response over the managed fraction, reported as z of F_drift on the held-out and the managed loci.

### Minor comments

- **Concern ID** 05-m3. **Affected element** `tbl-era-hom-two-levels-null` and prose 05:346-355. **Evidence pointer** frozen text, F_hom of truncation 0.0426 against a null mean 0.0069 (z = 9.4); F1 heterozygosity 0.3646 against 0.3617. **Issue.** Large z-scores come from a very small null s.d.; the absolute differences are 4% of heterozygosity in F_hom and 0.3 points in F1 heterozygosity. The reader gets z but, in places, not the practical size. **Required correction.** Report the absolute difference with each headline z (the chapter already does so in tables; add it to the Result paragraphs).
- **Concern ID** 05-m4. **Affected element** 05:1102-1112. **Evidence pointer** "three orders of magnitude, not two" next to a computed ratio. **Issue.** A hard-coded verbal magnitude next to a value computed at render will go stale if scale or seed changes. **Required correction.** Compute the order (`floor(log10(ratio))`) inline or drop the sentence.
- **Concern ID** 05-m5. **Affected element** `ref_res` (05:770-779), `gain_per_dF` (05:780-781). **Issue.** `gain_per_dF` divides a gain by the mean of two rates. The chapter itself says it is not the authors' device and is not robust to the denominator (05:809-815). A derived index that the text immediately withdraws as evidence is better removed from the table than hedged. **Required correction.** Drop the column or move the denominator-sensitivity comparison into the table.
- **Concern ID** 05-m6. **Affected element** all transcribed numbers in `ref_res`. **Issue.** Provenance not assessable by me (Meuwissen et al. 2020 Tables 2 and 3). The chapter says so for the caption (05:726) but not whether the transcription was independently checked. **Required correction.** A one-line statement of who checked the transcription and against which version.

### Forensic consistency audit (by hand; partial; scripts and shared files did not run)

- **Passed.** The arithmetic of 05:799-826 against `ref_res`: G_LA dF_drift 0.0049 is 2% under, dF_hom 0.0043 is 14% under; A overshoots 40% (dF_hom) and 68% (dF_drift), which the text correctly says is not "40% for both"; G_VR2(M,D) against (M,M) gain differs by 0.24%; `gain_per_dF` ordering G_LA (about 1563) above A (about 1284) and G_ROH (about 1281), with G_ROH marginally ahead (about 1685 against 1672) on dF_hom alone. The sign pattern of `gap` against the order of the two rate columns is consistent in all eight rows.
- **Passed.** The log approximation `100 * (-log(1 - 0.02)/0.02 - 1)` is 1.01%, matching "about dF/2" (05:1465-1466).
- **Passed.** `f = 0.5 + 2 Z_h Z_h'/m` and `G_0.5 = 8 Z_h Z_h'/m` follow algebraically from the definitions (05:1899-1908); the rank bound by the incidence matrix is a correct theorem and the bipartite full-factorial rank L - 1 is correct.
- **Aggregation ambiguity (declared in text).** F_hom and F_drift as computed are pooled over the two pools (05:1736-1741), and the base is (p_A + p_B)/2 only under uniform line usage (05:881-904). Stated; no hidden mixing found.
- **Provenance gap.** `[@falconer1996, Ch. 3-4]`, `Ch. 14`, `Ch. 7` (05:203, 05:221-226, 05:421, 05:488-489) are chapter pointers to a source the book's record lists as not read (THREAD.md, Falconer entries). The formula `ID = 2F sum d_k p_k q_k` is standard, but the pointers are unverified.
- **Not assessable.** Any rendered inline number other than those cited; `docs/` was not compared with `book/_freeze/`.

**Technical failings to be addressed.** 05-X4, 05-X5.

**Recommendation posture.** Minor revision on statistics; the two majors are additions of one small experiment each.

---

## Reviewer 3 (emphasis: significance, scope, readability)

**Overall assessment.** Significant for its audience (breeders using genomic OCS with a diversity constraint): it names a concrete failure mode and gives a checkable protocol. The chapter is also long, self-referential, and heavy in disclaimers, which costs the reader the very protocol it wants them to adopt.

### Major concerns

- **Concern ID** 05-X6
  - **Severity** Major. **Blocking** No.
  - **Axis** Readability for nonspecialists; scope.
  - **Claim pointer** Whole chapter; opening 05:12-22, A5 (05:109-139), 05:1070-1092, 05:1621-1639.
  - **Evidence pointer** The chapter runs to 2175 lines with seven protocol steps, eight assumptions (A1-A8), about 40 labelled tables, and a high density of "not claimed", "not measured", "stated as a limit" passages.
  - **Concern.** The scoping is honest and valuable. But the same limitation is often restated at several scales within a few lines (for example the marker-versus-QTL gap at 05:128-133, 05:1634-1637, and again in Limits), the first screen is occupied by a cross-reference ledger to other chapters (05:12-22), and the actionable content (the seven Calls, Checks, Warning signs, Thresholds) is buried in long interpretive paragraphs. A practitioner will not find the protocol at a glance, and a non-specialist will not distinguish what is a result (the identity, the null-referenced z-scores) from what is the authors' position (05:2054-2108).
  - **Why it matters.** The chapter's value is the protocol; its readability determines whether it is used.
  - **Resolution test.** Move a one-table protocol summary (step, function, check, warning sign) to the front; state each limit once, in the A-list or the Limits section, and point to it; group "What not to do" as a short table with the evidence level (measured here / their argument / not tested).

### Minor comments

- **Concern ID** 05-m7. **Affected element** 05:307-310 and 05:978-983. **Evidence pointer** "a chapter that comes after this one and is used here before it is reached" and `next_pool()`/`run_cycles()` forward references (05:1166, 05:1466). **Issue.** The chapter relies on machinery from later chapters; this is stated, but a reader of this chapter alone cannot reproduce `null_distribution()`'s meaning without leaving. **Required correction.** A two-sentence inline description of the null (random 60-hybrid subsets, B draws) at first use.
- **Concern ID** 05-m8. **Affected element** `tbl-era-lenses` (05:163-178). **Issue.** Row labels "Drift, Homozygosity, IBD, Hybrid" and the heading "three lenses" disagree with a four-row table; the caption explains it, but a skim-reader sees four. **Required correction.** Rename the heading or the first column.
- **Concern ID** 05-m9. **Affected element** `fig-era-lens-divergence` (05:1404-1426). **Evidence pointer** the caption is about 20 lines and carries numerical results. **Issue.** A caption that long moves results out of the text and out of reach of the reader's eye. **Required correction.** Shorten to what the panels show; keep the stock ratio in the body.
- **Concern ID** 05-m10. **Affected element** 05:2160 (checklist). **Issue.** The last row, "Is true genetic variance being tracked? @sec-response", points to a topic that this chapter neither measures nor develops. **Required correction.** Either mark it as outside this chapter's scope or drop the row.

**Who would be interested, and why.** Hybrid breeders using genomic optimal-contribution schemes; maintainers of OCS software choosing a relationship matrix; teachers of population-genetic metrics under selection.

**Major strengths.** Exact identities as tests; honest nulls; sign preserved; protocol structure.

**Technical failings to be addressed.** 05-X6 is presentational; no new technical failing.

**Recommendation posture.** Minor revision.

---

## Cross-review synthesis (post-review; not shown to reviewers; reviewers share one context)

- **Consensus strengths.** Identities verified at machine precision; null-referenced reading; honest scope (A1-A8); the merged-pool versus F1-heterozygosity distinction.
- **Consensus blocking concerns.** None. No concern here blocks the chapter's central algebraic case.
- **Other major concerns.** 05-X1 (headline stronger than own evidence) and 05-X5 (the one drift-cost configuration is unexplained) are two faces of one issue and should be handled together. 05-X2 (managed arm is an identity) and 05-X3 ("it is not a gain" against the realised z of 2.51) are over-statements of interpretation. 05-X4 (R^2 threshold calibrated on replicate means). 05-X6 (readability).
- **Where emphasis differs.** R1 reads the evidence/claim mismatch as the main risk; R2 as a missing small experiment; R3 as a presentation cost. These are not independent, since the reviewers share a context.
- **Forensic consistency findings.** No confirmed internal error. One provenance gap (Falconer chapter pointers, 05:203, 05:221-226, 05:421, 05:488-489). Transcribed Meuwissen numbers not assessable. Several prose-versus-computed statements rely on inline R values rather than fixed text; one hard-coded magnitude (05-m4).
- **Minor revision checklist.** 05-m1 to 05-m10.
- **Broad-interest readout.** High for the field; the chapter is a methodological warning plus a protocol, with its empirical content limited to teaching-scale simulation under linkage equilibrium and trait effects at every marker (A5).
- **Most important issues to resolve.** (1) Make the first screen say what is Meuwissen's result, what is algebra, and what this chapter measured, including the null on full-panel drift (05-X1). (2) Run the managed-fraction dose-response (05-X5). (3) Fix the Step 4 caption and the R^2 threshold's transferability (05-X2, 05-X4). (4) Reword Step 6's "It is not" (05-X3).

## Risk / unsupported claims

- Meuwissen et al. (2020) quotations and Tables 2-3 numbers: not assessable from the packet.
- Falconer chapter pointers: unverified.
- Any statement about real plant germplasm: unsupported by design; the chapter says so at 05:2058-2060.
- The `nature-shared/` and `scripts/` checks did not run. The forensic audit above is manual and partial.
