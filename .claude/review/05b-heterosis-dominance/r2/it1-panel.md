# External advisory panel -- 05b-heterosis-dominance, review round 2, iteration 1

Material: `book/05b-heterosis-dominance.qmd` (branch `review-round2`, md5
`8e1d69797c820cecb813e113438bcfa5`, equal to the hash of the frozen HTML results).
Skill: `academic-paper-reviewer` 1.11.1, mode `methodology-focus` (field analyst,
Journal-Fit Reviewer, methodology reviewer). Review date 2026-11-26.

## Assessment boundary

- This is a bounded review of one chapter of a scientific book, not of a journal
  paper. No venue is configured (`criteria_binding_unavailable`), and no
  journal-fit, novelty-for-a-venue, length or abstract criterion is applied as a
  defect.
- Advisory only. The mode has no editorial synthesizer, so there is no editorial
  decision; each seat gives its own recommendation.
- **Checks that did not run.** The installed copy lacks `shared/`, `scripts/` and
  the sprint-contract files. No sprint contract or paper-blind Phase 1, no phase
  conformance, panel synthesis, panel provenance, acronym, suggested-reference or
  reviewer-claim check ran. Seats ran in the no-contract standard format.
  Calibration status: `NOT_CALIBRATED`.
- **Panel provenance.** Field analyst and both seats were produced inline, in one
  context, by one model. They are role-separated only, not independent; the second
  seat saw the first. No external lookup was made.
- **Record of earlier chapters.** `.claude/review/THREAD.md` only; no other file
  under `.claude/review/` was read.
- Not assessed: literature coverage and what cited sources say, cross-chapter
  targets (`@sec-era-*`, `@sec-stages`, `@sec-mating-*`, `@sec-response-genic`),
  PDF/HTML layout, the test suite (read, not run).

## Coverage

| Part | Status |
|------|--------|
| Body, `05b:1-2193` (all sections, chunk code, prose) | read |
| Tables `tbl-het-*` (rendered values in `book/_freeze/05b-heterosis-dominance/execute-results/html.json`) | read |
| Figures `fig-heterosis-sweep`, `-alignment`, `-relocation` (frozen HTML PNGs) | read |
| Dependencies `R/13_dominance.R`, the two `ref_*` oracles, `simulate_lines()`, `pool_complementarity()`, `s1_monitor()`, `tests/testthat/test-dominance.R`, `setup.R`, `book/_common.R` | read |
| Embedded images | none |
| Appendices | none |
| `references.bib` and cited sources | not read (outside the supplied material) |

## Field analysis

| Dimension | Result |
|---|---|
| Primary discipline | Quantitative genetics of hybrid plant breeding |
| Secondary | Population genetics (subdivided populations); experimental design (factorials); statistical computing |
| Paradigm | Theoretical derivation with simulation illustration |
| Methodology type | Closed-form algebra, Monte Carlo, applied protocol |
| Target tier | `criteria_binding_unavailable`; field-general: advanced textbook chapter |
| Maturity | Revised draft (second review round; frozen render current) |

## Reviewer Configuration Cards

Card confirmation skipped: the dispatching session reports that the user, in their
own turn, chose to skip it for the whole of review round 2.

- **#1 Journal-Fit Reviewer (EIC).** Editor of quantitative-genetics teaching
  material, no venue. Check whether the claims announced at the opening are the
  ones delivered at the end [05b:26-71, 05b:2087-2186]; whether the protocol
  delivers what its title says [05b:1447-1469].
- **#2 Methodology.** Quantitative geneticist specialised in simulation design and
  variance-component estimation. Check replication behind simulation claims
  [05b:602-765, 05b:1187-1375]; attribution of effects to mechanisms
  [05b:793-909]; the checks and thresholds of the protocol [05b:1447-2085].
- **#3 Domain** (not dispatched in this mode). Heterosis and combining-ability
  theory; check attributions [05b:115-178, 05b:942-983, 05b:1361-1405].
- **#4 Perspective** (not dispatched in this mode). Breeding-programme operations;
  check who can run the protocol with ordinary trial data and who bears the cost
  of a wrong pool decision [05b:1447-1469, 05b:2065-2085].

## Stakeholder Coverage

Seat: Card #4, its only focus item. Check: who is assumed able to run the protocol
and who bears the cost of acting on it [05b:1447-2085]. Competence basis:
programme operations. The seat is not dispatched in `methodology-focus`; only the
data-requirement part is touched, in 05b-P15.

---

## Methodology Review Report (Peer Reviewer 1)

**Recommendation:** Major Revision (seat signal only). **Confidence:** 4.
**Calibration:** `NOT_CALIBRATED`.

### Criterion-bound judgements

| Criterion | Judgement | Findings | Decision bearing |
|---|---|---|---|
| Algebra and identities | MEETS | S1 | no |
| Effects attributed to the stated mechanism | PARTLY_MEETS | P1, P10 | yes (P1) |
| Replication and uncertainty | PARTLY_MEETS | P5, P6, P9 | no |
| Protocol checks and thresholds correct and executable | PARTLY_MEETS | P2, P3, P4, P11-P14 | yes (P2, P3) |
| Reproducibility | MEETS | S3 | no |

### Summary

The derivations hold where I re-derived them by hand (`@eq-het-split`,
`@eq-het-bn-halves`, the sample-frequency offset, `@eq-het-expansion`,
`@eq-het-gca-peak` and its weighted mean, the `F_eff` correction). Assertions and
oracles back the identities. The weaknesses sit in inference from the numbers: the
headline alignment factor of 1.55 is mostly a shared-term effect, yet Step 8
assigns it to `cov(d, y^2)`; Step 8 answers a question about change with a
statistic of state; the real-data recipe of Step 7 fails its own check. Several
protocol statements generalise from one draw and do not hold in a wider one. The
neutral-divergence results survived a 200-seed replication.

Reviewer computations below use the installed `hybdiv` (functions identical to
`R/`), the chapter's teaching scale, and scripts `chk1.R`-`chk5.R` in the session
scratchpad `ch05b/`. They are the reviewer's numbers, not the chapter's.

### Strengths

- **S1. Identities are asserted, with literal oracles.**
  Anchor: `text: 05b:216 "stopifnot(oracle_gap < 1e-9)"`
- **S2. The shared-weight stratification is a real control** that separates the two
  channels exactly. Anchor: `table: tbl-het-alignment-stratified (05b:879-897)`
- **S3. Reproducibility.** `book/downloads/05b-heterosis-dominance.R` ran end to
  end in an empty directory (exit 0); its code equals the chapter's except
  `source("_common.R")`; Step 7 output matches the freeze; seeds are set per
  replicate. Anchor: `text: 05b:1973 "# seeded per replicate"`
- **S4. Step 7 replaces a tolerance by a replicated comparison and states its
  limits.** Anchor: `text: 05b:2054-2055 "Each is a" / "candidate explanation, not a result."`

### Weaknesses

#### 05b-P1: The 1.55 "alignment" factor is mostly not the divergence channel
**Problem.** From `@tbl-het-alignment`, aligned minus anti-aligned total is 154.6;
the shared term supplies 99.6 (64 %), the divergence term 55.0 (36 %). The
chapter's own control, shared term fixed, gives a total ratio of 380.4/337.2 =
1.13. Because the two placements are rank-extreme, 55.0 is the largest spread that
`sum d y^2 / 2`, the quantity `cov(d, y^2)` controls through `@eq-het-alignment`,
can take for these pools and this multiset (about 15 % of the independent total).
The text says only that "part" arrives through the shared half, and Step 8 then
cites 1.55 as the evidence for `cov(d, y^2)`.
**Anchor:** `text: 05b:2069-2070 "the quantity that can is" / "$\mathrm{cov}(d, y^2)$ (@sec-heterosis-alignment: a factor of"`; also 05b:875-877, 05b:906-909.
**Why it matters.** It overstates, by a large factor, what the statistic the
chapter tells the reader to watch can explain; this is the headline of "What
actually buys heterosis".
**Suggestion.** Print the split of the 154.6 next to the 1.55; quote the 1.13 (and
the divergence ratio) wherever the claim is about `cov(d, y^2)`, including Step 8;
say that the rest is `d` falling on loci of high `2 pbar qbar`.
**Severity:** Major. **Confidence:** 5 -- arithmetic on the chapter's own tables.

#### 05b-P2: Step 8 answers a question about change with a statistic of state
**Problem.** The question is whether the pools should be pushed further apart. The
change in `E[H]` for frequency changes `Da, Db` is
`sum d [Da (1 - 2 pB) + Db (1 - 2 pA) - 2 Da Db]`: it depends on `d` at the loci
that would move. The current `cov(d, y^2)` does not determine it, and it describes
only the divergence term, while the total also moves through the shared term
(P1). The chapter itself calls the future behaviour of alignment an inference
(05b:2174-2182).
**Anchor:** `text: 05b:2067-2068 "question: should the pools be" / "pushed further apart? The chapter's answer is that $F_{ST}$ cannot inform it"`; Check at 05b:2077-2078.
**Why it matters.** "Check the sign and magnitude" of the covariance can recommend
divergence that lowers expected hybrid value.
**Suggestion.** Restate Step 8 as a diagnosis of the present pool pair, or give the
directional quantity above (it follows from `@eq-het-expected`) for a proposed
frequency change; delete "can inform" unless that is done.
**Severity:** Major. **Confidence:** 4 -- one-line algebra from `@eq-het-expected`.

#### 05b-P3: The real-data recipe of Step 7 is wrong as written
**Problem.** (a) R's `lm(H ~ factor(a) + factor(b))` returns treatment contrasts
against the first level, not mean-zero effects. On the chapter's own `H`, the A
effects so taken have mean -4.49 and differ from `gca_A` by 4.49; only after
centring do they agree (4e-13). The step's own warning sign would then fire on
every correct fit. (b) On phenotypes the additive-fit residual is SCA plus error
(plus any interaction with environment). With two plots per cross and an error
variance set equal to the SCA variance, the residual variance of that model was
131.7 against 70.3. The formula has no `a:b` term and no error term, although
Step 6 asks for replication to test SCA.
**Anchor:** `text: 05b:1897-1898 "take the row and column effects as $g^A$ and" / "$g^B$ and the residual as $s_{ij}$."`; 05b:1905.
**Why it matters.** A reader following it on a trial gets non-centred GCA and an
inflated SCA variance, and the tester ratio of Step 6 inherits both.
**Suggestion.** Use `contr.sum` or centre; fit cross means or add the interaction
with replication; state that unreplicated residuals confound SCA and error, and
point to the mixed-model treatment of `@sec-mating-estimation`.
**Severity:** Major. **Confidence:** 5 -- run on the chapter's data.

#### 05b-P4: The Step 4 threshold generalises from the most extreme selection
**Problem.** "Expect tens of per cent" on the divergence term for any selected
subset rests on one 60-hybrid index truncation (-35.9 %). Over 500 random
60-hybrid selections (seeds 1-500) the same error had median -6.2 % (95 % range
-9.4 to -3.2); `sel_greedy(ctx, 60)` gave -7.1 %; truncation of 30, 60 and 120
gave -48.5, -35.9 and -21.6 %. The statement that a usage-capped plan "sits between
the two rows" (05b:1703-1704) is not computed anywhere in the chapter.
**Anchor:** `text: 05b:1719 "unweighted pool frequencies against a selected subset, expect tens of per cent on"`
**Why it matters.** A protocol threshold should not be wrong for ordinary plans.
**Suggestion.** Say the size depends on how unbalanced usage is, give a random set
beside the truncation set, and drop or compute the `max_use` sentence.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P5: Step 6 claims exactness that enumeration refutes
**Problem.** The tester sets form a finite population (25, 300, 2300, 53130 for
k = 1, 2, 3, 5), so the mean correlation is exactly computable. Exact mean minus
`@eq-het-rho-k`: -0.0023, +0.0019, +0.0029, +0.0029. The formula is therefore not
exact at k = 1; the 4000 random draws could not resolve it. "Standard errors of
the mean" here measure only Monte Carlo error and grow with the number of draws,
for the residuals and for "above 0.85" (05b:1879-1882; at k = 5, 57 % of all sets
exceed 0.85). The Jensen candidate (05b:1850-1853) predicts a positive residual,
which k = 1 does not have.
**Anchor:** `text: 05b:1843 "closed form is therefore exact at $k = 1$ within the noise of this scan and"`
**Why it matters.** A false statement, supported by an uncertainty measure that
does not apply; the practical adequacy of the formula survives.
**Suggestion.** Enumerate for small k (cheaper than 4000 draws at k = 1, 2, 3),
report exact differences, drop `resid_se` and the s.e. wording.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P6: Step 1 compares with the wrong dispersion
**Problem.** The agreement of the simulated gain with `sum d y^2` is explained by
the parent draw, then measured against the gamete-draw s.d. (1.71). Over 1000
intra-pool parent draws (seeds 10001-11000 and 20001-21000) the expected gain
given the parents had mean 66.1, s.d. 8.85, 95 % range 52.4 to 85.7; only 17 % fell
within 1.71 of 65.89. Seeds 101/102 (67.5) are a close draw, and the factor 5.3
carries that unreported variation.
**Anchor:** `text: 05b:1557-1558 "which is why the agreement reported above is to within" / "one standard deviation of the gamete draw and not exact."`; also 05b:1544-1547.
**Why it matters.** The sampling of parents does not bound the discrepancy by the
gamete s.d.; the stated reason does not support the stated agreement.
**Suggestion.** Replicate over parent draws and report that s.d., or remove the
"within one standard deviation" check.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P7: The size of the non-inbred error is stated too generally
**Problem.** "A multiple of the true gain, not a few per cent" comes from parents
at full random-mating heterozygosity at one divergence. Expected over gametes, the
same construction gives 19.0, 11.2, 5.26, 2.95 and 2.09 at `fst` 0.02, 0.05, 0.15,
0.30, 0.45. Scaling the parental dominance of `@tbl-het-falconer-ch14` to a
residual heterozygosity of 1/2, 1/8 and 1/32 of random mating gives 1.69, 1.11 and
1.03. Step 1 says the factor shrinks toward 1 near fixation; the premise does not,
and neither states the dependence on divergence.
**Anchor:** `text: 05b:89 "if the formulae below are applied anyway: a multiple of the true gain, not a few"`; 05b:1559-1562.
**Suggestion.** Tie the sentence to the heterozygosity and divergence simulated.
**Severity:** Minor. **Confidence:** 4.

#### 05b-P8: The alignment factor is an extreme envelope set by the assumed spread of `d`
**Problem.** Sorted placements give the largest and smallest totals over all
assignments of that multiset (rearrangement inequality); the chapter calls them
scenarios and does not say they are bounds. The factor is stable to seeds (1.53 to
1.57 over 200 gamma(2, 4) draws; 1.47 to 1.64 over 100 pool-and-`d` draws) but is
fixed by the assumed coefficient of variation: at mean 0.5 and gamma shapes 0.2,
0.5, 1, 2, 5, 20 the median factor (50 draws, chapter pool pair) is 2.63, 2.12,
1.79, 1.55, 1.33, 1.16.
**Anchor:** `text: 05b:867-868 "never enters it. Expected heterosis ranges over a factor of"`
**Why it matters.** "In this generating model" (05b:868-869) does not tell the
reader that the number is a maximum or which assumption sets it.
**Suggestion.** Call it the extreme range and show one line of shape sensitivity.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P9: The two headline sweeps are single draws although replication is cheap
**Problem.** The chapter replicates 20, 1000 and 4000 times elsewhere but leaves
both neutral sweeps at one draw and says no replicate exists. Over pool seeds
1-200 (same `d`): mean total 0.3647 to 0.3654 at every grid point; divergence gain
over shared loss from 0.02 to 0.45, 95 % 0.89 to 1.15; GCA variance change median
+35 % (95 % 24 to 47; chapter 30); SCA fall 69 % (64 to 72); recovery 32 % (24 to
40; chapter 28); total variance decline 28 % (25 to 32); SCA share 0.59-0.64 falls
to 0.24-0.30; grid maximum of GCA at 0.20 / 0.30 / 0.45 in 7 / 115 / 78 draws.
The conclusions hold. Separately, each row redraws pool frequencies and line
genotypes, so "nothing else" varies is not accurate and conflicts with 05b:752-757.
**Anchor:** `text: 05b:662 "of each other, with no replicate to say how far apart two draws can be. The total"`; 05b:614-615, 05b:1346-1353.
**Suggestion.** Plot means with 95 % bands; the paragraphs of caveats then shrink.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P10: The additive-model explanation is asserted, not tested
**Problem.** No model is fitted and no accuracy computed in this chapter, yet a
better additive fit is asserted and given a main cause. The computed object is the
SCA share of heterosis variance only, without the parental additive part.
**Anchor:** `text: 05b:1384-1385 "An additive model looks better against diverged pools mainly because there is" / "less left for it to miss."`
**Suggestion.** Phrase it as an expectation from the shares, or fit the two-way
additive model along the sweep and report it.
**Severity:** Minor. **Confidence:** 4.

#### 05b-P11: Steps 3 and 8 rely on an estimate of `d` that the protocol never obtains
**Problem.** Choice 1 names no estimator, check or uncertainty, and Step 8 reads
the sign of `cov(d, y^2)` from it. In hybrids of inbred parents
`sum a (u + v - 1) + sum d (u + v - 2uv)` equals a linear part in `a + d` plus
`-2 sum d uv`: from hybrid data alone `d` is identified through the cross product,
the SCA channel that this chapter shows shrinking with divergence; penalised
marker estimates would be shrunk before the covariance is taken.
**Anchor:** `text: 05b:1598 "**Estimated $d_k$** from a dominance model fitted on hybrid data."`
**Suggestion.** State the data (parental per-se records included), the identifying
condition, and that the covariance needs an uncertainty; or mark Step 8 as
simulation-only.
**Severity:** Minor. **Confidence:** 3 -- identification argument, not simulated.

#### 05b-P12: Step 1 gives two incompatible pass criteria
**Problem.** The warning allows heterozygosity up to the marker error rate; the
threshold requires a dominance value of zero to machine precision. Real inbred
lines with any miscall or residual heterozygosity pass one and fail the other.
**Anchor:** `text: 05b:1571 "**Threshold.** `heterosis_value()` on the parent set must return zero to machine"`; 05b:1568-1569.
**Suggestion.** One criterion for real data; machine precision for simulation.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P13: `frac_opposite_fixed` is interpreted without its cut-off
**Problem.** The 0.9 frequency threshold (default of `pool_complementarity()`) is
nowhere stated in the chapter, although the conclusion turns on it. "Exactly zero
up to 0.10" (asserted at 05b:650 for seed 5) held in 88.5 % of 200 pool seeds.
**Anchor:** `text: 05b:935-936 "It counts *near-fixed* opposite loci, and the divergence lives at" / "intermediate frequency differences, which the threshold discards."`
**Suggestion.** State `thr = 0.9`; report the zero as typical, not as a property.
**Severity:** Minor. **Confidence:** 5.

#### 05b-P14: The recommended `F_ST` band has no bounds and no way to set them
**Problem.** Step 5's threshold is a band, on a statistic other than the one the
step logs; neither limits nor a procedure follow. Step 8 states that no threshold
for its covariance exists, but says nothing that fixes the band.
**Anchor:** `text: 05b:1746 "**Threshold.** A *band* on $F_{ST}$, not a maximum."`
**Suggestion.** Say that the band is a programme choice not derived here, or give
the rule.
**Severity:** Minor. **Confidence:** 5.

### Detailed comments

- Inbreeding-depression check (05b:455-466): adequate; with 8 runs `z` is a t
  statistic on 7 df, which does not change the reading.
- Step 7 spread: the inference is conditional on one pool pair, as stated. The
  caption's "about 5e-55" is hand-typed (05b:1969); it matches
  `pf(1.654^2, 999, 999, lower.tail = FALSE)` = 4.8e-55.
- Fallacy scan: generalisation from one realisation (P4, P6); attribution across
  channels (P1). No multiple-testing or leakage issue found.

### Questions for authors

1. Is Step 8 meant to diagnose a pool pair or to recommend a change in divergence?
2. Is Step 7's real-data route meant for unreplicated cross means only?

---

## Journal-Fit Review Report (book-chapter reading)

**Recommendation:** Minor Revision (seat signal only). **Confidence:** 4.
**Calibration:** `NOT_CALIBRATED`.

| Criterion | Judgement | Anchor | Decision bearing |
|---|---|---|---|
| Opening question answered at the end | MEETS | 05b:43-60, 05b:2087-2186 | no |
| Premises and scope declared before use | MEETS | 05b:73-113 | no |
| Protocol delivers what it announces | PARTLY_MEETS | P15 | no |

**Summary.** The chapter states what earlier chapters handed to it, declares three
restrictive premises first, separates identity from expectation, and keeps the
objective apart from the diversity constraint. Its derivation half is coherent. The
applied half is less secure than the derivation half: it is demonstrated only
where its hard cases cannot occur. Technical defects are left to the methodology
report.

### Strengths

- **E-S1.** Notation collision with the earlier cross-mean model is declared and
  resolved. Anchor: `text: 05b:981 "book writes **GCA for heterosis** for the term of this section"`
- **E-S2.** The boundary with the optimisation is explicit.
  Anchor: `text: 05b:2090 "## The diversity constraint stays additive"`

### Weaknesses

#### 05b-P15: A "real programme" protocol shown only on idealised data
**Problem.** All eight steps run on noise-free, fully inbred 0/1 simulations with a
complete factorial and known `d`. Two checks are declared vacuous there
(05b:494-496, 05b:1491-1493). No worked case has residual heterozygosity, plot
error, missing crosses or estimated `d`, the situations the "warning sign" lines
address (see P3, P11, P12).
**Anchor:** `text: 05b:1449 "Eight steps, in the order they have to be executed on a maize-type programme's"`
**Why it matters.** A reader cannot tell which instructions have been exercised.
**Suggestion.** Say at the head of the section which steps are demonstrated and
which are prescriptions not exercised here.
**Severity:** Minor. **Confidence:** 4.

---

## Count

| Severity | Number | Ids |
|---|---|---|
| Critical | 0 | -- |
| Major | 3 | 05b-P1, P2, P3 |
| Minor | 12 | 05b-P4 to P15 |

No instruction aimed at the reviewers was found in the material.
