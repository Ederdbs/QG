# 01-coancestry -- external advisory panel, round 2, iteration 1

Skill: academic-paper-reviewer v1.11.1, `methodology-focus` (field analyst, Journal-Fit Reviewer, Methodology Reviewer). Advisory only; the book was not edited.

## Assessment boundary

- Object: `book/01-coancestry.qmd`, one chapter of a scientific book. This is a bounded chapter review, not a journal submission. Journal-fit, novelty-for-venue, length and venue criteria are not applied as defects; the Journal-Fit seat reads for chapter contribution and coherence only. `criteria_binding_unavailable`.
- Not run, because the installed copy lacks `shared/`, `scripts/` and the contract files: sprint contract and its paper-blind Phase 1, `check_phase_conformance.py`, `check_panel_synthesis.py`, `review_panel_provenance.py`, `check_acronyms.py`, `verify_panel_recommendations.py`, `audit_panel_claims.py`, criteria binding. No editorial synthesis (not part of this mode).
- Provenance: one model, one invocation, both seats run inline in the same context. Peer output was visible across seats. The seats are role separation, not independent opinions; agreement between them is not corroboration.
- Card confirmation: skipped. The dispatching message reports that the user, in their own turn, answered "Pular em toda a rodada".
- Checked: chapter chunks re-executed from a scratchpad script that sources `R/` (every printed table reproduces); extra checks in the same script; the download script's chunk body is identical to a fresh `purl` and runs to exit 0 (with `R/` sourced in place of `library(hybdiv)`); the HTML freeze hash equals the md5 of the source; rendered HTML has no `?@`. Quotations checked against local PDFs: Gomez-Romano et al. 2016, Meuwissen et al. 2020, Caballero & Toro 2002. Not checked: Malecot 1948, Lindgren 1997, VanRaden 2008, Toro 2014, Eding & Meuwissen 2001, Nejati-Javaremi 1997 (primary), Falconer & Mackay ch. 14, the PDF (Typst) output.
- No external lookup. From `.claude/review/` only `THREAD.md` was read.
- Arithmetic recompute: `no_recomputable_statistics` (no p-value, GRIM or df/N claim; checked prose and the seven printed tables).

## Coverage

| Part | Status |
|---|---|
| Opening; "From line to hybrid" (01:1-72) | read |
| VanRaden section and callout (01:74-211) | read |
| Molecular coancestry, computable form, diagonal (01:213-386) | read |
| Published treatments, G_0.5, limit (01:388-497) | read |
| Division of labour; reproduce section (01:499-545) | read |
| Tables tbl-g-sums, ns-on-f, subset-sum-mc, f-summary, panel-floor, diagonal, g05-range, matrix-roles | read (regenerated from source) |
| Figures / embedded images | none |
| Appendices | none |

## Field analysis

| Dimension | Result |
|---|---|
| Primary discipline | Quantitative and population genetics applied to hybrid breeding |
| Secondary | Genomic relationship matrices, conservation genetics, numerical linear algebra |
| Paradigm | Theoretical derivation with computational demonstration |
| Methodology type | Algebraic identities, simulation, Monte Carlo checks, literature report |
| Target tier | `criteria_binding_unavailable`; book chapter |
| Maturity | Revised draft (second review round) |

## Reviewer configuration cards

### Card #1
**Role**: EIC / Journal-Fit Reviewer
**Identity**: senior scientific-book editor in quantitative genetics.
**Review focus**: (1) the chapter's claim against its title and section headings [01:1-22, 01:74]; (2) agreement with what earlier and later chapters establish [01:233-237, 01:383-386]; (3) notation and hand-over [01:499-537].
**Will particularly care about**: whether a reader takes a correct general statement to later chapters.
**Possible blind spots**: numerical detail.

### Card #2
**Role**: Peer Reviewer 1 / Methodology
**Identity**: statistical geneticist, genomic relationship matrices and optimal contributions.
**Review focus**: (1) validity and scope of the G argument [01:96-211]; (2) assertions and tolerances [01:132, 01:303-305]; (3) demonstrations about the scale of f [01:242-339]; (4) reports of sources [01:388-497].
**Will particularly care about**: whether each general claim follows from what is shown.
**Possible blind spots**: pedagogy, breeding practice.

### Card #3 (not dispatched in this mode)
**Role**: Peer Reviewer 2 / Domain
**Identity**: conservation and population geneticist.
**Review focus**: check attributions to Malecot, VanRaden, Nejati-Javaremi, Toro [01:85, 01:215-219, 01:395-430].
**Will particularly care about**: source fidelity.
**Possible blind spots**: computation.

### Card #4 (not dispatched in this mode)
**Role**: Peer Reviewer 3 / Practical
**Identity**: hybrid-breeding programme lead.
**Review focus**: check who relies on the "use f, not G" rule and what a user with real, heterozygous or missing marker data must do [01:28-30, 01:499-535].
**Will particularly care about**: transfer to real panels.
**Possible blind spots**: theory.

## Stakeholder coverage

Seat: Card #4, Review Focus item 1.
Check: who the manuscript assumes uses the matrix rule, and what is asked of users whose data depart from A2 [01:28-30, 01:499-535].
Competence basis: programme lead. This seat is not dispatched in this mode, so the check was not performed.

---

## Journal-Fit Review Report

**Recommendation**: Major Revision. **Confidence**: 4. **Calibration status**: `NOT_CALIBRATED`.

| Criterion (source: card #1) | Judgement | Evidence | Rationale | Limit | Decision bearing |
|---|---|---|---|---|---|
| Claim matches demonstration | DOES_NOT_MEET | 01:74, 01:202-211 | 01-P1 | none | yes |
| Cross-chapter agreement | PARTLY_MEETS | 01:383-386 | P3, P4, P5, P11, P12 | later chapters sampled by grep, not reviewed | yes |
| Notation and hand-over | PARTLY_MEETS | 01:431-440 | P16 | none | no |

**Summary.** The chapter builds the hybrid matrix cleanly, shows that the total of a sample-centred G is zero, and defines f with an unusually explicit account of what its scale is not. Its headline, that VanRaden's matrix cannot measure diversity, is wider than what it shows and conflicts with a later chapter that reads drift from that family of matrices.

**Strengths**
1. Scope of f stated honestly: IBS, panel-dependent, comparative. `text: 01:256-257 "read as a"` / 01:242-261.
2. Ends with an explicit statement that agreement of two routes does not prove f is the right constraint. `text: 01:478 "it is not a proof"`.
3. Download script and freeze are in step with the source. `dataset: book/downloads/01-coancestry.R, book/_freeze/01-coancestry`.

## Methodology Review Report (Peer Reviewer 1)

**Recommendation**: Major Revision. **Confidence**: 5 for the algebra and numerics, 3 for unread sources. **Calibration status**: `NOT_CALIBRATED`.

| Criterion (source: card #2) | Judgement | Evidence | Rationale | Limit | Decision bearing |
|---|---|---|---|---|---|
| Validity of the G argument | PARTLY_MEETS | 01:96-170 correct; 01:74, 01:202-211 not | 01-P1 | none | yes |
| Assertions against oracles | MEETS, one loose tolerance | 01:194-198, 01:300-305 | 01-P8 | none | no |
| Scale-of-f demonstrations | PARTLY_MEETS | 01:318-339 | P7, P13 | teaching scale, one seed | no |
| Fidelity of source reports | PARTLY_MEETS | 01:402-423, 01:481-497 | P2, P3; quoted words are verbatim | three PDFs only | yes |
| Reproducibility | MEETS | seeds at 01:147, 175, 184, 461 | every table reproduced | HTML path only | no |

**Summary.** The identities that are asserted hold: 1'G1 = 0, the subset-sum expectation (also in closed form), f against the literal double sum and the Gram form, mean(f) as the panel floor, G_0.5 = 4f - 2J. The weaknesses are in the inferences drawn around them and in two selective source reports.

**Strengths**
1. Subset-sum expectation checked three ways (formula, Monte Carlo with s.e., exact finite-population form). `table: tbl-subset-sum-mc, 01:172-199`.
2. f verified against a literal double sum, not only against itself. `equation: eq-f-matrix, 01:298-305`.
3. Base-population floor and panel floor are separated and the second is asserted. `table: tbl-panel-floor, 01:310-339`.

## Concerns

Severity totals: Critical 1, Major 2, Minor 14. "Seat" gives the seat that raised it.

### 01-P1: "G cannot measure diversity" does not follow; on subsets G measures the drift lens
- **Severity**: Critical | **Confidence**: 5, algebra plus numerical check | Seat: Methodology (Journal-Fit concurs, same context)
- **Evidence Anchor**: `text: 01:206-208 "the reference moves with the set. The diversity of a set needs a reference that does not depend on that set."`
- What is shown (zero total over the centring set; 1/(2 theta) therefore meaningless there) is correct. What is claimed (heading 01:74; callout 01:208-210, "Any matrix ... will have this problem"; Use column 01:513) is not.
- In the chapter's own computation G is built once on the N hybrids and then indexed by S (01:123, 01:176-188). The reference does not move with S.
- For any S, with p_k the hybrid-population frequency: (2n^2)^-1 1_S' G_SS 1_S = sum_k (p_Sk - p_k)^2 / sum_k p_k(1 - p_k). This is exactly the chapter's "theta_S on G" and is the ratio-of-sums form of F_drift. And p_k equals `ctx$p0` (difference 0).
- Verified on the book data: identity holds on every set tried; random 100: 0.00426 against F_drift 0.00417; truncation 20: 0.132 against 0.135. Over 1000 random sets of 20, correlation of mean(G_SS) with F_drift is 0.998, with theta_S on f 0.771.
- Correspondingly theta_S on f = 1/2 + 2 mean_k (p_Sk - 1/2)^2. The two matrices differ in the reference point (p against 0.5) and marker weighting, not in whether they measure diversity.
- The zero at S = candidate set is the correct drift of the base from itself. 01:169-170 calls the quantity "not a coancestry of the subset" and never says what it is.
- The book later says the opposite of the heading: 05:175 assigns the drift lens to G_VR2 and G_VR1, and 05:466-467 says F_drift "is exactly the quantity constrained when `G_VR2` goes into the optimiser". 01:493-495 itself says f does not pin F_drift.
- Minimum remedy (keeps the design choice of constraining f): narrow the claim to "a sample-centred G cannot be substituted into the coancestry formulas for theta_S and N_s"; state the identity above; give f's constraint as a choice of lens; fix heading, callout and Use column. Same wording recurs at `index.qmd:29-34`, `08b:272`, `R/00_data.R:89-91`.
- Cost: prose plus one assertion; no number in the book moves.

### 01-P2: the cited sources' case for the other matrix is left out
- **Severity**: Major | **Confidence**: 5, local PDFs read
- **Evidence Anchor**: `text: 01:481-486 "The sources of this section state one." then "resulted in allele frequency changes toward 0.5"`
- The abstract of Meuwissen et al. continues, in the very next sentence: "When genomic relationship matrices were based on drift, following VanRaden and as in GCTA, drift was low". Their conclusions class G_VR2 as directed at F_drift and say the choice "depends very much on what objective it should serve". Neither is reported.
- Gomez-Romano et al. (p. 12-13) say the cross-product matrices lead to solutions closer to the average frequency, serving the aim of keeping the population's characteristics. 01:491-492 keeps only "depends on the objective", without saying that the other objective is served by the matrix this chapter dismisses.
- 01:390-392 promises what each source says and what it says against. Remedy: one or two sentences reporting both halves.

### 01-P3: invertibility is reported on one side only; f is rank deficient on this data
- **Severity**: Major | **Confidence**: 5
- **Evidence Anchor**: `text: 01:414-415 "For the allelic-similarity method they say that" ... "and that positive definiteness should hold."`
- The same page of Gomez-Romano et al. goes on: "However" missing genotypes can make the allelic-similarity matrix non-positive definite, and it may be non-invertible when identical haplotypes occur or SNPs are fewer than candidates. Omitted.
- 01:416-423 then presents G's singularity as "the non-invertibility the authors name", so a reader concludes f is invertible. On the book data rank(f) = 49 and rank(G) = 48, with N = 625.
- Contradicts 05:1847-1865 and 05:1936 (rank(f) bounded by parent usage; ridge needed); `R/07_caballero_toro.R:177` adds that ridge.
- Remedy: report the caveat; say f is positive semi-definite (the Gram form is already asserted at 01:305) and singular for hybrids of fewer lines than N, pointing to @eq-era-rank.

### 01-P4: sample-frequency centring is attributed to VanRaden without qualification
- **Severity**: Minor | **Confidence**: 4, primary paper not read here
- **Evidence Anchor**: `text: 01:85 "This is VanRaden's first parametrisation"`
- 01:76 centres on the hybrid population's own p_k, and the whole failure rests on that. 05:1861-1862 says "That centring is this book's construction, not claimed to be @vanraden2008's". Say so in 01, where the matrix is defined.

### 01-P5: the report of what chapter 03 measures is stale
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 01:384-386 "measures the heterozygous fraction flat across its grid" ... "one simulated pair of pools per point."`
- 03:323-324 says that figure "by itself cannot separate a flat line from a small trend"; flatness is carried by the expectation and 200 replicate pairs at the two ends. Cite those.

### 01-P6: "not set by how far apart the pools are" lacks its conditions in the sentence
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: 01:374-375 "It is not set by how far apart the heterotic pools are"`
- Three lines earlier the realised fraction is identically 1 - mean f^L_AB, a between-pool quantity. What is invariant is the expectation over draws, across F_BN, at fixed ancestral frequencies. Write "in expectation, it does not depend on F_BN".

### 01-P7: the panel-dependence demonstration is largely built in
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `table: tbl-panel-floor (01:322-339)`
- Markers are chosen by MAF computed on the same hybrids, and the floor is a function of that MAF, so 0.527 and 0.871 follow by construction. Random panels of the same sizes (200 draws) give 0.6716 (s.d. 0.0040, 771 markers) and 0.6723 (s.d. 0.0055, 611). The prose (01:255-256, 01:317-318) does not separate ascertainment from panel sampling. Add the random panels or say so.

### 01-P8: the zero-total tolerance is not a floating-point tolerance
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `equation: 01:132, abs(sum(G)) < 1e-6 * N^2`
- The bound is 0.39 here against an achieved 4.2e-11. Shifting every centring frequency by 1e-4 gives a total of 0.048, which passes. 01:529-530 calls it "floating-point tolerance". Use a bound relative to sum(abs(G)) (27192), here and in `tests/testthat/test-metrics.R`.

### 01-P9: the G_0.5 constant paragraph is garbled and gives the wrong reason
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 01:449 "The constant that @eq-g05 removes is"`
- The sentence names G_0.5 as the removed constant; the constant is J/2. 01:451-453 says a convention fixed in advance is "why" 1'G_0.5 1 does not vanish; it equals (2/m) times the squared norm of sum_i (2x_i - 1) and vanishes if every p_k is 0.5. The reason is that the frequencies differ from 0.5.

### 01-P10: the two routes are not shown to be independent
- **Severity**: Minor | **Confidence**: 3, inference from authorship and text
- **Evidence Anchor**: `text: 01:475-476 "the allelic-similarity route and the" ... "are independent"`
- The second route is one sentence citing Toro et al. plus this chapter's algebra; Toro also co-authors the source of @eq-f-molecular. Algebraic equality is not independent support. Drop "independent".

### 01-P11: F_i is presented as new here
- **Severity**: Minor | **Confidence**: 5 | Seat: Journal-Fit
- **Evidence Anchor**: `text: 01:234-235 "What this chapter adds is that" ... "the chunk below checks"`
- 00:647-662 already defines the molecular F_i as that fraction and asserts s_i = (1 + F_i)/2 on all hybrids. Listed as owed in THREAD (00-C10), still open. The checking chunk is 01:349-366, a subsection away; name it.

### 01-P12: base and ancestral frequency symbols are not related
- **Severity**: Minor | **Confidence**: 5 | Seat: Journal-Fit
- **Evidence Anchor**: `text: 01:426 "instead of the base-generation frequency"`
- p_{b,k} (01:250), p*_k (01:377), p_{0,k} as "frozen base of the candidate set" (01:379-380) and as "base-generation frequency" (01:426), and p_k (01:76, 01:313). The chapter never says that on this data the frozen p_{0,k} is the p_k that centres G, which bears directly on 01-P1. Owed in THREAD (01 entry), still open.

### 01-P13: the one-base expectation is offered as consistent with two-pool data
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: 01:253-255 "and the minimum of" ... "is consistent with that"`
- @eq-hp-ibs-ibd assumes one base population; the hybrids draw alleles from two pools with different frequencies. A minimum above 0.5 also could hardly contradict a floor of at least 1/2. Drop the sentence or state which floor applies.

### 01-P14: not all listed frequency metrics use the frozen base
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 01:522-525 "are computed" ... "and the frozen base frequencies"`
- `theta_from_freq()` and `he_nei()` (`R/01_metrics.R:60-77`) use only colMeans of X over idx; `alleles_lost` uses `maf_pop`; only F_hom and F_drift use p0. Also `theta_from_freq()` is theta_S itself, worth saying.

### 01-P15: 0.5 reads as an observed minimum
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 01:343 "The value 0.5 is the minimum of the diagonal"`
- It is the lower bound; the book data's diagonal runs from 0.804 to 0.832. Write "smallest possible value".

### 01-P16: symbol collisions
- **Severity**: Minor | **Confidence**: 5 | Seat: Journal-Fit
- **Evidence Anchor**: `equation: eq-g05, 01:431-440`
- 11' is N x m in @eq-g05 while J = 11' is N x N (01:279); n is the subset size (01:109) and the number of individuals in O(n^2 m) for an N x N matrix (01:264, 01:280); k indexes markers and alleles in the same passage (01:396-399).

### 01-P17: the run instructions may be insufficient
- **Severity**: Minor | **Confidence**: 3, clean install not tried | Seat: Journal-Fit
- **Evidence Anchor**: `text: 01:545 "Download it, install `hybdiv`, and run it top to bottom"`
- The script calls `knitr::kable`; knitr is only in Suggests (`DESCRIPTION`), which `install_github` does not install by default. This chapter fetches no cached result either. The footer is generated, so the fix belongs in `book/scripts/make_downloads.R`.

## Questions for the author

1. Is the intended claim about G as such, about sample-centred G, or about using it in coancestry formulas (01-P1)?
2. Should 01 state that F_drift, the lens left free by f, is what a base-centred G constrains, with a pointer to @sec-era-fdrift (01-P1, P2)?

## Methodological fallacies checked

Over-generalisation from the whole-set case to all subsets (01-P1); selective reporting of sources (P2, P3). Multiplicity, sampling and causal-inference items of the skill's checklist do not apply to this chapter.
