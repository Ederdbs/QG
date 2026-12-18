# 10b-advanced-selection -- round 2, iteration 1, academic-paper-reviewer panel (methodology focus)

Target: `book/10b-advanced-selection.qmd` (1,980 lines). Mode: `methodology-focus`. Findings are advisory; a separate adjudicator rules on each. IDs are `10b-P<n>`. All line numbers refer to the chapter file unless another path is given.

## Assessment boundary

**Chapter, not manuscript.** This is a bounded review of one chapter of a book, not a journal submission. It does not assess journal fit, novelty against the field, the book's overall argument or other chapters. Earlier chapters are taken as established only where `.claude/review/THREAD.md` records them. I used THREAD.md only through a `grep` for "10b". That showed three lines, one on the preface's identity-checking statement and two on the "candidate pool" term. None of them bears on methodology, and I did not use them. I did not read the round-1 reports in `.claude/review/10b-advanced-selection/` before forming this view.

**What was examined.** The chapter prose and its R chunks. The frozen render, `book/_freeze/10b-advanced-selection/execute-results/html.json`, for printed numbers. `book/data/search_exact_gap.csv`. The relevant parts of `book/scripts/regenerate.R` (lines 396-450), `R/12_search.R` (`ls_warm_start`, lines 47-58) and `R/03_de_select.R` (lines 344-363).

**What was not examined.** I ran no R code and re-ran no benchmark. Every number below is read from the frozen render or the CSVs. Where a finding needs a run to settle, it says so.

## Checks that did not run (installed copy lacks `shared/` and `scripts/`)

The installed skill has `agents/`, `references/`, `templates/` and `examples/`. It has no `shared/` and no `scripts/`. These are therefore NOT RUN:

- **Contract and sprint machinery.** `shared/contracts/reviewer/methodology_focus.json`, the two-call Phase 1 (paper-content-blind) and Phase 2 (paper-visible) orchestration, and the schema and provenance validators. This review is a single-agent pass whose seats are role-separated, not independently executed. Role separation is not a claim of independent error processes.
- **Routing core and cross-model track.** `shared/references/routing_core.md`, `intent_clarification_protocol.md` and `cross_model_verification.md` (the cross-model Reviewer 2 track was therefore not active), and `ground_truth_isolation_pattern.md`. Routing was explicit-intent by the caller's instruction.
- **Checker scripts.** Provenance and card validators, the reviewer-calibration replay, and the statistical-reporting linter under `scripts/`. The statistical-reporting standard in `references/statistical_reporting_standards.md` was applied by reading, not by tool.
- **Calibration state.** The review is `NOT_CALIBRATED`. Severity labels are the panel's judgement and carry no measured error rate.
- **Phase 0 panel-card confirmation.** Skipped on the caller's instruction ("panel-card confirmation skipped for the round"). The Coverage section and the five seat cards are recorded below as asked.

## Coverage

| Area | Covered | Depth |
|---|---|---|
| Structural claims (Gram form, submodular plus modular, partition matroid, approximation guarantees) | lines 139-310 | Reasoned from the text and re-derived by hand. Identities checked by hand. |
| Swap-based local search, driver description, 20-seed mode comparison | lines 311-553 | Design and inference read in full. Frozen numbers inspected. |
| Local search against differential evolution (DE), anytime figure, benchmark tables | lines 554-723 | Read in full. Frozen numbers inspected. |
| `sel_de_fast()` restrictions, floor experiment | lines 754-988 | Read in full. Frozen numbers inspected. |
| Bound section, `ocs_bound()`, rounding | lines 990-1320 | Read in full. The mathematics of the Lagrangian bound re-derived. |
| Exact oracle | lines 1322-1460 | Read in full. CSV inspected. |
| Scaling study, `f`-free routes, production head-to-head | lines 1462-1777 | Read in full. `regenerate.R` timing code inspected. |
| Multi-objective, "what not to reach for", method table, protocol | lines 1779-1973 | Read. Arguments assessed. |
| Not covered | bibliography accuracy of `@borodin2017`, `@cevallos2016`, `@fisher1978` and the other cited sources (a refcheck job), prose style and layout, the package source beyond the three excerpts, and the downloadable script | |

## Seat cards

The canonical `methodology-focus` contract is a two-seat panel, the Journal-Fit Reviewer plus Methodology. The caller asked for all five cards. The three extra seats below are therefore run for card completeness only, at the depth stated on each card.

**Seat 1 -- Journal-Fit Reviewer (internal `eic`).**
- Configuration: an editor of a quantitative-breeding methods outlet.
- Focus: whether the chapter's claims are proportional to its evidence, and whether the headline contribution is clear.
- Recommendation: Minor Revision, confidence 4.
- Reading: the chapter is unusually self-hedged. Almost every result carries a "what limits it" paragraph. What remains are claims that are stated more generally than one dataset and three optimiser seeds support. These are carried by P2, P3, P4 and P8.

**Seat 2 -- Reviewer 1 (Methodology), the primary seat.**
- Configuration: an optimisation and statistics reviewer.
- Focus: validity of the bound, of the benchmark design, and of the inferences drawn from replicates.
- Recommendation: Major Revision on three analyses (P1, P2, P3), Minor on the remainder, confidence 4.
- Reading: the bound is conceptually correct and carries the right warnings, but it is not certified. The benchmark's unit of replication is the optimiser seed on a single dataset, while the recommendations are phrased for practice. The capped production result may be uninformative about search quality.

**Seat 3 -- Reviewer 2 (Domain: quantitative genetics and OCS).**
- Configuration: a breeding-programme scientist.
- Focus: whether the genetic setup is sound.
- Recommendation: Accept the setup, confidence 3 (reduced depth).
- Reading: the setup is sound. The Gram form of `f` and the line collapse are used correctly. The diversity budget is defined against a resampled `gd_ref` (P5). Pool balance cannot bind, and that is shown rather than asserted (lines 849-868). No genetics-level error found. The tie between greedy and the local searches under a cap (P3) is the point breeders would most want certified.

**Seat 4 -- Reviewer 3 (Perspective).**
- Configuration: an operations-research reader.
- Focus: whether named structure and approximation theory are used honestly.
- Recommendation: Minor Revision, confidence 3 (reduced depth).
- Reading: the structure section is disciplined about hypotheses for the greedy guarantee but not for the rest of the approximation theory (P10). The capped problem with a slack budget is a bipartite b-matching, which has an exact solution. That is the strongest "named structure" payoff and is not used (P3).

**Seat 5 -- Devil's Advocate.**
- Fixed seat, no configuration card.
- Strongest counter-argument: the chapter's own data show the DE arm returning below plain greedy at production scale (P4). They show the capped routes identical across seeds (P3). They show the one route with a floor argument failing to improve on its seeds (P6). Together these suggest the head-to-head partly measures how badly the stochastic arms were run, not how the methods compare. "Local search beats DE" is defended only as "at these budgets, on this dataset", and the method table (lines 1851-1888) and protocol (lines 1891-1935) read as general advice.
- So-what test: the practical advice (run `sel_greedy` first, then a local search, then read `converged`) survives. The ranking claims among schedules, encodings and capped routes do not yet.

## Findings

Severity is advisory: Major means a claim the chapter prints is not yet supported; Moderate means a conclusion is stated more strongly than its evidence; Minor means wording or a cheap check.

### 10b-P1 (Major) -- The Lagrangian bound is called "valid" but is not certified; a certificate is available

- **Where.** Lines 1113-1120 (`converged` is "a stalling criterion ... not a certificate"), lines 1171-1174 (use as a stopping rule), lines 1185-1186 ("a quantity is only a bound if a feasible solution can never exceed it"), lines 1755-1760 (production-scale non-convergence), and the caption at line 1765, which names the column `bound_certified`.
- **Issue.** The chapter's thesis is that a bound must be a bound. Yet every number it quotes as a bound is `min_lambda [V_hat(lambda) + lambda * theta_max]`, with `V_hat` the value of an iterate of projected gradient ascent. The chapter correctly states that an under-converged iterate makes the bound too small (lines 1759-1760). A 0.1% relative-stall test on doubling cannot rule that out. The chapter says so, but still calls the book-scale gap an "upper limit" (line 1173) and the "most that further search can gain" (line 1172). At production scale the same failure is observed (line 1755). That is direct evidence the stall test does not bound the error at the scale it is needed.
- **Why a certificate exists.** Per `lambda` the relaxation is a concave maximisation over the simplex, `h(c) = c'u - lambda c'fc`. For any feasible iterate `c` with gradient `g = u - 2 lambda f c`, concavity gives `V(lambda) <= h(c) + max_i g_i - g'c` (the Frank-Wolfe duality gap). That bound is valid whether or not the iteration has converged, and `f c` is available through `fL` in `O(N L)` (see `R/03_de_select.R:344-363`). Taking `min` over `lambda` of this certified upper value gives a bound that is valid by construction. The stall criterion then only controls tightness.
- **Consequence.** With the certificate, the production-scale bound (1.8378, flagged FALSE in the frozen table) would become usable. The chapter currently reports no gap at that scale (lines 1771-1777), which is the largest gap in its evidence. The column name `bound_certified` also overstates the check. Rename it or add the certificate.
- **Check to settle.** Report `V_hat` and the Frank-Wolfe upper value for the 1% budget at book scale. If they agree to the third decimal, the chapter's numbers stand and gain a certificate.

### 10b-P2 (Major) -- Every ranking rests on one simulated dataset per scale; the recommendations are stated for practice

- **Where.** Lines 74-88 (replication is the optimiser seed, 1 to 3, on one dataset), and the recommendation surfaces at lines 1851-1888 (method table) and 1891-1935 (protocol: "Take the simplest one", lines 1924-1926).
- **Issue.** The chapter says plainly that a standard error over three seeds "is a statement about the optimiser, not about the dataset" (lines 87-88). That limit is then not carried into the method table and the protocol. The 20-seed hill-against-anneal comparison (lines 454-552) is more careful, but it is still one dataset. The paired differences it resolves (about 0.9 thousandths, standard error about 1.1 to 1.4, frozen table) are in a regime where dataset-to-dataset variation is the unknown.
- **Fix that is affordable.** The live book-scale instance builds in seconds. Re-running greedy, hill, anneal and the cap variants over, say, 10 simulated datasets would give the dataset replication the claims need. Production can stay at one dataset, labelled as such. Without that, the method table should be phrased "on the dataset used here".

### 10b-P3 (Major) -- The capped production "tie" may say nothing about search quality; an exact capped bound is available

- **Where.** Lines 1679-1777; the test at lines 1690-1707; the method table at lines 1862-1873; the protocol at lines 1908-1914 and 1925-1926.
- **Issue 1: identical across seeds.** All five capped routes have a seed standard deviation of 0 at both scales (asserted at lines 1693-1696). The chapter reads this as "not seed noise". It is also what a stochastic optimiser that never leaves its warm start produces, or one that always reaches the same optimum. The two cases cannot be told apart from this data, and the chapter's inference ("the routes differ in cost, not in index") is stated as if only the second were possible.
- **Issue 2: the only capped local search is tempering.** Line 1925-1926 notes that tempering is the only mode benchmarked under a cap. The chapter's own 20-seed study shows tempering below both other modes in every seed (lines 531-535), and at production scale uncapped it is also far below (frozen table: hill 1.816, anneal 1.814, tempering 1.689). So the capped rows test the weakest schedule, and the statement that capped local search "ties" with greedy is about that schedule.
- **Issue 3: the cap-only problem is exactly solvable.** At production scale the capped plans have realised loss far inside the 1% budget (greedy_cap 0.317%, frozen). With the diversity budget slack, the capped problem reduces to maximising the sum of indices subject to cardinality and a per-line cap in each pool. That is a bipartite b-matching, a totally unimodular LP that HiGHS solves exactly in seconds. Dropping the diversity constraint is a valid relaxation of the capped problem, so its optimum is a certified upper bound on every capped row. That bound would say whether the 1.123-ish tie is optimal or merely common. It would also remove the "no bound at production scale" position for the capped case.
- **Check to settle.** Solve the b-matching LP at both scales and report each capped row's gap to it. Add `hill_cap` and `anneal_cap` to the capped comparison.

### 10b-P4 (Moderate) -- The DE arm returns below its own greedy warm start at production; the head-to-head is then partly about an under-run DE

- **Where.** Lines 100-113, 692-723, 1667-1675; frozen production table: `de_hybrid` 1.446, `de_lines` 1.336, `greedy` 1.500, `hill` 1.816.
- **Issue.** The project's design is that `sel_de` is seeded with greedy plans and "NULL never means cold" (project instructions). A seeded DE that returns below the best greedy row needs an explanation. Candidates: the seed grid differs from the benchmark greedy grid, the decode/round-trip loses plans, or the penalty re-ranks them. I could not check the benchmark seeds without running code. The chapter already notes that `sel_de` is below the fine greedy plan at 30,000 evaluations at book scale (lines 109-113, 717-723). It does not say that at production the DE is below the 20-value greedy row it is presumably seeded with.
- **Consequence.** The hill-minus-DE difference at production (about 0.37 index units) is mostly a measurement of the DE at a budget where it has not yet recovered its own seeds. The text reads it as a comparison of whole algorithms (lines 708-716). The qualifier is present but the size of the difference invites a stronger reading.
- **Check to settle.** Report the DE's best seed index before and after the run, and the DE at a budget at which it recovers its seeds.

### 10b-P5 (Moderate) -- Monte Carlo error in `gd_ref` is the same size as the differences being argued, and live and cached `gd_ref` are mixed

- **Where.** Lines 652-655 (`g_fine`, live `gd_ref` with B = 400, set against the cached leader, B = 500); lines 1259-1272 and the frozen reconcile table (bound 1.55324 against 1.55432; plan identical); lines 1874-1879 (cached local-search means against a live greedy value); the tie margin at line 1698; the paired hill-anneal differences at lines 526-530.
- **Issue.** The budget is relative to a resampled reference. Changing B from 400 to 500 moved the bound by 0.0011 (frozen reconcile table). That is about the size of the tie margin (0.001, line 1698) and of the hill-anneal differences (0.0009, standard error 1.1 to 1.4 thousandths). The chapter notes the difference ("two draws of the same reference, not two results", line 1265) but does not give the Monte Carlo standard error of `gd_ref`. Line 618 asserts the live and cached greedy plans agree (the 20-value grid), which is the one check that the two references give the same plan. No such check backs `g_fine` against the cached leader (line 654) or the cached local-search means against `g_fine` (lines 1874-1879).
- **Fix.** Use one `gd_ref` object for every comparison within a table, and print its standard error. Say that all feasibility statements are conditional on it.

### 10b-P6 (Moderate) -- The `sel_de_fast()` floor result is one run, with an undiagnosed mechanism, and it feeds a recommendation

- **Where.** Lines 920-926, 954-988, 1880-1884.
- **Issue.** All four runs return the identical plan and index (asserted at line 889; frozen index identical, floor 30 missed). Identical output across three floors and a 5x iteration count suggests the DE returned one of its eight seeds and never improved on it. The chapter correctly shows that a greedy plan scores better on the DE's own penalised objective (frozen: 0.8147 against 0.3913), so this is a search failure, not a penalty optimum. It then concludes that the route "accepts a floor, it did not satisfy one" and puts that in the method table. The failure may reflect the encoding (a decoder that ranks on index gives the line weights little purchase on `N_e,par`), the penalty weight, or a defect. It is one seed, one dataset.
- **Check to settle.** Report whether the returned member equals one of the seeds, run several seeds, and vary the penalty. If the failure is general, say so as a property of the route. If it is a defect, it is a bug report, not a finding.

### 10b-P7 (Moderate) -- The tiny-instance oracle check has no stated power to discriminate

- **Where.** Lines 1416-1419, 1432-1436; `book/data/search_exact_gap.csv` (tiny: N = 36, n = 8, gap about 2e-14 at all three budgets).
- **Issue.** The chapter concludes the local search "is not leaving anything on the table", which is "evidence that the move and the objective are right at that size". At N = 36 and n = 8 there are about 3.0e7 subsets, and the incumbent was seeded with the local-search plan. Nothing says a weaker method (plain greedy, truncation, or the 30,000-evaluation DE) would not match the optimum on this instance. If they also match, the check cannot separate a correct move from a trivial problem. The chapter's own statement of the limit (lines 1435-1436) is right; the first half of the sentence is stronger than it can be.
- **Fix.** Report greedy and DE gaps on the same tiny instance, and add a second tiny instance with a cap. A cap is where the partition-matroid structure matters.

### 10b-P8 (Moderate) -- "Lazy greedy is worthless" is untested and sits uneasily with the production greedy cost

- **Where.** Lines 280-293 (claim); lines 659-667 and the frozen production table (greedy 0.221 s against hill 0.341 s at N = 10,000).
- **Issue.** The argument is that `sel_greedy()` carries a running vector of coancestry sums, so each gain is `O(1)`. Maintaining that vector costs an `O(N)` update per added hybrid, so a sweep is `O(nN)` per weight, repeated over the grid. Lazy evaluation computes a gain on demand in `O(|S|)` and re-evaluates only a few top candidates. At N = 10,000 and n = 200 that is plausibly a large saving, and the greedy sweep is not cheap at that scale (about two-thirds of the cost of the whole local search, frozen). The chapter itself says (lines 662-667) that the economy of greedy is a book-scale property. "Saves nothing" (line 293) is not measured. The claim may well hold at book scale and not at production.
- **Fix.** Either time a lazy variant at N = 10,000, or restrict the sentence to the book scale.

### 10b-P9 (Minor) -- The per-evaluation cost comparison is asymmetric in operationalisation and carries no dispersion

- **Where.** Lines 352-378 (table label at line 367), 1464-1535; `book/scripts/regenerate.R:439-449`.
- **Issue.** The row label reads "hybrid encoding, `mean(f[idx, idx])`". The timed object is `make_fitness()`, the full penalised fitness. The line row is the full `make_fitness_fast()` fitness, so the comparison is like for like, but the label describes something else. Each cell is one timing on one random vector, at one `N` built from a different simulated dataset (`regenerate.R:436-438`), with no repeat dispersion. The 4x jump between N = 1,600 and 3,600 (asserted at line 1488) suggests memory-hierarchy effects on that machine. The line-against-hybrid ordering is robust at N = 3,600 (83 us against 40 us) but is a 28% difference at N = 10,000 (169 us against 132 us). The wording "slower" (line 374) is safe at the first and weak at the second.
- **Fix.** Correct the label, and report the repeat dispersion of the timings.

### 10b-P10 (Minor) -- Hypotheses of the approximation results are not carried through to where they are cited

- **Where.** Lines 203-221 (max-sum identification), 178-180, 272, 296-309, 260-261.
- **Issue.** (a) The identity (eq-advanced-maxsum, line 212) gives max-sum diversification only after `-n tr(f_S)` and the index term are absorbed into a modular quality `q_i = n*omega*u_i - n*f_ii`. The diagonal `f_ii` varies across hybrids because the marker coding has heterozygous values (0.5), so this quality can be negative. The chapter says so for the greedy guarantee (lines 300-306) but not for the max-sum framing or the PTAS. (b) The PTAS cited at line 272 is for a single matroid, while the problem has `p = 3` (cardinality plus one partition matroid per pool, lines 297-298). The `1/(p+1)` guarantee is then 1/4, against measured gaps of 1.7% to 4% (frozen table), which is vacuous. The chapter rates its worth "small" (line 272), which is the right call. (c) Line 260-261 ("the one class of constraint discrete optimisation handles best") overstates: an intersection of three matroids is NP-hard in general. None of this changes a result.

### 10b-P11 (Minor) -- The experiment that "showed" the old construction invalid is confounded with under-convergence

- **Where.** Lines 1010-1036, 1038-1046, 1075-1089 (the chapter notes "not tested for convergence", line 1089).
- **Issue.** The relaxation points use 2,000 iterations without a convergence test. An under-converged iterate can have a lower or higher index than the converged one (the penalised objective rises monotonically, but the index component need not). So "`old_bound` below `feasible_plan` at all four budgets" is not by itself a clean demonstration. The analytic argument (tangent above the point, lines 1003-1007) does establish the invalidity and the bisection table is consistent with it. The title "The bound was not a bound" stands on the argument, not on the four-row table.
- **Fix.** Re-run the four rows with doubling to convergence, or present the table as an illustration of the argument.

### 10b-P12 (Minor) -- A p-value on 2 degrees of freedom adds precision the design does not support

- **Where.** Lines 820-840 (t on 2 degrees of freedom, two-sided p), 1969-1970 ("which three seeds resolve").
- **Issue.** The three replicates are optimiser seeds on one dataset. A t test treats them as a sample from a population of runs of this optimiser on this dataset. It says nothing about datasets, and with 2 degrees of freedom its tail is very heavy. The chapter disclaims the dataset reading (lines 829-830), but printing a p-value invites the reading anyway. Report the three paired differences and say that a difference is or is not larger than their spread.

## Points checked and found sound

- The Gram identity and positive semi-definiteness check (lines 155-172), the submatrix-sum identity (lines 187-201), and the max-sum identity as an algebraic identity (asserted lines 193-197). I also re-derived `sum_{i<j} psi_ij = n tr(f_S) - n^2 theta_S` by hand.
- Pool balance cannot bind (lines 849-868). The argument is structural and is asserted.
- Weak duality and the translation of the budget to `theta_max = 1 - gd_ref(1 - alpha_max)` (lines 1110-1111, 1354-1357), consistent across chunks.
- The outer-approximation loop's logic (lines 1333-1371): the tangent is a valid under-estimator for a convex quadratic, and the dual bound is read from the right field. Finite termination holds for binary `x`.
- The determinantal-process argument (lines 1816-1832): monotone, non-negative, submodular, and the `1 - 1/e` guarantee is correctly attributed to that objective, not to `theta`.
- The step-size monotonicity premise behind "the value rises with iterations" (line 1114): the step `1/(2 lambda max row sum)` is at most `1/L` for the smoothness constant, because `f` is non-negative symmetric (Gershgorin).

## Overall (advisory)

The chapter is carefully hedged and its internal checks (the `stopifnot` chunks tied to printed numbers) are good practice. The three items that would most change what a reader can rely on are P1 (certify the bound), P3 (an exact capped bound, plus capped hill and anneal) and P2 (dataset replication at book scale). P4 to P8 are conclusions stated more strongly than their evidence. P9 to P12 are cheap clarifications.

Seat-level recommendations are recorded on the cards. This is a chapter-level assessment only, not a manuscript decision.
