# Advisory panel, chapter 03 -- round 2, iteration 1

Material: `book/03-simulating-crosses.qmd` ("Simulating lines, pools and crosses"), branch `review-round2`.
Skill: `academic-paper-reviewer` v1.11.1, mode `methodology-focus` (field analyst, Journal-Fit seat, Methodology seat).
Advisory only. The manuscript was not edited. `NOT_CALIBRATED`.

## Assessment boundary

- This is a BOUNDED review of one chapter of a scientific book, not a journal submission. Journal fit, venue criteria, length limits, novelty for a journal and submission readiness are not applied as defects. `criteria_binding_unavailable`; no venue-alignment claim.
- Card confirmation pause skipped on the user's instruction for round 2 ("Pular em toda a rodada").
- Checks that did NOT run, because the installed copy lacks `shared/`, `scripts/` and the sprint-contract files: the two-call paper-blind / paper-visible sprint contract, `check_sprint_contract.py`, `check_phase_conformance.py`, `check_panel_synthesis.py`, panel-provenance build and replay, arithmetic-receipt gate, reviewer claim check, suggested-reference check, acronym check, author-letter check.
- Provenance: one model instance played all three roles in one context, in sequence. Role separation only, no independence of errors, and the second seat saw the first.
- No external lookup. Neither cited source was read.
- Arithmetic recompute (`p_from_test_statistic`, `grim`, `grimmer`, `n_from_df`): the chapter reports no statistic any of these covers.
- No text in the material is aimed at the panel.
- Earlier-chapter record: `.claude/review/THREAD.md` only; no other review file was read.

Verification performed (scratch directory, not `book/`): the chapter's code was purled and run with the installed `hybdiv` 0.1.0 under R 4.6.2 (the 11 package objects compared were identical to the working-tree `R/`); the numbers inspected matched the THREAD record; `book/downloads/03-simulating-crosses.R` ran to exit 0 in an empty directory; the freeze hash equals the md5 of the `.qmd`; the candidate-pool PNG in `docs/` is byte-identical to the freeze copy.

## Phase 0 -- Field analysis

| Dimension | Result |
|---|---|
| Primary discipline | Quantitative and population genetics for hybrid breeding |
| Secondary disciplines | Statistical simulation, research software |
| Research paradigm | Theoretical / computational |
| Methodology type | Stochastic simulation with in-chunk identity checks |
| Target tier | `criteria_binding_unavailable`; a book chapter in revision |
| Maturity | Revised draft (earlier review rounds recorded in THREAD) |
| Size | about 6100 words including code; 2 cited sources |

### Coverage

| Part | Status |
|---|---|
| Body sections (03:1-736, source including hidden chunks) | read |
| Equation `eq-balding-nichols` | read |
| 13 labelled tables (`tbl-stage1-contract` to `tbl-gd-baseline`) | read as source; values checked by re-running where a concern or THREAD cites them |
| `fig-divergence-het`, `fig-candidate-pool` (HTML freeze PNG) | read |
| Typst SVG figures, rendered HTML and PDF layout | not read (outside a methodology-focus pass; a render check is needed for layout) |
| Embedded images | none |
| Appendices | none |
| `@balding1995`, `@vanraden2008` | not read (not supplied; supply copies to check attribution) |

### Reviewer Configuration Cards

**Card #1 -- Journal-Fit Reviewer (EIC).** Identity: book editor with experience in quantitative-genetics textbooks. Focus: (1) the chapter's job and hand-offs [03:19-52]; (2) consistency of its claims with neighbouring chapters [03:141-176, 03:376-384]; (3) readability and structure [03:19-47, 03:178-198]. Cares about: whether a reader can build and swap the stage-1 objects. Blind spot: numerical detail.

**Card #2 -- Methodology.** Identity: stochastic-simulation methodologist for plant breeding. Focus: (1) generator and expectations [03:76-107, 03:345-367]; (2) uncertainty statements and figures [03:200-283, 03:309-337, 03:684-729]; (3) the real-data seam and reproducibility [03:577-669, 03:735-736]. Cares about: whether each sentence is supported by what the code computes. Blind spot: breeding-programme realism.

**Card #3 -- Domain** (not dispatched in this mode). Population geneticist. Focus: Balding-Nichols specification and divergence measures [03:76-107]; attribution to sources, to check [03:78-85] `[unverified]`.

**Card #4 -- Cross-disciplinary** (not dispatched in this mode). Research-software engineer working with breeding data teams. Focus: (1) whom the real-data contract assumes as user and who bears the cost of an input error [03:43-46, 03:608-627].

### Stakeholder Coverage

Seat: Card #4, focus item 1.
Check: whom the real-data contract assumes and who bears the cost of an input error [03:608-627].
Competence basis: research software used by breeding data teams. Card #4 is not dispatched in `methodology-focus`, so this check was not run as such; 03-P2 and 03-P3 touch it from the methodology side.

---

## Methodology Review Report (Peer Reviewer 1)

**Overall recommendation:** Major Revision (advisory; both Major items are small edits and the core of the chapter survives). **Confidence:** 5. **Calibration:** `NOT_CALIBRATED`.

### Criterion-bound judgements

| Criterion | Judgement | Anchors | Rationale | Limit | Decision bearing |
|---|---|---|---|---|---|
| Generator specification and expectations | MEETS | 03:87-107, 03:345-367 | Moments, expectation 0.365, finite-pool offset and 0.0666 / 0.0694 re-derived or re-run | sources unread | no |
| Claims supported by outputs | PARTLY_MEETS | 03-P1, 03-P4, 03-P5, 03-P8 | one figure element absent; some reference quantities mismatched | -- | yes (P1) |
| Real-data seam | PARTLY_MEETS | 03-P2, 03-P3 | input requirements incomplete | `R/` reviewed only along this path | yes |
| Reproducibility | MEETS | see verification above | seeded, runs from the download script | no fresh render | no |

### Summary

The generator is specified clearly, its assumptions are declared, the identities are asserted with an explicit tolerance, and the heterosis claim is kept narrow. Numbers reproduce. Two defects need fixing: the line that carries the message of the candidate-set figure is not drawn, and the real-data entry point does not state (or enforce) what the line ids must be, so a natural input gives wrong line-usage metrics without an error. The remaining items are precision of wording and of reference quantities.

### Strengths

1. **Declared assumptions separated from identities that do not need them.** `text: 03:144-151 "The exact algebraic identities it checks do not need them all"`
2. **Replicates qualify the single-draw grid** instead of reading flatness from six points. `text: 03:323-324 "the figure by itself cannot separate a flat line from a small trend"`
3. **Ambiguous coding demonstrated with an asserted counter-example.** `text: 03:640-641 "two hybrids at three markers, coded 0/1/2, with no dosage-2 call"`
4. **The known-effects callout claims maximality only**, not a ceiling for heuristic results. `text: 03:474 "A feasible selection is not a bound"`

### Weaknesses

**03-P1. The whole-set reference line of `fig-candidate-pool` is outside the axis and is not drawn.**
- **Severity:** Major | **Confidence:** 5 (reproduced and seen)
- **Evidence Anchor:** `figure: fig-candidate-pool, right panel (HTML freeze PNG, identical in docs/): no dark vertical line`
- `hist()` at 03:693-694 sets the x range from the random subsets only: `usr` = 0.32334 to 0.32766, largest subset 0.32749. `abline(v = ...)` at 03:695 draws at 0.32809, so it is clipped. The caption (03:680), the alt text (03:681) and the body (03:708-709, "The dark vertical line is the gene diversity of the *whole* candidate set.") describe a line the reader cannot see. The numbers in `tbl-gd-baseline` are unaffected.
- **Fix:** `hist(gd_random, breaks = 30, xlim = range(gd_random, gd_whole), ...)`; re-render both formats and look at the figure.

**03-P2. The line-id requirement of the real-data contract is not stated at the entry point, and violating it can be silent.**
- **Severity:** Major | **Confidence:** 5 (reproduced)
- **Evidence Anchor:** `text: 03:614 "ped    = pedigree,         # data.frame with columns a, b"`
- The convention (rows of `fL`, one numbering across both pools) appears only in captions about simulated data (03:406, 03:604). `stage1_build()` applies `as.integer()` to `a` and `b` (`R/10_stage1.R:74-75`); stage 2 takes `n_lines = max(a, b)` (`R/11_stage2.R:29`) and tabulates both pools into that length (`R/01_metrics.R:107-108`). Results on the chapter's own hybrids, 60-hybrid subset 1:60:
  - character ids ("A1"): every parent becomes `NA`, only coercion warnings;
  - factor ids: "L1" (pool A) and "L26" (pool B) are both coded 1; `ne_parents` 9.60 becomes 7.83, no warning or error;
  - pool-B lines numbered 1..25: `n_lines` 25 instead of 50, `ne_parents` 9.60 becomes 7.74; with `fL`, `theta_pools()` stops with "non-conformable arguments".
- This weakens 03:43-46 (the seam is "the only place that has to change").
- **Fix:** state next to the call that `a` and `b` are integer row indices of `fL`, no id shared between pools, and that without that numbering line-level metrics are wrong; add a `stopifnot()` to the snippet. A check inside `stage1_build()` is a code change for the code owner.

**03-P3. Missing marker calls are not addressed for real data.**
- **Severity:** Minor | **Confidence:** 5 (reproduced)
- **Evidence Anchor:** `text: 03:137-138 "With real data those must be imputed or dropped before this point"`
- "Those" are residual heterozygotes. The only mention of `NA` is that coding detection ignores it (03:622-623), which reads as tolerance. One `NA` in `X` makes 1249 of 390625 cells of `f` `NA`, and `stage2_select()` then stops with "missing value where TRUE/FALSE needed". The package documentation says `NA` propagates into `f` (`R/10_stage1.R:38-39`); the chapter does not. Also, `X` is range-checked only, so values other than 0/0.5/1 are accepted, against `tbl-stage1-contract`.
- **Fix:** one sentence: impute or filter missing calls before `stage1_build()`; say whether fractional (imputed) values are allowed.

**03-P4. The dashed line and error bars of `fig-divergence-het` do not describe the scatter of the plotted points.**
- **Severity:** Minor | **Confidence:** 5 (reproduced)
- **Evidence Anchor:** `text: 03:245 "the bar is the scatter of a single draw"`
- The six filled points share seed 1, hence one ancestral vector p*. The dashed line (0.3650) and the s.d. (0.0033, 0.0059) are unconditional, with p* redrawn per seed. Given the seed-1 p*, the expectation is exactly mean 2p*(1 - p*) = 0.3616, and the s.d. over 2000 redraws of pools and lines (my seed 7) is 0.0015, 0.0030 and 0.0051 at F_BN = 0.02, 0.15, 0.40. At the low end most of the plotted bar is variation of p*, which the six points do not have. Flatness still holds (the conditional expectation is free of F_BN too). The same applies to 03:320-322 ("about 0.006").
- **Fix:** add the conditional expectation as the reference for the points, or say that line and bars include a fresh p* per draw while the points share one.

**03-P5. The two "trade ratios" are one quantity reported twice.**
- **Severity:** Minor | **Confidence:** 5 (algebra)
- **Evidence Anchor:** `text: 03:359-360 "The factor $(1 - 1/n)$ cancels in the ratios 1 and 2."`
- Since GD_WS = GD_T - GD_BS exactly, with q1 = gain of GD_BS / loss of GD_T and q2 = loss of GD_WS / gain of GD_BS, q2 = 1 + 1/q1 (here 1 + 1/1.0387 = 1.9627). Presented against two expectations (03:330-337, nearly equal s.d.), they read as two confirmations.
- **Fix:** state the identity and say there is one test, or report one ratio.

**03-P6. The F_ST statement invites a comparison with the chapter's own table that fails without the finite-pool term.**
- **Severity:** Minor | **Confidence:** 4
- **Evidence Anchor:** `text: 03:105 "estimates approximately $F_{BN}/(2 - F_{BN})$ (@sec-notation)"`
- At 25 lines per pool, `tbl-divergence-grid` gives GD_BS/GD_T = 0.102 at F_BN = 0.15 (quoted limit 0.081) and 0.030 at 0.02 (limit 0.010). The sentence says "unbounded size", correctly; the finite-n moments of 03:355-359 give (F + (1-F)/n) / (2 - F - (1-F)/n) = 0.101 and 0.031, which the chapter never connects.
- **Fix:** one clause at 03:358 giving the finite-n ratio next to the table value.

**03-P7. The linkage-disequilibrium assumption omits "within pool".**
- **Severity:** Minor | **Confidence:** 4 (standard two-pool mixture algebra; not simulated)
- **Evidence Anchor:** `text: 03:162-163 "so no linkage disequilibrium arises beyond sampling noise"`
- Pooled across A and B (the 50 lines, the basis of the candidate set), loci k and l carry a stratification term proportional to (p_Ak - p_Bk)(p_Al - p_Bl), of either sign, which is not sampling noise of lines. `00-hybrid-programme.qmd:31-32` states it correctly ("linkage equilibrium within pool").
- **Fix:** "within a pool".

**03-P8. "Pure sampling", then "not sampling noise", supported by a statistic that grows with the number of subsets.**
- **Severity:** Minor | **Confidence:** 4
- **Evidence Anchor:** `text: 03:714 "not sampling noise of the subsets."`
- 03:710 calls the gap "pure sampling" (finite-subset bias) and 03:713-714 calls it not sampling noise (Monte Carlo error of the mean). Both are defensible but the distinction is not drawn. "59 standard errors" scales with the square root of the number of subsets and says nothing about size. The whole-set value exceeds all 400 subsets and lies about 2.9 subset s.d. above their mean.
- **Fix:** name the two (bias from subset size; Monte Carlo error) and give the position relative to the spread of subsets.

**03-P9. The average realised trait correlation is left unmeasured although it is cheap.**
- **Severity:** Minor | **Confidence:** 4
- **Evidence Anchor:** `text: 03:457-458 "how closely the realised correlations approach it on average over draws"`
- A reader cannot tell whether the 0.14 departure is bias or noise. On the chapter's `Z`, 1000 redraws of effects (my seed 11) gave means 0.292, -0.296, 0.103 (targets 0.3, -0.3, 0.1), s.d. 0.13-0.14: one-draw departure of ordinary size.
- **Fix (optional):** report it in a short chunk.

### Methodological fallacies

No p-hacking, causal or selection-bias issue applies. Single-draw reading is handled explicitly except as in 03-P4.

### Questions for the author

1. Should `stage1_build()` validate ids and `NA`, or is the chapter text the only guard?
2. Is the seed-1-conditional or the unconditional expectation the one @sec-heterosis-flat relies on for this figure?

---

## Journal-Fit Review Report (book editor seat; journal criteria not applied)

**Overall recommendation:** Minor Revision (advisory). **Confidence:** 3 (cross-chapter checks limited to targeted searches). **Calibration:** `NOT_CALIBRATED`.

### Criterion-bound judgements

| Criterion | Judgement | Anchors | Rationale | Limit | Decision bearing |
|---|---|---|---|---|---|
| The chapter has a clear job and delivers it | MEETS | 03:43-72 | builds and checks the three objects | -- | no |
| Consistency with neighbours | PARTLY_MEETS | 03-P10 | one contradiction found | targeted search only | no |
| Readability | PARTLY_MEETS | 03-P11, 03-P12 | opening and some prose are heavy | judgement of one seat | no |

### Summary

The chapter does a well-defined job: it generates the objects the rest of the book consumes, says what the generator assumes, and refuses claims its additive data cannot carry. The contract table early on gives the reader a map. The cost is dense, defensive prose, most visible in the opening, and one statement that a later chapter contradicts.

### Strengths

1. **Contract before construction.** `table: tbl-stage1-contract (03:56-74)`
2. **Scope of the heterosis statement is explicit.** `text: 03:377 "Outside them this chapter says nothing about heterosis."`

### Weaknesses

**03-P10. Chapters 03 and 05 disagree on whether 03 uses the labels A1-A8.**
- **Severity:** Minor | **Confidence:** 5 (both read)
- **Evidence Anchor:** `text: 05-genomic-era.qmd:20 "A1-A8 are this chapter's list, not a list the Simulation"`
- That sentence (05:19-22) says @sec-simulating-crosses does not use the list; 03:153-157 maps the generator onto A1, A2, A5, A7, A8 and the frozen base of A6 (`04c` also maps onto them, 04c:2277). THREAD records the 05 statement in its chapter 05 entry.
- **Fix:** most likely in 05; 03 needs no change if its mapping is kept.

**03-P11. The opening delays the chapter's subject and repeats itself.**
- **Severity:** Minor | **Confidence:** 3 (editorial judgement)
- **Evidence Anchor:** `text: 03:41 "at the arguments of @sec-sim-lines the lines are identical (asserted there)."`
- 03:27-41 reconciles `simulate_pools()` with `simulate_lines()` before saying what will be built (03:43-52), and states the identity-of-lines assertion twice (03:31-34 and 03:39-41). 03:187-190 spends a sentence on a ranking nobody was offered.
- **Fix:** lead with 03:43-52; compress the reconciliation to one statement, or a note; cut the ranking disclaimer.

**03-P12. The legend of `fig-divergence-het` collides with the right-hand error bar.**
- **Severity:** Minor | **Confidence:** 5 (seen in the PNG)
- **Evidence Anchor:** `figure: fig-divergence-het, lower right: the 0.40 error bar runs through the legend text`
- `legend("bottomright", ...)` at 03:279.
- **Fix:** move the legend (top left) or extend `ylim`.

---

## Observations (non-defects, not counted)

- `ctx$p0` has range 0 to 1 here: 66 of 2000 markers are fixed in the candidate set, and `freq_metrics()` drops them from F_hom and F_drift. 05:236-241 explains the restriction; a half sentence at 03:566-569 would help.
- The f-range rounding difference from chapter 01 is already recorded as owed in THREAD.
- Repository hygiene, outside the chapter text: `book/_freeze/03-simulating-crosses/execute-results/typ 2.json` is tracked; `git ls-files` matches the duplicate pattern of CLAUDE.md for 288 paths, which that file says must be none.

## Count

| Severity | Number | Concerns |
|---|---|---|
| Critical | 0 | -- |
| Major | 2 | 03-P1, 03-P2 |
| Minor | 10 | 03-P3 to 03-P12 |

No editorial synthesis or decision letter: `methodology-focus` produces two seat reports.
