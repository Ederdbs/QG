# 10b-advanced-selection -- continuity report, round 2, iteration 1 (chapter mode, read-only)

Chapter: `book/10b-advanced-selection.qmd` (1981 lines, round-2 working tree, uncommitted). Read against: `.claude/review/THREAD.md` (entries `09` rewritten at the
round-2 close, `10` rewritten at the round-2 close and no longer PROVISIONAL, `10b` round 1), `book/09-optimal-contributions.qmd` (relevant sections),
`book/10-combinatorial-selection.qmd` (2209 lines; sections read: 940-1135, 1340-1380, 1560-1630, 1740-1760, 1926-2209), `book/90-notation.qmd`, `book/_quarto.yml`,
the round-1 `it1-continuity.md` of 10b and the Owed lines of 10's `r2/it1-response.md`, `it2-verdict.md`, `it3-verdict.md`. Nothing in the book or in THREAD.md was edited.
Checks applied: 1, 2, 3, 4, 5 (for 10b's labels), 6, 7, 8. Owners: THIS = 10b; EARLIER-NOW = an earlier chapter to be fixed now; LATER = Owed to a later chapter.
Verifications run here (installed package, book ctx, simulation seed 1): `sel_truncation_cap(ctx, 60, cap = 5)` -> index 1.105585, N_e,par 25.714, max line 5
(compare 10b:920-925); `ocs_relaxation()` on the 12-value / 2000-iteration grid of 10b:1013 -> last point inside the 1% budget lambda 81.11, alpha 0.82%, index 1.4879
(compare 09's grid point, lambda 100, alpha 0.344%, index 1.3473, 16 values, 8000 iterations); `search_benchmark.csv` bound at the benchmark book scale 1.554323
(`bound_certified` TRUE), production 1.837780 (FALSE). No Quarto render was run.

## Opening and promises (checks 6, 7)

- Opening (10b:50-54): "@sec-combinatorial stops at a warm-started differential evolution ... if the problem is a black box". That is no longer what 10 does: 10 now ends with a
  60/500/5,000-value comparator section, a frontier, a strategy table and a summary that sends the reader to the local search before the DE (10:2120, 2163, 2171-2200).
  The opening does not carry 10's result (the DE's reversal of greedy does not survive a dense sweep) nor say that 10's strategy row hands over to this chapter. See 10b-C23.
- Promises made TO 10b and kept: 10:1621 ("taken up in @sec-advanced, which builds the local search on the O(L) swap ... and measures it against the DE at equal wall-clock":
  10b:554-723); 10:1132 ("@sec-advanced measures it": the paired encodings, 10b:754-840, which also cites 10's table); 10:843 and 10:1104 (identity "p = 0 is capped truncation": chunk
  `zero-weight-decode`, 10b:787-796); 10:1124 and 10:1547 (@sec-scaling: per-evaluation table 10b:355-372 and 1464-1500, no gap at N = 10,000, 10b:1751-1777); 10:1750-1752 ("the
  vertical distance to the bound is what @sec-advanced spends its effort on": the local search); 09:267 (@sec-bound shows the old construction falling below a feasible plan:
  10b:990-1090); 09:292 and 09:453 (@sec-scaling, N = 10,000 not converged: 10b:1751-1777); 03:660-661 (@sec-bound, @sec-oa, kept).
- Promise made to 10b and kept only in substance: 09:513-515, "how much of [the unspent budget and the remainder] it does recover is the subject of @sec-advanced". See 10b-C28.
- Promise made to 10b and NOT yet kept: 09's declaration that what is certified at N = 10,000 belongs to 10b's scaling section (THREAD 09 entry, Owed `10`, `10b`). See 10b-C29.
- Promises 10b makes, all kept: 10b:404 and 1543 (@sec-ffree), 10b:917 (the 2n/L diagnosis, 10b:1745-1749), 10b:1514 (the 200 dimensions of @sec-notreach, 10b:1813), 10b:1528
  (@sec-advanced-headtohead: bound not converged, 10b:1751-1760).
- Forward pointers to later chapters: @sec-mating (10b:94, an aside) and @sec-case-study (10b:1935) are not marked as later (10b-C32). No dependence of a result on a later chapter.

## Findings

### 10b-C20 (H) -- owner THIS -- `10b:758-759`: "with every restriction slack in the N-key arm" against 10's reading of the same cached run
`10b:758-759`: 10 "finds the line encoding far ahead at an equal budget, with every restriction slack in the $N$-key arm". 10 (the owner of the cached run) says
the diversity and N_e,par restrictions are slack, "the cap is not slack in every seed" (10:954-957, reached and not exceeded in 2 of 3 seeds, the largest use printed there), and
the fourth restriction (pool balance) is 0 identically for every A x B plan (10:872-894 in the THREAD entry; 10b itself shows this at 10b:860-865). The blockquote at 10:1126-1130
says "the diversity and N_e,par restrictions slack in the former and the cap reached in [2] of the three seeds". 10b repeats the wording of 07's Finding 4, which 10 lists as
owed to 07 (10 entry, Owed `07` (a)). Same run, two readings; the one in 10b is the one 10 retired. Change 10b (and 07, LATER, already owed).

### 10b-C21 (M) -- owner THIS -- Owed from 10: "`sel_de()` needs a larger evaluation budget to pass the greedy plan" is true only against the 60-value sweep -- STILL OWED
Places: `10b:109-113` ("above the best fine greedy plan there at the 1% budget"), `10b:716-723` ("below the best fine greedy plan (g_fine) ... above it at four times that budget and at
its printed default"), `10b:1874-1878` (strategy row: "against ... the best feasible plan of the 60-value greedy grid ... `sel_de()` needs a larger evaluation budget to pass the
greedy plan (@sec-combinatorial-budget); the local search was not compared with it there"). Each is true as written (the comparator is "fine" or "60-value"), and 10b:652-653 defines
"fine" as the 60-value grid. What is missing is what 10 found after the reversal: against the 500-value sweep the DE at 600,000 evaluations ties (-9.8e-6, 5 of 10 seeds above) and against the
5,000-value sweep (1.5177) the DE is below at every budget run (10:2171-2200 summary; 10:2117-2123 table row; 10:1754 `sec-combinatorial-grid`). 10b never cites @sec-combinatorial-grid
(0 occurrences; it cites @sec-combinatorial-budget three times). The last clause of 10b:1878 ("was not compared with it there") has no clear antecedent: 10 says the local search was not
compared with the 500- or 5,000-value sweeps (10:1374-1376), and that is the sentence the cell needs. Change 10b: name the comparator and its density at the three places, cite
@sec-combinatorial-grid, and say that the DE-above-greedy reading does not survive a denser sweep. The remaining three line numbers of the Owed note (10b:315-316, 722-745, 1515, 1860)
are 10b-C22, C23, C24, C25.

### 10b-C22 (M) -- owner THIS (and 10 by a pointer already present) -- the strategy rows of the two chapters recommend different first steps for "a budget the omega grid steps over"
Direction 10 -> 10b is settled: 10's row "A budget the omega grid steps over" (10:2103-2125) says "a denser `sel_greedy()` sweep first (5,000 values, 1.518 in 1.5 s) ... then try
`sel_local_search()` (@sec-localsearch, @sec-advanced-lsvsde) before the DE", step 5 (10:2157-2166) says the same, and 10:1367-1376 quotes the file's local-search numbers with the caveat.
Direction 10b -> 10 is not: the 10b row (10b:1855, 1874-1879) goes straight to `sel_local_search()` and compares its 1.527 / 1.526 (benchmark book scale, B = 500) with the 60-value plan
1.4227 (live, B = 400), a margin of 0.10; against 10's 5,000-value plan (1.5177, B = 400) the margin is of the order of 0.01, and the two nulls differ, so the comparison is not made anywhere.
Protocol step 3 (10b:1906-1909) says "sweeps that cost milliseconds ... over an omega grid spanning your data's crossover"; 10's dense sweep costs 0.024 / 0.158 / 1.549 s for
60 / 500 / 5,000 values and 10 says "as many values as the cost allows". Row 1 (10b:1860) says "a grid that starts well below the crossover (@sec-combinatorial)" with no number of values and not
the 10 statement that the grid must also end above `flat_from` (10:2105-2107). The two tables are consistent in order (truncation, cap, greedy, local search, DE) and inconsistent in
what is said about the density of the sweep and the local search's comparator. Change 10b (row 3, row 1, step 3) and keep 10's rows as they stand. This is the "both directions" check:
10 -> 10b present; 10b -> 10 needs the density.

### 10b-C23 (M) -- owner THIS -- stale description of 10 at `10b:50-54` and `10b:315-317`
`10b:315-317`: "@sec-combinatorial even ends with a callout recommending local search, citing @debeukelaer2018 -- and then does not run one." In 10 the callout sits before the frontier
(10:1592-1624, section `sec-combinatorial-frontier` follows at 10:1626), is not the end of the chapter, and 10 itself reports the file's local-search result (10:1366-1376, strategy
row 10:2120, step 5 10:2163) and says the direction "is taken up in @sec-advanced, which builds the local search ... and measures it" (10:1621). The sentence is false as written. Owed to 10b
by 10 (it1-response.md:39: 10b:315-316). `10b:50-54` (opening): "stops at a warm-started DE ... if the problem is a black box. It is not one" describes 10 as it was; 10 now carries the dense
greedy sweep, the frontier and a strategy table. The opening should say why 10b follows 10 given what 10 now ends on (that a denser greedy sweep and the local search come before the DE).
Change 10b only.

### 10b-C24 (M) -- owner THIS -- the De Beukelaer callout reads the paper in different words from 10 -- Owed from 10 (10-C30), STILL OPEN
`10b:725-737` (callout, "What the literature says about picking a metaheuristic") against 10:1592-1624. 10b: "a basic stochastic hill-climber ... already yields high-quality cores and ...
their genetic algorithm gave no further advantage over it as a global optimiser; the genetic algorithm did outperform random descent, but 'is not as effective as parallel tempering'".
The two clauses "gave no further advantage over it" and "did outperform random descent" sit in one sentence and are not reconciled; 10 says "the genetic algorithm therefore *does* beat the hill-climber on raw score. What it
does not do is win", and states the scope 10b omits: the comparison is on E-NE only (the authors ran these experiments only for E-NE), four crops, all twelve pairwise comparisons significant
under a Holm-adjusted Wilcoxon test, the GA population-based (Algorithm 3). 10 was checked against the PDF (THREAD 10 entry, External); 10b's wording is from the abstract. Change 10b to 10's
reading or cite 10's callout; `quant-refcheck` for the one sentence if the two readings are still thought to differ.

### 10b-C25 (L) -- owner THIS -- `10b:1514-1516`: "the encoding @sec-combinatorial rejects" -- Owed from 10, STILL OPEN
10 does not reject the N-key encoding: "whether the $N$-key search is infeasible or only under-powered at a given budget is not settled by anything in the book" (10:1126-1132 blockquote:
"It does not show that an N-dimensional encoding is infeasible at larger budgets"; THREAD 10 entry, Encodings). 10b:756-759 states the same thing correctly ("a verdict on the N-key
encoding at that budget"). 10b:1515-1516 then says "rejects ... and no route in this package uses". Change 10b:1515 to "the encoding @sec-combinatorial measures at one budget" or similar scope; "no route in this
package uses" is true (`decode_rank()` is not wired to `sel_de()`).

### 10b-C26 (M) -- owner THIS -- the N_e,par floor: the numbers agree with 10, the mechanism of the identical DE rows is not carried over
Agreement (settled): 10b:954-960 (5 plans with alpha at most 1% and N_e,par at least 30, best index 0.673, cap 5, 20-value grid) equals 10's `tbl-combinatorial-floor` cap-5 row
(20 / 18 / 5 / 3 plans; 1.1122 / 1.1097 / 0.6731 / 0.3045; 10:2074-2090, 10:2116-2119, summary 10:2201-2202). The two caps are named on both sides in 10 (4 = `ceiling(2n/L)+1`; 5 =
`ceiling(4n/L)`, 10:141-157); 10b names 5 in prose (10b:916) and in a code comment (10b:873), and uses 4 silently in chunk `zero-weight-decode` (10b:789) -- never says that its own two
caps differ (see 10b-C31). The "greedy cannot test a floor" claim is gone from 10 and 10b:976-988 now says the limit is an implementation gap: settled in both.
What is not settled: (a) the four runs of `tbl-advanced-de-fast-four` (floors 20/25/30 at `itermax` 300 and floor 30 at 1,500) all return index 1.1056 with the same line usage
(10b:920-925). Verified here: `sel_truncation_cap(ctx, 60, cap = 5)` gives index 1.105585 and N_e,par 25.714, the printed values (the line counts were not compared). So the "plan" is
the zero-weight seed of `sel_de_fast()` (10b:784-796: capped truncation exactly), returned unchanged after 30,000 and 150,000 evaluations: the same mechanism 10 documents for the
benchmark rows `de_lines_cap` (10:1095-1121, chunk `capped-seeds`: the value of a starting plan). 10b reads it as "the penalty did not move the search off a plan that violates it"
(10b:924-926), which is true and says less than "no move improved on the best seed"; "it did not satisfy one" and "worse on its own objective than a one-line greedy plan" (10b:960-962) are
statements about the seed. (b) `index_lost_to_the_floor` (10b:930, 950, 963-965) subtracts the greedy plan that meets the floor (0.673) from the DE plan that violates it (1.1056): two routes, and
the DE plan does not meet the floor, so the 0.43 is not the cost of the floor. 10:2069-2078 states the rule ("its cost in index is read from the pair of rows that differ only by the floor"; the 10
pair at cap 5 is 1.1122 -> 0.6731, 0.439). The text of 10b (10b:963-965) says only "units below the DE plan", correct; the table label is the 10-D21 reading. (c) 10b:967-971 ("does not lead on
index where a floor is slack": annealed local search against `sel_de_fast()` at floor 25) compares the local search with the DE's seed. Change 10b: say that the four rows are the seed, cite
10:1095-1121, rename the label. 10 needs nothing.

### 10b-C27 (M) -- owner THIS -- capped rows at the benchmark book scale are ranked in 10b and "not ranked beyond reading" in 10; the equalities are asserted, not explained
`10b:1725-1743` ("greedy_cap highest ... by 1.2 thousandths over the capped hybrid DE and tempering, by 6.6 over `ocs_round(max_use)` and the line-encoded capped DE") and protocol step 3
(`10b:1909-1914`, "highest of them at the benchmark book scale") against 10:1976-1984 ("at the book scale the routes differ ... and @tbl-combinatorial-capped does not rank them beyond reading it";
"the DE rows there are probably their starting plans, a hypothesis at that scale") and 10:1112-1121 ("the book-scale gap [between the two capped DE rows] is the difference between two starting
plans"). The chunk at 10b:1704-1707 asserts `de_lines_cap == ocs_round_cap` and `de_hybrid_cap == tempering_cap`; the text (10b:1728-1731) prints the equal values and calls them "the two lowest"
and never says what the equalities are (10 says: agreement of a value with the other route's value; the DE rows are the starting plans). 10b:836-837 gives a partial reason ("the decoder satisfies
the cap by construction, so the capped rows are not a test of the search"), 10 gives the mechanism and a rerun at the file's settings. The production reading is now aligned (both: tie on index,
differ in cost, 10b:1711-1723 against 10:1979-1984) and 10b's own convention paragraph is stronger than 10's. Open: 10b:1773-1777 ("heuristics that agree with each other ... and no bound that has
converged") reads the production agreement as agreement of independent methods; 10 says the DE rows at production are probably their starting plans. Change 10b: cite @tbl-combinatorial-de-lines /
10:1095-1121 for the equalities and soften "agree with each other" and "highest" accordingly.

### 10b-C28 (M) -- owner THIS -- 09's promise to 10b ("how much of the unspent budget and the remainder a better search recovers") is kept in substance and never put in 09's terms
09:497-515 splits the 0.131 gap of the best greedy plan (1.4227) to the bound (1.5532) into grid 10% / budget left unspent 67% / remainder 23%, says the 67% is partly an artefact of the 60-value sweep
and ends "how much of them it does recover is the subject of @sec-advanced". 10b has the live numbers on the same dataset and the same null (B = 400): `tbl-advanced-ls-modes` (10b:454-487, indices at 20,000 and
30,000 moves) and `tbl-advanced-ls-realised` (10b:490-497, realised alpha near 1%, i.e. the unspent budget is spent). It never states the recovered share against 09's split, never cites @tbl-ocs-gap, and the
only mention of the shortfall is qualitative (10b:1182-1184, "the size of that shortfall is what @sec-localsearch closes"). 10b's `gap_pct` uses the benchmark's own null (B = 500) and the benchmark's greedy
(1.378, 20 values), so the two chapters never share a greedy number (see also 10b-C30). Change 10b: one sentence with the live local-search index against 09's 1.4227 and 1.5532, and the unspent-budget
reading of the realised alpha, citing @sec-relaxation; 09 needs nothing.

### 10b-C29 (M) -- owner THIS -- 09's one-lambda* certificate and 10b's "not a certificate": scope not reconciled; what is certified at N = 10,000 not said
09:411-456 computes a Frank-Wolfe duality gap at lambda* = 68.1 and 8000 iterations (gap 0.0011, certified term 1.5543 against computed 1.5532) and declares the other multipliers, other draws and
N = 10,000 not certified; its THREAD entry says that "the limits of the bound and the certificate at larger N ... belong to 10b's scaling section, which should say what is certified there".
10b:1118-1120 ("converged is a stalling criterion ... not a certificate: a value that has stopped moving by 0.1% on doubling has not been proved to be at its limit"), 10b:1173-1174, 10b:1428-1430 and the
table row 10b:1885 all agree with 09 on the word, and none says that the live instance's bound (1.5532, the very lambda* of 10b:1161-1163) is the one 09 certifies with a gap 0.0011, so the sentence
"has not been proved" is stronger than what the book holds for this instance. The scaling section (10b:1751-1777) says the bound did not converge and no gap is reported; it does not say that nothing
is certified at N = 10,000 (the Frank-Wolfe check was not run there) nor that `ocs_bound()` returns no duality gap (09 owes the package a `return_c`, Owed `quant-Rwrite`). Change 10b: one sentence
in @sec-bound pointing to 09's check and one in @sec-advanced-headtohead saying what is certified at 10,000 (nothing). Direction 09 -> 10b is kept (09:292, 453 now land in @sec-scaling).

### 10b-C30 (L) -- owner THIS (09 by a pointer) -- numbers that coincide, grids that differ, and two "best relaxation point inside the budget" values
- `10b:1426` quotes the benchmark's Lagrangian bound, 1.5543 (csv 1.554323, B = 500, `converged` TRUE). 09:445-453 quotes the certified bound term at lambda*, 1.5543 (1.554325, B = 400, one multiplier).
  Different quantities that agree to six digits (a coincidence of two nulls); 10b:1262-1266 explains that B = 400 and 500 move the bound "in the third decimal" and quotes 1.5532 against 1.5543 for the *computed*
  bound, so a reader holding 09's 1.5543 can take it for the benchmark's. Say which is which at 10b:1426 or 10b:1264-1266.
- `ocs_bound()` default grid: 25 values, 0.1 to 1000 (10b:1120-1125, printed from the formals: settled, round-1 10b-C13 half-closed); 09's call passes 16 values, 1 to 316. Both return 1.5532 (round-1 check); neither
  chapter says so. The 12-value and 25-value comparison of `tbl-advanced-bound-grids` (10b:1127-1167: 12/8000 gives 1.5399, 25/8000 1.5532, a loss from the grid of 0.0133) measures the same quantity as 09's
  "grid of lambda 0.0129 (10%)" in @tbl-ocs-gap (09:478-515; the continuous frontier at the budget, F = 1.5399 by exact QP, 09:456); 09 owns the derivation, 10b should cite it. Also 10b:1166-1167 continues to use the
  looser 25-grid bound for every gap although its own row 2 is 0.87% tighter.
- The old construction at the 1% budget gives 1.4879 in 10b (12 multipliers, 2000 iterations, lambda 81.1, alpha 0.82%, `tbl-advanced-old-construction`, 10b:1010-1036) and 1.3473 in 09 (16 multipliers, 8000 iterations,
  lambda 100, alpha 0.344%, @tbl-ocs-relaxation). Both are correct for their grids, and both are below the best plan the chapter compares them with; neither cites the other, and 09's "relaxation point < feasible plan"
  (assumed for seed 1 only) is true of 10b's point only against the local-search plan (1.5202), not against the 60-value greedy plan (1.4227 < 1.4879). 09 already says the order is an instance; one clause in 10b.

### 10b-C31 (L) -- owner THIS, with 90 -- small notation and naming points (check 1, 2)
- "candidate pool" (10b:303, 456, 578 twice, 676 "of the pool", 895, 1235, 1748, 1804) against "candidate set" in 00 (00:336-375), 10 (nine times), 09, and 10b:358, 865, 1206; "pool" in the same chapter means a heterotic
  pool (pool A, pool B, `pool_share`, `pool_tol`). Owed to 00 and the part ("candidate pool" decision, THREAD 10b Owed `00`, `10b`); open.
- `p_a = k_a/2n` (10b:979) is a third meaning of `p` in the chapter: 90's "Advanced selection" row gives `p` = number of matroids (10b:297; 90:322), 06's @eq-catalogue-ne-par writes `p_i`; 10b:780 uses `p` for the code
  line-weight vector. 90's row for `p` says "not an allele frequency" and does not mention the parent frequency. Change 10b (write the parent share in terms of `k_a` only, as @eq-advanced-ne-par-counts does) or 90.
- `cap4` (10b:873) holds `ceiling(4n/L)` = 5; the chunk `zero-weight-decode` (10b:789) uses `cap` = 4; the chapter prints both without saying they are 10's two caps (10:141-157). The variable name is a trap.
- 90's omega row (90:303) has no unit; 10b:207 gives "group coancestry per index standard deviation" and 10 gives omega = Delta theta / Delta u: Owed to 90 (EARLIER-NOW, L) from the 10 round-2 close, unchanged.
- Settled from round 1 and not repeated: lambda reused for omega (10b-C5), `w` for omega (10b-C6), cap symbol (10b-C7: now `k_max`, 90 row present), "certified" (10b-C3: "converged", "stalling criterion"),
  "seventeen times" (10b-C15), the partial-matching passage (10b-C18, now stated as history, 10b:1638-1642).

### 10b-C32 (L) -- owner THIS -- check 7 and check 8 residue
- `@sec-mating` (10b:94) and `@sec-case-study` (10b:1935) are later chapters (Mating and testing design, Evidence and practice) cited without "later"; 07 marks such pointers "(later)" (07:1109, 1320). Result dependence on a later chapter: none.
- Opening (10b:50-54, 56-61): "spends the structure ... on genuine approximation guarantees, on a bound that is actually a bound" -- the guarantees are shown not to apply to this objective (10b:300-309: not monotone non-negative) and
  the table row calls their worth "small" (10b:272); the bound is stated and derived in 09 (@eq-ocs-bound), with 10b holding the falsification experiment. The opening promises more than the chapter says. (Overlaps 10b-C23.)
- Assumptions (10b:132-137): "@sec-combinatorial's, unchanged", with two of the five restated. The one not restated that 10b's statements need is 10's item 2 / 09's item 3 (the index is the truth): "the gap is the most further search can gain"
  (10b:1171-1174, 1927-1930) and "an upper limit" (10b:1885) hold for the true index and, in 09's wording, "are not extended to the chapter's heuristics". No result of 10b is used where its assumptions fail; the scope is not carried.
- `GD_BS` "monitored, not a target" (02:1509-1510, 09:57-60, 10:135-139): 10b never mentions `GD_BS`; the one-lens assumption is cited correctly (10b:1831-1832: @sec-ocs assumption 5; @sec-combinatorial assumption 3, both right in the
  final lists). No conflict; nothing owed by 10b.

### 10b-C33 (L) -- owner THIS / 10 -- redundancy and circular delegation of the two-encoding result
`tbl-advanced-de-pair` (10b:804-818) recomputes the four paired differences that `tbl-combinatorial-de-lines` (10:1006-1121) prints with the per-seed values, from the same file. 10 owns the per-seed table, 10b cites it (10b:762)
and keeps the summary; the duplication is small and consistent (0.300 / 0.110 uncapped, 0.004 / 0 capped). 10:1130-1132 says "@sec-advanced measures it", 10b:760-763 sends the reader back to 10: no number is left
unowned, but each chapter points at the other for "the measurement". Decide that 10 owns the table and 10b the sentence; low priority.

## Owed items, status after this iteration

| Owed item (source) | Status | Owner now |
|---|---|---|
| `sel_de()` needs a larger evaluation budget to pass the greedy plan, true only against a 60-value sweep (10b:109-113, 716-723, 1874-1878; 10 it2/it3) | STILL OWED: scoped to the 60-value grid in the same cell, silent on 500 / 5,000 (10b-C21) | THIS |
| 10b:315-316 "@sec-combinatorial even ends with a callout ... and then does not run one" (10 it1-response) | STILL OWED, false against 10:1592-1624, 1366-1376 (10b-C23) | THIS |
| 10b:722-745 De Beukelaer callout against 10:1592-1624 (10-C30) | STILL OWED (10b-C24) | THIS (refcheck optional) |
| 10b:1515 "the encoding @sec-combinatorial rejects" | STILL OWED (10b-C25) | THIS |
| 10b:1860 row 1 grid without number of values, and the strategy table pointer to local search ahead of the DE (both directions) | 10 -> 10b settled (10:2120, 2163, 1621); 10b -> 10 STILL OWED (10b-C22) | THIS |
| Local search "name the comparator" wherever it is said to lead the DE | partly: 10b:1874-1878 names the 60-value grid; no dense sweep (10b-C21, C22) | THIS |
| 10b:920-985 N_e,par floor against 10's `tbl-combinatorial-floor` (cap 5: floor 30 binds, 5 of 20, 0.673 against 1.112) | SETTLED as to numbers and caps; mechanism and label open (10b-C26) | THIS |
| 09's one-lambda* certificate and 10b's @sec-bound; what is certified at 10,000 | wording agrees ("not a certificate"); scope not reconciled (10b-C29) | THIS |
| 09 -> 10b pointers 09:267, 292, 453, 513 | 267, 292, 453 SETTLED (@sec-bound, @sec-scaling); 513 kept in substance (10b-C28) | THIS |
| GD_BS "monitored, not a target" (02:1509-1510) | SETTLED for 10b (no use of the term; one-lens assumption cited correctly); 90:126 "maintain" still owed to 90 by 09/10, not 10b | 90 |
| 09-M12b (a discrete plan at the same diversity can beat it) | SETTLED in 10b:999-1008, 1075-1089; CLAUDE.md wording is the user's | user |
| 09-M12c (02b "not read for this book") | not a 10b item; no instance in 10b; 02b:919, 1040, 1054 keep honest disclosures | 02b (not re-read) |
| 06-C13 / 09-M12b `10b:1245` "@sec-catalogue's rule" | SETTLED (10b:1829-1832) | -- |
| metrics-C20 `sel_de_fast` silently recommended | SETTLED in 10b (@sec-defast-restrictions); 07:1109-1118 and 07:1308-1325 now agree in direction | 07 side not re-read in full |
| Round-1 10b-C1 to C3, C5 to C7, C11 to C13 (half), C15 to C19 | SETTLED in the text (see 10b-C30, C31 for the remainders) | -- |
| Round-1 10b-C4, C8, C9, C10, C14 | superseded by 10b-C20, C21, C22, C27, C30 | THIS |
| 90:303 omega without unit; 90 `p` row | OPEN (10b-C31) | 90 |
| `docs/`, `_freeze/10b-advanced-selection/`, `book/downloads/10b-advanced-selection.R`, the `it*-* 2.md` duplicates in `.claude/review/10b-advanced-selection/` | stale or untracked-duplicate (process, not read) | render batch |

## Cross-reference graph (check 5), labels owned by 10b

Method: every `{#sec-/eq-/tbl-/fig-}` label and every chunk `#| label: tbl-/fig-` in `book/*.qmd` mapped to its file (790 labels); every `@sec-/eq-/tbl-/fig-` in 10b resolved; self-citations discarded;
grep over `book/*.qmd` today. Broken targets in 10b: none (66 distinct targets; 14 files besides itself: 09, 10, 06, 07, 90, 03, 05, 05b, 04e, 92, 12).

| 10b label | Inbound (other files, mentions) | From |
|---|---|---|
| `sec-advanced` | 48 mentions in 14 files | 10: 20; 11: 7; 07: 4; 12: 3; 00: 2; 04e: 2; 11b: 2; 11c: 2; one each from 05b, 09, 90, 91, 92, index |
| `sec-bound` | 5 (4 files) | 03:660; 09:267; 10:1750; 12:459, 580 |
| `sec-scaling` | 4 (2 files) | 09:292, 453; 10:1124, 1547 |
| `sec-defast-restrictions` | 10 (3 files) | 10: 7; 12: 2; 07:1320 |
| `sec-localsearch` | 3 | 10:1367, 2120, 2163 |
| `sec-advanced-lsvsde` | 2 | 10:1374, 2120 |
| `sec-oa` | 2 | 03:661; 90:336 |
| `tbl-advanced-eval-cost` | 2 | 07:75, 1109 |
| `eq-advanced-oa-cut` | 2 | 90:327, 328 |
| `eq-advanced-maxsum` | 1 | 90:334 |
| `sec-ffree`, `sec-notreach`, `sec-advanced-headtohead`, `sec-advanced-facts`, `sec-advanced-gram`, `eq-advanced-ne-par-counts`, `fig-advanced-anytime`, `fig-advanced-scaling`, all other `tbl-advanced-*` | 0 | cited inside 10b only |

Reading: 10b has a job as a whole (48 inbound mentions from 14 files, up from 27 from 9 in round 1; 11, 11b, 11c and 12, which cited it 0 times in round 1, now cite it 14 times). 10 is still the largest source (20 of 48, 42%). No inbound
citation of 10b's labels comes from 04f, 04g, 04d or 08b. `sec-oa` (the only exact-solver result) has 2 inbound, none from a chapter that uses the oracle's finding; `sec-ffree` has 0 although 07 and 91 say what runs without `f`
(07:1105-1109 points to `tbl-advanced-eval-cost`, not to @tbl-advanced-ffree). 10b never cites 10's @sec-combinatorial-grid (the dense-sweep section, 0 inbound from 10b), @tbl-combinatorial-capped, @tbl-combinatorial-floor or
@sec-combinatorial-warm: the three cross-references that would settle 10b-C21, C26 and C27. 10b cites 09 for @eq-ocs-weak (7), @sec-ocs (7), @sec-relaxation (5), @eq-ocs-bound (2) and not @sec-ocs-assumptions, @tbl-ocs-gap or @sec-ocs-budget.
