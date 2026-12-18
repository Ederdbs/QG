# 05b-heterosis-dominance, round 2, iteration 1, external advisory review (nature-reviewer)

## Review setup

- **Input scope** One book chapter, `book/05b-heterosis-dominance.qmd` (2193 lines, md5 `8e1d69797c820cecb813e113438bcfa5`, equal to the hash of its frozen render).
- **Assessment boundary** This is a BOUNDED review of a chapter of a scientific book, not a manuscript. Advisory only; no editorial decision. Cited papers, figure images and chapters outside the earlier-chapter record were not assessed. The consistency sweep in `nature-shared/` is absent from the installed skill and DID NOT RUN.
- **Packet and isolation** Three separate subagents (model `sonnet`), each given the same packet (chapter source, frozen rendered markdown, `R/13_dominance.R`, `R/09_reference.R`, `test-dominance.R`, `setup.R`, `book/_common.R`, skill criteria and rules, and lines 1 to 384 of `THREAD.md` with the forward open-item lines removed) plus one emphasis brief fixed before launch (R1 technical soundness; R2 originality and importance; R3 readership and readability). Contexts were separate and no report was shown to another reviewer. The restriction to the packet was by instruction on a shared file system, and any repository instructions the harness loads into subagents were common to all.
- **Transcription** The harness refused each reviewer's report file, so the reports came back as text and are transcribed below, with `05b-X<n>` added beside each skill ID. No concern was added, removed or re-graded. The transcription is NOT verbatim in form (field lines merged, repeated `chapter.qmd:` prefixes shortened, internal cross-references partly rewritten as `X<n>`, a few closing sentences shortened, and each "Checks executed and limits" section condensed). The originals exist only in the session messages, not as files.
- **Interruption** A usage limit stopped the session after this file was written (2026-11-26 22:50) and before the final hand-back. All three reports, the audit and the synthesis were already in place and no reviewer was re-run. On resumption (2026-11-27) the chapter md5 was unchanged and the IDs were checked (X1 to X57 contiguous, audit X58 to X61); only these setup notes and the minor checklist were edited.
- **Shared claim summary** Under inbred parents, flat dominance and a complete factorial, expected F1 heterosis equals GD_T + GD_BS; neutral divergence leaves it unchanged in expectation; alignment of dominance with divergence moves it; combining-ability variance shifts from SCA toward GCA share as pools drift; an eight-step protocol applies this.
- **Visible evidence base** Algebra, live chunks with assertions, single-draw simulated sweeps, one gamma draw of d, a tester-sampling scan and a replicated relatedness study.
- **Missing materials** Cited literature; real data; rendered figures.

---

## Reviewer 1

Emphasis brief. Technical soundness and technical failings.

### Overall assessment

The algebraic core holds. The split of F1 heterozygosity into shared and divergence terms, its identity with 1 minus between-pool coancestry, the neutral Balding-Nichols expectations, the combining-ability expansion, the variance closed forms, the position of the expected GCA variance peak and the tester accuracy formula all agree with my derivations. The chapter code ran to completion with every assertion passing, and the tables I compared matched the rendered output.

The weaker part is what is inferred from the algebra. The answer to "what actually buys heterosis" names cov(d, y^2) as the deciding quantity, but most of the effect shown in support of it comes through a term that this covariance does not contain, and placements of the same dominance effects can order the opposite way to it. The statement that spending alpha carries no current-season yield cost does not follow from the argument given and conflicts with the chapter's own identity. The real-programme protocol treats a noise-free calculation as a design guide.

### Who would be interested in the results, and why

Hybrid breeders who manage two heterotic pools, and quantitative geneticists who work on diversity-constrained selection, because the chapter links a diversity partition to expected heterosis and to the GCA and SCA structure of a factorial. Interest outside plant and animal breeding is likely to be limited. This is a judgement about one chapter and not about novelty against the literature.

### Major strengths

1. Identities are stated with their conditions and checked live against code and, for heterosis and inbreeding depression, against literal oracles (chapter.qmd:203-219, 448-466).
2. The neutral-divergence result is derived for each half separately, and the one-draw sweep and its sample-frequency offset are described honestly (chapter.qmd:669-765).
3. The chapter supplies its own control for the alignment result by permuting d within groups of equal shared weight (chapter.qmd:871-909).
4. The relocation section withdraws the "transfer from SCA to GCA" reading and separates the share from the absolute variances (chapter.qmd:1346-1375).
5. The replicated comparison of recycled and independent pools improves on a single-draw tolerance (chapter.qmd:1967-2063). My extra control (independent lines drawn at each recycled pair's own realised frequencies) gave standard deviations of about 28.0, 28.4 and 5.8 per cent, close to the independent baseline and well below the recycled 31.9, 34.9 and 10.1. The excess dispersion is therefore not explained by the shift in allele frequencies alone.

### Major Concerns

#### 05b-X1 (R1-M1)

- **Severity** Major. **Blocking** Yes. **Axis** technical soundness (mechanism-evidence, claim-moderation)
- **Claim pointer** What buys heterosis is alignment, defined as cov(d, y^2); this covariance, and not F_ST, informs whether the pools should be pushed further apart, supported by a factor of 1.55 at constant F_ST.
- **Evidence pointer** chapter.qmd:795-822, 826-868, 871-909, 2067-2085, 2105-2118, 2128-2133, 2166-2172
- **Concern**
  (a) The identity at chapter.qmd:808-809 decomposes only the divergence term. Expected heterosis is the d-weighted sum of 2 pbar(1 - pbar) + y^2/2, so its dependence on the placement of d runs through the covariance of d with the whole per-locus F1 heterozygosity, shared weight included.
  (b) In @tbl-het-alignment the aligned minus anti-aligned difference is 154.6, of which 99.6 (64 per cent) is the shared term and 55.0 (36 per cent) the divergence term. The text says only that "part" of the effect arrives through the shared half (chapter.qmd:875-877). In the chapter's own control the total moves by 13 per cent (43.2 units, 28 per cent of the headline difference), not 55 per cent. Step 8 nevertheless attaches the factor 1.55 to cov(d, y^2) (chapter.qmd:2069-2072).
  (c) cov(d, y^2) does not order expected heterosis at fixed pools. With the same multiset of d, a placement ranked on 2 pbar(1 - pbar) - y^2 has cov(d, y^2) = -0.0092 and total 413.9, above the "independent" placement (covariance +0.0002, total 355.7). A placement ranked on per-locus F1 heterozygosity has covariance 0.0290, below the "aligned" 0.0336, and total 464.0 against 436.5.
  (d) No analysis shows that the current covariance predicts the effect of further divergence. At fixed merged frequency and positive d, a larger |y| raises the total by algebra, whatever the sign of the covariance. A numerical push of y by 5 per cent (frequencies clipped to [0, 1]) raised expected heterosis in all three placements, anti-aligned included (+1.4, +3.7, +6.9). In general the marginal change is the sum of d_k[(1 - 2p_Bk) dp_Ak + (1 - 2p_Ak) dp_Bk], which step 8 does not examine. The same algebra shows that "That reading is false" (chapter.qmd:52) and "divergence per se is worth nothing" (chapter.qmd:795) hold for neutral divergence, not for every way of pushing pools apart.
  (e) Later text is inconsistent with step 8. It says that a selection plan cannot move d and that the scenario table does not measure differences between attainable plans (chapter.qmd:2113-2118), and that lambda needs two covariances, cov(d, y^2) and cov(d, H_S) (chapter.qmd:2128-2131). The statement that two plans with equal alpha and GD_BS differ in the divergence term (chapter.qmd:2105-2111) omits that their d-weighted shared terms can differ too.
  (f) The heterotic-pattern inference (chapter.qmd:2166-2172) uses three placements of d on one pool pair. These compare architectures, not pool pairs, and under flat d the expected heterosis of a pool pair is exactly the between-pool distance 1 - theta_AB.
  (g) "Real pools are not diverged at random with respect to d" (chapter.qmd:797) has no data or citation in the chapter, whose own pools are neutral draws.
- **Why it matters** This is the chapter's answer to its own motivating question and the only decision criterion in step 8. A programme following it could compute a negative covariance for a configuration with above-average expected heterosis, or draw a conclusion about further divergence that the quantity does not support.
- **Resolution test** Define alignment on the quantity that determines the total (d against per-locus F1 heterozygosity), or limit every cov(d, y^2) statement to the divergence term and report the shared and divergence contributions beside the 1.55. For step 8, derive and demonstrate a criterion for the effect of further frequency change, or withdraw cov(d, y^2) as the deciding quantity. Scope "false" and "worth nothing" to neutral divergence, remove or source the claim about real pools, and withdraw or restate the heterotic-pattern inference.

#### 05b-X2 (R1-M2)

- **Severity** Major. **Blocking** No. **Axis** technical soundness (claim-moderation, causal inference)
- **Claim pointer** The cost of alpha is not a yield loss booked this season, and in neither the neutral nor the selection case is the diversity loss itself an immediate dominance cost.
- **Evidence pointer** chapter.qmd:475-482, 511, 533-542, against 46-49 and 359-377
- **Concern** The argument shows that parental inbreeding depression is not the channel, because an inbred line's dominance contribution is zero. It does not show that the hybrids lose nothing. By @eq-het-theta-ab, expected F1 heterozygosity is GD_T + GD_BS, which under flat dominance is expected heterosis. A fall in GD_T that GD_BS does not match lowers this season's expected hybrid heterosis one for one. Compensation in expectation is shown only for neutral drift. For selection the text refers to the alignment section (chapter.qmd:537-539), which holds frequencies fixed and so does not address a selection response. "Can go either way" also conflicts with the unconditional "not a yield loss". In an executed check on 4000 random plans of 5 + 5 lines (full factorial within each plan, d = 1), 49 per cent of those that lost GD_T also lost mean heterosis. The largest such loss had GD_T down 0.031, GD_BS up 0.022 and mean heterosis down 0.009 per locus from 0.362. The index-truncation set of step 4 goes the other way (+0.003). The earlier-chapter record also states that at constant GD_BS a fall of GD_T lowers the heterozygosity.
- **Why it matters** A reader may conclude that the alpha budget has no present dominance consequence. Under the chapter's identity (flat d) the consequence is the net change in GD_T + GD_BS and can be positive, negative or zero.
- **Resolution test** Replace the unconditional sentences with the conditional statement. Parental inbreeding depression does not price alpha, while expected hybrid heterosis changes by the change in GD_T + GD_BS under flat d (and by the weighted analogue otherwise), with compensation guaranteed only in expectation under neutral drift. Optionally show the change for an actual selection under the budget.

#### 05b-X3 (R1-M3)

- **Severity** Major. **Blocking** No. **Axis** technical soundness (statistical rigor, experimental design)
- **Claim pointer** On a real programme, two testers identify SCA, about five testers reach a GCA ranking accuracy of 0.85 at the stated variance ratio, and the residuals of a two-way fit can be taken as SCA.
- **Evidence pointer** chapter.qmd:62-65, 1457-1469, 1782-1785, 1798-1801, 1862-1865, 1871-1887, 1896-1899
- **Concern** The protocol is offered as what to run on real data. With one observation per cross the interaction is aliased with experimental error (residual_df is 0 in every row), so SCA and error are not separately identifiable in a model that has error without outside information on the error variance. The rank calculation shows identifiability only for noise-free H. Step 7 then takes the residual as s_ij without saying that on trial data it contains plot error and genotype by environment interaction, which remain in cross means even with replication. The five-tester figure uses @eq-het-rho-k with zero error variance and a mid-parent H. The zero is declared at chapter.qmd:1800 but is absent from the "Two limits" and "Threshold" paragraphs. As an illustration under my assumption that the error variance of a cross mean equals the SCA variance, accuracy at five testers falls from 0.85 to 0.74, and ten testers are needed to exceed 0.85. The pointer to the mating-design chapter (chapter.qmd:1752-1754) mentions plot error, but that chapter is not assessable here.
- **Why it matters** Applied as written, the protocol would undersize tester sets and report SCA effects and variances inflated by error, and the inflated ratio would feed back into the tester calculation.
- **Resolution test** State in steps 6 and 7 that the thresholds are error-free and therefore optimistic. Require an estimate of error variance before residuals are read as SCA (mixed model or error-corrected variance components), and give @eq-het-rho-k its error term or send the reader to the formula that has it for the tester number.

### Minor Comments

(All Severity Minor.)

- **05b-X4 (R1-m1)** [claim-moderation] Element. The F_ST "band" prescription. Evidence. chapter.qmd:1426-1429, 1746-1747, 2152-2154. Issue. Both reasons supplied (GD_T spent by drift, SCA variance falling) argue against raising F_ST. Neither supplies a lower limit, and no limits are given. Correction. State what argues for a lower limit, or describe the evidence only as a caution against maximising F_ST.
- **05b-X5 (R1-m2)** [writing-clarity] Element. The opening premise. Evidence. chapter.qmd:26-28, 45-49, 2150-2152. Issue. The earlier-chapter record states that @sec-subdivided describes GD_BS as monitored, neither minimised nor a target, has withdrawn "to be preserved", and says holding GD_BS is neither necessary nor sufficient. The chapter attributes "to be maintained" to that chapter and says it now supplies the reason GD_BS is singled out for protection. Correction. Align the attribution and the conditional "maintained" statement with the earlier chapter.
- **05b-X6 (R1-m3)** [writing-clarity] Element. Reading of @eq-het-alignment. Evidence. chapter.qmd:819-822. Issue. F_ST is said to see "average divergence times average dominance", then no frequency statistic is said to contain d. Correction. F_ST reflects the frequency factor only; mean d is also invisible to it.
- **05b-X7 (R1-m4)** [claim-moderation] Element. Within-pool diversity and the constraint. Evidence. chapter.qmd:1183-1185 against 513-515 and 776-778. Issue. Within-pool diversity is called something "the diversity constraint defends", whereas elsewhere the budget acts on GD_T and not on GD_WS. Correction. Say that the constraint does not by itself protect within-pool diversity.
- **05b-X8 (R1-m5)** [statistical-rigor] Element. Explanation of the gap between simulated gain and the sum of d y^2 in step 1. Evidence. chapter.qmd:1553-1558, contradicting 1501 and 1526. Issue. "Each replicate's mid-parent carries a sampling deviation of its own" is false. The parents are drawn once, and hybrid value minus gain is 287.884 in all five replicates. The expected gain given these parents is 67.54, against 65.89. The offset comes from the single parent draw, so one gamete-draw standard deviation is not the relevant yardstick. Correction. Attribute that offset to the one fixed parent draw and separate it from gamete noise.
- **05b-X9 (R1-m6)** [statistical-rigor] Element. "The closed form is therefore exact at k = 1". Evidence. chapter.qmd:1837-1845. Issue. There are only 25 tester sets at k = 1. Their exhaustive mean correlation is 0.5493 against 0.5516 from the formula, a gap of -0.0022, comparable in size to the exhaustive gaps at k = 2 and 3 (+0.0019, +0.0029). The near-zero Monte Carlo residual is chance. Correction. Enumerate the sets for small k and withdraw "exact at k = 1".
- **05b-X10 (R1-m7)** [writing-clarity] Element. Single-tester warning sign. Evidence. chapter.qmd:1871-1873, against 1075-1082. Issue. A single-tester mean is said to estimate mu + g^A_i plus the tester's contribution "and nothing else". It also contains s_it, which varies among candidates and is why accuracy at one tester is about 0.55. Correction. Write mu + g^A_i + g^B_t + s_it.
- **05b-X11 (R1-m8)** [reproducibility] Element. The lm() route of step 7. Evidence. chapter.qmd:1896-1906. Issue. lm() with two factors under R's default coding returns contrasts against a reference level, not mean-zero GCA effects, so the stated mean-zero check would fail on the raw coefficients. Only residual equivalence is demonstrated (chapter.qmd:1025). Correction. Give the centring step or sum-to-zero contrasts.
- **05b-X12 (R1-m9)** [claim-moderation] Element. Expected size of the weighting gap on selected subsets. Evidence. chapter.qmd:1702-1704, 1718-1721, 1733-1735. Issue. "Expect tens of per cent" rests on one truncation set. In 1000 random 60-hybrid selections the divergence-term gap ran from -11.2 to -2.6 per cent (median -6.2). The statement that a usage-capped plan sits between the two rows is not tested. Correction. Tie the size to this unbalanced selection and remove or demonstrate the max_use statement.
- **05b-X13 (R1-m10)** [statistical-rigor] Element. Direction of total combining-ability variance. Evidence. chapter.qmd:1349-1353. Issue. Vanishing at F_BN = 1 does not show a monotone decline, and a single draw need not be monotone. At seed 5 the total rises from 138.8 to 141.1 between 0.15 and 0.20; it was monotone in 16 of 20 seeds (SCA in 20 of 20). The expected total does decline, since its per-locus derivative is d^2 w[-2 + 8w(1 - F_BN)] <= 0 with w = p*(1 - p*). Correction. State that the direction belongs to the expectation and give the derivative.
- **05b-X14 (R1-m11)** [writing-clarity] Element. Condition for distance to determine heterosis. Evidence. chapter.qmd:578-579 against 596-599. Issue. Flat d is called "precisely" the condition, and a non-flat exception is then given. Correction. Call it sufficient.
- **05b-X15 (R1-m12)** [writing-clarity] Element. F_BN against F_ST. Evidence. chapter.qmd:620-628. Issue. F_BN is defined as a never-observed parameter of the draw, then said, with F_ST, to be a function of the frequencies. Correction. Say that neither involves d, and keep the parameter and statistic distinction.
- **05b-X16 (R1-m13)** [statistical-rigor] Element. Source of the upward bias in apparent divergence. Evidence. chapter.qmd:764-765. Issue. The bias is said to be worst when "the pools are few". There are always two pools, and the offset scales with 1/n for n lines per pool. Correction. Replace with "the lines per pool are few".
- **05b-X17 (R1-m14)** [writing-clarity] Element. Promised assessment of mean_abs_delta_p. Evidence. chapter.qmd:913-914, 916-940, 1725-1727. Issue. The sweep is said to show how good both logged statistics are, but mean_abs_delta_p is never assessed. Correction. Assess it or drop it from the promise.
- **05b-X18 (R1-m15)** [claim-moderation] Element. Selection on line performance and alignment. Evidence. chapter.qmd:2174-2179. Issue. Zero dominance value in inbred lines does not imply that line selection cannot move frequencies in a d-dependent way. If additive effects are associated with d, selection on line value does so. Correction. Add the condition that a_k is unrelated to d_k.

### Technical failings that need to be addressed before the case is established

05b-X1 (Blocking Yes). The identity and the neutral-divergence result stand without it; the conclusion about what buys heterosis and the step 8 criterion do not. 05b-X2 and 05b-X3 are Major and not blocking.

### Assessment against Nature-style criteria

- **Originality** Largely not assessable from the packet. The chapter itself places the heterosis identity and the direction of the share result in earlier literature (chapter.qmd:314-316, 1361-1364). The cited sources were not available.
- **Scientific importance** Useful within the book, since it gives a diversity partition a dominance reading and shows limits of that reading. Broader importance is not assessable.
- **Interdisciplinary readership** Mainly breeding and quantitative genetics.
- **Technical soundness** Algebra and code are sound where checked. The alignment, alpha-cost and protocol inferences need the changes above.
- **Readability for nonspecialists** Weak in places. Definitions are careful, but the argument depends on many forward references, closely related symbols (GD_T, GD_BI, GD_WS, GD_BS, F_BN, F_ST, two meanings of GCA, two meanings of k) and long qualifications. A short opening statement of the main results with their conditions would help.

### Recommendation posture

Supportive if the technical concerns are resolved. The derivational core is established under its stated premises. The alignment-based management conclusion is not established as written.

### Checks executed and limits (as reported)

R in the scratchpad with the installed `hybdiv` (deparsed `heterosis_value` and `heterosis_gca_sca` agree with the packet). All chunks extracted with `knitr::purl` and run, assertions passed, printed tables matched. Shared and divergence split and alternative placements of d and the 5 per cent push; 4000 random 5 + 5 plans; tester accuracy with assumed error; step 1 conditional gain; exhaustive tester sets k = 1 to 3; 1000 random 60-hybrid selections; pool seeds 1 to 20; matched-frequency control for step 7; SCA share under U-shaped spectra (no concern). Several identities checked by hand only. Test suite not run, figures not inspected, literature not assessed.

---

## Reviewer 2

Emphasis for this report is originality and scientific importance.

### Overall assessment

The algebra at the core of the chapter holds. The split of F1 heterozygosity into a shared and a divergence term, its link to 1 - theta_AB, the neutral expectation under Balding-Nichols draws, and the combining-ability expansion are stated with their conditions and, where I re-ran them, reproduce. The weaker part is the interpretation laid on top. The chapter's answer to "what divergence buys" rests on one baseline (the inbred mid-parent) and then explains heterotic groups by an alignment mechanism that its own identities do not require. The alignment magnitude is attributed to a covariance that accounts for only part of it, and the management rule built on that covariance does not follow. The claimed advance is also not cleanly separated from what earlier chapters already state. These are repairable by narrowing and rewording, with a few short added analyses.

### Who would be interested in the results, and why

Hybrid breeders and quantitative geneticists who monitor between-pool divergence would care, because the chapter says which frequency statistic is exact for the divergence term, why F_ST alone cannot say whether divergence raises heterosis, and how SCA and GCA variance respond to neutral drift. Readers of the book working on diversity-constrained selection would care because it states why dominance stays outside the constraint. Interest outside plant and animal breeding is limited on the evidence shown, which is one simulated generator and no field data.

### Major strengths

- Conditions for the central identity (flat dominance, inbred parents, complete factorial) are declared, and several identities are asserted in code against oracles or second routes.
- The neutral result is separated from the single-draw sweep that illustrates it, and the sample-frequency offset is derived instead of being read as signal (chapter.qmd:726-765).
- Attribution is candid in places. The chapter says the reading it corrects is not attributed to any author (chapter.qmd:49-52), and says the direction of the falling SCA share is not new and belongs to the cited Reif et al. work (chapter.qmd:1361-1368).
- The replicated comparison of related and independent lines, with an explicit limit on inference, is careful (chapter.qmd:1967-2063).

### Major Concerns

#### 05b-X19 (R2-M1) [mechanism-evidence]

- **Severity** Major. **Blocking** Yes. **Axis** technical soundness, scientific importance
- **Claim pointer** Divergence as such is worth nothing, and heterotic groups work because real pools are diverged non-randomly with respect to d.
- **Evidence pointer** chapter.qmd:602, 767-774, 795-801; compare 311-320 and 429-433
- **Concern** The neutral invariance concerns between-pool F1 heterosis measured against an inbred mid-parent. A heterotic grouping is a statement that crosses between groups beat crosses within groups. By the chapter's own quantities, mean between-pool F1 dominance value is sum d (pA + pB - 2 pA pB), while the mean of the two within-pool crosses of inbred lines (self-pairs included) is sum d (pA qA + pB qB). Their difference is exactly sum d y^2, twice the divergence term. For d independent of the frequencies it grows with F_BN under pure drift, because within-pool heterosis erodes while between-pool heterosis stays level in expectation. On the chapter's own sweep (seed 5, flat d) the between to within ratio rises from 1.06 at fst 0.02 to 1.87 at fst 0.45; with the chapter's gamma d it rises from 1.06 to 1.84. With flat d the between minus within difference equals mean_sq_delta_p row by row. Excluding self-pairs rescales the within term by 25/24 and leaves the pattern. Alignment is therefore not needed for between-group crosses to outperform within-group crosses in dominance value. The statement about real pools at chapter.qmd:797 is also an empirical causal claim with no data and no citation attached to it. The Falconer comparison at chapter.qmd:311-320 already shows that heterosis against random-mating parents is sum d y^2, which rises under the same drift.
- **Why it matters** This is the chapter's answer to its title question and its explanation of why the breeding system it models exists. As written, a reader would conclude that neutrally diverged pools confer no heterotic-group advantage, which the chapter's own algebra contradicts.
- **Resolution test** State the baseline with every "divergence buys nothing" sentence. Add the between minus within identity and its neutral expectation. Remove or restate "divergence per se is worth nothing" and the "because real pools are not diverged at random" explanation. Present alignment as something that can add to between-pool heterosis, and either support the claim about real pools or mark it as a hypothesis.

#### 05b-X20 (R2-M2) [claim-moderation]

- **Severity** Major. **Blocking** No. **Axis** technical soundness, scientific importance
- **Claim pointer** What buys heterosis is cov(d, y^2), and the factor between the placement scenarios (1.55) shows how much it matters at constant F_ST.
- **Evidence pointer** chapter.qmd:795-809, 819-822, 865-877, 906-909, 2067-2072, 2168-2170
- **Concern** Most of the 1.55 factor does not pass through the divergence term, and so not through cov(d, y^2). From the chapter's own table, the aligned minus anti-aligned change is 154.6, of which 99.6 (64 per cent) is the shared term and 55.0 the divergence term. The chapter's stratified control gives a total ratio of 1.13, against 1.55 unstratified. "Part of the effect" (chapter.qmd:875) and "survives its own control" (chapter.qmd:908) report direction and understate that the larger share is lost. I then permuted d only within groups of equal y^2, which holds cov(d, y^2), F_ST and the divergence term (32.95) exactly fixed. Total expected heterosis still ranged from 280.3 to 425.4, a ratio of 1.52. Sorting d on the whole per-locus heterozygosity gave a total of 464.0 with a smaller divergence term (61.7) than the "aligned" scenario (66.3, total 436.5). So cov(d, y^2) is neither sufficient for expected heterosis nor the quantity that ranks these placements. At given frequencies the total depends on d through its relation to the whole of pA + pB - 2 pA pB. The placements are also extreme sorts of one simulated d, so they show possibility and not a plausible magnitude.
- **Why it matters** The numerical case for alignment, reused in Step 8 and in the closing section, is assigned to the wrong statistic.
- **Resolution test** Report the shared and divergence contributions to the 1.55 range, quote the stratified 1.13 wherever the claim is specifically about the divergence channel, and add the fixed-cov(d, y^2) permutation or an equivalent statement that the shared-term covariance also matters.

#### 05b-X21 (R2-M3) [causal-vs-correlative]

- **Severity** Major. **Blocking** No. **Axis** technical soundness, scientific importance
- **Claim pointer** Whether pools should be pushed further apart is decided on alignment, measured by cov(d, y^2), within an F_ST band.
- **Evidence pointer** chapter.qmd:1426-1429, 1598-1600, 1746-1747, 2065-2085, 2126-2136
- **Concern** Four links are missing. (a) cov(d, y^2) describes the current state, whereas the question concerns a change in frequencies. Further independent drift leaves the expected total unchanged from any starting state, because E[pA' pB'] = pA pB. Starting from the aligned scenario and adding drift (F = 0.2, 2000 replicates), the mean divergence term rose from 66.3 to 96.7 and the mean total stayed at 436.54 against 436.45 (standard error 0.11). A positive covariance therefore does not license pushing apart by drift. (b) A directed push depends at each locus on d_k (1 - 2p of the other pool) times the direction of change. At one locus with d = 1, pA = 0.6 and pB moved from 0.90 to 0.95, y grows in size from 0.30 to 0.35 and heterosis falls from 0.42 to 0.41. (c) No decision threshold is given (chapter.qmd:2082), and the "band" has no supported lower edge. Both reasons offered (chapter.qmd:1426-1429) argue against high F_ST and, taken alone, would favour the lowest value. (d) Step 3 says estimated per-locus d_k is "the only option" that allows cov(d, y^2) to be computed (chapter.qmd:1598-1600), while the later section says two covariances suffice, "not d itself", and that this "is not much" (chapter.qmd:2126-2136). No estimator of either covariance without d_k is given, and no estimation of d_k is demonstrated.
- **Why it matters** This is the main management prescription of the chapter. The evidence supports "F_ST alone cannot inform the decision" and does not support "this covariance can".
- **Resolution test** Narrow Step 8 to the negative result, or derive and demonstrate the marginal criterion for a stated kind of frequency change. Supply a reason for a lower band edge or drop "band". Reconcile Step 3 with the two-covariance statement and name an estimator or say that none is offered.

#### 05b-X22 (R2-M4) [claim-moderation]

- **Severity** Major. **Blocking** No. **Axis** scientific importance, technical soundness
- **Claim pointer** The cost of the diversity budget alpha is not a yield loss booked in the current season.
- **Evidence pointer** chapter.qmd:475-482, 504-519, 539-542; against 45-48
- **Concern** The argument shows that the dominance contribution of an inbred parent is zero and does not depend on pool frequencies. The product is the hybrid set, and its dominance value does depend on which parents are used and how they are paired. The chapter's own opening says that at given GD_T a loss of GD_BS is a one-for-one loss of expected heterosis, and by the same identity E[H] = GD_T + GD_BS moves with GD_T at given GD_BS. I compared 60-hybrid sets on the chapter's data (random reference of 2000 sets, seed 3). The index-truncation set spends alpha of about 4.1 per cent and its mean heterosis under flat d is 0.8 per cent above the random mean. A set chosen as the 60 least heterozygous hybrids spends about 4.0 per cent and its mean heterosis is 4.8 per cent below. The second set is constructed to make the point and is not a proposed programme. It shows that a plan at that alpha can carry an immediate dominance loss. The neutral-drift answer at chapter.qmd:533-537 covers an expectation over drift, not a selected plan.
- **Why it matters** The sentence invites a breeder to treat the budget as free of current-season cost. What the evidence supports is that inbreeding depression of the parents is not the mechanism of any such cost.
- **Resolution test** Restrict chapter.qmd:511 and 539-540 to inbreeding depression, and state that the heterosis of a selected set may rise or fall with the plan according to parent usage and the choice of pairs, ideally with a short comparison.

#### 05b-X23 (R2-M5) [novelty-significance]

- **Severity** Major. **Blocking** No. **Axis** originality
- **Claim pointer** The book has so far asserted without proof that divergence is the heterosis engine to be maintained, and this chapter derives and then corrects that claim.
- **Evidence pointer** chapter.qmd:26-30, 32-41, 43-54, 2150-2152
- **Concern** The record of earlier chapters shows a different starting point. The entry for 02-subdivided says "to be preserved" was withdrawn, labels GD_BS "monitored, not minimised as a symptom of drift, and not a target either", states that holding GD_BS is "neither necessary nor sufficient", and already gives the unit-for-unit trade under neutral redraws, with a forward pointer to this chapter. The entry for 00 records that "to be maintained" was reworded, and the entry for 01 states that only the expectation of between-pool heterozygosity is free of F_BN under neutral divergence. The introduction here restores the withdrawn wording, calls the claim unproven, and defines a "sense in which the divergence is maintained" from a conditional at fixed GD_T. The alpha budget bounds a loss of GD_T and does not fix it, so no maintenance rule follows from that conditional. The list of handovers at chapter.qmd:32-41 does not say that the neutral result was already stated. The corrected reading is also one the chapter attributes to nobody.
- **Why it matters** A reader cannot tell which part is new here (the derivation), which is restated, and which position the book still holds.
- **Resolution test** Rewrite the opening and chapter.qmd:2150-2152 in line with the earlier wording. Say that this chapter proves results stated earlier and name what is first shown here.

#### 05b-X24 (R2-M6) [experimental-design]

- **Severity** Major. **Blocking** No. **Axis** technical soundness, scientific importance
- **Claim pointer** Eight steps can be executed on a maize-type programme's own data, each with a check and a failure signature.
- **Evidence pointer** chapter.qmd:1447-1469, 1491-1493, 1598-1600, 1783-1785, 1896-1908
- **Concern** The protocol steps are not exercised on data with plot error or unknown d, and some checks hold by construction on the simulated lines, as the chapter notes for Step 1. For real data Step 7 says to fit lm(H ~ factor(a) + factor(b)), take the row and column effects as g_A and g_B, and take the residual as s_ij. With field data that residual contains SCA together with plot error and genotype-by-environment effects, and with one observation per cross these cannot be separated (Step 6 says testing needs replication, and Step 7 does not carry this over). Reconstruction from a fitted value plus its residual is exact whatever the data, so a machine-precision threshold checks nothing on this route. Under R default contrasts the row coefficients are not centred (on the chapter's H their mean including the reference level is -4.49, while mean gca_A is zero), so the warning at chapter.qmd:1905-1907, applied to those coefficients, would report wrong pool frequencies for a correct fit. Steps 3 and 8 depend on d_k for which no fitting route is shown (see 05b-X21).
- **Why it matters** A user could report error variance as specific combining ability and pass the listed checks. The practical transfer claimed is larger than what is demonstrated.
- **Resolution test** Label Steps 6 to 8 as simulation-verified only, or add one noisy replicated example. State that the residual estimates SCA only after error is separated, specify centred contrasts or marginal means, and give a check that can fail on real data.

### Minor Comments

(All Severity Minor.)

- **05b-X25 (R2-m1)** [novelty-significance] Element. Priority wording for the combining-ability split and the tester-mean derivation. Evidence. chapter.qmd:981-982, 1017-1018, 1069. Issue. The split is called "the book's own", and the chapter also says it is the two-way analysis of variance. No comparison with earlier genetic decompositions supports a priority claim. Whether prior work gives the same expression is not assessable from the packet. Correction. Write "derived here" unless a literature comparison is supplied.
- **05b-X26 (R2-m2)** [novelty-significance] Element. The link between marker distance and heterosis. Evidence. chapter.qmd:546-547, 573-575, 597-599. Issue. "The link to heterosis is made here" cites no prior work on distance and heterosis under dominance, and the record for 01 already equates the F1 heterozygous fraction with 1 minus between-line coancestry and defines heterosis as a sum of d over heterozygous loci. "The only case in which marker distance and heterosis are the same number" is also stronger than the exception admitted later. Correction. Scope the phrase to this book, cite prior work or say none was reviewed, and align "only case" with the later exception.
- **05b-X27 (R2-m3)** [claim-moderation] Element. A heterotic pattern is not recoverable from how far apart pools have drifted. Evidence. chapter.qmd:2166-2172; compare 359 and 2113-2118. Issue. The cited experiment holds one pool pair fixed and moves d, which the chapter itself says compares genetic architectures. It does not compare pool pairs. Under flat d, expected heterosis equals 1 - theta_AB exactly, so that between-pool distance recovers the ordering of pairs. In a quick check of 28 simulated pairs with the chapter's gamma d (one realisation), the correlation between that distance and expected heterosis was 0.71. The conclusion drawn beside the White et al. description is the chapter's inference and is not shown. Correction. Say which distance is meant, restrict the claim to what was varied, or compare several pool pairs at fixed d.
- **05b-X28 (R2-m4)** [claim-moderation] Element. Well separated pools need fewer testers. Evidence. chapter.qmd:1859-1865. Issue. The ratio used covers heterosis only with no error. With additive effects and plot error the direction can reverse. Using the chapter's generator (seed 5), additive effects with s.d. 0.5 or 2 and error variance three times the GCA variance at fst 0.02, the testers needed for accuracy 0.85 rose from 10 to 12 and from 8 to 15 between fst 0.02 and 0.45. With additive s.d. 0.2 the number still fell. The direction therefore depends on settings not examined. Correction. Attach "for error-free heterosis" to the planning sentence itself and say that testcross performance with error may behave differently.
- **05b-X29 (R2-m5)** [statistical-rigor] Element. Neutral divergence cannot hold up total combining-ability variance. Evidence. chapter.qmd:1346-1353. Issue. The reason given (SCA falls and both components vanish at F_BN = 1) does not exclude an interior rise of the total. The result is true and stronger than argued. Per locus the expected total over both GCA terms and SCA is 2 d^2 p* q* u (1 - 2 p* q* u) with u = 1 - F_BN, which increases in u because 4 p* q* u is at most 1. Also, "the ordering of the columns is algebra" holds for expectations and not necessarily for single-draw columns. Correction. Add the one-line total and say that the algebra concerns expectations.
- **05b-X30 (R2-m6)** [claim-moderation] Element. An additive model looks better against diverged pools mainly because there is less to miss. Evidence. chapter.qmd:1384-1385. Issue. No additive-model accuracy is computed against divergence in this chapter, so neither the improvement nor its main cause is shown. Correction. State it as an expectation from the variance shares.
- **05b-X31 (R2-m7)** [writing-clarity] Element. SCA described as a covariance up to the factor 1/m. Evidence. chapter.qmd:1100-1102. Issue. The deviations are centred across lines at each locus, not across loci, so their mean cross-product over loci is not in general a covariance. Correction. Call it a weighted cross-product of centred genotypes.
- **05b-X32 (R2-m8)** [writing-clarity] Element. Acceptance rule of Step 1. Evidence. chapter.qmd:1567-1573. Issue. The check asks for exactly 1 and 0, the warning allows a marker error rate, and the threshold asks for machine precision. Subtracting the parental value repairs the mid-parent gain, but the chapter derives the GCA and SCA split for inbred lines only. Correction. Give one rule for marker data with error and say which later steps remain invalid after the subtraction.
- **05b-X33 (R2-m9)** [writing-clarity] Element. Opening of the chapter and the status of its results. Evidence. chapter.qmd:24-71. Issue. GD_T, GD_BS and alpha arrive with little plain statement of what they measure, and exact identities, expectations, single draws and inferences are distinguished only locally across a very long chapter. Correction. Add a short plain-language statement of the findings with the status and baseline of each.

### Technical failings that need to be addressed before the case is established

Blocking, 05b-X19. Non-blocking but material to the prescriptions, 05b-X20, X21, X22 and X24. 05b-X23 concerns how the advance is stated.

### Assessment against Nature-style criteria

- **Originality** Limited and only partly assessable. The identities connect classical dominance algebra to the book's diversity partition, which is useful synthesis. The neutral result is stated in earlier chapters, the corrected reading is unattributed, and priority wording should be softened (X23, X25, X26). Novelty against the literature is not assessable.
- **Scientific importance** Real within hybrid breeding if the baseline is made explicit and the prescriptions are narrowed. Importance beyond that field is not established. Magnitudes rest on one gamma draw of d and mostly single simulated pool pairs, as the chapter largely acknowledges.
- **Interdisciplinary readership** Narrow. Population geneticists may value the between-pool coancestry form. The conclusions as framed address readers of this book.
- **Technical soundness** The derivations I checked are correct. The failures are in baseline, attribution of effect size, and extrapolation to decisions.
- **Readability for nonspecialists** Premises and limits are explicit, but density, cross-chapter dependence and two senses each of F_ST and GCA make it hard to follow without the earlier chapters (X33).

### Recommendation posture

Supportive if 05b-X19 is resolved and the prescriptions in X20 to X22 are narrowed or supported. In its present form the identities are established and the broader conclusions about what divergence buys and how to manage it are not.

### Checks executed and limits (as reported)

Installed dominance functions identical to the packet; chapter code extracted and run, printed results agree. Additional computations on the 1.55 decomposition, fixed-cov permutation, further drift, within against between crosses, alpha against heterosis for 60-hybrid sets, pool distance against heterosis, total variance monotonicity, tester numbers with additive effects and error, lm contrasts; one generator and few seeds, so counterexamples and not estimates. One script stopped at its last line and the check was completed in a second. Several derivations checked by hand. Tests not run, no render, figures not inspected, literature not assessed.

---

## Reviewer 3

Emphasis, fixed in advance, is interdisciplinary readership and readability for nonspecialists.

### Overall assessment

The chapter is careful about the conditions of its algebra, and the computed numbers I re-ran agree with the rendered text. The difficulty for a reader outside quantitative genetics lies between the algebra and its practical reading. The headline negation (divergence buys no heterosis) depends on a comparator that is not carried with the claim. The answer to why heterotic groups work is asserted without evidence about real germplasm. The management advice on divergence appears in several forms that do not combine into one rule. The protocol for real data omits experimental error. The prose also assumes a vocabulary and symbol set that a nonspecialist cannot reconstruct from the chapter. None of this overturns the identities. All of it affects what a reader would conclude from them.

### Who would be interested in the results, and why

Breeders who manage two heterotic pools would be interested, because the chapter links a marker-based diversity statistic to the expected heterozygosity of hybrids and says what that link does not deliver. Quantitative geneticists would value the split into shared, divergence and combining-ability parts. Statisticians could use the two-way layout and the relatedness sampling study as worked examples. Interest beyond these groups is limited by the density of notation and by reliance on one simulated germplasm generator.

### Major strengths

- The three premises are stated together, with the restrictive ones identified (chapter.qmd:73-113).
- The neutral mean result is derived briefly and predicts each half of the sweep with no fitted parameter (chapter.qmd:667-702).
- Single-draw results are often labelled as such, and dependence on one draw of dominance effects is declared (chapter.qmd:108-113, 1346-1353).
- The alignment scenario is followed by a stratified control that holds the shared term exactly fixed (chapter.qmd:871-909).
- The simulation parameter and the observed fixation statistic are explicitly distinguished (chapter.qmd:617-628).
- The protocol gives checks and warning signs, which is a usable format (chapter.qmd:1447-1451).

### Major Concerns

#### 05b-X34 (R3-M1)

- **Severity** Major. **Blocking** No. **Axis** Interdisciplinary readership and technical soundness (claim moderation)
- **Claim pointer** Pushing the pools apart does not give more heterosis, and divergence by itself is worth nothing.
- **Evidence pointer** chapter.qmd:46-54, 311-320, 345-347, 770-773, 795-800
- **Concern** The invariance holds for one quantity, the absolute expected dominance value of a between-pool F1 over an inbred mid-parent. Two comparisons an outside reader would naturally have in mind move strongly in the same neutral sweep. First, the chapter says that the classical heterosis between two random-mating populations is the sum of d times y squared (chapter.qmd:312-313). With flat dominance that is the `mean_sq_delta_p` column of the sweep table, which rises from 0.021 to 0.169 per locus. Second, between-pool crosses gain on within-pool crosses. I recomputed this with the chapter's seeds. Per locus, between-pool heterozygosity stays at 0.362 to 0.366, while the mean over within-pool crosses of distinct lines falls from 0.3585 to 0.2027. The advantage of crossing between pools grows from 0.007 to 0.161. Its expectation is 2 p*(1 - p*) F_BN per locus. The question "If divergence per se is worth nothing, why do heterotic groups work?" omits this comparator, although in this model between-group crosses already beat within-group crosses under pure drift. The opening has a related problem. Its first half says that at a given GD_T a change in GD_BS changes heterosis one for one, and its second half says that pushing pools apart does not raise heterosis. They are reconciled because drift does not hold GD_T fixed, which is explained much later (chapter.qmd:767-785).
- **Why it matters** A nonspecialist is likely to conclude that separating pools is irrelevant to the benefit of crossing between them. The comparator changes the interpretation of the title question.
- **Resolution test** Name the comparator wherever the negation is stated. Add the within-pool cross as a reference in the sweep table or figure, or state the algebraic gap. Limit "worth nothing" to the quantity shown to be invariant. Say at the opening that the second half concerns drift, where GD_T falls.

#### 05b-X35 (R3-M2)

- **Severity** Major. **Blocking** No. **Axis** Technical soundness (causal versus correlative claims)
- **Claim pointer** Heterotic groups work because real pools are not diverged at random with respect to dominance, and heterotic patterns cannot be recovered from divergence.
- **Evidence pointer** chapter.qmd:797, 824-869, 2166-2172
- **Concern** "Because real pools are not diverged at random with respect to d" is stated as fact. The chapter shows no data on real pools. Its evidence is a reassignment of one gamma draw of dominance effects across loci on one simulated pool pair. That shows alignment would matter if present, not that it is present. The later inference about heterotic patterns uses the same reassignment, which the chapter itself says compares genetic architectures with frequencies held fixed (chapter.qmd:2113-2118). A heterotic pattern compares pool pairs under one architecture, which is not examined. The chapter also reports a correlation of 0.78 between marker distance and heterosis across crosses (chapter.qmd:584-595), so distance is not uninformative in its own model. The sentence attached to @white2020 gives the chapter's reading of germplasm it did not analyse. The cited work is not in the packet and its content is not assessable.
- **Why it matters** This is the chapter's answer to "what actually buys heterosis" and one of its practical consequences. A reader from another field cannot tell that it is a hypothesis.
- **Resolution test** Present the real-pool explanation as untested, or supply evidence. For the pattern claim, compare several pool pairs under a fixed dominance vector or restrict the sentence to what the rearrangement shows.

#### 05b-X36 (R3-M3)

- **Severity** Major. **Blocking** No. **Axis** Readability for nonspecialists (stated practical consequence)
- **Claim pointer** The chapter explains why between-pool divergence is protected and why the fixation statistic should be held in a band.
- **Evidence pointer** chapter.qmd:26-28, 48-49, 913-916, 938-940, 1426-1429, 1746-1747, 2065-2085, 2150-2154; earlier_chapters_record.md:205 and 208
- **Concern** The reader meets "maintained rather than minimised", "singled out for protection", a band and not a maximum, "Decide the F_ST band on alignment, not on F_ST", "what to watch instead of the band", and finally no threshold. The opening attributes the maintenance claim to the book from the subdivision chapter onwards. The record of that chapter instead has GD_BS "monitored, not minimised as a symptom of drift, and not a target either", and says holding it is neither necessary nor sufficient for hybrid heterozygosity. The two reasons offered for a band (no neutral gain in the mean, and a falling SCA share) argue against high values only. I found no argument in the chapter for a lower edge, and in its sweep SCA variance and total variance are higher at the lowest divergence than at the highest. The chapter also says to log `mean_sq_delta_p` in a section that opens with "stand-ins for heterosis potential". That statistic rises about eightfold in the neutral sweep while expected heterosis is flat. It records divergence exactly but does not indicate heterosis.
- **Why it matters** A reader cannot state what the chapter advises a programme to do, or which part of the advice is derived here.
- **Resolution test** Give one plain recommendation, marking each element as derived here, taken from another chapter, or judgement. State that no lower bound is derived if that is so. Align the wording with the earlier chapter. Label `mean_sq_delta_p` as a divergence record that does not track neutral changes in heterosis.

#### 05b-X37 (R3-M4)

- **Severity** Major. **Blocking** No. **Axis** Technical soundness (feasibility of the practical consequence)
- **Claim pointer** Weighting the two diversity terms needs only two covariances and not per-locus dominance effects.
- **Evidence pointer** chapter.qmd:100-107, 1598-1600, 2074-2085, 2125-2136
- **Concern** Both covariances, cov(d, y^2) and cov(d, H_S), are defined over per-locus values of d. The chapter gives no estimator that avoids them. Step 3 says estimated per-locus effects are the only option that lets cov(d, y^2) be computed. The later bullet says a programme "does not need per-locus dominance effects" and that what must be estimated "is not much". Per-locus estimation rests on the premise that markers are the dominance loci, which the chapter calls its strongest. The effect of estimation error or linkage disequilibrium on the covariance is neither discussed quantitatively nor simulated.
- **Why it matters** The protocol ends by sending the decision to cov(d, y^2). A reader is told it is cheap to obtain without being shown how.
- **Resolution test** Supply an estimator of the two covariances that needs no per-locus effects, with a check of its error, or state that per-locus estimates are required and their adequacy is untested.

#### 05b-X38 (R3-M5)

- **Severity** Major. **Blocking** No. **Axis** Technical soundness (statistical rigour of the real-data protocol)
- **Claim pointer** On real data the row and column effects of a two-way fit are the combining abilities and its residual is SCA.
- **Evidence pointer** chapter.qmd:1447-1450, 1780-1784, 1871-1873, 1896-1907
- **Concern** Three statements are unsafe for field data. (a) The residual of `lm(H ~ factor(a) + factor(b))` contains plot error and any genotype by environment interaction, and with one value per cross nothing separates them from SCA. Step 6 notes that replication is needed to test SCA, and the tester formula sets error to zero for simulated H (chapter.qmd:1800), but Step 7 calls the residual s_ij without qualification. When I added independent error with variance equal to the SCA variance, residual variance was 1.96 times true SCA variance and its correlation with true SCA was 0.72. (b) Under R defaults the coefficients of that call are treatment contrasts, not centred effects. On the chapter's own H the raw row effects have mean -4.49 (after centring they match `gca_A`), so the mean-zero check fails if the instruction is followed literally. (c) A single-tester testcross is said to estimate mu plus g^A plus the tester's contribution "and nothing else". It also contains the specific deviation s_it, which differs among candidates, as chapter.qmd:1077-1084 explains. With the first pool-B line as tester that term reaches about 20 trait units and the correlation with g^A is 0.42.
- **Why it matters** The section is offered for a programme's own data. Following it would overstate SCA and could give false confidence in single-tester ranking.
- **Resolution test** State that the residual is SCA plus error unless replication separates them, indicate the model that does so, specify centring or sum-to-zero contrasts, and add s_it to the single-tester expression.

### Minor Comments

(All Severity Minor.)

- **05b-X39 (R3-m1)** [Readability] Element. Basic terms. Evidence. chapter.qmd:27, 46, 81, 126-129, 194. Issue. Heterosis is not defined in a plain sentence before its formula. Mid-parent, heterotic pool, tester, gene diversity and the budget alpha lack a working gloss. Correction. Add a short opening paragraph defining these terms, including which mid-parent "heterosis" refers to.
- **05b-X40 (R3-m2)** [Readability] Element. Symbols. Evidence. chapter.qmd:81, 309, 351-356, 514, 554-556, 777-778, 1579, 1917, 2092. Issue. GD_BI is not described in words. GD_WS appears before it is equated with GD_BI here. GD_WI is used before its gloss. The number of loci m and the line coancestry matrix f^L are not defined. theta_S, the label A3 and the "two inbreeding lenses" rely on other chapters. Correction. Add a symbol table or define each at first use, and use one name for the within-pool term where GD_WI is zero.
- **05b-X41 (R3-m3)** [Readability] Element. Index k. Evidence. chapter.qmd:1075-1078, 1759-1760. Issue. The text says k counts testers only in Step 6 and indexes loci elsewhere, but the earlier tester paragraph already uses k for testers. Correction. Use a separate symbol for the number of testers, or correct the statement.
- **05b-X42 (R3-m4)** [Figures and tables] Element. Units. Evidence. chapter.qmd:226, 328, 833, 1135. Issue. Sums over gamma-distributed effects are reported "in units of d", although d is a vector, and elsewhere the trait scale is named. Values such as 355.7 cannot be judged. Correction. Reserve "units of d" for flat dominance, call the others trait-scale units, and give a reference magnitude.
- **05b-X43 (R3-m5)** [Figures and tables] Element. The label `fst`. Evidence. chapter.qmd:621-623, 630-652, 1306, 1736-1746. Issue. Columns and prose label F_BN as `fst` next to advice about F_ST. In my recomputation GD_BS over GD_T runs from 0.030 to 0.303 while `fst` runs from 0.02 to 0.45. Correction. Label the columns F_BN and show observed F_ST beside them.
- **05b-X44 (R3-m6)** [Technical soundness] Element. Reading of the alignment identity. Evidence. chapter.qmd:819-822. Issue. Average divergence times average dominance is described as what F_ST can see. F_ST contains no d. Correction. Say that frequency statistics see the divergence factor only.
- **05b-X45 (R3-m7)** [Readability] Element. Sampling offset. Evidence. chapter.qmd:764-765. Issue. "the pools are few" reads as few pools. The preceding formula concerns few lines per pool. Correction. Write that the pools contain few lines.
- **05b-X46 (R3-m8)** [Readability] Element. The S1 panel section. Evidence. chapter.qmd:913-914, 930-936. Issue. The section raises `mean_abs_delta_p` for judgement and never judges it. The threshold that makes a locus "near-fixed" is not stated. Correction. Assess the statistic or drop the promise, and define the threshold.
- **05b-X47 (R3-m9)** [Technical soundness] Element. Condition for distance to determine heterosis. Evidence. chapter.qmd:578-579, 597-599. Issue. Flat d is called "precisely the condition", then an exception with non-flat d is given. Correction. Call it sufficient, or state the exact condition.
- **05b-X48 (R3-m10)** [Readability] Element. Verbal readings of GCA and SCA. Evidence. chapter.qmd:1061-1064, 1106-1107. Issue. "The cross is then predictable from the pool-A parent by itself" applies only to that locus. "Cross badly" means lower SCA, not necessarily a poor hybrid. Correction. Add "at that locus" and say "lower specific combining ability".
- **05b-X49 (R3-m11)** [Interdisciplinary readership] Element. What breeders select on. Evidence. chapter.qmd:57-58, 1086-1092. Issue. The introduction says breeders select on the distribution of heterosis. The later text says cross performance also carries additive value. Correction. Say selection is on hybrid performance, of which heterosis is one part.
- **05b-X50 (R3-m12)** [Readability] Element. Cost of the diversity budget. Evidence. chapter.qmd:46-49, 511, 533-540. Issue. "Diversity loss itself" is said to be no immediate dominance cost, while the opening identity makes hybrid heterozygosity fall with GD_T at fixed GD_BS. The scope (inbreeding depression, drift expectation or any selected set) is unclear. Correction. State the scope and what is held fixed.
- **05b-X51 (R3-m13)** [Reproducibility] Element. Step 1 threshold. Evidence. chapter.qmd:1568-1573. Issue. The warning sign tolerates heterozygosity up to the marker error rate, while the threshold requires zero to machine precision. Correction. Give one criterion for real genotypes.
- **05b-X52 (R3-m14)** [Claim moderation] Element. Usage cap remark. Evidence. chapter.qmd:1702-1704. Issue. A capped plan is said to sit between two table rows, but none is computed here. Correction. Compute it, cite where it is computed, or mark it as an expectation.
- **05b-X53 (R3-m15)** [Causal versus correlative] Element. Selection and dominance. Evidence. chapter.qmd:2174-2179. Issue. Selection on line performance is said to be unable to respond to d. For frequency changes to be unrelated to dominance, additive effects must be unrelated to dominance effects, which is not stated. Correction. State that assumption.
- **05b-X54 (R3-m16)** [Statistical rigour] Element. Expectation versus single draw. Evidence. chapter.qmd:1312, 1349-1352. Issue. The direction said not to depend on the seed is a property of the expectation. Over pool seeds 1 to 20, total variance rose between some adjacent grid points for 4 seeds, though it ended below its start in all 20. The alt text states a turn-down of GCA variance, which I found within the grid in 11 of 20 seeds. Correction. Add "in expectation" to the first and "in this draw" to the second.
- **05b-X55 (R3-m17)** [Figures and tables] Element. Table labels and captions. Evidence. chapter.qmd:586-589, 1969, 2007-2009. Issue. Code identifiers serve as row and column labels. The location table mixes percentages and proportions under bare names. One caption explains floating-point behaviour of a test function. Correction. Use descriptive labels with units and move software notes out of captions.
- **05b-X56 (R3-m18)** [Readability] Element. Structure of the argument. Evidence. chapter.qmd:64-65, 407-413, 1834-1857, 1920-2063. Issue. There are 32 labelled tables and 3 labelled figures. Many tables are residual checks of identities. Test tolerances, Monte Carlo residuals and a long dispersion study interrupt the path from question to result. There is no closing summary or schematic of results with their conditions. Reading the protocol first, as suggested, depends on terms defined in the derivations. Correction. Move verification detail to an appendix or callouts and add one summary box or schematic.
- **05b-X57 (R3-m19)** [Originality] Element. Claim of an own decomposition. Evidence. chapter.qmd:982-983. Issue. The exact orthogonal split is called the book's own without comparison to earlier treatments of the same expansion. Novelty is not assessable from the packet. Correction. Document the distinction from prior work, or call it the book's derivation without a priority claim.

### Technical failings that need to be addressed before the case is established

No concern is marked Blocking Yes. The identities and the neutral expectation stand under the stated premises. For the practical reading, X34 and X38 come first, followed by X35, X36 and X37.

### Assessment against Nature-style criteria

- **Originality** Judged only as a book chapter. The visible contribution is synthesis and worked verification. Priority relative to literature is not assessable.
- **Scientific importance** Useful within hybrid breeding because it limits an easy reading of a diversity statistic. The supplied evidence (one generator, mostly single draws, one dominance draw) does not support importance beyond the field.
- **Interdisciplinary readership** The question of what divergence buys could interest population geneticists and applied statisticians. X34 and X35 make the answer easy to misread outside the specialty.
- **Technical soundness** Re-run numbers agree with the rendered text. Weaknesses are comparator scope, empirical extrapolation and the field-data protocol.
- **Readability for nonspecialists** The weakest axis. Conditions are stated conscientiously, but terminology, symbols, table density and dispersed practical advice make the chapter hard to follow from outside.

### Recommendation posture

Supportive if the interpretive and protocol concerns are resolved. The broad-readership case remains underdeveloped.

### Checks executed and limits (as reported)

All chunks extracted and sourced with no errors; sweep, alignment, stratified, relocation, tester-scan, line-usage and dispersion values, the correlation 0.78, the peak 0.357 and the seed distribution agreed. Within against between crosses, GD_BS over GD_T, lm coefficients, residual with added error, single-tester column, pool seeds 1 to 20; some derivations by hand. Tests not run, figure images not available, literature not assessed.

---

## Cross-review synthesis (post-review; not shown to reviewers)

Written after the three reports were fixed. A concern is called consensus only when at least two reports raised the same underlying issue. Severity and blocking flags are those of the source reports.

### Consensus strengths

The algebraic core (split, theta_AB identity, neutral expectation, combining-ability expansion) holds and reproduces (all three). Conditions and single-draw limits are often declared (all three). The stratified alignment control (R1, R3) and the replicated relatedness study (R1, R2) are good practice.

### Consensus blocking concerns

- **K1. The alignment answer and the step 8 criterion.** cov(d, y^2) describes only the divergence term, 64 per cent of the 1.55 range passes through the shared term, and the current covariance does not predict the effect of further frequency change. Blocking in 05b-X1; raised as Major in X20 and X21.
- **K2. "Divergence is worth nothing" lacks its comparator.** Between-pool minus within-pool dominance value equals sum d y^2 and grows under pure drift. Blocking in 05b-X19; Major, not blocking, in X34. R1 scopes the same sentences to neutral divergence (X1 d), which is a related but different point.

### Other consensus major concerns

- **K3. Real-pool alignment asserted without data or citation** (chapter.qmd:797). X1(g), X19, X35. All three.
- **K4. Cost of alpha.** The unconditional "not a yield loss" and "in neither case ... an immediate dominance cost" (511, 539-540) do not follow; under flat d the change is that of GD_T + GD_BS. X2, X22, X50. All three.
- **K5. Real-data protocol (steps 6 and 7).** Error aliased with SCA, tester threshold error-free, default `lm()` contrasts not centred, single-tester expression omits s_it. X3, X10, X11, X24, X28, X38. All three.
- **K6. Two covariances without an estimator**, against step 3. X21(d), X37, in part X1(e).
- **K7. F_ST band has no supported lower edge and the advice does not combine into one rule.** X4, X21(c), X36.
- **K8. Opening restores wording that the earlier-chapter record shows as withdrawn.** X5, X23, X36. All three.
- **K9. Heterotic-pattern inference** (2166-2172) varies architecture, not pool pairs. X1(f), X27, X35. All three.

### Where emphasis differs across reviewers

R1 weighs statistical wording (X8, X9, X13). R2 weighs priority and attribution (X23, X25, X26) and testcross scope (X28), and shows that further drift leaves the aligned total unchanged (X21a). R3 weighs vocabulary, symbols, units, table density and the absence of a summary (X39, X40, X42, X43, X55, X56). R1 and R2 give opposite-looking examples for further divergence (a proportional push raises the total, X1 d; drift leaves it unchanged and a one-locus push lowers it, X21 a and b). These use different kinds of frequency change and are compatible; both say the current covariance is not the criterion.

### Forensic consistency findings (editor-side audit, not reviewer consensus)

Run after the reports were fixed, from the source, the frozen render and the scripts in `<scratchpad>/ch05b/audit/`. `nature-shared` consistency sweep NOT run.

| ID | Status | Location | Finding | Overlap |
|---|---|---|---|---|
| AUD-01 | passed | source, freeze | Chapter md5 equals the freeze hash, unchanged at the end of the review. | none |
| AUD-02 | passed | 631-765 | Sweep arithmetic holds (gain 0.0739, loss 0.0757, 2 %). Over pool seeds 1 to 200 the mean divergence is 0.01082 at fst 0.02 and 0.08615 at 0.45, against prediction plus offset 0.01080 and 0.08614. Draws across fst are practically uncorrelated (abs r at most 0.05). | none |
| AUD-03 | passed | 833-909, 1280-1344, 1874-1878 | Factor 1.55; relocation 70 %, 30 %, 28 %, 30 %; threshold k = 5; GCA peak formula. Step 4's line with 23 crosses is a pool-A line, as stated. Alternative placements in X1(c) and X20 reproduce (413.98 and 464.04). | X1, X20 |
| AUD-04 | confirmed_internal_error | 1075-1078 against 1759-1760 | k counts testers before step 6, although the text says it indexes loci everywhere else. | X41 |
| AUD-05 | confirmed_internal_error | 1555-1558 against 1501, 1526 | "Each replicate's mid-parent carries a sampling deviation" contradicts the fixed parental term (355.107 - 67.222 is the same constant over draws, by construction of `mp`). | X8 |
| AUD-06 | confirmed_internal_error | 1568-1573 | Warning sign tolerates heterozygosity up to marker error; threshold demands zero to machine precision. | X32, X51 |
| AUD-07 | confirmed_internal_error | 1844 | "Exact at k = 1": exhaustive mean over the 25 sets is 0.54932, formula 0.55157. | X9 |
| AUD-08 | aggregation_ambiguity | 1346-1353 against @tbl-het-relocation | Printed total rises from 138.8 to 141.1 between 0.15 and 0.20; "no amount of neutral divergence can hold the total up" is a statement about the expectation. | X13, X29, X54 |
| **05b-X58** (AUD-09) | provenance_gap | 1344 | "While the mean stays fixed throughout" is not computed for the gamma d used in that section (the mean sweep used d = 1). Recomputed on the same draws, E[H] is 355.8, 357.6, 352.7, 351.9, 359.3, 353.7, 344.0. Required. Say "in expectation" or print these values. Minor. | none |
| **05b-X59** (AUD-10) | confirmed_internal_error | 1451 against 1598-1600, 1651 | "Steps 1-5 need only genotypes and pool labels", yet step 3 option 1 needs a dominance model on hybrid data and the step 4 demonstration selects on the index. Required. Scope the sentence to flat d and to a selection already in hand. Minor. | none |
| **05b-X60** (AUD-11) | provenance_gap | 919-925 | Caption says the two quantities "agree row by row"; the table prints only the two means (the row-wise check is in `stopifnot`). Minor. | none |
| **05b-X61** (AUD-12) | aggregation_ambiguity | 1279-1281 against 646 | "Along the neutral sweep of @tbl-het-sweep" uses a grid with an extra point (0.15). Minor. | none |

The near-fixed threshold behind `frac_opposite_fixed` is 0.9 in `pool_complementarity()`; the chapter does not print it (supports X46).

### Minor revision checklist

1. F_ST band, F_BN labels and wording (X4, X15, X43).
2. Opening and attribution (X5, X25, X26, X57). Heterotic-pattern sentence (X27).
3. Alignment sentence on what F_ST sees (X6, X44). "Pools are few" (X16, X45). "Precisely the condition" (X14, X47).
4. Step 1 (X8, X32, X51). Tester section (X9, X10, X28, X41). lm route (X11).
5. Variance direction and mean, expectation against draw (X13, X29, X54, X58).
6. Unassessed `mean_abs_delta_p` and threshold (X17, X46).
7. Line selection and a against d (X18, X53). Within-pool diversity and the constraint (X7). Usage remarks (X12, X52). Additive-model remark (X30).
8. Terms, symbols, units, verbal readings, structure (X31, X33, X39, X40, X42, X48, X49, X55, X56). Alpha scope (X50).
9. Audit items (X59, X60, X61).

### Broad-interest and significance readout

Useful within hybrid breeding and diversity-constrained selection. A case for interest beyond that field is not established from this material (all three).

### Most important issues to resolve before a strong Nature-style case is established

K1 and K2, then K4 and K5, then K3, K6, K7, K8 and K9.

## Risk / unsupported claims

- Unsupported. Real pools are diverged non-randomly with respect to d (797).
- Unsupported. cov(d, y^2) decides whether pools should be pushed apart (2065-2085); weighting needs no per-locus d (2132-2136); heterotic patterns cannot be recovered from divergence (2166-2172).
- Overstated. No current-season dominance cost of alpha (511, 539-540).
- Missing validation. The protocol is not run on data with error or unknown d.
- Not assessable. All attributions to cited literature, novelty against the literature, figure images, chapters outside the record.
- Not run. `nature-shared` consistency sweep, package tests, a new render. Reviewer-computed numbers other than those in AUD-03, AUD-05 and AUD-07 were not re-verified here.
