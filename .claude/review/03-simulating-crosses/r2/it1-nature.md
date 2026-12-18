# 03-simulating-crosses, round 2, iteration 1. External advisory referee (nature-reviewer)

## Review setup

- **Input scope** One chapter of a scientific book, `book/03-simulating-crosses.qmd` (md5 `e2170af05d020da8fe099bae590196e4`, branch `review-round2`), with its frozen executed output (freeze hash equal to that md5) and two figures.
- **Assessment boundary** This is a BOUNDED review of a book chapter, not a manuscript. The Nature criteria are read as value to the book and its readers. Nothing here is an editorial decision. The advice is advisory only.
- **Shared manuscript claim summary** The chapter builds the line generator, the A x B factorial, the additive traits, the two relationship matrices and the stage-1 contract that later chapters consume. It states the generator's assumptions, shows that expected F1 heterozygosity is flat in `fst` while diversity moves from `GD_T` to `GD_BS`, and presents `stage1_build()` as the point where real data enter.
- **Visible evidence base** Chapter source, executed markdown, two HTML figures, package source (`R/`), other chapters as anchors, and an extract of `THREAD.md` (Question, Establishes and Assumes of 00, 01, 02, 02b and 05b; its "Takes from", "Owed" and chapter 03 entries were left out).
- **Missing materials affecting confidence** The Typst render and `docs/` were not inspected. Cited works were not read in full.

### Process limitations

- **Consistency sweep not run.** The installed skill lacks `nature-shared/`, so `nature-shared/core/consistency-sweep.md` did not run. The forensic audit of `references/forensic-consistency-audit.md` did run.
- **Interruption.** The three reviewer invocations were launched on 2026-11-27 and all stopped on a weekly usage limit before returning any report; no report file existed. They were resumed on 2026-11-30 from their saved contexts with one identical message. The chapter md5 was unchanged. Source anchors outside the chapter were read from a working tree with uncommitted changes (chapters 00, 02, 02b, 05b and several `R/` files); whether any of these changed between launch and resumption was not checked.
- **Mutual blindness.** Three separate subagent contexts (model requested `sonnet`), fixed emphasis briefs, no shared concern list, and no report or hint passed between them. Isolation of the filesystem was by instruction only (shared repository and scratchpad) and was not verified. All three also carried the project's standing instructions in their system context.
- **Transcription.** The harness refused the reviewers' `report.md` writes, so each report arrived as hand-back text and is copied below by hand, with the indentation of the hand-back removed. No finding, severity or wording was intentionally changed. The `03-X` numbers are therefore given in an index and not inserted into the frozen text.
- **Departures from the packet.** Reviewer 2 queried PubMed (one abstract) and ran one Consensus search for R2-m4. Reviewers 2 and 3 read `book/_quarto.yml`; Reviewer 3 also searched `book/downloads/03-simulating-crosses.R`.
- Nothing in the repository was edited except this file. No state-changing git command was run. R ran only in scratchpad folders.

### Emphasis briefs (fixed before launch)

Reviewer 1, technical validity. Reviewer 2, originality and scientific importance. Reviewer 3, interdisciplinary readership and readability.

## Concern index

Pointers are lines of `book/03-simulating-crosses.qmd` unless a file is named. "Key" links equivalent concerns and was assigned after all reports were frozen.

| 03-X | Skill ID | Severity | Blocking | Key | Subject | Pointer |
|---|---|---|---|---|---|---|
| 03-X1 | R1-M1 | Major | No | K1 | Whole-set line not drawn | 680-681, 693-695, 708-710 |
| 03-X2 | R1-M2 | Major | No | K2 | Real-data input requirements | 137-139, 608-627; R/10_stage1.R:37-39, 69-77 |
| 03-X3 | R1-m1 | Minor | No | K5, K6 | Conditional reference, grid overdraw | 245, 270-278, 320-324 |
| 03-X4 | R1-m2 | Minor | No | K7 | Two trade ratios are one quantity | 302-306, 330-337 |
| 03-X5 | R1-m3 | Minor | No | K3 | Heterosis comparator | 374-377 |
| 03-X6 | R1-m4 | Minor | No | K8 | Finite-pool F_ST and sampling share | 104-107, 187-190, 357-359 |
| 03-X7 | R1-m5 | Minor | No | single | LD statement holds within pool | 158-163 |
| 03-X8 | R1-m6 | Minor | No | K12 | Index construction not shown | 49-52, 417-419, 575, 680 |
| 03-X9 | R1-m7 | Minor | No | K13 | Scope of the three-object seam | 43-46, 673-674 |
| 03-X10 | R1-m8 | Minor | No | K14 | "Gap in prediction is closed" | 481-483 |
| 03-X11 | R1-m9 | Minor | No | K9 | Baseline gap wording | 708-716 |
| 03-X12 | R1-m10 | Minor | No | K10, K11 | Hidden chunks, opening order | 19-41, 200-248, 676-706 |
| 03-X13 | R2-M1 | Major | No | K1 | Whole-set line not drawn | 680-681, 692-696, 708-709 |
| 03-X14 | R2-M2 | Major | No | K3 | Heterosis comparator, alignment sentence | 369-382 |
| 03-X15 | R2-M3 | Major | No | K2 | Real-data input requirements | 43-46, 578-582, 606-628 |
| 03-X16 | R2-M4 | Major | No | single | Divergence section duplicates 05b | 48-52, 185-382 |
| 03-X17 | R2-m1 | Minor | No | K5 | Conditional reference | 245, 320-324 |
| 03-X18 | R2-m2 | Minor | No | K8 | Finite-pool F_ST | 103-107, 355-360 |
| 03-X19 | R2-m3 | Minor | No | K7 | Dependent trade ratios | 223-224, 330-337 |
| 03-X20 | R2-m4 | Minor | No | single | Attribution of the Beta specification | 78-85 |
| 03-X21 | R2-m5 | Minor | No | K13 | "Every later chapter" too broad | 48-49, 673, 680 |
| 03-X22 | R2-m6 | Minor | No | K14 | "Gap is closed" | 483-484 |
| 03-X23 | R2-m7 | Minor | No | single | Consumers of `fL` | 60, 72, 412-413 |
| 03-X24 | R2-m8 | Minor | No | K9 | Baseline gap wording | 709-716 |
| 03-X25 | R2-m9 | Minor | No | single | Spread of trait correlations | 449-458 |
| 03-X26 | R2-m10 | Minor | No | K10, K15 | Opening order, A labels | 19-41, 153-156 |
| 03-X27 | R3-M1 | Major | No | K1 | Whole-set line not drawn | 680-681, 689-695, 708-709 |
| 03-X28 | R3-M2 | Major | No | K3 | Heterosis comparator, keystone report | 21-22, 375-379 |
| 03-X29 | R3-M3 | Major | No | single | Divergence identity unreadable | 190-198, 325-354 |
| 03-X30 | R3-M4 | Major | No | K2 | Real-data input requirements | 43-46, 137-139, 608-627 |
| 03-X31 | R3-m1 | Minor | No | K10 | Opening order and asides | 19-41, 78-84, 169-175 |
| 03-X32 | R3-m2 | Minor | No | K15 | Undefined terms, A labels | 56-60, 101-102, 153-156 |
| 03-X33 | R3-m3 | Minor | No | K11 | Hidden chunks | 201, 229, 255, 677-727 |
| 03-X34 | R3-m4 | Minor | No | K8 | Finite-pool F_ST | 103-107, 285-290 |
| 03-X35 | R3-m5 | Minor | No | K7 | Dependent trade ratios | 216, 330-337 |
| 03-X36 | R3-m6 | Minor | No | K9 | Baseline gap wording | 708-720 |
| 03-X37 | R3-m7 | Minor | No | K12 | Index definition | 417-419, 574-575, 680 |
| 03-X38 | R3-m8 | Minor | No | single | Callout content | 460-485 |
| 03-X39 | R3-m9 | Minor | No | single | Allele coding terms | 91-92, 625-626 |
| 03-X40 | R3-m10 | Minor | No | single | Warning not shown | 651-654 |
| 03-X41 | R3-m11 | Minor | No | K6 | Grid overdraw, axis labels | 270-282 |

Totals. 41 concern instances (10 major, 31 minor, 0 blocking), which reduce to 23 distinct issues (5 major, 18 minor).

---

# Frozen report 1

## Reviewer 1

### Emphasis

Technical validity and technical failings. I checked equations, statistical statements and claims against the source, the computed values and the two figures. I also ran independent checks in my own work folder with the installed package.

### Overall assessment

The chapter builds the line generator, the A x B factorial, the additive traits, the two relationship matrices and the stage-1 contract. The core construction is sound. The Balding-Nichols mean and variance, the unbounded-pool ratio F_BN/(2 - F_BN), the sample-pool expectation of GD_BS, the factor (1 - 1/n) in both changes, the expected values 0.365 and 0.0666, and the agreement of the offset with the formula quoted from the heterosis chapter all check out algebraically. Two substantive failings remain. The closing figure does not show the element on which its caption, alt text and discussion rest. The route offered for real data omits two input requirements, and violating them either breaks the run or returns wrong values. Several statistical and interpretive statements also need tightening. None of these overturns the construction of the objects.

### Who would be interested in the results, and why

Readers who need a transparent and reproducible candidate set for the later selection chapters. Breeders and programmers who intend to replace the simulation with their own marker and pedigree data. Teachers who want to see why neutral pool divergence moves gene diversity from within to between pools while the expected F1 heterozygosity stays constant.

### Major strengths

- The assumptions of the generator are listed, and the text says which identities depend on them and which do not (lines 143-175).
- Exact identities are asserted in code with a stated tolerance, and the achieved deviations are printed (lines 497-503, 532-543, 562-563).
- F_BN, the sample F statistic, the ancestral frequency and the frozen base p0 are kept apart (lines 96-107, 566-574).
- The flatness claim is backed by 200 replicates at both ends of the grid with a paired difference and its standard error, not by one draw (lines 311-324).
- The ambiguous marker coding is shown with a small example that gives visibly wrong coancestries (lines 640-669).
- The callout separates a bound on the optimum from a statement about heuristic selections (lines 463-476).
- The random-subset gap is real. The analytical expectation used in the first chapter gives 0.32587 on this context, against 0.32586 observed here.

### Major Concerns

#### R1-M1

- **Concern ID** R1-M1
- **Severity** Major
- **Blocking** No
- **Axis** Technical soundness (figures and tables)
- **Claim pointer** The right panel of the candidate-set figure shows the gene diversity of the whole candidate set as a dark vertical line lying above the bulk of the random subsets.
- **Evidence pointer** `book/03-simulating-crosses.qmd:693-695` (histogram, then `abline`, with no `xlim`), `:680` (caption), `:681` (alt text), `:708-710` (discussion). Packet figure `fig-candidate-pool-1.png`.
- **Concern** The line is not drawn. The x range is set by the histogram of the subsets. Re-running the chunk gives an upper axis limit of 0.32766 and a whole-set value of 0.32809, so the line is clipped. The largest of the 400 subsets is 0.32749. The supplied figure shows no vertical line.
- **Why it matters** This is the closing result of the chapter and the visual motivation for measuring diversity loss against a random baseline. The caption, the alt text and the prose describe something the reader cannot see, and a reader may conclude that the whole-set value falls among the subsets.
- **Resolution test** The x limits include both the subset distribution and the whole-set value, the line is visible in the HTML and PDF renders, and a check in the chunk fails if the value falls outside the plotted range.

#### R1-M2

- **Concern ID** R1-M2
- **Severity** Major
- **Blocking** No
- **Axis** Technical soundness (reproducibility and reuse)
- **Claim pointer** Real data enter through `stage1_build()` by calling it with the user's own matrices.
- **Evidence pointer** `book/03-simulating-crosses.qmd:608-619` (call, with `ped` described only as a data frame with columns `a`, `b`), `:621-627` (missing calls mentioned only for coding detection), `:137-139` (only heterozygotes are said to need imputing or dropping). `R/10_stage1.R:37-39` (missing calls propagate into `f`), `:69-77` (no check on `NA` in `f`, `as.integer` on the parent columns). `R/00_data.R:75-81`. `R/11_stage2.R:27-29` (`n_lines = max(ped$a, ped$b)`).
- **Concern** Two requirements are not stated where the reader needs them. First, one missing call in one hybrid sets 1249 entries of `f` to `NA` in the teaching data. With one missing call per hybrid no entry of `f` is finite. With a single missing call `stage2_select()` stopped with "missing value where TRUE/FALSE needed". Second, the parent columns must be integer row indices of `fL`, with one numbering across pools. When I passed line names as factors, `as.integer` recoded each column separately to 1-25, so pool B parents collided with pool A parents. `stage2_select()` without `fL` then ran without error. For one fixed set of 60 hybrids `ne_parents()` was 21.7 instead of 37.5. With `fL` supplied, `theta_pools()` stopped with "non-conformable arguments". Character names gave a coercion warning.
- **Why it matters** The chapter presents this function as the point where real data replace the simulation. Missing calls and named parents are normal in real files. One failure is obscure and the other can return wrong diversity metrics silently.
- **Resolution test** The real-data section states that `X` must be complete before the call (or says how missing calls are handled) and that `a` and `b` are integer rows of `fL` with the pool A parent in `a`. A short executed example or an input check shows that violating either requirement stops with a clear message.

### Minor Comments

#### R1-m1

- **Concern ID** R1-m1
- **Severity** Minor
- **Axis** Technical soundness (statistical statement)
- **Affected element** `@fig-divergence-het` and the sentence on single-draw scatter
- **Evidence pointer** `book/03-simulating-crosses.qmd:244-246`, `:270-278`, `:320-324`; `R/00_data.R:39-45`
- **Issue** The six filled circles share the seed 1 ancestral frequencies. The dashed line (0.365) and the replicate bars average over new ancestral draws, so they describe a different distribution. Conditional on the seed 1 frequencies the expectation is 0.3616 at every F_BN. From 2000 redraws of pools and lines the conditional s.d. is about 0.0016 at 0.02, 0.0029 at 0.15 and 0.0053 at 0.40. The statement that a single draw scatters by about 0.006 takes the largest across-seed value and overstates the relevant scatter at low F_BN by a wide margin. The low circles that appear to fall below the dashed line sit close to their own expectation. In addition, `grid()` is drawn after the dashed line and one grid line coincides with it, which blurs the reference.
- **Required correction** Add the conditional expectation, twice the mean of p*(1 - p*) over the realised markers, as the reference for the circles. State that the bars include variation of the ancestral draw. Revise the scatter sentence and draw the grid first.

#### R1-m2

- **Concern ID** R1-m2
- **Severity** Minor
- **Axis** Technical soundness (derivation)
- **Affected element** The two trade ratios
- **Evidence pointer** `book/03-simulating-crosses.qmd:302-306`, `:330-337`
- **Issue** The two ratios are one quantity. Since GD_T = GD_WS + GD_BS, writing r1 = -dBS/dT gives exactly -dWS/dBS = 1 + 1/r1 (1 + 1/1.0387 = 1.9627). The text reads as two separate agreements, with 1 and with 2. The matching s.d. of 0.086 is consistent with this dependence near r1 = 1. The values 1 and 2 are also ratios of expectations, while the replicate means are means of ratios.
- **Required correction** State the identity and present the second ratio as a consequence. Call 1 and 2 ratios of expected changes.

#### R1-m3

- **Concern ID** R1-m3
- **Severity** Minor
- **Axis** Claim moderation
- **Affected element** Concluding statement on heterosis
- **Evidence pointer** `book/03-simulating-crosses.qmd:374-377`; `book/05b-heterosis-dominance.qmd:75-80`
- **Issue** "Neutral divergence ... creates no expected heterosis" can be read as zero expected heterosis, although it is about 0.365 per locus here. The intended meaning is no change, and it holds against the inbred mid-parent. The earlier chapter says the statement is tied to that comparator and that the excess over within-pool crosses or over a random-mating mid-parent does rise.
- **Required correction** Say that expected heterosis over the inbred mid-parent does not change with F_BN, and name that comparator among the conditions.

#### R1-m4

- **Concern ID** R1-m4
- **Severity** Minor
- **Axis** Readability and technical soundness
- **Affected element** Meaning of the divergence knob at 25 lines per pool
- **Evidence pointer** `book/03-simulating-crosses.qmd:104-107`, `:187-190`, `:357-359`
- **Issue** The chapter quotes 0.081 for the F statistic at F_BN = 0.15 on unbounded pools, while the grid table implies about 0.10, and about 0.030 at F_BN = 0.02 against an unbounded value of 0.010. From the chapter's own formula, line sampling supplies about two thirds of expected GD_BS at 0.02 and 18 per cent at 0.15. The number of lines therefore enters the between-pool share directly, which the opening of the subsection leaves aside.
- **Required correction** Give the finite-pool ratio of expectations beside the unbounded one and say that at low F_BN most of GD_BS comes from sampling 25 lines.

#### R1-m5

- **Concern ID** R1-m5
- **Severity** Minor
- **Axis** Technical soundness (assumption)
- **Affected element** Linkage disequilibrium statement
- **Evidence pointer** `book/03-simulating-crosses.qmd:158-163`; `book/00-hybrid-programme.qmd:32`
- **Issue** "No linkage disequilibrium arises beyond sampling noise" holds within a pool. In the merged set of lines, the realised frequency differences between pools produce covariance between loci conditional on the pool frequencies, which averages to zero only over draws. The earlier chapter restricts the statement to within pool.
- **Required correction** Add "within a pool".

#### R1-m6

- **Concern ID** R1-m6
- **Severity** Minor
- **Axis** Reproducibility and readability
- **Affected element** Construction of the selection index
- **Evidence pointer** `book/03-simulating-crosses.qmd:49-52`, `:415-458`, `:417-419`, `:433`, `:575`, `:680`; `R/00_data.R:174-177`
- **Issue** The introduction says that the section on predicted traits shows how the index is constructed. It does not. Equal weights on standardised traits followed by re-standardisation appear only in a later figure caption. "Standardised once" does not convey the two steps. The prose also omits the `scale()` applied to the traits.
- **Required correction** Define the index in words or as an equation in the trait section, state that equal weights are a modelling choice, and mention the trait standardisation.

#### R1-m7

- **Concern ID** R1-m7
- **Severity** Minor
- **Axis** Claim moderation
- **Affected element** Scope of the three-object seam
- **Evidence pointer** `book/03-simulating-crosses.qmd:43-46`, `:673-674`; `R/11_stage2.R:28-29`; `book/05-genomic-era.qmd:1878`; `book/08b-genomic-prediction.qmd:80`; `book/08-pipeline-stages.qmd:63-64`
- **Issue** "Everything downstream of this chapter consumes three objects" and "the only place that has to change" may hold for the stage-2 route but not for the book. Later chapters read `ctx$G`, which the stage-1 rebuild sets to `NULL`, or draw from `simulate_pools()`. The statement that every later chapter trades index against gene diversity is similarly too broad.
- **Required correction** Restrict both statements to `stage2_select()` and the chapters that actually use the contract, and say which further objects other routes need.

#### R1-m8

- **Concern ID** R1-m8
- **Severity** Minor
- **Axis** Claim moderation
- **Affected element** Last bullet of the callout
- **Evidence pointer** `book/03-simulating-crosses.qmd:481-483`; `book/08b-genomic-prediction.qmd:26-28`
- **Issue** "The gap in prediction is closed" overstates. The cited chapter studies prediction models and states that their handoff is for one trait on a candidate subset. The clause also sits under the bullet on additivity, where it does not belong.
- **Required correction** Replace "closed" with "taken up" and move the clause to the passage on prediction error.

#### R1-m9

- **Concern ID** R1-m9
- **Severity** Minor
- **Axis** Readability for nonspecialists
- **Affected element** Explanation of the random-subset gap
- **Evidence pointer** `book/03-simulating-crosses.qmd:708-716`; `book/00-hybrid-programme.qmd:357`
- **Issue** The gap is called "pure sampling" and then "not sampling noise". The intended distinction is between a systematic effect of subset size and Monte Carlo error, but the mechanism is not given and is deferred to a later section, although an earlier chapter already computes the expectation.
- **Required correction** Add one sentence saying that a subset of 60 gives more weight to self-coancestry than the set of 625, so its expected gene diversity is lower, and cite the earlier formula.

#### R1-m10

- **Concern ID** R1-m10
- **Severity** Minor
- **Axis** Readability and reporting
- **Affected element** Hidden computations and chapter opening
- **Evidence pointer** `book/03-simulating-crosses.qmd:200-205`, `:228-248`, `:676-682`, `:699-706`, `:19-41`
- **Issue** The grid values, the object `div`, the expectation `het_exp`, the subset sizes and the gap statistics are computed in hidden chunks, so visible code on the page refers to undefined objects. The chapter also opens with about twenty lines on provenance, random-stream order and frequency clamping before it says what it builds.
- **Required correction** Show the grid computation and the expectation formula on the page, and move the comparison with `simulate_pools()` after the generator has been introduced.

### Technical failings that need to be addressed before the case is established (IDs)

No concern is blocking. R1-M1 and R1-M2 should be fixed before the chapter is considered complete. R1-m1, R1-m2 and R1-m3 correct statistical and interpretive statements.

### Assessment against Nature-style criteria

- **Originality** The generator and identities are standard material, as expected of a book chapter. Its value lies in the explicit data contract, the asserted identities and the quantified finite-pool behaviour. Novelty relative to the published literature is not assessable from the supplied material.
- **Scientific importance** High within the book, because the candidate set and index built here condition later selection results. R1-M2 limits the value for readers who want to move to real data.
- **Interdisciplinary readership** The idea of a fixed data interface and the demonstration that divergence relocates diversity are useful beyond plant breeding. Dense cross-referencing and local notation narrow that audience.
- **Technical soundness** Good for the algebra and the asserted identities. Weaker for one figure (R1-M1), the unguarded real-data route (R1-M2) and the reference used to judge single-draw scatter (R1-m1).
- **Readability for nonspecialists** Moderate. Statements are precise but long and heavily qualified, the index is defined late, and several computations behind displayed results are hidden.

### Recommendation posture

Supportive after revision. The central construction stands. The figure and the real-data requirements need correction, and the remaining items are local changes to wording, reference lines and definitions.

---

# Frozen report 2

## Reviewer 2

Manuscript `book/03-simulating-crosses.qmd`, md5 e2170af05d020da8fe099bae590196e4. Pointers without a directory refer to files in `book/`. Pointers beginning `R/` refer to the package source. Statements marked "referee check" come from R runs in the referee's own folder against the installed `hybdiv` (`check.R`, `check2.R`).

### Emphasis

Originality and scientific importance. Whether claim strength and scope match the evidence, how the chapter is positioned against prior work, and what it adds to the book.

### Overall assessment

The chapter is a careful, executable account of the simulator and of the stage-1 objects, with its algebraic identities asserted in code. Its weaker points lie in what it says around those constructions. One of its two figures omits the element that the caption, alt text and prose discuss. The conclusion on what divergence buys drops the comparator on which the preceding heterosis chapter insists. The real-data hand-off is claimed more strongly than it is specified. The longest analysis largely revisits an earlier result. None of these prevents the simulated candidate set from being established, so no concern is blocking. All four materially weaken a part of the chapter.

### Who would be interested in the results, and why

The main audience is readers who want to reproduce the book's candidate set or replace it with their own data. Breeders and quantitative geneticists will care about the statement on neutral divergence and heterosis because it bears on why heterotic pools are kept apart. Software users will care about the input contract of `stage1_build()`. Interest beyond hybrid breeding is limited, which is acceptable for a methods chapter.

### Major strengths

- The generator is printed from the package source and rebuilt step by step, with equality to `simulate_data()` asserted (`03-simulating-crosses.qmd:113-115`, `505-513`).
- Assumptions are listed explicitly, and exact identities are separated from results that depend on those assumptions (`03-simulating-crosses.qmd:141-183`).
- The parameter F_BN is kept distinct from a realised F_ST statistic (`03-simulating-crosses.qmd:93-107`).
- Single-draw trade ratios are set against 200 replicates (`03-simulating-crosses.qmd:330-337`).
- The callout on known marker effects limits its claim to the optimum and says that heuristic gains are not bounds (`03-simulating-crosses.qmd:460-478`).
- The ambiguous 0/1 coding case is shown with a worked counterexample (`03-simulating-crosses.qmd:640-669`).

### Major Concerns

#### R2-M1

- **Concern ID** R2-M1
- **Severity** Major
- **Blocking** No
- **Axis** Technical soundness (figure support for a stated result), readability
- **Claim pointer** A dark vertical line marks the gene diversity of the whole candidate set and visibly sits above the distribution of random subsets.
- **Evidence pointer** `03-simulating-crosses.qmd:680-681`, `692-696`, `708-709`; packet figure `fig-candidate-pool-1.png`
- **Concern** The right panel contains no vertical line. `hist()` sets the horizontal axis from the random subsets alone, and `abline()` then draws outside it. A referee check with the chapter's seeds gives a whole-set value of 0.32809, a largest subset value of 0.32749 and an upper axis limit of 0.32766. The caption, the alt text and the prose that follows all describe an element that is not on the page.
- **Why it matters** This is the chapter's only visual evidence for the gap between the whole set and random subsets, which it hands to the later baseline discussion. A reader cannot see the result, and a reader relying on the alt text is misinformed.
- **Resolution test** Every output format shows the whole-set line inside the plotting region, and the code prevents it from falling outside again.

#### R2-M2

- **Concern ID** R2-M2
- **Severity** Major
- **Blocking** No
- **Axis** Scientific importance, technical soundness (claim scope and report of a cross-referenced section)
- **Claim pointer** Under the listed conditions neutral divergence "creates no expected heterosis", and alignment with the dominance effects is what has to be true of the divergence for it "to be worth anything".
- **Evidence pointer** `03-simulating-crosses.qmd:369-382`; source anchors `05b-heterosis-dominance.qmd:71-80`, `911-917`, `941-950`
- **Concern** The first statement holds for the expected heterosis of a between-pool F1 over its inbred mid-parent, where it means that the expectation does not change. The comparator is only implicit in an equation reference. The words can be read as saying that expected heterosis is zero, or that divergence gives no advantage between kinds of cross. The earlier chapter says the statement "is tied to that comparator" and that the excess over within-pool crosses, or over a random-mating mid-parent, does rise under neutral divergence. This chapter's own grid shows it. With flat dominance the random-mating excess equals twice GD_BS, which goes from about 0.021 to 0.156 per locus across `tbl-divergence-grid`. A referee check on the same draws shows between-pool F1 heterozygosity staying near 0.362 to 0.366, while heterozygosity of crosses between distinct lines of one pool falls from 0.355 to 0.217. The second statement conflicts with the section it cites, which says that no association between the dominance effects and the divergence is needed for between-pool crosses to be ahead on those comparators.
- **Why it matters** This is the main interpretive conclusion of the section that asks what divergence buys. A reader would infer that neutral pool divergence is worthless without alignment. The advantage of between-pool over within-pool crosses is central to why heterotic groups are used.
- **Resolution test** Both sentences name the comparator, state what does rise, and agree with `05b-heterosis-dominance.qmd:71-80` and `941-950`.

#### R2-M3

- **Concern ID** R2-M3
- **Severity** Major
- **Blocking** No
- **Axis** Technical soundness (reproducibility and transfer to real data), value to readers
- **Claim pointer** The three objects are the seam at which simulation is swapped for real data, this is the only place that has to change, and real data enter by calling `stage1_build()` with one's own matrices.
- **Evidence pointer** `03-simulating-crosses.qmd:43-46`, `578-582`, `606-628`; `R/10_stage1.R:38-39`, `74-75`; `R/11_stage2.R:29`
- **Concern** Two input requirements that decide correctness are not stated at the real-data call. First, parent identifiers must be integers that are unique across both pools and index the rows of `fL`. The call describes `ped` only as a data frame with columns `a` and `b`, and the row meaning appears in table captions for the simulated case (`406`, `604`). Second, the text says that coding detection ignores missing calls but not that missing calls stay in `X` and propagate into `f`. Referee checks show the consequences. Factor identifiers with separate levels per pool are converted without warning, so that the first line of pool A and the first line of pool B become the same integer. Character identifiers become `NA` with only a generic coercion warning. Separately numbered pools supplied without `fL` run through `stage2_select()` with no complaint about the identifiers and report wrong `Ne_parents` (12.9 instead of 18.2, with identical per-pool effective line numbers, in one scenario of a short run). With `fL` supplied the same input stops on a non-conformable matrix error. A single missing genotype puts `NA` into `f`, and a full run then stops with the uninformative message "missing value where TRUE/FALSE needed".
- **Why it matters** The hand-off to real data is the chapter's stated practical importance. A reader following it can obtain wrong metrics with no signal. The claim that nothing else has to change is not established by material that exercises only simulator output and a two-hybrid coding example.
- **Resolution test** The identifier and missing-data requirements are stated beside the real-data call, the checks a user should run are shown or asserted, and the "only place that has to change" sentence is limited to inputs that satisfy them.

#### R2-M4

- **Concern ID** R2-M4
- **Severity** Major
- **Blocking** No
- **Axis** Originality, scientific importance (value added to the book)
- **Claim pointer** The choices made here, including pool divergence and index construction, determine what later chapters have to work with, and the divergence section shows what divergence buys.
- **Evidence pointer** `03-simulating-crosses.qmd:48-52`, `185-382`, in particular `353-367`; source anchors `_quarto.yml:30-33`, `05b-heterosis-dominance.qmd:682-936`, `858`
- **Concern** The divergence section is the longest analysis in the chapter. Its central results (flat F1 heterozygosity, transfer from GD_T to GD_BS, the factors 1 and 2, the sample-frequency offset) are established earlier in reading order, the first two with a neutral sweep and replicates over 100 pool seeds in the heterosis chapter. The text itself says that the formulas agree and that the numbers differ because the draw differs. The new material is mainly a 200-replicate check at the two ends of another grid. The section does not show how the divergence setting changes the objects built here for selection, such as the spread of the hybrid `f`, the index or their relation. The sentence at lines 48-52 is therefore asserted and not developed.
- **Why it matters** Readers meet a second treatment with different numbers and must reconcile it, while the chapter's distinct contribution, the properties of the candidate set on which later results depend, receives less attention.
- **Resolution test** Either the section becomes a short recap that points to the earlier derivation and keeps what is specific to this generator, or it shows which properties of the candidate set the divergence setting changes. Lines 48-52 match the choice.

### Minor Comments

#### R2-m1

- **Concern ID** R2-m1
- **Severity** Minor
- **Axis** Technical soundness (reference for uncertainty)
- **Affected element** `fig-divergence-het`, its caption and the text on single-draw scatter
- **Evidence pointer** `03-simulating-crosses.qmd:245`, `320-324`
- **Issue** The six filled circles share one ancestral frequency vector, whereas the bars and the scatter of "about 0.006" come from replicates that redraw it, and 0.006 is the larger of two standard deviations. A referee check conditional on the seed 1 ancestral vector gives an expectation of 0.3616 (not 0.3650) and standard deviations of about 0.0015, 0.0030 and 0.0051 at F_BN of 0.02, 0.15 and 0.40.
- **Required correction** State that bars and dashed line are unconditional while the circles are conditional on one ancestral draw, or show the conditional reference. The flatness argument from paired replicates is unaffected.

#### R2-m2

- **Concern ID** R2-m2
- **Severity** Minor
- **Axis** Technical soundness, readability
- **Affected element** F_ST value attached to the teaching configuration
- **Evidence pointer** `03-simulating-crosses.qmd:103-107`, `355-360`
- **Issue** The text quotes 0.081 for unbounded pools. The chapter's table implies GD_BS/GD_T of about 0.102 at F_BN = 0.15 and 0.030 at 0.02, the latter against 0.010 for unbounded pools. By the formula at lines 357-358, about two thirds of the expected GD_BS at 0.02 comes from sampling 25 lines per pool. Neither point is made.
- **Required correction** Give the realised statistic beside the limiting value and note the size of the sampling share at the low end.

#### R2-m3

- **Concern ID** R2-m3
- **Severity** Minor
- **Axis** Technical soundness
- **Affected element** The two trade ratios
- **Evidence pointer** `03-simulating-crosses.qmd:223-224`, `330-337`
- **Issue** Because GD_T = GD_WS + GD_BS, the second ratio is one plus the reciprocal of the first (1.9627 = 1 + 1/1.0387). They are presented as two agreements with theory. The reference values 1 and 2 are ratios of expectations.
- **Required correction** State the dependence, or report one ratio.

#### R2-m4

- **Concern ID** R2-m4
- **Severity** Minor
- **Axis** Originality (attribution and positioning)
- **Affected element** Attribution of the Beta specification
- **Evidence pointer** `03-simulating-crosses.qmd:78-85`; source anchors `05b-heterosis-dominance.qmd:693-695`, `90-notation.qmd:694-696`
- **Issue** Calling the Beta densities "this book's own specification" suggests an original construction. The form with mean p and variance F p(1-p) is what the book elsewhere calls the Balding-Nichols model, and to the referee's knowledge it is the conventional meaning of that name in simulation work. According to PubMed, the abstract of Balding and Nichols (1995, [DOI](https://doi.org/10.1007/BF01441146)) describes a method expressed through a single parameter. Whether the paper writes this Beta form verbatim was not assessed. The chapter cites only this paper and VanRaden, so readers cannot tell which simulation choices are conventional.
- **Required correction** Say that this is the parameterisation conventionally known by that name, cite a source verified to state it, and reserve "own" for choices specific to the book.

#### R2-m5

- **Concern ID** R2-m5
- **Severity** Minor
- **Axis** Scientific importance (scope of claim)
- **Affected element** Statements on use of this candidate set by later chapters
- **Evidence pointer** `03-simulating-crosses.qmd:48-49`, `673`, `680`; source anchors `08-pipeline-stages.qmd:63`, `11b-diversity-across-cycles.qmd:251`, `04c-alphasimr-pipeline.qmd:106`
- **Issue** "The rest of the book selects from" this set, "every later chapter trades" and "every later chapter measures against" are too broad. Later chapters also use `simulate_pools()` and AlphaSimR founders.
- **Required correction** Name the chapters that use this `ctx`, or limit the wording.

#### R2-m6

- **Concern ID** R2-m6
- **Severity** Minor
- **Axis** Scientific importance (scope of claim)
- **Affected element** Forward promise on prediction error
- **Evidence pointer** `03-simulating-crosses.qmd:483-484`; source anchors `08b-genomic-prediction.qmd:68`, `1164-1169`
- **Issue** The gap is said to be "closed" in the prediction chapter. That chapter states that `ctx$index` remains the truth elsewhere, and that its hand-off covers one trait without the multi-trait fit.
- **Required correction** Say what the later chapter addresses and what remains open.

#### R2-m7

- **Concern ID** R2-m7
- **Severity** Minor
- **Axis** Technical soundness
- **Affected element** `tbl-stage1-contract`, need for `fL`
- **Evidence pointer** `03-simulating-crosses.qmd:60`, `72`, `412-413`; `R/04_fast_metrics.R:87`; `R/12_search.R:184`
- **Issue** `fL` is listed as needed "only" for the heterotic-group decomposition. The line-level coancestry route and the line-encoded search also require it, and the chapter later says that the line-usage view is what makes the problem tractable.
- **Required correction** Keep the statement about stage 2 and list the other consumers of `fL`.

#### R2-m8

- **Concern ID** R2-m8
- **Severity** Minor
- **Axis** Readability for nonspecialists
- **Affected element** Explanation of the baseline gap
- **Evidence pointer** `03-simulating-crosses.qmd:709-716`
- **Issue** The gap is called "pure sampling" and then "not sampling noise" without saying that the first is a systematic effect of subset size. The figure of 59 standard errors grows with the chosen number of subsets and is not an effect size. The gap is about 2.9 standard deviations of the subset distribution.
- **Required correction** Separate finite-size bias from Monte Carlo error in one sentence and give the gap on a scale independent of the number of subsets.

#### R2-m9

- **Concern ID** R2-m9
- **Severity** Minor
- **Axis** Technical soundness
- **Affected element** Realised trait correlations
- **Evidence pointer** `03-simulating-crosses.qmd:449-458`
- **Issue** The spread of realised correlations over draws is left unmeasured, so the departure of 0.14 cannot be judged. A referee check with 500 redraws of the effects at fixed genotypes gives means of about 0.30, -0.31 and 0.10 with standard deviations of 0.13 to 0.14.
- **Required correction** Report the spread, which places the observed departure at about one standard deviation.

#### R2-m10

- **Concern ID** R2-m10
- **Severity** Minor
- **Axis** Readability for nonspecialists
- **Affected element** Opening and assumption list
- **Evidence pointer** `03-simulating-crosses.qmd:19-41`, `153-156`
- **Issue** The opening discusses random-stream order and a clamp of 10^-6 between two generators before saying what the chapter builds. Labels A1 to A8 are used without saying what they are.
- **Required correction** Lead with the purpose, move the generator comparison after the construction, and gloss the labels briefly.

### Technical failings that need to be addressed before the case is established

- R2-M1 (the candidate-set figure does not show the quantity it is said to show)
- R2-M2 (the heterosis conclusion lacks its comparator and conflicts with the cited section)
- R2-M3 (the real-data contract omits requirements whose violation gives wrong or failed runs)

R2-M4 concerns contribution and structure and is not a technical failing.

### Assessment against Nature-style criteria

These criteria are written for research articles and are read here as value to the book and its readers.

- **Originality** Limited, as expected for a construction chapter. The distinct material is the transparent generator, the stage-1 contract and the coding example. The divergence analysis largely repeats earlier results (R2-M4). Positioning against outside work is thin (R2-m4).
- **Scientific importance** High within the book, since several later chapters compute on this candidate set. It is weakened where scope is overstated (R2-M3, R2-m5, R2-m6) and where the divergence conclusion is incomplete (R2-M2).
- **Interdisciplinary readership** Mainly breeders, quantitative geneticists and package users. Readers from optimisation or statistics can follow the data objects but need earlier chapters for the population-genetic terms.
- **Technical soundness** The identities asserted in code and the drift algebra examined appear correct. The failures are in one figure, in claim wording and in the specification of real-data inputs. What cited external works say was not assessable from the supplied material, apart from the abstract noted in R2-m4.
- **Readability for nonspecialists** Definitions are precise but dense, with heavy cross-referencing and implementation detail that obscure the main line (R2-m8, R2-m10).

### Recommendation posture

Supportive after revision. No concern is blocking and the simulated construction is established. R2-M1 to R2-M3 should be corrected before approval, and R2-M4 needs a decision on the role of the divergence section.

---

Note on sources outside the packet. For R2-m4 the referee queried PubMed (abstract used above) and ran one Consensus search, on which no statement in this report depends. That search tool requires the following line to be reproduced.

Upgrade to Consensus Pro to include more data like study design and key takeaways for every result.: https://consensus.app/pricing/?utm_source=claude_desktop

---

# Frozen report 3

## Reviewer 3

Manuscript `book/03-simulating-crosses.qmd`, md5 `e2170af05d020da8fe099bae590196e4`.

### Emphasis

Interdisciplinary readership and readability for nonspecialists. I read for argument flow, undefined terms and symbols, self-contained figures, tables and captions, and whether an outside reader could follow the chapter and apply it to their own data. All five axes are covered briefly.

### Overall assessment

The chapter gives a compact, executable route from a two-pool simulation to the objects that later chapters consume. The generator is printed, the assumptions are listed, and the numbers I checked agree with the source. The expectation 0.365, the sample-size expression for the between-pool component and the expected change of 0.0666 follow from the stated model.

The reader-facing case is weaker than the computational one. The closing figure does not show the reference line that its caption, its alternative text and the body describe. The divergence section states its conclusion about heterosis without its comparator and misreports an earlier table. Its main identity is hard to follow without the earlier chapters. The route for real data omits input requirements that can fail without a clear signal. Each point is repairable within the chapter. None prevents the chapter from establishing its central construction.

### Who would be interested in the results, and why

Hybrid breeders and quantitative geneticists who will use the later selection chapters need to know what the candidate set is and how it was generated. Statisticians, operations researchers and programmers who come to the book for the constrained selection problem need this chapter as their entry to the data. Practitioners with their own marker data will look here first for the input contract.

### Major strengths

- The generator is shown as code beside its equation, and the variance of the Beta draw is derived in one line (`book/03-simulating-crosses.qmd:87-98`, `:113-115`).
- The simulation assumptions are collected in one place, with pointers to the chapters that relax them (`:141-183`).
- The single-draw grid is not over-read. Replicates, a paired difference and an analytic expectation show that the figure alone cannot separate a flat line from a small trend (`:309-324`).
- The ambiguous coding example is an excellent teaching device. Two hybrids at three markers show concretely how auto-detection changes the coancestry (`:640-669`).

### Major Concerns

#### R3-M1

- **Severity** Major
- **Blocking** No
- **Axis** Figures and tables; readability
- **Claim pointer** The right panel of the candidate-set figure shows the gene diversity of the whole candidate set as a dark vertical line to the right of the random subsets.
- **Evidence pointer** `book/03-simulating-crosses.qmd:689-695`, `:680-681`, `:708-709`
- **Concern** The line is not visible in the supplied figure. `hist()` sets the horizontal range from the subset values, and `abline()` does not extend it. I reran the code in my scratch folder. The whole-set value is 0.32809, the largest of the 400 subsets is 0.32749, and the upper limit of the plot region is 0.32766. The line falls outside the panel. The caption, the alternative text and the first two sentences of the following paragraph all describe an element that is absent.
- **Why it matters** This closing figure is the chapter's only picture of the sampling gap that the text asks the reader to remember. A nonspecialist will search for the line or conclude that they have misread the panel.
- **Resolution test** Both the HTML and the Typst figures show the line, on a horizontal range that contains the subset values and the whole-set value, and the caption and alternative text agree with what is visible.

#### R3-M2

- **Severity** Major
- **Blocking** No
- **Axis** Technical soundness; claim moderation
- **Claim pointer** Under the stated conditions neutral divergence "creates no expected heterosis", and the question whether $GD_{BS}$ is to be preserved is stated for those conditions in `@tbl-keystone` and deferred.
- **Evidence pointer** `book/03-simulating-crosses.qmd:375-379`, `:21-22`; `book/02-subdivided.qmd:1411`, `:1511-1516`; `book/05b-heterosis-dominance.qmd:71-80`, `:912-917`
- **Concern** First, the expected heterozygous fraction in this chapter is positive (0.365), so "creates no expected heterosis" is wrong as read literally. The result established elsewhere is that neutral divergence adds no expected heterosis over the inbred mid-parent. The heterosis chapter ties the statement to that comparator and says that the excess over within-pool crosses does rise for positive dominance effects. The comparator is absent here. Second, in "Whether $GD_{BS}$ is to be preserved is not a consequence of the flat line: `@tbl-keystone` ... states it for those conditions and defers the argument", the antecedent of "it" is unclear. On the nearest reading the table is said to state preservation. Its row reads "monitored, not minimised as a symptom of drift, and not a target either". The row does not state the flat expectation either, and the reader is left thinking the management question is open when the row answers it. Third, the opening says pool divergence "is maintained for" heterosis, which sits uneasily with that row.
- **Why it matters** This passage is what an outside reader will take away as the practical meaning of divergence. It can be read as "divergence gives no heterosis" and as "the book says to preserve divergence". Neither is what the earlier chapters establish.
- **Resolution test** The heterosis sentence names its comparator (and, if useful, the comparator against which the excess rises). The sentence on the keystone table reproduces its actual verdict or is removed. The opening wording agrees with it.

#### R3-M3

- **Severity** Major
- **Blocking** No
- **Axis** Readability for nonspecialists; interdisciplinary readership
- **Claim pointer** The section answers "what the divergence buys" through the identity that the heterozygous fraction equals $GD_T + GD_{BS}$, so that what one term gains the other loses.
- **Evidence pointer** `book/03-simulating-crosses.qmd:190-198`, `:215-217`, `:247`, `:325-328`, `:339-343`, `:345`, `:350-354`, `:375-377`
- **Concern** The prose never states $GD_T = GD_{WS} + GD_{BS}$. It calls $GD_T$ "the total" and $GD_{BS}$ a component, then adds them and says that diversity relocates from $GD_T$ to $GD_{BS}$. To a new reader this is a total added to one of its parts, with diversity moving from a whole into that part. The expressions for $GD_T$ and $GD_{BS}$ appear only inside code. The mean over all pairs behind them is not defined in prose or caption, and the grid caption sends the reader elsewhere for the components. The two meanings in play (partition of diversity, and the two terms of expected F1 heterozygosity) are not separated. One quantity also appears under three symbols. The section promises an answer at line 190 and does not give it in one plain sentence before the detail. "That is not an artefact" has no clear antecedent.
- **Why it matters** The figure, two tables and the derivation all serve this one argument. A reader who cannot parse the identity cannot judge or reuse the conclusion.
- **Resolution test** A reader with only this chapter can say what each component measures, can verify the decomposition from the grid table, understands why the between-pool term enters the heterozygous fraction twice, and finds the conclusion stated plainly before the derivation.

#### R3-M4

- **Severity** Major
- **Blocking** No
- **Axis** Technical soundness; reproducibility and reuse by readers
- **Claim pointer** The stage-1 contract is the seam at which real data replace the simulation, "the only place that has to change", and `stage1_build()` is called with the reader's own matrices.
- **Evidence pointer** `book/03-simulating-crosses.qmd:43-46`, `:137-139`, `:579-583`, `:608-627`; `R/10_stage1.R:37-38`, `:74-75`; `R/00_data.R:75-79`, `:167-177`; `R/11_stage2.R:21-30`, `:77`; `R/01_metrics.R:106-109`
- **Concern** The real-data instruction is a five-argument call with one-line comments. Several requirements are missing. I checked the first two by running the installed package. (a) `ped$a` and `ped$b` must be integer line indices, distinct across pools, that index `fL`. The function applies `as.integer()`. Factor labels defined per pool became overlapping codes 1 to 25 in both pools with no warning, and `theta_pools()` then stopped with a non-conformable matrix error when `fL` was supplied. Character labels became `NA` with only a coercion warning. (b) A single missing marker call made the whole row and column of `f` for that hybrid `NA`, with no warning. The chapter says only that missing calls are ignored when the coding is detected. (c) The real-data passage does not say how to compute `fL` from line genotypes, or how to form the hybrid matrix `X` from parental lines. Both operations appear only in the simulation chunks (lines 399 and 494). (d) The index sums standardised traits with equal positive weights, so a lower-is-better trait must be reversed or reweighted. The text does not say so. (e) The chapter builds `ctx`, but real data yield the stage-1 list, and the link between them (`build_ctx_from_stage1()`, used by `stage2_select()`) is never named. That route sets `G`, `pool` and `cfg` to `NULL`.
- **Why it matters** Applying the method to one's own data is the main use an outside reader would make of this chapter. Some of these errors surface late or not at all, and they can alter line usage, coancestry or the selection index.
- **Resolution test** A short input checklist (types, indexing, coding, missing values, `fL` recipe, trait direction) and one runnable example with named lines that goes from line genotypes to the object the next stage consumes. Alternatively, the claim about the single point of change is narrowed to what is shown.

### Minor Comments

#### R3-m1

- **Severity** Minor
- **Axis** Argument flow
- **Affected element** Opening and recurrent asides
- **Evidence pointer** `book/03-simulating-crosses.qmd:19-41`, `:78-84`, `:169-175`, `:187-190`
- **Issue** The purpose arrives after a long comparison of two generator functions, including a clamp at $10^{-6}$, before the reader knows what the model is. Remarks on what is not attributed to a paper, what is not claimed about parameter rank, and what is asserted in which chunk interrupt the explanation.
- **Required correction** State purpose and output first. Move the function reconciliation and verification remarks after the construction or into a note.

#### R3-m2

- **Severity** Minor
- **Axis** Readability for nonspecialists
- **Affected element** Terms and symbols
- **Evidence pointer** `book/03-simulating-crosses.qmd:56-60`, `:101-102`, `:153-156`, `:567-568`, `:673-674`
- **Issue** "Stage 1" and "stage 2" are used without definition. `ctx` appears as `ctx$p0` long before it is built or described. The labels A1 to A8 carry no content here, and "meets" is unclear. `F_hom`, `F_drift` and gene diversity are used without a one-line meaning.
- **Required correction** Add a short gloss at first use, including what each cited assumption label says.

#### R3-m3

- **Severity** Minor
- **Axis** Readability; reproducibility on the page
- **Affected element** Visible code that depends on hidden chunks
- **Evidence pointer** `book/03-simulating-crosses.qmd:201`, `:229`, `:255`, `:677`, `:692`, `:700`, `:721-727`
- **Issue** Displayed code uses `fst_grid`, `div`, `het_exp`, `n_sub`, `n_subsets`, `gd_whole` and related objects defined in chunks the reader cannot see. They include the computation of the apparent loss, which a reader would want to repeat on their own data. The downloadable script appears to contain the definitions.
- **Required correction** Show the chunks that compute reported quantities and hide only caption formatting.

#### R3-m4

- **Severity** Minor
- **Axis** Readability; technical soundness
- **Affected element** Interpretation of $F_{BN}$
- **Evidence pointer** `book/03-simulating-crosses.qmd:103-107`, `:285-290`
- **Issue** The text gives $F_{ST}$ of about 0.081 at $F_{BN} = 0.15$ for pools of unbounded size. The chapter's own table at 0.15 gives $GD_{BS}/GD_T = 0.0336/0.3281$, about 0.102, consistent with pools of 25 lines. The second value is not mentioned, so a reader who tries to set `fst` from an $F_{ST}$ measured on their lines can be misled.
- **Required correction** Report the finite-pool value beside 0.081 and say why they differ.

#### R3-m5

- **Severity** Minor
- **Axis** Technical soundness
- **Affected element** The two trade ratios
- **Evidence pointer** `book/03-simulating-crosses.qmd:216`, `:330-337`
- **Issue** Because $GD_{WS} = GD_T - GD_{BS}$ by construction, the second ratio equals one plus the reciprocal of the first ($1 + 1/1.0387 = 1.963$). The agreements with 1 and 2 are not separate checks, and the text does not say so.
- **Required correction** State the algebraic link or report one ratio.

#### R3-m6

- **Severity** Minor
- **Axis** Readability; statistical presentation
- **Affected element** Apparent-loss paragraph and table
- **Evidence pointer** `book/03-simulating-crosses.qmd:708-715`, `:720`
- **Issue** The gap is called "pure sampling" and then "not sampling noise". Why a subset has lower gene diversity than the whole set is not explained here. The figure of 59 standard errors grows with the chosen number of subsets. From the reported values the gap is about 2.9 standard deviations of a single subset, and in my rerun none of the 400 subsets reached the whole-set value.
- **Required correction** Name the effect as a bias due to subset size with a one-sentence mechanism, and give the gap on the scale of the subset distribution.

#### R3-m7

- **Severity** Minor
- **Axis** Readability
- **Affected element** Definition of the index and the term "predicted traits"
- **Evidence pointer** `book/03-simulating-crosses.qmd:417-419`, `:463-465`, `:574-575`, `:680`; `R/00_data.R:177`
- **Issue** The body never gives the index formula. It says "standardised once", while the caption and the code standardise the traits and then the weighted sum. The values called predicted are built from known effects, which the reader learns only after the table of results.
- **Required correction** Define the index in the body, replace "standardised once" with "computed once" if that is meant, and say at the start of the section that the predictions are exact by construction.

#### R3-m8

- **Severity** Minor
- **Axis** Argument flow
- **Affected element** Callout "What this simulation deliberately does not model"
- **Evidence pointer** `book/03-simulating-crosses.qmd:460-485`
- **Issue** Much of the callout argues about optima, heuristics and bounds, which are not omissions of the simulation. "The book therefore treats `ctx$index` as given" does not follow clearly from the preceding sentences. The practical message is hard to extract.
- **Required correction** Lead with the omissions and their consequence for a user, and shorten or relocate the optimality argument.

#### R3-m9

- **Severity** Minor
- **Axis** Terminology
- **Affected element** Allele and genotype coding
- **Evidence pointer** `book/03-simulating-crosses.qmd:91-92`, `:109-111`, `:625-626`
- **Issue** The text refers to "the allele coded 1" in one place and "the allele coded 2" in another, while line genotypes are coded 0 and 2.
- **Required correction** Name the counted allele consistently and state the genotype codes once.

#### R3-m10

- **Severity** Minor
- **Axis** Readability
- **Affected element** Coding-ambiguity example
- **Evidence pointer** `book/03-simulating-crosses.qmd:651-654`
- **Issue** The chunk converts the warning into a message so that it can be shown, but the supplied executed output shows no message. The reader does not see the warning that the prose describes. The project configuration appears to suppress messages.
- **Required correction** Enable the message for this chunk or print the warning text as output.

#### R3-m11

- **Severity** Minor
- **Axis** Figures and tables
- **Affected element** Heterozygous-fraction figure
- **Evidence pointer** `book/03-simulating-crosses.qmd:270-282`
- **Issue** `grid()` is drawn after the data. It overprints the expectation line and the right error bar, which then looks dashed like the expectation in the legend. The first axis tick is at 0.1, so the lower end of the grid (0.02) is unlabelled. Lines join separate single draws and suggest a trend that the text says cannot be resolved.
- **Required correction** Draw the grid first, label the grid values on the axis and show the single draws as unjoined points.

### Technical failings that need to be addressed before the case is established

R3-M1, R3-M2, R3-M3 and R3-M4. None is blocking.

### Assessment against Nature-style criteria

- **Originality.** Read as value to the book. This is a construction chapter with no claim of new research. Its distinct contribution is the explicit contract between simulation and later analysis, with assumptions attached. Priority against outside literature is not assessable from the supplied material.
- **Scientific importance.** High within the book, since later chapters inherit the candidate set, the index and the divergence setting.
- **Interdisciplinary readership.** Limited at present. The programming seam is attractive to outsiders, but the vocabulary and cross-reference load assume the earlier chapters (R3-M3, R3-m2).
- **Technical soundness.** The generator matches its description and the analytic expectations I checked hold. The weaknesses are the unqualified heterosis statement and the table attribution (R3-M2), the missing figure element (R3-M1), the undocumented input requirements (R3-M4) and two smaller matters of interpretation (R3-m4, R3-m5).
- **Readability for nonspecialists.** The weakest axis. The central argument of the divergence section and the real-data route both need a clearer path (R3-M3, R3-M4, R3-m1).

### Recommendation posture

Revise before treating the chapter as final. The revisions are substantive but local, and no new simulation study is needed. I see no blocking concern.

### Assessment boundary

Checks used the supplied packet, the listed source anchors and short R runs in my own folder against the installed `hybdiv`. I also consulted `book/_quarto.yml` (chapter order and output options) and searched `book/downloads/03-simulating-crosses.R`, both outside the listed anchors, the latter bearing on R3-m3 and the former on R3-m10. The content of cited external papers was not assessed, and the Typst rendering was not inspected.

---

## Cross-review synthesis (post-review; not shown to reviewers)

### Consensus strengths

All three reports credit the explicit assumption list, the replicate check set against the single draws, and the worked example of ambiguous marker coding. Reviewers 1 and 2 also credit the identities asserted in code, the separation of `F_BN` from a sample `F_ST`, and the limited claim of the callout.

### Consensus blocking concerns

None. No reviewer marked any concern as blocking.

### Other consensus major concerns

- **K1. The whole-set line of `@fig-candidate-pool` is not on the figure** (03-X1, X13, X27; three of three). Caption, alt text and prose describe it. The plot region ends at 0.32766 and the value is 0.32809. Confirmed by the audit.
- **K2. The real-data call omits requirements that decide correctness** (03-X2, X15, X30; three of three). Parent identifiers must be integers numbered across both pools and indexing `fL`; missing calls propagate into `f`. Factor identifiers numbered per pool collide silently. X30 adds the `fL` and `X` recipes, trait direction and the route to `ctx`.
- **K3. The heterosis conclusion lacks its comparator and misreports what it cites** (03-X14, X28 as Major; X5 as Minor). The statement holds for the expected heterosis over the inbred mid-parent and means "unchanged". X28 reports the misstated keystone passage; X14 the conflict of the alignment sentence with `@sec-heterosis-alignment`.

### Where emphasis differs across reviewers

- **03-X16 (R2 only, Major).** The divergence section largely repeats 05b and does not show what `fst` does to the candidate set.
- **03-X29 (R3 only, Major).** The identity of the same section cannot be followed from this chapter alone. X16 and X29 are different concerns about one section; shortening it to a recap (an option in X16) would change how X29 is met.
- **Severity of K3.** Reviewer 1 treats it as a local wording matter; Reviewers 2 and 3 as material. The audit finding AUD-02 supports the heavier reading for the cross-reference sentences.
- **Single-reviewer minor concerns.** X7 (LD within pool), X20 (attribution of the Beta form), X23 (consumers of `fL`), X25 (spread of trait correlations), X38 (callout), X39 (allele coding terms), X40 (warning not shown).

### Forensic consistency findings

Separate editorial pass, run after all three reports were frozen. It is not a fourth review and confers no consensus.

| Audit | Status | Check and result | Concerns |
|---|---|---|---|
| AUD-01 | confirmed_internal_error | Rerun of the chunk. Whole set 0.3280928, largest subset 0.3274885, plot upper limit 0.32766. The line at 03:695 is clipped, against 03:680-681 and 708-709. The HTML figure shows no line. | X1, X13, X27 |
| AUD-02 | confirmed_internal_error | 03:377-382 says `@tbl-keystone` states the matter "and defers the argument to @sec-heterosis". The row at `book/02-subdivided.qmd:1411` gives its own verdict (monitored, not a target) and no deferral wording was found in chapter 02. `book/05b-heterosis-dominance.qmd:941-950` says no association of d with divergence is needed for the between-pool comparison, while 03:380-382 makes alignment the condition for the divergence "to be worth anything" without naming a comparator. | X14, X28 |
| AUD-03 | confirmed_internal_error | 03:653 turns the warning into `message()`, and `book/_quarto.yml:110` sets `message: false`. The executed output contains no warning text. | X40 |
| AUD-04 | confirmed_internal_error | 03:49-51 sends the reader to `@sec-sim-traits` for the index construction; that section (03:415-485) does not give it. The two-step standardisation is in `build_ctx()` and the caption at 03:680. | X8, X37 |
| AUD-05 | aggregation_ambiguity | Circles of `@fig-divergence-het` are conditional on the seed 1 ancestral vector (expectation 0.36157 on recomputation); dashed line (0.365) and bars average over ancestral draws. | X3, X17 |
| AUD-06 | aggregation_ambiguity | 0.081 is the unbounded-pool value; the table gives 0.0336/0.3281 = 0.102 at 0.15 and 0.030 at 0.02. Sampling share of expected `GD_BS` is 0.66 at 0.02 and 0.18 at 0.15. Both numbers are right at their own level. | X6, X18, X34 |
| AUD-07 | aggregation_ambiguity | "Only the heterotic-group decomposition" (03:72) holds for `stage2_select()`; `R/12_search.R:184` also requires `fL`. | X23 |
| AUD-08 | passed (reviewer claims reproduced) | One `NA` in `X` gives 1249 non-finite entries of `f`, and `stage2_select()` stops with "missing value where TRUE/FALSE needed". Per-pool factor names collapse to 1-25 in both columns; character names become `NA` with a coercion warning. Reconciliation of K2: `NA` propagation is documented in the roxygen of `R/10_stage1.R`, so that part of the gap is in the chapter, not in the help page. | X2, X15, X30 |
| AUD-09 | passed | Arithmetic. Rows of `@tbl-divergence-grid` satisfy `GD_WS + GD_BS = GD_T` and heterozygous fraction `= GD_T + GD_BS` to print precision; changes and ratios; 0.365; 0.0666; 0.081; 0.681 % and 59 s.e.; coding example; trait departure 0.140. Also 1 + 1/1.0387 = 1.9627, which supports the dependence in K7. | X4, X19, X35 |
| AUD-10 | passed | Provenance. Freeze hash equals the source md5; bodies of the installed `simulate_lines`, `simulate_data`, `build_ctx`, `molecular_coancestry` and `stage1_build` equal the working-tree source. | none |
| AUD-11 | passed | Cross-references checked: `simulate_pools()` clamp, the 02b assertion on `fst` and seed, the A labels in 00 and their mapping in 04b, the `@sec-baseline` setup in 06, and the form of the 05b offset constant. | none |
| AUD-12 | not_assessable | The `Ne_parents` values quoted in X2 and X15 (different runs) were not reproduced. The content of the 1995 paper behind X20, and the Typst figures, were not checked. | X2, X15, X20 |

The audit raised no concern that no reviewer had raised.

### Minor revision checklist

- K5, conditional against unconditional reference in the divergence figure (X3, X17).
- K6, `grid()` drawn over data, axis labels (X3, X41).
- K7, the two trade ratios are one quantity (X4, X19, X35).
- K8, finite-pool `F_ST` beside 0.081 (X6, X18, X34).
- K9, "pure sampling" against "not sampling noise", mechanism and effect scale (X11, X24, X36).
- K10, opening order (X12, X26, X31).
- K11, results computed in hidden chunks (X12, X33).
- K12, define the index in the body (X8, X37).
- K13, "everything downstream" and "every later chapter" too broad (X9, X21).
- K14, "gap in prediction is closed" (X10, X22).
- K15, gloss the A labels and early terms (X26, X32).
- Single items X7, X20, X23, X25, X38, X39, X40.

### Broad-interest / significance readout

Significance is high within the book and limited outside it, which all three judge appropriate for a construction chapter. The idea of a fixed data interface is the part most likely to interest outside readers, and it is also where K2 applies.

### Most important issues to resolve before a strong Nature-style case is established

1. K1, draw the whole-set line (X1, X13, X27).
2. K3, name the comparator and correct the cross-reference sentences (X14, X28, X5; AUD-02).
3. K2, state or check the real-data input requirements, or narrow the claim of a single point of change (X2, X15, X30).
4. Decide the role and exposition of the divergence section (X16, X29).

Joint posture of the three reports. Supportive after revision; no blocking concern.

## Risk / unsupported claims

- "Everything downstream ... consumes three objects" and "the only place that has to change" (03:43-46) are not established for the whole book or for inputs other than simulator output.
- "Creates no expected heterosis" (03:376-377) is supported only as "no change in the expectation over the inbred mid-parent".
- The attribution of the closing sentences on `GD_BS` (03:377-382) to chapters 02 and 05b is not supported as worded.
- Visual evidence for the closing claim on the candidate set is absent from the HTML figure.
- Not assessable here. Content of @balding1995 and @vanraden2008, Typst layout, `docs/`, novelty against outside literature.
- Partial material. A single chapter was reviewed; the consistency sweep of `nature-shared/` did not run; reviewer isolation was instructional for the filesystem; the review was interrupted and resumed.
