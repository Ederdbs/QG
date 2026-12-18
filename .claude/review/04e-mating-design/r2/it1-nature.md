# 04e mating design, round 2, iteration 1: nature-reviewer (external, advisory)

Advisory input for quant-advice, which upholds or dismisses each ID. Nothing in the book was edited.
All line numbers are `book/04e-mating-design.qmd` unless stated.

## Review setup

- **Input scope** One Quarto chapter, `book/04e-mating-design.qmd` (1653 lines), read in full. `.claude/review/THREAD.md` was used only as the record of what earlier chapters establish.
- **Assessment boundary** A bounded review of a book chapter, not a manuscript. Not assessed: the external `sparsex` study (not in the repository), the bibliography entries, the Typst/HTML rendering, and any chapter other than 04e beyond what THREAD records. The reviewer recomputed some quantities from `book/data/mating_scenarios_summary.csv`, `mating_core_sweep.csv`, `mating_validation.csv` and from `R/16_mating_design.R` (via `pkgload::load_all`); these are marked "reviewer computation".
- **Shared manuscript claim summary** At equal field size, a connected sparse factorial estimates GCA of all candidates better than a tester design (04e:84-87); the analysis (BLUP versus least squares) matters most for the sparsest designs (04e:88-101); genomic kernels did not raise GCA accuracy for crossed lines (04e:102-113). Supporting derivations: the GCA identity (04e:266-308), the rank rule (04e:404-480), the tester closed form (04e:324-402).
- **Visible evidence base** Live base-R code in the chapter (design generators, `fit_gca`, `cross_cost`); the cached external sweep (67 cells per model, 30 replicates, one run); an in-repo core sweep (phenotypic, i.i.d.); validation file (37 checks).
- **Missing materials affecting confidence** The three `nature-shared/` consistency files and the `scripts/` helpers referenced by the installed skill are absent, so the shared consistency sweep and any scripted checks DID NOT RUN. The skill's `references/` files (forensic audit, taxonomy) were not opened in this invocation either; the forensic pass below is a manual arithmetic and provenance check, not the scripted one. The `sparsex` code and raw replicates are not available.
- **Mutual blindness** NOT guaranteed. The three reports below were written in one context by one invocation, with emphasis briefs fixed beforehand (R1 validity of the simulation inference, R2 significance and claim-to-evidence fit, R3 reproducibility and internal consistency). Treat overlap between them as non-independent. No agent was spawned.

## Reviewer 1 (emphasis, validity of the simulation inference)

- **Overall assessment** The chapter is unusually candid about its limits and most of its prose hedges are earned. The weakest point of the central case is the mechanism offered for why circulant layouts win, which my recomputation contradicts, and the equal-plot tester comparison, which embeds a structural factor of two.
- **Who would be interested** Plant breeders planning crossing blocks; quantitative geneticists on design theory (connectivity, BLUP shrinkage); readers of the Optimisation part who need to know what a sparse plan hands them.
- **Major strengths** The rank rule is checked two independent ways (04e:419-442). Exact identity asserted with a printed deviation (04e:305-307). The in-repo reproduction is compared to the cached sweep and the one disagreement is reported rather than hidden (04e:1550-1565). Winner's-curse and unpaired-z caveats are stated.
- **Major Concerns** 04e-X1, 04e-X2, 04e-X3.
- **Minor Comments** 04e-X8, 04e-X10.
- **Technical failings to address before the case is established** 04e-X1, 04e-X2.
- **Assessment against Nature-style criteria** Originality, moderate (the LS versus BLUP contrast on sparse designs and the connectivity framing). Importance, moderate for the field. Technical soundness, adequate for the tester-versus-sparse ordering, not established for the stated mechanism. Readability, good, but dense.
- **Recommendation posture** Revise. The headline ordering survives; the mechanism text and one recommendation do not.

### 04e-X1 (R1-M1, Blocking: No) "Built, not sampled" and the mechanism for the circulant advantage are contradicted by the generator's own connectivity strength

- **Axis** technical soundness
- **Claim pointer** 04e:696-699 ("guarantees one component"), 04e:851-858 ("A sparse factorial should be built, not sampled"; advantage attributed to regularity of degree), 04e:1002-1005 ("partners are each other's partners in long chains, which is what BLUP can exploit"), 04e:1438 and 04e:1463-1464 (check "one component" as the build criterion).
- **Evidence pointer** `R/16_mating_design.R:94-110` (`design_circulant`) and reviewer computation. For n = 200, the offsets chosen are 0, 40, 80, 120, 161 at c = 5 and 0, 20, ..., 160, 181 at c = 10. All but one offset are multiples of 40 (c = 5) or 20 (c = 10), so the graph stays inside residue classes except through the single nudged offset. Algebraic connectivity (second-smallest Laplacian eigenvalue, 400-node bipartite graph, seed 1 for the random draw): circulant 0.0099 at c = 5 and 0.044 at c = 10; random sparse 0.51 and 2.53. The circulant graph is 50 to 60 times worse connected in this sense, while both pass the "one component" test (rank 399 = 399, `df_sca` 601 and 1601). In the cached file circulant is nevertheless ahead at c = 5 and 10 under BLUP (04e:842-849).
- **Concern** The chapter treats connectivity as binary (component count). The rank rule is necessary for estimability, not sufficient for precision, and the in-repo circulant is a chain of near-disconnected classes held together by one offset. This is a checkable, in-repo explanation for the unexplained disagreement of circulant c = 10 under least squares (in-repo 0.615 with se 0.0158, against random c = 10 at se 0.0033 and cached 0.707; `mating_core_sweep.csv` versus `mating_scenarios_summary.csv`). The inflated in-repo se suggests replicate-to-replicate instability. The chapter instead lists external, untestable candidates (04e:1561-1565). It also offers "long chains" as what BLUP exploits, which is the opposite of what a small spectral gap would suggest, and it says the advantage at c = 5 and 10 is not connectivity (04e:854-855) without having measured connectivity beyond component count. It is also unknown whether the cached sweep used this generator.
- **Why it matters** The recommendation "circulant, not random; check rank = n' minus components" (04e:1438, 1463) is the chapter's main design instruction. A reader following it with this generator at c = 5 or 10 gets a layout that passes the stated check and is weakly connected.
- **Resolution test** Report a strength measure (algebraic connectivity or the smallest nonzero eigenvalue of the information matrix) next to `components` in @tbl-mating-connectivity and @tbl-mating-matched-c; rerun the in-repo c = 10 circulant LS cell with offsets chosen to be spread (not multiples of a common divisor) and report whether the in-repo and cached values then agree; revise the mechanism sentences at 04e:855-857 and 1002-1005 accordingly or state that the sweep's generator is unknown.

### 04e-X2 (R1-M2, Blocking: No) The equal-plot comparison of tester against sparse carries a structural factor of two that the headline does not name

- **Axis** technical soundness
- **Claim pointer** 04e:84-87 (Result 1), 04e:743-775, 04e:1239.
- **Evidence pointer** 04e:503-504 (reciprocal tester has k(n_A + n_B) - k^2 crosses, so each line has k crosses and a tester cross informs one candidate), 04e:1393-1394 (the optimiser section admits "about twice the crosses of a sparse plan with the same c"). Cached tester cells (reviewer computation): at 1,000 plots only k = 1, 2 exist (796 crosses at k = 2, 1.26 plots per cross); at 2,000 plots k = 1 fields 1,197 plots; at 3,000 plots the best tester is k = 4 at 1,584 crosses. A sparse cross informs a pool-A and a pool-B line at once.
- **Concern** At equal plots the tester arm is limited to k of at most 4 and to roughly half the effective information per cross by construction. Result 1 is stated "at every budget studied" as a property of the design family. The sweep supports "sparse beats the reciprocal tester at equal plots over this grid". The caption of @tbl-mating-h2h (04e:752) says "best of 4 tester or 8 sparse cells"; at 1,000 plots the file has 2 tester and 6 sparse cells (reviewer computation), so the winner's-curse description is inaccurate for that budget.
- **Why it matters** A reader may read the 0.09 to 0.13 gap as a design-family effect rather than as partly an accounting of crosses per line; the question the breeder faces (equal crosses or equal plots, one-way or reciprocal testers) is not isolated.
- **Resolution test** Add one sentence in Result 1 and in the interpretation of @tbl-mating-h2h stating the tester arm is the reciprocal construction, capped at k = 4, with 2 cells at 1,000 plots; correct the caption counts; optionally compare at equal crosses per line (sparse c against tester k) from the cached file.

### 04e-X3 (R1-M3, Blocking: No) Genomic null result rests on a kernel and marker set that cannot be inspected, yet is listed among the three defended results

- **Axis** technical soundness
- **Claim pointer** 04e:102-113 (Result 3), 04e:1037-1042 ("The kernel the cached sweep used for SCA"), 04e:1167-1170.
- **Evidence pointer** 04e:1032-1034 (the book fits no pool-specific or SCA kernel), 04e:1579-1580 (1,000 markers, "not checkable here"), 04e:1169-1170 (a simplified SCA kernel "may cost a little (not tested separately here)"), 04e:1186-1193.
- **Concern** The chapter states as fact what kernel the external sweep used, while declaring that study unavailable. A null (genomic does not beat phenotypic BLUP when all lines are crossed) is confounded with kernel specification, 1,000 markers, unrelated DH candidates and a single run. The chapter hedges in the body, but Result 3 in the opening is worded as a finding about "genomic kernels".
- **Why it matters** Nulls are most easily produced by under-specified models; the reader cannot separate "genomics adds nothing here" from "this particular implementation adds nothing".
- **Resolution test** Mark 04e:1037 as "the kernel the study describes" (as is done for the estimand at 04e:319-320) and narrow Result 3 to "in this cached run, with the kernels the study describes".

## Reviewer 2 (emphasis, significance and claim-to-evidence fit)

- **Overall assessment** The chapter promises a link to the Optimisation part and to selection response that the evidence does not deliver. The accuracy metric is GCA of lines, not hybrid value, and the response is never measured.
- **Who would be interested** Programme managers; authors of the Optimisation chapters.
- **Major strengths** Clear separation of live, cached-external and cached-in-repo (04e:129-150); explicit decision procedure (04e:1408-1473); open problems framed by the evidence that would close them.
- **Major Concerns** 04e-X4, 04e-X5.
- **Minor Comments** 04e-X6, 04e-X9.
- **Technical failings to address before the case is established** 04e-X4.
- **Assessment against Nature-style criteria** Importance, moderate; the practical decision value is real but the hybrid-level consequence is thin. Readability for nonspecialists, fair; the opening result list (04e:84-113) packs many qualifiers into three bullets.
- **Recommendation posture** Revise; narrow the promise or add the hybrid-level numbers that are already in the cached file.

### 04e-X4 (R2-M1, Blocking: No) The stated link to the Optimisation part measures the wrong accuracy

- **Axis** scientific importance
- **Claim pointer** 04e:70-73 ("what that part receives after a sparse plan is a prediction, and this chapter measures how good it is"), 04e:1605-1617, 04e:173-174 ("the selection response they support").
- **Evidence pointer** 04e:1609-1613 quotes all-lines GCA accuracy (200-line designs) and "T0 about 0.12" from the 50-line CDmean designs. Reviewer computation: the cached file carries `acc_T2` for the phenotypic BLUP rows of the 200-line designs (for example 0.572 at circulant c = 2, 0.716 at circulant c = 10, 2,000 plots) and `acc_T1`, `acc_T0` are NA there. `sm$n_linesA_tested` is 200 for these designs, so the unfielded cells of a sparse plan that crosses every candidate are T2-type hybrids, not T0. No selection response is computed anywhere in the chapter (the optimiser at 04e:1337-1340 scores response with a closed-form `i rho sigma_g`, not a simulation).
- **Concern** The Optimisation part ranks hybrids. What it receives is hybrid-value accuracy for unfielded cells, which for a connected all-lines plan is T2-level (GCA sum, SCA unknown). The chapter reports GCA accuracy of lines and a T0 figure taken from a different design family (genomic, 50 lines). The sentence at 04e:72-73 therefore overstates what is measured, and the "about 0.12" quoted as part of "the accuracies measured here" applies to untested-line hybrids, which a sparse all-lines plan does not produce.
- **Why it matters** The pointer is what the Optimisation part's reader is told to carry forward; a wrong operating accuracy propagates.
- **Resolution test** Either report the BLUP `acc_T2` for the 200-line designs alongside GCA accuracy at 04e:1609-1613 and drop the T0 figure from that sentence, or soften 04e:72-73 and 04e:173-174 to say GCA accuracy of lines is measured and hybrid-level and response consequences are not.

### 04e-X5 (R2-M2, Blocking: No) The tension with published T2 minus T0 gaps compares unlike training sets

- **Axis** technical soundness
- **Claim pointer** 04e:1186-1193, 04e:1242 ("a gap several times the published one").
- **Evidence pointer** Reviewer computation from the GBLUP rows at 2,000 plots, designs with at most 100 lines per pool: T2 0.70 to 0.81, T0 0.10 to 0.15, gap 0.57 to 0.70 (published: 0.14 and 0.12 at 04e:1048-1050). The simulated training sets contain 50 or 100 tested lines per pool (04e:1128-1129), 250 to 1,000 crosses, and 1,000 markers (04e:1579). The published figures are at 300 training hybrids (04e:1048) from material with family structure (04e:1055-1060).
- **Concern** The chapter offers one candidate explanation (unrelated DH candidates, 04e:1187-1193) and labels it untested. A second candidate lies in the chapter's own table: with 50 or 100 training lines per pool, T0 prediction has very few lines to learn from, and T0 about 0.1 is close to no skill. The table row labels the result "Tension", which implies an anomaly relative to the literature; the evidence is as consistent with "50 lines is too few to train a line-level model".
- **Why it matters** "Tension" invites the reader to believe simulated founders are unrealistic, when design size may explain it.
- **Resolution test** Add the training-line count as a second untested candidate at 04e:1187-1193 and in 04e:1242, or relabel the verdict "not comparable".

## Reviewer 3 (emphasis, reproducibility and internal consistency)

- **Overall assessment** Internally consistent and carefully caveated; the printed numbers I recomputed match the data. Remaining issues are provenance and a few statements that read as general where they are parameter-specific.
- **Who would be interested** Editors and maintainers of the book; readers who will try to reproduce.
- **Major strengths** Table captions state units and estimators; asserted `stopifnot` guards tie prose to data (04e:17-21, 04e:628-629, 04e:947, 04e:1121, 04e:1359-1368).
- **Major Concerns** None at blocking level. (No grounded concern of Major severity beyond X1 to X5, which the other lenses raise.)
- **Minor Comments** 04e-X6, 04e-X7, 04e-X8, 04e-X9, 04e-X10.
- **Technical failings to address before the case is established** None additional.
- **Assessment against Nature-style criteria** Reproducibility: partly (live parts, yes; headline sweep, no, declared at 04e:129-150).
- **Recommendation posture** Minor revision.

## Minor Comments (IDs shared across reviewers)

### 04e-X6 (R3-m1; R2) Result 3 and a sentence at 04e:1020-1021 state the conclusion before the evidence
- **Affected element** 04e:1020-1021 ("not in improving estimates for lines that are already there"), 04e:1179-1180.
- **Evidence pointer** 04e:1177-1180 states the genomic gain claim is "a description of these two cells, not a generalisation".
- **Issue** The section opener asserts as a general principle what the section itself says is not generalisable.
- **Required correction** Mark the opener as the chapter's reading, or tie it to the one run.

### 04e-X7 (R3-m2) Unverified T0/T1/T2 figures still printed without a flag
- **Affected element** 04e:1048-1050, reused at 04e:1186 and 04e:1242.
- **Evidence pointer** THREAD.md:810 (08b-M32): the 0.91 / 0.85 / 0.77 for @technow2014 are not verified beyond the abstract; the owed action is "verify or soften in 04e". A grep for "not verified" in 04e finds flags at 04e:225, 336, 507, 1014 only, none at 04e:1048.
- **Issue** The numbers feed the "tension" row and the "gap several times" statement.
- **Required correction** Verify against the paper, or add the "not checked beyond the abstract" qualifier as elsewhere in the chapter.

### 04e-X8 (R1-m1; R3) "Equal gain per doubling" is a coincidence of these parameters
- **Affected element** 04e:571-575.
- **Evidence pointer** Reviewer computation with the chapter's formula and the V2 components: accuracy 0.380 (k = 1), 0.502 (k = 2), 0.635 (k = 4), 0.758 (k = 8); gain 0.122 for 1 to 2 and 0.123 for 4 to 8. In the error-dominated limit accuracy scales as the square root of k, so the gain per doubling would grow with k; in the saturated limit it would shrink.
- **Issue** Presented as a result, it reads as a structural property. It holds because these parameters sit at a crossover.
- **Required correction** Say "at these variance components" and drop or qualify "equal gains per doubling".

### 04e-X9 (R2-m1) Frontier table adds little evidence beyond the cost model
- **Affected element** 04e:1349-1399, @fig-mating-gain-cost and @fig-mating-frontier.
- **Evidence pointer** 04e:1359 asserts tester and sparse response are identical for matched settings, and 04e:1395-1399 concedes "no tester is optimal" is conditional on the cost model and formula.
- **Issue** The optimiser cannot discriminate accuracy between families by construction; the table's findings (c = 3, plots per cross, field cap) follow from the placeholder costs and the optimistic formula the chapter itself discredits at 04e:1398-1399.
- **Required correction** Shorten, or label the section's result as arithmetic of the cost model.

### 04e-X10 (R1-m2; R3) Cell counts and caption wording
- **Affected element** 04e:138 ("24 designs x 3 plot budgets x 30 replicates x 3 models"), 04e:752.
- **Evidence pointer** Reviewer computation: 67 rows per model (19 at 1,000 plots, 24 at each of the others), not 72; tester has 2 cells at 1,000 plots, sparse 6.
- **Issue** Missing cells are structural (infeasible at one plot per cross) but the text implies a full grid; the caption counts in @tbl-mating-h2h are wrong at 1,000 plots.
- **Required correction** State "up to 72 cells, 67 present" and fix the caption.

## Cross-review synthesis (post-review, not shown to reviewers; reviewers were NOT blind)

- **Consensus strengths** Candid provenance labelling; asserted identities; reported in-repo versus cached disagreement.
- **Consensus blocking concerns** None. No concern prevents the chapter from establishing its central ordering (sparse ahead of tester at equal plots, BLUP rescues sparse designs), which survives my checks.
- **Other major concerns** 04e-X1 (connectivity strength and mechanism), 04e-X2 (tester arm construction), 04e-X3 (genomic null provenance), 04e-X4 (wrong accuracy for the Optimisation link), 04e-X5 (non-comparable T0 gap). No two reports independently raised the same concern, so none is labelled consensus; overlap is not independent evidence given the shared context.
- **Where emphasis differs** R1 targets mechanism and validity, R2 the link to the rest of the book, R3 provenance.
- **Forensic consistency findings** Confirmed by recomputation: tester crosses 1,584 at k = 4; sampling fractions 2.5 to 7.5 %; rank 380 for NC II; accuracy gains 0.122 and 0.123; the chapter's `stopifnot` guards match the data. Provenance gap: the generator, kernel and marker count of the external sweep are not recoverable. Aggregation ambiguity: "24 designs x 3 budgets" versus 67 cells (04e-X10). Unresolved author input: whether the cached circulant used the same offset construction as `design_circulant` (04e-X1). Scripted audit did not run (skill support files absent).
- **Minor revision checklist** 04e-X6 to X10.
- **Broad-interest readout** Useful to breeders for the LS versus BLUP warning and the "connected" check, once X1 is corrected so that the check is not read as sufficient.
- **Most important issues to resolve** 04e-X1, 04e-X4, 04e-X2, 04e-X3, 04e-X5, in that order.

## Risk and unsupported or not-assessable items

- Not assessable: everything inside the external `sparsex` run (founder generation, REML, kernels, replicate unit); whether the cached circulant generator equals the in-repo one.
- My own computations (algebraic connectivity, cell counts, tester cell availability, T2 and T0 gaps) are from the tracked CSVs and the in-repo generator at seed 1; quant-advice should re-run them before acting. They use no data outside the repository.
- Citation content (technow2014, gonzalezdieguez2021, melchinger2023 and others) was not checked against sources in this review.
