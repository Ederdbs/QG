# Part verdict, round 2: "Optimisation" (09, 10, 10b)

VERDICT: APPROVED

Read: `part-optimisation-r2.md` (C1 to C17), the three chapters at the lines cited, 90, 91, 12, 11b, 07 at the lines cited, the THREAD entries of 09, 10 and 10b (headings and Owed lines), and `part-metrics-and-prediction-r2-verdict.md` for the format. The book and THREAD were not edited. Scratch scripts live in the scratchpad directory, outside the repository; the package was loaded from the working tree (`pkgload::load_all`), teaching scale (25 + 25 lines, 2000 markers, simulation seed 1, n = 60, N = 625), as the book does.

## Ruling on each finding

| ID | Ruling | Class | Owner | Blocks the part? |
|---|---|---|---|---|
| C1 | CONFIRMED | H | 90, 91 (outside the part) | No: Owed |
| C2 | CONFIRMED | H | 12 (outside the part) | No: Owed |
| C3 | CONFIRMED as a wording gap, not a contradiction of content | M | 10b | No: Owed, to be closed before 10b is re-rendered |
| C4 | CONFIRMED as a wording gap | M | 10b | No: Owed, same |
| C5 | CONFIRMED as a pointer gap; the sentence is accurate as written | L | 11b | No: Owed |
| C6 | CONFIRMED for 90; for 07 the sentence is literally true and only under-scoped | M (90), L (07) | 90, 07 | No: Owed |
| C7 | CONFIRMED | M ($\omega$ unit, $B$ resamples, 09 symbols in 90), L ($\varphi$) | 90, 09 | No: Owed |
| C8 | CONFIRMED | M, USER | user | No |
| C9 | CONFIRMED | L | 10b | No |
| C10 | CONFIRMED | L | 09 or 10b | No |
| C11 | CONFIRMED | L | 10b | No |
| C12 | CONFIRMED | L | 10 | No |
| C13 | not re-verified (accepted as L from the report) | L | 10b | No |
| C14 | CONFIRMED | L | 09, 10 | No |
| C15 | RISK DISMISSED; kept as a cosmetic L | L | 10b | No |
| C16 | CONFIRMED | L | 10 | No |
| C17 | no finding | none | 10b optional | No |

### C1 -- confirmed, H, owners 90 and 91, Owed
- 90-notation.qmd:739-740 ("The ceiling on gain and the floor on diversity") and 91-package.qmd:180 ("ceiling on gain, floor on diversity") are in the working tree.
- 10-combinatorial-selection.qmd:264-269 and 282-288 say the opposite: truncation "is not the $n$-subset of lowest diversity", "truncation is not the floor on diversity". The chunk `truncation-not-floor` (10:271-280) asserts `a_three > a_trunc` (the plan confined to three A lines loses more than truncation). 09:594-598 agrees with 10 ("a minimum-diversity selection would exceed it").
- grep of `book/*.qmd` for "floor on diversity": three hits only, 10:287 (the negation), 90:740, 91:180. The error is confined to the two appendices; nothing in 09, 10 or 10b states it.
- Both appendices contradict a result the part asserts (criterion 5, and criterion 1 for the glossary). Owners are later files, not yet reviewed. Owed, with the two names.

### C2 -- confirmed, H, owner 12, Owed
- 12-case-study.qmd:584-585: "converged and the gap large, keep going (@sec-advanced)".
- 10b-advanced-selection.qmd:2675-2683 (protocol step 5): "Converged and the gap large: the gap is the search headroom plus the integrality gap ... so a large gap is not by itself a reason to search longer". Also 10b:2024-2031 (tiny instance, the whole gap is the integrality gap) and 10b:2621 (row of the which-method table: "a large gap does not say that search is unspent").
- 12 cites 10b for the opposite instruction. 12's next sentence ("a gap is the sum of the optimiser's shortfall and the relaxation's") agrees with 10:1570-1573 and does not repair the first. Owner 12. The THREAD header of 12 ("it3 fix done, verdict pending") means the pending 12 verdict must carry this item; I did not read 12 beyond :580-588.

### C3 -- confirmed, M, owner 10b; the apparent contradiction is real to a reader, not in content
Recomputed (script `c3.R`, `ocs_relaxation()` at 8,000 iterations, `gd_ref` of `null_distribution(B = 400)`, 1% budget):

| grid | values | best relaxation point with $\alpha \le$ 1% | multiplier | $\alpha$ of that point |
|---|---|---|---|---|
| 09's: `10^seq(0, 2.5, by = 1/6)` | 16 | 1.3473 | 100 | 0.344% |
| 10b's: `10^seq(-1, 3, length.out = 12)` | 12 | 1.5393 | 81.11 | 0.998% |

Both reproduce the chapters' printed numbers (09: 1.3473; 10b: 1.5393). Against the best greedy plan of the 60-value sweep (1.4226; 10b's eight-plan best is 1.5202), the 16-value grid fails at 1% and the 12-value grid does not. So the two chapters are each true for their grid, and each says so in its scope:
- 09:345-364 and the paragraph after the chunk: "which of the two is higher depends on the grid of $\lambda$ and on the founder draw"; the order relaxation point < feasible plan is asserted only for simulation seed 1.
- 10b:1593-1595 and 1587-1593: "one 12-multiplier grid, eight plans per row", "the 12-value grid has no point near the budget" for the three robust budgets.

What a reader of 09 then 10b lacks:
- 10b never says that 09's 16-value grid, at the same count and budget, does fail; its sentence that the 1.3 pp inside the budget at 2,000 iterations "are a property of the iteration count, not of the grid" (10b:1566-1568) is about one multiplier, but can be read as saying the grid does not matter, which is what 09 says it does.
- 09:266-267 ("@sec-bound shows it falling below a feasible plan") is kept for three budgets of four and for the 1% row only on 09's grid.

Class: M. Nothing is false, each chapter is scoped to what it ran (criterion 3, robustness, is met in each), and no number differs between text, table and figure within a chapter. The defect is a missing cross-reference between two true statements (criterion 5, clarity). Not H.

Must it be fixed now? No, it does not block the part. It must be closed before 10b leaves round 2: see the accumulation note below. What the added sentence in 10b must establish (content, not wording): that on 09's 16-value grid at the same budget and 8,000 iterations the best relaxation point inside 1% is 1.3473 at $\alpha$ 0.344%, below the greedy plan, whereas on this chapter's 12-value grid there is a point at $\alpha$ 0.998%; hence the 1% row is specific to the grid as well as to the iteration count.

### C4 -- confirmed, M, owner 10b
- 10:33-36: (`NP`, `itermax`) = (120, 250), (120, 1000), (300, 2000); seeds 1 to 10 (10:1760-1790: "the three configurations of the budget table, seeds 1 to 10").
- 10b:906-911 (chunk `de-dense`): (100, 300), (100, 1200), (300, 2000); `for (sd_ in 1:3)`, `set.seed(sd_)`.
- 10b:341-345: "runs `sel_de()` live at 30,000, 120,000 and the printed default ... as @sec-combinatorial-budget does". The nominal evaluations are the same; `NP`, `itermax` and the seeds are not.
- Recomputed (script `c4.R`, DE seeds 1 to 3, `set.seed()` before each run, 1% budget, `gd_ref` B = 400):

| nominal evaluations | 10b's (`NP` 100) mean, sd | 10's pairs (`NP` 120), same seeds 1 to 3, mean, sd | 10, 10 seeds (from THREAD, not re-run) |
|---|---|---|---|
| 30,000 | 1.3424, 0.0275 | 1.3286, 0.0274 | 1.3343 |
| 120,000 | 1.4502, 0.0057 | 1.4460, 0.0116 | 1.4384 |
| 600,000 | 1.4803, 0.0014 | 1.4803, 0.0014 (same call, same seeds) | 1.4814 |

  Greedy comparators recomputed: 60-value 1.42265, 500-value 1.48136; 0 plans over budget in every row.
- The 10b values equal the ones THREAD records, so 10b's frozen numbers are not stale in this respect. The differences between the columns (up to 0.012) are inside a 3-seed standard error (0.0275/sqrt(3) = 0.016 at 30,000). The signs 10b states (below the 60-value plan at the first budget, above at the other two; below the 500-value plan at the first two; level at the default, 0.0011 below with a seed sd of 0.0014; below the 5,000-value plan at all three) are the same in every column. So the conclusion of 10b:990-993 ("what @sec-combinatorial-grid finds with seeds 1 to 10") is right as a conclusion and not as a set of digits.
- 10b does name its pairs and seeds in the caption of `tbl-advanced-dense` and says "3 for the DE" with the seed sd in its limits (10b:1005-1008), so criterion 3 is met (unit of replication declared, dispersion given, the claim of level scoped). The residue is the phrase "as 10 does" and a reader who sees 1.3424 against 1.3343 at the same nominal budget with no word on why.
- Class: M, criterion 5 (clarity of a cross-chapter comparison). Not H, no number is wrong. What the added clause must establish: same nominal budgets, `NP` 100 against 10's 120, three seeds against ten, so digits differ within seed error and the signs agree.

### C5 -- confirmed as a pointer gap, L here, owner 11b, Owed
- 11b:512-520 says 10b "states that its statements about the DE are statements about the budgets it runs, 30,000 evaluations in its benchmark". That is accurate for 10b's benchmark (10b:331-345); 10b adds two live exceptions at 120,000 and 600,000, and 10 shows the DE passing the 60-value sweep from 120,000. 11b's DE at 3e5 evaluations sits between those. The sentence is not false; its framing predates 10's grid section and 11b cites neither `@sec-combinatorial-budget` nor `@sec-combinatorial-grid`. Whether the 11b comparison needs the greedy density named is for the 11b review.

### C6 -- confirmed for 90 (M), 07 under-scoped (L), Owed
- 90:741-744: "Not optional here: without it the differential evolution finishes below a plain greedy". 10:1182-1192 says the old $4.5 \times 10^5$ figure is historical, "no run is recorded in this repository". The measured effect (cold 1.2011 against default 1.3401, per THREAD) is at 30,000 evaluations only, where the warm-started DE is also below the 60-value sweep (10b run above: 1.3424 against 1.4226). The glossary sentence is true of both arms at that budget and so does not isolate the warm start; it also invites the reading that the warm-started DE does not finish below. Owner 90.
- 07:1245-1246 scopes the statement ("at its book scale (30,000 evaluations, a 1 % budget)") and is literally true; it does not name the 60-value comparator. Owner 07, low.

### C7 -- confirmed, owner 90 (and 09 for $\varphi$), Owed
- $\omega$: 90:304 gives "index weight of the greedy score $\omega u_i - \theta$" with no unit; 10:440-449 and 10b:204-206 give the unit and cite the glossary.
- $B$: 90:573 ($B$ = field budget), 90:64 ("not the field budget $B$"); no row for $B$ as the number of random subsets (used in 09, 10, 10b, 12).
- $\varphi$: 09:415-419 defines $\varphi(\mathbf c) = \mathbf c'\mathbf u - \lambda\mathbf c'\mathbf f\mathbf c$ locally; 90:604, 611 uses $\varphi$ for the normal density in the selection intensity. The meaning is defined at the point of use in 09, so it is L for 09.
- The rows missing from 90 for the 09 symbols ($F(\theta)$, $\bar u_g$, $\bar u_\lambda$, $\theta_\lambda$, $\theta_g$, $\mathbf f_{x,t}$, $\bar f_t$, $\mathbf s$, $\mathbf d$) are not re-listed by me; I took them from the report and THREAD (09 Owed).

### C8 -- confirmed, USER
- 09:166 `R <- cbind(c(0, 1))` and 90:608, 632 ($\mathbf R$); 02b:1056, 1064, 1067 ($\mathbf Q$ for the same $n_t \times n_r$ matrix). The decision is the user's: either 09 and 90 change to $\mathbf Q$, or 02b changes to $\mathbf R$. The matrices agree.

### C9 -- confirmed, L, owner 10b
- grep: "candidate pool" 7 in 10b (lines 387, 688, 810, 1277, 1983, 2476, 2534), 0 in 09, 0 in 10; "candidate set" 3 in 10b, 9 in 10, 0 in 09. Each use is intelligible in context; "pool" is also the heterotic pool, which matters mildly at 10b:2534.

### C10 -- confirmed, L, owner 09 or 10b
- `length(eval(formals(ocs_bound)$lambdas))` is 25, range 0.1 to 1000; the 16-value grid of 09:297 and 10:1551 is a subset (checked: every one of its values is in the 25-value grid). Minimiser 68.129 at 8,000 iterations on both. 10b:1633-1638 says the default is 25 values.

### C11 -- confirmed, L, owner 10b
- Recomputed: B = 400, bound at $\lambda^*$ = 68.129, 8,000 iterations, converged TRUE: computed 1.553244, Frank-Wolfe gap 0.001081, certified 1.554325. B = 500 (`gd_ref` 0.325823; the B = 400 value is 0.325839): bound 1.554323, $\lambda^*$ 68.129, 8,000 iterations, converged TRUE; the cached benchmark row has 1.554323 for the same plan.
- Two different quantities (a B = 400 certified term and a B = 500 uncertified bound) agree to 2e-6 by coincidence. 10b:1965-1969 scopes the certificate to "the live $B = 400$ draw at one multiplier", so the text is correct; a reader can still take the benchmark's 1.5543 as the certified one. L.

### C12, C14, C16 -- confirmed, L
- C12: 10:43-45 says 09 "left to this chapter ... and the order in which to try methods"; grep of 09 finds no hand-over of an order of methods. Owner 10.
- C14: grep for "(later)" and "a later chapter" in 09, 10, 10b: 0, 0, 0 (07 uses them). The forward pointers I read are all kept in the target. Owners 09, 10.
- C16: 10:2105-2107 ("the capped routes tie on index and differ in cost") has no pointer to 10b's capped b-matching (grep for `sec-advanced-headtohead` in 10: none). Owner 10.

### C13 -- not re-verified
- The 78% / 73% shares and 09's 67% / 23% were not re-computed by me. L by the report's own description; promise kept in substance. Optional.

### C15 -- the risk is dismissed; a cosmetic L remains
- Recomputed (script `c15.R`): the 60-value best plan is 1.422649997148 at $\alpha$ = 0.006855; the 500-value 1.481364540023 ($\alpha$ 0.008881); the 5,000-value 1.517717301969 ($\alpha$ 0.009993). `sprintf("%.4f")` and `round(., 4)` both give 1.4226, 1.4814, 1.5177.
- The 60-value value is 2.9e-9 below the 4-decimal rounding boundary 1.42265. That is a tie in the printed five decimals, not in the double. A platform's BLAS or `sprintf` does not move a value that is 2.9e-9 from the boundary (floating-point noise is of order 1e-15), and the index is not a BLAS product that varies by platform. The assertion would flip only if the instance changes, in which case all the quoted numbers move with it. The report's "can flip on another platform" is therefore not confirmed.
- What stays: an assertion written at 4 decimals sits visibly on a rounded tie (a reader printing 5 decimals sees 1.42265), and the THREAD entry of 09 writes the value as 1.4227 (a file slip; the chapter prints 1.4226). Cosmetic. Not a defect of content.

### C17 -- no finding
- Redundancy between 10 and 10b is by design and cross-referenced.

## Disqualifying failures

None open on a chapter of this part.
- The two H findings (C1, C2) are owned by 90, 91 and 12. Neither lies in 09, 10 or 10b, and both of the part's chapters state the correct side (09:594-598 and 10:264-288 for C1; 10b:2675-2683 for C2).
- Criterion 1: the identities the part relies on reproduce. Bound 1.553244 at $\lambda^*$ = 68.129, 8,000 iterations, converged TRUE; certified term 1.554325 with Frank-Wolfe gap 0.001081; 60-, 500- and 5,000-value greedy plans 1.42265, 1.48136 and 1.51772 against the same `gd_ref`.
- Criterion 3: the DE statements of 10b are scoped to three seeds and carry their seed sd; their signs agree with 10's ten-seed means and with my re-run with 10's `NP`. The grid dependence of the "old bound" is scoped in each chapter.
- Criteria 2, 4, 6, 7: nothing new found in the lines I read. I did not re-audit the whole of the three chapters for these.

## Non-disqualifying accumulation

Established practice of this round (see the verdict of the previous part): an L item is an observation; an M item that is a genuine clarity or consistency gap on the chapter counts. On that reading:
- 10b carries two counted failures, C3 and C4. C9, C11, C13, C15 are observations (each use is intelligible in place; the numbers are scoped). Two is below the threshold of three.
- 09 carries no counted failure (C7 for $\varphi$ is local and defined in place; C10, C14 are L). 10 carries none (C12, C14, C16 are L).
- A third counted failure on 10b would reject it. This is the reason to close C3 and C4 in 10b when it is next touched and before its render, not a ground to reopen the part.

## IDs still to fix

| ID | Owner | Note |
|---|---|---|
| part-optimisation-C3 | 10b | add the pointer to 09's 16-value instance and say the 1% row is grid-specific (content above); optionally 09:266-267 scoped to "three of the four budgets" |
| part-optimisation-C4 | 10b | name the differences in `NP` and in the number of seeds against 10 at 10b:341-345 |
| part-optimisation-C9, C11, C13, C15 | 10b | low |
| part-optimisation-C10 | 09 or 10b | low |
| part-optimisation-C12, C16 | 10 | low |
| part-optimisation-C14 | 09, 10 | low |
| part-optimisation-C7 | 90 (rows), 09 ($\varphi$) | M for 90 |
| part-optimisation-C6 | 90 (M), 07 (L) | |
| part-optimisation-C5 | 11b | |
| part-optimisation-C1 | 90, 91 | H, reword the truncation entries |
| part-optimisation-C2 | 12 | H, the "keep going" sentence |
| part-optimisation-C8 | USER | $\mathbf R$ or $\mathbf Q$ |

## Owed list (not a blocker; each has a named owner)

- 90 and 91: C1 (H), C6 (glossary warm-start entry), C7 (rows for $\omega$'s unit, $B$ as a resampling count, the 09 symbols), $GD_{BS}$ "maintain, do not maximise" (90:126, from the report).
- 12: C2 (H).
- 11b: C5.
- 07: the cold-`DEoptim` sentence at 07:1245-1246 (name the 60-value comparator); the starting-plan fact for the capped DE rows (07:733-742, 1105-1120, from the report).
- 05, 02, 04d, 08b: the four rows of the report's "items outside the part" table (05:1170-1178 `w_cross`; 05:2345 ridge pointer; 02:1137-1141 index pointer; 04d:1016; 08b:1485-1490 `ocs_quadprog` on the hybrid `s1[["f"]]`). I did not re-read them.
- `quant-Rwrite`: "proportional penalty" wording in `R/03_de_select.R:189`, `R/04_fast_metrics.R:389`, `R/12_search.R:24, 133`; optional duality-gap attribute of `ocs_bound()` (from the report; not re-read).
- Render batch for 09, 10, 10b: `_freeze` entries are older than the working tree (the frozen 10 still prints "18,000" in its introduction where the working text states the 60-value comparator; frozen 10b `de-dense` text did not match my search), `devtools::install()`, `make_downloads.R`, the sweep of `" 2"` duplicates (`html 2.json` in `_freeze/10-...` and `10b-...`, `typ 2.json` in `_freeze/10b-...` are present), Typst widths. Not evidence about content, and I make no statement about the rendered pages.

## For the user: `CLAUDE.md`, not edited

1. The `ocs_bound()` bullet: "measured invalid at all four budgets tested at book scale" holds at 2,000 iterations; at 8,000 iterations the 12-value grid of 10b has a valid 1% row (1.5393 against a plan of 1.5202, reproduced), while 09's 16-value grid fails at 1% (1.3473 against 1.4226, reproduced). The statement needs the iteration count and the grid. "A discrete plan at the same diversity can beat it" is imprecise by @eq-ocs-weak (09:252-257): the relaxation point bounds every plan at least as diverse as itself; the failure is for plans that spend more of the budget than the point.
2. The warm-start bullet: "4.5e5 evaluations aren't enough to beat greedy on ~100 integer dimensions" carries no budget comparator; 10:1184-1190 calls it a historical figure with no run recorded here.
3. The "HiGHS cannot solve MIQP" bullet: 10b:1845-1865 states a version-scoped result ("a statement about that package version, tested by the chunk"), with the chunk `highs-miqp` asserting it.
4. "A violation becomes a proportional penalty inside `sel_de`'s fitness": 09:104-113 states an absolute excess times 1000 in `make_fitness()` and a division by the budget in `make_fitness_fast()` and `ls_objective()` (from the report; I read the 09 passage only for the sentence quoted).
5. `regenerate.R ocs_panel` is missing from the command list (from the report; not checked).
6. The `bound_certified` bullet agrees with 10b:2498-2507 and 10:1543-1545 (the file column keeps the stronger name).

## What was verified

- C1: grep "floor on diversity" in `book/*.qmd`: three hits (10:287, 90:740, 91:180); read 10:260-290, 09:590-600, 90:738-745, 91:176-184.
- C2: read 12:580-588, 10b:2668-2686, 10b:2020-2032, 10b:2619-2622.
- C3: `/private/tmp/claude-501/s/400852665412/scratchpad/c3.R`: 16-grid 1.3473 (multiplier 100, $\alpha$ 0.344%), 12-grid 1.5393 (multiplier 81.11, $\alpha$ 0.998%), at 8,000 iterations.
- C4: `.../c4.R`: greedy 60 / 500 values 1.42265 / 1.48136; DE seeds 1 to 3, 10b pairs 1.3424 / 1.4502 / 1.4803 (sd 0.0275, 0.0057, 0.0014), 10 pairs 1.3286 / 1.4460 / 1.4803 (sd 0.0274, 0.0116, 0.0014), 0 plans over budget in all six rows.
- C10: `length(formals(ocs_bound)$lambdas)` = 25, range 0.1 to 1000, 16-value grid contained.
- C11: `.../c11.R` (B = 400): computed 1.553244, Frank-Wolfe gap 0.001081, certified 1.554325, $\lambda^*$ 68.129, 8,000 iterations, converged TRUE, `gd_ref` 0.325839. `.../c11b.R` (B = 500): `gd_ref` 0.325823, bound 1.554323, 8,000 iterations, converged TRUE; `search_benchmark.csv` book-scale `ocs_round`: 1.554323, index 1.486876.
- C15: `.../c15.R`: 1.422649997148, 1.481364540023, 1.517717301969 at $\alpha$ 0.006855, 0.008881, 0.009993.
- C5, C6, C7, C9, C12, C14, C16: the lines quoted were read in the working tree; greps for the counts of C9 and C14 were run.

## Not verified

- Any rendered HTML or Typst page. The frozen outputs of 09, 10, 10b are older than the sources, so I recomputed from the package rather than reading the freeze.
- The ten-seed DE means of 10 (1.3343 / 1.4384 / 1.4814) and the 3-seed benchmark means of `search_benchmark.csv` for the local searches: taken from THREAD and the cached file, not re-run.
- The cold-start arm of 10 (1.2011 against 1.3401): not re-run.
- C13 (78% / 73% / 67% / 23%).
- The 09-symbol rows missing from 90, the five "outside the part" rows other than C1, C2, C5, C6, and `quant-Rwrite` items.
- A whole-chapter audit of criteria 4, 6 and 7 in 09, 10, 10b: this verdict rules on the 17 findings and the lines they point at, as the task states. Bibliographic checks belong to `quant-refcheck`.

APPROVED
