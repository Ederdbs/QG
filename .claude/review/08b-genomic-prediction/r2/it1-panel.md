# 08b-genomic-prediction, round 2, iteration 1: methodology-focus panel (advisory)

Skill: academic-paper-reviewer v1.11.1, mode `methodology-focus` (Journal-Fit Reviewer + Methodology Reviewer, plus the fixed Devil's Advocate seat). Advisory only. quant-advice rules on each ID. The book was not edited.

## Assessment boundary

- This is a BOUNDED review of ONE CHAPTER of a book (`book/08b-genomic-prediction.qmd`, 1287 lines), not a manuscript. There is no abstract, no standalone literature review and no journal target. "Journal fit" is read as fit to the book's job (what a fitted model reaches on the simulated hybrids) and to what earlier chapters establish.
- Earlier chapters were used only as recorded in `.claude/review/THREAD.md` (the 08b entry, lines 785-815, and the grep hits for 08b). They were not re-reviewed.
- Checks that did NOT run, because the installed copy of the skill lacks `shared/` and `scripts/`: `check_phase_conformance.py`, `check_sprint_contract.py`, `check_panel_synthesis.py`, `check_acronyms.py`, `verify_panel_recommendations.py`, `audit_panel_claims.py`, `check_author_letter.py`, the `review-panel-provenance/1.0` build and replay, and the sprint-contract schemas and contracts under `shared/contracts/`. No author letter, acronym attachment or reference-existence check was produced. The two-call blind Phase 1 / Phase 2 split was not enforced, so the seats below are role-separated lenses from one reader, not independent error processes.
- Reference accuracy (Technow 2014, Daetwyler 2008, Habier 2007/2011, Gianola 2009, Xavier 2019) was not checked; that is quant-refcheck's job.
- Numbers quoted below as "recomputed" come from reading `book/data/genomic_prediction_accuracy.csv` and `genomic_prediction_pi_sensitivity.csv` with a short R call. Nothing was re-fitted. Inline numbers from the 40-draw and CV chunks were not recomputed; they come from THREAD.

## Coverage

| Part | Status |
|---|---|
| `08b-genomic-prediction.qmd` 1-1287 | read in full |
| `book/scripts/regenerate.R`, `genpred` block (135-213) | read |
| `book/data/genomic_prediction_accuracy.csv`, `..._pi_sensitivity.csv` | read; paired t and monotonicity recomputed |
| THREAD.md, 08b entry and cross-chapter hits | read |
| `R/` code (`vanraden_G`, `stage1_build`, `simulate_data`) | not read; behaviour taken from the chapter's own asserts |
| `book/_freeze/`, rendered figures, Typst layout | not read (form is quant-editor's) |
| `references.bib` and cited papers | not read |
| `shared/`, `scripts/` of the skill | absent from installed copy; checks did not run |

## Reviewer Configuration Cards (confirmation skipped by the user for this round)

- **Field analysis**: primary discipline quantitative genetics (genomic prediction in a two-pool hybrid factorial); secondary, Monte Carlo experimental design. Paradigm: simulation study with analytical identities and cached sweeps. Target tier: a methods chapter of a teaching/reference book. Maturity: advanced, already through round 1.
- **Journal-Fit Reviewer (card EIC)**: handbook-chapter editor (Theoretical and Applied Genetics / Genetics Selection Evolution profile). Cares whether the chapter's job (supply predicted values and measure what the models reach) is done and whether headline claims are scoped to the design.
- **Reviewer 1, Methodology**: statistical genetics methodologist; focuses on inference from replicated simulations, specification fairness between methods, MCMC practice, identifiability.
- **Reviewer 2, Domain (card only, no seat in methodology-focus)**: hybrid-breeding genomic prediction (Technow/Daetwyler line). Not dispatched; its topics are touched only where they bear on method.
- **Reviewer 3, Perspective (card only, no seat in methodology-focus)**: practitioner/programme-manager view. Not dispatched.
- **Devil's Advocate**: fixed seat; strongest counter-argument below.
- **Stakeholder Coverage**: no card holds this competence. The chapter has no human stakeholders; the relevant "who is left out" is the breeding programme that faces CV0 or has SCA, which the chapter names in its closing callout.

## Strengths worth recording (verified)

- The rank bound (eq-genpred-rank, 08b:269-324) is correct as derived: rank(B) = L-1 for the complete factorial, centring on the hybrids' own frequencies removes the constant vector, giving L-2. It is measured at three values of L and asserted.
- `gblup()` is checked against an independent kernel route (08b:362-373) and against the marker-space ridge (08b:906-918), both asserted at machine precision. These are real oracles, not correlations.
- Several claims are properly hedged (single architecture, post hoc unit choice in the Daetwyler test, registered versus exploratory contrast, Bonferroni family). Recomputed: BayesB minus GBLUP has |t| at most 0.88 in the three null cells and t = 12.86 at oligogenic h2 = 0.5, matching 08b:1050-1054. The pi sweep rises at every step (adjacent paired t from 5.2 to 9.8, unadjusted), matching 08b:1081.

## Findings

Severity scale: Major (changes what a headline claim may say), Moderate (claim needs a qualifier or one extra number), Minor (wording or scope).

### 08b-P1 (Major) The sweep gives GBLUP the true h2 but fixes the Bayesian prior at R2 = 0.5 in every cell, including h2 = 0.2

- Evidence: `regenerate.R:181-182` calls `BayesA(..., R2 = 0.5)` and `BayesB(..., R2 = 0.5, pi = 0.95)` inside `run_once()` for h2 in {0.2, 0.5}; `regenerate.R:183` calls `gblup_hand(y, train, h2)`, which sets lambda = (1-h2)/h2 from the true h2 (`regenerate.R:168`). The chapter itself calls R2 "a statement about heritability made before seeing the data" (08b:709-711).
- Why it matters: at h2 = 0.2 the Bayesian methods carry a prior that expects 2.5 times the true share of explained variance, while GBLUP is told the truth. The comparison at h2 = 0.2 is therefore not like for like. The chapter reads the BayesA deficit at h2 = 0.2 (recomputed paired t -2.05 polygenic, -3.17 oligogenic) as possibly "BayesA loses" (08b:1037-1045) and the sweep as "the sign is the same in both architectures". A mis-set R2 is a simpler explanation, and the chapter never states the asymmetry.
- Request: state in the section (08b:943-960) that R2 was held at 0.5 for both heritabilities while GBLUP received the true h2; either re-run h2 = 0.2 with R2 = 0.2 (or report that this was not done), or confine the h2 = 0.2 statements to "under this mis-specified R2". The note at 08b:1058-1095 on pi should get the same treatment, since pi was also fixed, which the chapter does say.

### 08b-P2 (Major) The paired t and p-values treat 15 overlapping splits of one population as independent replicates

- Evidence: `regenerate.R:190-193` draws each replicate as a new 60/40 split and noise vector of the same 625 hybrids and the same single g per architecture. Training sets overlap by about 60 percent between any two replicates. The chapter reports t = 12.86 and p = 3.8e-9 (08b:1018-1020, and the table at 08b:995-1012) and applies a Bonferroni family on 14 d.f. (08b:1029-1045).
- Why it matters: repeated random subsampling of one dataset gives correlated paired differences, so the s.e. of the mean difference is understated (the Nadeau-Bengio problem). The caption at 08b:963-964 warns that between-architecture variation is excluded, but not this. The qualitative result (BayesB above GBLUP at oligogenic h2 = 0.5) probably survives, since 0.0224 against a split-to-split s.d. of 0.0066 is large, but p of order 1e-9 and the Bonferroni threshold comparisons are not a defensible quantity here. The same pattern hits the pi sweep (8 splits, 08b:1058-1095, adjacent-step t of 5 to 10 is not reported but the text says "rises at each step").
- Request: describe the t statistic as descriptive of splits of this one population (not a test of method superiority), or apply a corrected variance, or drop the p-values and the Bonferroni framing in favour of the mean difference with its split s.e. and the ratio to the split-to-split s.d.

### 08b-P3 (Major) The CV0 inference ("4.2 standard errors from zero") rests on replicates that share one g and overlapping held-out lines

- Evidence: `cv_split()` (08b:497-515) draws 8 of 25 lines per pool in each of 20 replicates, so held-out sets overlap heavily; g is the single draw of `ctx$traits` throughout (08b:492-493). The CV0 candidates are 64 hybrids formed from only 16 distinct lines (8 x 8), so the correlation is driven by at most 16 line values. The text computes the mean divided by an s.e. across replicates (08b:543-548) and concludes the mean "is distinguishable from nothing".
- Why it matters: the s.e. reflects noise draws and line choices within this population, not sampling of lines from a breeding population; and replicates are not independent. "4.2 s.e." is a confidence statement the design cannot support. The more useful, correctly hedged observation (the holdout of a real programme is one draw of about 16 lines, so a single CV0 estimate is not reliable) is already there at 08b:548-550; the 4.2 figure adds an unsupported precision.
- Request: drop the "standard errors from zero" statement for CV0, or state that it is conditional on this population and this g and that the 20 replicates overlap in lines. Keep the range and the share of replicates at or below zero.

### 08b-P4 (Moderate) "No linkage disequilibrium" and the architecture contrast sit on a training design whose information lives in a 48-dimensional line space

- Evidence: the assumptions say "no linkage disequilibrium" (08b:57-60, again 08b:1242-1246), yet the chapter's own bound (08b:297-303) says the whole hybrid marker matrix lies in a space of rank L-2 = 48, so with 2000 independent markers each marker is highly collinear with many others by finite-line sampling alone. Recomputed from the cached sweep: GBLUP accuracy is 0.9299 (oligogenic) against 0.9348 (polygenic) at h2 = 0.5, and 0.7888 against 0.7994 at h2 = 0.2. The architecture barely moves GBLUP.
- Why it matters: with 375 records on 48 identifiable dimensions, accuracy is mostly set by noise and the training design, so GBLUP is close to its ceiling for any architecture and the room for BayesB is small. The chapter's conclusion "the advantage is bounded" (08b:868-873) and "one oligogenic architecture ... does not establish how either method behaves for other architectures" (08b:1054-1056) is honest, but the text offers the 2000-marker causal-set design as the reason, not the rank saturation. Also "no LD" should read "no LD beyond the finite-line sampling collinearity that the rank bound implies" (cf. the 1/(n-1) floor noted in 04c per CLAUDE.md).
- Request: one sentence tying the small architecture effect on GBLUP to the rank bound, and replace "no linkage disequilibrium" by a statement that excludes designed LD but admits sampling collinearity. No new run needed.

### 08b-P5 (Moderate) The BayesC-pi result (the same pi-hat for polygenic and oligogenic) is interpreted without any convergence or prior check

- Evidence: 08b:1124-1134 reports pi-hat equal for both traits "far from either nominal truth" and concludes that "little in the data seems to speak to pi", while saying the chapter "did not decompose the estimate into prior and data". All Gibbs fits use it = 1500, bi = 500, no thinning, no trace or effective-sample-size check (08b:729-731, 792-793, 1111-1119). The chapter itself measures BayesA's variance ratio at the QTL ranging from 1.4 to 31.7 across eight chains (08b:836-842).
- Why it matters: an identical pi-hat on two very different traits is the signature of either a prior-dominated posterior or a chain that has not moved, and the text cannot tell them apart. The substantive claim ("estimating pi is not a substitute for choosing it here") rests on it. More generally, accuracy cells in the cached sweep use a single chain of 1000 retained draws with no stated convergence criterion, against the chapter's own evidence of large chain-to-chain variation in one output.
- Request: state that no convergence diagnostic was run and soften the BayesC-pi conclusion to "this fit did not recover pi", or add one longer chain or trace summary to show whether pi-hat moves. Add one clause in the sweep paragraph naming the chain length and that single-chain accuracy includes MCMC noise.

### 08b-P6 (Moderate) The ridge blend is argued as necessary, but the chapter's own oracles need no blend; its effect on accuracy is never reported

- Evidence: 08b:282-284 and 08b:328-330 say the blend is "not insurance" and "without it `solve()` has nothing to invert". The kernel route (08b:355-373) and the marker-ridge identity (08b:906-918) both use the raw G with no inverse of it. `gblup()` and the sweep's `gblup_hand` (`regenerate.R:164-174`) use G* = 0.95 G + 0.05 I. The blend is varied to w = 0.999 only for the reliability (08b:416-421, 431), never for accuracy.
- Why it matters: the necessity holds for the G-inverse form of the equations, not for prediction, so the sentence overstates. More materially, GBLUP is the baseline against which BayesA/BayesB are contrasted, and the 5 percent identity term changes its predictions. The chapter knows an exact, unblended GBLUP exists (the identity route) but does not report whether it shifts the baseline accuracy.
- Request: restrict the necessity claim to the G^-1 form, and report one number: the accuracy of the unblended kernel GBLUP on the opening split or the 40 draws against the blended one.

### 08b-P7 (Minor) Calibration of the implied accuracy is read more strongly than the s.e. allow

- Evidence: 08b:632-640 concludes that for CV1 and CV0 "the model's own figure is not distinguishable from exact", with gaps -0.021 (s.e. 0.015) and -0.017 (s.e. 0.035) (THREAD figures; table at 08b:524-538). 08b:464-465 states "in the direction measured, the implied accuracy is conservative" after a 40-draw average for the easy scheme only. 08b:644-646 then says the warning "is in the same solve".
- Why it matters: non-rejection at s.e. of 0.015 and 0.035 is low power, not evidence of calibration; the same overlapping-line caveat as 08b-P3 applies. The practical point (reliability tracks the mean collapse) is fine; the claim "exact" is not.
- Request: say "the gap is smaller than its s.e. in CV1 and CV0, so these replicates cannot tell a small bias from none", and keep "conservative" scoped to CV2.

### 08b-P8 (Minor) The Daetwyler "lines unit" agreement mixes units with the heritability of the records

- Evidence: 08b:580-614 uses n = number of training lines and h2 = 0.5, the record-level value. A line appears in many hybrid records, so the relevant heritability for a line unit is that of a line mean, not 0.5. The chapter already says the test is post hoc, three values of k on one population, "consistent, not confirming" (08b:616-623).
- Why it matters: the agreement with the lines formula may be coincidental in a way the hedge does not cover. Low cost: one sentence that the h2 in the formula is the record-level one while the unit is the line, so the match is numerical consistency, not a derivation.

### 08b-P9 (Minor) The error-structure statistic is partly a consequence of BLUP, not an independent finding

- Evidence: 08b:1203-1234 (statistic, 500-permutation null). Prediction error covariance of a mixed model is a function of G (the PEV matrix), so errors of related candidates are correlated by construction.
- Why it matters: the chapter says it is "a reference, not a test" and that the magnitude was not compared with Finding 5's generator (08b:1229-1234), which is the right hedge. Add that the sign is expected from the PEV matrix, so what this section tests is Finding 5's assumption of the sign only. THREAD (`07` Owed) already asks 07 to treat it as "same sign, one simulation".

## Devil's Advocate

Strongest counter-argument (about 200 words): the chapter's central comparative claim is that BayesB beats GBLUP only for an oligogenic trait at h2 = 0.5 and otherwise ties, and that BayesA does not help. Every piece of evidence for that claim comes from one population of 625 hybrids from 50 simulated lines, one draw of the polygenic g, one draw of three QTL effects, one chain per fit, a prior (R2 = 0.5, pi = 0.95) that matches the h2 = 0.5 cell and is wrong in the h2 = 0.2 cell while GBLUP is told the truth, and an inference layer (paired t on overlapping splits) that cannot tell split noise from method difference. In that setting the contrast measures a design property (GBLUP near its ceiling because 375 records cover 48 dimensions) at least as much as a property of the methods. The chapter's declarations are honest, but its tables and p-values still invite the reader to treat 0.0224 and p = 3.8e-9 as method results. The position that survives is the narrower one the chapter ends with: on this population, one sparse trait and the same prior, BayesB did better, and nothing here says how much.

Issue rows (Devil's Advocate): CRITICAL none. MAJOR: 08b-P1, 08b-P2 as above, which the DA corroborates. MINOR: none new. Observation (non-defect): the "who bears the cost" premise (a programme with SCA or real LD) is declared in the closing callout (08b:1236-1279) and is not hidden.

## Panel summary for quant-advice

- Consensus across the two reasoning seats: the chapter's identities and oracles are sound; the weak points are inferential and about fairness of the sweep, not the algebra.
- Disagreement: the Journal-Fit seat would accept P4 and P6-P9 as wording or one-number fixes; the Methodology seat and the DA hold that P1-P3 change what the "Which model wins" section and the CV0 sentence may claim.
- Suggested ruling order: P1 (needs a decision: re-run versus scope), P2, P3, then P5, P6; P4, P7-P9 are wording.
- Nothing in this report asks for an edit to `R/`, to the cached CSVs, or to other chapters. P1 touches `book/scripts/regenerate.R:181-182` only if the author chooses to re-run h2 = 0.2.
