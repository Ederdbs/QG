# 02b-response -- advisory panel, review round 2, iteration 1

Skill: `academic-paper-reviewer` 1.11.1, `methodology-focus` mode (field_analyst, Journal-Fit Reviewer, Methodology Reviewer). Date: 2026-11-26. Branch `review-round2`, working tree. Material: `book/02b-response.qmd` (cited as `02b:line`).

## Assessment boundary

- BOUNDED review of one chapter of a scientific book, not a journal submission. No journal or venue is configured (`criteria_binding_unavailable`). Journal-fit criteria (scope, readership of a venue, length, article type) are not applied as defects. Recommendation words are signals about the chapter, not editorial decisions; this mode has no synthesizer.
- Card confirmation pause skipped: the user answered "Pular em toda a rodada" for review round 2 (relayed by the dispatching session). Coverage and cards are recorded below.
- Checks that did NOT run, because the installed copy lacks `shared/`, `scripts/` and the sprint-contract files: the `reviewer_methodology_focus` sprint contract and its paper-blind Phase 1 / paper-visible Phase 2 calls, `check_sprint_contract.py`, `check_phase_conformance.py`, `check_panel_synthesis.py`, `review_panel_provenance.py`, the acronym, suggested-reference and reviewer-claim checks, and `check_author_letter.py`. Standard (non-contract) report format is used. `NOT_CALIBRATED`.
- Panel provenance: both seats were produced by one model in one context. Role separation only; no independence of errors.
- No external lookup. No cited source was opened; nothing here confirms or refutes what a paper says.
- Under `.claude/review/` only `THREAD.md` was read. Other chapters and `R/` were read only at the places cited. The Typst PDF was not inspected.
- No state-changing git command; the book was not edited; R ran from the scratchpad.

## Phase 0 -- field analysis

| Dimension | Result |
|---|---|
| Title | Response to selection: the other half of the objective (`02b:1`) |
| Primary discipline | Quantitative genetics applied to hybrid breeding |
| Secondary disciplines | Selection-index theory, population genetics, simulation-based statistics |
| Paradigm / method | Theoretical derivation with algebraic identities, plus small simulation experiments |
| Target tier | `criteria_binding_unavailable`; field-general: book chapter, pre-release, second review round |
| Maturity | Revised draft near release: complete structure, executed chunks, assertions |
| Size | 933 source lines; references are in `book/references.bib` (not audited here) |

### Coverage

| Part | Status |
|---|---|
| Body prose, all sections and both callouts | read |
| Tables (8: response-data, breeders, gap, replicated, genic, gca-sca, smith-hazel, restricted) | read as code and recomputed |
| Equations (6) | read; algebra checked |
| Code chunks | read and re-executed |
| Figures / embedded images | none |
| Appendices | none |
| `book/downloads/02b-response.R` | read for chunk code only: every code line of the chapter is present |
| `docs/02b-response.html`, `_freeze` | spot-checked: both freeze hashes equal the md5 of the current source; no unresolved `@tbl-`/`@eq-` string in the HTML |
| Typst PDF | not read |
| Cited primary sources | not read |

### Reviewer Configuration Cards

**Card #1 -- Journal-Fit Reviewer (EIC).** Senior scholar in quantitative genetics with scientific-book editing experience; no journal named. Focus: (1) whether the chapter's summaries of other chapters match them [`02b:25-46`, `02b:893-925`]; (2) whether each section serves the chapter's stated question [`02b:25-46`, `02b:526-638`]; (3) readability of the argument [throughout, `[unverified]`]. Cares about: a reader getting the book's conclusions right. Blind spots: numerical detail.

**Card #2 -- Peer Reviewer 1, Methodology.** Statistical geneticist (selection index theory, simulation design, inference from replicated seeds). Focus: (1) what the breeder's-equation comparison can detect and how its uncertainty is stated [`02b:89-301`]; (2) assumptions of the genic-variance and GCA identities [`02b:303-638`]; (3) the `weights = NULL` and restricted-index arguments against the code [`02b:640-865`]. Cares about: conclusions not exceeding the computations. Blind spots: bibliography.

**Card #3 -- Peer Reviewer 2, Domain** (not dispatched in this mode). Hybrid-maize quantitative geneticist. Focus: combining ability and OCS lineage statements [`02b:526-638`, `02b:743-791`].

**Card #4 -- Peer Reviewer 3, Perspective** (not dispatched in this mode). Applied breeding-programme lead. Focus: economic meaning of the default index [`02b:640-741`]; who gains and who bears cost under it.

### Stakeholder Coverage

Seat: Card #4, focus item 2. Check: which breeding objectives the default index serves and which it does not [`02b:640-652`]. Competence basis: applied programme leadership. This seat is not dispatched in `methodology-focus`, so the check has no dedicated reviewer here; 02b-P5 and 02b-P8 touch it from the methodology side only.

### Strategy

The chapter was rewritten around identities and replication. Check inference sentences and cross-chapter summaries more than arithmetic.

## Reproduction log

All chunks were purled and run against the working-tree `R/` (sourced, not installed); every `stopifnot()` passed. Values obtained: i 1.7742, r 0.7022, sd(gv) 4.7417, predicted 5.908, realised 5.116, i_real 1.7006, mean selected residual -0.546; 30-seed gap 0.0063 (s.e. 0.0161), false alarm 0.0549, delta80 0.0460; variance 22.4837, genic 25.2051; covariance term seeds 1-30 -0.138 (18 negative), seeds 31-230 -0.212 (z -0.65); GD_WS 0.2945, GD_BS 0.0336, GD_T 0.3281; GCA/SCA shares 0.238/0.228/0.535; Smith-Hazel b (0.6172, -0.1406); restricted b (0.6538, -0.6538); moisture gains 0.2195 and 0; Monte Carlo 0.217 and -0.002. They agree with `THREAD.md` and the rendered values spot-checked.

Added by the panel: the response gap on the disjoint seeds 31-230 is 0.0101 (s.e. 0.0067), so the chapter's "no detectable gap" also holds on a block without seed 1. Recompute procedures of the skill (`p_from_test_statistic` etc.): the chapter reports no test statistic with a p value; `2*pt(-2, 29)` = 0.0549 checks.

---

## Journal-Fit Review Report (seat EIC)

**Recommendation signal:** Major Revision (driven by 02b-P1, which is a short fix). **Confidence:** 4. **Calibration:** `NOT_CALIBRATED`.

| Criterion | Judgement | Anchors | Decision bearing? |
|---|---|---|---|
| Statements about other chapters are accurate | DOES_NOT_MEET | `02b:916-921` | yes (P1) |
| Sections serve the stated question | PARTLY_MEETS | `02b:586-638` | no |
| Readable argument and notation | PARTLY_MEETS | `02b:242-269`, `02b:545` | no |

**Summary.** The chapter supplies the objective side the earlier chapters lack: the breeder's equation on this generator, genic variance and its relation to the within-pool part of gene diversity, combining ability, the meaning of the default weights, and the restricted index set beside the diversity budget. It states limits and unread sources unusually openly. Its closing section, however, reports a conclusion of @sec-limits that the current @sec-limits withdraws.

### Strengths

- **S1.** The scope of "response" is defined before the comparison and kept distinct from transmitted response. `text: 02b:117-119 "It is not a test of the response"`
- **S2.** The lineage section refuses to present either precedent as proof of the constraint and lists four concrete differences. `text: 02b:867-868 "Four differences keep the restricted index from being the"`

### Weaknesses

### 02b-P1: The summary of @sec-limits states the opposite of what @sec-limits now says

- **Severity**: Critical
- **Evidence Anchor**: `text: 02b:919-920 "it argues from the decay that constraining allele frequencies and ignoring this term is justified"`
- **Confidence**: 5 -- both texts and the file history read.
- **Problem.** `02b:916-921` says @sec-limits finds the term "decaying with recombination", argues that ignoring it is justified, and ranks its cost below that of changed allele frequencies on condition that decay is fast. `02b:520-522` also says @sec-limits measures "how quickly it decays". The current chapter says: no trend of the relative effect over cycles 1 to 8 (`11c:628`); "Whether the term decays to a negligible equilibrium at longer horizons is not shown either way" (`11c:694-695`); the constraint "manages the second and does not see the first. Whether that is the right choice" needs a common unit that is not computed, and "The ordering of the two bills is therefore not established here" (`11c:836-841`). What survives: the term is negative against the random control, and larger early than late on the index scale (`11c:681-684`; the eight-seed contrast alone does not reach 5 %, `11c:564-567`).
- **Why it matters.** A reader is told the book has justified the main blind spot of its constraint. It has declined to. The withdrawn wording is in the earlier version of 11c (commit `a8d4e65`, "That is the justification for constraining the second and ignoring the first"); 11c was rewritten on 2026-11-15 (`df05493`), after the last commit of 02b (2026-11-08). The "keep true" note for 11c in `THREAD.md` describes the old text.
- **Suggestion.** Rewrite `02b:916-921` and the decay clause of `02b:520-522`: negative term against a random-selection control; larger early on the index scale; no decay detected or excluded on the relative scale; ordering of the two costs and effect on response not established. Update the thread note.

### 02b-P2: Build and verification apparatus occupies the reader's argument

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:246-247 "a false alarm that stops"`
- **Confidence**: 4 -- editorial judgement on exposition.
- **Problem.** Deviation listings and tolerances (`02b:187-189`, `363-366`, `451-456`, `575-581`, `620-624`) and a long account of when the render would halt (`02b:242-269`) interrupt the science. The reader's question in `02b:242-301` is how large a bias the data allow.
- **Why it matters.** The results (what the equation, the proxy and the index do) are hard to find among machine-precision numbers.
- **Suggestion.** Keep one sentence that identities are asserted; move deviations and the render-gate error rates to code comments or the verification appendix.

### 02b-P3: The dominance-only GCA/SCA illustration repeats another chapter's decomposition and supports no claim here

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:637-638 "How each share responds to recurrent selection across"`
- **Confidence**: 4
- **Problem.** `02b:586-638` runs `heterosis_gca_sca()` on a new, single draw of `d` (seed 7), after saying @sec-heterosis owns the decomposition. The shares are of an illustrative heterosis, not of `gv`, depend on the invented distribution of `d`, and nothing downstream in the chapter uses them. This is still the open "Owed -> 02b" item of `THREAD.md` on the second run.
- **Why it matters.** A printed 0.535 SCA share invites being read as a property of hybrids; two draws of `d` in two chapters give two sets of numbers.
- **Suggestion.** Keep the qualitative statement (dominance makes GCA tester-dependent and creates SCA), cite @sec-heterosis-gca-sca, drop the chunk and table.

### 02b-P4: Symbols change meaning within the chapter

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:545 "with $a_i = \sum_k \beta_k u_{ik}/2$ and $b_j = \sum_k \beta_k v_{jk}/2$"`
- **Confidence**: 4
- **Problem.** `a_k` locus effect (`02b:542`), `a_i` line value (`545`), `a`, `a_j` economic weights (`650`); `b` regression slope (`153`), `b_j` line value (`545`), `b` index weights (`658-660`); `R` response (`93`) and restriction matrix (`761`); `e` regression residual (`170`) and phenotypic error (`671`). The notation appendix gap is partly listed as owed to 90; the collisions inside 02b remain.
- **Why it matters.** `a_j = 1/sd` (a trait weight) beside `b_j` (a pool-B line value) invites misreading across two sections that share the index `j`.
- **Suggestion.** Rename the line values (for example `g^A_i`, `g^B_j`) and the slope; one clause for the two `R`.

### Questions for authors

1. Does the book still want to claim anywhere that ignoring the covariance term is justified? If not, 02b:916-921 should say so; if yes, which result supports it?
2. Is the H illustration needed for any later chapter?

---

## Methodology Review Report (Peer Reviewer 1)

**Recommendation signal:** Major Revision (two inference problems; rewriting and no new data). **Confidence:** 4. **Calibration:** `NOT_CALIBRATED`.

| Criterion | Judgement | Anchors | Decision bearing? |
|---|---|---|---|
| Algebraic identities correct and checked | MEETS | `02b:422-424`, `765-767` | no |
| Replication and uncertainty stated correctly | PARTLY_MEETS | `02b:262-290` | yes (P6) |
| Conclusions about the default index follow from the analysis and the code | PARTLY_MEETS | `02b:641-669`, `726-739` | yes (P5) |
| Assumptions declared where used | PARTLY_MEETS | `02b:583-585`, `101-104` | no |
| Reproducibility | MEETS | reproduction log | no |

**Summary.** Every headline number reproduces. The identities (`b S_I = i_real r sigma_A`, the residual form of the gap, the factorial covariance, @eq-response-hybrid-var, Smith-Hazel, `C'b = 0`) are right, and the restricted formula is the constrained maximiser (panel check below, P10). The treatment of the covariance term, with a disjoint seed block and an explicit refusal to call it a Bulmer effect, is good practice. The weak points are inferential: what the default weights mean when predictions differ in accuracy, and what a passed non-significance assertion excludes.

### Strengths

- **S3.** The single-draw covariance term is not over-read: three assumptions fix what it is, and its distribution is measured on a block disjoint from the seed shown. `text: 02b:339-340 "cannot be read as the size or the sign of a"`
- **S4.** A single-draw 13 % gap is replicated before being interpreted, and finite-N intensity is separated from the regression residual. `equation: 02b:164-176, the two identities, asserted in chunk response-identity`
- **S5.** The restricted-index zero is checked by an independent Monte Carlo selection and labelled an expectation. `text: 02b:862 "That is a statement about an **expectation**"`
- **S6.** Seeds, configuration and an oracle (`ref_genic_var()`) make the chapter reproducible. `dataset: 02b:7-10, cfg list; panel re-run of all chunks`

### Weaknesses

### 02b-P5: "One standard deviation of predicted value" makes the economic weights depend on prediction accuracy, and the chapter does not say so

- **Severity**: Major
- **Evidence Anchor**: `text: 02b:651-652 "one standard deviation of predicted value is worth the same in every trait. It is a choice"`
- **Confidence**: 5 -- direct selection-index algebra, checked numerically.
- **Problem.** For BLUP, `Var(ghat_j) = r_j^2 sigma_gj^2` (the property the chapter uses at `02b:662-665`). So `a_j = 1/sd(ghat_j) = 1/(r_j sigma_gj)`: the implied value of a genetic unit of trait j rises as its prediction gets worse, and changes with the training set and candidate set. Standardising BLUPs undoes their shrinkage. The conclusion `b = a` (`02b:665-667`) is true only for a `W` defined after seeing these standard deviations. Example (panel derivation): two independent traits, unit genetic variance, accuracies 0.9 and 0.3, objective "one genetic s.d. counts the same". The optimal index `ghat_1 + ghat_2` gains `0.949 i`; the default gains `0.849 i` (89 %) and moves the poorly predicted trait 2.2 times as far (`0.212 i` against `0.095 i`).
- **Why it matters.** The section exists to say what the default assumes, and `02b:735-739` clears the default of the Smith-Hazel gap. A breeder will read `a_j = 1/sd` as "equal weight in comparable units", which it is only under equal accuracies. Economic weights are normally a property of the objective, not of the predictor.
- **Suggestion.** State the dependence on `r_j`. Give the remedy: because `build_ctx()` standardises each column and then applies `weights` (`R/00_data.R:174-177`), weights `a_j` in trait units are obtained with `weights = a_j * sd(ghat_j)`.

### 02b-P6: The paragraph misstates what the passed assertion and the 30 seeds exclude

- **Severity**: Major
- **Evidence Anchor**: `text: 02b:268-269 "A passing assertion therefore excludes biases of about that size"`
- **Confidence**: 5
- **Problem.** (a) `delta80` is a power: at a true gap of 0.046 the assertion still passes with probability 0.20 (computed with the chapter's `p_accept()`); passing does not "exclude" that size at any stated level. (b) `02b:279-283` then gives a different line, 2 s.e. = 0.032, saying smaller gaps "cannot be excluded" and the result is no gap "above that size". With an observed mean of 0.006, a gap of 0.035 is not excluded either. (c) The quantity that answers the question, the interval mean +/- t(29) s.e. = [-0.027, 0.039], is never given. `02b:284-292` argues that the two numbers answer different questions but still offers neither as the correct bound.
- **Why it matters.** This is the quantification of the chapter's one empirical check, and it teaches a wrong reading of a non-significant result. The qualitative conclusion survives (and holds on seeds 31-230).
- **Suggestion.** Report the 95 % interval and say that gaps outside it are not supported; remove "excludes biases of about that size" and the "above that size" reading; the power calculation can go (see P2). Minor wording in the same paragraph: `02b:264-265` "with probability 0.8 only when" should be "with probability 0.8 when".

### 02b-P7: "Criteria are predictions, not phenotypes" and "every chapter takes that default" are not true of the book

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:643-645 "criteria it weights are not phenotypes but the *predicted* trait values"`
- **Confidence**: 5
- **Problem.** The AlphaSimR route passes `hybrid_pop@pheno` as the traits (`R/13_alphasimr_bridge.R:198`), and `04c:1328-1332` says so: Step 8 runs the default on phenotypes. `04c:1322-1325` also uses raw-unit weights `c(1, 1)` in Step 7, which is not the default. In `simulate_data()` the "predicted GEBVs" are noiseless linear functions of markers (`R/00_data.R:131-137`), with no separate genetic value. `02b:736-737` rests on the first sentence ("whose criteria are predictions").
- **Why it matters.** The acquittal of `weights = NULL` is conditional on an input contract that nothing enforces and one pipeline of the book does not follow.
- **Suggestion.** Say the stage-1 contract expects predictions, does not check it, and that the AlphaSimR bridge passes phenotypes (@sec-alphasimr); restrict "every chapter" to calls of `stage2_select()`.

### 02b-P8: The default also assumes "higher is better" for every trait; the example gives moisture a positive economic weight

- **Severity**: Minor
- **Evidence Anchor**: `absence: 02b:640-741 -- expected a statement that equal weights fix a positive sign for every trait; checked the section, R/00_data.R build_ctx, a grep of R/ and book/ for sign-reversal guidance`
- **Confidence**: 4
- **Problem.** `weights = rep(1, n_traits)` rewards an increase in every column. A lower-is-better trait must be sign-reversed by the user. The two-trait example uses `a = (1, 1)` with traits "yield, moisture" (`02b:689`, `702`), so higher grain moisture is rewarded; the caption calls the numbers invented but does not flag the sign.
- **Why it matters.** This is the most consequential practical assumption of the default, and the example models the mistake.
- **Suggestion.** State the sign assumption; give moisture a negative weight or rename the trait.

### 02b-P9: Agreement with the breeder's equation is expected by construction, which the limits do not say

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:116-118 "whether @eq-response-breeders reproduces the genetic selection differential of truncation selection on this generator"`
- **Confidence**: 4
- **Problem.** `r` and `sigma_A` are computed from the true values of the same candidates, and the index is that value plus independent normal noise (`R/09_reference.R:45-47`). With near-normal `gv`, `E[gv | I]` is close to linear, so the mean residual is near zero in expectation and the comparison can differ only through non-normality and sampling.
- **Why it matters.** "No detectable gap" is not evidence that the equation forecasts response with estimated `r` and `sigma_A`.
- **Suggestion.** One sentence: in-sample parameters, linear regression built into the generator; not a forecast.

### 02b-P10: The restricted-index comparison omits the cost of the restriction and leaves optimality unchecked

- **Severity**: Minor
- **Evidence Anchor**: `table: @tbl-response-restricted (02b:813-819), rows are weights, moisture covariance and moisture gain only`
- **Confidence**: 5
- **Problem.** The table never reports aggregate gain `i a'Gb / sqrt(b'Pb)`, the quantity restricted indices maximise and the natural counterpart of what a diversity budget costs. Panel values: Smith-Hazel 2.050, restricted 1.871 (8.8 % less); yield gain rises from 1.831 to 1.871. Also, `02b:771-772` says the derivation as maximiser is not given and nothing checks it. It is two lines: maximising `b'Ga` at fixed `b'Pb` with `C'b = 0` gives `b` proportional to `P^-1(Ga - C lambda)`, `lambda = (C'P^-1 C)^-1 C'P^-1 Ga`, which is @eq-response-restricted.
- **Why it matters.** A comparison between two constraints without the price of either says little; a formula the book calls its own statement should be shown optimal.
- **Suggestion.** Add the aggregate-gain row and the two-line Lagrangian (or an `optim` check, as `04c` does for Smith-Hazel).

### 02b-P11: The choice of sigma_A holds only because dominance is zero, for the response as the chapter defines it

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:103-104 "so the genotypic value of a hybrid equals its additive value and $\sigma_A$ is"`
- **Confidence**: 4
- **Problem.** The chapter's response is the differential on the selected hybrids themselves (`02b:110-114`), nothing transmitted. With dominance, that object is predicted with the s.d. and accuracy of the hybrid genotypic value, not the additive ones. `02b:528` ("Additive variance is the variance of *breeding values*") opens the combining-ability section and is not connected to this.
- **Why it matters.** The book's hybrids are heterotic; a reader may apply `sigma_A` to hybrid mining with dominance.
- **Suggestion.** One sentence at `02b:101-104`: under dominance the differential among hybrids uses the genotypic s.d.; the additive form applies to transmitted response.

### 02b-P12: The dominance GCA is attributed to @sec-hybrid-programme with a frequency that chapter no longer states

- **Severity**: Minor
- **Evidence Anchor**: `text: 02b:584-585 "average effect evaluated at the **opposite** pool's allele frequencies"`
- **Confidence**: 5
- **Problem.** `00:149-154` evaluates the effect at the **testers'** frequencies, equal to the opposite pool's only when the testers are all of its lines. Open "Owed -> 02b" item in `THREAD.md`. The same section otherwise speaks of tester sets (`02b:543-544`, `564-565`).
- **Why it matters.** The sentence that makes combining ability tester-dependent names the wrong quantity for a partial tester set.
- **Suggestion.** "at the testers' allele frequencies (those of the opposite pool when all its lines are testers)".

### Methodological fallacies consulted

Post-hoc power read as exclusion (P6); circular validation (P9). No multiplicity, selective-reporting or overfitting problem found at this chapter's scope; the render-gate assertion makes publication of the text conditional on non-significance, which the chapter discloses (`02b:242-250`).

### Questions for authors

1. Is the intended objective "equal value per predicted s.d." even when accuracies differ between traits? If so, say why; if not, what should the default be read as?
2. Which exclusion statement do you want for the replicated gap, at what level?
3. Should the restricted comparison show what the restriction costs?

### Minor issues (below finding threshold)

- `02b:878-880`: "the bound holds on the realised set itself" -- the heuristic enforces it by penalty (`R/03_de_select.R:199-214`); say it can be verified on the realised set.
- `02b:719-722`: the BLUP chunk checks an identity of `K = G P^-1`; it verifies the algebra, not BLUP in general.
- Owed item on `02b:540-543` (scale of `+/- a_k`): confirmed true against `00:142-145`; no change needed.

---

## Panel tally (not an editorial decision)

| Id | Severity | Seat | Subject |
|---|---|---|---|
| 02b-P1 | Critical | EIC | @sec-limits conclusion misreported (stale after the 11c rewrite) |
| 02b-P5 | Major | Methodology | default weights depend on prediction accuracy |
| 02b-P6 | Major | Methodology | exclusion/power misstatement on the replicated gap |
| 02b-P2 | Minor | EIC | verification apparatus in the prose |
| 02b-P3 | Minor | EIC | dominance-only illustration without a job |
| 02b-P4 | Minor | EIC | symbol collisions |
| 02b-P7 | Minor | Methodology | criteria-are-predictions / every-chapter-default |
| 02b-P8 | Minor | Methodology | trait sign; moisture weight |
| 02b-P9 | Minor | Methodology | agreement by construction |
| 02b-P10 | Minor | Methodology | restriction cost and optimality |
| 02b-P11 | Minor | Methodology | sigma_A under dominance |
| 02b-P12 | Minor | Methodology | testers' vs opposite pool's frequencies |

Counts: Critical 1, Major 2, Minor 9.
