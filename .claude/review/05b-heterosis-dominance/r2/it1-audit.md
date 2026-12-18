# 05b-heterosis-dominance -- code and reproducibility audit, round 2, iteration 1

## Scope and method

- Text audited: `book/05b-heterosis-dominance.qmd`, md5 `8e1d69797c820cecb813e113438bcfa5`, branch `review-round2`. Locators below are of this file unless another file is named. Read-only; no render, no `document()`, no `install()`, `devtools::test()` not run.
- Not read: round-1 reports, and the other reports in `r2/` (a `grep` printed two header lines of `it1-panel.md`; nothing else).
- Chapter knitted from a scratch copy against the installed `hybdiv` (about 10 s). All decimal numbers of the prose are identical to `_freeze/05b-heterosis-dominance/execute-results/html.json`, whose hash is the source md5. Every `stopifnot()` passed.
- Robustness scripts: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch05b/audit/rob1.R` to `rob5.R`. `rob3.R` was edited between runs; its Step 1 and Step 4 blocks ran, then were removed from the file.

## Findings

Severity: H = a claim that is false or holds on one draw only; M = wrong cross-reference, false statement of limited reach, or missing check; L = wording, hygiene.

### H

**05b-R1 (H) -- `:795-800`, `:49-52`, against the chapter's own `:313-318`. "Divergence per se is worth nothing; heterotic groups work because real pools are not diverged at random" does not follow.**
- `:313-318` and @tbl-het-falconer-ch14 give the classical heterosis of A x B (random-mating mid-parent) as `sum d y^2`, twice the divergence term. By @eq-het-bn-halves its expectation is `2 F_BN p* q* d`: it rises with neutral divergence.
- On the chapter's sweep (pool seed 5), expected A x B heterozygosity minus the mean of the two within-pool crosses (`heterosis_expected(a, a, d)`) equals `sum d y^2` at every grid point: 42.8 -> 338.5 (`d = 1`), 21.1 -> 157.5 (gamma d, seed 4), summed over loci, from `fst` 0.02 to 0.45.
- So under random divergence and positive d, A x B beats within-pool crossing by a growing margin. Alignment is not needed for that.
- "Real pools are not diverged at random with respect to d" is an empirical statement with no data and no citation. @sec-heterosis-alignment only re-places a simulated d. `:2174-2181` calls the related forward statement an inference.
- "That reading is false" (`:49-52`) and "buys no heterosis" are true for the inbred mid-parent `H_i` of @eq-het-value only; neither place says the verdict depends on that definition.

**05b-R2 (H) -- `:1544-1547`, `:1553-1563`, @tbl-het-step1-noninbred. The agreement of the simulated gain with `sum d y^2` holds on this parent draw only.**
- 100 parent seed pairs `(101+2j, 102+2j)`, j = 0..99, gamete seeds 201-205 unchanged: `|gain - sum d y^2|` is below the gamete s.d. in **18 of 100**. The chapter's pair is j = 0.
- `gain - sum d y^2` ranges -13.4 to +25.0 (s.d. 8.7); mean gamete s.d. 1.17. Median +0.7, consistent with the "in expectation" statement.
- `:1555-1558` explains the sampling of parents and then concludes agreement "to within one standard deviation of the gamete draw", which is the one source that does not set the scale.
- Overstatement factor over the same parent draws: 3.9 to 6.8 (10-90 %: 4.5 to 6.3); printed 5.29. The independent unit is the parent draw (one); the dispersion reported (gamete draws) is about 5 times too small for the gain.

**05b-R3 (H) -- `:1718-1721`, also `:1645-1646`. "With unweighted pool frequencies against a selected subset, expect tens of per cent on the divergence term" is false outside the set measured.**
- 200 random 60-hybrid subsets (seeds 1-200): divergence error -10.6 % to -2.0 %, median size 6.2 %, none at 20 % or more.
- Max-diversity greedy: -7.1 %. `sel_greedy(max_use = 4)`: -9.0 % to -9.7 % (w = 0.001, 1); `max_use` 6: -18 %; 10: -27 to -28 %; 15: -29 to -31 %.
- Only truncation and the w = 1 greedy (the same set) give -35.9 %. One selection, no dispersion, generalised.

**05b-R4 (H) -- `:1837-1845`, `:1847-1855`, @tbl-het-step6-testers. "The closed form is exact at k = 1 within the noise of this scan" is false.**
- There are only 25 tester sets at k = 1; the chunk draws 4000 with replacement from them. Exact enumeration on the chapter's data: mean correlation 0.54932 against `rho_1` 0.55157, difference **-0.0023**, the same size as the differences the text reports for k >= 2 (exact: k=2 +0.0019, k=3 +0.0029, k=4 +0.0030), with the opposite sign.
- The printed 0.5516 = 0.5516 and "0.02 standard errors" are Monte Carlo noise (s.e. 0.0019) cancelling the bias.
- 30 pool/d draws, exact: k=1 difference -0.0068 to +0.0082 (positive in 43 %); k=2 positive in 83 %; k=3 in 30/30. The Jensen argument offered for the sign does not cover the negative value at k = 1.

### M

**05b-R5 (M) -- `:1344`. "While the mean stays fixed throughout" is not computed and is not true of this sweep.**
Expected heterosis with the gamma d on the pools of @tbl-het-relocation (seed 5, 7 grid points): 355.8, 357.6, 352.7, 351.9, 359.3, 353.7, 344.0 (end -3.3 %). Over 20 d x 20 pool seeds the end/start change is -4.4 % to +5.9 %. Only the expectation is fixed.

**05b-R6 (M) -- `:647-650` (`stopifnot`), `:932-935`, `:1736-1745`. Stochastic assertion that holds on 89 of 100 pool seeds.**
`all(sw$frac_opposite_fixed[sw$fst <= 0.10] == 0)`: 89/100 (seeds 1-100). First value above 1 % at `fst` 0.3 in 66/100, at 0.45 in 34/100. First non-zero grid point 0.2 in 88/100. The prose says "of the draw" nowhere at `:932-935`. (`mean_sq_delta_p` monotone: 100/100, holds.)

**05b-R7 (M) -- `:654-663`, `:726-728`, `:747-759`. Sweep statements from one draw, with replication costing seconds.** 100 pool seeds:
- "within 2 %" of the two changes: median 5.3 %, quartiles 2.4 and 8.0 %, max 21 %.
- "divergence above its prediction at every `fst`, shared term about the same distance below": divergence 92/100, shared 82/100, both 75/100.
- "right order and right sign at both ends": at 0.45 the divergence gap is positive in 92/100 (s.d. of gap 0.0025, offset 0.0040); gap/offset 10-90 % is 0.15 to 1.70.
- "That is not drift, it is estimation": the shared-term gap has s.d. 0.0032-0.0042 over seeds against offsets 0.0040-0.0072, and at seed 5 the ancestral draw alone contributes -0.0014 (mean `2p*q*` 0.3636 against 0.365).

**05b-R8 (M) -- `:1371-1375`. Wrong arithmetic reading of `frac_SCA`.**
"The numerator collapses and the denominator recovers only part of it ... the total falls with it." The denominator of `frac_SCA` is the total, which falls (151.9 -> 105.7); it does not recover anything. What rises is the GCA part of the denominator.

**05b-R9 (M) -- `:154-155`. Stale cross-chapter statement.**
"Other chapters (@sec-genomic-era among them) still use the older name for d_k." Multiline `grep` for "dominance deviation" over `book/*.qmd`: only 05b and `04c:406` (there it is Fisher's term). `05:421` says "dominance effect". 04e and 12 have none. The only other use for d_k is a comment, `tests/testthat/test-dominance.R:160`.

**05b-R10 (M) -- `:913-914`. Misreports chapter 08.**
"@sec-stages will log `frac_opposite_fixed` and `mean_abs_delta_p` every cycle as stand-ins for heterosis potential." `08:297-301` logs the whole panel and says to watch `mean_sq_delta_p` as the divergence term; `08:268-271` says `frac_opposite_fixed` cannot discriminate. Nothing in 08 calls the two "stand-ins".

**05b-R11 (M) -- `:1587-1590`. Misattributed check.**
"@sec-era-step1 checks the identity on selected sets." `05:841-905` asserts `p0 = (pA + pB)/2` on the full and on two balanced designs, and shows that it **fails** on the 60-hybrid truncation selection.

**05b-R12 (M) -- `:2159-2162`. False.** 08b does not list SCA "first among what it does not model": `08b:1242` is "Marker panel = causal set"; SCA is the second item (`08b:1247`).

**05b-R13 (M) -- `:511-517`. Condition of @sec-response-genic misreported.**
05b: "only through GD_WS ... and only if effect sizes are unrelated to which loci lose diversity". `02b` (end of @sec-response-genic): proportionality holds exactly when `sum beta^2 h` stays in constant ratio to GD_WS; a sufficient, "not necessary", condition is that `h-bar` over the trait loci is in constant ratio to GD_WS **and** `Cov(beta^2, h)` is zero or also in constant ratio. The `h-bar` condition is dropped and "unrelated" is made necessary. (02b entry being edited in parallel: recheck.)

**05b-R14 (M, owed 00-C1) -- `:38-41`, `:975-977`. GCA frequency.**
- `:38-41`: 02b states GCA "at the other pool's frequencies". `02b:838-843` now says the testers' `v-bar_k`, equal to `p_Bk` only when the testers are all of pool B.
- `:975-977` quotes `[a_k + d_k(1 - 2 p_Bk)] du_ik` from @sec-mating-estimation, which prints `v-bar_k` and shows in a chunk that pool frequencies do not satisfy the identity (`04e:258-282`). The case "testers = all of pool B" is not stated here.

**05b-R15 (M) -- `:1598-1600` against `:2133-2136`.** Step 3: estimated per-locus d_k "is the only option that lets cov(d, y^2) be computed". @sec-heterosis-lambda: "A programme does not need per-locus dominance effects to weight the two diversity terms", which by the same bullet needs `cov(d, y^2)` and `cov(d, H_S)`. No other estimator is given. Step 8 (`:2074`) calls `cov(d, y^2)` directly.

**05b-R16 (M, check 3) -- identities asserted with no `stopifnot()`.** All verified here; none fails.
- `:221-237` @tbl-het-cancellation: "cancelled out of it" is only printed.
- `:1197-1200`, `:1221`, `:1268` (@eq-het-var-bn, @eq-het-gca-peak, @eq-het-sca-gca-ratio): no chunk. Checked: Beta Monte Carlo, n = 4e6, 4 settings, all |z| <= 1.1; `F*` closed form = numeric maximiser (0.4791667 at p* = 0.4).
- `:1143-1144` variance splits over the three components: only means are asserted (deviation 1.8e-12).
- `:1780-1785` ranks and degrees of freedom of the layout: printed only.
- `:676`, `:699` predicted level 0.365: constant typed twice, never asserted against `simulate_lines()`.

**05b-R17 (M, owed 02-C14 and the "band" item) -- `:26-30`, `:49`, `:2150-2155`, `:2065`.**
- Still "claim ... since @sec-subdivided ... to be maintained"; `00:73-82` and the preface state it earlier, and 00/02 now say monitored, not a target (`02:1411`). "Maintained" and "singled out for protection" remain.
- `:2153-2155`: "@sec-heterosis-flat is why a band, and @sec-heterosis-alignment is what to watch **instead of** the band": recommends the band and its replacement in one sentence. The two reasons given (`:1425-1429`) argue against a maximum, not for a lower edge. The attribution to 08 Trap 3 itself is consistent (`08:277-281`).

**05b-R18 (M, owed 01-C5) -- `:35-36`.** "@sec-coancestry introduces d_k and H_i": 00 introduces them; `01` cites @sec-hp-cycle for d_k.

### L

**05b-R19 (L, check 1) -- hand-typed numbers.** `:409-413` (40-hybrid, 12 lines, 800 markers, 5e-3, "order 0.4", "2e-3"; computed on the test setup: 0.3734, relative gap 0.0020, so the values are right); `:1969` caption "about 5e-55" (computed 4.96e-55); `:1875-1886` "Two/five/ten testers" next to an inline-computed k; `:1243` and `:699` bounds 0.05, 0.95, 0.9; `:2012-2014`, `:2058` "25 lines per pool"; captions with "625 crosses", "25 + 25", "2000 markers".

**05b-R20 (L) -- `:1384-1387`.** "The sweep here holds alignment at zero by construction": zero in expectation only; realised `cov(d, y^2) / (d-bar * mean y^2)` runs -0.045 to +0.038 over the seven rows. "An additive model looks better ... mainly because there is less left for it to miss": no additive model is fitted in the chapter.

**05b-R21 (L) -- `:546-548`, `:578-579` against `:597-599`.** "Only case" / "precisely the condition" for distance to equal heterosis, then a counterexample (d varying only on loci where no pair differs).

**05b-R22 (L) -- `:1885-1886`, `:1873`.** "The scan puts the mean above 0.85 from five testers": k = 4 is not scanned (exact 0.8195, so true but not shown). `:1873` single-tester estimate "mu + g_i + that tester's contribution": the line-specific `s_it` is the confounded term and is not named.

**05b-R23 (L) -- wording.** `:765` "the pools are few" (lines per pool); `:1063` "the cross is then predictable from the pool-A parent" (true of that locus only); `:1703-1704` a capped plan "sits between the two rows": not computed in the chapter (holds in `max_use` 4-15 here, GD_BS 0.037-0.049 in 0.034-0.052); `:415-417` a max-diversity greedy listed under "none of them an optimiser's output".

**05b-R24 (L, hygiene, check 6).** `book/_freeze/05b-heterosis-dominance/execute-results/typ 2.json` is tracked (stale hash `2a518796...`), against `CLAUDE.md`. Unlabelled chunks at `:199`, `:811`, `:993` draw nothing, so no figure depends on their numbering. `docs/05b-heterosis-dominance_files/figure-typst/unnamed-chunk-{9,11}-1.svg` are unreferenced, gitignored orphans on disk. No chunk was added or removed by this audit.

## Checks 1-9

| # | Check | Result |
|---|---|---|
| 1 | Numbers inline or versioned | R19 |
| 2 | Seed before each draw | pass (4, 12, 9, 101/102, 201-205, 55+1e5k+i, 501-505, 7001+, 8001+, 1; sweeps seed inside `simulate_lines()`); no AlphaSimR |
| 3 | Identities asserted | R16 |
| 4 | Reads only `book/data`, `book/figs`, package | pass (reads no file); the test files are cited in prose only, claim at `:405-413` verified (testthat edition 3) |
| 5 | Exports exist in installed package | pass; the functions used are identical to the working tree |
| 6 | Orphan figures | R24 |
| 7 | Stochastic assertions | table below; R2, R3, R4, R5, R6, R7 |
| 8 | Unit of replication, dispersion | R2, R3, R7 |
| 9 | `book/data` producers | not applicable |

Also: 110 `@sec/@eq/@tbl/@fig` references each resolve to one definition; `book/downloads/05b-heterosis-dominance.R` contains every chapter expression; the working-tree diff of `docs/05b-heterosis-dominance.html` is three `data-fig-align` attributes.

## Check 7 and 8: margins

| Claim (line) | Unit; replicates in chapter | Rerun | Verdict |
|---|---|---|---|
| `stopifnot` opposite-fixed = 0 (`:650`) | pool draw; 1 | 89/100 | R6 |
| two changes, offsets (`:654-759`) | pool draw; 1 | 100 seeds | R7 |
| ID Monte Carlo, z = -1.2 (`:468-473`) | seed; 8 | 50 blocks of 8: 4 % beyond t(0.975, 7); pooled z -0.85 | holds |
| correlation 0.78 (`:591`) | pool + d; 1 | 30 draws: 0.78-0.88 | holds |
| alignment factor 1.55 (`:868`) | 1 | 30 draws: 1.53-1.61 | holds |
| stratified 4.0x, 13 % (`:906-908`) | 1 | 30 draws: 3.7-4.3x, 11-14 % | holds |
| SCA down, total down, GCA up (`:1326-1352`) | 1 | 400 draws: SCA down and monotone 400/400; end total below start 400/400 (monotone 87 %); share monotone 99 %; GCA end above start 400/400, +18 to +55 %; recovered 18-45 % | direction holds, magnitudes scoped in text |
| mean fixed (`:1344`) | 1 | see R5 | fails |
| `stopifnot` peak inside seed range (`:1303-1305`) | 20 pool seeds | 10 d seeds x 5 seed blocks: 50/50 | holds |
| gain = `sum d y^2` (`:1544`) | parent draw; 1 | 18/100 | R2 |
| "tens of per cent" (`:1718`) | selection; 1 | see R3 | fails |
| exact at k = 1 (`:1843`) | tester sets; 4000 | exact enumeration | R4 |
| k >= 5 for 0.85 (`:1878`) | 1 | 30 draws: k = 3 to 7 | text says recompute; holds as scoped |
| s.d. ratios 1.15/1.22/1.65 (`:2015-2023`) | pool pair re-derivation; 1000 | not rerun on other founders | scoped in text |

## THREAD items naming 05b

| Item | State |
|---|---|
| 00-C1, 05b part (`:975-977`) | open: R14 |
| 01-C5 (`:35-36`) | open: R18 |
| 02-C14 (`:26-30`) | open: R17 |
| "F_ST band" against 02 | attribution to 08 consistent; internal wording open: R17 |
| keep 03 and 05b offset formulas equal | kept |
| keep the Trap 3 / usefulness wording (08 close) | kept |
| 05b entry "Not a chapter": 0.365 unasserted; `test-dominance.R:160` comment | both still present (R16, R9) |
| 05b entry: tracked `* 2.png` duplicates | gone; a tracked `typ 2.json` remains (R24) |
| older name owed to 04e, 12 | no longer present (observed, feeds R9) |
| protocol to be cited by 12 | cited at `12:649` (observed) |
| `part-introduction-r2.md` | introduction-C4 (05b) settled there; nothing else open for 05b beyond 00-C1 |

## Not checked

Bibliography (quant-refcheck), HTML/Typst layout and figure appearance (no render), form items 05b-E7..E11.
