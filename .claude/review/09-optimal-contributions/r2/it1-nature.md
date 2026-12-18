# Round 2, iteration 1: nature-reviewer, chapter 09 (Optimal contributions and the alpha constraint)

All file:line pointers are to `book/09-optimal-contributions.qmd` unless a path is given. Rendered numbers were read from `book/_freeze/09-optimal-contributions/execute-results/html.json`; no chunk was re-executed. Findings are advisory.

## Review setup

- **Input scope.** One chapter of a Quarto book (R package `hybdiv`), reviewed with the `nature-reviewer` skill as a bounded review.
- **Assessment boundary.** Chapter, not manuscript. The review judges this chapter's own claims and the chapter's use of its code. It does not judge the book's overall case, novelty against the literature, or any chapter other than as the record in `.claude/review/THREAD.md` establishes it. Nature-style significance and readership axes are applied only at the level of "does this chapter establish what it says".
- **Claim summary.** (i) The diversity budget is best posed as a constraint on alpha, not a weighted sum (:57-85). (ii) The continuous relaxation yields a valid Lagrangian upper bound (eq. ocs-bound, :247-269), and the older "best relaxation point inside the budget" construction is not one (:239-245). (iii) Under-converged projected gradient understates the bound (:381-434). (iv) The budget ceiling alpha_trunc moves less across marker panels than GD_ref does, and a thin panel shows no detected bias (:494-616). (v) Realised coancestry can exceed predicted coancestry in the literature, but this does not touch theta_S as computed here (:649-689). (vi) Continuous QP is the right tool when contributions are continuous (:691-741).
- **Visible evidence base.** The chapter text and code chunks, the frozen rendered values, `R/12_search.R:363-393` (`ocs_bound`), `R/03_de_select.R:199-216` (`make_fitness`), the header of `book/data/ocs_panel_sweep.csv`, and the `regenerate.R` target `ocs_panel` (`book/scripts/regenerate.R:955-992`).
- **Missing materials affecting confidence.** The cited papers (Gomez-Romano 2016, Kempthorne 1959, Meuwissen 2020, Boyd 2004) were not opened, so statements about them (:127-134, :651-681) are not assessable here. Chapters 02b, 10, 10b and the timing chapter were not reread; claims about them (:131-137, :269, :749-754) rest on THREAD.md only.
- **Reviewer isolation.** I could not run three isolated contexts at the cost this task allows. The three lenses below were written sequentially in one context, so **mutual blindness is not guaranteed**. Agreement between lenses must not be read as independent consensus. The reports were frozen in the order written and not edited after the synthesis.
- **Checks that did not run.** The installed copy lacks `../nature-shared/` (so `nature-shared/core/consistency-sweep.md` and the shared scripts are absent). The skill's `references/forensic-consistency-audit.md` is present and was applied by hand. Not run: the shared consistency-sweep script and any shared numeric scripts. Run by hand instead: headline count reconciliation (60 omega values, 39 distinct, 11 truncation), precision consistency, internal ordering assertions, and the bound/greedy/relaxation ordering. The domain-specific gates file has no quantitative-genetics section, so no domain gate was loaded.

## Reviewer 1 (lens: technical validity of the bound and the optimisation claims)

**Overall assessment.** The mathematics of the relaxation is correct, and the chapter is unusually honest about what it does not show. Weak duality (:230-237), the Lagrangian bound (:247-258) and the Slater condition are stated correctly. The central claim, a valid upper bound, is supported analytically but certified only by a stalling criterion. The prose at :347 then calls it "the bound, which is one" without that condition.

**Strengths.** The unit check `penalty * viol` against `make_fitness()` itself (:115). The weak-duality assertion over every discrete plan of the chapter at lambda = 10 (:412-415). The explicit statement that `converged` is a stalling criterion, not a certificate (:266-268, :429-434). The assertion that a coarse lambda grid costs tightness, not validity (:252).

### 09-X1 (Major, non-blocking): the bound is asserted as a bound while its certificate is a stalling test

- **Claim pointer.** :347 ("the bound, which is one, lies above both"); :349-351 ("an upper limit on what a better search could gain").
- **Evidence pointer.** :266-268 and :429-434 (stalling criterion, not a certificate); `R/12_search.R:379-385` (`done` compares only the last doubling, 4000 against 8000 iterations); frozen text: "reached with 8000 iterations", bound 1.5532.
- **Concern.** Projected gradient approaches V(lambda) from below (:384). The bound is therefore valid only if the computed V is at least the true V. The code stops when two successive values differ by less than 1e-3 relative. For a sublinear iteration the remaining error is of the order of the last change, so the reported bound can be too low by about 0.0016 (1e-3 of 1.5532). That is small against the 0.131 gap, so the ordering at :337 is safe here. The wording at :347 states validity unconditionally, and :349-350 conditions it on `converged`. A reader gets two different strengths of claim in four lines.
- **Why it matters.** The chapter's headline correction (the old construction was not a bound, the new one is) is only as strong as the new one's numerical certification. A Frank-Wolfe or dual gap is cheap and would convert the stalling test into a bound.
- **Resolution test.** Either report a computable primal-dual gap for V(lambda*) at the stopped iteration and add it to the bound, or state at :347 that the bound is valid up to the stalling tolerance (about 0.002 index units at 1%), consistently with :266-268.

### 09-X2 (Minor): the penalty is never compared with the multiplier it must exceed

- **Claim pointer.** :96-123.
- **Evidence pointer.** `R/03_de_select.R:199-216` (penalty 1000 per unit alpha); frozen text: lambda* = 68.1 per unit theta, "0.22 index units per percentage point of alpha" (:307-309). In alpha units that is 68.1 x 0.326 = about 22 per unit alpha.
- **Issue.** @tbl-ocs-penalty reports only the price of a 10% overshoot (1.0 and 5.0 index units). The fact that decides whether a linear penalty is exact, penalty above the budget's own multiplier (1000 against about 22 per unit alpha, a margin of about 45), is computable from numbers already in the chapter but is not stated. "Not refused at any price" (:121) reads as a weakness when the margin makes a violation purely a search failure, not a trade-off the optimiser chose.
- **Required correction.** Add one sentence comparing `penalty` with lambda* x GD_ref, or add the column to the table. The 5% row prices an overshoot of a budget that is inactive (alpha_trunc is 3.7%, asserted at :115), which is a hypothetical, not a budget anyone would set. Label it so.

### 09-X3 (Minor): the budget and the bound condition on one estimate of GD_ref

- **Claim pointer.** :66-70, :274-277, :447-448.
- **Evidence pointer.** `null$gd_ref` from B = 400 subsets, seed 7 (:111); ":447-448 it depends on B in the third decimal"; theta_max = 1 - gd_ref(1 - alpha_max) (:68).
- **Issue.** Every number at the 1% budget (best greedy, bound, lambda*) is conditional on that single estimate. A third-decimal shift in alpha_trunc (about 0.1 percentage point, 10% of the 1% budget) moves the budget by about the same amount, and so the bound by about 0.1 x 0.22 = 0.02 index units by the chapter's own multiplier. No interval is given, although the chapter reports sampling spread for alpha_trunc elsewhere (:571-616).
- **Required correction.** State that the bound is conditional on the estimate of `gd_ref`, with the order of magnitude above, or recompute the bound at two values of B.

## Reviewer 2 (lens: inference from simulation, uncertainty and reproducibility)

**Overall assessment.** The panel-sensitivity section is a real improvement on a single-draw claim: 20 founder draws, a file regenerated in the repo (`book/scripts/regenerate.R:955-992`), and an assertion tying seed 1 of the cached file to the live table (:546-547). The inferences drawn from it are mostly hedged properly. Two inferences are stronger than the design supports.

**Strengths.** The cached sweep is reproducible in-repo and says so (:535-537). The text separates "moves less than the level" from "does not move" (:563-566). The section drops assumption A5 openly (:499-503). The mean movement ratio (19.1/7.8 = 2.45, "about 2.5 times less", :560) reconciles with the printed values.

### 09-X4 (Major, non-blocking): "draws within 1 s.d." and "no bias detected" cannot fail, so they support little

- **Claim pointer.** :600-616 and @tbl-ocs-thin (:577).
- **Evidence pointer.** Frozen text: bias -0.0004 at 250 markers, s.e. 0.0011, "inside one s.d. in 20 of 20 draws", median relative s.d. 36% (range 10 to 81%); at 500 and 1000 markers, 19 of 20 each.
- **Concern.** With a relative s.d. of 36% (median) and the criterion |diff| <= s.d. of six subsets, 20 of 20 is what any bias below a third of the estimate would produce. The criterion has almost no power to detect a bias, so "20 of 20" carries no evidence about bias. The informative number is the s.e. of the mean bias (two standard errors, 0.0022, about 6% of the mean alpha_trunc of 0.037), which the chapter does give and uses correctly at :609-613. The thinning is also random subsampling of the same 2000 markers, so thinned panels are not independent of the full panel (a 1000-marker panel is half of it). "No bias detected" there is close to guaranteed by exchangeability and says little about a different genotyping platform. The chapter concedes the platform point at :643-646 but only in a later callout.
- **Why it matters.** Section conclusion: "a single study gets an estimate with a relative spread of a third" (:614-615). That is a statement about the spread of thinned subsets around one panel, not about the spread of independent panels, which is the reader's use case.
- **Resolution test.** Drop "inside one s.d. in N of 20" as evidence, or replace it with a paired test or an equivalence bound on the mean bias. Add at :614 that the spread is conditional on subsampling one 2000-marker panel.

### 09-X5 (Minor): "the same five panels, with the thinning of @tbl-ocs-thin" is ambiguous

- **Evidence pointer.** :534-535; the CSV has 23 panels per draw (`regenerate.R:956`, "20 founder draws x 23 panels"); :544 filters out the thinned ones.
- **Issue.** The five panels of @tbl-ocs-panel-seed1 and the 18 thinned panels are different sets (23 = 5 + 3 sizes x 6 subsets). The sentence reads as if thinning belonged to the five.
- **Required correction.** Say that the sweep file holds 23 panels per draw, five used in @tbl-ocs-panel-spread and 18 thinned ones in @tbl-ocs-thin.

### 09-X6 (Minor): heterogeneity across draws is understated by a mean ratio

- **Evidence pointer.** :556-562, frozen: alpha_trunc movement mean 7.8%, s.d. 4.4, range 1.3 to 16.8%; GD_ref movement range 17.7 to 21.3%.
- **Issue.** The ratio "about 2.5 times less than the level" is a ratio of means. In the worst draw alpha_trunc moves 16.8%, nearly the 17.7% minimum of GD_ref. The conclusion "more portable, not invariant" (:567-569) is supported, but the worst-case overlap should be in the sentence, because a budget committee works with one platform, not the mean.
- **Required correction.** Add the worst-draw ratio (16.8 against about 19) next to the mean ratio.

## Reviewer 3 (lens: readability, scope discipline and cross-chapter honesty)

**Overall assessment.** The chapter states its assumptions as restrictions on every number (:30-55), flags what it did not read (:127-134, :199-203), and declines to time anything (:754). That is the right scope discipline. The remaining issues are interpretive: one reading of a figure that conflates two explanations, and one number whose gap is partly an artefact of the comparator.

**Strengths.** The "What this chapter assumes" list, with A-numbers and the explicit scale (:30-55). The warning boxes on `null_distribution()` reseeding (with a mechanism check, :627-634) and on quoting alpha_trunc with its panel (:640-646). Citation honesty about unread sources.

### 09-X7 (Minor): the gap to the bound is partly the greedy sweep's own discretisation

- **Claim pointer.** :348-351 ("an upper limit on what a better search could gain").
- **Evidence pointer.** Frozen: best greedy plan inside the budget has alpha = 0.00685 (budget 0.01); bound 1.5532; best greedy 1.4226; gap 0.131; multiplier 0.22 index per percentage point (:309).
- **Issue (arithmetic estimate, not a confirmed error).** The best greedy plan leaves 0.315 percentage points of the budget unspent. At the chapter's own exchange rate (0.22 per point) that is about 0.07 index units, over half of the 0.131 gap. The sentence is true as an upper limit, but "what a better search could gain" invites the reading that the whole gap is search difficulty. Part of it is that a 60-point omega grid happens not to land near alpha = 1%. @sec-advanced and the docstring of `sel_de()` (`R/03_de_select.R:231-235`: 1.481 at the default evaluations) show a search reaching about 1.48, so most of the gap is closed by simply spending the budget.
- **Required correction.** Report the unspent budget next to the gap, or compare the bound with the best plan after rescaling to the budget (for example by a finer omega grid near alpha = 1%).

### 09-X8 (Minor): the empirical "relaxation point below a feasible plan" shows grid coarseness, not invalidity of the old construction

- **Claim pointer.** :243-245 and :345-347; @fig-ocs-relaxation caption (:355).
- **Evidence pointer.** :262-263 (the grid's last point inside the budget lies below the frontier "by an amount that depends on the grid"); frozen: best relaxation point inside the budget 1.3473 against best greedy 1.4226.
- **Issue.** The analytical argument at :239-245 is correct: a point with theta_lambda < theta_max has height frontier(theta_lambda), below frontier(theta_max). The chunk at :336-337 only exhibits it on a 16-point grid whose best point inside the budget sits well below 1%. A reader can take the figure as proof that the construction fails in principle, when with an exact lambda hitting alpha = alpha_max it would be the frontier itself. The chapter says as much at :262 but not next to the figure.
- **Required correction.** One clause in the caption or at :346: the shortfall of the relaxation point is the grid's distance to the budget, which the Lagrangian form removes.

### 09-X9 (Minor): the QP section is on a different axis from the chapter's own argument

- **Claim pointer.** :691-741 and @tbl-ocs-qp (:706).
- **Evidence pointer.** :72-85 (constraint form preferred because lambda has no interpretation); :710 (the table is indexed by lambda in 0.1 to 100); `ocs_quadprog(ctx$fL, ..., lambda, upper = 0.20)` works on line coancestry, not hybrid theta.
- **Issue.** After arguing that a budget is the interface and lambda is not, the section tabulates by lambda, and its coancestry column (c'f^L c on lines) is not comparable with the theta_S or alpha of the rest of the chapter, so the reader cannot read a budget off it. The section is correct and flagged as the continuous case, but it does not say that its output has no alpha.
- **Required correction.** One sentence that the QP's coancestry is a line-level quantity and has no alpha, or add alpha computed from the pooled contribution against a line-level reference.

### 09-X10 (Minor): the Gomez-Romano caveat transfers a direction to a setting it was not measured in

- **Claim pointer.** :683-689.
- **Evidence pointer.** :673-681; the paper is about regional genomic coancestry with a pedigree-derived expectation (:651-656).
- **Issue.** :687-689 says "the direction of the bias reported is that c'fc underestimates the realised coancestry". The chapter itself says the same bias for the whole-genome c'fc of this book is "not shown" (:680-681). The two sentences differ in strength. Whether the cited figures are quoted correctly (1.4%, 0.3%, 0.2% against 0.1%; factors 14, 3, 2 follow arithmetically at :678-679) could not be checked against the paper.
- **Required correction.** Phrase :687-689 as "the direction reported in that setting".

## Technical failings to be addressed before the case is established

None blocks the chapter's central case (the Lagrangian bound is analytically valid and the chapter says what it does not show). The two non-blocking Major items are 09-X1 (certificate versus wording) and 09-X4 (a non-diagnostic bias criterion). No Blocking concerns.

## Assessment against Nature-style criteria (chapter level)

- **Originality.** Not assessable from the chapter alone; the chapter itself disclaims priority and delegates lineage to @sec-response (:161).
- **Scientific importance.** Moderate and practical: it fixes a previously incorrect bound and states how to set a budget.
- **Interdisciplinary readership.** Plant breeders and optimisation people. The weak-duality and Slater steps are stated with a Boyd section reference, which suffices for the second group.
- **Technical soundness.** Good, with the exceptions above.
- **Readability for nonspecialists.** Dense. The assumptions list and the figure captions carry the numbers.

## Cross-review synthesis (post-review; not shown to reviewers; one context, so no independence claimed)

- **Consensus.** None claimed. Overlap exists between 09-X1 and 09-X7 (both concern what the bound can be said to certify) but they are distinct findings.
- **Forensic consistency (by hand, shared scripts absent).**
  - `passed`: 60 omega values, 39 distinct plans, 11 truncation plans (not contradictory, since the 39 include the truncation plan once).
  - `passed`: mean ratio 19.1/7.8 = 2.45, quoted as "about 2.5".
  - `passed`: 1000 x 0.1 x alpha_max = 1.0 and 5.0 index units.
  - `passed`: factors 14, 3, 2 follow from 1.4/0.1, 0.3/0.1, 0.2/0.1.
  - `aggregation_ambiguity`: 09-X5 (the five panels and the 23-panel file).
  - `provenance_gap`: the cited-paper figures at :664-671 are not assessable here.
  - `unresolved_input_needed`: the unspent-budget share of the gap (09-X7) is an estimate from the chapter's own slope, not recomputed.
- **Most important to resolve.** 09-X1 and 09-X4, then 09-X7.
- **Minor checklist.** 09-X2, X3, X5, X6, X8, X9, X10.

## Risk / unsupported claims

- Statements about unread sources (:127-134, :199-203, :651-681) are not assessable here.
- The statement about the line route being slower per call at N = 2,500 (:749-754) rests on another chapter and was not checked.
- The convergence claim at 10x scale (:269) rests on @sec-scaling and was not checked.
