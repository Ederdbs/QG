# 02b-response, review round 2, iteration 1, advisory referee (nature-reviewer)

## Review setup

- **Input scope** One chapter of a scientific book, `book/02b-response.qmd` (branch `review-round2`, working tree), its committed rendered markdown, the entries of `.claude/review/THREAD.md` for chapters 00, 01 and 02 (their `Owed` lists removed), and the package sources the chapter calls.
- **Assessment boundary** This is a bounded review of a book chapter, not of a submitted manuscript. The Nature-style criteria apply by analogy only. No recommendation here is an editorial decision. External primary sources were not read. The installed skill has no `nature-shared/` directory, so its consistency sweep (`nature-shared/core/consistency-sweep.md`) **did not run**. The domain-specific gates do not cover quantitative genetics and were not applied.
- **Shared manuscript claim summary** The chapter checks $R = i\,r\,\sigma_A$ on an additive simulated hybrid factorial, splits additive variance into genic variance and a covariance term, relates genic variance to the within-pool part of gene diversity, treats combining ability and the default trait weights, and compares a restricted selection index with the diversity budget.
- **Visible evidence base** Live code chunks, six tables, in-chunk assertions. No figure.
- **Missing materials affecting confidence** Cited primary sources; the text of later chapters (not in the reviewer packet).
- **Reviewer isolation** The three reports come from three separate subagent invocations with separate contexts. Each received the same packet and only its own emphasis brief (R1 technical soundness; R2 originality and importance; R3 readership and readability), fixed before any launch. None received another report or a concern list. Limits of the isolation. The filesystem was shared, so the restriction to the packet rested on instruction. R2 states that it also read parts of other book chapters and `references.bib` and that none of its concerns rests on them. R1 and R3 state that they opened a few further `R/` files. The orchestrator's initial search of `THREAD.md` also returned lines outside the earlier-chapter entries (including 02b's own entry); these were not given to reviewers and no finding below is sourced from them.
- **Freezing** The report bodies below are copied by script from each reviewer's hand-off, unedited except for the `[02b-X<n>]` tag added beside each concern ID. Their punctuation is theirs.

## Concern ID map

| Source | Major | Minor |
|---|---|---|
| Reviewer 1 | R1-M1..M3 = 02b-X1..X3 | R1-m1..m8 = 02b-X4..X11 |
| Reviewer 2 | R2-M1..M7 = 02b-X12..X18 | R2-m1..m7 = 02b-X19..X25 |
| Reviewer 3 | R3-M1..M4 = 02b-X26..X29 | R3-m1..m13 = 02b-X30..X42 |
| Forensic audit (not a reviewer) | AUD-01 = 02b-X43 | AUD-02 = 02b-X44 |

## Reviewer 1

**Overall assessment**

This is one chapter of a book, not a journal manuscript, so the Nature-style criteria are applied by analogy. The core algebra and the printed numbers that I checked are sound, and the chapter is unusually explicit about scope. The weaknesses are in what is inferred from correct calculations. A within-pool conclusion established for an additive trait is later stated without that condition. The replicated check of the breeder's equation reads power as an exclusion bound. The defence of `weights = NULL` omits that the implied economic weights depend on prediction accuracy. None of these needs new data, and I mark none as blocking.

**Who would be interested in the results, and why**

Hybrid breeders and quantitative geneticists who constrain gene diversity and want to know which part of it relates to selectable variance. Graduate students who need the breeder's equation, genic variance, combining ability and selection indices tied to one data set. Users of the `hybdiv` package who rely on the default trait weights. Interest outside breeding and population genetics is likely limited.

**Major strengths**

- "Response" is defined narrowly and honestly as a selection differential on the selected hybrids (book/02b-response.qmd:110-118).
- The gap decomposition and its two identities are correct and asserted (lines 164-184).
- The sampling covariance term is separated from a Bulmer effect, with assumptions listed and a seed block disjoint from the illustrative draw (lines 323-412).
- The hybrid variance identity and the GD_WS/GD_BS split are exact and clearly derived (lines 414-480).
- Unread primary sources and untested conditions are disclosed.

**Major Concerns**

**R1-M1** [02b-X1]
- Severity Major. Blocking No. Axis technical soundness and scientific importance.
- Claim pointer. book/02b-response.qmd:33-34, 475-480, 514-517, 881-885.
- Evidence pointer. book/02b-response.qmd:405-424 (derivation uses only marker-genotype variance weighted by additive beta), 495-497, 583-586 (dominance GCA depends on opposite-pool frequencies).
- Concern. The chapter says it establishes that "the diversity that protects response is the within-pool part" and later that the constrained quantity "is therefore not the one that carries response". What is shown is that the genic variance of the current complete factorial, for an additive trait, depends on allele frequencies through p_Ak q_Ak + p_Bk q_Bk. With dominance, the variance among hybrids at a locus is [a + d(1 - 2p_B)]^2 p_A q_A + [a + d(1 - 2p_A)]^2 p_B q_B + 4 d^2 p_A q_A p_B q_B, which depends on between-pool divergence at fixed within-pool diversity. I computed it exactly for a = d = 1. At p_A = p_B = 0.2 it is 0.92. At p_A = 0.2, p_B = 0.8 it is 0.54. The within-pool term is 0.32 in both, while GD_BS is 0 and 0.18. With d = 0 the two variances are equal. The statements at lines 33-34 and 881-885 also move from genic variance to "response", although the covariance term, accuracy and transmission are not covered (lines 114-118, 499-518).
- Why it matters. This is the chapter's main link between the diversity budget and response, in a hybrid book where dominance is central. A reader could conclude that GD_BS is irrelevant to selectable variance in general.
- Resolution test. Each statement of the conclusion carries "additive trait, genic variance, current factorial", or a dominance derivation is added showing what survives. The dominance subsection (lines 583-638) should also say which variance enters i r sigma when d is nonzero, since it currently reports shares of heterosis with no link back to response.

**R1-M2** [02b-X2]
- Severity Major. Blocking No. Axis technical soundness.
- Claim pointer. book/02b-response.qmd:265-269, 279-292.
- Evidence pointer. book/02b-response.qmd:224, 242-261; rendered.md:144 and 274 (replicated table: mean 0.006, s.e. 0.016, maximum 0.134).
- Concern. (a) "A passing assertion therefore excludes biases of about that size and above" is not valid. Power of 0.8 at a true gap of 0.046 means the rule still passes with probability 0.20 there (and about 0.50 at 0.032). Power does not give an exclusion region. (b) "A mean relative gap smaller than about [0.032] cannot be excluded, and the result is the absence of a detectable gap above that size" treats the rejection threshold as a confidence limit. From the printed numbers the interval is mean plus or minus 2 s.e., about -0.026 to 0.039 (95% t interval about -0.027 to 0.039). Values between 0.032 and 0.039 are therefore not excluded, and the interval, not either of the two quoted sizes, answers the question. (c) "The replicated mean gap is within two standard errors of zero, so ... the seed-1 overprediction is consistent with sampling variation" does not follow. Whether one draw is typical depends on the per-seed distribution (s.d. 0.088), not on a test of the mean. (d) The seed-1 gap (0.134) is the largest of the 30 seeds, and the chapter does not say so, although the table maximum shows it. (e) The render-time `stopifnot()` at line 224 asserts non-rejection, so the document can only be built when the data agree with the claim. The t and non-central t error rates also assume normal per-seed gaps (not checked; sample skewness about -0.67 in my rerun) and treat the sample s.d. as the true one.
- Why it matters. This is the chapter's only replicated empirical inference, and a long passage teaches the reader how to bound a null result.
- Resolution test. Report the confidence interval for the mean gap and remove the exclusion reading of power. State that seed 1 is the maximum of the 30 and locate it in the per-seed distribution. Label the assertion as a regression guard or remove it. In my own rerun (not in the packet) on seeds 31 to 2030 the mean gap was 0.0052 (s.e. 0.0021) and 7.6% of seeds had a gap at least as large as seed 1, so the substantive reading is likely to survive. The small mean there differs from zero by about 2.5 s.e., which the "zero" framing should allow for.

**R1-M3** [02b-X3]
- Severity Major. Blocking No. Axis technical soundness.
- Claim pointer. book/02b-response.qmd:662-666, 734-739.
- Evidence pointer. book/02b-response.qmd:642-652; R/11_stage2.R:21-30; R/00_data.R:134-137 and 177.
- Concern. The default implies a_j = 1/sd(g_hat_j). For a BLUP, sd(g_hat_j) = r_j sd(g_j), so the implied economic weight per trait unit rises as accuracy r_j falls, and it also changes with the candidate set. The BLUP property b = a holds for any fixed a, so it cannot show that this particular a is sensible. Standardising shrunken predictions undoes the between-trait shrinkage that carries reliability. With the chapter's own matrices and g_hat = G P^-1 y, 1/sd(g_hat) is (0.94, 3.31) against 1/sd(g) of (0.71, 1.83), so the relative weight on moisture rises from 2.58 to 3.53 because moisture is predicted less accurately (r about 0.55 against 0.76). In addition, the traits of `simulate_data()` are scaled Z B computed from the simulated effects, not fitted predictions, so the BLUP condition is not exercised by the book's default data.
- Why it matters. The chapter says every chapter takes this default and concludes that the gap is "not a defect of `weights = NULL`". Users could believe the default is harmless once predictions are BLUP.
- Resolution test. State that a_j depends on reliability and on the candidate set, show the effect on the existing two-trait example, and limit "not a defect" to the statement that a'g_hat is optimal for a fixed, externally chosen a.

**Minor Comments**

**R1-m1** [02b-X4]
- Severity Minor. Axis technical soundness.
- Affected element. Breeder's equation check.
- Evidence pointer. book/02b-response.qmd:131-139, 152-162, 195-198, 217-219, 232-239.
- Issue. r and sigma_A are computed in sample from the true values, so by identity only the intensity and the mean regression residual can differ. The test is thus of near-normality and linearity, which this generator largely builds in. In seed 1 the residual is the larger part (0.546 of a 0.792 gap, about 69%), which is not said. Line 196 raises the "remaining gap", yet the replication omits the residual and reports index skewness, which no argument uses.
- Required correction. State what can differ, name the dominant part, replicate the residual part, and use or drop skewness.

**R1-m2** [02b-X5]
- Severity Minor. Axis technical soundness.
- Affected element. Finite-N intensity comparator.
- Evidence pointer. book/02b-response.qmd:195-199, 226-230, 273-277.
- Issue. The reference assumes 625 independent normal draws, but the genetic half of the index comes from 50 parent lines. In my 2000-seed rerun the s.d. of realised intensity was 0.053, against the quoted independent-draw 0.044. The means agree closely.
- Required correction. Say that the s.d. 0.044 is an independent-draw reference that understates dispersion for factorial candidates.

**R1-m3** [02b-X6]
- Severity Minor. Axis technical soundness.
- Affected element. Difference 2, "the bound holds on the realised set itself".
- Evidence pointer. book/02b-response.qmd:877-880; R/03_de_select.R:165-170 and 209-214.
- Issue. `sel_de` enforces the budget through a penalty (default 1000), and the source states "An overshoot is priced, not refused". The bound holds only for a returned set that is feasible.
- Required correction. Distinguish the definition of the constraint from its enforcement by the search.

**R1-m4** [02b-X7]
- Severity Minor. Axis technical soundness.
- Affected element. Warning box, "`eff_dim()` is the exception".
- Evidence pointer. book/02b-response.qmd:507-513; R/01_metrics.R:257, 271, 284-289.
- Issue. `ene()` and `ane()` also depend on multilocus structure. Shuffling alleles within loci in a 60-hybrid set (seed-1 data) left theta unchanged but moved ENE from 0.255 to 0.319, ANE from 0.248 to 0.306 and `eff_dim` from 26.7 to 57.0. `eff_dim` also uses squared eigenvalues, so it does not see the sign of the effect-weighted covariance that decides the term.
- Required correction. Restrict the sentence to the listed metrics or name the other exceptions, and note the sign blindness.

**R1-m5** [02b-X8]
- Severity Minor. Axis readability and soundness.
- Affected element. Conditions on the GD proxy.
- Evidence pointer. book/02b-response.qmd:477-480, 482-490, 499-502, 513-518.
- Issue. The condition "effect sizes unrelated to which loci lose diversity" should be zero covariance across trait loci between beta^2 and p_Aq_A + p_Bq_B, plus markers representing those loci. Case (a) calls a frequency condition "equivalently" a Hardy-Weinberg mixture (only the variance is equivalent), and combines "equal size at all m loci" with markers that "represent" the trait loci. The box gives "two separate reasons" and omits the effect weighting raised just above.
- Required correction. State the covariance condition, tidy case (a), and add weighting to the box. Beta is known here, so the condition could also be checked.

**R1-m6** [02b-X9]
- Severity Minor. Axis readability.
- Affected element. Two-trait index example.
- Evidence pointer. book/02b-response.qmd:689, 702-705, 804.
- Issue. Moisture has economic weight +1. Higher grain moisture is normally undesirable, so the example may confuse breeders.
- Required correction. Use a negative weight or rename the traits.

**R1-m7** [02b-X10]
- Severity Minor. Axis readability.
- Affected element. Notation.
- Evidence pointer. book/02b-response.qmd:93 and 761 (R); 153 and 679 (b); 559, 649 and 679 (a_i against a_j and the vector a).
- Issue. R is both response and restriction matrix, b is both regression slope and index weights, and a is overloaded.
- Required correction. Rename or flag at first reuse.

**R1-m8** [02b-X11]
- Severity Minor. Axis readability for nonspecialists.
- Affected element. Exposition.
- Evidence pointer. book/02b-response.qmd:97-98, 187-189, 363-366, 451-456, 575-581, 620-624, 755-758, 825-854.
- Issue. Machine-precision deviation reports, error-rate bookkeeping and source-access notes (including a footnote that a book was unavailable) crowd out the argument. The chapter has no figure. Line 825 says "independent check of the formula" without saying that it checks the gain formula, not the optimality of the restricted weights.
- Required correction. Move audit detail to the verification appendix or collapsed blocks, consider one figure of the gap across seeds, and name the formula checked.

**Technical failings that need to be addressed before the case is established**

R1-M1, R1-M2, R1-M3. None is blocking in the strict sense, since each can be resolved by rescoping or correcting the inference.

**Assessment against Nature-style criteria**

- Originality. The ingredients are standard theory. The distinctive element is tying them to the book's pool-partitioned diversity metrics. Novelty against the literature is not assessable (no search done).
- Scientific importance. High within the book, because it supplies the objective side of the diversity constraint. The chapter predicts nothing about response across cycles, and says so.
- Interdisciplinary readership. Mainly breeding and population genetics.
- Technical soundness. Algebra and code are sound as checked. Inference and scope need the corrections above.
- Readability for nonspecialists. Moderate to low (R1-m7, R1-m8). Definitions of response and genic variance are clear.

Not assessable from the supplied material. Forward-chapter results attributed to @sec-cycles and @sec-limits (lines 36-39, 518-523, 916-921). The claim that every chapter takes the default weights (lines 642-643). The wording of Preface item 3. All primary-literature attributions (Falconer and Mackay, Bulmer, Smith, Hazel, Kempthorne, Meuwissen).

**Recommendation posture**

Supportive after revision. Rescope the within-pool conclusion (R1-M1), correct the null-result inference (R1-M2) and qualify the default-weights defence (R1-M3). No new simulations are strictly required.

**Checked and found correct**

I reran key results with `pkgload::load_all` from the scratch directory r1. The packet chapter is identical to book/02b-response.qmd. No repository file was edited. Besides the listed sources I read R/01_metrics.R, R/03_de_select.R, R/10_stage1.R and R/11_stage2.R in part to verify code claims.

- Generator description, including h^2 as the expected genetic share of index variance (R/09_reference.R:43-51; lines 52-58).
- `sel_intensity()` equals phi(z)/q; i = 1.774; independent-draw finite-N mean 1.771, s.d. 0.044.
- Identities b S_I = i_real r sigma_A and realised minus regression response = mean selected residual.
- Seed-1 values (gap about 13%; realised variance 22.48, genic 25.21, term -2.72).
- 30-seed mean gap 0.0063, s.e. 0.016; false-alarm 5.5%; the 1.42 normal-approximation ratio.
- eq-response-genic and eq-response-ld; `genic_var()` and its oracle.
- Factorial identity Cov = (Cov_A + Cov_B)/4 and expectation zero of the term under independent loci with effects independent of genotypes.
- Both forms of eq-response-hybrid-var, the N/(N-1) factor, GD_T = GD_WS + GD_BS, and the equal-effect special cases.
- Additive GCA results (a_k = beta_k/2, GV = a_i + b_j, zero SCA, additive variance split, tester invariance).
- `heterosis_gca_sca()` weighting by the opposite pool; GCA/SCA shares 0.238, 0.228, 0.535 (SCA share 0.50 to 0.54 over 20 redraws of d with the same pools).
- Default weights and standardisation in `build_ctx_from_stage1()`/`build_ctx()`.
- Smith-Hazel weights, the proportionality condition and the BLUP algebra.
- eq-response-restricted satisfies C'b = 0; `index_restricted()` matches it; weights (0.654, -0.654); expected-gain formula and its Monte Carlo set-up.
- Affine ordering equivalence between f and G_0.5 group coancestry for contributions summing to one, given G_0.5 = 4f - 2J from the earlier-chapter record.

## Reviewer 2

**Scope disclosure.** I departed from the packet rule. Besides the packet and R sources, I read parts of `book/index.qmd`, `02-subdivided.qmd`, `09-optimal-contributions.qmd`, `11b`, `11c` and `references.bib`, and grepped `book/*.qmd`. No concern below rests on that material. Two things seen there are listed separately at the end, for the editor to use or discard. I saw no other review, read nothing under `.claude/`, and edited nothing in the repository.

### Overall assessment

This is one book chapter, not a journal manuscript, so I judge its advance as what it gives the reader of the book. Its useful content is a clear identity. In an additive trait on a complete A x B factorial of inbred lines, genic variance depends on within-pool allele frequencies only, weighted by squared effect. The identity checks out, and the chapter is unusually candid about unread sources and untested conditions.

The claim built on it is larger than the evidence. The chapter opens by promising what selection "buys" and what protects response, but no calculation links gene diversity to response. The additive condition drops out of later generalisations. The restricted-index example cannot test the formula it is offered to check.

### Who would be interested, and why

Hybrid breeders and quantitative geneticists who manage diversity within heterotic pools would want to know whether a total gene diversity budget protects future gain. Readers from conservation genetics or optimisation would value the distinction between total and within-pool diversity. Both need the scope of the answer stated more tightly than it is.

### Major strengths

1. Eq. response-hybrid-var (book/02b-response.qmd:422-424) is exact, short and consequential. It shows why a flat total gene diversity can accompany falling within-pool variance.
2. "Response" is defined narrowly and honestly before the first table (:110-119).
3. The seed-1 covariance term is correctly refused as a Bulmer effect and is checked against a disjoint block of seeds (:327-341, :382-412).
4. Unread sources are declared rather than silently cited.

### Major Concerns

**R2-M1.** [02b-X12] Severity Major. Blocking Yes. Axis scientific importance and claim strength.
Claim pointer. The chapter supplies how response depends on within-pool diversity and establishes that this diversity "protects response" (:28-35).
Evidence pointer. :103-104 and :136-138 use `sd(gv)` in the response equation, not genic variance. :110-119 states that the response measured is not transmitted across cycles. :305-321 shows realised and genic variance differ. :477-480 and :493-497 make gene diversity a proxy only under conditions that are untested or that the chapter's trait violates.
Concern. Each link from within-pool gene diversity to genic variance, to additive variance, to response, to next-cycle response is either conditional, absent or explicitly disclaimed. No table or figure varies diversity and reports variance or gain. The second condition (effects unrelated to which loci lose diversity) is exactly what selection on those effects tends to break, and it could be tested with this generator.
Reviewer check, illustrative only (teaching scale, 30 seeds, 200 random line subsets per seed, true additive values). Across random same-size subsets the correlation between within-pool gene diversity and genic variance was about 0.20 (s.e. 0.02) at 5 and at 10 lines per pool, although the two retained fractions agreed on average (0.834 and 0.833 at 5 lines). Selecting 5 lines per pool on additive value retained 0.835 of the diversity and 0.817 (s.e. 0.007) of the genic variance. So the proxy may be good in expectation and weak set by set, which matters because a budget compares sets.
Why it matters. This is the chapter's stated reason to exist and the support for a book-level argument.
Resolution test. Either restate the result as an identity about genic variance of one additive factorial, with "response" claims removed or marked as inference, or show with replication how variance and one-round gain change with within-pool diversity across selected and random sets.

**R2-M2.** [02b-X13] Severity Major. Blocking No. Axis technical soundness and scope.
Claim pointer. Gene diversity is a proxy for genic variance "only through" the within-pool part, and the budget "protects variance only through" it (:477-479, :884-886, :907-909).
Evidence pointer. :102-103 sets d = 0. :583-586 states that with dominance the average effect is evaluated at the opposite pool's frequencies (also earlier.md:8).
Concern. The additive condition is not carried into the general statements. With dominance, between-pool configuration changes the variance of combining ability, which :114-116 identifies as what a cycle transmits. Reviewer counterexample at one locus, a = 1, d = 0.8, pA = 0.5, using (a + d(1 - 2 p_tester))^2 p q summed over pools. At pB = 0.1 and pB = 0.9 both the within-pool and between-pool diversity are identical (0.34 and 0.08), yet the sums are 0.762 and 0.122. At pB = 0.5 within-pool diversity is higher (0.50) and the sum is lower (0.50) than at pB = 0.1.
Why it matters. Hybrid breeding is where dominance matters, and the book treats between-pool divergence as tied to heterosis. A reader will carry the conclusion to that case.
Resolution test. Attach "additive trait" to every generalisation, or derive the dominance case and say what survives.

**R2-M3.** [02b-X14] Severity Major. Blocking No. Axis technical soundness.
Claim pointer. The Monte Carlo is "an independent check of the formula" for the restricted index (:825-826), introduced as maximising aggregate gain under the restriction (:754-756).
Evidence pointer. :687-689, :804-811, :839-846. :769-772 says the maximiser derivation is not given.
Concern. With two traits and one restriction, R'Gb = 0.3 b1 + 0.3 b2 = 0 forces b2 = -b1 whatever the economic weights or phenotypic matrix. I confirmed that changing `a` to (7, -3), or changing P, returns a multiple of (1, -1), and that the bare vector (1, -1) gives identical gains. The assertions and the simulation test only the constraint (moisture gain), which any constraint-satisfying vector passes. Aggregate gain, the quantity restricted selection trades away, is never reported. At the chapter's own intensity it falls from 2.050 to 1.871 per round (about 8.8 percent).
Why it matters. The section compares "constrain" with "price", and the cost of the constraint is the substance of that comparison. The optimality property is untested.
Resolution test. Use at least three traits (or two free dimensions), report aggregate gain for both indices, and show by derivation or by a comparison with other feasible b that the formula is the best one.

**R2-M4.** [02b-X15] Severity Major. Blocking No. Axis originality and attribution.
Claim pointer. The constrained form "has two earlier lineages" and "both have that form" (:750, :895-899).
Evidence pointer. :756-759 says the Kempthorne paper was not read and its content "is not verified here". :896 says "reported from @kempthorne1959, not read". :749-750 asserts how the argument "is usually presented" with no source. :788-791 leaves novelty unchecked. :312-313 presents genic variance as "a definition of the chapter". :533-535 calls the orthogonal GCA/SCA split "the book's own". Further unread sources at :97-98, :325-326, :675-677, :782-783.
Concern. A precedent cannot be both unverified and asserted, and nothing can be reported from an unread source. The reader cannot separate textbook results, the book's restatements and anything new. The factorial split as computed here (row and column main effects plus interaction, :561-563) is a standard two-way decomposition, and earlier.md:8 records the GCA/SCA model with attributions to earlier workers (declared unverified), so an ownership claim needs to say precisely what is the book's. Genic variance placed only as a chapter definition may read as a new quantity.
Why it matters. The lineage section's whole contribution is attribution.
Resolution test. Read the sources and cite what they say, or reword to "cited for, not verified" without asserting their content. Add two or three sentences separating established results from the book's own application, and narrow "the book's own" to the specific item.

**R2-M5.** [02b-X16] Severity Major. Blocking No. Axis technical soundness and importance.
Claim pointer. The default amounts to economic weights 1/sd of predicted value, and the phenotypic mismatch "is not a defect of `weights = NULL`" (:649-652, :734-739).
Evidence pointer. :664-668, :718-723. `R/00_data.R:177` standardises predicted traits across candidates.
Concern. Under the BLUP property the chapter invokes, Var(g_hat) equals r^2 Var(g), so a_j = 1/(r_j sigma_gj). The implied weight per genetic unit rises as a trait's accuracy falls. At equal genetic variance, accuracy 0.4 receives twice the weight of 0.8. That weight depends on data quality and candidate set, so it is not an economic statement, and it offsets the shrinkage that makes BLUP weighting optimal. The "verification" is also nearly automatic (one record, known means, invertible linear map) and does not cover predictions that borrow across related hybrids.
Why it matters. This is probably the most actionable message for a user of the package, and it is missed.
Resolution test. State the accuracy dependence, recommend supplying explicit weights, and limit the "not a defect" sentence to the matter of phenotypic versus predicted criteria.

**R2-M6.** [02b-X17] Severity Major. Blocking No. Axis importance of the evidence.
Claim pointer. The check of the breeder's equation "here" (:89, :279-282).
Evidence pointer. :55-58, :102-104, :132-138, :164-175, :209-220.
Concern. The index is the true additive value plus independent normal noise, and r and sigma are computed from the true values. By the chapter's own identities only the realised intensity and the mean residual of the selected set can differ from prediction. The replication holds heritability, selected fraction and architecture fixed, so it offers no condition under which the equation would be expected to fail. A long error-rate analysis (:242-292) then dominates a result that mostly confirms the generator.
Why it matters. A reader may take "within two standard errors" as evidence about breeding practice. The scope sentences help, but the section teaches little for its length.
Resolution test. Either shorten to a labelled consistency check, or vary a factor that can break the equation (selected fraction, heritability, few QTL, a second round after selection).

**R2-M7.** [02b-X18] Severity Major. Blocking No. Axis claim strength.
Claim pointer. @sec-limits finds a decaying covariance term, argues that "ignoring this term is justified" and ranks its cost below that of allele-frequency change (:916-922).
Evidence pointer. :916-922 is the only support in the packet. The warning box at :504-524 states the metrics cannot see the term.
Concern. A conclusion that licenses the book's constraint is asserted with no number or interval. Its truth is not assessable from the packet (see the out-of-packet note).
Why it matters. It closes the one gap the chapter calls serious (:501-502).
Resolution test. Check the sentence against the cited chapter's stated conclusion and quote its uncertainty, or reduce it to "is tested in @sec-limits".

### Minor Comments

**R2-m1.** [02b-X19] Severity Minor. Axis technical soundness. Element, the inference from the passing assertion. Evidence :267-269, :279-284. Issue. Non-rejection with 80 percent power at 0.046 does not "exclude" such biases. The interval mean plus or minus 2 s.e. reaches about 0.038 (0.006 + 2 x 0.016), so gaps between 0.032 and 0.038 remain compatible, contrary to "above that size". Correction. Report the interval and drop "excludes".

**R2-m2.** [02b-X20] Severity Minor. Axis readability. Element, software verification in running prose. Evidence :187-189, :242-250, :363-366, :451-456, :575-581, :620-624, :726-741. Issue. Floating-point deviations, false-alarm rates of build assertions and "stops the render" obscure the argument for nonspecialists. Correction. Move to a fold or the verification appendix and keep one sentence each.

**R2-m3.** [02b-X21] Severity Minor. Axis readability and readership. Element, absence of any figure. Evidence, the source has no figure chunk. Correction. One plot of genic variance against within-pool and total diversity would carry the main idea.

**R2-m4.** [02b-X22] Severity Minor. Axis coherence and importance. Element, roadmap and the combining-ability section. Evidence :42-46, :526, :640, :587-594, :635-638. Issue. The roadmap omits two of the main sections. The dominance shares come from one arbitrary draw of d and are not connected to response (SCA share 0.535 here; my 50 redraws of d at the same mean and s.d. ranged about 0.47 to 0.60). Correction. Announce the sections and say what each adds to "what selection buys", or shorten and point to @sec-heterosis.

**R2-m5.** [02b-X23] Severity Minor. Axis technical soundness. Element, `eff_dim()` exception. Evidence :512-514 and :498-502. Issue. It depends on the spectrum of the centred coancestry, which is unchanged by recoding alleles, so it is blind to the sign of disequilibrium and cannot separate Bulmer-type negative covariance from positive covariance. Correction. Add that sentence.

**R2-m6.** [02b-X24] Severity Minor. Axis readability. Element, "restricted direction". Evidence :787-788, :884-886. Issue. A term defined for the columns of R is applied to a quadratic constraint on a selected set. Correction. Say "constrained quantity".

**R2-m7.** [02b-X25] Severity Minor. Axis readability. Element, finite-N intensity. Evidence :195-199, :274-277. Issue. The finite-N correction (1.771 against 1.774) is negligible beside the seed-1 shortfall (1.701), which the text could say plainly. Correction. State that sampling, not finite N, accounts for the intensity part.

### Technical failings to address before the case is established

R2-M1 and R2-M2 (central claim and its scope), R2-M3 (restricted-index check cannot test the formula), R2-M5 (implied weights), R2-m1 (interval statement).

### Assessment against Nature-style criteria

- **Originality.** Modest, which is acceptable for a textbook chapter. The identity is elementary and its value is in the two-pool framing. Novelty is neither claimed clearly nor positioned (R2-M4).
- **Scientific importance.** Potentially high for the book, since it motivates monitoring within-pool diversity. Not yet shown for response (R2-M1, R2-M2).
- **Interdisciplinary readership.** Limited. Heavy dependence on earlier chapters, many symbols, no figure, no plain statement of takeaways.
- **Technical soundness.** Identities and code agree where I checked. Inference and the restricted-index test are weaker than the identities.
- **Readability for nonspecialists.** Low to moderate. Six loosely joined topics and extensive verification and provenance text.

### Recommendation posture

Support after major revision. The additive identity can stand now. The claims about protecting response need narrowing or a demonstration.

### Checked and found correct

- Packet chapter is byte-identical to `book/02b-response.qmd`.
- Reproduced for seed 1 the predicted and realised response (5.908, 5.116) and the realised and genic variance (22.48, 25.21).
- Eq. response-hybrid-var, both forms, and the GD_T = GD_WS + GD_BS split, by algebra.
- Mixture-base limit, p q / 2 and m beta^2 GD_T / 4 under the stated conditions.
- Identities (1) and (2) at :164-175, by algebra.
- Smith-Hazel proportionality condition, the sufficient condition, and b = a for BLUP criteria with invertible Var(g_hat).
- The restricted formula satisfies R'Gb = 0 and matches `index_restricted()` (`R/15_response.R:119`). It is the standard Lagrangian form by my algebra, so M3 concerns the evidence shown, not the formula.
- `genic_var()`, `ref_genic_var()`, `sel_intensity()`, `simulate_pools()`, `heterosis_value()`, `heterosis_gca_sca()` and `build_ctx()` do what the chapter says.
- Expectation-zero argument for the founder covariance term under assumptions (i) and (ii).
- The affine G_0.5 and f ordering statement agrees with earlier.md.
- Power ratio 1.42 normal approximation arithmetic. I did not rerun the Monte Carlo tables, the 230-seed block or the render.

### Out-of-packet note (not part of the concerns, editor to verify)

1. `book/11c-limits.qmd:840-841` says the ordering of the two costs "is therefore not established here", and `:695` and `:826` report that decay or trend is not shown. This appears to contradict 02b:916-922. If confirmed, R2-M7 becomes a factual misreport and I would treat it as blocking for that paragraph.
2. `book/09-optimal-contributions.qmd` near :129 says the Kempthorne problem statement was read in full text, while 02b:756-758 says the paper was not read. The two chapters should agree.

Reviewer scripts are in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02b/r2` (`chk.R`, `proxy.R`).

## Reviewer 3

Scope note. The material is one chapter of a book (book/02b-response.qmd), not a journal manuscript. Nature-style criteria are applied by analogy, and book navigation and teaching aims are allowed for. Claims about chapters other than 00 to 02, about the Preface, and about external sources are not assessable from the packet.

### Overall assessment

The mathematics I checked is correct, the printed numbers I recomputed agree, and the chapter is unusually candid about scope. The weakness is exposition. A reader from outside the specialty meets software verification output, repeated provenance disclaimers, colliding symbols and terms that are never defined, and has to extract each scientific result from among them. Two points of statistical presentation also need correction. The seed used as the running example is the most extreme of the 30 replicates and the text does not say so, and a power calculation is read as an exclusion limit. I find no blocking problem.

### Who would be interested in the results, and why

Plant and animal breeders and students of genomic selection would value the link between gene diversity and genic variance (only the within-pool part enters genic variance among A x B hybrids), the explanation of what default trait weights assume, and the comparison of a restricted index with a diversity budget. Readers from optimisation, statistics or computing who arrive for the constrained selection problem need the same material but are the group least served by the present text.

### Major strengths

1. The object tested is stated plainly. The "response" measured is a genetic selection differential and not a transmitted response (book/02b-response.qmd:110-119, 295-301).
2. Equation eq-response-hybrid-var and the two special cases give a compact and correct account of when gene diversity stands in for genic variance, with the untested condition on effect sizes declared (book/02b-response.qmd:422-497).
3. The chapter says what it does not show, for the Bulmer term, the restricted index and the alpha constraint (book/02b-response.qmd:327-341, 862-902).
4. The numbers are generated by code, and the restricted index formula is also checked by Monte Carlo selection (book/02b-response.qmd:832-854).

### Major Concerns

#### R3-M1 [02b-X26]
**Severity** Major. **Blocking** No. **Axis** readability for nonspecialists.
**Claim pointer** Each section is meant to establish a result about response, variance, combining ability or index weights.
**Evidence pointer** book/02b-response.qmd:15-23, 176-189, 242-269, 363-373, 395-412, 451-456, 575-581, 619-624, 722-741, 822-854.
**Concern** The narrative is repeatedly interrupted by floating-point deviations, tolerances, `stopifnot()` behaviour, false-alarm rates of render checks, "oracle" calls and non-central t computations about the assertion itself. Several paragraphs consist almost wholly of such output (for example 451-456 and 575-581). "stopifnot", "render", "oracle" and "tolerance of the setup" are not explained for a scientific reader. The chapter has no figure and no closing statement of what was established. "Where this connects" (905-925) is a list of cross-references.
**Why it matters** A reader cannot tell a scientific finding (genic variance sees only the within-pool part) from a unit test (a deviation of 1e-16), so the main results are easy to miss.
**Resolution test** A reader outside the specialty, skipping code, can state one finding per section. Verification numbers sit in a collapsed block, a single table or the verification appendix. The chapter ends with a short list of findings and their conditions. One figure showing the replicated predicted and realised response would help.

#### R3-M2 [02b-X27]
**Severity** Major. **Blocking** No. **Axis** readability and interdisciplinary readership.
**Claim pointer** The equations and symbols let a reader follow the argument.
**Evidence pointer** All in book/02b-response.qmd, lines as listed below.
**Concern** Symbols are undefined, defined late or reused.
- h squared appears from line 12 and is explained at 56-59 only as a share of index variance. It is never named heritability. The word first appears at 711, for a different symbol c.
- h at 99-100 ("for r = h") is undefined, and the condition under which r equals h is not given.
- The bar-g of line 243 is the mean relative gap and is never defined. At 776 bar-g is the genetic level of selected parents. Lines 657-664 use g for trait genetic values.
- n is the number selected at 191-197 and the number of seeds at 244-249.
- a is a per-locus effect a_k (541-543), a line value a_i in the same passage (545), and an economic weight a_j or vector a (650-657).
- b is a regression slope (166), a pool-B line value b_j (545) and an index weight vector (659). i is selection intensity (93-95) and a line subscript (544-545). R is response (93) and a restriction matrix (760).
- "Index" means the single noisy criterion (53-58), the economic-weight sum (646-650) and the Smith-Hazel index (673).
- GD_BI (29) and GD_WI (475-476) are never expanded in words. theta_S, N_s, F_hom, F_drift, f and allelic richness appear at 507-512 without definition here, and GD_T = 1 - theta_S is given only at 881.
**Why it matters** These carry the chapter's chain from variance to response to constraint. Collisions such as a_k, a_i, a_j and the two meanings of bar-g invite wrong readings.
**Resolution test** A short symbol table or first-use definitions cover every item above. h and h squared are defined in words where first used. bar-g at 243, n at 244 and at least one of the a families are renamed.

#### R3-M3 [02b-X28]
**Severity** Major. **Blocking** No. **Axis** technical soundness and readability.
**Claim pointer** The seed-1 draw illustrates how well the breeder's equation does ("overpredicts, by about 13 percent").
**Evidence pointer** book/02b-response.qmd:141-142, 164-189, 279-280, 292-293. Rendered table, packet rendered.md:272-276 (maximum relative gap 0.134).
**Concern** Seed 1 gives the largest overprediction of all 30 seeds. I recomputed the sweep and its gap, 0.1339, ranks first. In the disjoint seeds 31 to 230, 9 percent exceed it. The text says only that seed 1 is one of the 30 and that its gap is consistent with sampling variation. The reader sees a minimum and maximum but is not told that the running example is the maximum. The detailed decomposition (intensity and the mean residual of -0.546) is therefore a decomposition of an extreme case.
**Why it matters** A nonspecialist will take 13 percent as the typical error of the equation, although the replicated mean is 0.6 percent.
**Resolution test** The first mention of the 13 percent says that it is the largest of the 30 seeds (computed in code), or the worked example is replaced by a draw chosen without regard to outcome and described as such, with the replicated result stated first.

#### R3-M4 [02b-X29]
**Severity** Major. **Blocking** No. **Axis** technical soundness.
**Claim pointer** "A passing assertion therefore excludes biases of about that size and above", and the replicated result as "absence of a detectable gap above" two standard errors.
**Evidence pointer** book/02b-response.qmd:224, 263-269, 279-289.
**Concern** A rule with 80 percent power at a true gap of 0.046 passes 20 percent of the time at that gap, so passing does not exclude it. The statement at 281-283 uses two standard errors (0.032) without the point estimate. The interval that answers "which gaps remain compatible" is the confidence interval, which I compute as about -0.027 to 0.039 (95 percent, t with 29 df). The rendering also stops unless the null result holds (line 224), so the published page can only ever report it. The long account of the gate's error rates does not remove this and is very hard to follow.
**Why it matters** This is the only replicated test of the chapter's first equation, and it teaches readers to read power as exclusion.
**Resolution test** Report the mean gap with its confidence interval and state compatibility from that interval. Remove "excludes" from the power statement. Treat the render gate as software testing outside the scientific text.

### Minor Comments

#### R3-m1 [02b-X30]
**Severity** Minor. **Axis** readability. **Affected element** opening and roadmap.
**Evidence pointer** book/02b-response.qmd:25-46, 110.
**Issue** The chapter opens with book logistics. "Response" is first defined at 110, after the equation. "The asymmetry" (36) has a referent several sentences back. "Constrained programme", "crossover" and the alpha constraint are used before explanation (alpha is described at 872-875). The roadmap (41-46) omits the combining-ability and trait-weight sections (526-741).
**Required correction** Open with the question in plain words, define response, and list all sections with how each serves it.

#### R3-m2 [02b-X31]
**Severity** Minor. **Axis** importance and technical soundness. **Affected element** meaning of the breeder's equation check.
**Evidence pointer** book/02b-response.qmd:53-59, 106-119; R/09_reference.R:45-47.
**Issue** The index is the standardised genetic value plus independent normal noise, so near agreement with i r sigma_A is expected from the construction whenever the values are near normal. The text does not say this. It also does not point out that r (0.702 for seed 1) should lie near h = 0.707. "Response" for a selection differential will confuse readers who know the textbook usage.
**Required correction** Add one or two sentences saying that this checks consistency of the generator with the normal theory, compare r with h, and consider calling the quantity the genetic selection differential throughout.

#### R3-m3 [02b-X32]
**Severity** Minor. **Axis** readability. **Affected element** tbl-response-gap.
**Evidence pointer** book/02b-response.qmd:141-162, 203, 219, 234.
**Issue** The text says the table splits the gap into intensity and regression parts, but neither part nor the predicted response is a row. The reader must subtract across two tables (I obtain 0.245 and 0.546). One "value" column mixes intensities, responses and skewness. Skewness is reported in two tables and never interpreted in prose.
**Required correction** Show predicted response, the two parts and realised response as rows, and either say what skewness is for or drop it.

#### R3-m4 [02b-X33]
**Severity** Minor. **Axis** readability. **Affected element** genic variance section.
**Evidence pointer** book/02b-response.qmd:305-325, 340, 497.
**Issue** "Split it in two" is followed by definitions of genic and realised variance, although the two parts are genic variance and the covariance term. "Covariance term", "gametic-phase disequilibrium", "linkage disequilibrium", the code name `ld` and "Bulmer effect" are never connected in one definition.
**Required correction** Write realised = genic + covariance term first, then define the disequilibrium names and the Bulmer effect once.

#### R3-m5 [02b-X34]
**Severity** Minor. **Axis** technical soundness. **Affected element** seed sweep of the covariance term.
**Evidence pointer** book/02b-response.qmd:333-339, 395-412; R/09_reference.R:42-43.
**Issue** `beta` is drawn with mean zero, independently across loci and of the genotypes, and redrawn per seed. The expected covariance term is then zero for any genotype matrix, including one in strong disequilibrium. In a check with 300 identical loci (4000 effect draws) the mean term was -1.3 (s.e. 1.6, z = -0.80) with s.d. 103. The z test therefore cannot support the argument from assumptions (i) and (ii).
**Required correction** Say that the zero mean also follows from the random signs of the effects, and that the sweep shows the spread of the term, not the absence of covariance among loci. A test of the latter would hold the effects fixed.

#### R3-m6 [02b-X35]
**Severity** Minor. **Axis** readability. **Affected element** warning box.
**Evidence pointer** book/02b-response.qmd:504-524.
**Issue** A dense list of undefined metrics leads the box. "Weights loci by nothing, not by effect" is garbled. "The covariance term does not move a single allele frequency" compresses the point that populations with equal allele frequencies can differ in this term.
**Required correction** State the point in one plain sentence first, then list the metrics with a pointer to their definitions.

#### R3-m7 [02b-X36]
**Severity** Minor. **Axis** readability and interdisciplinary readership. **Affected element** combining-ability section and tbl-response-gca-sca.
**Evidence pointer** book/02b-response.qmd:528-534, 551-552, 580-581, 586-638.
**Issue** "Breeding value" is not defined. H is given only as a function call and is never said in words to be the sum of dominance effects over heterozygous loci (see R/13_dominance.R:35-38). The table labels are code names. The five-tester result is printed as a deviation without saying that the GCA estimates are unchanged. The link to response is not drawn, so a reader cannot say why a specific-combining-ability share of 0.535 matters here.
**Required correction** Define H and breeding value, label the rows in words, state the tester result, and add one sentence on what the split implies for selection on line effects.

#### R3-m8 [02b-X37]
**Severity** Minor. **Axis** readability and technical soundness. **Affected element** trait-weight section and example.
**Evidence pointer** book/02b-response.qmd:640, 646-652, 686-705.
**Issue** The heading is a code argument. The example gives moisture an economic weight of +1, while in grain breeding higher harvest moisture is usually penalised (my domain judgement), and the negative index weight may then be misread as that penalty. Also, a_j = 1/sd(ghat_j) depends on prediction accuracy, since for BLUP sd(ghat_j) = r_j times sigma_gj, so a less accurately predicted trait receives a larger implied economic weight. This consequence is not stated.
**Required correction** Use a plain-language heading, use neutral trait names or a negative weight, and state the dependence on accuracy.

#### R3-m9 [02b-X38]
**Severity** Minor. **Axis** importance and readability. **Affected element** tbl-response-restricted.
**Evidence pointer** book/02b-response.qmd:793-820.
**Issue** The restricted index is introduced as maximising aggregate gain under a restriction, but the table shows no aggregate or yield gain, so the cost of the restriction is invisible. With the chapter's matrices and intensity I obtain aggregate gain 2.050 (Smith-Hazel) against 1.871 (restricted), and yield gain 1.831 against 1.871.
**Required correction** Add the aggregate and yield gain rows and one sentence on the cost.

#### R3-m10 [02b-X39]
**Severity** Minor. **Axis** readability. **Affected element** lineage and four differences.
**Evidence pointer** book/02b-response.qmd:760-761, 787-791, 881-885, compare 515-517.
**Issue** "Not new to this book, and the restricted direction is not its contribution" is ambiguous about what originates where. "Restricted direction" denotes trait combinations at 761 and the gene diversity budget at 884. "It protects variance only through GD_WS" can read as a guarantee, although 515-517 shows that a flat GD_T can accompany a falling GD_WS.
**Required correction** Say directly that constraining a group coancestry predates this book, use separate terms for the two restrictions, and say that the budget does not by itself guarantee GD_WS.

#### R3-m11 [02b-X40]
**Severity** Minor. **Axis** readability. **Affected element** closing section.
**Evidence pointer** book/02b-response.qmd:905-925, especially 920.
**Issue** "That cost" has no antecedent. The report of the later chapter's finding is compressed and carries no number. Its truth is not assessable here.
**Required correction** Name the cost, shorten the navigation text and summarise this chapter first.

#### R3-m12 [02b-X41]
**Severity** Minor. **Axis** readability and scholarship. **Affected element** source disclaimers.
**Evidence pointer** book/02b-response.qmd:97-98, 325-326, 673-677, 754-758, 783, 894-899.
**Issue** Repeated "not read" statements are honest but interrupt the argument, and several attributions remain unverified.
**Required correction** Verify the sources where possible and gather any remaining limits in one note.

#### R3-m13 [02b-X42]
**Severity** Minor. **Axis** technical soundness. **Affected element** definition of selection intensity.
**Evidence pointer** book/02b-response.qmd:95, 191-197.
**Issue** i is called a property of the selected fraction alone, then shown to depend on N in finite samples.
**Required correction** Qualify the first statement as the large normal population value.

### Technical failings that need to be addressed before the case is established

None is blocking. R3-M4 (power read as exclusion) and R3-M3 (extreme draw undisclosed) should be corrected before the replicated check is presented as it stands. R3-m5 should be corrected so that the seed sweep is not read as support it cannot give.

### Assessment against Nature-style criteria

- **Originality.** A textbook synthesis. The chapter itself disclaims novelty for constraining a group coancestry (787-791). Its own contribution relative to the wider literature is stated as unchecked (788-791). Priority is not assessable from the packet.
- **Scientific importance.** Useful within the book, because it limits what a gene diversity budget can be said to protect. Results rest on one teaching scale and an additive trait, as declared (293-297).
- **Interdisciplinary readership.** Limited at present by R3-M1 and R3-M2. The restricted-index and budget comparison could interest optimisation readers if terms were fixed.
- **Technical soundness.** Good for the algebra and code I checked. Exceptions are R3-M3, R3-M4, R3-m5.
- **Readability for nonspecialists.** The weakest axis. Needs definitions, consistent symbols, removal of verification output from the narrative, and a summary.

### Recommendation posture

Revise. Substantial but mostly editorial work, plus two short statistical corrections. No new simulations are required for the central statements. No blocking issue.

### What I checked and found correct

- The packet chapter.qmd is byte-identical to book/02b-response.qmd.
- Recomputed with `pkgload::load_all` (script at /private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02b/r3/chk.R): seed-1 gap 0.134 and r 0.702, 30-seed mean gap 0.006 with s.e. 0.016.
- Identities (1) and (2) of the gap decomposition (book/02b-response.qmd:164-175).
- Both forms of eq-response-hybrid-var, GD_T = GD_WS + GD_BS, and special cases (a) and (b) (the "equivalently" in (a) holds for the variance formula).
- eq-response-ld, and `genic_var()` against `ref_genic_var()` in source.
- The description of `simulate_pools()` against R/09_reference.R:27-53.
- `sel_intensity()` against the stated formula (R/05_pipeline_metrics.R:291).
- Default weights and standardisation in `build_ctx()` (R/00_data.R:174-177; R/11_stage2.R:24).
- No-dominance GCA statements (a_k = beta_k/2, additive factorial split), and the descriptions of `heterosis_value()` and `heterosis_gca_sca()`.
- C'b = 0 for eq-response-restricted by substitution, the restricted-table covariance and moisture gain, and the proportionality condition for Smith-Hazel weights. The two BLUP checks are algebraically right (they are matrix identities, not independent evidence).
- False-alarm rate 5.5 percent, the normal-approximation ratio 1.42, and the 0.53 s.d. statement.
- Consistency with the earlier-chapter record on GD_BI, the deferred mixture-base argument, assumption A3 and the G0.5 affine map.
- `eff_dim()` does respond to covariance among loci (R/01_metrics.R:284-290, by algebra).

Not checked: the claim that every chapter takes the default weights (643), statements about the cycles, limits, AlphaSimR and OCS chapters, the Preface item, and all external citations. Besides the listed R files I viewed short excerpts of R/11_stage2.R and R/01_metrics.R to locate called functions. I edited nothing in the repository.

## Cross-review synthesis (post-review; not shown to reviewers)

### Consensus strengths

- "Response" is defined narrowly and honestly as a selection differential on the selected hybrids (R1, R2, R3).
- The hybrid variance identity and the within-pool and between-pool split are exact and consequential (R1, R2, R3).
- Scope limits and unread sources are declared (R1, R2, R3).
- The seed-1 covariance term is correctly kept apart from a Bulmer effect (R1, R2).

### Consensus blocking concerns

None. Only one reviewer concern is marked blocking (02b-X12, R2-M1). Reviewer 1 raises an overlapping point (02b-X1) and marks it non-blocking.

### Other consensus major concerns

Original severity and blocking status are preserved in brackets.

| Key | Concern | Source IDs |
|---|---|---|
| K1 | The within-pool result is an identity for genic variance of an additive trait in one factorial, but it is later worded as protecting "response" and without the additive condition (02b:33-34, 477-480, 514-517, 884-886) | 02b-X1 [Major, No], 02b-X12 [Major, Yes], 02b-X13 [Major, No] |
| K2 | Power of 0.8 is read as exclusion, and the rule threshold as a confidence limit (02b:267-269, 279-287) | 02b-X2 [Major, No], 02b-X29 [Major, No], 02b-X19 [Minor] |
| K3 | The seed-1 gap, used as the worked example, is the largest of the 30 and the text does not say so (02b:141-142, 292-293) | 02b-X2 [Major, No], 02b-X28 [Major, No] |
| K4 | $a_j = 1/\mathrm{sd}(\hat g_j)$ depends on prediction accuracy and candidate set, which the "not a defect" passage omits (02b:649-652, 734-739) | 02b-X3 [Major, No], 02b-X16 [Major, No], 02b-X37 [Minor] |
| K5 | The breeder's equation check can differ from prediction only through intensity and residual, so it is largely a consistency check of the generator | 02b-X17 [Major, No], 02b-X4 [Minor], 02b-X31 [Minor] |
| K6 | Verification output and build-assertion statistics crowd out the argument; no figure | 02b-X26 [Major, No], 02b-X11, 02b-X20, 02b-X21 [Minor] |
| K7 | Symbols collide or are undefined ($R$, $a$, $b$, $\bar g$, $n$, "restricted direction") | 02b-X27 [Major, No], 02b-X10, 02b-X24, 02b-X39 [Minor] |
| K8 | The restricted-index example reports no cost in aggregate gain and tests the constraint, not optimality | 02b-X14 [Major, No], 02b-X38, 02b-X11 [Minor] |

### Where emphasis differs across reviewers

- Blocking calibration. R2 holds that the chapter's reason to exist (what protects response) is not established (02b-X12). R1 treats the same overreach as repairable by rescoping (02b-X1). R3 finds no blocking issue. Editor reading. Rescoping the sentences meets either of R2's two resolution options, so no new simulation is forced.
- Attribution of unread sources and ownership claims is Major for R2 (02b-X15) and Minor for R3 (02b-X41).
- Later-chapter report on `@sec-limits` is raised as Major only by R2 (02b-X18) and noted as unclear or unassessable by R3 (02b-X40) and R1. The audit confirms it (02b-X43).
- Single-reviewer points worth keeping. The $|z| < 3$ test of the covariance term cannot test assumptions (i) and (ii), since random independent effects give a zero mean for any genotypes (02b-X34). The budget is enforced by penalty, so it does not hold on every returned set (02b-X6). The dispersion reference for realised intensity assumes independent candidates (02b-X5).

### Forensic consistency findings

Run after the three reports were frozen. Nothing was fed back to reviewers and no report was edited.

**AUD-01 = 02b-X43. `confirmed_internal_error`. Editor severity Major; correct before approval (editor judgement, not a reviewer blocking flag).**
- Location `book/02b-response.qmd:520-523` and `:916-922`.
- Claim pointer `@sec-limits` measures how quickly the covariance term decays, finds it largest in early cycles and decaying with recombination, argues from the decay that constraining allele frequencies and ignoring the term is justified, and ranks its cost below the cost of frequency change.
- Evidence pointer `book/11c-limits.qmd:626-631` (no trend detected, not evidence of no decay; persistence supported), `:693-696` (decay "not shown either way"), `:822-826` (no trend), `:838-842` ("The ordering of the two bills is therefore not established here").
- Check Text comparison, plus a search of 11c for "ignor", "justif" and "largest" (no supporting statement found).
- Result The later chapter states the opposite on decay and on the ordering.
- Impact The chapter closes by licensing the book's constraint with a conclusion the cited chapter withholds.
- Resolution test Rewrite both passages from 11c:822-842, or reduce them to "is tested in `@sec-limits`".
- Reviewer overlap 02b-X18 (R2-M7), raised there as unsupported.

**AUD-02 = 02b-X44. `provenance_gap`. Minor.**
- Location `book/02b-response.qmd:756-758` and `:895-897` against `book/09-optimal-contributions.qmd:127-130`.
- Result 02b says Kempthorne and Nordskog (1959) was not read and its content is not verified. 09 says the problem statement was read in full text and the solution was not.
- Resolution test Use one access statement in both chapters.
- Reviewer overlap Mentioned in R2's out-of-packet note; related to 02b-X15.

Other results.

| ID | Check | Status | Result |
|---|---|---|---|
| AUD-03 | Reproduction. Chapter knitted in the scratchpad, `pkgload::load_all` on the working tree; freeze hash against source md5 | `passed` | Hash matches. All prose lines identical to the committed render; table values agree |
| AUD-04 | Arithmetic (response parts, covariance term and share, $z$, GCA/SCA sum and shares, $N/(N-1)$, Smith-Hazel weights and gain) | `passed` | Consistent to printed rounding |
| AUD-05 | Bound $\mathrm{Var}(x_k)/(\bar p_k \bar q_k) \le 1/2$ (02b:466-467) | `passed` | Range 0.107 to 0.5 |
| AUD-06 | Inference at 02b:267-269 and 281-283 | `confirmed_internal_error` | 95 % t interval $-0.027$ to $0.039$. The rule still passes with probability 0.200 at a true gap equal to the "excluded" 0.046, and 0.493 at 0.032. Maps to K2 |
| AUD-07 | Place of seed 1 among the 30 gaps | `passed` (disclosure gap) | 0.1339, rank 1 of 30. Maps to K3 |
| AUD-08 | "The bound holds on the realised set itself" (02b:877-880) against code | `confirmed_internal_error` for the DE route | `R/03_de_select.R:179` "An overshoot is priced, not refused"; same in `09:120-123`. True only of a returned set that is checked feasible. Maps to 02b-X6 |
| AUD-09 | "Every chapter takes that default" (02b:642-643) | `passed` | The search of `book/*.qmd` finds no non-`NULL` `weights` argument passed to `stage2_select()` |
| AUD-10 | "As item 3 of the Preface also notes" (02b:884-886) | `passed` | `index.qmd` item 3 says it, with the condition on effect sizes |
| AUD-11 | Reviewer numbers recomputed | `passed` | 02b-X1 variances 0.92 and 0.54; 02b-X13 sums 0.762 and 0.122; 02b-X3 inverse s.d. 0.94 and 3.31 against 0.71 and 1.83; 02b-X14 restricted weights stay proportional to $(1,-1)$ under $\mathbf a = (7,-3)$; 02b-X14 and X38 aggregate gain 2.050 against 1.871, yield 1.831 against 1.871 |
| AUD-12 | Other reviewer simulations (R1 2000-seed rerun and allele shuffle; R2 proxy correlation and redraws of $d$; R3 identical-loci check and share of seeds above seed 1) | `not_assessable` here | Not rerun. Do not quote them in the book without regeneration |
| AUD-13 | `nature-shared` consistency sweep | not run | Directory absent from the installed copy |

### Minor revision checklist

- Replicated check. State what can differ and which part dominates (X4); independent-draw dispersion reference (X5); finite-$N$ remark (X25); qualify "property of the selected fraction alone" (X42); say it is a generator consistency check and compare $r$ with $h$ (X31); show predicted, parts and realised as rows and use or drop skewness (X32, X4); report the interval (X19).
- Genic variance. State the covariance condition and tidy case (a) (X8); write realised = genic + covariance and connect the disequilibrium names (X33); correct the reading of the $z$ test (X34).
- Warning box. `eff_dim()` is not the only multilocus metric and is blind to sign (X7, X23); lead with one plain sentence (X35).
- Combining ability. Define $H$ and breeding value, label rows, link to response, announce the section (X36, X22).
- Indices. Neutral or negatively weighted second trait (X9, X37); aggregate gain rows (X38); say what the Monte Carlo checks (X11); "constrained quantity" and clearer lineage wording (X24, X39).
- Constraint. Separate the definition of the budget from its enforcement (X6).
- Exposition. Opening and roadmap (X30, X22); notation (X10); verification text and figure (X11, X20, X21); closing section and dangling "that cost" (X40, with X43); source notes (X41, with X44).

### Broad-interest and significance readout

Useful mainly to hybrid breeders, quantitative geneticists and users of the package. All three reviewers judge originality modest, which suits a textbook chapter, and find the algebra and code sound where checked. The weak parts are the wording of what the algebra implies and the readability.

### Most important issues to resolve

1. Correct the report of `@sec-limits` (X43, X18).
2. Rescope "protects response" to genic variance of an additive trait on the current factorial, everywhere it appears (X12, X1, X13).
3. Report the mean gap with its interval, drop "excludes", and disclose that seed 1 is the largest gap (X2, X28, X29, X19).
4. State the accuracy dependence of the default weights and narrow "not a defect" (X3, X16, X37).
5. Report the aggregate-gain cost of the restriction and say that only the constraint is verified (X14, X38).
6. Move verification output out of the narrative and settle the notation (X26, X27).

## Risk / unsupported claims

- Unsupported as worded. Within-pool diversity "protects response" (no calculation links diversity to gain; additive condition dropped).
- Contradicted by a later chapter. Decay, early-cycle maximum, justification for ignoring the term and ranking of costs attributed to `@sec-limits` (X43).
- Invalid inference. Exclusion of biases from a passing assertion (X29, AUD-06).
- Not established here. Optimality of the restricted weights; novelty against the literature; appropriateness of the default weights for any real breeding objective.
- Not assessable. Content of Falconer and Mackay, Bulmer, Smith, Hazel, Kempthorne and Meuwissen sources; results of `@sec-cycles`; rendering of HTML or PDF.
- Partial material. The review covers one chapter; the book-level consistency sweep did not run, and the cross-chapter checks above are limited to the passages listed.
