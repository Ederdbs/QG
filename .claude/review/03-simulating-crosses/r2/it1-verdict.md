# 03-simulating-crosses -- verdict, round 2, iteration 1

Text judged: `book/03-simulating-crosses.qmd`, md5 `e2170af05d020da8fe099bae590196e4`, branch `review-round2` (working tree, freeze hash equal). `03:N` is line N of that file. Bare chapter locators (`02:`, `05b:`) are the current working tree.
Inputs consumed: it1-audit (03-R), it1-refs (03-B), it1-continuity (03-C), it1-nature (03-X), it1-panel (03-P), THREAD.md. Round-1 reports were not read; only their ID numbers were extracted, so that numbering continues (D8, M18).

VERDICT: REJECTED

## DISQUALIFYING FAILURES

- **03-D8** [criteria 7, 5] `03:21-22`, `03:377-379`. The text says pool divergence "is maintained for" heterosis, and that @tbl-keystone "states" that $GD_{BS}$ is to be preserved "for those conditions and defers the argument to @sec-heterosis". The row (`02:1411`) says the opposite, "monitored, not minimised as a symptom of drift, and not a target either"; `02:1510` says holding $GD_{BS}$ is neither necessary nor sufficient; the argument is given at the end of @sec-keystone, not deferred. `05b:33-35` repeats the table. A verdict is attributed to an earlier chapter that it withdrew. [C1, R1, B1, X28]

- **03-D9** [criteria 1, 5] `03:374-382`. "Neutral divergence ... creates no expected heterosis" carries no comparator (expected heterosis here is 0.365 per locus at flat $d$; what is unchanged is its expectation over the inbred mid-parent). "Alignment with the dominance effects" is given as what has to be true "for the divergence to be worth anything". `05b:67-80` ties the neutral statement to the inbred mid-parent; `05b:940-951` states that between-pool crosses beat within-pool crosses by $\sum_k d_k y_k^2$ with no association between $d$ and the divergence. On this chapter's own grid that excess goes from 0.0213 to 0.1562 per locus. [C4, R2, B2, X5, X14, X28; foundations-C3]

- **03-D10** [criterion 3] `03:245` (caption), `03:274-282`, `03:320-324`. The six plotted points share one ancestral vector (seed 1). The dashed line and the bars average over a new ancestral draw per replicate, so neither is the reference of those points: conditional on the seed-1 $p^{*}$ the expectation is 0.36157, not 0.3650, and the s.d. over 2000 redraws of pools and lines is 0.0015, 0.0029 and 0.0053 at $F_{BN}$ 0.02, 0.15, 0.40 against bars of 0.0033 and 0.0059. "The bar is the scatter of a single draw" and "a single draw per point therefore scatters by about 0.006" are false for these points (0.006 is also the larger of two values). All six lie above the conditional expectation. [R5, P4, X3, X17]

- **03-D11** [criteria 3, 4] `03:302-307`, `03:330-337`, `03:359-360`. The two trade ratios are one number: since $GD_T = GD_{WS} + GD_{BS}$ (never written in the chapter), $-\Delta GD_{WS}/\Delta GD_{BS} = 1 + 1/(-\Delta GD_{BS}/\Delta GD_T)$ (1.9627 = 1 + 1/1.0387; max deviation 4.4e-16 over the 200 replicate grids). They are presented as two quantities agreeing with two expectations, which reads as two independent checks. [R6, P5, X4, X19, X35, X29 in part]

- **03-D12** [criteria 1, 2] `03:31-34`. "Up to the lines the two generators consume R's random stream in the same order" holds only if no Beta draw of the unclamped generator is exactly 0 or 1. The condition is not declared. Over seeds 1-30 the lines are identical 30/30 for $F_{BN} \le 0.15$, 26/30 at 0.25 and 0/30 at 0.40, a value on this chapter's grid; failures coincide seed by seed with a 0 or 1 draw. The statement at `book_cfg` is true and asserted. [R4]

- **03-D13** [criteria 2, 5] `03:158-163`, against `03:180`. The assumption is headed "neutral" markers while every marker is then given a trait effect; `00:29-44` and `05:108-123` (both citing the book's A5) say neutrality is not asserted unqualified for `simulate_data()`. "No linkage disequilibrium arises beyond sampling noise" lacks "within pool" and is false for the merged set of lines the chapter builds: mean $r^2$ (20 founder seeds, first 600 markers) is 0.0252 (s.e. 0.0001) against the $1/(n-1)$ floor 0.0204 at $F_{BN}$ = 0.15 and 0.0565 (s.e. 0.0009) at 0.40, while pool A sits on its floor (0.0417 against 0.0417). [C5, R14, X7, P7]

- **03-D14** [criteria 1, 6] `03:43-49`, `03:483-484`, `03:673-674`. Claims about later chapters are false as written. "Everything downstream ... consumes three objects and knows nothing about where they came from", "the candidate set the rest of the book selects from" and "the two quantities every later chapter trades": `08:60-65` runs on `simulate_pools()` with seed 12, `04g:741-744` states it does not use this generator, @sec-alphasimr replaces it, and the random-subset diversity is the reference of $\alpha$, not a traded quantity. "The gap in prediction is closed in @sec-genomic-prediction" overstates: that chapter hands over one trait on a candidate subset (`08b:25-28`) and the later selections stay on known values (`07:669-671`), so a limitation that remains is reported to the reader as removed. [C6, X9, X10, X21, X22]

- **03-D15** [criterion 5] `03:693-695` against `03:680-681`, `03:708-709`. The right panel of @fig-candidate-pool has no vertical line. The axis ends at 0.32766, the whole-set value is 0.3280928 (largest of the 400 subsets 0.3274885), so `abline()` is clipped. Caption, alt text and two sentences of prose describe an element that is not on the page (seen in the frozen PNG). [P1, X1, X13, X27]

- **03-D16** [criterion 2] `03:137-139`, `03:606-628` (and the "only place that has to change" of `03:43-46`). Requirements the real-data route depends on are not declared. `a` and `b` must be integer rows of `fL` with one numbering across pools: factor ids numbered per pool are silently coded 1-25 in both columns (`ne_parents` 7.83 instead of 9.60 on hybrids 1:60); pool B numbered 1-25 gives `n_lines` 25 and `ne_parents` 7.74, no warning; with `fL` both stop in `theta_pools()` ("non-conformable arguments"); character ids become `NA`. Missing calls are not removed: one `NA` makes 1249 entries of `f` non-finite and `stage2_select()` stops with "missing value where TRUE/FALSE needed"; the chapter mentions `NA` only as ignored by coding detection. A value 0.37 in `X` is accepted against the 0/0.5/1 of @tbl-stage1-contract. [P2, P3, X2, X15, X30 in part]

- **03-D17** [criterion 7] `03:78-85`. The Beta densities of @eq-balding-nichols are called "this book's own specification". The same density is published under the Balding-Nichols name: O'Brien, Amenga-Etego & Li 2016, Malar J 15:473, doi 10.1186/s12936-016-1531-z, Eq. 7, $p_{ij} \sim \mathcal B\big(\frac{1-f_i}{f_i}p_j, \frac{1-f_i}{f_i}(1-p_j)\big)$ (full text read; there $f_i$ is a within-sample inbreeding coefficient, so it supports the density form, not the pool-divergence reading). A published form is presented as the book's, with no source named. In the same sentence, "from a common ancestral one", attributed to @balding1995, is not supported by the abstract, the only part read (03-B4); unsupported, not shown false. [B3, B4, X20]

- **03-D18** [criteria 3, 6] `03:434-435`. `stopifnot(rank_Z == n_A + n_B - 2)` with the default `qr()` tolerance fails at data seeds 4, 24, 152 and 155 (rank 49; 4 of 200). The identity holds there (eigenvalues of $ZZ'$: 48 above a dimension-times-epsilon threshold, the rest at most 4.7e-15 of the first). The chunk passes at seed 1 by the behaviour of the numerical rank routine, so it confirms the identity for the seeds on which it happens to pass; the dependence is not stated. [R3]

- **03-D19** [criterion 1] `03:6-7`. The justification of `tol_exact` states "~1e3 terms summed in the largest sums here". `sum(G)` has 390625 terms, and $n\varepsilon$ = 8.7e-11 exceeds the tolerance 1e-12. The achieved value (1.5e-15) passes; the stated theory for the tolerance is wrong, and the comment ships in the downloadable script. [R13]

## NON-DISQUALIFYING OBSERVATIONS

- **03-M18** `03:49-52`, `03:417-436`, `03:574-575` -- the pointer to @sec-sim-traits for the index construction leads to a section that does not give it; the two standardisations and the equal positive weights (hence every trait read as higher-is-better by default) appear only in the caption at `03:680`; `scale()` of the traits is not in the prose; "standardised once". [X8, X37, X30 d]
- **03-M19** `03:149`, `03:355-367` -- math $\sum G$ with plain $G$, which `90:189` uses for another quantity (the book writes $\mathbf G$); $n$ for lines per pool against $n$ = hybrids selected in `90`. [C11]
- **03-M20** `03:91-92`, `03:625-626` -- "the allele coded 1" and "the allele coded 2" for the counted allele. [X39]
- **03-M21** `03:349-352` -- "written $f_{AB}$ in @sec-subdivided": that chapter writes $\theta_{AB}$ (`02:461-463`, `02:1411-1413`) and $f_{AB}$ only in the census-weight drift paragraph (`02:695-700`). [C9, R9]
- **03-M22** `03:192`, `03:310-343` -- $H_o$, under which name `01:498-500` promises the grid, never appears; the identity $H_o = GD_T + GD_{BS}$ is stated without pointing to where it is established. [C10]
- **03-M23** `03:56-60`, `03:577-582` -- "stage 2" is never said to be what (`00:225-227` sends the reader here for it); neither `stage2_select()` nor the link from the stage-1 list to a `ctx` is named. [C15, X32 in part, X30 e]
- **03-M24** `03:352-367` -- re-derivation of the sample-frequency offset of `05b:813-848`; the Foundations close left the decision to this chapter (foundations-C7). [C12, R10, X16 in part]
- **03-M25** `03:103-107` against @tbl-divergence-grid -- 0.081 (unbounded pools) is quoted "at the book's $F_{BN}$"; the table gives $GD_{BS}/GD_T$ = 0.102 there and 0.030 at 0.02 (limit 0.010; two thirds of expected $GD_{BS}$ is line sampling), and the two are never connected. [P6, X6, X18, X34]
- **03-M26** `03:708-716` -- "pure sampling", then "not sampling noise": the finite-subset bias and the Monte Carlo error are not told apart, and the only scale for the gap beside the percentage grows with the number of subsets (the gap is 2.9 subset s.d.). [P8, X11, X24, X36]
- **03-M27** `03:19-41`, `03:187-190` -- the reconciliation of two generators precedes the chapter's subject, states the identity of the lines twice, and a sentence disclaims a ranking nobody made. [P11, X31, X12 and X26 in part]

## RULINGS ON THE ADVISORY IDS

| ID | Ruling |
|---|---|
| X1 | upheld, D15 |
| X2 | upheld, D16 |
| X3 | upheld, D10; the `grid()` overdraw part dismissed (figure form, quant-editor) |
| X4 | upheld, D11 |
| X5 | upheld, D9 |
| X6 | upheld, M25 |
| X7 | upheld, D13 |
| X8 | upheld, M18 |
| X9 | upheld, D14 |
| X10 | upheld, D14 |
| X11 | upheld, M26 |
| X12 | opening part upheld, M27; hidden chunks dismissed (display form, quant-editor; every value is computed in a chunk and is in the downloadable script) |
| X13 | upheld, D15 |
| X14 | upheld, D9 |
| X15 | upheld, D16 |
| X16 | duplication upheld, M24 (redundancy, not Major); "does not show what `fst` changes in the candidate set" dismissed: @tbl-divergence-grid gives $\bar f^L_{AB}$, $\tilde f$ and the components by $F_{BN}$, which supports `03:48-52` on divergence |
| X17 | upheld, D10 |
| X18 | upheld, M25 |
| X19 | upheld, D11 |
| X20 | upheld, D17 |
| X21 | upheld, D14 |
| X22 | upheld, D14 |
| X23 | dismissed: the table and its caption are scoped to the stage-1 to stage-2 hand-off, where a missing `fL` only returns `NA` pool thetas (`R/01_metrics.R:123`); the line-level routes are separate entry points that stop explicitly (`R/12_search.R:184`) |
| X24 | upheld, M26 |
| X25 | dismissed: `03:456-458` declares the average unmeasured and no claim rests on it (criterion 6). Recomputed here: means 0.292, -0.296, 0.103, s.d. 0.13-0.14 over 1000 effect draws |
| X26 | opening part upheld, M27; A labels dismissed (listed where the cited section says) |
| X27 | upheld, D15 |
| X28 | upheld, D8 (table, "maintained") and D9 (comparator) |
| X29 | unwritten identity $GD_T = GD_{WS} + GD_{BS}$ upheld within D11; the rest dismissed (component names and the "paid by $GD_T$" wording are those of 02 and 05b, cited at `03:325-328`) |
| X30 | (a), (b) upheld, D16; (c) dismissed (`X` and `fL` recipes shown at `03:399`, `03:494`); (d) M18; (e) M23 |
| X31 | upheld, M27 |
| X32 | stage 1/2 upheld, M23; other terms dismissed (each carries a pointer to its owner) |
| X33 | dismissed, as the hidden-chunk part of X12 |
| X34 | upheld, M25 |
| X35 | upheld, D11 |
| X36 | upheld, M26 |
| X37 | upheld, M18 |
| X38 | dismissed: the callout's statements are not shown wrong here beyond D14; its ordering is a preference |
| X39 | upheld, M20 |
| X40 | dismissed: confirmed that `book/_quarto.yml:110` (`message: false`) hides the message, but no sentence says it is displayed and "warns" is true (emitted in my run). Output display, for quant-editor |
| X41 | dismissed: figure form (quant-editor). Overdraw seen in the PNG; no text is contradicted |
| P1 | upheld, D15 |
| P2 | upheld, D16 |
| P3 | upheld, D16 |
| P4 | upheld, D10 |
| P5 | upheld, D11 |
| P6 | upheld, M25 |
| P7 | upheld, D13 |
| P8 | upheld, M26 |
| P9 | dismissed, same reason as X25 |
| P10 | no finding against 03; the sentence is in 05 (03-C8, Owed) |
| P11 | upheld, M27 |
| P12 | dismissed: figure form (quant-editor). Confirmed in the PNG that the 0.40 bar crosses the legend |

## SPECIALIST IDS

| ID | Ruling |
|---|---|
| R1 / R2 / R3 / R4 / R5 / R6 | D8 / D9 / D18 / D12 / D10 / D11 |
| R7 | dismissed: the expectations are derived in the text; recomputed on 200 seeds, mean changes within 0.04 Monte Carlo s.e. of 0.0666. A missing assertion fails no criterion |
| R8 | dismissed, as X25 |
| R9 / R10 | M21 / M24 |
| R11 | dismissed: the typed constants agree with the code |
| R12 | dismissed: no random draw between `set.seed()` and `rnorm()` |
| R13 / R14 | D19 / D13 |
| R15 | repository hygiene, not a finding against the text: `book/_freeze/03-simulating-crosses/execute-results/typ 2.json` is tracked and stale (hash `148136cf...`); 288 tracked paths match the duplicate pattern repository-wide |
| R16 / R17 | = 03-C8 / 03-C2 |
| B1 / B2 / B3, B4 | D8 / D9 / D17 |
| B5 | no finding (non-decisive, listed under NOT VERIFIED) |

## OPEN IDS AND OWNERS

**Chapter 03, writer:** D8, D9, D10 (caption and prose), D11, D12, D13, D14, D16, D17, M18, M19, M20, M21, M22, M23, M24, M25, M26, M27.

**Chapter 03, programmer:** D10 (reference values and figure chunk, with the writer), D15, D18, D19; any chunk the writer's D11 or D16 changes need. Hygiene item R15 (not an ID).

Editing 03 re-executes it. All its draws are seeded (`simulate_lines()` internally, `set.seed()` at `03:426` and `03:691`; no AlphaSimR or MaCS), and a fresh run here returned the frozen values checked (0.32809, 0.32586, 0.681 %, 0.3617). New code placed between a seed and its draw would move numbers recorded in THREAD and in 06.

**Continuity items by owning chapter**

| C | Sev. | Owner | Disposition |
|---|---|---|---|
| C1 | H | 03 | D8 |
| C2 | H | 08 | Owed (`08:418-420`, verified) |
| C3 | H | 12 | Owed (`12:478-480`, verified) |
| C4 | M | 03 | D9 |
| C5 | M | 03 | D13 |
| C6 | M | 03 | D14; follower `08b:1164-1165` Owed to 08b |
| C7 | M | 02b | **fix now** (`02b:1248-1251`, verified: 03 only asserts lines and `X` of `simulate_pools()`, it does not build it) |
| C8 | M | 05 | Owed (`05:19-22`, verified) |
| C9, C10, C11, C12 | L | 03 | M21, M22, M19, M24 |
| C13 | L | 10b | Owed (`10b:141-144`, verified) |
| C14 | L | 07 | Owed (`07:669-671`, verified) |
| C15 | L | 03 | M23 |

**Followers of 03 findings elsewhere**
- 02b, fix now, same pass as C7: `02b:65-71` says `simulate_pools()` "returns the same homozygous lines" with no condition (D12); true and asserted at 02b's own arguments only. 02b's draws are seeded (`simulate_pools(seed = )`, `set.seed()` at `02b:290`, `02b:1138`) and it calls no AlphaSimR, so re-execution is reproducible by construction (not re-run here).
- 11b, Owed: `11b:122-123` repeats "this book's own specification" (D17).
- No item is owed to index, 00, 01, 02 or 05b. The 90 items already in THREAD stand.

**Inherited Owed items naming 03:** 02 and 05b entries ("maintained", "preserved") open as D8; foundations-C3 open as D9; foundations-C7 / R1-C7 open as M24; f-range rounding closed (the 01 and 03 freezes both print 0.8318); 05-C13 satisfied on the 03 side (`03:153-156`), 05 side is C8.

## WHAT WAS VERIFIED

Scripts in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch03/v/` (`setup.R` loads the working-tree package with `pkgload::load_all` and the definitions of `book/_common.R`; R 4.6.2).

- Whole chapter -- `run.R` (purl of the qmd, all chunks): ran to the end; grid row at 0.15 het 0.3616896, $GD_{BS}$ 0.0335968, $GD_T$ 0.3280928; changes -0.1323248, 0.0674192, -0.0649056; ratios 1.038727 and 1.962717; replicate ratios 1.0047 / 2.0026 (s.d. 0.0864 / 0.0856); het 0.3650644 (s.d. 0.003287) and 0.3650666 (s.d. 0.005890), paired 2.15e-6 (s.e. 4.0e-4); max |cor - R| 0.1397; rank 48; sum(G) -4.18e-11 (relative 1.5e-15).
- D15 -- `run.R`: `par("usr")` upper x 0.32766; whole 0.3280928; max subset 0.32748854; 0 of 400 subsets at or above; gap 2.93 subset s.d., 58.6 s.e. Both frozen PNGs viewed.
- D11 -- `run.R`: max |r2 - (1 + 1/r1)| over 200 grids 4.44e-16.
- D18 -- `chk1.R`, seeds 1-200: `qr` ranks 48 (196), 49 (4: seeds 4, 24, 152, 155); eigen rank 48 at seeds 1, 4, 24, 152, 155, $\lambda_{48}/\lambda_1 \ge 0.518$.
- D12 -- `chk1.R`, seeds 1-30 per `fst`: identical 30, 30, 30, 30, 26, 0; failure equals "a draw in {0,1}" for every seed. At `book_cfg` 6 frequencies clamped, max shift 9.9995e-7.
- D10 -- `chk1.R`, `set.seed(7)`, 2000 redraws given seed-1 $p^{*}$: expectation 0.3615672; means 0.361537, 0.361695, 0.361744; s.d. 0.001527, 0.002931, 0.005316.
- Expected change (`03:360-363`) -- `chk1.R`: $GD_{BS}$ 0.066582 (z 0.03), $GD_T$ -0.066580 (z -0.01), $GD_{WS}$ -0.133161 (z -0.04) against 0.066576; unbounded value 0.06935 is 10 to 25 s.e. away.
- Beta variance, $F_{BN}/(2-F_{BN})$, $E[GD_{BS}] = Fp^*q^* + (1-F)p^*q^*/n$ -- derived: $a+b+1 = 1/F$; two independent pools of $n$ homozygous lines add $p_k(1-p_k)/n$ with expectation $(1-F)p^*q^*/n$; agreement with `05b:813-848` at $n_A = n_B$.
- D16 -- `chk2.R`, outputs as quoted in the finding.
- D9 -- `chk2.R`, `book_cfg` seed 1: between-pool het 0.3622 to 0.3647, distinct within-pool crosses 0.3550 to 0.2172, excess over random-mating mid-parent 0.021350 to 0.156188, equal to $2\,GD_{BS}$ at every grid point.
- D13 -- `chk3.R`, seeds 1-20, outputs as quoted.
- M25 -- `run.R`: table ratios 0.0304, ..., 0.1024, ..., 0.2725; sampling share 0.662 at 0.02, 0.185 at 0.15.
- D17 -- `curl` of the Europe PMC full-text XML of PMC5025560: Eq. 7 and the phrase "the Balding-Nichols model gives the allele frequency ... as a Beta distribution" read.
- D8, D9, D13, D14 and continuity items -- passages read at the lines cited.

## NOT VERIFIED

- Full text and erratum of @balding1995 -- not available. Non-decisive beyond the clause already failed in D17.
- @vanraden2008 primary text (`03:536-537`) -- abstract and secondary only (refcheck). Non-decisive.
- `sel_exact()` non-convergence at the teaching scale and certification of `ocs_bound()` (`03:470-473`) -- not re-run; owned by 10b. Non-decisive.
- Typst and PDF rendering, `docs/`, rank behaviour under another BLAS -- no render run. Non-decisive.
