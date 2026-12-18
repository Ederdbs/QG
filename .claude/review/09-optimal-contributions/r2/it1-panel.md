# Round 2, iteration 1 -- panel report (methodology focus), chapter 09

Chapter: `book/09-optimal-contributions.qmd` (766 lines, @sec-ocs). Mode: `methodology focus`, bounded to ONE CHAPTER.
Findings are advisory; a separate adjudicator rules on each. This report edits nothing.

## Assessment boundary

**Chapter, not manuscript.** The unit assessed is one chapter of a Quarto book. Not assessed: the book's argument as a whole, journal fit, novelty against the literature, and the sources the chapter cites (`gomezromano2016`, `kempthorne1959`, `meuwissen2020`, `boyd2004` were not opened; the chapter's own statements about them are taken at face value and flagged where they matter). What earlier chapters establish was taken from `.claude/review/THREAD.md` only (A2/A5/A7/A8 of @sec-era-programme, `f` and `GD`, @eq-catalogue-alpha / @sec-baseline, the random-subset reference, the `ocs_bound()` validity ownership in 10b). The round-1 reports in `.claude/review/09-optimal-contributions/` were not read before this view was formed. The R code was read (`R/12_search.R:363-393`, `R/03_de_select.R:199-216, 334-369`, `book/scripts/regenerate.R:948-987`, `R/02_benchmark.R:17-35`), and rendered numbers were read from `docs/09-optimal-contributions.html` and `book/data/ocs_panel_sweep.csv`. **No chunk was re-executed in this review.**

## Coverage

Panel-card confirmation skipped for the round (user instruction: "panel-card confirmation skipped for the round"); Coverage and the five cards are still recorded.

Covered: the constrained problem and penalty (57-123), lineage (125-161), relation to OCS (163-205), relaxation and Lagrangian bound (207-434), budget setting and greedy frontier (436-492), panel sensitivity and thinning (494-616), the two callouts (618-647), the Gomez-Romano caveat (649-689), the QP section (691-741), inner-loop remark (743-759).
Not covered: reproduction script `book/downloads/09-optimal-contributions.R`; Typst/PDF rendering; figure aesthetics; bibliographic accuracy.

Cards (field: quantitative genetics / plant breeding, diversity-constrained selection, convex relaxation):

| Seat | Card | Executed here |
|---|---|---|
| Journal-Fit Reviewer (`EIC`) | Editor of a quantitative-genetics methods venue; asks whether the chapter's claims match its evidence | Folded into the findings below (severity and scope calls) |
| R1 Methodology | Optimisation / Monte Carlo methods referee: validity of the bound, penalty, convergence, resampling design | **Yes: all findings 09-P1 to 09-P9** |
| R2 Domain | OCS / population-genetics referee (literature coverage, Gomez-Romano use) | Not run as a separate seat (out of methodology-focus scope); one domain item kept at 09-P9 |
| R3 Perspective | Applied hybrid-breeding programme manager | Not run as a separate seat; one item at 09-P8 |
| Devil's Advocate | Strongest counter-argument | One counter-argument stated at 09-P1 and 09-P2 |

Role separation is by persona only; this was one agent, so no independence of error processes is claimed. Model family: Claude (Sonnet 5.5). No peer output was visible, because no peer seat ran.

## Checks that did not run (installed copy lacks `shared/` and `scripts/`)

- `scripts/check_panel_synthesis.py` (synthesis consistency), `scripts/check_acronyms.py`, `scripts/verify_panel_recommendations.py` (suggested-reference check), `scripts/audit_panel_claims.py` (reviewer claim check against the manuscript), `scripts/check_author_letter.py`. None was run; no author letter was written (not a `full` review).
- `shared/references/*` (routing core, intent-clarification protocol, ground-truth isolation, review-criteria consumer protocol): not available; the routing core embedded in SKILL.md was applied. #684 criteria binding: `criteria_binding_unavailable`, so no venue-alignment claim is made.
- The two-phase sprint contract (paper-blind pre-commitment, then paper-visible) and the typed panel-provenance artifact were not produced.
- The deterministic arithmetic recompute (`p_from_test_statistic`, `grim`, `grimmer`, `n_from_df`): `no_recomputable_statistics: the chapter reports no test statistics, means with N and scale, or df; its numbers are simulation outputs`. The Monte Carlo numbers were not recomputed; they were read from the rendered page.

## Overall assessment

The core mathematics is correct and unusually well guarded. Weak duality (eq-ocs-weak), the Lagrangian bound (eq-ocs-bound), the claim that a plan at its own alpha lies on or under the continuous frontier, and the retraction of the "best relaxation point inside the budget" construction all check out on reading. The projected-gradient step `1/(2 lambda L)` with `L` a Gershgorin bound (`R/03_de_select.R:358-360`) is no larger than the inverse Lipschitz constant, so the iterates ascend from below, which is the direction the chapter says. The weaknesses are in what is inferred from the numbers around the bound: one reading of the 0.131 gap, the "converged" label, an under-powered check in the thinning table, and a penalty that is never compared with the multiplier the chapter itself computes. No finding is blocking.

## Findings

### 09-P1 -- About half of the 0.131 "gap" is unspent budget, so the gap is not a measure of search headroom
Severity: major (interpretation). Lines 340-351, 450-453, 78-85; numbers from the rendered page (greedy plan alpha = 0.00685, bound 1.5532, greedy index 1.4226, gap 0.131, secant slope near 1% = 0.22 index per percentage point, line 484).
The comparator is the best greedy plan inside the budget. It uses 0.685% of a 1% budget. At the chapter's own slope of 0.22 index per percentage point, the unspent 0.315 points are worth about 0.07 index units, which is about half the gap. The greedy sweep is a weighted-sum search over omega, which by the chapter's own argument (lines 78-83) reaches only supported points of the envelope and can skip a plan that sits between two vertices at the budget. So the gap mixes (i) budget left unspent between vertices, (ii) greedy sub-optimality, and (iii) the integrality gap of the relaxation, and the text ("what a better search could gain", "closing it is the subject of @sec-advanced") reads it as (ii). It remains a valid upper limit; what is not supported is its use as a measure of how much a better search could recover, since (iii) cannot be closed by any search. Counter-argument (Devil's Advocate): the chapter's own demonstration of the bound is therefore weakest exactly where it is quoted. Suggested remedy, advisory: report the gap at the greedy plan's own alpha (evaluate the bound at theta = theta of that plan), or add a comparator that spends the budget (the chapter's own `ocs_round()`/local search, forward-referenced), and name (iii) as irreducible.

### 09-P2 -- "converged" is a stalling flag, yet it carries a validity condition
Severity: moderate. Lines 264-269, 349-350, 421-434; `R/12_search.R:379-392`.
The chapter says twice that `converged` is "a stalling criterion, not a certificate", and then (350) makes the claim "an upper limit ... only if `converged` is `TRUE`". That conditional is not supportable by a flag that does not certify. Every error of the stalled iteration has the same sign (V too small, so the bound too small), and a relative change of 1e-3 between doublings says little about the remaining distance when convergence is sublinear (for an O(1/k) rate the remaining distance after a doubling is of the order of the last change). At this scale the stall tolerance is small against the gap (1e-3 x 1.55 is about 0.0016, about 1% of 0.131), and the V at lambda = 10 moves 1.8e-6 relative from 4000 to 16000 iterations (rendered text of line 423), so the practical risk at book scale is low. But the sentence leans on the flag where a certificate is available cheaply: at any iterate `c_k` the Frank-Wolfe duality gap `max_{c in C} grad' (c - c_k)` over the capped simplex (one sort) bounds `V(lambda) - value(c_k)`, and adding it makes the bound valid by construction instead of conditional on a heuristic. Advisory: either state the claim as "the stalled value is a lower estimate of V, so the bound is an estimate of an upper limit", or note the certificate as the route. This is the same issue the code comment at `R/12_search.R:373-378` acknowledges; the chapter text should not outrun the comment.

### 09-P3 -- The linear penalty's exactness is never compared with the multiplier the chapter computes
Severity: moderate. Lines 96-123, 304-309; `R/03_de_select.R:209-214`.
A linear penalty enforces a constraint exactly only if its coefficient exceeds the shadow price in the same units. The chapter has both numbers and never sets them side by side: penalty 1000 per unit of alpha, against a multiplier of `lambda* x GD_ref` about 22 per unit of alpha (0.22 per percentage point, line 309). The ratio is about 45, which supports "the constraint is enforced", but the text instead says "not refused at any price: a DE plan can end with a small violation" (121-123) and tabulates "price of a 10% overshoot" (tbl-ocs-penalty) without the quantity that matters, the gain from overshooting (about 0.022 index for a 0.1-point overshoot of the 1% budget, against a price of 1.0). The table as built is arithmetic (`1000 x 0.1 x alpha_max`) whose only checked part is `penalty * viol` against `make_fitness()`. Also, the chapter never runs the DE it describes, so the sentence "a DE plan can end with a small violation" is an assertion here; the DE evidence is in a later chapter. Advisory: one sentence comparing 1000 with `lambda* GD_ref`, or state that the claim is made in @sec-combinatorial.

### 09-P4 -- `gd_ref` is estimated and the budget inherits its Monte Carlo error; the bound's sensitivity to it is not shown
Severity: minor-to-moderate. Lines 59-70, 340-351, 446-449; `R/02_benchmark.R:17-22`.
`theta_max` is built from `gd_ref`, the mean of B = 400 random subsets with seed 7. The chapter itself says alpha_trunc "depends on B in the third decimal" (448). At the chapter's slope (0.22 index per point), a 0.001 shift in alpha is about 0.02 index, which is about 15% of the 0.131 gap. The bound and the greedy plans use the same `gd_ref`, so they are consistent with each other, but "an upper limit on what a better search could gain on this dataset" is stated without any uncertainty on the budget it is conditioned on. Advisory: a sentence giving the s.e. of `gd_ref` (the null already carries `gd_sd`) and its effect at the slope, or the same bound recomputed with a second seed.

### 09-P5 -- "Within 1 s.d." in tbl-ocs-thin is a low-power criterion
Severity: moderate (design). Lines 575-616, code at 593 (`abs(d$diff) <= d$s`), text 600-604 ("20 of 20").
`d$diff` is the difference between the MEAN of six subsets and the full-panel value, and `d$s` is the s.d. of the SIX SUBSETS. Under no bias the mean differs from truth by about `s / sqrt(6)`, about 0.41 s, so the event "within one s.d." has probability near 98.6% when there is no bias at all, and it also holds for a true bias of about 0.8 s.d.-of-subsets in most draws. "20 of 20" is therefore close to uninformative about bias. The chapter's actual inference (no bias detected, resolution two s.e. = 0.002, a few percent of alpha_trunc not excluded, lines 608-616) is stated carefully and rests on the across-draw s.e., which is the right quantity; the 20-of-20 count adds nothing and may read as extra support. Advisory: compare the mean difference with `s / sqrt(6)`, or drop the column.

### 09-P6 -- Thinned and full panels use different null sizes (B = 200 against B = 250)
Severity: minor. Lines 577 (caption), 448; `book/scripts/regenerate.R:983-986`.
The "bias" of the thinned panel is measured against a full-panel alpha_trunc computed with a different B. The streams share seed 7, so the first 200 subsets coincide and the effect is small, but the chapter itself puts the B-dependence in the third decimal, which is the same order as the claimed resolution (0.002). The comparison is cleaner at equal B. Advisory only; the claim made (no bias detected at this resolution) is already hedged.

### 09-P7 -- "More portable than GD_ref" compares relative movement of a level with that of a small ratio, measured on one fixed plan
Severity: moderate (scope of the claim). Lines 529-569, rendered numbers: GD_ref moves 19.1% (17.7 to 21.3), alpha_trunc 7.8% (s.d. 4.4, 1.3 to 16.8).
Three limits on "a budget is therefore more portable across panels". (a) The statistic is `100 (max/min - 1)` over five panels, a range, and the five are not exchangeable: four are nested MAF filters and one is an ascertainment rule; a range over such a set measures the most extreme panel, not typical panel-to-panel noise. (b) The plan is held fixed: the index is not rebuilt, so the truncation plan is the same set of hybrids in every panel and only `f` changes (the chapter says so, 499-502, and concedes A5 is dropped). Portability of a BUDGET is a statement about the constrained optimum at a given alpha_max, which was not measured; alpha_trunc is only its ceiling. (c) The ratio alpha = 1 - GD_S/GD_ref cancels the shared shift of `f` only partly, as the chapter says (566-568), and alpha_trunc is a small number (about 0.04) formed from two close quantities, so its relative movement is noise-sensitive; the draw-to-draw range (1.3 to 16.8%) spans an order of magnitude. The text already says "not invariant", and the callout at 640-647 is sound. The remaining ask is to restrict "more portable" to "the ceiling alpha_trunc moved less, in relative terms, than GD_ref on this simulator", and to say the budget's cost in index was not measured across panels.

### 09-P8 -- The QP section is an illustration, not a counterpart of the hybrid bound, and its merit is a proxy
Severity: minor. Lines 691-741.
`line_merit` is the mean index of ALL hybrids with the line as a parent (a tester-pool average, acknowledged at 696-699), but a plan of `n` hybrids pairs lines with specific partners, so the QP's `c'g` is not the mean index of any selected set and its lambda (0.1 to 100, merit units of lines) is not on the scale of the hybrid lambda grid (1 to 316). The section never says the QP front is not comparable with fig-ocs-relaxation, and offers no check that the QP's `coancestry` column equals the hybrid `theta` of the plan it implies (the identity `c'f^L c = theta` holds under A2 only if `c = q/(2n)`; it is asserted elsewhere, not here). `share_A` is allowed to leave 0.5, which the text admits (721-724). Fine as an illustration of concentration; advisory: one sentence that it bounds nothing and its lambdas are not those of @sec-relaxation. Applied-breeder view (R3, not run as a seat): a reader may take the table as the continuous version of the chapter's problem.

### 09-P9 -- Smaller points
Severity: minor each.
(a) Lines 78-85: "the budget implies [a multiplier], and @sec-relaxation reports it" -- for the DISCRETE problem the budget implies an interval of multipliers (any supporting slope at the vertex pair); what is reported is the continuous problem's multiplier, on a 16-point grid with ratio 10^(1/6) = 1.47 between neighbours, so "0.22 index per percentage point" (309) to two decimals is more precise than the grid resolves. Also line 73-76 calls lambda uninterpretable while 307-309 interprets it as 0.22 index per point, which is the committee-friendly form of the same number; the two passages could be reconciled in one clause.
(b) Lines 340-347: the demonstration that a feasible plan beats the best relaxation point inside the budget is true but near-trivial (any frontier point with alpha under the budget lies below the frontier value at the budget); it shows the old construction fails, which is its purpose, but does not show the failure is more than the coarseness of the grid, and the grid is coarse (16 points). It is a counterexample, which is enough for a retraction.
(c) Lines 485-492: "This shows that ... the cost of diversity is largest at low alpha" followed immediately by "heuristic, not the optimum ... secants of a noisy curve". The hedge is right; "shows" is stronger than a secant on the greedy envelope can bear (a concave curve is the expected shape of any such frontier, so the secants add little).
(d) Lines 683-689: the Gomez-Romano bias is for the rate of coancestry per generation under a REGIONAL restriction; the sentence "the direction ... is that c'fc underestimates the realised coancestry" transfers a statement about a rate (eq-ocs-gr-delta) to the level c'fc. The chapter flags that the whole-genome case, other N and hybrids are not shown, which covers it; the paper was not opened here.
(e) Lines 40-43 (assumption 3): the argument that the true index of the plan found on the truth is at least that found on predictions needs the feasible set to be the same in both cases. It is (alpha depends on `f`, not on predictions), but the sentence does not say so.

## What was checked and found sound

- Weak duality and the bound (eq-ocs-weak, eq-ocs-bound) and the dominance of a discrete plan by the continuous frontier at its own alpha: correct as stated; the Slater condition is satisfiable here (uniform `c = 1/N` has `c'fc` below `theta_ref`, since a random subset has larger expected theta than the population, @sec-baseline).
- The unit conversion `lambda* GD_ref / 100 = 0.22` per point agrees with the greedy secant at 1% (0.22, line 484): an independent consistency between the relaxation and the discrete frontier, not noted in the text.
- The count of omega values returning truncation (11 of 60) agrees with the stated threshold (omega above about 1e-2 on a grid to 1e-1).
- The seed-1 value of the cached 20-draw sweep is asserted equal to the live table (546-547), and `regenerate.R ocs_panel` is in-repo, so the sweep is reproducible; the ascertainment rule in the chunk and in the script is the same.
- The reseeding mechanism of `null_distribution()` (callout 618-637) is demonstrated, and the sweep draws its thinning subsets before any null call (`regenerate.R:974-976`).

## Verdict (advisory)

Minor revision for the chapter as a methods chapter. No error in the mathematics. Priority order for the adjudicator: 09-P1 (reading of the gap), 09-P2 (validity condition resting on a stalling flag), 09-P5 (under-powered check), 09-P3 and 09-P7 (claims that outrun the evidence), then the rest.
