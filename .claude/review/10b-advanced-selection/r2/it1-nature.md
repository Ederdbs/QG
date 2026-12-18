# Nature-reviewer, bounded chapter review: 10b-advanced-selection (round 2, iteration 1)

Advisory only. A separate adjudicator rules on every finding. Nothing in the book or any other file was edited.

## Review setup

- **Input scope** One chapter, `book/10b-advanced-selection.qmd` (1980 lines), of a Quarto book on quantitative genetics (R package `hybdiv`).
- **Assessment boundary** CHAPTER, NOT MANUSCRIPT. The chapter's own case is judged. Other chapters are cited as context and not reviewed. "Nature fit" is not assessed and no editorial decision is implied.
- **Shared claim summary** Naming the structure of hybrid selection under a diversity budget (Gram form of `f`, modular plus submodular objective, partition-matroid cap, line collapse `theta = w'fL w`) buys (i) an O(L) swap and a swap-based local search that beats a warm-started DE at equal wall-clock, (ii) a valid Lagrangian bound that replaces an invalid construction, (iii) a rounding route, (iv) an exact outer-approximation oracle, (v) an `f`-free route at N = 10,000, with a method table and a six-step protocol.
- **Visible evidence base** The chapter and its executed chunks; `book/data/search_benchmark.csv`, `search_scaling.csv`, `search_exact_gap.csv`, `search_anytime.csv`; `R/12_search.R`, `R/03_de_select.R`, `book/scripts/regenerate.R` (anytime block). One simulated dataset per scale, three optimiser seeds (twenty for one live panel).
- **Missing materials affecting confidence** No real breeding dataset; no external optimiser run; no code execution of the chapter by the reviewers (the editor re-checked CSV arithmetic only); cited papers (Nemhauser, Fisher, Cevallos, Borodin) were not opened, so theorem hypotheses are unverified.

### Isolation and what did not run

- **Mutual blindness.** Each of the three reviewers ran as a separate subagent invocation with a fresh context. Each got only the same immutable packet (chapter path, data and source paths, criteria, skeleton, grounding rules) plus its own emphasis brief, and was forbidden from reading `.claude/` (round-1 reports, THREAD.md, other reports). The editor (this pass) had read the chapter before launching them and did not pass any concern to them. Blindness is therefore real between reviewers; it is NOT claimed between the editor's audit and the reviewers, because the audit was formed by the same agent that built the packet. Round-1 reports and THREAD.md were not read for forming any view. THREAD.md was grep-searched once for 10b mentions after the audit view was formed, only to check what earlier chapters establish (it confirms 09 carries a certified bound at N = 625 and that `07` already flagged `NP` against the DEoptim guidance).
- **Not run (missing `nature-shared`).** The installed copy has no `nature-shared/` directory, so `../nature-shared/core/consistency-sweep.md` (headline counts versus Methods, one metric at two precisions, superlatives contradicted by the paper's own table, overlapping error bars read as advantage, internal summaries disagreeing) and any shared scripts did NOT run. A manual consistency pass replaced them (see forensic audit). No script-based checks ran.
- **Emphasis briefs (fixed before launch).** R1 experimental design and statistical inference. R2 mathematical and algorithmic correctness. R3 significance, claim calibration, readability.

## Reviewer reports (frozen, condensed to their concern ledgers)

### Reviewer 1 (design and inference)

Overall. Structural and cost arguments are sound. Comparative performance claims hold only for one dataset per scale, and several table rows look like optimiser failure rather than a finding. Posture, promising with a sound core; read as "on this simulated dataset" until replicated.

- R1-M1 (Major, no block). Seeds are the replicate, so s.e. describe the optimiser. The "paired over seeds" differences (`bpair`, 24-27; 677-689; 816, 824) pair different algorithms by seed number, which couples nothing. No comparative sentence in 692-723 or the table at 1850-1888 generalises.
- R1-M2 (Major, BLOCKING for "local search beats DE"). DE returns plans below its own greedy seeds: production `de_hybrid` 1.446 and `de_lines` 1.336 against `greedy` 1.500; book uncapped `de_lines` 1.059 below every capped row (~1.11). A seeded DE should not fall below its best feasible seed, so the arm may be mis-configured (`NP` = 100, `itermax` = 300, one setting). Tempering gets an implementation-specific caveat (542-552), the DE does not. Resolution: assert DE never returns below its best feasible seed; rerun at 4 to 10 times the budget and with varied `NP`, F, CR, penalty.
- R1-M3 (Major). Capped rows: four mechanically different methods return identical plans to six digits (production 1.122328, alpha 0.0031048, Ne 101.266 in all seeds; book `tempering_cap` = `de_hybrid_cap` 1.109723 and `de_lines_cap` = `ocs_round_cap` 1.105585), seed sd exactly 0. This is the signature of searches sitting on the start plan. Only capped tempering (worst uncapped mode) was benchmarked; no cap sweep. The budget is slack, so the capped problem is a linear b-matching solvable exactly.
- R1-M4 (Major). Anytime figure mixes quantities: local-search `best` is the penalised objective, DE rows are plain `mean_index`; one run per arm; DE non-monotone (0.31 s 1.296, 0.58 s 1.270).
- R1-M5 (Major). "How far the heuristics really are" rests on one N = 36, n = 8 instance where the oracle is seeded with the heuristic, and a 1.7% gap to an unproven bound.
- R1-M6 (Major). Scaling: single timing per N, N and `n_sel` confounded, 1,600 to 3,600 jump unexplained.
- Minors R1-m1 to R1-m7: "tie" margin as convention, mixed B = 400/500 and 20/3 seeds, figure axis label and alt text, floor test is one seed, `evals` column mixes meanings, `f_GB` name, no exact duplicate rows found.

### Reviewer 2 (mathematical and algorithmic correctness)

Overall. Gram form, `sum psi = n tr(f_S) - n^2 theta_S`, line collapse, the gradient cut, the Lagrangian inequality and the DPP monotonicity argument all re-derived and hold. Weakness is what is claimed on top. Posture, supportive if certified.

- R2-M1 (Major, no block). `V(lambda)` is evaluated at a projected-gradient iterate, a primal lower estimate, so `ocs_bound()` can only err low. The stalling test `|V_2k - V_k| <= 1e-3 |V_k|` does not control the residual of a sublinear method and is applied to a minimum over a moving grid. Not converged at N = 10,000. A certified value is available from the same iterate by concavity (Frank-Wolfe gap: top-n gradient entries). Would become blocking if the residual is comparable to the quoted gaps.
- R2-M2 (Major). Guarantees are stated for another problem and hypotheses fail: theorems concern the penalised objective over a matroid intersection, the run is a budget-constrained maximisation filtered from an omega sweep; non-monotone, mean-zero index makes ratios arbitrary; p is not stated (cardinality plus two partition matroids is p = 3, ratio 1/4); `tr(f_S)` is a modular term the max-sum identification does not carry; `psi` is squared Euclidean but need not satisfy the triangle inequality for x in {0, 0.5, 1}.
- R2-M3 (Major). Certified optimality only at N = 36. The oracle dual at 625 IS a certificate (valid linear relaxation) yet is described as not one and as the weaker bound, while the uncertified Lagrangian value is called the tighter valid interval. No capped bound or exact capped optimum although the capped production problem has slack budget (b-matching).
- Minors R2-m1 to R2-m8: sign of submodularity statement (209-211), matroid justification and necessity-not-sufficiency of the feasibility condition (229-261), O(L) claim not tested by timings, refutation experiment confounded by 2,000-iteration under-convergence, `ocs_round` selection rule wording, three infeasible rows averaged, `gd_ref` Monte Carlo error not propagated, undefined theory vocabulary.

### Reviewer 3 (significance, calibration, readability)

Overall. Careful, self-critical tutorial; strongest on the bound correction and the finding that line encoding is slower per evaluation. Weakest at the step from evidence to advice. Posture, major revision of the practical layer.

- R3-M1 (Major). Decision table and protocol (1849-1935) rest on one dataset per scale, three seeds, an under-budgeted DE.
- R3-M2 (Major). Only package routes benchmarked; no comparison with established optimal contribution or mate-selection software; "serious competitor" (747-751) unplaced.
- R3-M3 (Major). Title "The bound was not a bound" (990) and callout (1176-1192) are broader than the evidence the chapter itself narrows to "a statement about finite grids" (1075-1089); the callout is changelog content.
- R3-M4 (Major). Readability: provenance block before any result (74-113), nested "Interpretation, and what limits it" hedging, closing paragraph (1937-1958); no plain decision summary.
- R3-M5 (Major). The "`sel_de_fast()` did not satisfy a floor" row rests on one instance, one seed, and an identical plan across floors and budgets that points to a setup problem; yet it feeds the table (1880-1884).
- Minors R3-m1 to R3-m8: revision-history prose (315-317, 533-535, 754, 762-765, 994-995, 1176-1192), uncited "ordinary size" (56-61), guarantee stated then disclaimed (295-309), cap-binding wording (1679-1685 versus 1745-1749), protocol step 6 has no worked check, exact-gap framing (1422-1440), undefined OPV acronym (739-742), anytime figure single run.

## Forensic consistency audit (separate editorial pass, after reports frozen)

Arithmetic and data checks run by the editor on the CSVs and chapter text. Not fed back to reviewers.

| Check | Status | Detail |
|---|---|---|
| Capped rows identical across mechanically different methods | **confirmed internal pattern** (cause unresolved) | `search_benchmark.csv`: `de_hybrid_cap` minus `tempering_cap` = 0 and `de_lines_cap` minus `ocs_round_cap` = 0 in all 3 seeds at both scales. Production also `de_hybrid_cap` = `tempering_cap` = `de_lines_cap` = `ocs_round_cap` = 1.122328 (alpha 0.0031048, Ne 101.266, max_line 4); `greedy_cap` 1.122523. Chapter asserts the equalities at 1704-1707 and reads them as route agreement. Class: suspected duplication or shared start plan; `unresolved_input_needed` (return a diagnostic of whether each search moved off its start). |
| Local search under cap below its own warm start source | **provenance gap** | Book: `tempering_cap` 1.10972 < `greedy_cap` 1.11220. `ls_warm_start` (`R/12_search.R:47-58`) sweeps 8 weights plus truncation while the benchmark greedy row uses a 20-value grid, so a lower start is plausible; chapter does not say so (cf. 436-440). |
| Infeasible rows averaged as feasible | **confirmed** | Rows with alpha > 0.01: production `tempering` seed 1 (0.01000054), seed 3 (0.01000044), `de_lines` seed 2 (0.01001139). Table loss % shown to 3 decimals (637, 1674) hides this. Magnitude tiny; direction of bias favours the violating arm. |
| DE below its own greedy seed | **confirmed** (cause unresolved) | Production `de_hybrid` 1.446, `de_lines` 1.336 < `greedy` 1.500 (aggregate recomputed). Book `de_lines` 1.059 < capped rows. Chapter notes DE is below greedy at 30,000 evaluations (109-113, 717-723), not that it falls below its own seeds. |
| Anytime figure quantity | **confirmed** | `regenerate.R:400-415` and `R/12_search.R:98-103, 229-234`: local-search trace `best` is the best penalised objective (`obj`), DE `best` is `mean_index`. Axis label `mean index (s.d.)`; caption (578) says index. Equal when the best plan is feasible, not at the start. |
| Oracle gap table versus benchmark | **provenance gap** | `search_exact_gap.csv` book 1% row: heuristic 1.52796 from a 60,000-move annealing run; benchmark seed-1 anneal at 30,000 moves is 1.53046 (higher with fewer moves). `gd_ref` B used by the oracle run is not stated in the caption (1392). |
| Oracle dual described as non-certificate | **confirmed internal tension** | 1384-1387 say the MILP objective is a valid upper bound at every iteration, 1368-1371 say only if solved to optimality, 1425-1430 say neither bound is a certificate. |
| `ocs_round` selection rule | **confirmed minor** | Text (1277-1279) says smallest feasible lambda; code picks `which.max(index)` among feasible rows (`R/12_search.R:489-490`). Same plan only if index is monotone in lambda over the rounded plans. |
| Scaling arithmetic | **passed** | 132.19/6.57 = 20.1, 168.75/17.91 = 9.4, 8·200²/2^20 = 0.305 MiB, f_GB 0.745 and 3.77 GiB, eval-cost asserts (40, 83, 77, 3) and (132, 169, 159, 4) agree with the CSV. |
| Capped production spread | **passed** | 1.122523 - 1.122328 = 0.000195, matches "0.0002". |
| Max-sum identity | **passed** | `sum_{i<j} psi = (n-1) tr - (sum f - tr) = n tr - n^2 theta` re-derived by hand. |
| DPP monotonicity argument | **passed** | Schur complement `1/(M^-1)_jj >= 1` when eigenvalues of M >= 1. |
| Bound certification flags | **passed** | `bound_certified` TRUE book, FALSE production; `gap_pct` NA where FALSE. |
| Duplicate rows | **passed** | No exact duplicate rows (R1). |
| Reviewer-reported triangle inequality failure for `psi` | **passed on verification** | For x = 0, 0.5, 1 at every locus: psi12 = psi23 = 0.5, psi13 = 2 (units of 1/m times 2), so psi13 > psi12 + psi23. Negative type holds, metric property does not. |
| nature-shared consistency sweep | **not run** | directory absent. |

## Cross-review synthesis (post-review; not shown to reviewers)

### Consensus strengths

Identities asserted in executed chunks; open retraction of the old bound; honest cost finding (line encoding slower per evaluation); refusal to report a gap against an unconverged bound at N = 10,000; 20-seed re-test replacing a 3-seed reading; replication unit stated. Raised independently by R1, R2 and R3.

### Findings (IDs 10b-X<n>)

Consensus means at least two frozen reports independently raised the same underlying concern. Audit-only findings are labelled.

**10b-X1. One dataset per scale and three optimiser seeds carry every comparison and the recommendation table.** Consensus (R1-M1, R3-M1; R2 limits). Major, Blocking No. Claim 692-723, 1850-1935. Evidence 74-88, `search_benchmark.csv` (`scale`, `seed`, `method`, `index`); the "paired over seeds" construction at 24-27, 677-689, 816-824 pairs different algorithms by seed number, so its s.e. and the `t` on 2 df are not a paired-design inference. Resolution: dataset-level replication (several simulation seeds per scale, optimiser seeds nested), or restate every comparative sentence and every table cell as "on this dataset" and drop the pairing language.

**10b-X2. The DE arm is not shown to be a fair comparator, so "local search beats DE" is unestablished.** Consensus (R1-M2 blocking, R3-M1). Blocking Yes for that claim only. Claim 692-723, 554-603. Evidence 100-113, 717-723; CSV: production `de_hybrid` 1.446 and `de_lines` 1.336 below `greedy` 1.500; `NP` = 100 below `10 x` dimension (60 at book, 200 at production); audit row "DE below its own greedy seed". Resolution: a chunk assertion that DE never returns below its best feasible seed; rerun both arms at an equal-seconds budget and at 4 to 10 times the DE budget, varying `NP`, F, CR and the penalty. If the assertion fails, report the DE arm as defective.

**10b-X3. The capped benchmark does not show agreement between independent optimisers; it shows identical plans.** Consensus (R1-M3, R2-M3d, R3-m4; audit confirms the pattern). Major, Blocking No. Claim "tie", "cap binds, budget does not", recommendation row for a cap (1679-1749, 1850-1888, 1773-1777, 1931-1932). Evidence CSV capped rows (identical to six digits, seed sd 0), 436-440 (cap handling said to rescue the search), 1925-1926 (only tempering benchmarked under a cap), `R/12_search.R:47-58` (warm start grid). Concern: step 5 of the protocol advises judging a plan "by agreement between independent methods" and 1773 reads the capped agreement as heuristics agreeing, but the four capped methods share a start or a decoder and the budget is slack (alpha 0.31% against 1%). Resolution: add `hill_cap` and `anneal_cap`; return a diagnostic of whether each search left its start; sweep the cap; and, because the capped problem with slack budget is a max-weight bipartite b-matching (totally unimodular), solve it exactly by LP or flow and report each route's gap to that optimum.

**10b-X4. "Valid Lagrangian bound" is computed from primal iterates and certified only by a stalling test.** Consensus (R2-M1; R1-M5 and R3-M3 touch it). Major, Blocking No (would become Yes if the residual is comparable to the quoted gaps of 1.5 to 11%). Claim 1098-1125, 1148-1174, 271-272 ("valid Lagrangian bound"), 1164. Evidence `R/12_search.R` `ocs_bound` (stall tolerance 1e-3), 1118-1121, 1755-1760; `bound_certified` FALSE at production. A rigorous value from the same iterate exists (concavity, Frank-Wolfe gap, top-n gradient entries, O(N log N) per lambda) and would also give a bound at N = 10,000. Resolution: report that certified value, or show the 2k/k trajectory and residual at N = 625 and 10,000, and until then qualify "valid" in the table cell and headings.

**10b-X5. The oracle's status is described inconsistently and "how far from optimal" is established only at N = 36.** Consensus (R1-M5, R2-M3, R3-m6). Major, Blocking No. Claim section title 1322, 1425-1440, 272. Evidence `search_exact_gap.csv` (3 tiny rows optimal, incumbent seeded with the heuristic, 2 book rows "time limit", 4 cuts, dual 1.642 and 1.700); 1368-1371 versus 1384-1387 versus 1428. Concern: the oracle dual is a valid relaxation bound after any number of cuts, so it is the certified one; the uncertified Lagrangian value is called the tighter valid interval; the 1.7% gap is to an unproven bound on one dataset. Resolution: describe the oracle dual as certified and the Lagrangian value as uncertified until X4 is resolved; add several tiny instances and one mid-size instance where the oracle completes; retitle or qualify line 272.

**10b-X6. Approximation guarantees are stated for a different problem and their hypotheses fail.** Single-reviewer (R2-M2, with R3-m3 on the lay reading). Major, Blocking No. Claim 177-180, 203-221, 269-273, 295-309. Evidence 303-308 (non-monotone, mean-zero index), 212-221 (`tr(f_S)` modular term), 297-298 ("cannot do worse than 1/(p+1)", p not stated; cardinality plus two partition matroids is p = 3). Editor check: `psi` is negative type but fails the triangle inequality for hybrid coding {0, 0.5, 1}; negative type alone may not be the hypothesis the cited PTAS needs (not verified, papers not opened). Resolution: state each theorem with its objective and constraint, give p, delete the unconditional sentence at 295-298 or say plainly that no guarantee applies to the runs, and restrict the PTAS remark to line-level homozygous parents where `psi` is a Hamming distance.

**10b-X7. The anytime figure compares different quantities from one run per arm.** Consensus-adjacent (R1-M4, R3-m8); audit confirms the quantity mismatch. Major (R1) or Minor (R3); editor suggests Minor in impact because the bias runs against the DE and the table at 696-706 carries the dispersion. Evidence 575-603, 578-579, `regenerate.R:400-415`, `R/12_search.R:98-103`. Resolution: trace the plain index of the best feasible plan, relabel the axis, show several seeds.

**10b-X8. The `sel_de_fast()` floor finding is one instance and may reflect setup, yet it feeds the method table.** Consensus (R3-M5, R1-m4). Major (R3) or Minor (R1). Evidence 870-990 (seed 7; identical plan across floors 20, 25, 30 and across 30,000 and 150,000 evaluations), 1880-1884. Resolution: diagnose the invariance (penalty slope, seeds), or demote the row to a documented observation.

**10b-X9. The refutation of the old bound is confounded by under-convergence and the section title overstates it.** Consensus (R3-M3, R2-m4). Minor-to-Major. Evidence 1010-1096, 1075-1089, 990, 1176-1192. The theory (a point strictly inside the budget does not bound a plan that spends it) is correct; the 2,000-iteration experiment mixes grid and convergence effects. Resolution: repeat the first table at `ocs_bound()`'s converged iteration count or say it is consistent with, not a demonstration of, the theory; retitle.

**10b-X10. No external comparator and no real data.** Single-reviewer (R3-M2). Major per R3; editor view, Minor for a package-internal book chapter provided the scope is stated. Evidence 728-751, `method` column of `search_benchmark.csv`. Resolution: state the scope as an internal comparison of package routes, or run one established optimal-contribution or mate-selection tool on the book instance.

**10b-X11. Reader-facing prose carries revision history and review process.** Consensus-adjacent (R3-m1, R3-M3, R3-M4). Minor. Evidence 315-317 ("Nothing consumed them", "does not run one"), 533-535 ("an earlier version of this chapter read"), 754 ("wired up at last"), 762-765, 994-995, 1176-1192 (callout about another chapter's number). Resolution: rewrite in present tense and delete the callout or reduce to a cross-reference.

**10b-X12. Readability for a breeder.** Consensus (R2-m8, R3-M4). Minor-to-Major. Evidence 74-113 (scale names and provenance before any result), repeated "Result / Interpretation, and what limits it", undefined matroid, negative type, outer approximation. Resolution: a short decision summary near the start with an evidence level per decision; one plain sentence per theory term.

**10b-X13. Infeasible runs are averaged with feasible ones.** Audit-confirmed, R2-m6. Minor. Evidence CSV rows (production `tempering` seeds 1 and 3, `de_lines` seed 2); tables 622 and 1667 show loss % to three decimals. Resolution: flag or count only within a stated tolerance.

**10b-X14. Scaling timings and complexity claims.** Consensus (R1-M6, R2-m3). Minor. Evidence `search_scaling.csv` (one timing per N; `n_sel` = 2% of N; 5x jump 1,600 to 3,600 coincides with n_sel 32 to 72), 323-324, 1531-1535, 1488. The conclusion swap versus decode is robust (3 to 4 us against 60 to 170 us). Resolution: repeats and spread; decouple N and `n_sel`, or state the timings do not discriminate O(L) from constant at these sizes.

**10b-X15. Local wording and provenance items.** Minor, single-source. (a) 209-211 term "submodular" for `sum f_ij` (supermodular; its negative is submodular) (R2-m1). (b) 229-261 partition matroid reason and necessity only of `n <= L k_max` (R2-m2). (c) 1277-1279 versus code `which.max` (R2-m5, audit). (d) Oracle table caption does not state `gd_ref` B and the 60,000-move run is below the 30,000-move seed-1 benchmark row (audit). (e) `gd_ref` Monte Carlo error not propagated (R2-m7; 1258-1272). (f) mixed B = 400/500 and 20/3 seeds (R1-m2). (g) `evals` column mixes meanings (R1-m5). (h) 56-61 "ordinary size" uncited (R3-m2). (i) 739-742 OPV acronym undefined (R3-m7). (j) protocol step 6 has no worked check (R3-m5).

### Where emphasis differs

R1 treats the DE arm as potentially defective and blocking; R3 treats it as an under-budget caveat the chapter already states; R2 does not challenge the comparison. R2 alone found the mathematical overreach (X6) and the oracle-certificate inversion (part of X5). R3 alone raised external positioning (X10) and the readability and changelog findings; R1 alone found the anytime quantity mismatch (confirmed by the audit). R1 and R2 independently saw that the capped problem is exactly solvable. R3 reads the chapter's hedging as nearly exhaustive and rates its claims largely supported as worded; R1 and R2 rate several headline sentences (272, 295-298, 1425) as stronger than the supporting text.

### Broad-interest and significance readout

Field-local but useful for hybrid programmes at 10^3 to 10^4 candidates; the bound correction and the outer-approximation oracle transfer to other diversity-constrained subset-selection problems if the bound is certified. Not supported yet for a general method ranking.

### Most important issues to resolve

1. X2, the DE comparator (the only Blocking Yes).
2. X3, exact capped optimum and a non-degenerate capped benchmark.
3. X4 and X5, a certified bound and a consistent description of the oracle.
4. X1 and X6, calibration of the generalisation and guarantee claims.

### Risk and unsupported claims

- "Local search beats DE" as a statement about the methods rather than these configurations (X1, X2).
- Capped routes "tie" or "agree" as evidence of near-optimality (X3).
- "Valid bound" and the quoted gaps as certified (X4); no gap at N = 10,000.
- "How far the heuristics really are" beyond N = 36 (X5).
- Approximation guarantees as applying to the runs (X6).
- Floor behaviour of `sel_de_fast()` as a property of the route (X8).
- Not assessable from the supplied material: behaviour on real breeding data, other simulated datasets, external software, cited theorems' exact hypotheses, and the chapter's code at execution (reviewers did not run it).
