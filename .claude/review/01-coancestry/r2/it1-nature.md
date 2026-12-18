# 01-coancestry, review round 2, iteration 1, external advisory referee (nature-reviewer)

Advisory only. This is not an editorial decision. The book was not edited.

## Review setup

- **Input scope**
  `book/01-coancestry.qmd`, 545 lines, sha1 `6f997671ce0970fdd115e0a44b4e42566be58450`.
- **Assessment boundary**
  A bounded review of one chapter of a scientific book. It is not a manuscript. Nature-style criteria of originality, outstanding importance and interdisciplinary interest apply only in part. The book was not rendered and the test suite was not run. The consistency sweep of the skill (`nature-shared/core/consistency-sweep.md`) did not run, because the installed copy lacks `nature-shared/`.
- **Shared manuscript claim summary**
  The chapter derives the hybrid marker matrix from inbred line genotypes, shows that the sample-centred VanRaden matrix **G** has a zero total and is not a coancestry, defines the molecular coancestry **f** used for diversity in the book, states what its scale is and is not, and relates it to two published treatments.
- **Visible evidence base**
  Chapter source, its frozen render, earlier chapters (`index`, `00`), the record of what `00` establishes (`.claude/review/THREAD.md`, lines 7 to 78 only; open-item lists and the entry for this chapter were withheld from reviewers), package code and tests, and three local PDFs (Caballero and Toro 2002, Meuwissen et al. 2020, Gómez-Romano et al. 2016).
- **Missing materials affecting confidence**
  No local copy was found of Malécot 1948, Falconer and Mackay 1996, VanRaden 2008, Lindgren et al. 1997, Eding and Meuwissen 2001, Nejati-Javaremi et al. 1997 or Toro et al. 2014.
- **Reviewer isolation**
  Three separate subagent invocations with fresh contexts, the same packet, and different emphasis briefs (R1 technical soundness; R2 originality and importance; R3 readership and readability). None was given another report. Limits on independence follow. The three share one underlying model, so their errors can be correlated. All load the same project instructions (`CLAUDE.md`), which already state that diversity uses **f** and not **G**. File separation rested on instructions, not on a sandbox.
- **Transcription**
  The reviewer contexts could not write report files, so each returned its report as text. The reports below were copied by script from those returns. The only additions are the `01-X` numbers on the Concern ID lines.

---

## Reviewer 1

Emphasis, technical soundness and technical failings. File paths are relative to the repository root. The material is `book/01-coancestry.qmd` (sha1 matches the packet; the stored md5 in the frozen `html.json` matches the source, so the rendered numbers belong to this text). "My computation" means a run in my own folder on the working-tree package at the teaching scale (25 + 25 lines, 2000 markers, seed 1). I did not run the test suite and did not render the book.

### Overall assessment

The algebra of the chapter is largely correct and unusually well asserted in code. The expanded form of the molecular coancestry, the map from it to the 0.5-centred matrix, the zero total of the sample-centred matrix and the finite-population expectation of a subset sum all hold. The weakness is in what is concluded from them. The chapter shows that a sample-centred G is not a coancestry and gives zero on the set that centred it. It then states that this matrix cannot measure diversity. On the chapter's own objects the quadratic form it dismisses is a drift measure against the frozen base that the chapter later invokes, and a cited source and a later chapter both use such matrices for diversity management. The second problem is that the contrast on invertibility omits that f is itself singular on these hybrids. Both can be repaired by narrowing and completing the text, without new data.

### Who would be interested in the results, and why

Readers who implement optimal contribution or subset selection with markers, in plant breeding, animal breeding and conservation genetics, because the choice of relationship matrix decides which aspect of diversity a constraint controls. Students would use the chapter as the reference definition of the matrix for the rest of the book.

### Major strengths

- The central identities are checked against a literal oracle and against a second algebraic form (`book/01-coancestry.qmd:298-305`), and the diagonal identity is asserted on every hybrid (`:354`).
- @eq-g05 is correct. My computation of the explicit dosage form agrees with 4f - 2 to about 2e-16.
- The subset expectation is correct, and the Monte Carlo mean (75.71) lies within two standard errors (0.107) of the formula (75.52).
- The quoted passages I could compare with local PDFs (the Meuwissen 2020 abstract and its pages 3 and 4, the Gómez-Romano 2016 discussion, Caballero and Toro 2002 page 292) are faithfully worded.
- The three assertions attributed to `tests/testthat/test-metrics.R` are present (lines 13-17, 27-31, 33-40), and the stated limit of their coverage is appropriately candid.

### Major Concerns

**Concern ID** R1-M1 (01-X1)

**Axis** claim-moderation

**Severity** Major

**Blocking** Yes

**Claim pointer** The VanRaden matrix cannot measure diversity, one matrix predicts traits while the other measures diversity, and the subset quadratic form on G is not a coancestry of the subset because it is referred to the sample's own frequencies.

**Evidence pointer** `book/01-coancestry.qmd:17, 74, 82-86, 166-170, 201-211, 481-497, 505`; `book/05-genomic-era.qmd:36-37, 465-467, 1859-1866`; `R/00_data.R:99-101, 164, 173`; `R/01_metrics.R:214-227`; Meuwissen 2020 PDF pages 1, 2 and 4; Gómez-Romano 2016 PDF page 12.

**Concern** For a set S of size n, Z'1_S = 2n(p_S - p), so (2n^2)^-1 1_S'G 1_S = sum_k (p_Sk - p_k)^2 / sum_k p_k(1 - p_k). Here p is identical to `ctx$p0`, the frozen base (confirmed numerically). The quantity the chapter calls `theta_S_on_G` is therefore, for any subset, the ratio-of-sums form of F_drift. With method 2 weighting, (1/2) c'G_VR2 c is exactly the F_drift returned by `freq_metrics()`. My computation gives 0.029806 (G) against 0.030230 (F_drift) at n = 20, 0.0026007 against 0.0026036 at n = 100, a correlation of 0.9998 over 500 random subsets, and agreement of the method 2 form with F_drift to all printed digits. On the whole population F_drift and F_hom are both 0, so the zero of @tbl-g-sums is also the correct drift of the base from itself. The objection at lines 168-170 (measured against the sample's own frequencies) applies equally to F_drift, which lines 493-495 present as the quantity that f fails to pin and that is computed "against the frozen base". The callout statement that "the reference moves with the set" does not describe a G computed once on the candidates and then subsetted, which is the object the chapter computes. Chapter 5 states that constraining a VanRaden G constrains drift (lines 36-37 and 465-467), and that sample centring is this book's construction, not claimed to be VanRaden's (lines 1859-1866). Chapter 1 presents the sample-centred form as "VanRaden's first parametrisation" with no such disclosure. Finally, the quotation from the Meuwissen abstract at lines 483-486 stops immediately before the companion result, that drift-based matrices "following VanRaden" gave low drift at the expense of a high rate of increase in homozygosity. The Gómez-Romano passage likewise offers, as an intuition, that cross-product matrices attempt to keep gene frequencies unchanged (while rare alleles may still be lost), which the chapter reduces to saying that the choice between matrices depends on the objective. This falls short of the promise at lines 21-22 to report what a source does and does not say.

**Why it matters** This contrast is the stated justification for the chapter and for the book's convention. A reader would conclude that VanRaden matrices have no place in diversity management, which the chapter's own algebra, a cited source and a later chapter contradict.

**Resolution test** Narrow the claim to what is shown (a sample-centred G is not a coancestry and must not enter theta, GD or N_s). State the subset identity above, preferably with an asserting chunk, and name it as a drift-type measure relative to the candidate frequencies. Say that the sample centring is the book's choice. Report both halves of the Meuwissen result. Revise lines 17, 74, 201-211 and 505 to match.

**Concern ID** R1-M2 (01-X2)

**Axis** mechanism-evidence

**Severity** Major

**Blocking** No

**Claim pointer** G is singular, which is the non-invertibility the authors hold against centred matrices, whereas positive definiteness should hold for the allelic-similarity matrix, which the chapter identifies with @eq-f-molecular.

**Evidence pointer** `book/01-coancestry.qmd:395-400, 412-422`; `book/05-genomic-era.qmd:1842, 1936` (@eq-era-rank); Gómez-Romano 2016 PDF page 12.

**Concern** On the hybrids of this chapter f is not positive definite. My computation gives rank 49 for f and 48 for G with N = 625 (50 lines), and a smallest eigenvalue of f of about -4e-13 (zero to round-off). Chapter 5 proves that the rank of f is bounded by the rank of the parent-usage matrix. Centring therefore accounts for one lost dimension out of several hundred. The source also qualifies its statement (missing genotypes can destroy positive definiteness, and sibs with identical haplotypes in a region or fewer markers than candidates can make the matrix non-invertible), and none of this is reported.

**Why it matters** A reader comparing the two matrices would infer that f can be inverted and G cannot. Inverting f on this A x B factorial fails.

**Resolution test** State that f is positive semi-definite and, for factorial hybrids, heavily rank deficient, that centring costs one further dimension, and point to @sec-era-step7. Report the source's conditions.

### Minor Comments

**Concern ID** R1-m1 (01-X3)

**Axis** writing-clarity

**Severity** Minor

**Affected element** The term "panel floor" and the inference drawn from it.

**Evidence pointer** `book/01-coancestry.qmd:310-318, 453-455`; @tbl-f-summary and @tbl-panel-floor.

**Issue** The quantity is the mean of all entries of f, not a lower bound. The minimum of f (0.6448) lies below it (0.6719), and in my computation 81 % of off-diagonal entries do too. At lines 453-455 the panel floor is then used to conclude that G_0.5 is not zero for unrelated individuals. By the chapter's own distinction (lines 310-317), the expectation for unrelated individuals is set by the base-population floor of @eq-hp-ibs-ibd, which exceeds 1/2 only when base frequencies differ from 0.5. The panel mean does not establish it.

**Required correction** Call it the panel mean (also where `book/02-subdivided.qmd` reuses the term) and rest the statement about unrelated individuals on the base-population floor.

**Concern ID** R1-m2 (01-X4)

**Axis** writing-clarity

**Severity** Minor

**Affected element** Interpretation of @eq-g05.

**Evidence pointer** `book/01-coancestry.qmd:449-451`.

**Issue** "The constant that @eq-g05 removes is G_0.5 = 4(f - J/2)" says that the removed constant is a matrix equation. The sentence is broken at the point where the meaning of the one half is explained.

**Required correction** For example, "Writing G_0.5 = 4(f - J/2), the constant removed from f is one half, which is the base-population floor ...".

**Concern ID** R1-m3 (01-X5)

**Axis** statistical-rigor

**Severity** Minor

**Affected element** The geometric reading of the subset sum, and one code comment.

**Evidence pointer** `book/01-coancestry.qmd:163-168, 195-197`.

**Issue** "It is n^2 times the scaled squared distance" follows a sentence about the expectation and its factor, but the identity belongs to the realised form 1_S'G 1_S. The comment "closed form, exact given sum(G) = 0" is also misplaced, since `E100_exact` uses `sum(G)` and holds for any matrix; it is its equality with `E100` that requires a zero sum.

**Required correction** Name the quadratic form as the subject and reword the comment.

**Concern ID** R1-m4 (01-X6)

**Axis** claim-moderation

**Severity** Minor

**Affected element** Independence of the heterozygous fraction from divergence.

**Evidence pointer** `book/01-coancestry.qmd:373-386`; `book/03-simulating-crosses.qmd:319-324`.

**Issue** The paragraph opens on a realised identity and then says "It is not set by how far apart the heterotic pools are", which is true only in expectation (the qualifier arrives later). "What GD_BS gains, GD_T loses" carries the same unstated qualifier. The text then says that @sec-simulating-crosses "measures the heterozygous fraction flat" with one pair of pools per point, whereas that section says the single draws cannot separate a flat line from a small trend and that replicate means and the expectation carry the flatness.

**Required correction** Insert "in expectation" at the start and cite the replicate draws and the expectation as the evidence.

**Concern ID** R1-m5 (01-X7)

**Axis** claim-moderation

**Severity** Minor

**Affected element** "The two derivations of this section ... are independent".

**Evidence pointer** `book/01-coancestry.qmd:424-429, 473-478`; `book/references.bib` entries `gomezromano2016`, `meuwissen2020`, `toro2014`.

**Issue** No evidence of independence is offered, and the bibliography entries show shared authors among the three works. The second route is moreover a sentence saying that the fixed-base matrix is "proportional to homozygosity and molecular coancestry", so it names the same matrix and the formula is the chapter's own. The chapter also derives an affine, not a proportional, relation (4f - 2J) and does not remark on the difference.

**Required correction** Drop "independent" and note that the source says proportional while the algebra here gives an affine map.

**Concern ID** R1-m6 (01-X8)

**Axis** data-resource-quality

**Severity** Minor

**Affected element** Citation of Caballero and Toro 2002.

**Evidence pointer** `book/01-coancestry.qmd:219, 247-252`; Caballero and Toro 2002 pages 291 and 292.

**Issue** The definition of molecular coancestry by identity in state is on page 291, not 292. Page 292 also gives the relation 1 - f_m = (1 - sum p^2)(1 - f), which is algebraically the expectation written at lines 247-252, and warns that "the use of this transformation is not without problems". The chapter cites that page but reports neither.

**Required correction** Fix the page, attribute the relation and carry the caveat.

**Concern ID** R1-m7 (01-X9)

**Axis** claim-moderation

**Severity** Minor

**Affected element** "A constraint on theta_S computed from f pins the homozygosity lens only".

**Evidence pointer** `book/01-coancestry.qmd:491-497`; `book/00-hybrid-programme.qmd:682-692`.

**Issue** theta_S fixes the unweighted mean expected heterozygosity. The F_hom that the sentence refers the reader to is a mean of per-marker ratios and is not fixed by it. In 3000 random sets of 40 hybrids (my computation, seed 9) the correlation between theta and F_hom was 0.78, and sets with theta equal to within 2e-6 differed in F_hom by up to 0.017, with F_hom ranging from -0.004 to 0.029 overall. The following sentence defers the consequence to places "where those metrics are reported" without a cross reference.

**Required correction** Say that the constraint pins GD (mean heterozygosity), not F_hom exactly, and add the cross reference.

**Concern ID** R1-m8 (01-X10)

**Axis** writing-clarity

**Severity** Minor

**Affected element** Statements about what earlier text established.

**Evidence pointer** `book/01-coancestry.qmd:8-12, 232-237`; `book/00-hybrid-programme.qmd:107, 442, 634-635, 648, 662`.

**Issue** The pointer to @eq-hybrid-dosage sits in @sec-hp-cycle, not in @sec-hp-popgen. "What this chapter adds is that F_i is numerically the fraction of markers at which i is homozygous" is not new, since Chapter 0 defines the molecular F_i that way and asserts s_i = (1 + F_i)/2 on every hybrid.

**Required correction** Correct the pointer and present the identity as recalled.

**Concern ID** R1-m9 (01-X11)

**Axis** reproducibility

**Severity** Minor

**Affected element** The code meant to show the implementation of G.

**Evidence pointer** `book/01-coancestry.qmd:87-94`; rendered output in `book/_freeze/01-coancestry/execute-results/html.json`.

**Issue** `args(vanraden_G)` renders as `function (M)` followed by `NULL`. It does not show the returned list, and no chunk checks that `ctx[["G"]]` equals @eq-vanraden-g, in contrast with the printed and asserted code for f.

**Required correction** Print the function body or assert @eq-vanraden-g against `ctx[["G"]]`.

**Concern ID** R1-m10 (01-X12)

**Axis** reproducibility

**Severity** Minor

**Affected element** The description of the package convention.

**Evidence pointer** `book/01-coancestry.qmd:519-526`; `R/11_stage2.R:28`; `R/14_cycles.R:55`; `R/01_metrics.R:60-77`; `book/03-simulating-crosses.qmd:497`; `book/05-genomic-era.qmd:1878`.

**Issue** The text says `ctx[["G"]]` appears only where traits are predicted. My search of `R/` found no function that reads it, two pipeline constructors set it to `NULL`, and later chapters read it for diagnostics. The frequency-based metrics are described as computed from `colMeans` and `ctx[["p0"]]`, but `theta_from_freq()` and `he_nei()` use no base frequencies.

**Required correction** Say where G is read, and attach `p0` only to the metrics that use it.

**Concern ID** R1-m11 (01-X13)

**Axis** mechanism-evidence

**Severity** Minor

**Affected element** Heterosis read from marker heterozygosity.

**Evidence pointer** `book/01-coancestry.qmd:41-46, 343-347`.

**Issue** The text moves from "markers where the two lines differ" to a sum of dominance effects "over exactly these loci". This holds when the markers are the causal loci. With markers as proxies, the heterozygous marker set is not the set over which d_k is summed.

**Required correction** State that assumption where the sum is introduced.

**Concern ID** R1-m12 (01-X14)

**Axis** figures-and-tables

**Severity** Minor

**Affected element** Notation and one table caption.

**Evidence pointer** `book/01-coancestry.qmd:264, 279-280, 320-338, 395-398`.

**Issue** In the allelic-similarity formula k and l index alleles although k indexes markers elsewhere. The cost O(n^2 m) uses n for the number of individuals, while N is the number of hybrids and n the subset size. @tbl-panel-floor does not report how many markers each filter keeps (771 above 0.30 and 611 below 0.15, of 2000, in my computation).

**Required correction** Use other allele indices, write O(N^2 m) and add the marker counts.

### Technical failings that need to be addressed before the case is established

R1-M1 (blocking). R1-M2 should be corrected with it, since both concern the contrast between the two matrices, though it does not block.

### Assessment against Nature-style criteria

Originality
This is a teaching chapter, so original research is not expected of it. The identities are standard or short derivations, and the chapter claims no priority.

Scientific importance
High within the book, since the later coancestry-based diversity results rest on this matrix. Outstanding importance beyond that is not a fair criterion for this material.

Interdisciplinary readership
The question of which similarity matrix to constrain matters to breeding and conservation readers. The present framing as a failure of one matrix could mislead those coming from outside.

Technical soundness
The equations I checked agree with the code. Citations that I could check are worded correctly, apart from the page number and the selective scope noted above. The interpretive claim in R1-M1 is not established. Falconer and Mackay chapter 14, Malécot 1948, VanRaden 2008, Lindgren 1997, Eding and Meuwissen 2001, Toro 2014 and the original of Nejati-Javaremi 1997 were not assessable, as I found no local copy (the last formula agrees with its reproduction in Gómez-Romano 2016).

Readability for nonspecialists
The opening and the sectioning are clear and the numbers are reproducible from visible code. Density rises sharply in the section on published sources, which depends on terms (F_drift, F_hom, optimal contributions) defined elsewhere, and the chapter has no figure showing the two matrices side by side.

### Recommendation posture

The central contrast is currently not established as worded. I would be supportive once R1-M1 is resolved by narrowing the claim and R1-M2 is corrected; neither needs new data.

---

## Reviewer 2

Emphasis on originality and scientific importance. Unless another path is given, line numbers refer to `book/01-coancestry.qmd`. This is a bounded review of one book chapter, so the Nature criteria of originality and interdisciplinary interest apply only in part.

### Overall assessment

The chapter claims to supply the computation of the molecular coancestry matrix **f**, to show that the VanRaden matrix **G** fails as a diversity measure, and to place **f** within published work (lines 13-22, 388-394). The first claim is established. The algebra of @eq-g-sum-zero, @eq-f-matrix and @eq-g05 is correct, and the chunks assert the main identities on the teaching data. No claim of research novelty is made, and none would be warranted for these identities.

The weaker part is the interpretation. The contrast between the two matrices is stated more broadly than the algebra supports, and the support drawn from prior work is presented as stronger and more favourable than the local copies of the sources allow. Each problem can be repaired by narrowing or correcting text, with at most one short added demonstration.

Sources checked directly were the local PDFs of Caballero and Toro (2002), Meuwissen et al. (2020) and Gómez-Romano et al. (2016). I found no local PDF in `reference/papers/` for VanRaden (2008), Lindgren et al. (1997), Malécot (1948), Eding and Meuwissen (2001), Nejati-Javaremi et al. (1997), Toro et al. (2014) or Falconer and Mackay (1996), so attributions to them are not assessable here.

### Who would be interested in the results, and why

Hybrid breeders who constrain diversity during selection, because the choice of matrix decides what the constraint controls. Teachers and students of quantitative genetics, for a worked link between identity in state, the centred relationship matrix and the fixed-base matrix. Readers in conservation and animal breeding, mainly as a check on how their literature transfers to inbred-line hybrids.

### Major strengths

- The chapter separates what a source says from what the book infers (lines 415-417, 429-430) and states that the agreement it reports is "not a proof" that **f** is the right matrix to constrain (lines 477-479).
- The paragraph on the scale of **f** (lines 242-259) moderates the claim well. It says that the level of **f** depends on the marker panel and is not an absolute coancestry.
- The central identities are executable and asserted (lines 298-305, 333-338, 354-359, 460-467).
- The quoted strings I compared with the three local PDFs match their wording.
- The chapter reports an adverse finding about the family of matrices it adopts (lines 481-497).

### Major Concerns

**Concern ID** R2-M1 (01-X15)

**Axis** claim-moderation, technical soundness

**Severity** Major

**Blocking** No. The narrower result (**G** centred on sample frequencies is not a group coancestry and must not replace **f** in θ_S) survives, and the definition of **f** is unaffected.

**Claim pointer** **G** predicts traits and cannot measure diversity, because its reference moves with the set being measured.

**Evidence pointer** Lines 16-18, 74, 112-114, 168-170, 203-209, 230-231, 499-512 and 523-526; `R/00_data.R:99` and `R/00_data.R:164-173`; `R/01_metrics.R:227`; `book/05-genomic-era.qmd:450` and `:466`; Meuwissen et al. (2020), pp. 1 and 6.

**Concern** On the book data the centring vector of `ctx[["G"]]` is identical to the frozen base `ctx[["p0"]]` (maximum difference 0). For any selected subset S the reference therefore does not move with S. Substituting this **G** into the expression of lines 112-114 gives Σ_k(p_Sk − p_0k)² / Σ_k p_0k q_0k, an allele-frequency drift from the base pooled over loci. Over 2000 random subsets of 100 hybrids the two sides differed by at most 9.8e-17. With the per-locus (second VanRaden) standardisation at p_0, the same expression equals the book's `F_drift` to within 4.6e-17. The chapter names this drift as the quantity that **f** does not pin (lines 492-496), and chapter 5 states that it "is exactly the quantity constrained when `G_VR2` goes into the optimiser". Meuwissen et al. manage diversity with base-centred VanRaden matrices. Lines 168-170 concede a well-defined distance but describe it as measured against the sample's own frequencies and do not identify it as drift. Lines 523-526 separate the frequency-based metrics from **G** as a matter of code, without saying that `F_drift` is itself a quadratic form of this type. The statements that **G** "cannot measure diversity" and that the reference moves with the set therefore mislead for every proper subset of the candidate pool. The sentence at lines 230-231 on negative values is right for **f** but should not extend to coancestry-type matrices in general, since **G**_0.5, which the chapter presents as the same matrix up to an affine map, may be negative (line 441).

**Why it matters** This is the chapter's headline contrast and the main case for its importance. A reader will conclude that centred matrices carry no diversity information, whereas on subsets they carry the second lens the book relies on later. The demonstrated failure (S equal to the whole pool) is also a set that no selection evaluates. In my own check (greedy heuristic, no trait index, one dataset), minimising each quadratic form at n = 100 gave sets sharing 22 hybrids, with `F_drift` of 0.0063 for the **f** choice and 0.000044 for the **G** choice, and θ on **f** of 0.6697 and 0.6720 against a random mean of 0.6731. Across random subsets of that size the correlation between the θ values on the two matrices was 0.46. This is a stronger and more useful argument for non-interchangeability than the one shown.

**Resolution test** Restate the claim as one about group coancestry and gene diversity. Say that on subsets of the frozen pool **G** measures displacement from p_0, give the identity, and limit the callout's "same data" argument to the case where the measured set defines the centring. Preferably show one subset comparison in which the two matrices choose differently.

**Concern ID** R2-M2 (01-X16)

**Axis** novelty-significance, attribution

**Severity** Major

**Blocking** No. Removing the claim leaves the algebra intact.

**Claim pointer** The allelic-similarity route and the fixed-base route are independent derivations that land on the same matrix.

**Evidence pointer** Lines 424-430 and 475-479; `book/references.bib:151-160`, `:180-187` and `:198-205`; Meuwissen et al. (2020), pp. 3, 6 and 13-15.

**Concern** The two routes are not independent. Gómez-Romano et al. (2016) and Meuwissen et al. (2020) share an author (Woolliams). Meuwissen takes the link between **G**_VR0.5 and molecular coancestry from Toro, Villanueva and Fernández (2014), and two of those three are authors of Gómez-Romano. Meuwissen also cites Gómez-Romano (2016). The definition of **f** used here comes from Caballero and Toro (2002). Mathematically, the agreement is the one-line identity of @eq-g05 between two ways of writing identity in state at biallelic loci, and p. 6 of Meuwissen introduces **G**_0.5 through expected progeny homozygosity, citing Toro. The match is definitional.

**Why it matters** Independence is what would turn the match into corroboration for "`f` is not an ad hoc substitute". It is asserted and not shown, and the visible record contradicts it. The following disclaimer ("not a proof") does not withdraw it.

**Resolution test** Delete "independent". Say that the two treatments come from a connected literature and agree by definition, so that the section documents prior use rather than independent support.

**Concern ID** R2-M3 (01-X17)

**Axis** claim-moderation, faithful attribution

**Severity** Major

**Blocking** No. The quoted passages are accurate, and chapter 5 reports part of the omitted result.

**Claim pointer** The section reports what each source says and "what each says against it", and a θ_S constraint on **f** pins the homozygosity lens.

**Evidence pointer** Lines 390-394 and 481-497; Meuwissen et al. (2020), pp. 1, 13 and 14; `book/05-genomic-era.qmd:670-687`.

**Concern** The most consequential point Meuwissen makes against homozygosity-based management is comparative, and it is absent. The abstract reports that IBD-based matrices "limited both drift and the homozygosity-based rate of inbreeding to their target values" and gave the highest gain per percent of inbreeding. Page 13 adds that the near absence of heterozygosity loss on the marker panel under GOC_0.5 came with more drift and more loss of heterozygosity at unmonitored neutral loci than under IBD-based management. Page 14 argues for IBD-based measures in conservation schemes. Line 493 then says the constraint "pins the homozygosity lens only", without the restriction to the managed markers that the quotation at lines 484-486 itself contains. The section also does not say that these results come from repeated-generation optimal contribution schemes, which differ from one round of selection among F1 hybrids.

**Why it matters** The reader cannot judge the significance of adopting **f** without knowing that the cited comparison favoured another class of matrix. "Pins the homozygosity lens" overstates what the constraint secures, since the source limits that control to the markers used for management.

**Resolution test** Add the IBD-based comparison with its setting, or point from this section to the chapter 5 passage. Qualify line 493 to the markers entering **f**. State what does and does not transfer to a single round of hybrid selection.

**Concern ID** R2-M4 (01-X18)

**Axis** claim-moderation, faithful attribution

**Severity** Major

**Blocking** No. The use of **f** in θ_S as shown in this chapter does not require invertibility.

**Claim pointer** Centred matrices are objected to as non-invertible, **G** is singular, and for the allelic-similarity matrix the authors say positive definiteness should hold.

**Evidence pointer** Lines 413-422; Gómez-Romano et al. (2016), p. 12; `book/05-genomic-era.qmd:1935-1936`.

**Concern** The source says positive definiteness "should hold" and continues at once with "However, in practice". It states that missing genotypes can make the matrix non-positive definite, and that the inverse may not exist, especially for small regions, for example when sibs share haplotypes, and also with fewer SNPs than candidates. Only the favourable half is reported. On the book data **f** is as singular as **G**. I obtain numerical rank 49 for **f**, 49 for **G**_0.5 and 48 for **G**, each of order 625 (eigenvalues above 1e-8 of the largest), consistent with hybrids built from 50 lines.

**Why it matters** Placing the singularity of **G** beside the positive-definiteness remark implies that **f** escapes the objection. It does not on the very data used. A reader who later inverts **f** or passes it to a solver requiring positive definiteness would be misled. A later chapter gives the rank bound, but this section does not.

**Resolution test** Report the source's caveats, state that **f** on a hybrid factorial is rank deficient (rank at most the number of lines, with a pointer to @eq-era-rank), and say that singularity does not separate the two matrices here.

### Minor Comments

**Concern ID** R2-m1 (01-X19)

**Severity** Minor

**Affected element** Attribution to Caballero and Toro (2002).

**Evidence pointer** Lines 219 and 243-252; the paper, pp. 291-292.

**Issue** The definition of molecular coancestry by identity in state is on p. 291, not p. 292. Page 292 says the molecular and pedigree results coincide "if" the base has infinitely many loci with all alleles different, which the chapter renders as "only if". The same page then gives 1 − f̄_m = (1 − Σp_k²)(1 − f̄), algebraically the mean form of the floor relation at lines 248-252, cites Caballero and Toro (2000) for it, and warns that its use "is not without problems". Neither the prior statement nor the warning is mentioned.

**Required correction** Cite p. 291 for the definition, use "if" or mark "only if" as the book's reading, and credit the relation and its caveat.

**Concern ID** R2-m2 (01-X20)

**Severity** Minor

**Affected element** Description of the matrix of Meuwissen et al.

**Evidence pointer** Lines 425-441; the paper, pp. 3, 4 and 6; `book/05-genomic-era.qmd:165`.

**Issue** The chapter quotes "proportional to homozygosity and molecular coancestry" and then derives a matrix that is affine in **f**, hence not proportional to it, without reconciling the two. It also says the paper writes **G**_VR0.5 where the book writes **G**_0.5, but the paper itself uses **G**_0.5 on pp. 4 and 6 and describes its elements on p. 6 as proportional to expected progeny homozygosity.

**Required correction** Note both names, state that the affine form derived here differs from the paper's wording, and say that it was not checked against Toro et al. (2014), as chapter 5 already does.

**Concern ID** R2-m3 (01-X21)

**Severity** Minor

**Affected element** Scope of the prediction claim.

**Evidence pointer** Lines 85-87.

**Issue** "The right matrix" for GBLUP is stronger than the chapter supports. The matrix is one additive parametrisation (the chapter calls it the first), applied here to F1 hybrids whose merit the book elsewhere treats as including dominance. Whether VanRaden (2008) supports the wording is not assessable here.

**Required correction** Call it a standard additive relationship matrix for GBLUP and note that it carries no dominance term.

**Concern ID** R2-m4 (01-X22)

**Severity** Minor

**Affected element** Explanation of the constant in @eq-g05.

**Evidence pointer** Lines 449-451.

**Issue** "The constant that @eq-g05 removes is **G**_0.5 = 4(**f** − ½**J**)" equates a constant with a matrix and does not parse.

**Required correction** State that **G**_0.5 removes the constant one half from **f** and rescales by four.

**Concern ID** R2-m5 (01-X23)

**Severity** Minor

**Affected element** Notation in the allelic-similarity formula.

**Evidence pointer** Lines 396-399, compared with lines 222-224.

**Issue** The index k denotes an allele copy here and a marker elsewhere in the chapter, and f_ij denotes a single-locus quantity here and a genome mean elsewhere.

**Required correction** Use other allele indices and a locus subscript.

**Concern ID** R2-m6 (01-X24)

**Severity** Minor

**Affected element** Forward promise on the consequence of the drift gap.

**Evidence pointer** Lines 496-497.

**Issue** "Measured where those metrics are reported" names no section for the measurement, so the promise cannot be followed.

**Required correction** Give the section reference.

### Technical failings that need to be addressed before the case is established

No blocking concern was identified from the supplied material. The priorities are R2-M1 (scope of the contrast between **G** and **f**) and R2-M2 to R2-M4 (what prior work does and does not support).

### Assessment against Nature-style criteria

**Originality**
Limited, as is appropriate for a teaching chapter. The identities are elementary and the chapter does not claim them as new. It marks the affine map and the range guarantee as its own derivation and inference. The one claim of added corroboration, independence of two routes, does not hold (R2-M2).

**Scientific importance**
High within the book and useful within the field, because the matrix choice sets what later optimisation constrains. The dichotomy is overstated where the two matrices are cast as predicting versus measuring diversity (R2-M1), while the practical consequence for subset selection, which would support the chapter's importance, is not shown.

**Interdisciplinary readership**
The criterion applies weakly. Conservation and animal breeding readers would gain from the contrast once the setting of the cited simulations is stated (R2-M3).

**Technical soundness**
I found no algebraic error in the equations I checked, and the independent pool-frequency draws assumed at lines 374-383 agree with `simulate_lines()` in `R/00_data.R`. The weaknesses are interpretive and concern attribution (R2-M1 to R2-M4). I did not render the book or run its tests.

**Readability for nonspecialists**
The opening and the section structure are clear. Lines 106-119 and 363-385 compress several ideas and forward references into single paragraphs, and a short statement of the take-away after each would help. See also R2-m4 and R2-m5.

### Recommendation posture

Supportive if the major concerns are resolved. The definition and computation of **f** are sound. The contrast with **G** and the account of prior support should be narrowed and completed before the chapter's wider argument is taken as established.

---

## Reviewer 3

### Overall assessment

This is a bounded review of one book chapter (`book/01-coancestry.qmd`), with weight on readability for readers outside the specialty. The core route (line genotypes, hybrid dosage, within-individual frequency, then the molecular coancestry matrix) is clear, is shown in code, and is backed by executed assertions. The main problem is the message a reader takes away about the VanRaden matrix. The chapter shows that its total is zero over the whole candidate set and concludes broadly that it cannot measure diversity. On a selected subset, which is what a breeder works with, the same quadratic form measures the drift component of diversity that the chapter later says `f` does not control. The rest of the difficulty is density, order of definitions and a few sentences that cannot be parsed as written.

Basis of checks. The `hash` in the frozen render equals the MD5 of the current source, so the rendered tables belong to this text. Numbers marked "my computation" come from R run in my own folder with `pkgload::load_all` on the working tree, at the teaching configuration (25 + 25 lines, 2000 markers, seed 1).

### Who would be interested in the results, and why

Hybrid breeders who set a diversity budget need to know which matrix to put in the constraint. Animal breeders who use genomic relationship matrices in optimal contributions, conservation geneticists and germplasm curators who compare marker-based kinship across panels would also care, because the chapter speaks directly to the choice between centred and uncentred matrices. Quantitative scientists from other fields can follow the linear algebra, although they will need more glossing of genetic terms and a plainer statement of consequences.

### Major strengths

1. The path from `M^L` to `X` to `f` is short and explicit, with the coding of each matrix stated, including the warning that `vanraden_G()` and `molecular_coancestry()` take different codings (`book/01-coancestry.qmd:26-62`, `:94-97`).
2. Identities are asserted against a second computation (the literal double sum, the stacked cross-product, the diagonal, the heterozygous fraction and `G_0.5 = 4f - 2J`), so a nonspecialist can see them hold (`:298-305`, `:352-359`, `:460-467`). I rechecked the `G_0.5` algebra by hand.
3. The chapter states what the scale of `f` is not, and gives the practical rule to compare sets on the same markers, with a table showing how far the level moves with the marker subset (`:243-259`, `:310-338`).
4. Source use is unusually explicit about what is quoted and what is the chapter's own inference. The quoted passages I checked in the local PDFs match (the Meuwissen abstract sentence and the Methods statement on `G_0.5`, the range statement of Gomez-Romano and colleagues, and the condition of Caballero and Toro on distinct alleles).
5. The limits are stated, including that agreement of two routes is not proof that `f` is the right matrix to constrain (`:477-479`).

### Major Concerns

**Concern ID** R3-M1 (01-X25)

R3-M1 [claim-moderation]

**Severity** Major

**Blocking** No

**Claim pointer** The VanRaden matrix cannot measure diversity, its use is trait prediction, and it must not be substituted for `f` in a diversity role.

**Evidence pointer** `book/01-coancestry.qmd:74` (heading), `:156-170`, `:201-210`, `:390-393`, `:481-497`, `:503-513`; `R/00_data.R:99` and `:173`; `book/05-genomic-era.qmd:175` and `:466-467`; `book/02b-response.qmd:780-781`.

**Concern** The decisive demonstration uses the whole population, where the zero is an identity and where no selection is made. For a subset the chapter says the quadratic form is "a well-defined distance" but "not a coancestry of the subset", and does not say what diversity quantity that distance is. `G` is centred on `colMeans(M) / 2` over the candidates, which equals the frozen base `p0 = colMeans(X)`. It follows that `1_S' G_SS 1_S / (2 n^2)` equals the sum over markers of `(p_S - p0)^2` divided by the sum of `p0 (1 - p0)`. This is the ratio-of-sums form of `F_drift`, the quantity that lines 493-495 say a constraint on `f` does not pin. My computation on 500 random sets of 40 hybrids (seed 5) gives a largest absolute difference of 1.5e-16 between the two expressions, a correlation of 0.998 between the `G` quantity and `F_drift` from `freq_metrics()`, and a correlation of only 0.66 with `theta` on `f`. The `G` quantity is 0.081 for truncation on the index, against a random-set median of 0.010 and 0.0072 for the greedy plan on `f` alone. So `G` does register a diversity loss of a selected set, in the drift sense. The section on published work promises to report what each source says against the use of `f` (lines 391-393) and quotes the Meuwissen abstract on the cost of homozygosity-based management, but omits the sentence that follows in the same abstract, "When genomic relationship matrices were based on drift, following VanRaden and as in GCTA, drift was low at the expense of a high rate of increase in homozygosity." The abstract also reports that IBD-based matrices limited both. A later chapter lists `G_VR1` and `G_VR2` under the drift lens. The callout's general rule (lines 207-209) is also hard to reconcile with `F_drift` being referred to the frequencies of the candidate set, where it too is zero for the whole set (my computation).

**Why it matters** This is the practical consequence a breeder or an outside scientist most needs. The real choice is which loss to constrain, homozygosity or drift. A reader who uses VanRaden-type matrices in optimal contributions will conclude that the practice is invalid, then meet it in later chapters as a diversity constraint. The narrower claim, that `G` cannot supply `theta_S = 1 - GD_S` and so cannot replace `f` in this book's loss budget, is established, which is why the concern is not blocking.

**Resolution test** Limit the heading, callout and role table to the quantity `G` cannot supply (group coancestry and gene diversity of a set). State at lines 156-170 what the subset quadratic form measures relative to the candidate frequencies, ideally with one assertion in the existing chunk; the random-subset expectation there then gains a clear purpose as the displacement expected from sampling alone. Report the drift half of the Meuwissen result beside the homozygosity half. Show one selected subset (truncation, for example) scored on both matrices, and add to the role table what each matrix measures on a subset and against which reference.

### Minor Comments

**Concern ID** R3-m1 (01-X26)

R3-m1 [writing-clarity]

**Severity** Minor

**Affected element** Order of definitions in the first failure demonstration, and the meaning of the status number.

**Evidence pointer** `book/01-coancestry.qmd:107-119`, `:140-154`, `:213-224`; `book/90-notation.qmd:734-737`.

**Issue** `theta_S` and `N_s` are written and computed on `f` about 70 to 100 lines before `f` is defined. The reader is told `N_s` is "not a head count either" without being told what head count it would otherwise be. The notation appendix says this (unrelated non-inbred individuals on coancestry measured against a base), the chapter does not. The table of values from about 0.69 to 0.74 has no reading beyond lying in the interval.

**Required correction** Define `f` before the demonstration, or say in two sentences what `theta_S` and `N_s` are for and what the tabulated values tell the reader.

**Concern ID** R3-m2 (01-X27)

R3-m2 [writing-clarity]

**Severity** Minor

**Affected element** The term "panel floor".

**Evidence pointer** `book/01-coancestry.qmd:310-317`, `:453-455`; rendered `tbl-f-summary` and `tbl-panel-floor`.

**Issue** The "panel floor" is the mean of all entries of `f`, not a lower bound. The chapter's own tables give a minimum of 0.6448 and a floor of 0.6719, and in my computation 81% of the off-diagonal entries lie below the floor. It also sits beside a second quantity, the "base-population floor", which is an expectation. A nonspecialist will read "floor" as a value nothing falls below, and line 455 ("so `G_0.5` is not zero for unrelated individuals either") invites that reading.

**Required correction** Call it the panel mean (or panel-frequency coancestry), and say once that neither quantity bounds individual entries.

**Concern ID** R3-m3 (01-X28)

R3-m3 [writing-clarity]

**Severity** Minor

**Affected element** Four sentences that are broken or have the wrong antecedent.

**Evidence pointer** `book/01-coancestry.qmd:166`, `:373-374`, `:441-442`, `:449-450`.

**Issue** At line 166 "It is `n^2` times the scaled squared distance" follows a sentence about an expectation, but the statement holds for the realised sum. At line 374 "It is not set by how far apart the heterotic pools are" follows "an identity of the realised factorial, not an expectation", while the claim that follows is about an expected value. Lines 449-450 say "The constant that @eq-g05 removes is `G_0.5 = 4(f - J/2)`", which names the matrix as the constant. At lines 441-442 "the range in @tbl-g05-range is positive" means that all entries are positive.

**Required correction** Name the subject in each sentence, and write at line 449 that the constant subtracted from `f` is one half.

**Concern ID** R3-m4 (01-X29)

R3-m4 [writing-clarity]

**Severity** Minor

**Affected element** The Balding-Nichols paragraph under "Reading the diagonal".

**Evidence pointer** `book/01-coancestry.qmd:368-386`; `book/00-hybrid-programme.qmd:486` and `:541`.

**Issue** "What `GD_BS` gains, `GD_T` loses" reads as a paradox, because the introduction defines `GD_T` as a total that includes `GD_BS`. The intended point appears to concern the expected hybrid heterozygosity `H_o = GD_T + GD_BS`, which is not restated here. The paragraph also uses `p*` from an equation of a later chapter and leaves the thread on the two matrices.

**Required correction** State the identity that makes the sentence true and restate the two symbols, or move the paragraph to the heterosis chapter with a one-line pointer.

**Concern ID** R3-m5 (01-X30)

R3-m5 [writing-clarity]

**Severity** Minor

**Affected element** Accessibility of the section on published work and of the specialist terms.

**Evidence pointer** `book/01-coancestry.qmd:157`, `:390`, `:413-421`, `:473-479`, `:487`, `:493`.

**Issue** "Gram matrix", "affine", "positive definiteness", "non-invertible", "singular", "optimal contributions" (the subject of a later chapter), "homozygosity lens" and "pins" arrive with little or no gloss, and the consequence of invertibility for a user is not said. The section's useful conclusion (the allelic-similarity matrix and the matrix centred at 0.5 lead to the same ordering) appears only after long quotation and provenance notes.

**Required correction** Open the section with the conclusion in one plain sentence, gloss each term at first use, and move provenance qualifications that do not change the reading into footnotes.

**Concern ID** R3-m6 (01-X31)

R3-m6 [writing-clarity]

**Severity** Minor

**Affected element** The practical consequence and the close of the chapter.

**Evidence pointer** `book/01-coancestry.qmd:496-497`, `:511-512`, `:519-535`.

**Issue** The consequence of leaving drift unconstrained is said to be "measured where those metrics are reported, not here", with no pointer for that measurement. The chapter then closes mainly on which functions read which object and what the test file asserts. The table entry "positive, informative" does not say informative of what. A breeder does not get a short statement of what to do.

**Required correction** Add the cross reference, end with a brief plain rule (which matrix, compared on which markers, and what it leaves uncontrolled), and move test coverage to a callout or the verification appendix.

**Concern ID** R3-m7 (01-X32)

R3-m7 [figures-and-tables]

**Severity** Minor

**Affected element** Table row labels and two displayed outputs.

**Evidence pointer** `book/01-coancestry.qmd:93`, `:124-129`, `:150-152`, `:191-193`, `:294-297`, `:329-332`, `:360-365`, `:468-470`.

**Issue** Rows are labelled with code names (`theta_S_on_G`, `Ns_on_G`, `offdiag_maf_gt_30`, `one_minus_fL_AB`), and the prose refers to results by those names. `args(vanraden_G)` renders as `function (M)` followed by `NULL`, which looks like a function returning nothing. The marker-subset comparison does not report how many markers each subset holds (771 and 611 of 2000 in my computation).

**Required correction** Label rows in words with the chapter's symbols, replace or hide the `args()` output, and add the marker counts to the table.

**Concern ID** R3-m8 (01-X33)

R3-m8 [writing-clarity]

**Severity** Minor

**Affected element** Symbols `n` and `i`.

**Evidence pointer** `book/01-coancestry.qmd:27`, `:55-59`, `:108`, `:264`, `:280`.

**Issue** The cost of building the `N x N` matrix is written `O(n^2 m)` although `n` is the size of a set `S` and `N` is the number of hybrids. The index `i` labels a line in `M^L_ik` and a hybrid or individual in `x_ik`.

**Required correction** Write `O(N^2 m)` and use the parent index `a` (already used in the next equation) for lines.

### Technical failings that need to be addressed before the case is established

None identified from the supplied material as blocking. R3-M1 should be resolved so that the scope of the case against `G` matches what is shown.

### Assessment against Nature-style criteria

**originality** Applies only partly to a teaching and reference chapter. The matrices are established; the chapter's own contribution is the worked contrast and the explicit map to `G_0.5`, which it labels as its own derivation. No priority claim was found that needs checking.

**scientific importance** Foundational for the book, since later diversity statements rest on this matrix. This is field and book usefulness more than broad scientific importance, which is appropriate here.

**interdisciplinary readership** The question of what a centred relationship matrix can say about the diversity of a subset reaches animal breeding and conservation genetics. R3-M1 currently narrows that interest by presenting a two-lens choice as a valid versus invalid one.

**technical soundness** The identities that I checked hold, and the Monte Carlo table gives a standard error, with the formula inside the stated tolerance. The weakness is one of scope and interpretation (R3-M1). The cited statements of Malécot, Falconer and Mackay, Lindgren and colleagues, VanRaden, Eding and Meuwissen, Nejati-Javaremi and colleagues, and Toro and colleagues are not assessable by me, as I found no copy of them in `reference/papers/`. Clinical and ethical axes do not apply. For reproducibility, seeds are set in the stochastic chunks and a download script exists; I did not run it.

**readability for nonspecialists** Moderate. The first section and the definition of `f` are accessible and the code helps. Definitions arrive late (R3-m1), one key term suggests the wrong meaning (R3-m2), several sentences need repair (R3-m3, R3-m4), and the practical rule is hard to find (R3-m6). The warning callout is a useful device but states its rule more broadly than the evidence shows.

### Recommendation posture

Supportive if R3-M1 is resolved. The construction of `f` is well supported; the account of what `G` can and cannot say about a selected set needs to be narrowed and completed.

---

## Forensic consistency audit (separate pass after the three reports were frozen)

Audit findings are not reviewer consensus. Line numbers refer to `book/01-coancestry.qmd` unless a path is given. Computations used the working-tree package at the teaching scale, seeds as in the chapter.

| ID | Status | Location | Check and result | Overlap |
|---|---|---|---|---|
| AUD-01 | passed | freeze, `docs/`, download script | md5 of the source (`f1988cb8ba920bf1cc53c802517f4ed4`) equals the stored hash in `html.json` and `typ.json`. Sampled prose and table values are present in `docs/01-coancestry.html`, with no unresolved cross reference marker. Every code line of the purled chapter is in the download script, and the two copies of the script are identical. | none |
| AUD-02 | passed | all chunks | Rerun in order; every `stopifnot` passed. Recomputed values agree with the rendered tables (`sum G` -4.179e-11, `min G` -0.1389; N_s 0.7442, 0.6943, 0.7445; 75.7129, 75.5192, 0.1065; f 0.6448, 0.8318, 0.8192, 0.6717; 0.6719, 0.5271, 0.8710; 0.3617, 0.6383; G_0.5 0.579, 1.327). | none |
| AUD-03 | passed | 99-117, 158-170, 266-281, 310-318, 372-383, 433-446 | Zero total, subset expectation, matrix form of **f**, N_s bounds, panel mean identity, expected F1 heterozygosity and @eq-g05 hold by hand. The Monte Carlo mean is 1.82 standard errors from the formula. Rounding only: 2(1 - 0.8192) from printed digits gives 0.3616, the unrounded value is 0.3616896 (printed 0.3617); max f is exactly 0.83175 (printed 0.8318). | none |
| AUD-04 | passed with note | 124-138 | `sum_G`, `theta_S_on_G` and `Ns_on_G` are round-off residue and may differ by platform. The chapter says they carry no information. | none |
| AUD-05 | passed | earlier chapter; 86-95 | One minus the panel mean (0.3281) and the heterozygous fraction (0.3617) agree with the values the record of `00` gives. `ctx[["G"]]` equals `vanraden_G(2 * X)$G` with zero deviation; no chunk of the chapter asserts it. | 01-X11 |
| AUD-06 | passed | whole chapter | Each cross-reference label used is defined once in `book/*.qmd`; the 10 citation keys are in `references.bib`. | none |
| AUD-07 | confirmed_internal_error | 522-526 | The text says `theta_from_freq()`, `he_nei()`, `He`, `alleles_lost`, `F_hom` and `F_drift` are computed from `colMeans(X[idx, ])` and the frozen `p0`. In `R/01_metrics.R`, `theta_from_freq()`, `he_nei()` and `He` use no base frequencies, and `alleles_lost` uses `maf_pop`. Local wording; no number depends on it. | 01-X12 |
| AUD-08 | confirmed_internal_error (source locator) | 217-220, 244-245 | In the local PDF the definition of molecular coancestry by identity in state is on journal page 291, not 292. The sentence on page 292 reads "if", which the chapter renders as "only if". | 01-X8, 01-X19 |
| AUD-09 | provenance_gap | `@tbl-panel-floor` | Marker counts of the two filtered panels are not shown (771 and 611 of 2000). | 01-X14, 01-X32 |
| AUD-10 | passed (wording only) | 390-497 | The quoted strings located in the three local PDFs match. The two sentences that follow the quoted Meuwissen abstract sentence (drift-based and IBD-based management) exist in the source, as do the Gómez-Romano caveats on positive definiteness. Whether leaving them out is acceptable is the reviewers' matter. | 01-X1, 01-X2, 01-X17, 01-X18, 01-X25 |
| AUD-11 | passed (reviewer figures reproduced) | reports below | Reproduced: ranks 49 (f), 48 (G), 49 (G_0.5); 81.0 % of off-diagonal entries below the panel mean; subset identity (deviation 1.5e-16, 9.8e-17, 4.6e-17 in the reviewers' respective forms); correlations 0.998, 0.66, 0.46; truncation value 0.081 and random median 0.010; R2 greedy comparison; R1 F_hom figures (0.776, -0.004 to 0.029, 0.017). Not reproduced: R1's single draws at n = 20 and n = 100 and its correlation 0.9998 (seed not stated), R3's greedy value 0.0072. R2's paraphrase of Meuwissen pages 13 and 14 was only partly checked. | 01-X1, 01-X2, 01-X9, 01-X15, 01-X18, 01-X25, 01-X27 |
| AUD-12 | not_assessable | external | Sources without a local copy (listed in Review setup), the published download URL, Typst PDF output, and the test suite (read, not run). The `nature-shared` consistency sweep did not run. | none |

No confirmed arithmetic, bounds or table-ordering error was found.

---

## Cross-review synthesis (post-review; not shown to reviewers)

Counts over the three reports
7 Major (1 Blocking) and 26 Minor, 33 numbered concerns (01-X1 to 01-X33), before merging duplicates.

### Consensus strengths

- The central identities for **f** are asserted in code against a second computation (all three).
- @eq-g05 and the other equations checked are correct (all three).
- The quotations checked against local PDFs are faithfully worded (all three). R2 and R3 also credit the separation of source statements from the chapter's own inference.
- The limits of the scale of **f** are stated, and the agreement of the two treatments is not presented as proof that **f** is the right matrix to constrain (R2 and R3).

### Consensus blocking concerns

One concern is marked blocking, by one reviewer only. All three raise the underlying issue.

- **S1. The contrast between G and f is stated more broadly than shown.** 01-X1 (Major, Blocking Yes), 01-X15 (Major, Blocking No), 01-X25 (Major, Blocking No). Because the centring frequencies of `ctx[["G"]]` equal the frozen base `p0`, the quadratic form on **G** for a subset is a drift measure against that base (reproduced in AUD-11). The headings and role table ("cannot measure diversity", "predicts traits" against "measures diversity") and the callout's moving-reference argument need to be limited to group coancestry and gene diversity, and the subset quantity named. The split is on whether the narrower result already carries the central case (R2, R3) or does not as worded (R1).

### Other consensus major concerns

- **S2. The cited counter-result on drift-based and IBD-based management is omitted** (lines 390-394, 481-497). Part of 01-X1 and 01-X25, and 01-X17. All three.
- **S3. f is rank deficient on these hybrids and the source's caveats on positive definiteness are not reported** (lines 412-422). 01-X2, 01-X18. Two reviewers, Major, Blocking No.
- **S4. "The two derivations are independent" is not supported** (lines 473-479; shared authorship, definitional agreement). 01-X16 (Major, Blocking No) and 01-X7 (Minor). Two reviewers, severity differs.

### Where emphasis differs across reviewers

- R1 alone raises the pointer and "what this chapter adds" wording (01-X10), the description of where the package reads **G** and uses `p0` (01-X12), and the marker-as-causal-locus assumption in the heterosis sentence (01-X13). R1 also objects that the F_hom lens is not pinned exactly (01-X9).
- R2 alone raises the scope of "the right matrix" for GBLUP without dominance (01-X21), and asks that the constraint be limited to the managed markers (within 01-X17).
- R3 alone raises the late definition of f, theta_S and N_s (01-X26), accessibility of the published-work section (01-X30), and the missing plain practical rule at the close (within 01-X31).

### Forensic consistency findings

- Confirmed internal errors, both local. AUD-07 (which metrics use `p0`, lines 522-526) and AUD-08 (page 291, and "if" rather than "only if").
- Provenance gap. AUD-09 (marker counts).
- Aggregation ambiguity and suspected duplication. None found.
- Not assessable. AUD-12.

### Minor revision checklist

| Item | IDs |
|---|---|
| "Panel floor" is a mean, not a lower bound; fix the inference about unrelated individuals (lines 310-318, 453-455) | 01-X3, 01-X27 |
| Repair the sentence "The constant that @eq-g05 removes is ..." (449-451) | 01-X4, 01-X22, 01-X28 |
| Name the subject at line 166; reword the code comment at 195 | 01-X5, 01-X28 |
| Balding-Nichols paragraph, "in expectation", GD_BS and GD_T wording, what chapter 03 measures (368-386) | 01-X6, 01-X29 |
| Caballero and Toro page, "if", earlier statement of the floor relation and its caveat (219, 243-252) | 01-X8, 01-X19 |
| "Proportional" in the source against the affine map here; both matrix names (425-441) | 01-X7, 01-X20 |
| Qualify "pins the homozygosity lens only"; add the missing cross reference (491-497) | 01-X9, 01-X24, 01-X31 |
| Treat the F_i identity as recalled; fix the pointer (8-12, 232-237) | 01-X10 |
| Replace the `args()` output or assert @eq-vanraden-g | 01-X11, 01-X32 |
| Where **G** is read; which metrics use `p0` (519-526) | 01-X12 |
| State the marker and causal locus assumption (41-46) | 01-X13 |
| Notation (n against N, indices i and k), table row labels, marker counts | 01-X14, 01-X23, 01-X32, 01-X33 |
| Soften "the right matrix" for GBLUP (85-87) | 01-X21 |
| Define f, theta_S and N_s before first use, say what the N_s values mean | 01-X26 |
| Open the published-work section with its conclusion; gloss terms | 01-X30 |
| End with a short practical rule; move test coverage out of the close | 01-X31 |

### Broad-interest / significance readout

The chapter claims no research novelty and needs none. Its value is high inside the book, since later diversity statements rest on **f**. Interest beyond breeding (animal breeding, conservation genetics) depends on presenting the choice of matrix as a choice of what is controlled, which S1 and S2 address. The Nature criterion of outstanding interdisciplinary importance is not a fair test of a teaching chapter.

### Most important issues to resolve before a strong Nature-style case is established

1. S1 (01-X1, 01-X15, 01-X25). The only item any reviewer marks blocking.
2. S2 (01-X1, 01-X17, 01-X25).
3. S3 (01-X2, 01-X18).
4. S4 (01-X16, 01-X7).
5. AUD-07 and AUD-08.

---

## Risk / unsupported claims

- "Cannot measure diversity" and the division of labour (heading at line 74, lines 16-18, 201-211, 503-512) exceed what the whole-population identity shows (S1).
- "Independent" derivations (475-477) is unsupported (S4).
- The adjacency of **G** being singular and positive definiteness for allelic similarity (412-422) suggests a contrast that rank does not support on these data (S3).
- Lines 522-526 and the page locator at line 219 are wrong as written (AUD-07, AUD-08).
- Attributions to sources without a local copy are not assessable.
- No novelty claim was found that needs checking.
- This review covers one chapter. Promises to later chapters, the rendered PDF and book-wide consistency were not assessed.
