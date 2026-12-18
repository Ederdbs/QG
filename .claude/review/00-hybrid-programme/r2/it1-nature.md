# 00-hybrid-programme, round 2, iteration 1, advisory referee (nature-reviewer)

## Review setup

- **Input scope** One chapter of a scientific book, `book/00-hybrid-programme.qmd` (Quarto source, 764 lines, source md5 `76536c84fe695e979393a22645f6d3ac`), branch `review-round2`.
- **Assessment boundary** This is a bounded review of a book chapter, not of a manuscript. The chapter defines concepts, restates assumptions, checks identities numerically and points forward for derivations. Nature criteria on original research apply only weakly, and no editorial decision is implied. Cited external works were not in the packet. The Typst PDF was not inspected. The chapter was not rendered.
- **Shared manuscript claim summary** The chapter places the preface's selection problem inside one cycle of a two-pool hybrid programme (stages S1 to S4, recycling, points of diversity loss) and fixes the population genetics that later chapters assume (gene diversity, IBD and IBS, coancestry, inbreeding and the quantities written F, drift and effective size), each with a numerical check.
- **Visible evidence base** Chapter source, frozen render (hash matches the source), the record of what chapters establish taken from `.claude/review/THREAD.md` with its "Owed" lists removed, and read-only access to `book/`, `R/`, `tests/` and `docs/` for verification.
- **Missing materials affecting confidence** Texts of the cited sources; the code of the external study behind `pipeline_loss_ledger.csv` (not in the repository).
- **Counts** 34 reviewer concerns (4 Major, 30 Minor, 0 Blocking), numbered 00-X1 to 00-X34, plus one audit-only finding, 00-X35. Concern numbers count reports, not distinct issues; overlaps are mapped in the synthesis.
- **Process and isolation** Three separate general-purpose subagents received the same packet and rules and differed only in the emphasis brief, fixed before launch (R1 technical soundness, R2 originality and significance, R3 readership and readability). Contexts were separate. The filesystem and the project instructions were shared, and separation of scratch directories rested on instruction only, so mutual blindness is guaranteed at the context level and not technically enforced on disk. No reviewer was given another report. The harness refused each reviewer's `report.md` write; the reports arrived as hand-back messages and were transcribed here by hand, so small transcription differences cannot be excluded. Delivery notes about the refused write were left out. The only intended addition is the 00-X number on each concern ID line.
- **Checks that did not run** The installed skill lacks `nature-shared/` (`core/consistency-sweep.md`), so the consistency sweep did not run. The domain-specific gates were not applied, since none of the listed domains covers this chapter.

---

## Reviewer 1

Emphasis: technical soundness and technical failings (equations, assumptions, code against prose, numbers, claim scope)

- **Overall assessment** The chapter is technically sound in its core. I re-executed all its chunks against the working tree and the printed numbers agree with `frozen-render.md`. The algebra I checked holds, namely @eq-hp-gd, the random-subset excess in group coancestry, $H_o = GD_T + GD_{BS}$ on the complete factorial, @eq-hp-ibs-ibd, @eq-hp-drift with the no-selfing recursion, and the dominance part of GCA. I found no Major concern. The defects are localised statements in the prose that are wrong, broader than the evidence, or looser than the definitions in the code and in later chapters. Four of them (R1-m1 to R1-m4) are statements of mathematical or genetic fact in a chapter whose job is to fix definitions, and they should be corrected.
- **Who would be interested in the results, and why** Hybrid breeders, quantitative geneticists coming from animal breeding, and statisticians or optimisation specialists who need the population genetics behind the selection problem. The chapter gathers the programme structure and the identities that later chapters use, and ties most of them to executable checks. As a book chapter it claims no new research result, so the Nature originality criterion applies only to the way the material is assembled.
- **Major strengths** Identities are asserted in code with tolerances or Monte Carlo standard errors (00-hybrid-programme.qmd:422-432, 505-506, 682-683). The drift simulation works on individuals, treats the pedigree as the replicate and uses a separate expectation for the no-selfing case (00-hybrid-programme.qmd:626-668). Scope limits are stated beside the numbers (00-hybrid-programme.qmd:162-171, 321-322, 449-450, 528-529). All `@sec`, `@eq`, `@tbl` and `@fig` targets used by the chapter exist in the book sources.

### Major Concerns

None identified from the supplied material.

### Minor Comments

**Concern ID** 00-X1 (R1-m1)
- **Severity** Minor
- **Axis** statistical-rigor
- **Affected element** Interpretation of the GCA tester-half correlation
- **Evidence pointer** 00-hybrid-programme.qmd:165-171
- **Issue** The text says a single draw of additive effects can lower the correlation "because" the realised additive part is not orthogonal to the difference between the two dominance parts. That is not the cause. On the chapter's own data I built an additive part $h = \delta u\,a$, realised exactly by a vector $a$, with zero covariance with $g_1 - g_2$ (about $10^{-18}$), for which the correlation falls from 0.859 to $-1$. Write $m = (g_1+g_2)/2$ and $e = (g_1-g_2)/2$. With $\mathrm{cov}(h,e)=0$ and equal variances of $g_1$ and $g_2$, the correlation is $(\mathrm{var}(m+h)-\mathrm{var}\,e)/(\mathrm{var}(m+h)+\mathrm{var}\,e)$, so it falls exactly when $\mathrm{var}\,h + 2\,\mathrm{cov}(h,m) < 0$. The conclusion that 0.859 is not a lower bound is correct. The "tends ... to raise" sentence also relies on the $a_k$ having mean zero, which is not stated.
- **Required correction** Attribute a lowering to a sufficiently negative realised covariance between the additive part and the common part $(g_1+g_2)/2$ of the two dominance parts, and state mean-zero additive effects for the tendency.

**Concern ID** 00-X2 (R1-m2)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Selfing as a route to inbred lines
- **Evidence pointer** 00-hybrid-programme.qmd:78-89
- **Issue** The paragraph computes $F^{(6)} = 0.9844$ and then states that "Either route delivers a line with no heterozygous locus". Under the series just given, selfing reaches $F=1$ only in the limit. A plant heterozygous at 100 independent loci has probability $(63/64)^{100} \approx 0.21$ of carrying no heterozygous locus after six selfings. The exact identities that rest on this fact ($GD_{WI}=0$, $F_{(ab)} = f^L_{ab}$) therefore hold for DH lines, and for selfed lines only under the idealisation in A2.
- **Required correction** Say that DH delivers complete homozygosity, that selfing approaches it, and that the book treats selfed lines as fixed (A2), with residual heterozygosity outside the identities.

**Concern ID** 00-X3 (R1-m3)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Relation between the two statistics written $F_{ST}$
- **Evidence pointer** 00-hybrid-programme.qmd:580-584; 08-pipeline-stages.qmd:186-193; 02-subdivided.qmd:419
- **Issue** "the second near twice the first" is stated without condition. With equal pool weights the ratio is $2 - F^{\text{btw}}_{ST} = 2/(1+F_{ST})$, in $[1,2]$, and it is near 2 only for small divergence. On this chapter's data $F_{ST}=0.102$, $F^{\text{btw}}_{ST}=0.186$ and the ratio is 1.81. At $F_{ST}=0.5$ it is 1.33. @sec-stages and @sec-subdivided both state the range, so the chapter is looser than the chapters it summarises.
- **Required correction** Give the ratio or its range and say that it approaches 2 only as divergence goes to zero.

**Concern ID** 00-X4 (R1-m4)
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Definition of $F_{hom}$
- **Evidence pointer** 00-hybrid-programme.qmd:572-576; 05-genomic-era.qmd:230-232; R/01_metrics.R:226
- **Issue** $F_{hom}$ is called "the proportional loss of expected heterozygosity against the same base", and the text adds that it "reads the $H_e$ of that pool". The code and @eq-era-fhom compute the mean over markers of the per-locus proportional loss, $1 - m^{-1}\sum_k H_{t,k}/H_{0,k}$, over markers polymorphic in the base. It is not a function of the pool's mean $H_e$ and differs from $1 - H_e(S)/H_e(\text{base})$. For the chapter's own `S_div` the two are $-0.0070$ and $-0.0047$. For the 60-hybrid truncation set on the same data they are 0.0427 and 0.0478. The chapter otherwise defines $H_e$ as a locus average, so a reader is likely to take the ratio of means.
- **Required correction** State "mean over polymorphic base markers of the per-locus proportional loss", computed from the merged pool frequencies, and not the loss of the pool's mean $H_e$.

**Concern ID** 00-X5 (R1-m5)
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Restatement of assumption A5
- **Evidence pointer** 00-hybrid-programme.qmd:29-42; 05-genomic-era.qmd:109-139
- **Issue** A5 is restated as "markers neutral and biallelic" with linkage equilibrium within pool. The A5 being restated says biallelic, states that "markers are neutral" is not asserted without qualification, and limits linkage equilibrium to the founding draw. Lines 37-42 recover much of the neutrality qualification, but the bullet still attributes to A5 something A5 declines to assume, and the founding-draw limit is lost.
- **Required correction** Align the bullet with A5, add "in the founding draw", and keep the local neutrality statement as a separate chapter-specific remark.

**Concern ID** 00-X6 (R1-m6)
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Description of selection at S3 and S4
- **Evidence pointer** 00-hybrid-programme.qmd:324-327; 00-hybrid-programme.qmd:189-191
- **Issue** "at S3 and S4 lines and hybrids are truncated on merit" is written as a property of the programme. The same chapter defines S4 as selection under a diversity budget and has just shown a non-truncation selection at S4. @sec-stages also treats a constrained route at S3. If the sentence describes only the cached simulation it does not say so, and my search of the ledger description in @sec-stages found no truncation rule recorded.
- **Required correction** Restrict the sentence to unconstrained practice or to a named simulation whose rule is documented.

**Concern ID** 00-X7 (R1-m7)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Summary of the stage-loss ledger
- **Evidence pointer** 00-hybrid-programme.qmd:327-333; 08-pipeline-stages.qmd:763-766 and 849-854
- **Issue** "where the largest share of the loss falls" implies one loss divided among stages. @sec-stages states that these are shares of a sum of proportional losses, each against its own re-based baseline, which do not add and are not parts of an end-to-end loss. The cached means (77.5 % at S2 for `UC only`; 35.5, 29.0 and 35.5 % with the diversity term) support the reported ordering, not the decomposition the wording suggests. The pointer to "its conditions" does not carry this one.
- **Required correction** Say "share of the summed stage losses, each measured against its own baseline", and that the study's code is not in the repository.

**Concern ID** 00-X8 (R1-m8)
- **Severity** Minor
- **Axis** mechanism-evidence
- **Affected element** Condition under which divergence adds to hybrid value
- **Evidence pointer** 00-hybrid-programme.qmd:72-75; 05b-heterosis-dominance.qmd:793-800
- **Issue** The sentence says divergence adds value "only where it falls on loci with dominance" and supports this with the invariance of expected heterosis under neutral divergence. Neutral divergence also falls on dominance loci. The invariance comes from compensation by the shared term, and a gain relative to neutrality needs divergence aligned with positive dominance effects, as @sec-heterosis-alignment explains. Dominance at a diverged locus is necessary, not sufficient.
- **Required correction** Separate the two conditions (positive dominance at the locus, and alignment beyond what drift gives).

**Concern ID** 00-X9 (R1-m9)
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** $s_i = (1+F_i)/2$
- **Evidence pointer** 00-hybrid-programme.qmd:530-533; 00-hybrid-programme.qmd:540-543
- **Issue** $s_i = f_{ii}$ is an identity-in-state quantity, but $F_i$ is referred to @sec-hp-inbreeding, which defines it first as an identity-by-descent probability and only then gives the molecular counterpart. The identity asserted at line 556 is for the molecular $F_i$. "identical" at line 531 does not say which identity is meant.
- **Required correction** Write "identical in state" and "molecular $F_i$".

**Concern ID** 00-X10 (R1-m10)
- **Severity** Minor
- **Axis** figures-and-tables
- **Affected element** Caption of @fig-hp-cycle
- **Evidence pointer** 00-hybrid-programme.qmd:225; 00-hybrid-programme.qmd:198
- **Issue** The caption says grey marks "the stages that act on A x B crosses". One of the two grey boxes is testing in cross, which the text says is not a stage.
- **Required correction** Write "grey for the steps that act on A x B crosses (testing in cross and S4)".

**Concern ID** 00-X11 (R1-m11)
- **Severity** Minor
- **Axis** reproducibility
- **Affected element** Citations declared unverified in the running text
- **Evidence pointer** 00-hybrid-programme.qmd:104-106; 00-hybrid-programme.qmd:210-213
- **Issue** The attribution of Design II to comstock1948 is marked as not verified, and comstock1949 is cited for title and existence only. The disclosure is honest, but a published chapter should not leave a source claim open.
- **Required correction** Verify the sources or remove the attributions.

- **Technical failings that need to be addressed before the case is established** No concern is Major or blocking, so none prevents the central case. R1-m1, R1-m2, R1-m3 and R1-m4 are the corrections of fact or definition I would require before approval.
- **Assessment against Nature-style criteria**
  - Originality. Limited and not claimed, as is proper for an introductory chapter. The Nature novelty test does not apply to standard population genetics.
  - Scientific importance. Useful within the book, since later chapters lean on these definitions and identities.
  - Interdisciplinary readership. Plausible across breeding, genetics and optimisation. The animal-breeding contrast (00-hybrid-programme.qmd:712-735) helps that reader.
  - Technical soundness. Good. The equations and numbers I checked hold. The faults are in the surrounding prose (R1-m1 to R1-m9).
  - Readability for nonspecialists. Dense. $\theta_S$ and $GD_S$ are used at lines 275-281, and $GD_{BS}$ at 342-343, before their definitions in the second half. The forward pointers are declared, but the qualifications are heavy for a first chapter.
- **Recommendation posture** Supportive of the chapter subject to localised corrections. This is a referee view and not an editorial decision.
- **What was verified and how**
  - All R chunks were purled and re-run from my scratch directory with `pkgload::load_all` on the working tree. The GCA correlation, subset gene diversities, heterozygosity values, IBS-IBD values and drift table agree with the frozen render.
  - Read `R/00_data.R`, `R/13_dominance.R` and the relevant functions of `R/01_metrics.R` and `R/14_cycles.R` against the prose.
  - Checked by hand the random-subset formula, the $H_o$ identity (numerically it fails on selected subsets, consistent with the chapter's restriction), @eq-hp-drift, the coancestry recursion and the selfing series.
  - Numerical checks for R1-m1, R1-m3 and R1-m4 in scratch scripts.
  - The cached cycle files (trajectory, selector, maxuse, injection) show final $GD_{BS}$ above initial in every run they hold. Live runs inside 11b were not re-executed. Ledger shares were recomputed from `pipeline_loss_ledger.csv`.
  - Viewed the HTML figure under `docs/`. The rest of the rendered HTML and the PDF were not reviewed.
  - Not assessable from the supplied material. What the external sources say, including the numbers attributed to kadoumi2025, the report attributed to vanheerwaarden2012, the equation number in caballero2002 and the textbook and historical attributions.

---

## Reviewer 2

Emphasis: originality and scientific importance, as they apply to a book chapter (what it establishes, whether claims, attributions and generality are supported and moderated)

- **Overall assessment** This is an introductory chapter that places the book's selection problem inside a two-pool hybrid cycle and defines the population genetics used later. It does not claim to be original research, so the Nature originality criterion applies only weakly. The contribution is synthesis, shared vocabulary, a clear separation of the several quantities written with the letter F, and executable checks of the identities. The algebra and the printed numbers that I tested hold. The weaker part is the framing. The link from the S4 diversity budget to later cycles belongs to one of the recycling rules in the book, the worked case on diversity loss never shows a loss under merit selection, and a few statements are more general than the sources inside the book allow. None of this blocks the definitions.
- **Who would be interested in the results, and why** Plant breeders and graduate students entering hybrid quantitative genetics, who need to know which stage of a cycle the optimisation problem addresses. Readers coming from animal breeding, who get a short account of why inbred parents, pool subdivision and crosses as candidates change what is measured.
- **Major strengths**
  - The random-subset bias is stated as an exact formula and checked against sampling (book/00-hybrid-programme.qmd:274-318). The comparison against random subsets of equal size is well motivated.
  - The three drift schemes are simulated on individuals, with the pedigree as the replicate and an expected value derived separately for the case without selfing (book/00-hybrid-programme.qmd:619-698).
  - The disambiguation of F, F_drift, F_hom, F_ST and F_BN (book/00-hybrid-programme.qmd:538-588) is useful to a wide audience.
  - Several limits are stated openly, including one seed and one dominance draw for the combining ability example, and no argument for divergence under selection (book/00-hybrid-programme.qmd:161-171, 335-343).

### Major Concerns

**Concern ID** 00-X12 (R2-M1)
- **Severity** Major
- **Blocking** No
- **Axis** claim-moderation
- **Claim pointer** One cycle of the programme returns the parent lines of the hybrids selected at S4 to their pools, so the budget alpha_max set at S4 acts on within-pool diversity in the next cycle.
- **Evidence pointer** book/00-hybrid-programme.qmd:200-202, 215-221, 225; book/04c-alphasimr-pipeline.qmd:1843-1845, 1862-1864
- **Concern** The chapter describes two recycling rules without separating them. Lines 200-213 recycle the lines that prove themselves in cross, and relate this to tester-based reciprocal recurrent selection. Lines 215-218 and the figure recycle the parents of the selected commercial hybrids in proportion to use. The second is introduced as "the book's model", but the book also runs the first. In Step 8 of the AlphaSimR chapter, elites are chosen on mean testcross phenotype and recombined, and the commercial factorial is formed only from the elites of the last cycle. Under that rule the choice made among commercial hybrids does not found any later pool. The figure caption presents the S4 route, including loss "through line usage, in the next cycle's pools", with no statement that it is one modelling choice.
- **Why it matters** This chapter exists to say what the preface's problem is part of. The preface justifies paying for the budget by what it leaves for later cycles (book/index.qmd:127). That justification follows from an S4 constraint only when recycling is driven by S4 usage. A reader could conclude that constraining the commercial hybrid set protects the germplasm in any hybrid programme.
- **Resolution test** In the Recycling text and in the caption, name both rules, state that the S4 budget reaches the next cycle under the usage-driven rule implemented by `run_cycles()` and not under the testcross-driven rule, and say that under the latter a diversity constraint would have to act at the recycling choice. No new simulation is needed.

**Concern ID** 00-X13 (R2-M2)
- **Severity** Major
- **Blocking** No
- **Axis** novelty-significance
- **Claim pointer** The passage "Where diversity can be lost" establishes where in the cycle diversity is lost, with S4 as the worked case.
- **Evidence pointer** book/00-hybrid-programme.qmd:269-322
- **Concern** The only selected subset measured at S4 is the diversity-only greedy (`w = 0`), which gains gene diversity over the candidate set. No selection on the index appears. The interpretation says a loss is guaranteed only in expectation under sampling and that selection can move a subset either way. Both are true, but the chapter never shows the direction that makes the book's problem matter. The evidence offered for loss under selection is a later cached ledger (lines 327-333). I ran `sel_truncation(ctx, 20)` on the chapter's own data. Gene diversity was 0.2859, a loss of 0.109 relative to the mean of 2000 random 20-subsets (seed 5), and none of those subsets was lower.
- **Why it matters** The importance of a diversity budget is asserted by structure and not demonstrated at the point where the problem is introduced. A nonspecialist may leave with the impression that S4 selection is as likely to gain diversity as to lose it.
- **Resolution test** Add the truncation set to the `hp-subset-gd` chunk, report its alpha against the random-subset reference with the same one-seed limits, and let the interpretation contrast it with the diversity greedy.

### Minor Comments

**Concern ID** 00-X14 (R2-m1)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Dependence of GCA on the tester set
- **Evidence pointer** book/00-hybrid-programme.qmd:126-128, 159-161; book/05b-heterosis-dominance.qmd:975-976; book/01-coancestry.qmd:42
- **Issue** "Without dominance (d_k = 0) the GCA of a line is the same against every tester set" holds only without epistasis. With an additive by additive term between two loci, the contrast between lines depends on the tester frequency at the interacting locus even when all d_k are zero. The heterosis chapter states "no epistasis" for this formula and this chapter does not, and its A1 to A8 list does not contain it.
- **Required correction** State the no-epistasis condition where the formula and the d_k = 0 claim are made.

**Concern ID** 00-X15 (R2-m2)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Relation between the two statistics written F_ST
- **Evidence pointer** book/00-hybrid-programme.qmd:581-584; book/08-pipeline-stages.qmd:150, 200
- **Issue** "The second near twice the first" is true only at weak divergence. For two pools of equal weight the ratio equals 2 minus the between-referenced statistic, as the stages chapter asserts ("up to a factor of two", falling from 1.96 to 1.59 in its table). On full factorials simulated with the book's settings I obtained ratios of 1.91, 1.81, 1.57, 1.29 and 1.10 at F_BN of 0.05, 0.15, 0.4, 0.7 and 0.9 (one draw each). At fixed opposite alleles both statistics equal 1.
- **Required correction** Replace with "between one and two times the first, near two at weak divergence" or give the exact relation.

**Concern ID** 00-X16 (R2-m3)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Restatement of assumption A5 and of neutrality
- **Evidence pointer** book/00-hybrid-programme.qmd:29-33, 37-42; book/05-genomic-era.qmd:109-139
- **Issue** The restated A5 asserts "markers neutral" and linkage equilibrium within pool. The declaring section's A5 headline says only that markers are biallelic and coded 0/0.5/1, states that "markers are neutral" is not made without qualification, and limits linkage equilibrium to the founding draw because recycled lines share ancestors. Lines 37-42 repair part of this on neutrality, but the list is presented as a restatement and the founding-draw limit is lost, in a chapter that describes recycling.
- **Required correction** Restate A5 as declared, then add the chapter's local neutrality condition separately.

**Concern ID** 00-X17 (R2-m4)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Inbred parents obtained by selfing
- **Evidence pointer** book/00-hybrid-programme.qmd:80-89
- **Issue** "Either route delivers a line with no heterozygous locus" follows a derivation that gives F = 0.9844 after six generations of selfing, which leaves 1.6 % of the initial heterozygosity in expectation. Finite selfing approaches the state that A2 assumes and does not guarantee it.
- **Required correction** Say that a doubled haploid delivers it directly and that the book assumes selfing has been carried to fixation (A2).

**Concern ID** 00-X18 (R2-m5)
- **Severity** Minor
- **Axis** reproducibility
- **Affected element** Summary of the stage loss ledger
- **Evidence pointer** book/00-hybrid-programme.qmd:327-333; book/08-pipeline-stages.qmd:742-756, 850-853
- **Issue** The text calls it "the end-to-end simulation" and speaks of "the largest share of the loss". The source section states that the file comes from an external study whose code is not in the repository and cannot be regenerated, that the study's description of its scale cannot be checked, and that each share is a share of a sum of re-based losses which do not add, not of an end-to-end loss. "Read from a cached table" does not convey this. My recomputation of the CSV means over 8 pools agrees with the qualitative pattern (S2, S3, S4 shares of 77.5, 2.5 and 20.0 % without the diversity term and 35.5, 29.0 and 35.5 % with it).
- **Required correction** Say that the study is external and not reproducible here, and that the shares are of summed re-based stage losses.

**Concern ID** 00-X19 (R2-m6)
- **Severity** Minor
- **Axis** causal-vs-correlative
- **Affected element** Account of the commercial dent maize programme
- **Evidence pointer** book/00-hybrid-programme.qmd:345-362; book/11-plant-literature.qmd:375-386, 391-396; book/08-pipeline-stages.qmd:307-312
- **Issue** The literature chapter reports that eras 0 to 2 hold only the inbreds that fed the modern programme, a survivor sample with a bias of uncertain size and direction, and that the authors call the changes "not critical". It also says that this chapter gives "the same numbers with their limits", but the survivor sample is absent here, although it bears on comparing F_ST and Hamming distance across eras. The form of F_ST behind 0.178 and 0.223 is not named, although line 583 warns against reading one form against the other. "The quantity nearest the product" rests on a between-group mean that, as described, is not restricted to commercial hybrids. What the paper itself states is not assessable from the supplied material.
- **Required correction** Add the survivor-sample limit and the authors' own assessment of magnitude, name the F_ST estimator if known, and describe the distance as the mean heterozygosity of between-group crosses.

**Concern ID** 00-X20 (R2-m7)
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Attributions carrying unverified notes
- **Evidence pointer** book/00-hybrid-programme.qmd:105-107, 211-213
- **Issue** The reader is told that the Design II attribution was "not verified for this book" and that a 1949 paper is cited "for its title and existence only". A textbook attribution should be supported or left out. These notes read as internal review records and leave the reader unable to rely on either citation.
- **Required correction** Verify the two sources and state the attribution plainly, or remove it and keep only what is supported.

**Concern ID** 00-X21 (R2-m8)
- **Severity** Minor
- **Axis** novelty-significance
- **Affected element** Positioning of the framework against prior work
- **Evidence pointer** book/00-hybrid-programme.qmd:173-179, 714-718
- **Issue** That "most theory for managing diversity under selection" was developed for randomly mating, non-inbred populations is a quantitative statement about a literature, supported by two examples. The S1 to S4 staging is introduced by reference to a later chapter, with no statement of whether it is the book's working convention or an established scheme. A reader cannot tell what is inherited and what is the book's own framing.
- **Required correction** Replace "most theory" with a bounded statement (for example, the optimal-contribution theory the book builds on) and say whether the four stages are the book's convention.

- **Technical failings that need to be addressed before the case is established** R2-M1 and R2-M2 for the framing of why an S4 budget matters. R2-m1 to R2-m4 for statements that are more general than, or inconsistent with, what the chapter or the book itself supports. None is blocking.
- **Assessment against Nature-style criteria**
  - Originality. Largely not applicable to a defining chapter, and no novelty is claimed. The value lies in synthesis and disambiguation. The origin of the staging should be stated (R2-m8).
  - Scientific importance. High as the entry point of the book. The case for the S4 budget is incomplete (R2-M1, R2-M2).
  - Interdisciplinary readership. The animal-breeding contrast and the F glossary serve readers from neighbouring fields.
  - Technical soundness. The core identities and printed values are consistent. Localized generality errors remain (R2-m1, R2-m2, R2-m4).
  - Readability for nonspecialists. Definitions are careful, but the chapter is dense, uses many forward pointers, and the combining ability and literature paragraphs carry so many qualifications that the main point is hard to extract. The notes in R2-m7 add to this.
- **Recommendation posture** Supportive of the chapter's definitions and numerical checks. Revision of the framing and of the scoped statements is advised before the account of why and where diversity is at stake is considered established. This is not an editorial decision.
- **What was verified and how**
  - Chapter read in full. Key printed values checked against `frozen-render.md`. Thread record used only as a record.
  - Algebra by hand. Random-subset difference (1/n - 1/N)(f_d - f_o), the GCA average effect a + d(1 - 2p_B), H_o = GD_T + GD_BS on the complete factorial, the IBS expectations (0.7264, 0.6352), the drift expectations (0.5987, 0.3487), the F_ST ratio identity.
  - R run from my scratch directory (`check.R`) with the teaching configuration rebuilt through `pkgload`. F_ST ratios across F_BN, truncation loss at S4, and H_o against GD_T + GD_BS on a selected subset (0.3724 against 0.3662, consistent with the stated restriction to the complete factorial). The statement that added additive effects tend to raise the tester-half correlation but can lower it on one draw is supported (4000 draws of zero-mean normal a_k at each of four scales, mean correlation 0.861 to 0.985 against 0.859, with 0.35 of draws below 0.859 at the smallest scale).
  - Cached data. `GD_BS` ends above its starting value in all 15 trajectory runs (one is not monotone) and in all 29 runs of the selector, injection and usage-cap files, consistent with line 342. Ledger shares recomputed from `pipeline_loss_ledger.csv`.
  - Cross-chapter statements checked by search and reading of the cited passages in the preface and chapters 01, 04c, 05, 05b, 08, 11 and 11b.
  - Not assessable. What the cited external works state (Falconer and Mackay, Sprague and Tatum, Griffing, Comstock and coauthors, Hull, Eding and Meuwissen, Cockerham, Wright, Kadoumi and coauthors, van Heerwaarden and coauthors, Meuwissen and coauthors). Rendered figure appearance was not inspected.

---

## Reviewer 3

Emphasis: interdisciplinary readership and readability for nonspecialists (order of definitions, undefined terms and symbols, figure and tables, logical flow)

Pointers of the form `00:n` refer to `book/00-hybrid-programme.qmd`, `04e:n` to `book/04e-mating-design.qmd` and `index:n` to `book/index.qmd`.

- **Overall assessment** This is a bounded review of an introductory book chapter. The chapter is carefully scoped and states the conditions of most of its results, and the numerical claims I rechecked agree with the text. Its weakness lies in the path a newcomer must take. The first half relies on population genetics that the second half defines, and the first worked example rests on a genetic model that the chapter never states. The preface sends exactly these readers here (index:148-149). I found no error that overturns a central identity. I found a few localized inaccuracies in notation and wording.
- **Who would be interested in the results, and why** Plant breeders get one map of a two-pool hybrid cycle that locates where diversity can be lost. Quantitative geneticists get a compact separation of the quantities that share the letter F and of the two levels of drift. Readers from optimisation or statistics get the biological setting of the selection problem. This last group is the least served by the present order of definitions.
- **Major strengths**
  1. The distinction between loss against the candidate set and loss against random subsets is derived, measured and then used to motivate α (00:270-322). It is the clearest passage for a nonspecialist.
  2. Assumptions and limits travel with results (00:162-164, 00:321-322, 00:527-528).
  3. @tbl-hp-stages and the text separate the biological stages from the package stages and the trial stages (00:173-198).
  4. The cycle figure is legible, uses a consistent pool colour scheme and has a caption and alt text.
  5. The warnings about F_ST, F_BN, F_drift and F_hom (00:564-588) and about N_s (00:704-710) prevent common confusions.

### Major Concerns

**Concern ID** 00-X22 (R3-M1)
- **Severity** Major
- **Blocking** No
- **Axis** writing-clarity (readability for nonspecialists, order of definitions)
- **Claim pointer** The chapter presents itself as the place where each concept the later chapters assume is defined (00:11-15).
- **Evidence pointer** 00:18-42, 00:79-82, 00:274-280, 00:335, 00:346-352; definitions at 00:389-399, 00:460, 00:534-536, 00:540, 00:578, 00:594
- **Concern** Before the programme has been described, the reader meets a list of eight assumptions taken from a later chapter, using "allogamous", "doubled-haploid", "linkage equilibrium", "frequency base frozen" and the file name `_common.R` (00:18-35). A paragraph about neutrality in examples not yet seen follows (00:37-42). The first half then uses the inbreeding coefficient and identity by descent (00:79-82, defined at 00:540 and 00:454), coancestry and self-coancestry (00:274-280, defined at 00:460 and 00:530), drift (00:335, defined at 00:594), F_ST (00:346, defined at 00:578) and H_e (00:352, defined at 00:389-399). A pointer is given for θ_S and GD_BS (00:276, 00:341-342), but none to the definition of F, IBD, drift, F_ST or H_e at these uses. About a quarter of the source lines (196 of 764) are R code, and the first chunk assigns `f` and `fL` before coancestry exists for the reader.
- **Why it matters** A reader new to the field is unlikely to follow the programme half on a first pass, although this chapter is the designated entry point.
- **Resolution test** Either place the minimal definitions before the programme half, or give every first use a one-line gloss and a forward pointer. Move the A1 to A8 list after the programme description, or into a table that glosses each term. A reader should be able to read the chapter top to bottom without meeting an undefined and unpointed quantity.

**Concern ID** 00-X23 (R3-M2)
- **Severity** Major
- **Blocking** No
- **Axis** writing-clarity (undefined terms and symbols in a central illustration)
- **Claim pointer** Under dominance, general combining ability is a property of a line against a tester pool (00:157-161).
- **Evidence pointer** 00:39-40, 00:73-75, 00:120-132, 00:136-151, 00:161-171; `book/90-notation.qmd:710`
- **Concern** "Heterosis" and "dominance" are used and never defined in the chapter (00:73-75, 00:204-205). The mid-parent definition sits in an appendix. The symbols a_k and d_k are only named as "the additive effect and the dominance effect" (00:124-125), with no genotypic value model that says what either measures. "Average effect of substitution" (00:123-124) is not explained. δu_ik is "centred" without saying on which mean (00:126). The prose after the chunk speaks of "the row effect of the factorial" (00:154) without saying that the quantity in the factorial is heterosis, which is visible only in the code (00:142-146). The closing argument on why adding a_k may raise or lower the correlation (00:163-171) compresses several statistical ideas into three sentences that a nonspecialist is unlikely to reconstruct.
- **Why it matters** This is the first combining-ability result of the book and it carries the idea that the tester pool conditions the value of a line. A nonspecialist can read the correlation of 0.859 but cannot tell what was computed.
- **Resolution test** Add a short statement of the one-locus model (the genotypic value in terms of u, v, a_k and d_k, as in 04e:272-273), define heterosis and dominance at first use, write δu_ik as u_ik minus a named mean, name the response of the factorial, and either simplify the additive-effect remark or move it to @sec-heterosis.

### Minor Comments

**Concern ID** 00-X24 (R3-m1)
- **Severity** Minor
- **Axis** technical soundness, notation
- **Affected element** GCA formula and the frequencies it uses
- **Evidence pointer** 00:120-132, 00:368-369, 00:136-146; 04e:266-282
- **Issue** The text says that @sec-mating-estimation writes the GCA with p_Bk, and 00:368-369 defines p_Bk as the frequency among the lines of pool B. The cited equation uses the mean over the candidate lines of the factorial, and that chapter states that substituting the pool frequencies breaks the identity (04e:268-282). In the example the testers are halves of pool B, and `heterosis_gca_sca()` uses the frequencies of each half. With the frequencies of all of pool B the formula would give one GCA for both halves, which conflicts with the result shown. I confirmed that the tester-set frequencies reproduce `g1` exactly, while whole-pool frequencies differ from it by up to 3.00 (s.d. of `g1` 5.90).
- **Required correction** Use a distinct symbol for the tester-set frequency (or define p_Bk here as the frequency among the testers used) and report the 04e equation as it is written.

**Concern ID** 00-X25 (R3-m2)
- **Severity** Minor
- **Axis** writing-clarity, definitions
- **Affected element** GD_BS and the partition
- **Evidence pointer** 00:401-406, 00:440-447, 00:578-579
- **Issue** GD_BS carries H_o = GD_T + GD_BS, the F_ST definition and the drift argument, yet the chapter describes it only in words (diversity "between pools") and gives no expression. The reader cannot check by hand an identity the chapter calls exact. For two equally weighted pools it is the mean over markers of (p_Ak - p_Bk)^2 / 2, which I verified gives 0.0336 at the teaching scale.
- **Required correction** State that expression (with its weighting condition) or the coancestry form, next to @eq-hp-gd.

**Concern ID** 00-X26 (R3-m3)
- **Severity** Minor
- **Axis** technical soundness
- **Affected element** Hardy-Weinberg paragraph
- **Evidence pointer** 00:380-385, 00:408-410
- **Issue** "Neither of the two sets a hybrid programme measures is in those proportions" is too strong for the hybrid set. In a complete A x B factorial, a locus with p_A = p_B = p has genotype frequencies p^2, 2pq and q^2 exactly. A book-data locus with p = 0.4 in both pools gives 0.36, 0.48 and 0.16. For the complete factorial the departure comes from the frequency difference between pools. The argument offered (every pair takes one allele from each pool) does not by itself imply a departure.
- **Required correction** Say that the complete hybrid factorial departs from Hardy-Weinberg proportions where the pool frequencies differ, with an excess of heterozygotes.

**Concern ID** 00-X27 (R3-m4)
- **Severity** Minor
- **Axis** writing-clarity and technical precision
- **Affected element** The two statistics written F_ST
- **Evidence pointer** 00:580-584
- **Issue** The sentence "@sec-stages writes that form F_ST ... and separates from it ..." is hard to parse. "The second near twice the first" holds only at weak divergence. For two equally weighted pools the ratio equals 2 minus F_ST^btw. At the teaching scale it is 1.81 (0.186 against 0.102).
- **Required correction** Split the sentence, display both formulas and state the ratio with its condition.

**Concern ID** 00-X28 (R3-m5)
- **Severity** Minor
- **Axis** readability, reproducibility of the argument
- **Affected element** Relations written out only in code
- **Evidence pointer** 00:557-559 against 00:729-731; 00:631-633 and 00:665-672; `book/_quarto.yml` (`code-fold: true`)
- **Issue** The formula behind the line-usage identity (θ_S = w' f^L w) appears in this chapter only inside a chunk. The prose later speaks of "a quadratic form" without writing it. The expected value for the no-selfing scheme comes from a recursion that exists only as a code comment and code, and its symbols c_t and within_t appear nowhere in the text. HTML readers see the code folded. "The copy counts 2n and n are not supplied" (00:628-629) is also unclear.
- **Required correction** Write both relations as displayed equations with their symbols, and rephrase the copy-count sentence (for example, that the simulation does not impose these counts).

**Concern ID** 00-X29 (R3-m6)
- **Severity** Minor
- **Axis** logical flow
- **Affected element** Drift and germplasm paragraphs
- **Evidence pointer** 00:335, 00:345-362
- **Issue** "Between the pools the movement under drift is the opposite" has no clear antecedent after a paragraph about stagewise selection. "The within-group decline" and "the main germplasm-wide loss" (00:351-353) refer to a decline and a quantity not yet introduced. The F_ST reported from @kadoumi2025 is not identified as either of the two forms that 00:580-584 says must never be read against each other. The final sentence about a "pool-wide statistic" does not follow clearly from the evidence just given, and its sense of "pool" is not stated.
- **Required correction** Open each paragraph with its question, name the quantity that declined, state which F_ST estimator the source uses or that it was not established, and link or remove the last sentence.

**Concern ID** 00-X30 (R3-m7)
- **Severity** Minor
- **Axis** figures and tables
- **Affected element** @tbl-hp-stages
- **Evidence pointer** 00:180-187
- **Issue** The column "What is selected" holds "conserving the heterotic groups" for S1, which names no selected unit, and "hybrid mining" for S4, which is a stage name that the table does not explain.
- **Required correction** Rename the column to the activity, or give the selected unit for each stage (for S4, single-cross hybrids).

**Concern ID** 00-X31 (R3-m8)
- **Severity** Minor
- **Axis** figures and tables
- **Affected element** @fig-hp-cycle
- **Evidence pointer** 00:225-226, 00:198, 00:265
- **Issue** In the rendered figure the two recycling triangles sit beside the S1 boxes (above pool A, below pool B), in the same style that marks S2 and S3, so S1 can be read as a loss step. The alt text places the triangles "above" the recycling arrows, but the pool A triangle lies below its dashed line. The caption calls grey "the stages that act on A x B crosses", while one grey box is the trial step that 00:198 says is not a stage.
- **Required correction** Move the triangles onto the dashed arrows away from the S1 boxes, align the alt text, and write "steps" for the grey boxes.

**Concern ID** 00-X32 (R3-m9)
- **Severity** Minor
- **Axis** readability and scholarly presentation
- **Affected element** Verification notes in reader text
- **Evidence pointer** 00:105, 00:212-213, 00:359-361
- **Issue** Notes such as "an attribution not verified for this book" and "cited here for its title and existence only" interrupt the exposition and leave a newcomer unsure what to believe. The remark about the publication window of another chapter's corpus has no evident use here.
- **Required correction** Verify the attributions or drop the claims. Move any remaining provenance note to a footnote or appendix and delete the corpus-window sentence.

**Concern ID** 00-X33 (R3-m10)
- **Severity** Minor
- **Axis** interdisciplinary readership, importance
- **Affected element** Motivation of the chapter
- **Evidence pointer** 00:8-11, 00:269-272, 00:746; index:10-11
- **Issue** The chapter shows where diversity can be lost but does not say why the loss matters for later gain. Response to selection appears only as a question in the reading map. The preface gives one sentence.
- **Required correction** Add two or three sentences linking within-pool gene diversity to the variance available to later cycles, with a pointer to @sec-response, and between-pool divergence to heterosis under its stated condition.

**Concern ID** 00-X34 (R3-m11)
- **Severity** Minor
- **Axis** writing-clarity, terms and symbols
- **Affected element** Jargon and symbol consistency
- **Evidence pointer** 00:22, 00:31, 00:283, 00:328-330, 00:367-370, 00:395-399, 00:572, 00:600-606, 00:700-701, 00:714
- **Issue** "Allogamous", "linkage equilibrium", "greedy", "ledger", "usefulness criterion", "plug-in", "homozygosity-lens", "arms" and "optimal contributions" are used with little or no gloss. p_k (frequency in a stated set), p̄_k (called a group mean, then the frequency in S) and p_k under @eq-hp-drift name closely related things without a stated rule. H_t is called an expected heterozygosity and then placed inside an expectation, so "expected" has two meanings.
- **Required correction** Gloss or replace the terms, state one rule for the bar, and call H_t the gene diversity of the realised set at generation t.

- **Technical failings that need to be addressed before the case is established** No failing blocks a central point. R3-m1, R3-m3 and R3-m4 are inaccuracies of statement that should be corrected. R3-M1 and R3-M2 should be resolved for the chapter to serve the readers it is meant for.
- **Assessment against Nature-style criteria**
  - Originality. The research criterion does not apply to an introductory book chapter. Its contribution is the assembly of programme structure and assumed theory with numerical checks, which is useful.
  - Scientific importance. The framing of diversity loss against same-size random subsets and the separation of diversity levels are important for the book's argument. The chapter should say why the loss matters (R3-m10).
  - Interdisciplinary readership. Relevant to breeders, geneticists and optimisation readers. Access for the last group is limited by R3-M1 and R3-M2.
  - Technical soundness. Good within what I checked. Localized corrections in R3-m1, R3-m3 and R3-m4.
  - Readability for nonspecialists. The main area needing work (R3-M1, R3-M2, R3-m5, R3-m6, R3-m11).
- **Recommendation posture** Technically credible as far as checked, with substantive but non-blocking revision needed for accessibility. I make no editorial decision.
- **What was verified and how**
  - Read the chapter source, the frozen render, the preface, the notation appendix, the thread record entry for this chapter, and the passages of 04e, 05b and 11 that bear on specific statements. Viewed the rendered figure PNG.
  - Ran R from my scratch directory. GD_T 0.3281 and GD_BS 0.0336 reproduced. The two-pool GD_BS expression matched. The F_ST ratio equalled 2 minus F_ST^btw (1.814). The tester-frequency and Hardy-Weinberg checks in R3-m1 and R3-m3 came out as described.
  - The cached ledger supports 00:327-331 (mean shares for S2, S3 and S4 of 77.5, 2.5 and 20.0 % under the usefulness criterion alone, and 35.5, 29.0 and 35.5 % with the diversity term).
  - In the four cached cycle tables (trajectory, maxuse, selector, injection) GD_BS ends above its start in all 44 runs, with decreases between some cycles. "Rises" at 00:342 holds as a net change.
  - Checked by hand the random-subset bias expression, the 2.33 % change at 00:348 and the drift scheme copy counts at 00:619-625.
  - The rendered HTML showed no unresolved-reference marker, and the download script exists.
  - Not assessable from the supplied material are the statements attributed to external sources (including @kadoumi2025, @vanheerwaarden2012, the @falconer1996 chapter numbers and the historical attributions). I did not rerun the chapter's Monte Carlo chunks, render the book or inspect the PDF layout.

---

## Cross-review synthesis (post-review; not shown to reviewers)

Written after the three reports were frozen. Consensus means at least two reports raised the same underlying issue.

### Consensus strengths

- Identities and Monte Carlo agreements are checked in code, with tolerances or standard errors (R1, R2 on the drift design and the subset formula).
- Limits are stated beside the results (R1, R2, R3).
- The separation of the quantities written with the letter F (R2, R3) and the animal-breeding contrast (R1, R2).
- The comparison of a selected set against random subsets of the same size (R2, R3).

### Consensus blocking concerns

None. No report marked any concern as blocking.

### Other consensus major concerns

None. Each of the four Major concerns (00-X12, 00-X13, 00-X22, 00-X23) comes from a single report.

### Where emphasis differs across reviewers

- R1 found no Major concern and concentrates on statements of fact or definition. Its single-report items with most weight are 00-X1 (the stated cause of a lowered correlation is wrong), 00-X4 ($F_{hom}$ is a mean of per-locus ratios, not a ratio of means) and 00-X8 (dominance is necessary, not sufficient, for divergence to pay).
- R2 questions the framing. 00-X12 (the S4 budget reaches the next cycle only under the usage-driven recycling rule; `04c` recycles on testcross merit) and 00-X13 (the worked case shows no loss under merit selection; truncation on the same data gives GD 0.2859). The audit reproduced the 0.2859 and a loss of 0.109 against 200 random subsets (seed 5).
- R3 questions access for newcomers (00-X22, 00-X23) and is the only report to raise the GCA frequency notation (00-X24, see AUD-01) and the Hardy-Weinberg overstatement (00-X26). The algebra of 00-X26 holds, since a complete factorial has genotype frequencies $p_A p_B$, $p_A q_B + q_A p_B$, $q_A q_B$, which are Hardy-Weinberg proportions when $p_A = p_B$.

### Forensic consistency findings

Separate editorial pass by the compiling referee, run after freezing. These are not reviewer consensus and no report was edited because of them.

**AUD-01** `confirmed_internal_error`
- Location 00:120-125 and 00:368-369 against 04e:264-282.
- Claim The mating chapter writes the GCA of a pool-A line as $\sum_k [a_k + d_k(1 - 2p_{Bk})]\,\delta u_{ik}$, evaluated at "pool B's frequencies".
- Result `04e` writes the formula with $\bar v_k$, the mean over the candidate lines of the factorial, "not over the pool", and says pool frequencies make the two sides differ. Recomputation on the chapter's data confirms it. Each tester half's own frequencies reproduce its GCA exactly (maximum difference 0), the other half's differ by up to 5.76, and whole-pool-B frequencies differ by up to 3.00 and 2.77. With $p_{Bk}$ as defined at 00:368-369 the two halves would share one GCA, against the reported correlation of 0.859.
- Note `05b:975-978` uses the same $p_{Bk}$ wording while citing the same section; check it with the fix.
- Resolution test State the formula with the tester-set mean, or define $p_{Bk}$ at this place as the frequency among the testers used.
- Reviewer overlap 00-X24 only (rated Minor by R3). Not raised by R1 or R2.

**AUD-02** `aggregation_ambiguity`
- Location 00:581-584 against 08:186-193.
- Result "near twice the first" carries no divergence level. The identity gives a ratio of $2 - F^{\text{btw}}_{ST} \in [1, 2]$. On the chapter's data the values are 0.1024 and 0.1858, ratio 1.814.
- Resolution test State the ratio and its condition.
- Reviewer overlap 00-X3, 00-X15, 00-X27.

**AUD-03** `aggregation_ambiguity`
- Location 00:327-333 against 08:763-766 and 08:849-854.
- Result Mean shares over 8 pools recompute to 77.5, 2.5, 20.0 % (`UC only`) and 35.5, 29.0, 35.5 % (`UC + div`) for S2, S3, S4. The ordering holds. The denominator is a sum of re-based losses, which the chapter does not say.
- Resolution test Name the denominator and the external origin of the table.
- Reviewer overlap 00-X7, 00-X18.

**AUD-04** (00-X35) `aggregation_ambiguity`, Minor, not blocking
- Location 00:341-343.
- Result "$GD_{BS}$ rises in every run of @sec-cycles". In the four cached tables, 44 of 44 runs end above their start, and 7 of those 44 have at least one fall between consecutive cycles (trajectory 1 of 15, selector 1 of 4, maxuse 0 of 15, injection 5 of 10). The statement holds as a net change and not as a monotone rise. Live runs inside `11b` were not checked.
- Resolution test Say "ends higher than it starts in every run".
- Reviewer overlap Noted in the verification lists of R2 and R3; raised as a concern by no report.

**AUD-05** `provenance_gap`
- Location 00:105-107, 00:211-213, 00:327-333, 00:345-362; 11:386-396.
- Result The Design II and 1949 attributions are declared unverified in the text. The ledger has no generating code in the repository. `11` says @sec-hp-cycle "gives the same numbers with their limits", while 00 omits two limits `11` reports (the survivor sample of eras 0 to 2 and the authors' "not critical").
- Resolution test Verify or withdraw the attributions; add the two limits to 00 or narrow the sentence in `11`.
- Reviewer overlap 00-X11, 00-X19, 00-X20, 00-X32.

**AUD-06** `passed` (arithmetic and identities)
- $1 - 0.5^6 = 0.984375$. $(0.420 - 0.430)/0.430 = -2.33$ %. $0.3281 + 0.0336 = 0.3617$. IBS floor 0.63516, full-sib expectation $0.25 + 0.75 \times 0.63516 = 0.72637$, difference 0.0912. $0.95^{10} = 0.5987$, $0.9^{10} = 0.3487$. The simulated drift, IBS and random-subset values lie within 3 standard errors of their expectations. $N_s \in [1/2, 1]$ follows from $\theta_S \in [1/2, 1]$.

**AUD-07** `passed` (reproduction and rendered output)
- All chunks were purled and re-run from a scratch directory with the working-tree package. The headline values agree at printed precision (0.859 and 3; 0.3281, 0.3209, 0.3210, 0.3251, 0.3296; 0.295, 0.362, 0.328, 0.0336; 0.7264, 0.6351, 0.6352; 0.597, 0.612, 0.346 with expectations 0.599, 0.613, 0.349). The freeze hash equals the source md5. The sampled values appear in `docs/00-hybrid-programme.html`, which has no unresolved-reference marker.

**AUD-08** `passed` (cross-references and displays)
- Every `@sec`, `@eq`, `@tbl` and `@fig` label used by the chapter has exactly one definition in `book/*.qmd`. The chapter order of @tbl-hp-reading-map agrees with `_quarto.yml`, and its parts agree with the preface table. The figure was viewed; the triangle positions are as 00-X31 describes.

**AUD-09** `not_assessable`
- Content of the external sources, the Typst PDF, and the consistency sweep (file absent from the installation, so the check did not run).

### Minor revision checklist

Grouped by underlying issue; original IDs kept.

| Issue | IDs | Reports |
|---|---|---|
| $F_{ST}$ ratio "near twice" without condition | 00-X3, 00-X15, 00-X27 | 3 |
| Unverified-attribution notes in the running text | 00-X11, 00-X20, 00-X32 | 3 |
| Selfing does not guarantee full homozygosity | 00-X2, 00-X17 | 2 |
| A5 restated more strongly than declared | 00-X5, 00-X16 | 2 |
| Ledger shares and provenance | 00-X7, 00-X18 | 2 |
| Figure caption calls a non-stage a stage (00-X31 also covers triangles and alt text) | 00-X10, 00-X31 | 2 |
| Kadoumi account, estimator and limits (shared point is the unnamed $F_{ST}$ form) | 00-X19, 00-X29 | 2 |
| Stated cause of a lowered GCA correlation; mean-zero condition | 00-X1 | 1 |
| $F_{hom}$ definition | 00-X4 | 1 |
| S3 and S4 described as truncation | 00-X6 | 1 |
| Condition for divergence to pay | 00-X8 | 1 |
| Identity in state against descent for $s_i$ and $F_i$ | 00-X9 | 1 |
| No-epistasis condition | 00-X14 | 1 |
| "Most theory" and status of the S1 to S4 staging | 00-X21 | 1 |
| GCA frequency symbol (see AUD-01) | 00-X24 | 1 |
| Expression for $GD_{BS}$ | 00-X25 | 1 |
| Hardy-Weinberg statement for the hybrid factorial | 00-X26 | 1 |
| Relations written only in code | 00-X28 | 1 |
| Column content of @tbl-hp-stages | 00-X30 | 1 |
| Why the loss matters for later gain | 00-X33 | 1 |
| Glosses and bar notation | 00-X34 | 1 |
| "Rises in every run" is a net change | 00-X35 | audit only |

### Broad-interest / significance readout

All three reports treat originality as largely inapplicable to a defining chapter. Its value is as the entry point of the book. Access for newcomers (R3) and the case for why an S4 budget matters (R2) are the two places where that value is weakest.

### Most important issues to resolve before a strong case is established

1. AUD-01 with 00-X24, the one confirmed internal contradiction.
2. 00-X12, which recycling rule lets the S4 budget reach later cycles.
3. 00-X13, show the direction of the loss under merit selection.
4. 00-X22 and 00-X23, order of definitions and the unstated genetic model of the GCA example.
5. The statements of fact raised by two or three reports (00-X3, 00-X15, 00-X27; 00-X2, 00-X17; 00-X5, 00-X16) and the single-report ones 00-X1, 00-X4, 00-X26.

---

## Risk / unsupported claims

- What @kadoumi2025, @vanheerwaarden2012, @falconer1996, the Comstock papers, @hull1945 and the other cited works state is not assessable from the supplied material. Reference verification is outside this review.
- The stage-loss ordering (00:327-333) rests on a cached external study that cannot be regenerated here.
- The 1949 and 1948 attributions are declared unverified in the chapter itself.
- The size of the GCA disagreement between tester halves is one dominance draw and one seed, as the chapter says.
- The rise of $GD_{BS}$ was checked on cached tables only, as a net change.
- Numbers computed inside single reports and not re-run by the audit include those in 00-X1, 00-X4, 00-X15 (the sweep over $F_{BN}$) and 00-X25.
- No readability test with readers was possible; 00-X22, 00-X23 and 00-X34 are referee judgement.
- The tracked file `book/Rplots.pdf` shows as modified (mtime 18:16:53). R1 and R2 report running R from their scratch directories (R3 saved its scripts there), the earliest scratch script of this review dates from 18:19, and other referee outputs appeared in `r2/` during the same session. The audit ran later (it sourced `_common.R` with `book/` as working directory) and left that mtime unchanged. The origin of the change is unconfirmed. It was not reverted, since no state-changing git command was allowed. Check it before committing.
