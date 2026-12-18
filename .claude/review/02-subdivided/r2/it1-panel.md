# 02-subdivided -- round 2, iteration 1: external advisory panel (methodology-focus)

Material: `book/02-subdivided.qmd` (1118 lines, working tree of branch `review-round2`). Skill: `academic-paper-reviewer` v1.11.1, mode `methodology-focus`.

## Assessment boundary

- Bounded review of one chapter of a scientific book, not a journal paper. Journal-fit criteria are not applied as defects. No venue target: `criteria_binding_unavailable`. All judgements are `NOT_CALIBRATED` and advisory.
- Not run, because the installed copy lacks `shared/`, `scripts/` and the sprint-contract files: the two-call sprint contract, phase-conformance and panel checkers, panel-provenance build, reviewer-claim, suggested-reference and acronym checks.
- No external lookup. Cited sources (Caballero & Toro 2002, Toro & Caballero 2005, others) were not read, so no attribution, page or table value is verified against a source.
- Quarto was not rendered; rendered HTML/PDF not inspected.
- `.claude/review/THREAD.md` was used only as the record of what other chapters establish. No other file under `.claude/review/` was read.
- Provenance: one agent context ran the field analyst and both seats in sequence. The seats are role-separated only, not independent.
- Run: a scratch copy of `book/downloads/02-subdivided.R` with the installed `hybdiv` (exit 0, all `stopifnot()` passed; all 295 non-blank chunk code lines of the qmd are in the script; the eight package functions compared are identical to `R/`), plus reviewer checks in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/chk.R`.
- Card confirmation pause: skipped on the user's own instruction for the whole round.

## Coverage

| Part | Status |
|------|--------|
| Opening (L1-31) and Notation (L32-80) | read |
| Coancestry blocks, chunk `fl-ranges` (L82-172) | read |
| Per-subpopulation metrics, `alpha-baseline-check`, `tbl-mating-meter` (L174-294) | read |
| Distances and decomposition of f-bar (L296-346) | read |
| F statistics and partition, `fst-two-forms`, `tbl-gd-partition`, `tbl-toy-partition` (L348-581) | read |
| Reading by species (L583-615) | read |
| Worked example, `tbl-ct-example-global`, `tbl-ct-loss`, optimal contributions (L617-826) | read |
| Effective size, `ne-equal-seed`, `ne-gene-dropping` (L828-969) | read |
| Caveats and correction (L971-1025) | read |
| Keystone, `tbl-keystone`, `tbl-keystone-check` (L1027-1111) | read |
| Reproduce section (L1113-1118) and download script | read (script executed) |
| Figures | none |
| Embedded images | none |
| Appendices of the chapter | none |
| Rendered HTML / PDF | not read (outside the supplied material) |
| Cited sources | not read (not supplied for this review) |

## Field analysis

| Dimension | Result |
|---|---|
| Primary discipline | Quantitative and population genetics (conservation and plant breeding) |
| Secondary | Hybrid maize breeding; genetic-resource management |
| Paradigm | Theoretical derivation with computational verification |
| Methodology type | Variance/identity partition, simulation oracles, reproduced worked example |
| Target tier | `criteria_binding_unavailable`; book chapter, pre-publication revision |
| Maturity | Revised draft |

## Reviewer configuration cards

Methodology-focus dispatches cards 1 and 2 only; 3 and 4 are recorded and not dispatched.

**Card 1 -- Journal-Fit Reviewer (`EIC`), here a book-level editor.** Population-genetics textbook editor. Check: whether the chapter delivers what its opening promises [L8-31]; whether the keystone claim matches how the book uses the partition [L1027-1111]; whether structure and reader-facing prose hold [L583-615, L1002-1025]. Blind spot: derivations.

**Card 2 -- Peer Reviewer 1, methodology.** Statistical geneticist (estimators of gene diversity, simulation verification). Check: identities and estimator bias [L69-80, L174-268, L348-475]; whether decompositions support the decisions drawn from them [L330-346, L692-764, L1085-1102]; independence of the oracles [L473-581, L865-933]. Blind spot: source fidelity.

**Card 3 -- Peer Reviewer 2, domain (not dispatched).** Conservation-genetics and germplasm-management researcher. Check attributions and species statements [L583-615, L725-755].

**Card 4 -- Peer Reviewer 3, perspective (not dispatched).** Genebank curation practitioner. Check operational advice and who bears its cost [L757-764, L956-1000].

## Stakeholder coverage

Seat: Card 4, its second check (not dispatched in this mode, so the check is uncovered in this run).
Check: whom the discard, regeneration and "preserve" advice affects, and what it assumes about them [L757-764, L971-1000].
Competence basis: genebank curation practice.

---

## Methodology review (Peer Reviewer 1)

Recommendation signal: **Major Revision** (advisory). Confidence 4. `NOT_CALIBRATED`.

### Criterion-bound judgements

| Criterion | Judgement | Evidence | Limit / decision bearing |
|---|---|---|---|
| Identities correct | MEETS | L142-212, L296-327, L350-472 re-derived; asserts passed | multiallelic Eq. 14 form not checked against source; no |
| Verification of computed claims | MEETS | S1-S4 | some toy asserts hold by construction; no |
| Inferences supported by the derivations | PARTLY_MEETS | P1, P2, P4 | yes |
| Estimator uncertainty and bias | PARTLY_MEETS | P3, P9 | yes |
| Reproducibility | MEETS | S5 | render not run; no |
| Bounded arithmetic recompute | NOT_ASSESSED | no p, GRIM, GRIMMER or df/N report in the chapter | none |

### Summary

The algebra holds: the baseline of alpha_i, both distance identities, the two F_ST forms and their ratio, the ratio identities, the drift accounting, N_s and the worked-example numbers all check. The weaknesses are in what is concluded from them. A decomposition of f-bar is presented as the mechanism of the removal result although its terms do not decide removal. The between-pool term carries a "preserve" instruction that the chapter's own identity does not support. The sampling bias derived carefully for alpha_i is not carried to F_ST, GD_BS, removal or optimal contributions, which use the same plug-in diagonal.

### Strengths

- **S1.** The alpha baseline is checked by exact enumeration and by a Monte Carlo with a stated tolerance, and the limit of the derivation (ratio of expectations) is declared. `equation: eq-alpha-baseline, L214-258`
- **S2.** The effective-size formula is tested by literal gene dropping, and the text bounds what it shows. `text: L943-944 "single-population case ($n = 1$, $F_{IS} = 0$) of @eq-ne-meta, and nothing more."`
- **S3.** The toy metapopulation uses genotype-level routes (counted H_o, pooled frequencies, literal double sum) and a negative control for the census-mean G. `text: L551 "negative control, at the default tolerance 1.5e-8: the census mean fails"`
- **S4.** Non-checks and the open discrepancy are declared. `text: L684-686 "they are derived from the published $\tilde s$, which needs individual genotypes this chapter does not have"`
- **S5.** The chapter script reruns cleanly and reproduces the values behind the prose (F_ST 0.126/0.224, contributions 0.522/0/0.270/0.208, N_e 98.2/133.9/199.0). `dataset: scratch run of book/downloads/02-subdivided.R`

### Weaknesses

#### 02-P1: the contribution decomposition of f-bar is presented as the removal mechanism, and its terms do not decide removal
- **Severity**: Major | **Confidence**: 5 (derived and computed)
- **Evidence Anchor**: `text: L345-346 "That is the whole mechanism of the inverted conclusions."`
- L336-337 reads each bracket of @eq-fbar-decomp as an accession's contribution "to the *loss* of diversity", and L737-742 explains the removal result by it. The identity is an additive share of f-bar. Removal also reweights the pool. With w_i = N_i/N_T and a_i = sum_j f_ij w_j, removing i raises GD_T exactly when 2(a_i - f-bar) > w_i (f_ii - f-bar). The bracket per unit weight is f_ii/2 - f-tilde/2 + a_i, a different quantity.
- The chapter's own example separates them: subpopulation 3 has bracket 0.331, above f-bar = 0.326 (above-average share of coancestry), yet removing it **lowers** GD_T by 3.9 % (@tbl-ct-loss). A starker case, f = [[.9,.1,.1],[.1,.5,.4],[.1,.4,.5]], equal weights: brackets (0.500, 0.267, 0.267), f-bar 0.344, and removing subpopulation 1 lowers GD_T by 16.1 %.
- A reader following "the equation that matters most in practice" would mark such an accession as diluting the pool and be wrong.
- Fix: state the removal condition (or say the brackets are shares of f-bar, not removal effects), and drop "whole mechanism".

#### 02-P2: "preserve GD_BS" does not follow from the flat-dominance identity the row cites
- **Severity**: Major | **Confidence**: 5 (algebra, asserted numerically)
- **Evidence Anchor**: `table: tbl-keystone, row GD_BS, L1040 (heterozygosity = GD_T + GD_BS, "to be preserved not minimised")`
- Under the row's own conditions (two equal-weight pools), f-bar = f-tilde/2 + f_AB/2, so GD_T + GD_BS = 1 + f-tilde - 2 f-bar = **1 - theta_AB**. On the keystone sample both sides are 0.362046. The heterozygosity depends on between-pool coancestry alone.
- Holding GD_BS is therefore neither necessary nor sufficient to hold it: if GD_T falls at constant GD_BS, heterozygosity falls; under the closed-pool drift of L605-613 GD_BS rises by Delta/2 while 1 - theta_AB is unchanged, because the rise is the mirror of within-pool loss.
- L1095-1097 says as much for redraws ("paid for, unit for unit, by $GD_T$"), so the table and the paragraph below it give a reader opposite signals. `THREAD.md` (03 entry) also records that preservation does not follow from the flat line.
- Fix: give 1 - theta_AB in the row as the quantity to hold under flat dominance, and say GD_BS is informative about it only at fixed GD_T; defer any stronger claim to @sec-heterosis-alignment. Check the later chapters that quote the row.

#### 02-P3: plug-in sampling bias is corrected for alpha_i only; F_ST, GD_BS, removal and optimal contributions inherit it unstated
- **Severity**: Major | **Confidence**: 4 (computed; relevance depends on N_i being a sample)
- **Evidence Anchor**: `text: L687-690 "the between-subpopulation divergence -- the only thing a distance method measures -- accounts for less than a fifth"`
- L74-76 declares the plug-in form and L187-212 shows its bias is first-order for small N_i (with HW sampling). The same f_ii enters f-tilde, F_ST, F_IS, GD_BS, @tbl-ct-loss, the quadratic programme and the "rare accession with few plants" advice (L757-764), none of which mentions it. The bias points against exactly the small accession.
- Worked example (N = 12, 4, 8, 6): with no differentiation at all, the expected plug-in F_ST is about 0.051 (analytic; 500 simulations give 0.0507), against 0.190 reported. Correcting only the diagonal, (2N f_ii - 1)/(2N - 1): F_ST 0.151; removal of subpopulation 2 still raises GD_T (+2.23 % census, +7.12 % equal), so the headline sign survives; but the corrected matrix is indefinite (minimum eigenvalue -0.019) and the best contributions move to about (0, 0, 0.25, 0.75) from (0.522, 0, 0.270, 0.208), with a GD difference of only 0.003. The contributions are not robust to the estimator.
- Keystone sample: keeping the usage weights and permuting pool labels over the 50 lines (2000 permutations, seed 3) gives mean GD_BS 0.0138 (95 % range 0.0120-0.0185) against 0.0406, and F_ST 0.043 against 0.126. About a third of the reported level arises with no pool structure. The book otherwise reads metrics against a null.
- For one allele copy per line (DH, inbred collections) the correction is N/(N - 1), not 2N/(2N - 1), which L74-76 presents as the factor.
- Fix: say that F_ST, GD_BS and the removal/OC results are plug-in values of the material in hand (exact if the N_i individuals are the whole accession), biased as population estimates if they are samples; give the null level where a number is interpreted.

#### 02-P4: the N_e doubling is stated without its conditions in the callout and the correction section
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: L957 "Equal contributions of both parents double $N_e$"`
- L861-865 holds F_ST equal on both sides and notes that F_ST itself depends on the contribution variances, so in a subdivided population the doubling at "the same F_ST" is not what changing V_W delivers. The oracle covers one closed population (L943-944). The callout (L956-964) and L1009-1010 carry neither condition.
- Fix: add "single random-mating population (or F_ST held fixed)" to both.

#### 02-P5: the scale of V_W and V_B is not defined
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: L851-852 "$V_W$ and $V_B$ the variances of the long-term contributions of individuals within and between subpopulations."`
- The reader needs the normalisation to use @eq-ne-meta. V_W = V_k/2 appears only at L948-949, for one population. One-generation family size scaled to mean 1 has variance 1/2 under Poisson, not the V_W = 1 of L866-868.
- Fix: state the scaling and that "long-term" is not one-generation family size.

#### 02-P6: "variation available to within-population selection" is attached to GD_BI in general
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `table: tbl-gd-partition, row GD_BI, L441-449`
- In a random-mating outbred population GD_BI is about half of GD_WS for large N_i, and additive genic variance scales with H_e = GD_WS. The two coincide only when GD_WI = 0. L1104-1111 uses GD_BI correctly for inbred parents but names "within-pool" gene diversity.
- Fix: move the reading to GD_WS, or condition it on GD_WI = 0.

#### 02-P7: maize is classed as "GD_WI large" and then used to motivate the inbred-pool partition
- **Severity**: Minor | **Confidence**: 3
- **Evidence Anchor**: `text: L592 "**Outcrossers** (maize, sunflower, forages, forest trees): $GD_{WI}$ is large."`
- L603-604 ("This is the reason a hybrid maize programme...") follows. In the hybrid programme the parents are inbred and GD_WI = 0 (L1038). The bullets do not by themselves imply the need to report GD_WS and GD_BS; the drift paragraph does.
- Fix: say "open-pollinated" in the bullet and attach "the reason" to the drift argument.

#### 02-P8: "expected inbreeding F = f_ij" before the molecular meaning is set
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: L91-92 "the progeny has expected inbreeding $F = f_{ij}$."`
- From markers this is expected homozygosity (identity in state), as L96-103 and L156-168 then say. Write "molecular F (expected homozygosity)".

#### 02-P9: "departure from the baseline" has no spread or reading rule
- **Severity**: Minor | **Confidence**: 3
- **Evidence Anchor**: `text: L206-207 "Only the departure of $\alpha_i$ from $-1/(2N_i - 1)$ is read in the mating"`
- The simulation computes replicate dispersion (L254) but reports only a standard error of the mean and a z. A reader with one accession cannot tell noise from excess homozygosity; linkage and the number of markers widen it.
- Fix: report the between-sample s.d. already computed, or say that no decision threshold is provided and a null for the user's N_i and panel is needed.

#### 02-P10: allelic richness is called independent of theta on evidence of partial residual variation
- **Severity**: Minor | **Confidence**: 3
- **Evidence Anchor**: `text: L993-994 "so it is one axis independent of $\theta$ and not the only one."`
- "More than half of its rank variation at fixed group coancestry" (L992) is partial dependence, not independence. The sentence also uses bare theta where the chapter writes theta_S.
- Fix: "partly independent"; theta_S.

### Questions for authors

1. In the worked example and the genebank advice, are the N_i individuals the whole accession or a sample of it? (decides 02-P3)
2. Which quantity should a breeder hold under flat dominance, GD_BS or 1 - theta_AB? (02-P2)

---

## Journal-Fit review card, applied as book-level editorial review

Recommendation signal: **Minor Revision** (advisory). Confidence 3. `NOT_CALIBRATED`. No journal-fit criterion applied.

| Criterion | Judgement | Evidence | Bearing |
|---|---|---|---|
| Opening promises delivered | MEETS | L8-31 against L348-475, L692-756, L1027-1060 | no |
| Place in the book argument | PARTLY_MEETS | P11 | no |
| Structure and readability | PARTLY_MEETS | P12, P13 | no |

### Strength

- **E-S1.** The central claim is stated early and then shown on a table, with the dependence on weighting disclosed for the pig-breed case. `text: L753-755 "The +0.67 % is therefore the result without effective-size weighting, and not the only one the paper reports."`

### Weaknesses

#### 02-P11: the keystone claim is wider than the book's use
- **Severity**: Minor | **Confidence**: 4 (label search)
- **Evidence Anchor**: `text: L1032 "it is the object every later chapter operates on."`
- Chapters 04b, 04d, 04e, 04f, 07, 08b, 10, 10b and 11c contain no reference to `sec-subdivided`, `sec-keystone`, `eq-gd-partition`, `tbl-keystone` or `gd_partition`. L10-12 ("everything that follows") has the same reach.
- Fix: name the chapters that use it.

#### 02-P12: the notation parenthesis in the drift paragraph is unreadable
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: L607-608 "in the code (`theta_pools()`, chunk `fst-two-forms`) and in @sec-notation, equal when the usage weights equal"`
- Three symbol sets, a function, a chunk label and a condition sit inside the first sentence of the argument.
- Fix: move the correspondence to a following sentence or to Notation.

#### 02-P13: source-audit record in the reader's path
- **Severity**: Minor | **Confidence**: 2 (editorial judgement; may be a deliberate book convention)
- **Evidence Anchor**: `text: L1012 "What was compared with what, for this chapter."`
- L1012-1025 sits under "A correction published by the authors", which it does not concern, between the caveats and the keystone. The open discrepancy matters to a reader beside @tbl-ct-loss.
- Fix: note the discrepancy at the table and move the reading record to the verification appendix.

---

## Counts

Critical 0; Major 3 (02-P1, 02-P2, 02-P3); Minor 10 (02-P4 to 02-P13). No editorial synthesis: `methodology-focus` has no synthesizer seat.
