# 08b-genomic-prediction, round 2, iteration 1: nature-reviewer (advisory)

Advisory only. quant-advice rules on each ID. The book was not edited.

## Review setup

- **Input scope** One chapter of a book, `book/08b-genomic-prediction.qmd` (1286 lines), read in full. The cached sweep CSVs, `book/scripts/regenerate.R` (genpred block, lines 135-212) and the rendered `docs/08b-genomic-prediction.html` were consulted for provenance and rendered values.
- **Assessment boundary** This is a bounded review of one chapter, not of a manuscript. There is no abstract, no Nature-style summary paragraph, no separate Methods and no data-availability section, and the chapter leans on earlier chapters (01, 02, 03, 05, 05b, 07, 08) for definitions. Those chapters were judged only through `THREAD.md` (lines 785-797 and the cross-chapter entries), which was used as a record of what earlier chapters establish and not as evidence against this chapter. The Nature-style axes are applied as "would this chapter hold its case for a quantitative-genetics reader outside the specialty", not as a fit-to-journal judgement.
- **Shared manuscript claim summary** On a simulated 25 x 25 factorial of F1 hybrids (N = 625, L = 50, m = 2000, purely additive trait generated from the genotyped markers), GBLUP, BayesA and BayesB are fitted to a training set with noise. The chapter claims: (a) the generative model is GBLUP's own, so every accuracy is a best case; (b) rank(G) <= L - 2 and the ridge blend is unavoidable; (c) a random 60% split answers only the easy question, accuracy falls from 0.905 (CV2) to 0.665 (CV1) to 0.144 (CV0), and the model's own reliability tracks the fall; (d) BayesB beats GBLUP only on an effectively monogenic architecture at h2 = 0.5; (e) BayesC-pi's estimated pi is uninformative here; (f) the predictions can be handed to `stage1_build()`; (g) prediction errors are correlated with relatedness.
- **Visible evidence base** In-chunk assertions (`stopifnot`) with stated tolerances, a slow kernel-form oracle for `gblup()`, the exact GBLUP-ridge identity, 40-draw and 20-replicate tables, a 15-split paired sweep with Bonferroni accounting, an 8-chain Gibbs check, and a permutation reference for the error statistic. Rendered values were read from `docs/` and may be older than the working-tree `.qmd` (git status shows the chapter and its freeze modified).
- **Missing materials affecting confidence** Chapters 01, 05 and 07 were not re-read. `R/00_data.R` and `vanraden_G()` were not read, so the claim that `ctx$G` carries the stated divisor rests on the chapter's own assertion. No re-execution was run. The cited papers (Henderson 1975, Daetwyler 2008, Technow 2014, Habier 2007, Gianola 2009, Xavier 2019) were not opened, and the chapter itself says two attributions were not verified.
- **Checks that did not run** The installed copy of nature-reviewer lacks its `nature-shared/` files. `../nature-shared/core/consistency-sweep.md` and any other `nature-shared` check did not run. The forensic audit reference was not loaded. The internal consistency checks below were done by hand and are partial.
- **Reviewer isolation** I could not guarantee mutual blindness. The three reviewers were run as three passes inside one context, in one invocation, by one model. The reports below are therefore three lenses, not independent reviews. Overlap between them is not evidence of independent agreement, and no consensus label in the synthesis should be read as one.

## Reviewer 1 (emphasis: technical soundness and statistics)

- **Overall assessment** The algebra and the code are unusually well checked for a book chapter. The weak points are in what the replicate statistics license and in two places where a number from one training set is used for another.
- **Who would be interested, and why** Breeding programme leads and quantitative geneticists who use GBLUP on hybrid factorials and want to know why random-split accuracy overstates what a new-parent cross will deliver.
- **Major strengths** Exact-identity assertions with stated tolerances (lines 142, 172-175, 371, 916); an independent kernel-form oracle for `gblup()` (362-373); the rank bound proved and then measured at three scales (305-324); honest labelling of the one pre-motivated contrast and of the exploratory ones (1034-1045); effective replication stated as splits and noise, not architectures (963-964, 1254-1259).
- **Major Concerns** 08b-X1 (blocking No), 08b-X2 (blocking No), 08b-X3 (blocking No).
- **Minor Comments** 08b-X5, 08b-X7.
- **Technical failings to address before the case is established** None blocks the central case. X1 is a wrong number in a sentence; X2 and X3 are overstatement of what the replicates show.
- **Assessment against Nature-style criteria** Technical soundness is high where the chapter proves or asserts, and lower where it infers from 20 or 15 replicates of one population. Originality is modest by design (the chapter is a teaching and consistency chapter). Readability for non-specialists is helped by the declared assumptions (55-64) and hurt by the amount of inline hedging.
- **Recommendation posture** Minor revision. Fix X1, soften X2, qualify X3.

## Reviewer 2 (emphasis: significance, scope of claims, generalisation)

- **Overall assessment** The chapter is candid that every accuracy is a best case. The risk is that three headline messages travel further than one simulated population, one trait draw and one oligogenic draw can carry.
- **Who would be interested, and why** Readers of the later chapters (11b, 12) who consume the handed-over predictions, and methods people deciding whether to report CV scheme and reliability alongside an accuracy.
- **Major strengths** The CV2/CV1/CV0 reframing is the useful result and is correctly attributed to Technow et al. (477-480). The refusal to treat the simulated CV0 as a forecast, with the published 0.77 contrast (1197-1201), is the right calibration.
- **Major Concerns** 08b-X2, 08b-X3.
- **Minor Comments** 08b-X4, 08b-X6, 08b-X9.
- **Technical failings to address** None blocking.
- **Assessment against Nature-style criteria** Importance is real but bounded to the additive, no-LD, complete-factorial case. The chapter says so (1242-1253). The section title "Which model wins, and when" (943) promises more than one cell of one architecture delivers.
- **Recommendation posture** Minor revision.

## Reviewer 3 (emphasis: internal consistency, provenance, readability)

- **Overall assessment** Most numbers are computed inline, which is good. A few are typed into prose or carried across contexts where they no longer apply, and two verification confessions sit in reader-facing text.
- **Who would be interested, and why** The author and the later-chapter reviewers who need the thread to stay true.
- **Major strengths** Inline `r` expressions for nearly every rendered figure; the genpred sweep is reproducible in this repository (`regenerate.R:142-212`, seeds 1000 + i and 2000 + rep, matching the prose at 955-957); `fmt_sci` exists (`_common.R:48`).
- **Major Concerns** 08b-X1.
- **Minor Comments** 08b-X4, 08b-X6, 08b-X7, 08b-X8.
- **Technical failings to address** X1.
- **Assessment against Nature-style criteria** Readability for non-specialists is the weakest axis, mainly through narrated provenance and long hedged sentences.
- **Recommendation posture** Minor revision.

## Findings (full records)

### Major Concerns

**08b-X1** (Reviewers 1 and 3; Major; Blocking No; Axis technical soundness)
- **Claim pointer** 08b:1130-1133, "With 375 records and 2000 markers little in the data seems to speak to pi specifically -- the training rows have only `r rank_train` independent dimensions (@eq-genpred-rank)".
- **Evidence pointer** `rank_train` is computed at 08b:571-575 from `tr_cv`, the 289-hybrid training set of the line-held-out scheme (17 lines per pool, bound 2 x 17 - 1 = 33). The BayesCpi chunk (1110-1121) trains on `train`, the 375-hybrid random split of 08b:106. The rendered sentence in `docs/08b-genomic-prediction.html` reads "375 records ... only 33 independent dimensions". For the random 60% split every line is present, and the chapter's own rank table (326-331) gives 48 for L = 50.
- **Concern** The number 33 belongs to a different training set from the one the sentence is about. The sentence pairs 375 records with 33 dimensions, which overstates the deficiency by about a third. The inference "little in the data speaks to pi" may still hold, but the support quoted for it is the wrong quantity. The chapter has not computed the rank of `G[train, train]` for the 375-record set.
- **Why it matters** It is a cross-context number in a sentence that carries the explanation for the BayesC-pi result, and a reader will check 375 against 33.
- **Resolution test** Compute `rank(G[train, train])` in that chunk (expect up to 48) and print it, or cite `rk` for L = 50, and state which training set the number belongs to.

**08b-X2** (Reviewers 1 and 2; Major; Blocking No; Axis technical soundness)
- **Claim pointer** 08b:1244-1246, "the finite accuracy here comes from training size, noise and the rank bound of @eq-genpred-rank, not from a marker-QTL gap" (limitations callout).
- **Evidence pointer** Against 08b:562-566 ("The explanation proposed here is the rank bound ... tested only weakly below ... that is a statement about the training matrix, not yet about the collapse of accuracy") and 08b:616-623 ("consistent with the lines unit; it does not confirm the formula ... three values of k on one simulated population is the whole test"). Rendered CV0 mean 0.144 with s.e. 0.035.
- **Concern** The body presents the rank bound as a proposed explanation tested weakly. The closing callout restates it as the established source of the finite accuracy. The Daetwyler comparison supports that reading less than it looks. With n = lines the formula uses n h2 where h2 = 0.5 is the per-record heritability of a hybrid phenotype, while the unit is a line. A line's GCA is averaged over many hybrids, so its effective heritability differs from 0.5. The unit was picked after the collapse was observed (the chapter says this at 621-622). Under those conditions the match at three k values with s.e. of the size of the between-k differences cannot separate "lines are the unit" from other forms.
- **Why it matters** A limitations list is where a reader takes the chapter's settled beliefs from. Here it hardens a hypothesis.
- **Resolution test** Either rephrase the callout to "is attributed here to" with the same hedge as 562-566, or add a test that discriminates, for example refitting CV0 at L = 20, 30, 50 with m fixed and checking the predicted ordering and size of the change, or an h2 sweep at fixed L, which the line-unit formula says moves accuracy through n h2 only.

**08b-X3** (Reviewers 1 and 2; Major; Blocking No; Axis technical soundness)
- **Claim pointer** 08b:545-550, "the mean is 4.2 standard errors from zero over these 20 replicates ... The mean is distinguishable from nothing", and the table at 526-537.
- **Evidence pointer** `cv_split` (497-515): CV0 candidates are `!seen_a & !seen_b`, an 8 x 8 block (n0 = 64, asserted at 521), so the 64 candidates carry 16 distinct line values; all 20 replicates reuse one `g` and one population, with held-out lines sampled from the same 25 per pool; CV2 candidates are `setdiff(1:N, rnd)`, 336 hybrids (not reported), against 272 and 64 for the other rows.
- **Concern** (i) The correlation over 64 hybrids is a correlation over 16 line-level values with repeated rows, so its sampling variance is that of n = 16, not 64; the chapter says "64 candidates" without this. (ii) The s.e. of the mean treats 20 replicates as independent draws, but they share the genetic values, the markers and overlapping held-out lines, so the 4.2 is a descriptive ratio for this population, not an inferential one. (iii) The three rows compare correlations over candidate sets of different size and composition (336, 272, 64 hybrids), and a correlation depends on the spread of true values within the set. The chapter makes this point itself for reliability (462-464) but not for the rows of the table.
- **Why it matters** The CV2 > CV1 > CV0 ordering is the chapter's main message and probably survives. The quantitative drops (26%, and a collapse to 0.144) and the "distinguishable from nothing" statement are what a reader will quote.
- **Resolution test** State n1 = 272 and the CV2 count in the caption; say that CV0 has 16 distinct lines; replace "distinguishable from nothing" with a statement that the 20 replicates are one population and one `g`, or add replication over `ctx` draws for the three rows.

### Minor Comments

**08b-X4** (Reviewers 2 and 3; Minor; Axis technical soundness / consistency)
- **Affected element** 08b:1154 and 1177-1180.
- **Evidence pointer** `traits_B <- data.frame(trait1 = as.numeric(scale(predB)))` against "storing `fit$rel` next to every predicted value".
- **Issue** The hand-off uses the BayesB predictions of the polygenic `y`. Reliabilities in this chapter exist only for `gblup()`, so the advice to carry `fit$rel` cannot be followed for the vector actually handed over. On the polygenic arm BayesB is no better than GBLUP (the chapter's own result at 1047-1056), so the choice of predictor is unmotivated.
- **Required correction** Hand over `u_hat` (GBLUP) with `fit$rel`, or say that BayesB gives no per-candidate reliability and that the two are not interchangeable.

**08b-X5** (Reviewer 1; Minor; Axis technical soundness)
- **Affected element** 08b:1030-1045, tbl-genpred-paired-values.
- **Evidence pointer** The 15 splits of a cell are random 60/40 divisions of the same 625 hybrids with one `g` (caption at 963-964). `regenerate.R:165-172` draws them with one seed per row.
- **Issue** Paired t and Bonferroni treat the 15 splits as independent draws. Training and candidate sets overlap heavily across splits, so the s.e. of a mean difference is too small for any statement about the population of hybrids, in addition to the architecture caveat already given. The chapter calls the non-pre-motivated contrasts exploratory, which is right, but the p-values are given to four decimals and compared with a Bonferroni threshold as if they were inferential.
- **Required correction** Say in the caption that the p-values are descriptive over splits of one population, or drop the threshold comparison and keep the signs and s.e.

**08b-X6** (Reviewers 2 and 3; Minor; Axis readability / consistency)
- **Affected element** Hard-coded numbers in prose at 08b:1193-1194 ("CV2 falls between 0.9 and 1 ... CV1 between 0.5 and 0.7"), 08b:1261-1262 ("about 1.11"), and the untested counts 375 and 250 (802, 1130, 1146-1147).
- **Evidence pointer** Rendered CV2 is 0.905, 0.005 above the edge of the grid cell the sentence assigns it to; the rendered sigma-u^2 is 1.114 (so 1.11 is right today). 289, 272 and 64 are asserted at 521; 375 and 250 are not.
- **Issue** Statements that depend on rendered values are typed, and the CV2 one would flip with a small change in the seed or a re-fit. The chapter elsewhere computes such statements inline (1042-1043 uses `if`).
- **Required correction** Compute the grid position of each accuracy inline, or add `stopifnot` guards; replace "about 1.11" with `r f3(1 / mean(diag(G)))`; assert `length(train) == 375` and `length(cand) == 250`.

**08b-X7** (Reviewers 1 and 3; Minor; Axis technical soundness)
- **Affected element** 08b:669-670 and 08b:844-851.
- **Evidence pointer** "Both reduce to GBLUP's ridge-regression solution as a special case"; "each sigma^2_k stays near the chi^-2(nu, S) it started from however many individuals are phenotyped".
- **Issue** With nu = 5 and the arguments used at 729-731, BayesA does not reduce to ridge; it does so in a limit (nu large with matched scale), and BayesB only with pi = 0 on top of that. The second sentence is stronger than the argument behind it: the conditional posterior of sigma^2_k has nu + 1 degrees of freedom and a scale that includes beta_k^2, so it stays prior-dominated, not "near the prior it started from". The chapter's own figure and 8-chain table show the variance at the large-effect marker rising above the median in every chain (836-842), which is consistent with the first reading and sits uneasily with the second.
- **Required correction** State the limit for the special case. Say "prior-dominated" and give the degrees of freedom, or point to Gianola et al. for the statement without paraphrasing it more strongly.

**08b-X8** (Reviewer 3; Minor; Axis readability for non-specialists)
- **Affected element** 08b:219-220 and 08b:585-589.
- **Evidence pointer** "that the joint-density derivation is in that paper was not verified"; "That it is the paper's Eq. 1 ... were not seen in the printed equation".
- **Issue** These are the author's verification-status notes written into reader-facing text. They are honest, but they sit mid-argument, interrupt the derivation and Daetwyler's formula, and tell the reader to distrust a citation the chapter relies on. A reader cannot act on them.
- **Required correction** Resolve them (open the sources) and cite the pages, or move the status to the review record and keep a plain hedge ("a standard derivation") in the text.

**08b-X9** (Reviewer 2; Minor; Axis scope of claims)
- **Affected element** Section heading 08b:943 and the paragraph at 944-960.
- **Evidence pointer** The oligogenic arm is one draw of three effects with one marker carrying `r round(100 * max(share))`% of the variance (780-786); two heritabilities; one polygenic `g`.
- **Issue** "Which model wins, and when" reads as a map over architecture and heritability. The chapter states the limits (1054-1056, 1254-1259) but the heading and the first paragraph do not. The only positive result for BayesB is one cell.
- **Required correction** Retitle or add one sentence at the top of the section saying the comparison is two architectures at two heritabilities, one effect draw each.

## Cross-review synthesis (post-review; not shown to reviewers)

Because the three passes shared a context, nothing below is independent consensus. Where two lenses raised the same item it is noted only as overlap.

- **Consensus strengths** (overlap, not independent) Exact identities asserted with tolerances; an independent oracle for the hand-written GBLUP; the rank bound proved and then measured; the CV2/CV1/CV0 reframing; clear marking of exploratory contrasts; the sweep reproducible from this repository (`regenerate.R:142-212`; seeds in the prose match the script).
- **Consensus blocking concerns** None. No concern prevents the chapter from establishing its central case.
- **Other major concerns** 08b-X1 (wrong-context rank), 08b-X2 (rank-bound explanation hardened in the limitations callout, Daetwyler unit ad hoc), 08b-X3 (CV0 inference from 64 hybrids that carry 16 line values, replicates not independent, candidate sets differ across rows).
- **Where emphasis differs across reviewers** Reviewer 1 weights X1 to X3 and X5 as statistics. Reviewer 2 weights X9 and X2 as scope. Reviewer 3 weights X6 and X8 as maintenance and readability. These differences are lenses chosen in advance, not found disagreement.
- **Forensic consistency findings** (partial; the shared forensic reference did not run)
  - Confirmed internal error: X1 (33 attached to 375 records; both numbers are in the rendered text).
  - Aggregation ambiguity: X3 (the "64 candidates" are an 8 x 8 block of 16 lines; the CV2 candidate count of 336 is never printed).
  - Provenance gap: X8 (two sources not checked by the chapter's own statement). The sweep CSVs are reproducible from the repository, so there is no gap there.
  - Passed by hand: the rank bound of 48 for L = 50 and the 33 for the 17 + 17 training lines are consistent with the rank argument at 286-298 (column space of the training block stays inside that of the incidence matrix, because the constant vector is in its span); rendered sigma-u^2 = 1.114 and mean diag(G) = 0.898 are mutually consistent (1 / 0.898); the genpred seeds in the prose (955-957) match `regenerate.R:165-172` and `:196`.
  - Not assessable here: whether `vanraden_G()` and `ctx$G` carry the stated divisor (needs `R/00_data.R`); whether the cited papers say what is attributed.
  - Suspected duplication: none found.
- **Minor revision checklist** X4, X5, X6, X7, X8, X9.
- **Broad-interest / significance readout** A hybrid programme reader gets one transferable message, which is to ask which parents the training set had seen and to read the model's own reliability. The chapter delivers it with appropriate caution. The model comparison is narrow and is correctly presented as such in the body, less so in the heading.
- **Most important issues to resolve before a strong case is established** X1 first (a wrong number), then X2 (make the callout match the body, or test the rank explanation), then X3 (state what the CV0 row can and cannot support).

## Risk / unsupported claims

- 08b:1130-1133, the 33 independent dimensions for a 375-record set, is unsupported as written (X1).
- 08b:1244-1246, the rank bound as a source of the finite accuracy, is stronger than the evidence in 562-566 and 616-623 (X2).
- 08b:548, "distinguishable from nothing", is an inference from replicates that share one `g` (X3).
- Not assessable from this material, the unseen citation content behind 219-220 and 585-589 and the divisor claim for `ctx$G` (line 131-143 asserts it in code; the source function was not read).
