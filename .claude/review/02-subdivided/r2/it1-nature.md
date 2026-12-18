# 02-subdivided, review round 2, iteration 1. Nature-style advisory referees

## Review setup

- **Input scope** `book/02-subdivided.qmd`, all 1118 lines (SHA-1 `88926654f0fb710cb748f7b8bb06094de383fd02`, same before and after the review).
- **Assessment boundary** This is a BOUNDED review of one chapter of a scientific book, not a manuscript. Nature criteria apply by analogy only. No editorial decision is implied. Advisory; nothing in the book was edited.
- **Shared manuscript claim summary** The chapter restates the Caballero and Toro (2002) partition of gene diversity for subdivided populations, argues that distance-only ranking can invert a conservation conclusion, reproduces the paper's worked example, treats optimal contributions and effective size, and maps the partition onto the parent lines of a hybrid set as the book's keystone.
- **Visible evidence base** The chapter source; `THREAD.md` lines 1-211 (chapters 00 and 01) as the record of earlier chapters; other repository files read-only. Reviewers 1 and 2 also used the local PDF of Caballero and Toro (2002) under `reference/papers/` (gitignored). Reviewer 3 had the same access and did not use it.
- **Isolation** Three separate subagent invocations (general-purpose, fresh contexts), identical packet, one preassigned emphasis each (R1 technical soundness; R2 originality and scientific importance; R3 interdisciplinary readership and readability). None received another report or any concern list. All inherited the same harness project instructions. They shared a filesystem; separation of scratch folders and the ban on other review files rested on instruction, not on technical enforcement.
- **Checks that did not run** The skill's consistency sweep (`nature-shared/core/consistency-sweep.md`) is absent from the installed copy and did NOT run. Domain-specific gates do not cover genetics.
- **Missing materials affecting confidence** No primary text of Toro and Caballero (2005) was found locally. Other secondary sources were not read. No render was run.
- **Report handling** The three reports are transcribed as frozen. The only additions are the `02-X<n>` labels and heading levels.

---

## Reviewer 1

Assessment boundary. This is a bounded review of `book/02-subdivided.qmd` (all 1118 lines), with Nature criteria applied by analogy. Nothing in the repository was edited.

**What I checked**
- Algebra of the random-mating baseline of alpha_i and G_i, the distance identities, the F statistics in both forms, the one-locus F_ST closed forms (1/6 and 2/7), the ratio identities, the drift accounting (Delta and Delta/2), the genic variance step, and the single-population reductions of N_e.
- All chapter chunks, re-run from my scratch directory by sourcing `R/`. Every `stopifnot` passed.
- The worked example, recomputed from the Table 1 genotypes in the local PDF of Caballero and Toro (2002) under `reference/papers/`. Page citations 292, 295 and 297, and the values quoted from Tables 2, 3 and 5 that I use below, agree with it.
- Two numerical experiments of my own (finite-sample bias; effective size under migration).

**What I did not check** Toro and Caballero (2005) is not among the local files I found, so its sections, Table 4 and footnote are unverified. Cockerham, Nei, Lindgren, Falconer, Meuwissen and Laval originals were not read. No render was run, so PDF layout and cross-reference resolution are unassessed.

### Overall assessment

The core algebra is correct and unusually well tested. The partition, its ratio identities, the weighting of the metapopulation G, the removal calculation and the optimal contributions all reproduce. I found no blocking failure. Three inferential statements go further than the evidence shown. The per-subpopulation bracket of the f-bar decomposition is read as a loss of diversity, which the worked example contradicts. The sampling bias that the chapter derives is not carried into F_ST, the partition or the genebank advice. The doubling of N_e is stated under a condition that the intervention itself breaks in a subdivided population.

### Who would be interested in the results, and why

Hybrid breeders managing heterotic pools, genebank curators composing core collections, and conservation geneticists would be interested, because the chapter ties one coancestry matrix to a within/between budget, a removal analysis and a contribution rule. Later chapters of the book depend on it.

### Major strengths

- Exact identities are asserted against independent computations, including a literal double sum over individuals (lines 479-567) and a negative control for the census-mean G (lines 546-552).
- The plug-in baseline -1/(2N_i - 1) is derived, enumerated and simulated (lines 187-258). I confirm it.
- The two statistics named F_ST are separated with a correct closed-form ratio (lines 408-427).
- Provenance is candid about unread sources, quoted but not recomputed values, and the one pig-breed result that vanishes under effective-size weighting (lines 749-755, 1012-1025).
- Judgement is labelled as such (lines 585-590).

### Major Concerns

#### 02-X1 (R1-M1)
- **Severity** Major
- **Blocking** No
- **Axis** mechanism-evidence
- **Claim pointer** The bracket of @eq-fbar-decomp is each accession's contribution to global coancestry, "that is, to the *loss* of diversity", and a distance method seeing only its second term is "the whole mechanism of the inverted conclusions".
- **Evidence pointer** `book/02-subdivided.qmd:332-346`; removal analysis at `:692-742`.
- **Concern** The decomposition is an additive attribution of f-bar and does not give the effect of removing an accession. From the chapter's own matrix and census weights, the weighted terms are 0.1004, 0.0811, 0.0882 and 0.0560. Subpopulation 1 contributes most, yet removing it lowers GD_T most (-6.65 %). Subpopulation 2 contributes less and its removal raises GD_T (+1.84 %). The unweighted bracket does not give the sign either. For subpopulation 3 it is 0.3307, above f-bar = 0.3256, yet removal lowers GD_T by 3.91 %. With m_i = sum_j f_ij w_j, removal raises GD_T exactly when 2 m_i - w_i f_ii > f-bar (2 - w_i), which is not either of these terms. The two terms are also not separate quantities, since D_ij contains f_ii/2, so the bracket equals f_ii/2 - f-tilde/2 + m_i. "Whole mechanism" also omits that the Weitzman method ignores subpopulation sizes and by construction can only return losses, both stated by the source (pp. 293 to 294 region, the discussion of Table 3). The paper's own pig reanalysis, quoted at `:751-755`, shows the sign depending on weighting.
- **Why it matters** This is presented as "the equation that matters most in practice". A reader who ranks accessions by it would pick the wrong one in the chapter's own example.
- **Resolution test** Print the per-accession terms beside @tbl-ct-loss. Either restrict the equation to attribution of f-bar, or state the removal (or marginal contribution) condition that does give the sign. Narrow "whole mechanism". A chunk should assert whatever ranking or sign claim remains.

#### 02-X2 (R1-M2)
- **Severity** Major
- **Blocking** No
- **Axis** statistical-rigor
- **Claim pointer** Plug-in f_ii, F_ST, GD_BS, the removal analysis and optimal contributions can guide decisions on accessions, including small ones.
- **Evidence pointer** Plug-in choice and correction factor at `:72-76`; bias derived at `:187-206`; no correction in `:350-372`, `:692-742`, `:760-784`, `:999-1000`.
- **Concern** The chapter derives that f_ii is inflated by (1 - sum p^2)/(2 N_i) in a random-mating sample, but applies this only to alpha_i. The same inflation enters D_ij, F_ST, GD_BS, the removal analysis and the contributions, and it is largest for the small, apparently fixed accession that the genebank advice concerns. The source states that finite-sample corrections should be included when individuals are a sample (pp. 291 to 292). For four samples of sizes 12, 4, 8 and 6 from one population, the ratio of expectations of F_ST is (n - 1)/(2 N_T - 1) = 3/59 = 0.051 (my derivation; simulated mean 0.050). With three loci of five alleles (random frequencies, 5000 replicates), removing the N = 4 sample raised GD_T in 43 % of null draws, and by at least 1.84 % in 7 %. With 2000 biallelic loci the figure was 1.5 % (200 replicates). Correcting the diagonal of the worked matrix by 2N/(2N - 1) moves F_ST from 0.190 to 0.151 and GD_BS from 0.128 to 0.103. A Nei and Chesser type correction using observed heterozygosity gives 0.150. The sign of the subpopulation 2 removal survives (about +2.2 %). Both corrected matrices are indefinite (smallest eigenvalues -0.019 and -0.029), so the quadratic programme then needs separate treatment. If the N_i are complete censuses, the plug-in values correctly describe those sets, but the chapter does not draw this line.
- **Why it matters** About a fifth of the reported between-subpopulation diversity could be sampling effect if the N_i are samples. Genebank users almost always work with samples.
- **Resolution test** State whether the partition describes the genotyped set or estimates a population. In the second case, give the corrected estimator or the null level beside F_ST and the removal result, with the consequence for the contribution programme.

#### 02-X3 (R1-M3)
- **Severity** Major
- **Blocking** No
- **Axis** claim-moderation
- **Claim pointer** Equalising contributions within subpopulations doubles N_e.
- **Evidence pointer** `:859-870`; callout `:956-964`; repeated at `:1009-1010`; oracle limited to n = 1 at `:887-943`.
- **Concern** The factor 2 holds the same F_ST on both sides, while the chapter says at `:859-861` that F_ST depends on the contribution variances. The intervention changes the variances and therefore F_ST. The callout and `:1009-1010` drop the condition altogether. I computed exact pedigree coancestry for 5 demes of 10 monoecious diploids with exchange migration (200 replicates). Exchanging 1, 2 and 5 offspring per deme per generation gave N_e ratios (equalised over random) of 1.84, 1.92 and 1.97. Exchanging one per deme with probability 0.2 per generation gave 1.44, with F_ST 0.555 under random contributions and 0.386 under equal ones. @eq-ne-meta matched each simulated N_e to about 1 % once each scheme's own F_ST was inserted, so the equation is sound and the fixed-F_ST doubling is the problem. The source also states "assuming large Nn" and a linear approximation, omitted at `:855-858`. The chapter's gene dropping tests only the unsubdivided case, so the metapopulation statement, which is this chapter's subject, is untested.
- **Why it matters** A practical recommendation promises a gain that a connected set of accessions or pools will not reach, with the shortfall growing as migration falls.
- **Resolution test** Restrict the doubling in the callout and in `:1009-1010` to a single random-mating population (or to an artificially fixed F_ST), or show the gain with F_ST re-equilibrated, by formula or simulation.

### Minor Comments

#### 02-X4 (R1-m1)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** @tbl-gd-partition, reading of GD_BI
- **Evidence pointer** `:449`; related prose `:1104-1111`
- **Issue** GD_BI is called "segregating variation available to within-population selection". In a random-mating population, alleles held within heterozygotes also segregate, and expected heterozygosity (GD_WS = GD_WI + GD_BI) is what relates to genic variance. With G near 1/2 the table would assign about half of it. The two coincide for inbred lines, which is the keystone case.
- **Required correction** Assign the reading to GD_WS, or restrict the GD_BI reading to inbred material.

#### 02-X5 (R1-m2)
- **Severity** Minor
- **Axis** figures-and-tables
- **Affected element** @tbl-mating-meter
- **Evidence pointer** `:278-284`
- **Issue** The rows cover the baseline, values below it, and the limit 1. Values between the baseline and 1 (partial selfing, mating among relatives, Wahlund effect) have no reading, although `:182-183` describes them. For all-homozygous samples with segregating loci G_i equals 1 exactly, not only in the limit.
- **Required correction** Add the intermediate row and fix the limit wording.

#### 02-X6 (R1-m3)
- **Severity** Minor
- **Axis** reproducibility
- **Affected element** Worked example
- **Evidence pointer** `:624-627`, `:648`, `:683-686`, `:1017-1021`
- **Issue** The genotypes are said to be unavailable to the chapter, so GD_WI and GD_BI agree "by construction". Table 1 of the paper prints all 30. Typing them reproduces f (largest difference 3.8e-5), s_i (0.6528, 0.9167, 0.6458, 0.7500), GD_WI = 0.2944 and GD_BI = 0.2521. Equal-weight removal from the genotypes gives -6.92 and -6.95 %, so the open difference from -6.8 and -7.0 % is not caused by rounding of Table 2a. The example also never shows alpha_i or G_i.
- **Required correction** Include the genotypes and run `ct_partition()` on them, or say that omitting them is a choice. This would also illustrate alpha_i against its baseline.

#### 02-X7 (R1-m4)
- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Allelic richness caveat
- **Evidence pointer** `:983-990`
- **Issue** The sentence structure attributes to the authors that allelic richness "is often the more relevant criterion for pre-breeding". On p. 297 they call allelic diversity a better criterion for ascertaining past fluctuations in population size; I saw nothing there on pre-breeding. "Valid asymptotically" is also stronger than the source, which says "it is expected". An effective number of alleles is not an allele count.
- **Required correction** Separate the book's judgement from the quotation and soften or support the asymptotic claim.

#### 02-X8 (R1-m5)
- **Severity** Minor
- **Axis** statistical-rigor
- **Affected element** Cross-chapter redundancy summary
- **Evidence pointer** `:990-994`; `book/07-choosing-metrics.qmd:346-348` and rendered table in `docs/07-choosing-metrics.html`
- **Issue** The list of metrics keeping more than half omits the number of lines used (0.50, rendered 0.503). The quantity is the residual rank standard deviation after a quadratic regression on theta, which does not establish an axis "independent of theta".
- **Required correction** Complete the list or change the threshold, name the quantity, and replace "independent".

#### 02-X9 (R1-m6)
- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Local definitions and referents
- **Evidence pointer** `:1091-1093` (y); `:966` ("It"); `:1038`, `:1061`, `:1075-1076` (GD_WI-hyb)
- **Issue** y is not defined in this chapter (it is p_A - p_B in 05b). "It is an intervention" has lost its antecedent after the callout. GD_WI-hyb (0.1806) is printed in the same table as GD_T (0.3215) = 0 + 0.2809 + 0.0406 without a statement that it is not an additive part.
- **Required correction** Define y, restore the subject, and mark GD_WI-hyb as outside the sum.

### Technical failings that need to be addressed before the case is established

No Blocking Yes item. The central case (partition, identities, and sign reversal on removal in the published example) is established. R1-M1, R1-M2 and R1-M3 should be resolved before the practical reading rules drawn from it can be relied on.

### Assessment against Nature-style criteria

- **Originality** Expository. The additions are verification, the plug-in baseline and the link to hybrid line slots. No claim of new research was assessed.
- **Scientific importance** High within the book, since later chapters build on the partition. Not outstanding research importance in the journal sense.
- **Interdisciplinary readership** Of use to conservation and breeding readers. Limited beyond them.
- **Technical soundness** Strong on identities. Weaker on what the quantities license for decisions (R1-M1 to M3).
- **Readability for nonspecialists** Demanding. Overloaded symbols (alpha, G, N, two distances) are declared but accumulate, long verification chunks and provenance paragraphs interrupt the argument, and I saw no figure or schematic of the partition in the source.

### Recommendation posture

Supportive if the three Major concerns are resolved. All three can be met by narrowing claims, with short computations to back whatever is kept.

---

## Reviewer 2

Emphasis on originality and scientific importance. Bounded review of `/Users/ederdbs/Documents/SB_quanti_gen/book/02-subdivided.qmd`. All line numbers below refer to that file. Page numbers refer to Caballero and Toro (2002), read from the local PDF in `reference/papers/`.

### Overall assessment

The chapter is a careful restatement of the 2002 partition with several useful additions. The tables of the worked example, the optimal contributions and the main identities are consistent with the source and with my recomputation. The weaknesses are in the interpretive layer, where the chapter goes beyond its source. The gloss on the equation it calls the most important in practice is contradicted by its own example (R2-M1). One statement attributed to the authors is not what they wrote (R2-M2). A sampling caveat that the authors state is missing (R2-M3). Some management advice has no derivation or source behind it (R2-M4).

**Checked numerically or algebraically** (R run from the scratch directory)
- The random-mating baseline of `alpha_i` and `G_i`, the two-pool drift accounting, the distance identity at a biallelic locus and the genic-variance expression `m beta^2 GD_T / 4` hold by algebra.
- Global values, leave-one-out changes, optimal contributions and the 1.92 % gain of the worked example reproduce. `f` and `s_til` also reproduce from the genotypes in Table 1 of the paper.
- Rendered values in `docs/02-subdivided.html` agree with my results where they overlap.

**Not checked**
Toro and Caballero (2005) and the other secondary sources, the cached redundancy result cited at lines 988-994, the derivations in later chapters, and the gene-dropping and toy chunks (read, not re-run).

### Who would be interested in the results, and why

Hybrid breeders who monitor heterotic pools, genebank curators deciding on regeneration or core collections, and teachers of conservation or population genetics. The transfer from breeds to inbred lines and hybrid sets is the part they cannot get directly from the source.

### Major strengths

- The plug-in baseline `-1/(2N_i - 1)` (lines 187-212) corrects the common reading of `G_i = 0.5` as the random-mating value, and it is checked by enumeration and simulation.
- The weighting of the metapopulation `G` by `N_i (1 - f_ii)`, with a negative control (lines 463-471, 549-552), is a real clarification.
- The two statistics written `F_ST` are separated cleanly (lines 408-427).
- The pig reanalysis is moderated by reporting the weighted column (lines 751-755), and the circular rows of the worked example are declared (lines 682-686).
- The mapping onto line usage in a hybrid set (lines 1044-1058) is the chapter's most valuable addition over its source.

### Major Concerns

#### 02-X10 (R2-M1)
- **Severity** Major
- **Blocking** Yes
- **Axis** technical soundness, claim moderation, fidelity
- **Claim pointer** Each accession's term in the decomposition of mean coancestry is its contribution "to the loss of diversity in the pool", and the sight of term 2 alone "is the whole mechanism of the inverted conclusions".
- **Evidence pointer** lines 330-346; lines 694-709 and 738-742; paper Table 2b (last column) and Table 3
- **Concern** The paper calls the terms contributions to global coancestry. The gloss as loss of diversity is the chapter's addition, and it fails on the chapter's own example. With census weights the terms `w_i (f_ii - sum_j D_ij w_j)` are 0.1004, 0.0811, 0.0882 and 0.0560. All are positive and subpopulation 1 is largest, yet removing subpopulation 1 lowers `GD_T` most (-6.6 %) and removing subpopulation 2, which does not have the largest term, raises it (+1.8 %). Dividing by `w_i` does not repair this. The per-unit term of subpopulation 3 (0.331) exceeds `f_bar` (0.326), but its removal lowers `GD_T` (-3.9 %). To first order the sign of a removal effect follows `(f w)_k - f_bar`, in which `f_kk` enters with weight one half after substituting `D`. In my check this quantity is positive only for subpopulation 2 (+0.072). The chapter also never shows the two-term leave-one-out decomposition that the paper prints in Table 3, which is where the opposing signs actually explain the result. The mechanism is further incomplete because the authors also point to the fact that the Weitzman function can only decrease on removal and ignores subpopulation size (p. 292).
- **Why it matters** This is the explanation offered for the chapter's central claim and the quantity presented as most useful in practice. A reader who ranks accessions by it would reach wrong removal decisions.
- **Resolution test** Restate the equation as an additive allocation of `f_bar` that is not a removal effect. Show the leave-one-out change split into its within and between parts (or the marginal criterion), assert its signs in a chunk against `tbl-ct-loss`, and moderate "the whole mechanism".

#### 02-X11 (R2-M2)
- **Severity** Major
- **Blocking** No
- **Axis** fidelity to source, claim moderation
- **Claim pointer** The authors write that allelic richness is more sensitive to bottlenecks "and is often the more relevant criterion for pre-breeding", and the long-run argument for minimising `f_bar` "is valid asymptotically".
- **Evidence pointer** lines 983-988; paper p. 297
- **Concern** The paper says that allelic diversity, being more sensitive to bottlenecks, is "a better criterion to ascertain past fluctuations in the population size". It then concludes that maximising genetic diversity is expected to lead to maximum allelic richness in long-term programmes "and will be appropriate as a general guide for conservation". It says nothing about pre-breeding relevance. The sentence as built places that claim inside "they write", and it leans the opposite way from the authors' conclusion. "It is expected" has also become "is valid asymptotically", with no proof. An effective number of alleles is not a count of distinct alleles, so validity for richness does not follow from the definition. A local annotated note under `reference/caballero_toro/` carries the same wording and may be its origin.
- **Why it matters** A misattributed priority supports the later use of richness as a validation metric (lines 988-994).
- **Resolution test** Report what p. 297 says, label the pre-breeding judgement as the book's or support it, and restore the authors' hedge on the asymptotic argument. The 2005 attribution at lines 985-987 should be confirmed against that text.

#### 02-X12 (R2-M3)
- **Severity** Major
- **Blocking** No
- **Axis** statistical rigor, scope
- **Claim pointer** `D_ij`, `F_ST`, `GD_BS` and leave-one-out removal can be read from marker frequencies of accessions to guide management.
- **Evidence pointer** lines 72-80, 187-212, 300-307, 350-373, 759-765, 999-1000; paper pp. 291-292
- **Concern** The authors state that when the genotyped individuals are a sample, finite-sample corrections are needed (Nei and Chesser 1983; Pons and Chaouche 1995). The chapter adopts the plug-in form and treats the bias only for `alpha_i` and `G_i`. In a simulation of mine with four samples of 12, 4, 8 and 6 individuals drawn from one common population (3000 biallelic loci, 50 replicates), plug-in `F_ST` averaged 0.051 although there is no true differentiation. Applying the diagonal correction `(2N f_ii - 1)/(2N - 1)` to the worked matrix moves census `F_ST` from 0.190 to 0.151. The removal gain of subpopulation 2 survives (+2.2 %). The paper's example may be read as a census, but genebank use usually is not.
- **Why it matters** Small, rare accessions are the cases the chapter advises on, and they carry the largest upward bias in `f_ii`, `D_ij` and `F_ST`.
- **Resolution test** State that the quantities are exact for the measured individuals and biased as estimates for small samples, quantify the bias once, and cite or apply a correction.

#### 02-X13 (R2-M4)
- **Severity** Major
- **Blocking** No
- **Axis** claim moderation, importance, internal consistency
- **Claim pointer** The partition and `f_bar` determine conservation and regeneration practice by species and by accession.
- **Evidence pointer** lines 288-294, 583-601, 759-765, 779-783, 811-814, 999-1000, 1101-1102
- **Concern** Several prescriptions are not derived. (a) The callout advises regenerating the near-fixed accession at larger `N`. Larger `N` can slow further drift but does not by itself lower its current `f_ii` or restore alleles, so it does not follow from the removal result. (b) The rule of thumb says to use `f_bar` to decide regeneration effort, but the only `f_bar` optimisation shown gives that accession weight zero. No model links `f_bar` or `c_i` to regeneration effort. (c) For outcrossers "conserving means maintaining heterozygosity". Within-individual diversity is regenerated by random mating from retained allele frequencies, so heterozygosity is not shown to be the conservation target. (d) Lines 586-590 say the first two bullets follow from the definitions. Only `GD_WI = 0` for inbred material follows. "Maintaining the number of distinct lines" and "few plants per line" do not, and `GD` does not count lines. (e) The core-collection bullet recommends the quadratic programme over clustering methods without comparison. The disclaimer on lines 588-590 covers only part of this.
- **Why it matters** These sentences are what a curator or breeder would act on, and they carry the practical importance claimed for the chapter.
- **Resolution test** Derive or cite each prescription, or label it as judgement at the point of use and reconcile it with `c_2 = 0` and with "not which direction to move it".

### Minor Comments

#### 02-X14 (R2-m1)
- **Severity** Minor
- **Axis** originality, attribution
- **Affected element** Credit for results already in the source
- **Evidence pointer** lines 309-327 and 733; paper p. 290 (Eqs. 1 to 3) and pp. 292-293
- **Issue** Line 733 says the ranking by mean Nei distance "is the book's". The paper identifies subpopulation 2 as the one with the largest overall distance, pointing to the between term (-12.2 %) of Table 3, column 4. The identities in the tip, `(s_i + s_j)/2 - f_ij` and the recovery of Nei's distance, are the paper's own definitions and are presented without citation.
- **Required correction** Credit both to the source. Reserve "the book's" for what is added, such as the computational cost remark and the numerical check.

#### 02-X15 (R2-m2)
- **Severity** Minor
- **Axis** reproducibility, originality
- **Affected element** The partial reproduction of the worked example and the open discrepancy
- **Evidence pointer** lines 623-627, 684-686, 1012-1021; paper Tables 1 to 3
- **Issue** The genotypes said to be unavailable are printed in Table 1 (30 individuals, 3 loci). Recomputing from them gives `f` within 4e-5 of Table 2a and `s_til = 0.70556`. The open discrepancy can be closed. From genotypes the equal-weight changes are -6.92 and -6.95 %, in line with the chapter, with terms -9.13 + 2.21 and -2.00 - 4.94 against the printed -9.1 + 2.3 and -1.9 - 5.1, which points to print errors in the paper. The paper also prints `F_2 = 0.8383` where `2 s_2 - 1 = 0.8333`, and its Discussion (p. 298) has "minimise effective size" where its abstract and derivation imply maximise. `ct_partition()` accepts biallelic dosage only, so the multiallelic example needs separate code.
- **Required correction** Recompute `s_tilde` from Table 1 so that all seven rows are real checks, resolve the discrepancy, and consider reporting the two errata.

#### 02-X16 (R2-m3)
- **Severity** Minor
- **Axis** claim moderation, scope
- **Affected element** The effective-size section and its callout
- **Evidence pointer** lines 840-871, 956-964; paper abstract and pp. 295-296
- **Issue** The callout states the doubling without condition. The body holds `F_ST` fixed while also saying that `F_ST` depends on the contribution variances, so in a subdivided population with migration the factor of 2 is not what an intervention would deliver. Only the single-population case is simulated. The paper's second headline result, that minimising coancestry is equivalent to maximising `N_e`, is never stated or reconciled with "lowering `f_bar` today does not by itself fix `N_e`".
- **Required correction** Scope the callout to one population (or to fixed `F_ST`) and state the authors' equivalence with its long-run conditions.

#### 02-X17 (R2-m4)
- **Severity** Minor
- **Axis** fidelity, writing clarity
- **Affected element** The pig reanalysis and the correction section
- **Evidence pointer** lines 745-755, 1002-1010; paper Table 5
- **Issue** The weighted column omits SELR and SEWP for lack of effective-size estimates, which is not said. Under the weighting the authors call desirable, FRBA shows no gain, so "the same pattern is reported" needs that qualifier at its start. The correction section concerns breed DESH, which the chapter does not otherwise use.
- **Required correction** Add the two qualifiers and shorten or drop the correction section.

#### 02-X18 (R2-m5)
- **Severity** Minor
- **Axis** importance, claim moderation
- **Affected element** Statements of reach and novelty
- **Evidence pointer** lines 13-16, 270-271, 1029-1032
- **Issue** "The object every later chapter operates on" is too broad. A text search finds no mention of the partition components in, for example, the backcrossing, genomic-prediction, combinatorial-selection or sparse-testing chapters (some may use `theta_S` implicitly). The opening refers to "which term of it you are allowed to minimise" and the chapter names no such term. "Probably the most underused quantity in the paper" has no support.
- **Required correction** Narrow the reach statement, answer or remove the minimisation phrase, and drop or support "underused".

#### 02-X19 (R2-m6)
- **Severity** Minor
- **Axis** claim moderation
- **Affected element** Management verdict for `GD_BS`
- **Evidence pointer** keystone table row at lines 1036-1042; lines 1089-1102
- **Issue** "To be preserved" is attached to an identity that requires the complete factorial, which a selected hybrid set is not. The later paragraph says neutral gains in `GD_BS` buy no expected heterosis. The reason to hold the term in the selection problem is therefore not stated.
- **Required correction** Say what preserving `GD_BS` means for a selected set and on what grounds, or mark it as a working choice.

#### 02-X20 (R2-m7)
- **Severity** Minor
- **Axis** fidelity, claim moderation
- **Affected element** Reading of `f_ij`
- **Evidence pointer** lines 89-99; paper pp. 291-292
- **Issue** The condition for equality with pedigree coancestry omits the paper's infinite number of loci. The coancestry alone cannot answer "what do I gain by recombining these two accessions", since it carries no merit or dominance information.
- **Required correction** Add the condition and limit the question to expected marker homozygosity of the progeny.

#### 02-X21 (R2-m8)
- **Severity** Minor
- **Axis** readability for nonspecialists
- **Affected element** Presentation
- **Evidence pointer** lines 326-327, 358-361, 411-413, 989-994, 1012-1025; no figure chunk in the file
- **Issue** Review-log prose interrupts the argument. There is no schematic of the partition or of the removal result. `E-NE` and `A-NE` are not expanded here, and bare `theta` appears at line 994.
- **Required correction** Move provenance notes to a note or appendix, add one schematic, define the abbreviations and write `theta_S`.

### Technical failings that need to be addressed before the case is established

R2-M1 is the one blocking item. R2-M2 to R2-M4 do not overturn the partition or the removal table, but they affect fidelity and the practical conclusions and should be resolved before approval.

### Assessment against Nature-style criteria

**Originality**
As a book chapter, moderate and legitimate. The partition, removal analysis, optimal contributions and effective size come from the source. The additions are the baseline correction, the weighted `G`, the executable checks and the hybrid mapping. The boundary between source and book needs the repairs in R2-M2 and R2-m1.

**Scientific importance**
High within this book, since the partition frames later diversity arguments. Beyond it, the value is didactic and practical, and it depends on the management reading being sound (R2-M1, R2-M4).

**Interdisciplinary readership**
Plant breeding, animal conservation and genebank readers can all use it. Nothing here supports a wider claim.

**Technical soundness**
The identities and numbers I checked are correct. The interpretation of the decomposition is not, and sampling bias is under-reported.

**Readability for nonspecialists**
Definitions are precise but dense, with many scope disclaimers and no visual summary.

### Recommendation posture

Supportive if R2-M1 is resolved and R2-M2 to R2-M4 are corrected or visibly narrowed. In its current form the practical interpretation of the chapter's central mechanism is not established.

No repository files were changed. Scratch files are in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/r2/` (check script `chk.R`).

---

## Reviewer 3

Emphasis is interdisciplinary readership and readability for nonspecialists. This is a bounded review of one book chapter (`/Users/ederdbs/Documents/SB_quanti_gen/book/02-subdivided.qmd`), and Nature criteria apply only by analogy.

### Overall assessment

The chapter states the Caballero and Toro partition carefully, discloses its conventions, and backs most identities with assertions. A reader coming from chapters 00 and 01 receives the drift derivation that chapter 00 promised (lines 603-615). The main weaknesses are explanatory. The prose that is meant to explain why removing an accession can raise diversity does not match the removal analysis it sits beside. The competing distance method is never defined. The step to hybrid breeding arrives last and is compressed. I found no failure that prevents the chapter from establishing its central numerical case.

**Checked.** I recomputed in R the bracket terms of the fbar decomposition, the census and equal-weight removal effects, the optimal contributions, the 30-hybrid partition and the two F_ST values. All printed values I compared agree. I checked algebraically the alpha_i and G_i relation, the random-mating baseline, the distance identities, the ratio identities, the drift accounting (Delta/2) and the special cases of the N_e formula. I derived the removal criterion quoted in R3-M1. I read the current HTML in `docs/02-subdivided.html`.

**Not checked.** I did not read the Caballero and Toro 2002 or Toro and Caballero 2005 originals, so quoted table values, the pig-breed figures and source attributions are unverified. I did not rerun the gene-dropping or baseline simulations, check the bibliography, or inspect the Typst PDF.

### Who would be interested in the results, and why

Genebank curators and conservation geneticists, for the demonstration that a distant accession can lower pooled diversity and for the contribution programme. Plant hybrid breeders, for the separation of within-pool and between-pool gene diversity and its mapping to parent-line usage. Animal breeders and population geneticists, for the contrast between a static status number and a rate-based effective size. The last two groups are served only if the links in R3-M2 and R3-M3 are made explicit.

### Major strengths

- The warning on self-pairs (lines 69-80) and the ratio-of-means convention (lines 52-56) remove two common sources of error.
- The random-mating baseline for alpha_i and G_i (lines 187-212) protects a nonspecialist from reading a negative alpha_i in a small sample as heterozygote excess.
- The worked example separates what is truly recomputed from what agrees by construction (lines 679-686), and discloses an unresolved discrepancy (lines 1017-1021).
- The limits are stated, including that the drift argument excludes selection (lines 613-615) and that the N_e formula does not apply as written to inbred or DH pools (lines 862-865).

### Major Concerns

#### 02-X22 (R3-M1)

- **Severity** Major
- **Blocking** No
- **Axis** mechanism-evidence, writing-clarity
- **Claim pointer** The fbar decomposition shows each accession's contribution to the loss of diversity as an internal-coancestry term that raises it and a distance term that lowers it, and a distance-only method fails because it sees only the second.
- **Evidence pointer** `book/02-subdivided.qmd:137-138`, `:332-346`, `:451`, `:725-743`, `:759-761`
- **Concern** The bracket in the decomposition does not predict the removal effect. On the worked example the four brackets are 0.251, 0.608, 0.331 and 0.280. All are positive, yet removing three of the four subpopulations lowers GD_T (-6.65, -3.91, -0.81 %). Sub3 also has a bracket above fbar = 0.326, so it reads as an above-average contributor to coancestry, but removing it costs 3.9 %. With census weights, removal raises GD_T when f_i. - fbar > w_i (f_ii - fbar)/2, where f_i. is the weighted mean coancestry of i with the pool. That quantity is not the one the section explains. Separately, the two terms are not separate. D_ij contains f_ii/2, so the "distance term" itself grows with internal fixation, as lines 738-743 acknowledge. This sits uneasily with lines 137-138 (a distance tree "cannot see" a rising f_ii) and line 345 (a distance method "sees term 2 alone"). A distance method does respond to f_ii, with the opposite reading. The callout's "contributing negatively" (line 761) has no negative contribution in the decomposition to point to.
- **Why it matters** This is the passage a nonspecialist will use to understand the chapter's headline result and may use to rank accessions. "Contribution" in an additive accounting identity is not the marginal effect of removal.
- **Resolution test** A reader can predict the sign of all four removals from the stated explanation. Either the chapter says that the decomposition is an accounting identity and not the removal effect, and gives the criterion that is, or it limits the interpretation accordingly. The statements about what distance methods see agree with the presence of f_ii in D_ij.

#### 02-X23 (R3-M2)

- **Severity** Major
- **Blocking** No
- **Axis** writing-clarity
- **Claim pointer** The coancestry analysis inverts the conclusion of a distance-only method.
- **Evidence pointer** `book/02-subdivided.qmd:26-30`, `:725-736`, `:745-755`
- **Concern** The competing method is never explained. "The Weitzman approach" appears with no statement of what it computes, what its "loss" is, or what Reynolds' distance is. The reader sees -65.5 % and -63.3 % next to +1.8 % and +6.5 %, and later -15.2 % next to +0.67 %, without being told that these are changes in different diversity functions or why they can be set side by side. "Would rank it first" (line 727) does not say first for what (presumably for conservation). The pig-breed passage compresses two weighting schemes into a sentence that is hard to parse ("in the column that is (column 6)", lines 751-753) and ends on "-0.0 %".
- **Why it matters** The inversion is announced as the paper's central and uncomfortable claim. A reader outside conservation genetics cannot reconstruct what was inverted.
- **Resolution test** Before the first Weitzman number, a reader learns in plain words what the method measures, what a large loss recommends, and which decision the coancestry analysis reverses. The pig example states plainly under which weighting the reversal holds.

#### 02-X24 (R3-M3)

- **Severity** Major
- **Blocking** No
- **Axis** writing-clarity, figures-and-tables, claim-moderation
- **Claim pointer** The chapter is the book's keystone, shows which term of the partition may be minimised in hybrid breeding, and maps each term to where it is managed.
- **Evidence pointer** `book/02-subdivided.qmd:11-16`, `:1027-1079`, `:1089-1101`
- **Concern** The hybrid mapping, which a reader from chapters 00 and 01 needs most, comes only in the final section and does not land. (a) The 30-hybrid table (lines 1059-1079) is printed and never interpreted. No sentence says what 0.321, 0.281, 0.041 or F_ST = 0.126 mean for the programme. (b) The table lists GD_WI-hyb (0.1806) beside GD_T, GD_WI, GD_BI and GD_BS. It is not a term of the sum. GD_WI-hyb + GD_BI + GD_BS is 0.502 against GD_T = 0.321. Line 1054 says only that it is the same expression over different individuals, not which partition it belongs to. (c) In the keystone table the column "Where it is managed" mostly holds conditional theory (an identity depending on later equations) and not a management location, notably in the GD_BS row. (d) The opening promises a statement about "which term of it you are allowed to minimise" and links it to animal breeding. The chapter never states which term that is. It says GD_BS is to be preserved and not minimised, and also not a bonus to be maximised, and animal breeding is not taken up again.
- **Why it matters** The chapter's stated role is to carry the partition into the rest of the book. Without a read-out on the book's own hybrids, the breeder cannot connect the genebank example to a selection decision.
- **Resolution test** A reader can state, from this chapter alone, which components a hybrid selection budget acts on, which are monitored, why GD_WI-hyb stands outside the sum, and what the printed values indicate. The opening promise is either answered in those words or reworded.

### Minor Comments

#### 02-X25 (R3-m1)

- **Severity** Minor
- **Axis** writing-clarity, figures-and-tables
- **Affected element** Every reference to the notation appendix
- **Evidence pointer** `book/02-subdivided.qmd:37`, `:149`, `:607`; `docs/02-subdivided.html`
- **Issue** The rendered HTML is broken here. Line 37 begins with `@sec-notation.`, which is parsed as an example-list marker. The sentence ends at "candidate hybrids of" followed by an empty numbered list item. The other two references then render as a bare "1" ("the within-individual frequency that 1 writes x", "and in 1").
- **Required correction** All three render as links to the appendix, confirmed in HTML and PDF.

#### 02-X26 (R3-m2)

- **Severity** Minor
- **Axis** writing-clarity, claim-moderation
- **Affected element** Strategy by species and its application to hybrid maize
- **Evidence pointer** `book/02-subdivided.qmd:585-615`
- **Issue** Maize is listed under outcrossers, where GD_WI is large and conservation "means maintaining heterozygosity". The next paragraph turns to hybrid maize, whose parent pools fall under the line collections where GD_WI is about zero (A2 in chapter 00). The two are not reconciled, and "This is the reason" (line 603) follows the clonal-crop bullet with no clear antecedent. The heterozygosity advice is also said to follow partly from definitions (lines 588-590), although in a random-mating population heterozygosity depends on allele frequencies and a prescription does not follow from the definition alone. The parenthesis at lines 605-608 nests four sets of symbols and ends with an unattached "equal when".
- **Required correction** Say which maize material each bullet covers, name the antecedent, separate definitional consequences from judgement, and make the notation aside parseable.

#### 02-X27 (R3-m3)

- **Severity** Minor
- **Axis** writing-clarity, claim-moderation
- **Affected element** Effective-size section and its tip box
- **Evidence pointer** `book/02-subdivided.qmd:846-871`, `:956-964`
- **Issue** "What links contributions to N_e" moves from the c_i of the previous section to V_W and V_B, variances of "long-term contributions" of individuals, a term not explained. The text says the formula does not apply as written to inbred or DH pools, but the tip box "Equal contributions of both parents double N_e" does not repeat that scope. A reader who learned in chapter 00 that a DH pool has N_e = n/2 is not told whether anything carries over.
- **Required correction** Define the contribution variances in plain words, repeat the scope in the tip, and say what a DH-pool reader may or may not conclude.

#### 02-X28 (R3-m4)

- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Allelic richness caveat
- **Evidence pointer** `book/02-subdivided.qmd:983-994`
- **Issue** E-NE, A-NE and "the cached redundancy analysis" are undefined here and were not introduced in earlier chapters (E-NE and A-NE are defined in chapter 06). Line 994 uses bare theta where the chapter otherwise writes theta_S.
- **Required correction** Gloss or forward-reference the terms and the analysis, and use the established symbol.

#### 02-X29 (R3-m5)

- **Severity** Minor
- **Axis** writing-clarity
- **Affected element** Reading path through the chapter
- **Evidence pointer** `book/02-subdivided.qmd:187-272`, `:309-328`, `:357-361`, `:408-427`, `:1002-1025`
- **Issue** The argument is repeatedly interrupted. A baseline derivation for G_i comes before G_i is interpreted. A computational tip on pairwise distances, a second F_ST definition the chapter says it does not use, and a source-verification ledger placed under the heading "A correction published by the authors" all precede the hybrid payoff. Lines 1012-1025 are not about that correction.
- **Required correction** Mark or relocate detours so the main line (blocks, partition, removal, contributions, hybrids) can be followed, and give the verification ledger its own accurate heading or location.

#### 02-X30 (R3-m6)

- **Severity** Minor
- **Axis** claim-moderation
- **Affected element** Scope of the keystone claim
- **Evidence pointer** `book/02-subdivided.qmd:1031-1032`
- **Issue** "The object every later chapter operates on" is stronger than the book's own preface, which says not every chapter is a link in the chain (`book/index.qmd`). My search for cross-references to this chapter found none in several later chapters; that search does not show they never use the quantities.
- **Required correction** Narrow the statement.

### Technical failings that need to be addressed before the case is established

No Blocking Yes item. The partition, the removal result and the optimal contributions reproduce from the published matrix. R3-M1 is the technical point that most needs repair, because the explanation of the result is not the criterion that produces it.

### Assessment against Nature-style criteria

- **Originality** This is expository book material built on a 2002 partition and a 2005 review. The visible own additions are the checks, the plug-in baseline for alpha_i and the parent-slot mapping to hybrids. Novelty is not claimed beyond that, and I did not assess it against outside literature.
- **Scientific importance** High as a foundation inside the book. Outstanding importance in the journal sense is not applicable.
- **Interdisciplinary readership** Good potential across conservation, plant and animal breeding. It is limited by the undefined distance method (R3-M2) and the late, compressed hybrid bridge (R3-M3).
- **Technical soundness** Strong on identities and numbers. One material explanatory mismatch (R3-M1).
- **Readability for nonspecialists** The weakest axis. Definitions are careful, but symbol density, detours, the broken notation references and the unexplained comparator make the argument hard to follow for someone arriving from chapters 00 and 01.

### Recommendation posture

Supportive if the concerns are resolved. The central case is established numerically. R3-M1 to R3-M3 should be addressed before the chapter works as the book's keystone for a broad reader.

(Scratch files are in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/r3/`. Nothing in the repository was edited.)

---

## Cross-review synthesis (post-review; not shown to reviewers)

Reviewer concern totals are 10 Major (1 Blocking) and 20 Minor. These count report entries, with overlaps not merged.

### Consensus strengths

- Identities are asserted against independent computations, and the printed numbers reproduce (R1, R2, R3).
- The random-mating baseline of alpha_i and G_i is a real protection against misreading small samples (R1, R2, R3).
- Provenance limits and agreement by construction are declared openly (R1, R2, R3).
- The two statistics written F_ST are cleanly separated (R1, R2).
- The mapping onto parent-line usage in a hybrid set is the main addition over the source (R2 states this most strongly; R3 values it but finds it compressed).

### Consensus blocking concerns

None. No concern was marked blocking by two or more reports. K1 below is raised by all three and is Blocking Yes in R2 only.

### Other consensus major concerns

- **K1. The f-bar decomposition is not the removal criterion.** `book/02-subdivided.qmd:332-346`. 02-X1 (R1-M1, Major, not blocking), 02-X10 (R2-M1, Major, **Blocking**), 02-X22 (R3-M1, Major, not blocking). All three compute positive terms for all four subpopulations against three negative removal effects. "To the loss of diversity" and "the whole mechanism" are not established. See audit 02-X34.
- **K2. Plug-in sampling bias is not carried into F_ST, GD_BS, removal or the genebank advice.** 02-X2 (R1-M2), 02-X12 (R2-M3). Both report a null F_ST near 0.05 for the example's sample sizes and a corrected F_ST of 0.151, with the removal sign unchanged. The audit recomputed the corrected values (F_ST 0.1505, GD_BS 0.1030, removal +2.23 %).
- **K3. The doubling of N_e is stated beyond its conditions.** Lines 859-870, 956-964, 1009-1010. Major in R1 (02-X3), Minor in R2 (02-X16) and R3 (02-X27).
- **K4. Allelic richness, source misattribution.** Lines 983-988. Major in R2 (02-X11), Minor in R1 (02-X7). Confirmed by audit 02-X32.

### Where emphasis differs across reviewers

- Severity of K1. R2 holds that the practical interpretation of the central mechanism is not established. R1 and R3 hold that the numerical case stands and the explanation needs repair.
- Prescriptions by species and accession are one Major concern for R2 (02-X13) and a Minor one for R3 (02-X26). Both question "follows from the definitions" at lines 586-590.
- R3 alone raises, as Major, that the Weitzman comparator is never defined (02-X23). 02-X17 touches the same pig passage on weighting.
- R3 raises the hybrid bridge as Major (02-X24). Its parts are echoed as Minor by R1 (GD_WI-hyb outside the sum, 02-X9) and R2 (GD_BS verdict, 02-X19; opening promise, 02-X18).
- Single-report concerns kept visible are 02-X4, 02-X5, 02-X14, 02-X20, and 02-X8 and 02-X25 (each also confirmed by the audit).

### Forensic consistency findings

Editorial pass run after all three reports were frozen. It is not reviewer consensus and was not fed back.

#### 02-X31 (AUD-01) confirmed_internal_error
- **Location** `book/02-subdivided.qmd:37`, `:149`, `:607`.
- **Check** Searched `docs/02-subdivided.html` and the text of `docs/Genetic-Diversity-in-Hybrid-Breeding.pdf`.
- **Result** Line 37 starts with `@sec-notation.`, which Pandoc reads as an example-list marker. HTML ends the sentence at "candidate hybrids of" followed by an empty list item, then prints "that 1 writes x" and "and in 1". The PDF prints "2" at all three places.
- **Impact** Three broken cross-references in both published formats.
- **Resolution test** All three render as references to the notation appendix in HTML and PDF.
- **Reviewer overlap** 02-X25.

#### 02-X32 (AUD-02) confirmed_internal_error (source quotation)
- **Location** `book/02-subdivided.qmd:983-989`.
- **Check** Text of `reference/papers/Analysis_of_genetic_diversity_for_the_management_o.pdf`, p. 297; string search for "pre-breed".
- **Result** The source says allelic diversity "can be considered a better criterion to ascertain past fluctuations in the population size" and "it is expected that maximisation of genetic diversity will lead to maximum allelic richness in long-term conservation programmes". No pre-breeding statement was found. The chapter places "often the more relevant criterion for pre-breeding" under "they write".
- **Impact** Words attributed to the authors that they did not write.
- **Resolution test** Quote what the page says and mark any pre-breeding judgement as the book's.
- **Reviewer overlap** 02-X7, 02-X11.

#### 02-X33 (AUD-03) confirmed_internal_error and aggregation_ambiguity
- **Location** `book/02-subdivided.qmd:988-994` against `book/07-choosing-metrics.qmd:413-437` and `docs/07-choosing-metrics.html`.
- **Check** Compared the list with the rendered residual fractions.
- **Result** Five metrics exceed 0.5, namely between-pool coancestry 0.65, A-NE 0.56, E-NE 0.52, alleles retained 0.52 and number of lines used 0.503. The chapter lists four and omits the last. "Rank variation" is a ratio of residual to total rank standard deviation; chapter 07 notes that 0.52 corresponds to R squared near 0.73, so the reading as a share of variance would be false. A nonzero residual does not show an axis "independent of theta". Chapter 07 also identifies the alleles-retained column only by inference, a hedge that 02 drops.
- **Resolution test** Complete or re-threshold the list, name the statistic, replace "independent".
- **Reviewer overlap** 02-X8.

#### 02-X34 (AUD-04) aggregation_ambiguity
- **Location** `book/02-subdivided.qmd:332-346` against `:692-723`.
- **Check** Recomputed from the typed matrix and census weights.
- **Result** Unweighted brackets 0.2509, 0.6080, 0.3307, 0.2798; weighted 0.1004, 0.0811, 0.0882, 0.0560 (sum 0.3256 = f-bar). Removal changes -6.65, +1.84, -3.91, -0.81 %. The exact criterion 2 m_i - w_i f_ii - f-bar (2 - w_i) gives -0.0403, +0.0701, -0.0532, -0.0175 and matches all four signs; the first-order m_i - f-bar gives -0.0175, +0.0717, -0.0064, -0.0043. The decomposition is arithmetically correct as an allocation of f-bar; it is not a marginal effect, and the prose does not say which is meant.
- **Resolution test** As in 02-X1, 02-X10, 02-X22.
- **Reviewer overlap** 02-X1, 02-X10, 02-X22.

#### 02-X35 (AUD-05) provenance_gap, minor, not blocking
- **Location** `book/02-subdivided.qmd:1050-1053` against `:1067-1069`.
- **Check** Compared the prose with the assertion.
- **Result** The prose says line usage within a pool is unequal in the sample and that the chunk asserts it. The assertion uses `ped$a` only, so pool B is not checked.
- **Resolution test** Assert both pools or say pool A.
- **Reviewer overlap** None.

#### Passed
- Reproduction gate. All chunks ran with every assertion passing, with the installed package and with `load_all` of the working tree (which has uncommitted changes in `R/00_data.R`, `R/01_metrics.R`, `R/11_stage2.R`); outputs were identical. Sampled inline values and tables match the rendered HTML. The freeze hash in `html.json` and `typ.json` equals the MD5 of the current source. `book/downloads/02-subdivided.R` ran from an empty directory with exit status 0.
- Arithmetic. Both gene-diversity partitions close to rounding; F_ST equals GD_BS/GD_T; the two F_ST values satisfy ratio 1.776 = 2 - 0.2242; N_e theory 100, 133.3, 200; baselines -1/7, -1/23, -1/99; N_s = 1.54. One display note, not a concern, is that `-0.01` at lines 263-265 is printed beside three-decimal values.
- Source values, against the 2002 PDF. Table 3 (-6.8, +6.5, -7.0, -3.6, Weitzman -65.5 and -63.3, Reynolds footnote), Table 5 for FRBA (-15.2, +0.67, -0.0), "any constant degree of migration", and the "imaginary example" wording. The source introduces Eq. 14 after "Assuming large Nn and using a linear approximation", a condition the chapter omits at lines 846-858 (raised in 02-X3).

#### Not assessable or unresolved
- All attributions to Toro and Caballero (2005) and to the other unread secondary sources.
- Reviewer-reported simulations were not re-run by the audit, namely the migration experiment in 02-X3 and the null-draw frequencies in 02-X2.
- Claims in 02-X6 and 02-X15 that Table 1 genotypes close the open discrepancy were not re-run. The audit confirmed only that the paper contains the Table 1 caption.
- "Every later chapter" (line 1032). A token search for the partition terms and the chapter's labels finds none in 04b, 04d, 04f, 08b, 10, 10b and 11c. Implicit use is not excluded.
- Dispersion anomalies and leakage checks have no applicable object beyond the reported Monte Carlo errors.

### Minor revision checklist

- GD_BI reading assigned to the right component or restricted (02-X4).
- Intermediate row and limit wording in the mating-meter table (02-X5).
- Worked example genotypes, open discrepancy, possible source errata (02-X6, 02-X15).
- Allelic richness attribution and asymptotic hedge (02-X7; with 02-X11, 02-X32).
- Redundancy summary (02-X8, 02-X33).
- Define y, restore the antecedent at line 966, mark GD_WI-hyb outside the sum (02-X9).
- Credit source results (02-X14).
- Scope the N_e callout, state the authors' equivalence, define contribution variances (02-X16, 02-X27).
- Pig reanalysis qualifiers and the correction section (02-X17).
- Reach statement, opening "minimise" phrase, "underused" (02-X18, 02-X30).
- GD_BS management verdict (02-X19).
- Reading of f_ij and its condition (02-X20).
- Detours, provenance prose, schematic, E-NE, A-NE, bare theta (02-X21, 02-X28, 02-X29).
- Broken notation references (02-X25, 02-X31).
- Species bullets and maize reconciliation (02-X26).
- Pool B usage assertion (02-X35).

### Broad-interest / significance readout

All three reports place the value inside the book and in conservation and hybrid-breeding practice, as exposition with verification. None claims research novelty or outstanding importance in the journal sense. The value outside the book depends on the management reading being sound (K1, K2).

### Most important issues to resolve before a strong Nature-style case is established

1. K1, the interpretation of the f-bar decomposition (blocking in one report, major in all three).
2. K4 and 02-X31, a confirmed source misattribution and confirmed broken references, both cheap to fix.
3. K2, state whether the partition describes the genotyped set or estimates a population.
4. K3, scope the N_e doubling.
5. 02-X23, 02-X24 and 02-X13, define the comparator, interpret the hybrid table, and derive or label the prescriptions.

## Risk / unsupported claims

- "To the *loss* of diversity" and "the whole mechanism of the inverted conclusions" (lines 336-337, 345-346).
- "Often the more relevant criterion for pre-breeding" as the authors' statement, and "valid asymptotically" (lines 983-989).
- "Independent of theta" for the redundancy result (lines 990-994), which rests on a cached external analysis with no producer.
- Doubling of N_e in the callout and at lines 1009-1010 without its condition.
- Management prescriptions without derivation or source (lines 583-601, 759-765, 999-1000).
- "The object every later chapter operates on" (lines 1031-1032) and "probably the most underused quantity" (lines 270-271).
- Everything attributed to unread or unavailable sources, as listed under Not assessable.
- The review relied on one chapter plus the record of chapters 00 and 01; the consistency sweep did not run; mutual blindness rests on separate contexts and instructions on a shared filesystem.
