# Nature-style advisory review, chapter 04 (population sizing), round 2, iteration 1

Material: `book/04-population-sizing.qmd` (1190 lines). Advisory referee, not an editorial decision. Concern IDs are shown as `04-X<n> (R<r>-<M|m><k>)`; the `04-X` label was added mechanically after the reports were frozen, the report text is as returned by each reviewer.

## Review setup

- **Input scope** One chapter of a scientific book (quantitative genetics, plant breeding), with its rendered output (the freeze hash equals the md5 of the source, so the rendered values belong to this exact text), its three figures, the simulator source `R/06_f2size.R` and the two cached CSVs it reads.
- **Assessment boundary** BOUNDED review of one chapter of a book, not a manuscript. Other chapters, the bibliography, cited full texts and prior literature were not supplied; reviewers saw only a record of what earlier chapters establish (00, 01, 02, 02b, 05b, 03; the "Establishes" and "Assumes" parts, no open items, and nothing about chapter 04), and cross-references to those are not treated as defects. "Originality" is read as what a reader learns that is correct and usable, which can legitimately be modest in a book.
- **Shared manuscript claim summary** For one biparental cross taken F1 to F4 by selfing, there is no single optimal number of plants. Retained diversity D follows 1 - (1 - H)/N plus a distortion floor, worst-region frequency and multilocus recovery saturate or fail to saturate at very different N, linked block length is set by the number of meioses (an intercrossing cycle, not field area), the F1 is a logistical decision, and D equals 2 GD so the panel feeds the later diversity kernel. All of it is for a simulated cross with three invented distorters.
- **Visible evidence base** Live checks of the identities (heterozygosity, E[D], junction recursion, closed-form N95, F1 formulas against an enumeration oracle), a cached SSD/SSD_attr/bulk/Syn1/Syn2 grid (20 sizes, 10 to 40 replicates), a neutral twin, 20-population replicate recovery curves, one bridge panel set.
- **Missing materials affecting confidence** No sensitivity to distorter strength, number or position; no quantitative-trait objective or cost; the external literature (Lee 2002, Winkler 2003, Sedcole 1977, Falque 2009) not supplied; `regenerate.R f2size` was not re-run, so the cached grid itself is not reproduced here.
- **Isolation (disclosure)** Each reviewer was a separate subagent invocation (model sonnet) given only the same packet (chapter, rendered output, figures, simulator source, cached data, record of earlier chapters, common rules) plus its own emphasis brief, fixed before launch: R1 technical soundness, R2 originality and importance, R3 readership and readability. Reviewers could not write report files (the harness refused), so each returned its report as text; I stored them below unchanged. All three ran in parallel and each report was complete before any other was read by me. They shared a filesystem and were instructed not to read each other's directories, so mutual blindness rests on that instruction plus separate contexts; I found no sign of cross-reading. A first launch of three reviewers was interrupted by the usage limit before any report existed, and all three were relaunched from scratch; no frozen report was rewritten.
- **Consistency sweep** The installed skill lacks `nature-shared/core/consistency-sweep.md`, so that check did NOT run. The forensic audit of the skill's own reference did run (below).

---

## Reviewer 1 (emphasis, technical soundness)

- **Overall assessment** This is a careful, self-auditing chapter. The simulator is checked against closed forms (heterozygosity halving, the diversity identity E[D] = 1 - (1 - H)/N, the junction recursion). Most results carry between-replicate uncertainty. The author declares limits (single distorter set, post hoc contrasts, UNVERIFIED citations). I re-derived the per-line ancestry variance (1 - H)/4, the F1 allele-loss and monomorphic-locus formulas, GD = D/2, N_s = 1/(2 - D), and the junction recursion A_(t+1) = A_t + L h_t (1.75 L at F4, 2.25 L for Syn1). All are correct. The remaining weaknesses are technical and local. (1) The bulk-scheme deficit is attributed to the selection coefficient, but the bulk also differs from SSD by with-replacement resampling, and my control run shows resampling explains a large share. (2) The "central practical result", that objectives saturate at very different N, compares non-commensurable criteria. (3) The recommendation of intercrossing against linkage drag omits a diversity cost visible in the chapter's own grid. (4) The F1 threshold (expected loss below one) leaves about a 62% chance of at least one allele loss at the number the chapter calls the minimum. Several statistical details can be tightened. None overturns the qualitative message. All concern whether the working-table numbers can be read as sizing guidance.
- **Who would be interested in the results, and why** Breeders and pre-breeders planning F2/F3/F4 plant numbers from a biparental cross, and quantitative geneticists who want a transparent simulator of ancestry, drift and segregation distortion. Students of population genetics will find the ancestry framing and the verification-first presentation useful. The audience for the specific numbers is narrow, because the chapter says they hold for one simulated map and one distorter set.
- **Major strengths** (i) Headline identities are verified live and asserted in the chunks, so the render fails if text and simulation disagree. (ii) Standard errors are taken between replicate populations, not markers (SA8), which is the correct unit for linked markers. (iii) The neutral twin cleanly isolates the distortion gap. (iv) Brackets on N_90 and on the recovery crossing admit that the grid cannot locate some crossings (min(p, 1-p)). (v) The junction deficit is measured, not hidden. (vi) The F1 loci-monomorphic formula is checked against an enumeration oracle. (vii) D, GD and N_s are related correctly, and the warning that N_eq is not a Wright effective size is correct.

### Major Concerns

**Concern ID** 04-X1 (R1-M1)
**Severity** Major
**Blocking** No
**Axis** mechanism-evidence / experimental-design
**Claim pointer** 04-population-sizing.qmd:613-621 ("This follows from a model input ... the loss of P2 ancestry is built into the scheme"), the heading at :583, and :639-642 ("the bulk is not a cheaper SSD -- it is a different experiment").
**Evidence pointer** 06_f2size.R:373 (`idx <- sample.int(n, n, replace = TRUE, prob = bulk_weights(...))`) against SSD `idx <- seq_len(n)` (06_f2size.R:375-376); 04-population-sizing.qmd:166-171 (SA6 calls the bulk a Wright-Fisher model); table at :589-611. My run a3.R (packet 06_f2size.R, 2 cM map, distortion active, 30 populations per cell, seed 11). At N = 30, mean D was SSD 0.962, bulk with beta = 0 (resampling only) 0.924, bulk with beta = 6 0.883, syn2 0.940. At N = 110 it was SSD 0.983, bulk beta = 0 0.973, bulk beta = 6 0.935, syn2 0.972.
**Concern** The bulk differs from SSD in two ways at once. (a) It uses the exponential weights with beta = 6. (b) Parents of each selfing generation are drawn with replacement, which is multinomial Wright-Fisher resampling. That adds drift and related lines even at beta = 0. The chapter attributes the whole deficit to (a). My beta = 0 control shows (b) alone lowers D by about 0.038 at N = 30 (about half of the 0.079 bulk-minus-SSD deficit) and by about 0.010 at N = 110 (about a fifth of 0.048). At N = 30 the beta = 0 bulk is already below syn2. So "lowest D because P2 loss is built in" is only partly true. Lines drawn with replacement can also share an F2 ancestor, so the N lines of a bulk panel are not N independent lines, and "N" on the bulk curve does not mean what it means for SSD.
**Why it matters** Resampling drift is controllable by a breeder (one seed per plant), while the selection part is a model input. Without the beta = 0 arm the reader cannot tell which effect a statement such as "the bulk is a different experiment" refers to. The same confound affects the 2.2-SE exploratory contrast at :631-639.
**Resolution test** Add a bulk arm at beta = 0 (ideally a small beta sweep) at a few N with the same replication. Report D against SSD and against beta = 6, and rewrite the attribution as a decomposition into resampling drift plus selection. Otherwise state that the deficit confounds the two and drop "follows from a model input" as the sole explanation.

**Concern ID** 04-X2 (R1-M2)
**Severity** Major
**Blocking** No
**Axis** claim-moderation / statistical-rigor
**Claim pointer** 04-population-sizing.qmd:42-45 and :699-702 ("the central practical result ... no single optimal N"); table at :781-847.
**Evidence pointer** N_90 definition at :703-711 and `n90()` at :784-787; recovery criterion P >= 0.95 at :712-713 and :832-835. Rendered table: D N_90 = 90 (bracket 70 to 110), min(p, 1-p) N_90 = 90 (bracket 30 to 350), recovery k = 3 at 50, k = 5 at 270, k >= 8 not reached.
**Concern** The table mixes a relative criterion (90% of the gain to the grid's largest N, so grid-dependent, as :707 concedes) for D and min(p, 1-p) with an absolute criterion (P >= 0.95) for recovery and no criterion for precision. Which objective "saturates first" therefore depends on the chosen levels and on k. For k = 3 recovery saturates before D, for k = 5 after, so the ordering is set by k, not discovered. That recovery needs more plants as k grows is a closed-form fact (eq. @eq-sizing-n95), so "no single optimal N" follows once two objectives with different k are listed. min(p, 1-p) does not carry the contrast (conceded at :878-886). The data also have a clean structure the chapter does not use. A weighted fit (a2.R) gives 1 - D = 0.00929 + 0.89/N, with intercept s.e. 0.00015 and 1/N coefficient 0.891 (s.e. 0.018), consistent with the neutral 0.875. The distortion floor equals the drift term at N = 0.875/0.00929 = 94, a principled "drift equals bias" size that agrees with the empirical N_90 = 90.
**Why it matters** The statement is the chapter's central result and drives the opening paragraph and the working table. N_90 for D and N_95 for k = 5 are not on one scale. They depend on arbitrary inputs (the 90% level, the grid end, k, three distorters).
**Resolution test** Either (a) put every objective on a common footing, for example plants to reach a stated D loss relative to neutral (or the drift-equals-bias size) against plants for a stated recovery probability, with thresholds varied in a short sensitivity table. Or (b) reword the central claim to say only that recovery needs steeply more plants as k grows and is far above the D requirement for k >= 5, and drop the implied ordering of D, min(p, 1-p) and k = 3 as a finding.

**Concern ID** 04-X3 (R1-M3)
**Severity** Major
**Blocking** No
**Axis** claim-moderation / agreement between prose and data
**Claim pointer** 04-population-sizing.qmd:688-697 ("Against linkage drag the instrument is an intercrossing cycle, not field area"), with :313-318.
**Evidence pointer** f2_results.csv mean D at N = 10, 30, 110, 390: ssd 0.9028, 0.9614, 0.9820, 0.9886; syn1 0.8786, 0.9498, 0.9766, 0.9859; syn2 0.8472, 0.9391, 0.9730, 0.9805. Table at :589-611 lists syn2 as "lowest other" at all ten displayed sizes. fig-sizing-diversity-1.png shows syn1 and syn2 below SSD at every N.
**Concern** The chapter's grid shows intercrossing costs diversity. Syn2 retains 0.056 less D than SSD at N = 10, 0.022 less at N = 30, 0.009 less at N = 110 and 0.008 less at N = 390. The cause is visible in `run_scheme` (06_f2size.R:361-368): each cycle draws N new gametes by random mating, which is an extra drift step. The chapter never mentions this cost. It recommends intercrossing against drag (:695-697), and the sections that quantify the junction gain (:313-318, :672-678) do not set it beside the D cost or the extra generation.
**Why it matters** A reader following the recommendation will believe intercrossing is free of diversity consequences, which the chapter's own figure contradicts. The chapter's theme is "size for the objective that binds", so the trade-off between objectives is the expected content.
**Resolution test** Add the D cost of Syn1 and Syn2 at a reference N (for example 110), its source (extra gamete sampling), and the SSD plant number giving the same D (via N_eq). State the extra-generation cost, or say it is not costed.

**Concern ID** 04-X4 (R1-M4)
**Severity** Major
**Blocking** No
**Axis** statistical-rigor / claim-moderation
**Claim pointer** 04-population-sizing.qmd:1002-1012 and the working-numbers table at :1027-1031 ("minimum" F1 plants; "that is the whole F1 sizing argument").
**Evidence pointer** Chunk :972-1000 (`n_f1 <- min(s$n_F1[s[[lost_col]] < 1])`, likewise `n_f1_loc`). My check (Rscript, h_res = 0.05, n_loc = 5000, so 500 heterozygous (parent, locus) pairs): at n = 10, E(alleles lost) = 0.977 and P(at least one lost) = 1 - (1 - 2 * 0.5^10)^500 = 0.62. At n = 9 (the loci criterion) E = 0.928 and P(at least one locus monomorphic) is about 0.60 (Poisson). P(at least one allele lost) falls to 0.059 at n = 14 and 0.030 at n = 15.
**Concern** "Expected number lost below one" is a mean criterion and does not protect the programme. At the reported minimum of 10 plants there is about a 62% chance that at least one parental allele reaches no F1 plant. The arithmetic is correct, but presenting the threshold as the "minimum" and as the whole F1 argument, and carrying it into the working table, misleads. A conventional target (probability of any loss below 5%) gives about 14 to 15 plants under the same scenario values.
**Why it matters** The F1 number is the only analytically derived entry of the working table and the one most likely to be copied. It understates the plant number for a conventional protection level by about a third to a half.
**Resolution test** Report the probability of at least one loss (exact binomial for alleles; 1 - exp(-E) for monomorphic loci) alongside the expected counts and say which threshold the F1 number is for, or restate the table entry as a stated probability target.

### Minor Comments

**Concern ID** 04-X5 (R1-m1)
**Severity** Minor
**Axis** statistical-rigor
**Affected element** Weighted slope of the distortion gap on N and its "-2 standard errors" (04-population-sizing.qmd:459-487, :531-537).
**Evidence pointer** rendered.md (weighted slope -2.5e-4 per 100 plants, s.e. 1.3e-4); my a1.R and a2.R on f2_results.csv.
**Issue** Weights n_rep/s^2 use s estimated from 10 to 40 replicates and are then treated as known (:466-469). The relative error of s at n = 10 is about 24%, and weights vary widely (N = 270, 330, 350 and 310 carry about 40% of the weight). My recomputed z is -1.998, and -1.91 with smoothed variances, so it is not a trustworthy significance statement. The estimand is also ill-chosen. Distortion bias in 1 - D is N-independent and drift is c/N, so the right model is 1 - D = a + c/N. That fit (a2.R) gives a = 0.00929 and c = 0.891 (s.e. 0.018), matching the neutral 0.875, and implies D tends to about 0.9907, which the chapter says was not computed (:486-487).
**Required correction** Replace the linear slope in N by the a + c/N fit, report a with its interval as the distortion floor and c against 0.875, and drop claims resting on the marginal weighted slope. If the slope is kept, use a smoothed variance model or report it unweighted.

**Concern ID** 04-X6 (R1-m2)
**Severity** Minor
**Axis** experimental-design / statistical-rigor
**Affected element** Junction-deficit interpretation (04-population-sizing.qmd:342-355, :389-404).
**Evidence pointer** rendered.md: tbl-sizing-verify-junctions (SSD -3.78, Syn1 -5.14, Syn2 -6.36 percent) and tbl-sizing-verify-spacing (-4.24 at 2 cM, -2.18 at 1 cM). My a4.R (neutral SSD, 8 panels of 200 lines, seed 77): -4.64, -2.17, -1.22, -0.61 percent (s.e. 0.49, 0.21, 0.39, 0.37) at 2, 1, 0.5 and 0.25 cM.
**Issue** The deficit scales roughly with spacing (ratio 1.94 from 2 to 1 cM) and extrapolates to about zero. That validates the recursion as the continuum limit, and 0.25 cM is within about 1.6 s.e. of zero. The wording "reduced but not removed" and "a spacing at which the count is unbiased was not looked for" leaves the reader unsure whether the recursion itself is biased. The inference that the deficit "grows with the number of junctions" rests on three ordered scheme means with no s.e. for the grid rows. The comparison of -4.24 (s.e. 0.19) with -3.78 (no s.e. given) at :398-404 is described as showing no resolvable distortion effect, but the 0.46-point difference is about 2.4 s.e. of the neutral mean alone.
**Required correction** State that the deficit scales with spacing and extrapolates to about zero, ideally with a third spacing. Give s.e. for the grid rows of tbl-sizing-verify-junctions or drop the "no resolvable effect" statement.

**Concern ID** 04-X7 (R1-m3)
**Severity** Minor
**Axis** statistical-rigor / mechanism-evidence
**Affected element** "The greedy subset did not exceed the GD of its panel" (04-population-sizing.qmd:1145-1162; tables :1091-1135).
**Evidence pointer** rendered.md subset table: GD_random 0.4543 (0.0079), 0.4531 (0.0084), 0.4507 (0.0099); GD_greedy 0.4787, 0.4870, 0.4881; panel GD 0.4824, 0.4926, 0.4938.
**Issue** A 10-line subset with self-pairs included carries a finite-set penalty (each line's near-1 self-coancestry divided by 10), so its GD is structurally below that of a 30 to 480 line panel. The whole-panel comparison therefore says little about a ceiling and the "measured statement" is close to guaranteed. Against the book's own random-subset reference, greedy exceeds the random mean by 3.1, 4.0 and 3.8 random-subset s.d. (my arithmetic on the table values), a clear negative alpha at all three panels. The chapter mentions the possibility (:1158-1160) but does not report it.
**Required correction** Report greedy against random in s.d. units, describe the whole-panel comparison as bounded by the finite-set penalty, or drop the sentence at :1155-1156.

**Concern ID** 04-X8 (R1-m4)
**Severity** Minor
**Axis** figures-and-tables
**Affected element** fig-sizing-multilocus and fig-sizing-ancestry.
**Evidence pointer** fig-sizing-multilocus-1.png (legend overprints k = 8 and k = 10 end points, N about 350 to 390); 04-population-sizing.qmd:889-911 (`type = "b"`, closed form `lty = 2`, no legend entry for it); fig-sizing-ancestry-1.png and the caption at :557.
**Issue** (i) The legend overprints the end of the k = 8 and k = 10 curves, which :870-873 discusses. (ii) `type = "b"` breaks the replicate lines near symbols so they look dashed like the closed-form curves, and the dashed curve is explained only in the caption. (iii) The caption says that at N = 300 the remaining departures "sit at the three distorters". The curve also shows about 0.55 to 0.6 over tens of cM beside the chromosome 4 distorter, across chromosomes 1 and 2, and at the end of chromosome 10. With one population and a sampling s.d. of p_hat near 0.03 the plot cannot separate drag from drift.
**Required correction** Move the legend, use `type = "o"` or add a legend entry for the closed form, and reword the ancestry caption ("centred on") or show a mean of several populations.

**Concern ID** 04-X9 (R1-m5)
**Severity** Minor
**Axis** reproducibility / agreement of package text with chapter
**Affected element** Package comments contradict the revised chapter.
**Evidence pointer** 06_f2size.R:19-20 ("Mean block lengths and allele frequencies are unaffected") against 04-population-sizing.qmd:107-119; 06_f2size.R:441 (`min_minor_freq`: "saturates earlier than diversity retained") against :878-886 (the grid does not locate its N_90, bracket 30 to 350).
**Issue** The roxygen text and file header carry the earlier, stronger claims the chapter has since qualified.
**Required correction** Update the comments in R/06_f2size.R to match the chapter and re-document.

**Concern ID** 04-X10 (R1-m6)
**Severity** Minor
**Axis** statistical-rigor
**Affected element** Derivation of eq. @eq-sizing-div (04-population-sizing.qmd:211-221), "not derived in full here".
**Evidence pointer** :211-221 and the first identities-table row (:194).
**Issue** The identity is exact and short, so the hedge undersells it. Under neutrality and a uniform F1 every locus has p_0 = 1/2 exactly, so the p_0 = 1/2 argument is the only case that arises. Per-line variance follows from E[a^2] = (1 - H)/2 + H/4, giving Var = (1 - H)/4. Independence of lines holds because each F4 line descends from a different F2 plant. That is also where it fails for resampling schemes (the bulk, cf. R1-M1).
**Required correction** Give the two-line derivation, state independence of lines as the condition, and note where it fails.

**Concern ID** 04-X11 (R1-m7)
**Severity** Minor
**Axis** statistical-rigor
**Affected element** The `ssd_attr` accounting (04-population-sizing.qmd:539-550).
**Evidence pointer** rendered.md: "accounts for 103% of it".
**Issue** The ratio is a sum over the grid dominated by the smallest N, where differences and noise are largest. The author notes the per-point ratio ranges widely and that no residual test was made.
**Required correction** Replace the single 103% by per-N residuals with s.e. or a pooled z, or soften "accounts for" to "is consistent with".

- **Technical failings that need to be addressed before the case is established** None is blocking. The items that most change how the numbers can be used are 04-X1 to 04-X4 (R1-M1 to R1-M4). 04-X5 to 04-X11 are statistical, figure and consistency corrections.
- **Assessment against Nature-style criteria**
  - Originality: modest by design, appropriate for a textbook chapter. The ancestry-only simulator, explicit junction accounting and neutral twin are a sound teaching construction. The Sedcole closed form and Fisher recursion are borrowed and acknowledged.
  - Scientific importance: the question matters in practice, and the finding that distortion sets a diversity floor that more plants do not remove is useful. Importance is limited by reliance on one distorter set. All three distorters act against the target genotype, so the recovery shortfall and the floor are properties of the inputs.
  - Interdisciplinary readership interest: good for breeders, population geneticists and simulation users. The SA1 to SA9 list is exemplary. The density of cross-references and chunk assertions is heavy for a nonspecialist.
  - Technical soundness: identities, F1 algebra, GD = D/2 and the recursion are correct, replication is at the correct unit, and uncertainty is generally reported. Weaknesses are the bulk confound, non-commensurable saturation criteria, the weighted slope with estimated weights, the F1 criterion and the uncosted intercrossing trade-off.
  - Readability for nonspecialists: conclusions are cautious and the cautions are visible. The legend overlap and the many grid-specific qualifiers will slow a nonspecialist.
- **Recommendation posture** Minor-to-moderate revision. The qualitative conclusions stand. Before the working numbers are used as guidance, add the beta = 0 bulk arm (R1-M1), put objectives on a common footing or soften the central claim (R1-M2), report the diversity cost of Syn cycles (R1-M3), and replace the expected-count F1 threshold or add the loss probability (R1-M4). The minor corrections are quick.

Runs by this reviewer (own directory, only the packet copy of `06_f2size.R` and the cached CSVs): gap regression, weights, 1 - D = a + c/N fit, N_90 and brackets; beta = 0 bulk control and Syn2; junction deficit at 2, 1, 0.5, 0.25 cM; F1 loss probabilities.

---

## Reviewer 2 (emphasis, originality and scientific importance)

- **Overall assessment** This is a careful, self-auditing teaching chapter. It builds a simulator for one biparental cross taken F1 to F4 by selfing and asks how many F2 plants are needed. Its strongest contributions are:
  - live checks of the identities against simulation (heterozygosity halving, E[D] = 1 - (1-H)/N, the junction recursion, the multilocus-recovery closed form);
  - a neutral twin that attributes the persistent diversity gap to segregation distortion;
  - replicated recovery curves in place of a single-population grid.

  I re-derived what I could from the cached grid and found no numerical error in the quoted values. My concerns are about how far the headline sizing conclusions go beyond the evidence, and how usable they are for a programme.
  - The "central practical result" (lines 699 to 706) partly rests on N90, a criterion whose value is fixed by the grid ends.
  - The sizing question is answered only for neutral-marker objectives, with trait response and cost left out.
  - One invented distorter configuration carries a recovery number (270) into the working-numbers table.
  - The drag claim rests on a metric that cannot see what field area buys.

  Originality is modest, as is appropriate for a textbook. The value lies in the reproducible demonstration, not in new theory.
- **Who would be interested in the results, and why** Breeders and pre-breeding teams planning a derived-line or donor cross (how many F2 plants, whether to add an intercrossing cycle). Quantitative geneticists teaching sizing, drift and map expansion, who want a runnable reference simulator. Readers of the wider book who need the bridge from line-level D to the GD constrained later. The multilocus recovery result (required N grows geometrically with the number of loci, and is sensitive to distortion) has the broadest practical interest.
- **Major strengths**
  - Every theoretical identity is checked live with stated tolerances (lines 249 to 295). The one check that stays biased, the junction deficit, is reported with its size and its dependence on map spacing (lines 361 to 404).
  - The neutral twin gives direct evidence for the distortion attribution: the twin gap is 5% and 1% of the grid gap at N = 110 and 390 (lines 489 to 537).
  - Recovery is measured on 20 replicate populations per N after noting that a single-population grid biases the first crossing low (lines 727 to 745). The closed form is checked neutral (0.825 vs 0.831).
  - Caveats are explicit throughout: the SA5 callout, the "exploratory" label on the post hoc contrast (lines 631 to 639), and the N_eq warning.
  - The result that an intercrossing cycle adds 0.5 L, not 1.0 L, junctions (lines 313 to 318) is useful and checked against the grid.

### Major Concerns

**Concern ID** 04-X12 (R2-M1)
**Severity** Major
**Blocking** No
**Axis** Claims versus evidence; construct validity of the summary criterion
**Claim pointer** 04-population-sizing.qmd:699-706 ("metrics saturate at different N"); 784-787 (n90 definition); rendered table row "Diversity retained (D), N90 = 90, bracket 70 to 110"
**Evidence pointer** 04-population-sizing.qmd:784-787; f2_results.csv (SSD rows); chk.R
**Concern** N90 is the smallest grid N reaching 90% of the gain from N = 10 to N = 390. For a quantity that is exactly 1 - c/N, which the chapter itself establishes for SSD and confirms with the neutral twin, that point is set by the grid ends, not by the system. Analytically, for D = 1 - c/N with ends 10 and 390, N90 = 81.3. The grid gives 90. If the grid started at 30 the same function gives 177, and at 50 it gives 232. The chapter notes that "a longer grid would move it" (lines 706 to 707) but not that this holds for any hyperbola. The contrast with recovery then compares a grid-relative criterion (90% of an end-to-end gain) with an absolute one (P >= 0.95), so the size of the gap between "D saturates" and "recovery does not" depends on the thresholds chosen. The working-numbers table reuses N90 (lines 1034, 1049 to 1051). The marginal-gain table (lines 916 to 934) shows only that the grid lacks power at 10 replicates and a step of 20. The expected neutral gain per step past N = 90 runs from 0.0018 down to 0.0001, so "14 of 15 steps within two s.e. of zero" reflects resolution, not saturation. The qualitative message is correct and well supported: D loss falls as 1/N while k-locus recovery needs exponentially more plants. It is presented as an empirical finding with a number (90).
**Why it matters** A reader will carry "D saturates at about 90 plants" to the field, but the number is an artefact of grid design. The transferable statement is the absolute loss 0.875/N plus a distortion floor of about 0.0095.
**Resolution test** Replace or supplement N90 with an absolute criterion for D (for example, smallest N with 1 - D below a stated tolerance, which is analytic). Alternatively, state that N90 of any 1/N curve is fixed by the grid ends and show how it moves with the grid. Present the contrast with recovery on commensurable criteria.

**Concern ID** 04-X13 (R2-M2)
**Severity** Major
**Blocking** No
**Axis** Scientific importance and usability; scope versus framing
**Claim pointer** 04-population-sizing.qmd:17-21 ("the question every programme has to answer before it plants anything"); 1014-1058 (working numbers); 1178-1183
**Evidence pointer** 04-population-sizing.qmd:227-231 (SA9); 1030-1036; 1178-1183
**Concern** The chapter is framed as sizing a panel for a programme, but every objective it sizes for is a neutral marker property: retained diversity, worst-region frequency, p_hat precision, and recovery of a P2 homozygote at random unlinked loci. SA9 excludes selection intensity on the trait (expected best of N, variance of F4 lines, probability of a transgressive line), which is the usual reason breeders enlarge a population. No cost enters (lines 1180 to 1182). The working-numbers table therefore gives little a programme can use directly:
- The F2 row gives 270 only "if the binding objective is recovery at k = 5".
- The next row says that at k >= 8 the target is not reached and the size is "set by the precision required for p_hat". No precision target or selection rule is given.
- The D row is "a reference point, not a size", and the F4 row says "set by seed need".
- The only unconditional number is the F1 minimum of 10, which follows from a two-line argument that does not need the simulator.

The caveats are honest, but the title, the opening and "central practical result" promise more than the table can use.
**Why it matters** A breeder cannot decide a field size from the working table without supplying the objective, k and cost that the chapter leaves open. The usable lesson is not stated: beyond roughly 5 to 6 unlinked loci, an F2 panel is the wrong instrument, and one should switch to backcrossing or marker-assisted recombination.
**Resolution test** Either narrow the framing (title or first paragraph: "sizing for diversity and genotype recovery, not for trait response") and say in the table that no recommendation is possible without a declared objective, or add one worked decision path (objective, k, tolerance, resulting N, and the point at which the answer changes instrument). A single quantitative-trait objective would close most of the gap but is not required if the scope is stated.

**Concern ID** 04-X14 (R2-M3)
**Severity** Major
**Blocking** No
**Axis** Sensitivity and robustness; over-generalisation
**Claim pointer** 04-population-sizing.qmd:864-870 ("closed-form N95 understates what this simulated cross needs ... 185 ... 270 (bracket 230 to 290)"); 1030-1031 (270 carried into the working table); 148-158 (callout)
**Evidence pointer** 06_f2size.R:47-58 (three illustrative distorters: k = 0.80 and 0.68, w11 = 0.45); rendered lines 935-962; chk.R
**Concern** The inflation of N95 over the closed form is a function of three illustrative distorters and loci drawn uniformly on distinct chromosomes. Any given locus set is near or far from a distorter by chance. The author discloses this (callout, line 869), yet 270 still enters the working table. The data hold a more transferable result that the chapter does not use. From the k = 5, N = 110 distorted mean (0.752) the implied average per-locus P2P2 probability is 0.417 against 0.4375 neutral, about a 5% reduction. P depends on that probability to the k-th power, so this moves the closed-form N95 at k = 5 from 185 to between 228 (q = 0.42) and 291 (q = 0.40). The effect compounds with k. A relative per-locus deficit d multiplies the required N by about (1 - d)^(-k). No sensitivity to distorter strength, number or distance from the target loci was run. The generalisable amplification law is not drawn out, while the non-generalisable number is tabulated.
**Why it matters** A programme with a different distortion landscape, none at all, or a target locus sitting on a distorter will get a different N95. Presenting 270 invites reuse. The amplification formulation is what transfers.
**Resolution test** Report the recovery inflation as a function of per-locus P2P2 probability (closed form with an empirical q in place of (1-H)/2). Run at least two further distorter configurations (strengths halved and doubled, or distorters off the sampled chromosomes) to show the range of N95 at k = 5. Alternatively, drop 270 from the working table and give the formula with the neutral 185.

**Concern ID** 04-X15 (R2-M4)
**Severity** Major
**Blocking** No
**Axis** Claims versus evidence; surrogate metric
**Claim pointer** 04-population-sizing.qmd:695-697 ("Against linkage drag the instrument is an intercrossing cycle, not field area")
**Evidence pointer** 04-population-sizing.qmd:644-697; rendered tbl-sizing-block-length (SSD slope -0.002 junctions per 100 plants, s.e. 0.069); rendered tbl-sizing-bulk-vs-ssd (syn2 is the lowest non-bulk scheme at all N)
**Concern** The conclusion is drawn from mean junctions per haplotype over 20 sampled lines per replicate. A mean count is fixed by the number of meioses, and the chapter shows this, so independence from N is the expected result and not a test. Linkage drag in a programme concerns the probability that at least one line has a breakpoint close to a particular target interval. That is a rare-event quantity which rises with N, as multilocus recovery does in the chapter's own section. An intercrossing cycle also lowers D at equal N and adds a generation. That cost is never set against the shorter blocks (43 cM to 31 cM). The sentence is phrased as a claim about drag but supported only for mean block length.
**Why it matters** Readers may conclude that field area is useless against drag. For a specific target interval the opposite can hold. The simulator has the junction positions, so the claim can be tested.
**Resolution test** Either restrict the sentence to "mean block length" and state that drag at a specific interval was not measured, or add a measurement. For example, give the probability that the panel contains a line with a breakpoint within x cM of a chosen locus, against N and scheme with replicates. Report the D cost of the Syn cycle next to it.

### Minor Comments

**Concern ID** 04-X16 (R2-m1)
**Severity** Minor
**Axis** Controls and confounding
**Affected element** Bulk section (lines 583-642)
**Evidence pointer** 04-population-sizing.qmd:160-173; 06_f2size.R run_scheme, bulk branch (sample.int with replacement and prob = bulk_weights)
**Issue** The bulk differs from SSD in two ways at once: resampling with replacement (extra drift) and exponential P1 weighting (beta = 6). The deficit is attributed to the second without a beta = 0 control. The heading reports as a result an ordering that holds by construction, and the effect size depends on an uncalibrated beta.
**Required correction** Add a beta = 0 bulk (and ideally a second beta), or retitle the section as an illustration of a modelling assumption. Do not offer the "6.7 to 20.9 standard errors" margin as evidence, since it tests the construction.

**Concern ID** 04-X17 (R2-m2)
**Severity** Minor
**Axis** Originality and attribution
**Affected element** Junction recursion and Syn increment (lines 77-83, 180, 313-318)
**Evidence pointer** 04-population-sizing.qmd:77-78 ("which is this chapter's own"); 88
**Issue** The chapter claims the recursion as its own. From my recollection, map expansion under repeated intermating, and about half a map length per intercross generation, are established in the advanced-intercross and intermated-RIL literature (for example Darvasi and Soller). That literature is not in the packet, so this is not assessable here. The priority claim is stronger than the evidence shown and is unnecessary in a textbook.
**Required correction** Reword to "derived here from the junction recursion of Fisher (1954)" and cite the intermating literature for the 0.5 L per cycle result, or state that priority was not checked.

**Concern ID** 04-X18 (R2-m3)
**Severity** Minor
**Axis** Presentation
**Affected element** fig-sizing-multilocus
**Evidence pointer** 04-population-sizing.qmd:909-910; fig-sizing-multilocus-1.png
**Issue** The legend sits on the k = 8 and k = 10 curves and error bars near N = 330 to 390, obscuring the points the text quotes (0.293, 0.057). The dashed closed-form curves have no legend entry.
**Required correction** Move the legend off the data region and add a "closed form, no distortion" entry.

**Concern ID** 04-X19 (R2-m4)
**Severity** Minor
**Axis** Statistical reporting
**Affected element** Closed-form N95 versus grid first crossing (lines 864-868; tbl-sizing-saturation)
**Evidence pointer** 04-population-sizing.qmd:733-739, 861-862; rendered rows k = 3 and k = 5
**Issue** The closed form is continuous (185, 34) and the empirical value is a first crossing on a step-20 grid. At k = 3 the two coincide at grid N = 50 although the closed form is 34. The 185 vs 270 inflation at k = 5 is therefore partly a grid effect, which the bracket (230 to 290) shows is not all of it but does not separate.
**Required correction** Interpolate the replicate curve to P = 0.95 with a bootstrap interval and compare it with the continuous closed form. Alternatively, apply the closed form on the same grid for both numbers, as is already done at k = 3.

**Concern ID** 04-X20 (R2-m5)
**Severity** Minor
**Axis** Interpretation
**Affected element** "N equivalent" column of tbl-sizing-ssd-grid and the N_eq callout
**Evidence pointer** 04-population-sizing.qmd:426, 1064-1072; f2_results.csv (n_eq = 77 at N = 390)
**Issue** The table prints N_eq = 77 beside N = 390 with no caveat, and the warning comes about 600 lines later. This invites "390 plants behave like 77", which is the misuse the callout forbids. It also does not match recovery, where about 46% more plants are needed at k = 5.
**Required correction** Put a one-line caution in the table caption, or move the column to the callout section.

**Concern ID** 04-X21 (R2-m6)
**Severity** Minor
**Axis** Importance of the bridge section
**Affected element** "Where this connects" (lines 1074-1183)
**Evidence pointer** 04-population-sizing.qmd:1137-1143 (GD = D/2); 1155-1162 (greedy subset result, "does not establish a ceiling")
**Issue** The main result is a definitional identity (GD = D/2). The one empirical statement, that greedy 10-line subsets did not exceed panel GD, is itself said not to establish anything (three panels, one subset size, a heuristic). The N_s callout repeats an earlier chapter.
**Required correction** Shorten to the identity and the conditional statement that no selection restores an allele the panel lacks. Or add one informative measurement, for example how panel D at N = 30 versus 390 changes the attainable subset GD against a random subset, as alpha is defined later.

**Concern ID** 04-X22 (R2-m7)
**Severity** Minor
**Axis** Readability for nonspecialists
**Affected element** Chapter opening (lines 15-45) and the SA1 to SA9 apparatus
**Evidence pointer** 04-population-sizing.qmd:23-45; 699-706
**Issue** The first three paragraphs position the chapter against programme labels A1 to A8, S2 and SA2 before saying what it finds. The central result first appears about 650 lines in. A reader from a neighbouring field must hold two similar label series (A1-A8, SA1-SA9) first.
**Required correction** State the three main findings in the first paragraph and move the A-label mapping to a short box. The three findings are: D loss is 0.875/N plus a distortion floor; recovery needs exponentially more plants with k; one intercross cycle adds 0.5 L, not 1.0 L.

- **Technical failings that need to be addressed before the case is established** None is blocking. The numbers I could re-derive are consistent with the chapter. Points to address are R2-M1, R2-M2, R2-M3 and R2-M4 (04-X12 to 04-X15).
- **Assessment against Nature-style criteria**
  - Originality: modest, appropriately so for a textbook. The closed form is Sedcole's and the junction recursion follows Fisher's. Map expansion under intercrossing is, from my recollection, established elsewhere (not assessable here). The new element is the combined, reproducible simulator and its verification.
  - Scientific importance: the most transferable result is geometric growth of required plants with k, and its sensitivity to per-locus transmission. It is under-exploited (R2-M3), and the "central result" is partly an artefact of grid design (R2-M1).
  - Interdisciplinary readership interest: real across breeding, pre-breeding and simulation teaching, but the opening is label-dense (R2-m7).
  - Technical soundness: high for what is verified (identities, neutral twin, replicate recovery). The weakest links are the bulk comparison (R2-m1), the drag inference (R2-M4) and the discretised closed-form comparison (R2-m4).
  - Readability for nonspecialists: helped by explicit assumptions and caveats, hindered by notation and a delayed result.
- **Recommendation posture** Minor-to-moderate revision. Restate "saturation" on absolute criteria. Frame the working-numbers table as objective-conditional, with the amplification law or a distorter sensitivity behind it. Restrict the drag sentence to what mean block length shows, or test it directly. No blocking concern.

Run by this reviewer: `chk.R` (own directory) on the packet CSVs; analytic N90 81.3 / 177 / 232 for grid starts 10 / 30 / 50, implied per-locus P2P2 probability 0.417, N_eq 77 at N = 390.

---

## Reviewer 3 (emphasis, interdisciplinary readership and readability)

- **Overall assessment** The chapter sizes the F2 population (and F1) for a simulated biparental selfing cross carried to F4. Its core message is sound and useful: there is no single optimal N, because diversity retained, worst-region ancestry frequency and multilocus recovery saturate at very different N (04-population-sizing.qmd:42-45, 699-886). The author is unusually candid about what was and was not measured. The identities are checked live against simulation (238-404). My concern is readability for a reader outside the specialty. The chapter is written as an audit trail for a specialist who has read the earlier chapters. A plant breeder, a statistician or a geneticist from another field cannot easily recover four things.
  - What decision the chapter serves.
  - What the three or four statistics mean in breeding terms.
  - What number to take away.
  - Why about a third of the text verifies the simulator.

  The decision-relevant numbers are correct as far as I could check, but they arrive late, in a dense table, mixed with author-process commentary. No error of fact was found in the parts I checked. I ran Rscript from my own output directory with these results.
  - Closed-form N95 for k = 3, 5, 8, 10 returns 34, 185, 2230, 11659, matching the Closed form column of the saturation table.
  - Expected alleles lost for n = 4 and n = 10 F1 plants returns 62.5 and 0.977, matching the F1 table.
  - N90 of D and of min(p, 1-p) on the SSD rows of f2_results.csv both return 90, matching the saturation table.
- **Who would be interested in the results, and why**
  - Plant breeders planning how many F2 plants to grow for a line-development cross.
  - Pre-breeding and donor-introgression programmes that need to recover several donor alleles in one line.
  - Population geneticists interested in drift versus segregation distortion as separate causes of diversity loss.
  - Simulation and teaching users who need a validated F1 to F4 simulator and its closed-form checks.

  Two findings are of broad interest. More plants remove drift loss but barely reduce the distortion bias. An intercrossing cycle, not field area, is what shortens linked blocks.
- **Major strengths**
  - A clear organising claim, no single N, stated early (42-45).
  - Declared assumptions SA1 to SA9, and an explicit warning that the distorters are plausible, not measured (148-158).
  - Closed forms (eq-sizing-div, eq-sizing-n95, expected junctions) tested against live simulation. The discrepancies (junction deficit, distortion effect on recovery) are reported rather than hidden (342-404, 849-876).
  - The F1 argument separates alleles lost from loci made monomorphic and checks the latter against an enumeration (962-993).
  - Exploratory contrasts are labelled as such (631-642). A bracket that does not locate N90 for the worst-region statistic is reported (878-886).
  - Alt text is present for all three figures.

### Major Concerns

**Concern ID** 04-X23 (R3-M1)
**Severity** Major
**Blocking** No
**Axis** Readability for nonspecialists; presentation of the central result; scope of claims
**Claim pointer** 04-population-sizing.qmd:17-21 (question "how many plants?"), 42-45 (central claim), 1014-1058 (working numbers)
**Evidence pointer** 04-population-sizing.qmd:42-45; 699-703; 1019-1058; rendered.md:1149-1156
**Concern** The chapter asks "how many plants?" but never says in plain terms what a breeder wants the F4 panel to do, so the three objectives appear without motivation.
- "Recovery of a P2 homozygote at k unlinked loci" (712-725) is introduced with no sentence saying that this is the situation of stacking k target alleles from the second parent into one line. An outside reader will not see why k = 3, 5, 8, 10 or why P >= 0.95 is the target.
- The central result is stated at 42-45 without a single number. The only place a reader can read off what to plant is the Working numbers table at 1014-1058, after about 1000 lines.
- The answer there is conditional: 270 "if the binding objective is recovery at k = 5"; "not reached" for k >= 8; "set by the precision required for p_hat", although no precision criterion is ever defined; N90 for D "a reference point, not a size".
- The table cannot be turned into a decision without an unstated rule for which objective binds.
- The F1 row (10 plants) answers a different scenario from the one the chapter simulates (heterozygous parents with h_res = 0.05, 5000 loci), while SA2 says the F1 is logistical.
- The chapter is accurate, but a reader finishes it unsure what to grow. The appropriate hedging is not separated from the take-home.

**Why it matters** For an interdisciplinary or practitioner reader the usable output is the point of a sizing chapter. A sentence like the following should be findable on the first page, with the caveat attached: "for this simulated cross, 3 loci need about 50, 5 loci about 270 (bracket 230 to 290), 8 or more loci are out of reach at N up to 390, and D is within about 1% of its ceiling from about 90 plants". The reader should also be told what to do when the objective is out of reach, for example to change the design rather than add plants.
**Resolution test** An opening box or paragraph states four things.
- (a) The breeding goal behind each of the three objectives, in one sentence each.
- (b) The headline numbers for this simulated cross with their brackets and the single-configuration caveat.
- (c) A rule for choosing the binding objective, and what to do when none of N <= 390 meets it (k >= 8).
- (d) A criterion for the "precision of p_hat" row, or its removal from the Plants column.

A reader outside the specialty can then answer "how many F2 plants for 5 target alleles?" from the first page.

**Concern ID** 04-X24 (R3-M2)
**Severity** Major
**Blocking** No
**Axis** Order of argument; definitions and notation; scope boundary of the chapter
**Claim pointer** 04-population-sizing.qmd:23-40, 57-236, 238-404
**Evidence pointer** 04-population-sizing.qmd:23-40 (programme labels), 27 and 175-183 (H used before defined), 42-45 and 201-205 (D used before defined), 68-83 and 233 and 664 (junction, block length), 695-697 (linkage drag), 160-173 (five schemes in one paragraph), 238-404 (verification)
**Concern** The argument is ordered for a reader who already knows the book and the field.
- (1) The second paragraph (23-40) maps the chapter onto programme assumptions A1 to A8, stage S2, heterotic groups and cycles before any biology or statistic is introduced. Its practical content (the panel is a pre-breeding population, and the labelling changes no number) fits in one sentence or a footnote.
- (2) Symbols are used before they are defined.
  - H = 0.125 appears at 27 and is defined at 175-183.
  - D appears in the claim at 42-45 and is defined at 201-205.
  - "Saturate" and N90 are defined at 703-711.
- (3) "Junction" and "block length" underpin the Syn cycles, the junction deficit and the block-length subsection. They are used at 68-83 and only defined in passing at 233 (a change of ancestry between adjacent markers) and 664 (map length over junctions plus chromosomes). "Linkage drag", the reason the reader should care about block length, appears once, at 695, and is not defined in the chapter.
- (4) SSD, ssd_attr, bulk, Syn1 and Syn2 are described in one run-on item (160-173). The bulk's weight formula and beta come before the reader knows what the schemes are for (conserving diversity versus mimicking natural selection).
- (5) About 170 lines of simulator verification (238-404), including a junction-deficit analysis with its own sub-experiment, sit before the first result at 406. They are valuable but concern the tool, not the biology, and they delay the answer.

**Why it matters** A nonspecialist will either stop at the assumptions or read the results without the vocabulary. They may also mistake the author's internal bookkeeping (SA1-SA9, A1-A8, S2) for content they must master.
**Resolution test**
- Define H, D, SSD, the other four schemes, junction and block length before first use. Linkage drag needs one sentence saying why it matters for a donor cross.
- Move the A1-A8 mapping to a footnote or the end.
- Move the verification after the results, or into an appendix, or into a labelled box with a one-paragraph summary up front.

A reader unfamiliar with the book can then read the results without a back-reference.

**Concern ID** 04-X25 (R3-M3)
**Severity** Major
**Blocking** No
**Axis** Take-away correctness; criteria compared in the central contrast; interpretation of effect size
**Claim pointer** 04-population-sizing.qmd:42-45, 699-711, 878-886
**Evidence pointer** 04-population-sizing.qmd:703-725 (N90 is relative to the grid end; P >= 0.95 is absolute); rendered.md:920-928 (saturation table); rendered.md:1154 ("+300 plants buy +0.0072 of D"); 489-537 and rendered.md:606-609 (gap is about 0.01 of D)
**Concern** The headline that the objectives "saturate at very different N" compares two different kinds of criterion.
- For D and min(p, 1-p), "saturation" is N90, the first N reaching 90% of the gain between the smallest and largest N in the grid (703-709). The author notes that a longer grid would move it.
- For recovery the criterion is an absolute target, P >= 0.95 (712-713).
- The first is a statement about the shape of a curve over an arbitrary window and has no breeding meaning. The chapter itself says N90 is "a reference point, not a size" (1021). The second is a target with a consequence.
- A reader scanning the saturation table (rendered.md:920-928) sees "90" next to "270" and "not reached". They take away that D is satisfied at 90 plants while recovery needs more, which is true only in this arbitrary sense.

No plain-language translation of D is given.
- The reader is not told that D = 0.98 versus 0.99 means 2% versus 1% of the F2's gene diversity lost.
- The reader is not told that the distortion gap occupying much of the diversity section is about 0.01 in D (0.0087 to 0.0108, 476-479). That is smaller than the drift loss at N = 30 (about 0.04).
- Without this scale, "a bias which more plants barely reduce" (532-533) and "the gap is the segregation distortion" can be read as larger than they are.
- The worst-region statistic min(p, 1-p) is shown by the author to be undetermined by the grid (878-886), yet it remains one of the three headline rows.

**Why it matters** An interdisciplinary reader will extract this contrast as the lesson. It should rest on objectives with comparable, decision-relevant criteria, and the size of each loss should be readable without knowing the metric.
**Resolution test** Do one of two things.
- Express all objectives against a common kind of target, for example the N at which expected diversity loss falls below a stated percentage, next to the N for P >= 0.95.
- Or state explicitly in text and table that N90 is a curve-shape marker and only the recovery row is a sizing target.

In either case, add one sentence translating D into per cent of F2 gene diversity lost, and the distortion gap into the same unit. Demote or drop min(p, 1-p) from the headline contrast, since the chapter says the contrast rests on D and recovery (885-886).

**Concern ID** 04-X26 (R3-M4)
**Severity** Major
**Blocking** No
**Axis** Tables and captions; statistical apparatus in the body text
**Claim pointer** 04-population-sizing.qmd:781-847 (tbl-sizing-saturation), 1019-1058 (tbl-sizing-working-numbers)
**Evidence pointer** 04-population-sizing.qmd:783 (caption, about 230 words), 828-846 (five criteria in one table); rendered.md:920-928, 1149-1156; 789-797 (bracket formula in code); 464-486 (weighted slope paragraph)
**Concern** The two tables that carry the chapter's message are hard for an outside reader. The saturation table has six columns whose meaning differs by row.
- The criterion is N90 for two rows, "none: SE falls as N^(-1/2)" for a third, and "mean P >= 0.95" for the rest.
- The "2-s.e. bracket" follows a different rule for D and min(p, 1-p) than for recovery. The 783 caption spends about 230 words explaining both.
- The "Value at largest N" column holds a diversity value, a frequency, a standard error and a "mean (s.e.)" probability.
- Six cells contain "--".
- The reading "30 to 350" for min(p, 1-p), a bracket 12 grid steps wide, is explained only in prose 160 lines later (878-886).

The Working numbers table has three problems.
- Its Generation column has blank cells.
- Its Plants column mixes numbers and sentences.
- Its F3 and F4 rows have "Plants" content that is not a plant number.

The weighted least-squares slope, its standard error and the z of the gap (464-486), and the bracket construction, are reported in full in the body. That suits a methods appendix, not a text for someone who only wants to know whether adding plants helps. The plain finding is a half-sentence at 533-536.
**Why it matters** Nonspecialists read tables before prose. A table that needs a 230-word caption and external prose invites misreading. For example, "not reached" can be taken as "needs more than 390" without noticing that the closed form says 2230 and 11659.
**Resolution test**
- Split the saturation table by objective type: curve-shape markers in one small table, sizing targets in another.
- Give each column one meaning.
- State the 2-s.e. bracket rule once in text, not in the caption.
- Restructure the Working numbers table as Generation, Quantity sized, Value, Condition.
- Move the weighted-slope and bracket construction to a short methods note.

A reader should be able to read the recovery rows without opening the caption.

### Minor Comments

**Concern ID** 04-X27 (R3-m1)
**Severity** Minor
**Axis** Relevance; readability
**Affected element** SA3 paragraph on intermated RILs, Lee 2002 and Winkler 2003 (lines 70-90)
**Evidence pointer** 04-population-sizing.qmd:70-90
**Issue** About twenty lines argue about the "four-fold" map expansion in intermated B73 x Mo17, derive (2 + g/2)L junctions, and end with "was not checked against the full text (UNVERIFIED)". The chapter's simulations use no intermated map. A reader sizing a population meets an unresolved literature detail inside the first assumption that matters.
**Required correction** Reduce SA3 to what the model uses: map length, spacing, composite not intermated. Keep a one-line warning not to use intermated-RIL maps. Move the recursion comparison and the UNVERIFIED note to a footnote or the methods appendix.

**Concern ID** 04-X28 (R3-m2)
**Severity** Minor
**Axis** Naming and labelling consistency
**Affected element** tbl-sizing-f1 (lines 972-1000) and the text at 958-970
**Evidence pointer** 04-population-sizing.qmd:958-970, 974-975, 996-999; rendered.md:1112; 06_f2size.R:602-612
**Issue** The text insists that parental alleles lost is not the number of loci lost (962). The table header printed from `f1_sizing()` reads `expected_loci_lost`, yet the column holds alleles lost. For n = 4, 62.5 = 2 x 0.05 x 5000 x 2 x 0.5^4, which I verified. It sits next to `expected_loci_monomorphic`, the actual loci count. A skimming reader sees "loci lost 62.5" beside "loci monomorphic 29.8" and cannot tell which is the number of loci. The first column `p_loss_per_locus` is not explained in the caption.
**Required correction** Rename the displayed columns in the chunk, for example "alleles lost (expected)" and "loci made monomorphic (expected)". Add one clause to the caption defining the per-locus probability.

**Concern ID** 04-X29 (R3-m3)
**Severity** Minor
**Axis** Figures
**Affected element** fig-sizing-multilocus (lines 888-911; fig-sizing-multilocus-1.png)
**Evidence pointer** 04-population-sizing.qmd:903, 907, 909-910
**Issue**
- The legend at "bottomright" sits on top of the k = 8 and k = 10 points and error bars for N above about 330. The "k = 3" legend entry overlaps the k = 8 markers in the rendered image. This hides the region where the chapter's point (the target is not reached) is made.
- The measured curves use type "b", which leaves gaps and renders as dashes like the closed-form curves. The caption's "Dashed: closed form" is therefore ambiguous.
- The k = 3 curve and its closed form coincide above N of about 60.

**Required correction** Move the legend outside the plot or to a free area. Draw measured curves with a solid line (type "o") and the closed form clearly dashed or thinner. State in the caption which colour or marker belongs to which k.

**Concern ID** 04-X30 (R3-m4)
**Severity** Minor
**Axis** Figures
**Affected element** fig-sizing-diversity (435-457) and fig-sizing-ancestry (555-581)
**Evidence pointer** 04-population-sizing.qmd:437, 450, 452-456, 557, 568-580; fig-sizing-diversity-1.png; fig-sizing-ancestry-1.png
**Issue** In fig-sizing-diversity:
- ssd (near black), ssd_attr (grey) and syn1 (dark green) overlap above N of about 100 and cannot be told apart.
- The five measured lines are drawn with gaps like the dashed theory curve.
- The truncated axis starting near 0.74 (disclosed in the caption) makes the bulk gap of about 0.03 to 0.04 look as large as the drift loss at small N.

In fig-sizing-ancestry:
- The red dotted distorter line passes through the "N = 20" legend text.
- The x axis has no cM scale.
- The caption says that at N = 300 the remaining departures "sit at the three distorters". The curve also shows broad elevated shoulders around the distorters, and over much of chromosomes 1 to 2. Naming these as the region dragged along with the distorter (SA5) would make the figure demonstrate the drag it is invoked for.

**Required correction** Use solid lines and distinct line types or markers for the schemes. Add a short note on the scale of the y axis. Move the legend clear of the distorter lines. Name the shoulders as linkage drag in the caption.

**Concern ID** 04-X31 (R3-m5)
**Severity** Minor
**Axis** Notation
**Affected element** Symbols N, n, n_F1, n_rep, n_gam, N_eq, N_s, N_90, N_95; k; H, h_res, h_t; c
**Evidence pointer** 04-population-sizing.qmd:130 (caption notes the k clash), 183, 195-197, 215-221, 713-725, 1067, 1167
**Issue** The same letters are reused across quantities.
- N means F2 plants, number of F4 lines, grid size, equivalent N (N_eq), and status number (N_s, which lies between 1/2 and 1 and is not a count, 1167-1175), plus N_90 and N_95.
- k means P1 transmission in the distorter table and the number of target loci.
- H is observed heterozygosity, while h_res and h_t are different quantities.
- c names a column of coefficients.

Some clashes are noted in captions, but a reader meeting N_s below 1 or c in a table will be misled.
**Required correction** Add a short symbol table at the start. Or rename one of each clashing pair, for example the distorter transmission column to "t" and N_s to "status number S". Remove "N" from quantities that are not plant numbers.

**Concern ID** 04-X32 (R3-m6)
**Severity** Minor
**Axis** Register; readability
**Affected element** Author-process statements in the body text
**Evidence pointer** 04-population-sizing.qmd:631-638, 727-739, 85, 211-212
**Issue** Sentences such as these read as a laboratory notebook.
- "The design is the first one run, and was not changed after its results were seen (one earlier timing run used the same seeds and settings)".
- "Was not derived in full here".
- "UNVERIFIED".
- "One contrast ... was looked at after the grid had been seen".

They are honest, but they obscure for the nonspecialist which statements are results and which are bookkeeping. The statements about pre-specification suit a methods note.
**Required correction** Keep the honesty but relocate process remarks to a short "what was and was not pre-specified" note, so the prose reports findings first.

**Concern ID** 04-X33 (R3-m7)
**Severity** Minor
**Axis** Plain-language explanation of the identity
**Affected element** E[D] = 1 - (1 - H)/N and its justification (lines 201-221)
**Evidence pointer** 04-population-sizing.qmd:201-221; 185-199
**Issue** The identity is the chapter's backbone but its argument is hard to follow. It reads "it was not derived in full here, only by the following argument at p0 = 1/2". A comparison with the doubled-haploid 1/n loss follows, then an equivalence "n_gam = N/(1 - H)" that the text itself says is "not a Wright effective size". Two facts a nonspecialist needs are not stated plainly.
- Each F4 line descends from a different F2 plant, so the N lines are independent draws from the F2.
- Each line still has a fraction H of heterozygous loci, so it is worth slightly less than a fully inbred line. That is the (1 - H) factor.

**Required correction** Add two plain sentences giving that intuition before the algebra. Move the n_gam comparison to a footnote.

**Concern ID** 04-X34 (R3-m8)
**Severity** Minor
**Axis** Take-away of the bridge section
**Affected element** "Where this connects", tbl-sizing-bridge and tbl-sizing-bridge-subsets, N_s callout (lines 1074-1176)
**Evidence pointer** 04-population-sizing.qmd:1123, 1145-1162, 1164-1176; rendered.md:1233-1263
**Issue** For an outside reader the section ends with a tautology ("no selection of lines restores an allele that the panel does not carry"). Its table has a `fixed` column of 0 and a `bound` column of 0.5 in all three panels, so the bound is uninformative here. The interesting observation is buried in prose: the greedy 10-line subset has GD of 0.479 to 0.488, below the whole panel's 0.482 to 0.494 and well above random subsets at 0.451 to 0.454. The N_s callout explains at length a status number confined to [1/2, 1], but its relevance to the sizing decision is not stated.
**Required correction** State the one finding of the section in a sentence: what a 10-line subset of an F4 panel retains compared with random choice and with the whole panel. Shorten the N_s callout to the rule "compare scenarios with D or GD, not N_s".

- **Technical failings that need to be addressed before the case is established** None blocking. The central case (no single optimal N for this simulated cross) is established from the supplied material. R3-M1 to R3-M4 (04-X23 to 04-X26) concern how the case is communicated, what common criterion supports the contrast (R3-M3), and what take-away the reader is given. Soundness is otherwise limited, as the author states, to one distorter configuration and one map.
- **Assessment against Nature-style criteria**
  - Originality: modest and appropriate for a textbook chapter. The contribution is synthesis and a verified simulator (including the deficit analysis of junction counts and the separation of drift from distortion), not a new method.
  - Scientific importance: sizing is a practical question in every line-development programme. The lesson that different objectives need different N is correct and useful, as is the observation that an intercrossing cycle rather than more plants shortens linked blocks. Importance is limited by dependence on one simulated configuration, which the chapter states.
  - Interdisciplinary readership interest: potentially broad (breeding, population genetics, simulation teaching), but at present reachable mainly by a reader of the earlier chapters. See R3-M1 and R3-M2.
  - Technical soundness: the identities and simulator checks I could verify (closed-form N95, F1 expected losses, N90) reproduce, and no error was found. Remaining points are comparability of criteria (R3-M3) and labelling (R3-m2).
  - Readability for nonspecialists: the weakest axis. Order of argument, undefined terms at first use, and dense tables with statistical detail in the body (R3-M2, R3-M4), plus figure legend defects (R3-m3, R3-m4).
- **Recommendation posture** Minor-to-moderate revision of presentation. No change to the simulation or results is needed. The revision should do five things.
  - Add an opening summary with the headline numbers and the breeding rationale for each objective.
  - Define terms before use.
  - Put the results before the simulator verification.
  - Put the saturation contrast on comparable criteria and simplify its two key tables.
  - Fix the figure and column-label defects.

  With those changes the chapter would be accessible and safe for a reader outside the specialty.

---

## Forensic consistency audit (editorial pass, run after the three reports were frozen; not shown to reviewers)

Inputs were the supplied files only (cached `f2_results.csv`, `rendered.md`, `06_f2size.R`). R scripts are in the scratchpad `ch04/audit/`. The consistency sweep of `nature-shared` did not run (file absent).

| Audit ID | Status | Location | Check and result | Reviewer overlap |
|---|---|---|---|---|
| 04-X35 (AUD-01) | confirmed_internal_error (package text against chapter text) | `R/06_f2size.R:19-20` and `:441` against `04-population-sizing.qmd:107-119` and `:878-886` | The package header states "Mean block lengths and allele frequencies are unaffected" by interference and `min_minor_freq` "saturates earlier than diversity retained". The chapter qualifies the first (not measured for the marker-observed count or drag) and shows the grid does not locate the second (bracket 30 to 350). Both contradictions read directly from the files. | R1-m5 (04-X9) |
| 04-X36 (AUD-02) | confirmed_internal_error (naming) | `06_f2size.R:610-615` and `04-population-sizing.qmd:974-999` | `f1_sizing()` returns a column named `expected_loci_lost` that its own documentation says holds parental alleles lost, not loci. The chapter picks it by `grep("lost")` and prints it beside `expected_loci_monomorphic`, while the text (962-970) insists the two are different. Value check: 2 x 0.05 x 5000 x 2 x 0.5^4 = 62.5. | R3-m2 (04-X28) |
| 04-X37 (AUD-03) | confirmed (arithmetic) | `:703-711`, `:784-787`; table row D N90 = 90 | For E[D] = 1 - 0.875/N, N90 is 81.25 with grid ends 10 and 390, 177.3 if the grid starts at 30 and 232.1 at 50 (my own run). The grid value 90 and bracket 70 to 110 are therefore a property of the grid ends plus the hyperbola. A weighted fit of 1 - D on 1/N gives intercept 0.00927 (s.e. 0.00016) and slope 0.8926 (s.e. 0.0196), so the drift-equals-floor size is about 0.875/0.00927 = 94. Not an error of the table, an error of reading it as an intrinsic saturation. | R1-M2, R2-M1, R3-M3 (04-X2, 04-X12, 04-X25), all three independently |
| 04-X38 (AUD-04) | confirmed (arithmetic) | `:1002-1012`, working table F1 row | At n = 10, E(alleles lost) = 0.977 but P(at least one lost) = 0.624; P(at least one locus monomorphic) at n = 9 is 0.605. P(at least one allele lost) is 0.059 at n = 14 and 0.030 at n = 15. The table's "minimum 10" is correct for the stated mean criterion only. | R1-M4 (04-X4) only; R2-M2 and R3-M1 note the F1 row answers a different scenario |
| 04-X39 (AUD-05) | confirmed (arithmetic, direct reading of data) | `:688-697`, `:313-318` | `f2_results.csv` mean D at N = 10, 30, 110, 390 is SSD 0.9028, 0.9614, 0.9820, 0.9886 and Syn2 0.8472, 0.9391, 0.9730, 0.9805. Syn2 is the lowest non-bulk scheme at 20 of 20 sizes. The chapter's drag conclusion never states this cost. | R1-M3, R2-M4 (04-X3, 04-X15) |
| AUD-06 | passed | all reviewer-quoted numbers | Reproduced from the supplied files: gap range 0.00867 to 0.01077 (mean 0.00949); D gain N 110 to 390 = 0.0067 and N 90 to 390 = 0.0072; drift loss 1 - D at N = 30 = 0.0386; weighted slope z printed as "-2"; bulk margin 6.7 to 20.9 s.e. and "14 of 15 steps"; neutral twin gaps 5.3e-4 and 1.2e-4; closed-form N95 185 and 270 (bracket 230 to 290); N_eq = 76.9 at N = 390; implied per-locus P2P2 probability 0.417 against 0.4375 neutral. | none needed |
| AUD-07 | passed (visual check) | `fig-sizing-multilocus-1.png` | The legend overprints the k = 8 and k = 10 points above N of about 330; the measured curves are drawn dashed with `type = "b"`. | R1-m4, R2-m3, R3-m3 (04-X8, 04-X18, 04-X29), all three |
| AUD-08 | passed | freeze integrity | The `book/_freeze/04-population-sizing` hash equals the md5 of the source, so `rendered.md` is the execution of this exact text. | none |
| AUD-09 | provenance_gap (author-declared) | `:84-90`, `:70-90` | The Lee (2002) baseline and the Winkler (2003) formula are declared UNVERIFIED by the author; not assessable here. | R3-m1 (04-X27) |
| AUD-10 | not_assessable | cached grid | `regenerate.R f2size` was not re-run (several minutes), so the grid itself, the one-population multilocus CSV and the seeds were not reproduced; only internal consistency of cached values was checked. The live chunks (replicate recovery, twin, verification) were not re-executed by me; R1 re-ran the simulator with the packet source for the bulk, junction and gap fits. | none |
| AUD-11 | aggregation note, no finding | tbl-sizing-saturation, tbl-sizing-ssd-grid | Replicate counts differ silently between tables (10 to 40 for the grid, 20 for recovery) but each caption states its own count; no precision mismatch beyond the display "-2" for a z of -1.998, and a z-range printed as "-0.2 to 2". Display precision only. | none |

Audit-driven reconciliation. The audit confirms the arithmetic basis of the three-way concern on the saturation criterion and shows the F1 and Syn2 observations are exact readings of the supplied data. It does not change any reviewer severity.

---

## Cross-review synthesis (post-review; not shown to reviewers)

- **Consensus strengths** All three reports credit the live verification of the identities against simulation, the replicate-level (not marker-level) standard errors, the neutral twin that separates distortion from drift, the explicit assumption list SA1 to SA9 and the visible caveats (distorters "plausible, not measured", exploratory contrast labelled, N_eq warning), and the F1 monomorphic-locus formula checked against an enumeration. Numbers the reviewers re-derived reproduce; no reviewer found a numerical error in the quoted values.
- **Consensus blocking concerns** None. No reviewer marked any concern blocking.
- **Other consensus major concerns** (raised independently by at least two reports; severity as in the sources)
  1. The "central result" compares non-commensurable criteria, the grid-relative N90 for D and min(p, 1-p) against the absolute P >= 0.95 for recovery, so the ordering depends on thresholds, grid ends and k. R1-M2 (04-X2), R2-M1 (04-X12), R3-M3 (04-X25); audit 04-X37 confirms by arithmetic. All three ask for a common footing or an explicit statement that N90 is a curve-shape marker; R1 and R2 also point to the analytic a + c/N structure.
  2. The working-numbers table, and the framing "how many plants?", cannot be turned into a decision: the F2 entry is conditional on an undeclared binding objective, trait response and cost are absent, and the F4 and D rows are not sizes. R2-M2 (04-X13), R3-M1 (04-X23), with R3-M4 (04-X26) on the table layout and R1-M4 (04-X4) on the F1 entry.
  3. The recommendation "intercrossing cycle, not field area, against linkage drag" rests on a mean block length that is fixed by the number of meioses, and ignores the diversity cost of the cycle that the chapter's own grid shows. R1-M3 (04-X3), R2-M4 (04-X15); audit 04-X39.
- **Where emphasis differs across reviewers**
  - Bulk scheme. R1 (Major, 04-X1) shows with a control run that with-replacement resampling explains about half the N = 30 deficit, so "built in by the model input" is only partly true; R2 raises the same confound as Minor (04-X16). Both agree on the fix (a beta = 0 arm); the severity differs.
  - Opening, order and definitions. R3 treats these as Major (04-X24); R2 raises the label-dense opening as Minor (04-X22). R1 sees the cross-reference density as a mild nonspecialist cost.
  - Single-configuration recovery number. Only R2 makes 270 and the distorter configuration a Major concern and proposes the amplification law (1 - d)^(-k) with an empirical per-locus q (04-X14); R1 and R3 note the single-configuration limit but not as a concern.
  - F1 threshold. Only R1 (04-X4); audit confirms the 0.62 and 0.059 figures.
  - Distortion-gap estimand. Only R1 (04-X5) proposes 1 - D = a + c/N (a = 0.00927) in place of the linear slope with estimated weights; R3 (04-X25) asks for the gap in plain units (about 0.01 of D against a drift loss of 0.039 at N = 30).
  - Bridge section. All three (R1-m3 / 04-X7, R2-m6 / 04-X21, R3-m8 / 04-X34) find it weakly informative; R1 adds that the "greedy did not exceed the panel" statement is close to guaranteed by the finite-set penalty and that greedy beats random by 3 to 4 s.d.
- **Forensic consistency findings** 04-X35 and 04-X36 (confirmed text and naming contradictions in the package source), 04-X37 to 04-X39 (arithmetic confirmations of reviewer concerns), AUD-09 (author-declared provenance gap), AUD-10 (cached grid not re-run). Reviewer consensus and audit are kept separate; the audit overlaps reviewer concerns but adds none that no reviewer raised, except the explicit numeric confirmations.
- **Minor revision checklist** (deduplicated, original IDs kept)
  - Multilocus figure: move legend, solid measured curves, legend entry for the closed form: 04-X8 (R1-m4), 04-X18 (R2-m3), 04-X29 (R3-m3). Diversity and ancestry figures: distinguish overlapping schemes, move legend off the distorter lines, caption wording on drag: 04-X30 (R3-m4), 04-X8.
  - Rename the `f1_sizing` displayed columns and define `p_loss_per_locus`: 04-X28 (R3-m2); correct the package comments (04-X9, audit 04-X35, 04-X36).
  - Add a pointer (caption note) to the warning on N_eq beside the "N equivalent" column: 04-X20 (R2-m5); add a symbol table or rename clashing symbols (N, N_s, k, H): 04-X31 (R3-m5).
  - Give the two-line derivation of E[D] and the independence condition, and plain-language intuition for the (1 - H) factor: 04-X10 (R1-m6), 04-X33 (R3-m7).
  - Replace the weighted linear slope by the a + c/N fit: 04-X5 (R1-m1). Soften "accounts for 103%" for ssd_attr: 04-X11 (R1-m7). State that the junction deficit scales with spacing and give s.e. for the grid rows: 04-X6 (R1-m2).
  - Interpolate recovery to P = 0.95 or compare on the same grid: 04-X19 (R2-m4). Reword priority wording on the junction recursion: 04-X17 (R2-m2). Trim SA3 to what the model uses: 04-X27 (R3-m1). Relocate pre-specification remarks: 04-X32 (R3-m6).
  - Shorten the bridge section to its one finding and state greedy against random in s.d. units: 04-X7, 04-X21, 04-X34.
- **Broad-interest / significance readout** Potentially interesting rather than demonstrated broadly important, and for editors to judge. The transferable results are the geometric growth of required plants with the number of target loci, the diversity floor that more plants do not remove, and the 0.5 L per intercrossing cycle; each rests on one simulated configuration. Readership is breeders, pre-breeders, population geneticists and simulation teachers; today the text is reachable mainly by a reader of the earlier chapters.
- **Most important issues to resolve before a strong case is established**
  1. Put the saturation contrast on commensurable criteria, or label N90 a curve-shape marker (04-X2, 04-X12, 04-X25, 04-X37).
  2. State, near the top, what each objective is for, the headline numbers with brackets and the single-configuration caveat, a rule for which objective binds, and what to do when none is reachable (04-X13, 04-X23, 04-X26); restate the F1 entry as a probability target (04-X4, 04-X38).
  3. Add the diversity cost of Syn cycles and either restrict the drag sentence to mean block length or measure drag at a target interval (04-X3, 04-X15, 04-X39).
  4. Add a beta = 0 bulk arm and rewrite the attribution (04-X1, 04-X16).
  5. Present the recovery inflation as a function of the per-locus P2P2 probability, or drop 270 from the working table (04-X14).

## Risk / unsupported claims

- **Significance** "The central practical result" (42-45, 699-703) is supported qualitatively but its numeric form (N90 = 90) is an artefact of the grid ends and the 1/N shape (04-X37).
- **Unsupported or overstated** Bulk deficit attributed wholly to selection (04-X1); drag attributed to field area independence on a mean count (04-X15); F1 "minimum" at a 62% chance of loss (04-X38); N = 270 as a general recovery size (04-X14); greedy subset "did not exceed panel GD" as a measured statement (04-X7).
- **Missing controls or comparisons** beta = 0 bulk; sensitivity to distorter strength, number and position; a trait-response objective and cost; a common criterion across objectives.
- **Not assessable here** Literature statements (Lee 2002, Winkler 2003, Sedcole 1977, Darvasi and Soller priority), the cached grid reproduction, readability judged beyond the three reviewers' reading.
- **Partial material** One chapter only; earlier chapters seen only as an "Establishes" record; no consistency-sweep file; reviewers could not write files, so reports were stored from returned text.
