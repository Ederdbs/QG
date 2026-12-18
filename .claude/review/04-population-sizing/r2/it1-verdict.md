# 04-population-sizing -- round 2, iteration 1, verdict

Chapter `book/04-population-sizing.qmd` (1190 lines), branch `review-round2`. Reports consumed: it1-audit (R1-R12),
it1-refs (B1-B9), it1-continuity (C1-C11), it1-nature (X1-X39, advisory), it1-panel (P1-P13, advisory).
Round-1 reports not used. Scratch: `.../scratchpad/ch04/v/` (a.R ... f.R), installed `hybdiv`, R run from the scratchpad.

VERDICT: REJECTED

PREVIOUS IDS (re-review only)
- Not applicable (iteration 1 of round 2).

## DISQUALIFYING FAILURES

- **04-D1** [criteria 3, 4, 6] 04:42-45, 699-711, 781-847, 1034, 1049-1051 -- The "central practical result" (objectives
  saturate at very different N) rests on N90, which for any curve of the form 1 - c/N is fixed by the grid ends. The chapter
  discloses dependence on the upper end (04:706-707) and not on the lower end, which moves it more. Recomputed on the cached
  SSD rows (N max 390): N90 of D = 90 (grid start 10, as printed), 210 (start 30), 270 (start 50), 270 (start 70); N90 of
  min(p, 1-p) = 90, 170, 170, 210. With the grid starting at 50, D "saturates" at 270, the same N as the k = 5 recovery row.
  The closed-form analytic values for E[D] = 1 - 0.875/N are 81.3, 177.3, 232.1 for starts 10, 30, 50. The contrast is then a
  statement about a relative criterion (90% of an end-to-end gain) set against an absolute one (mean P >= 0.95), and the
  ordering "D before recovery at k = 5" is produced by the grid design, not found. What survives is the k-dependence of
  recovery (closed form: 35, 186, 2231, 11660 plants at k = 3, 5, 8, 10), which is an identity. The bracket (04:784-797) does
  not capture this, because the end means are the definition. The chapter's own `1 - D = a + c/N` structure
  (weighted fit a = 0.00927 (s.e. 0.00016), c = 0.8926 (0.0196), recomputed) is not used. The position of the claim in the
  opening, the heading, the working-numbers table and 04b:1071-1074 all carry it. Consumes X2, X12, X25, X37, P1.
- **04-D2** [criteria 3, 4] 04:583, 613-621, 639-642 -- The heading and the sentence "This follows from a model input ... the
  loss of P2 ancestry is built into the scheme" attribute the whole bulk deficit to the weights beta = 6. The bulk also
  samples parents with replacement (R/06_f2size.R:373), which is resampling drift with no selection. Control run (new
  simulation, 2 cM map, distortion active, bulk with beta = 0, 40/40/30/20 populations at N = 10/30/110/390, seeds
  900000 + 100 N + i): D = 0.8006 (s.e. 0.0099), 0.9232 (0.0026), 0.9699 (0.0011), 0.9848 (0.0005), against cached SSD 0.9028,
  0.9614, 0.9820, 0.9886 and cached bulk(beta = 6) 0.7380, 0.8859, 0.9391, 0.9540. Resampling alone accounts for 62%, 51%,
  28%, 11% of the bulk-minus-SSD deficit. At N = 10 and 30 the beta = 0 bulk is already below every other scheme in the cache
  (syn2 0.8472, 0.9391), so "lowest D of the five schemes at 20 of 20" would hold at small N with no selection. The bulk lines
  are also not N independent lines (eq-sizing-div needs independence), so "N" does not mean on the bulk curve what it means on
  SSD. The "6.7 to 20.9 standard errors" (recomputed: 6.65 to 20.88, 20 of 20 positive) test a construction, not the effect named in the heading.
  Causation is inferred without the control. Consumes X1, X16, P2.
- **04-D3** [criteria 3, 4, 6] 04:688-697 (and 313-318, 801-802 of the Syn rows) -- "Against linkage drag the instrument is an
  intercrossing cycle, not field area" is a recommendation about drag, supported only by the mean junction count per haplotype
  of unselected lines. That count does not depend on N by construction (no selection acts on it), so the flat slope in
  @tbl-sizing-block-length is expected and could not have failed; linkage drag (the donor segment kept around a selected
  target) is not measured, and 04b:568 (alt text of fig-bc-policies) says drag at BC3 falls with population size. The cost of
  the recommended instrument is in the chapter's own grid and is not reported: Syn1 and Syn2 are below SSD in D at 20 of 20
  grid sizes, each difference more than 2 s.e. (mean -0.0058 and -0.0124; at N = 10 -0.0242 and -0.0556; at N = 110 -0.0054 and
  -0.0090; recomputed from f2_results.csv), and syn2 is "lowest other" in every row of @tbl-sizing-bulk-vs-ssd. The dashed
  curve in @fig-sizing-diversity is the SSD expectation drawn against all five schemes. An omitted cost visible in the
  chapter's own data is an omitted limit. Consumes X3, X15, X39, P5, P6 (and the by-construction point of P12).
- **04-D4** [criteria 1, 5] 04:844, 867, 1044 (caption 04:783 "rounded") -- @eq-sizing-n95 gives the plants needed for
  P >= 0.95, an integer; the chapter prints `round()` of it. Oracle (explicit search): k = 3: 34.254, printed 34, smallest N 35, P(34) = 0.94888;
  k = 5: 185.40, printed 185, smallest N 186, P(185) = 0.94968; k = 8: 2230.42, printed 2230, smallest 2231; k = 10: 11659.14, printed
  11659, smallest 11660. All four printed values are below the 0.95 the column header and "closed form gives 185 plants"
  (04:866-867) say they reach. The qualitative inference (closed form understates the grid, 186 against 270) is unaffected;
  the number is wrong, and no chunk checks the equation against a literal search. Consumes R1.
- **04-D5** [criterion 7] 04:77-90, 180 -- "The junction recursion of SA7, which is this chapter's own, gives ... (2 + g/2)L" claims
  a result that is published. Checked here against the open copy of Teuscher & Broman 2007 (Genetics 175:1267, pdftotext of
  kbroman.org/pdfs/teuscher2007.pdf, Table 1): map expansion of a 2^n-way IRIP(s) by selfing is n + (s+1)(1 - 2^-n); with n = 1
  and s = g + 1 (s = 1 is the F2 made by intermating the F1) this is (g+4)/2 = 2 + g/2, the chapter's expression, and the text
  says one obtains a slightly less than one unit increase per added intermating generation (0.5 for n = 1, the chapter's 0.5L per
  Syn cycle). The values for plain selfing (2 at fixation; 1, 1.5, 1.75 at F2-F4, Broman 2012 Table 5, from it1-refs, not
  re-read) are the same recursion. Neither source is cited, Fisher (1954) is named only for the junction count, and the
  chapter denies Winkler et al. as its source. The recursion itself is correct (recomputed: L + gL/2 + L; Syn1 2.25L, SSD 1.75L).
  The defect is the priority claim and the missing source, not the algebra. Consumes B2, X17.

## NON-DISQUALIFYING OBSERVATIONS

Eleven or more of these accumulate; the verdict does not depend on them. All are open.

- **04-M1** 04:1002-1012, 1029, 1038 -- F1 "minimum" = expected parental alleles lost < 1, and "that is the whole F1 sizing
  argument". Recomputed under the chapter's own independence assumption: n = 10: E lost 0.977, P(no allele lost) 0.376, so 0.624
  chance of at least one loss; n = 9: E monomorphic 0.928, P(no monomorphic locus) 0.395; n = 14: 0.941; n = 15: 0.970. The criterion
  is declared, so this is not a violated assumption, but "minimum" and "the whole argument" claim more than a mean criterion
  gives. Report the probability. Consumes X4, X38, P4.
- **04-M2** 04:459-487, 531-537 -- gap regressed linearly on N (weights n_rep/s^2 with s estimated from 10-40 replicates, treated as
  known; z = -1.998 printed as "-2"), when the structure is gap = a + b/N. Recomputed: 1 - D = 0.00927 (0.00016) + 0.8926 (0.0196)/N,
  neutral c = 0.875. "No limit of D was computed" (04:486-487) is then answerable. The conclusion ("more plants barely reduce the
  bias") stands. Consumes X5, P8.
- **04-M3** 04:328-340, 397-404, 501-537, 539-550, 656-659 -- comparisons without dispersion: junction-deficit table has no s.e. (audit
  recomputation: ssd -3.78 (0.27), ssd_attr -3.35 (0.19), bulk -5.61 (0.24), syn1 -5.14 (0.15), syn2 -6.36 (0.21)); the grid arm of
  @tbl-sizing-twin has none (recomputed 0.00071 at N = 110, 0.00055 at N = 390); the "5%" and "1.1 s.e." are single-seed values;
  "103%" for ssd_attr has no s.e. (sums recomputed: 0.0770 against 0.0790); the 2 cM neutral-versus-grid yardstick is the
  between-panel s.d. 0.84 where the s.e. of the difference (about 0.33) belongs; block-length slopes are unweighted OLS on
  means of 10-40 replicates, and syn2 is 1.99 s.e. printed "2". Conclusions hold in every case. Consumes R8, X6, X11, P10, P12.
- **04-M4** 04:430, 440, 583, 603, 871-872, 893-895, 535-550, 552-566, 78-83, 313-318, 521, 631, 633, 475 -- results stated in headings,
  prose or alt text with no assertion: `bulk_lowest_all` computed and unused (true: margin 6.65 to 20.88); "below the distortion-free
  curve at every N" ; "no grid N reaches the target" for k >= 8; alt-text assertions `round(P,1)==0.5` and `round(P,2)==0.06` hold on the
  chapter seed and, per the audit's 40 seed sets, together in 25 of 40 (not re-run here); the fig-ancestry sentence "the departures that remain sit at the three distorters"
  is a one-population statement (audit: fails on 3 of 40 pairs) and the shoulders beside the distorters are not named; the
  junction recursion (2 + g/2)L and "factor of two" are typed, not asserted; N = 110, 390, 30 are typed where the chunks use vectors. Consumes R3, R5, R9, R11, X8(iii), X30(caption).
- **04-M5** 04:1137-1162 -- bridge section. A 10-line subset carries a finite-set penalty (1/10 - 1/N)(f_d - f_o) against the panel
  (recomputed on the chapter's three panels: predicted 0.0287, 0.0395, 0.0424 against observed panel-minus-random 0.0281, 0.0395,
  0.0431; f_d about 0.93, f_o about 0.50), so "the greedy subset did not exceed the GD of its panel" is close to guaranteed by
  subset size, and the chapter cites that bias at 04:217 but not here. The sentence is a single-draw statement with no assertion
  (audit: greedy exceeds the panel in 3 of 60 panels, all at n_F2 = 30, maximum 0.3%). The honest hedge ("does not establish a
  ceiling") limits it; the right comparator is the same-size random subset (alpha), which the table already carries. Not
  upheld: audit R4 second half, "a selection can have alpha < 0": the frozen 06 table shows greedy_div alpha = -0.01344, so 04-M18 of
  round 1 is closed. Consumes R4 (first half), P7, X7, X21, X34.
- **04-M6** 04:1019-1058 -- working-numbers table: the p_hat row gives no N because no precision target is ever stated ("set by the
  precision required for p_hat"); the F2 values (270, 390) are SSD without attrition while the chapter's own ssd_attr keeps 70-75% of
  plants; the F4 and D rows are not sizes. Declared honestly, but a row without a criterion is not a working number. Consumes P11, X13 (table part), X23(d).
- **04-M7** 04:713-725, 849-876, 1030 -- the recovery number is the mean of P over random locus sets for one distorter configuration.
  Recomputed (40 000 SSD lines, 2 cM, distortion active, seed 11; per-marker P(P2P2) 0.174 to 0.443, mean 0.415 against neutral 0.4375;
  20 000 random k = 5 sets, seed 12): per-set N95 quantiles (5, 25, 50, 75, 90, 95, 99%) 184, 200, 225, 273, 345, 402, 524, maximum 943.
  At N = 270 the mean P is 0.956 but 73.8% of sets reach 0.95; 95% of sets need about 402. For k = 3 at N = 50, 86.1% of sets reach it.
  The estimand (probability for loci drawn at random) is declared, so this is not a failure; the heterogeneity across loci, the
  fact that closed form (fixed q) and grid (mean over sets) are different estimands under distortion, and the sensitivity of 270 to
  distorter strength and position are not reported. Consumes P3, X14. (Dismissed from X19: the grid-discretisation worry. The bracket lower bound, 230, exceeds the closed form 186 by more than one grid step.)
- **04-M8** R/06_f2size.R:1-8, 19-20, 441, `block_lengths()` doc -- package text contradicts the chapter (mean block lengths unaffected by
  interference against SA4; "wide cross between divergent heterotic groups" against 04:23-40; `min_minor_freq` "saturates earlier than
  diversity retained" against the bracket 30-350; block length "depends only on meioses"). Also SA5 "exact" against the 60-try
  fallback (R/06_f2size.R:202, 250), frequency unmeasured. Outside the chapter file. Consumes R12, X9, X35.
- **04-M9** 04:972-1000; R/06_f2size.R:610-615; tests/testthat/test-f2size.R; man/f1_sizing.Rd -- the table prints the column
  `expected_loci_lost`, which holds parental alleles lost, beside `expected_loci_monomorphic`, the loci count the text insists on
  separating; `p_loss_per_locus` is not defined in the caption. Renaming the column touches the package (and its test and Rd), so a
  display rename in the chunk or a package change must be decided. Consumes X28, X36.
- **04-M10** 04:121, 160-163, 252-257 -- the distortion engine, on which the headline results depend, is never verified (all checks are neutral)
  although an exact one-locus recursion exists (recomputed here for the zygotic locus: F4 heterozygosity 0.1957, not 0.125; the audit-panel
  values 0.175, 0.250, 0.280 for the three distorters agree with the simulated 0.173, 0.251, 0.282); SSD is called "neutral reference, no
  selection" and "all ending with H = 0.125" while the grid runs with distortion active. Consumes P9.
- **04-M11** 04:930-934 -- "The grid cannot resolve the marginal gain of a single step of 20 plants there" is a blanket statement; of the
  15 steps past N90, 14 are within 2 s.e., the step 250 -> 270 is +0.00195 (s.e. 0.00063, 3.1 s.e.; recomputed). The expected neutral
  gain per step falls from 0.0018 to 0.0001, so the table shows resolution, not saturation. Consumes R2.
- **04-M12** citations (criterion 7, non-decisive; refcheck full text where noted): 04:123-124 "Ga1 gene acts through male function"
  [zhang2018, full text: a locus with male and female components; ZmGa1P the cloned pollen determinant] (B1); 04:127-129 pooled 17% of
  lu2002 is below the abstract's lowest per-population value 19%, both reproduced (B4); 04:713-714 "the classical number ... [sedcole1977]"
  stated as "is" with abstract-only access (B6); 04:71-73 "chosen to approximate a composite maize map" names no map (B8); lee2002,
  winkler2003, falque2009 and haldane1919 UNVERIFIED beyond the abstract or not reached (B3, B5, B7). Two bib entries (teuscher2007,
  broman2012) are needed for 04-D5. None of these numbers enters a result.
- **04-M13** 04:1060-1061 -- the selfing convention F^(t) is cited to @sec-hp-inbreeding; it is in @sec-hp-cycle (00:86-100, checked: the
  paragraph sits under the heading at 00:67 and 00:88 itself sends only the definition of F to @sec-hp-inbreeding). Open since round 1
  (00-C2). Value in the table (F = 0.75, 0.875) is right. Consumes R6, B9, C1.
- **04-M14** 04:1181-1183 -- "@sec-limits is where the same question is asked about the variance ... a different conclusion about what is
  recoverable": 11c does not ask how many plants or what a panel can recover (no match for recover/restore/sec-sizing). Consumes C2.
- **04-M15** within-chapter continuity: C4 (04:35-37 lists A6 as "not used", 04:1082-1089 departs from the frozen base: one position needed);
  C5 (00:232 describes S2 as "DH induction", 04 sizes selfing, not DH: 04 opening or 00, one clause); C6 and X20 (the "N equivalent"
  column of @tbl-sizing-ssd-grid, 04:426, is used 640 lines before its definition and its warning, with no pointer: 77 plants "equivalent" to 390);
  C7 (04:217 cites @sec-baseline, a later chapter, without a "later" marker).
- **04-M16** clarity and economy (recorded, not scored on science): opening ordered for a reader of the book (A1-A8 map before any result;
  H, D, SSD, junction, block length used before definition, 04:23-45, 175-183, 201-205, 233, 664, 695) and the verification block before the
  first result; SA3 carries a 20-line literature digression ending in UNVERIFIED; process remarks ("the design is the first one run")
  inside the prose; tbl-sizing-saturation needs a 230-word caption and mixes criteria per row; derivation of eq-sizing-div has no plain-language
  sentence on independence and the (1 - H) factor. Consumes X22, X23, X24, X26, X27, X32, X33, P13.
- **04-M17** repository hygiene -- tracked " N" duplicates (CLAUDE.md invariant `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` must be
  empty): for this chapter `book/_freeze/04-population-sizing/execute-results/typ 2.json` (stale hash), `figure-html/fig-sizing-multilocus-1 2.png`,
  `figure-typst/fig-sizing-diversity-1 2.svg`, `figure-typst/fig-sizing-multilocus-1 2.svg`, `docs/04-population-sizing 2.html`,
  `docs/04-population-sizing_files/figure-html/fig-sizing-multilocus-1 2.png`, the `.claude/review/04-population-sizing/* 2.md` files; orphan
  untracked `docs/.../figure-typst/unnamed-chunk-{9,11,13}-1.svg`. A sweep never touches tracked files; `git rm` needed. Consumes R7.
  (Not verified here: I ran no git command.)
- **04-M18** 04:783-797 -- caption of @tbl-sizing-saturation does not state the restriction `below` N < crossing, `above` N >= crossing of
  `n90_bracket`; the threshold variance ignores covariance of end means with the points. Numerically inert (audit: same brackets). Consumes R10.

## Ruling on every external-advisory ID

Upheld -> my ID; merged duplicates cite all IDs. "Dismissed" gives the reason.

| ID | Ruling | Reason / target |
|---|---|---|
| X1 | upheld | 04-D2, verified by control run |
| X2 | upheld | 04-D1 |
| X3 | upheld | 04-D3 |
| X4 | upheld | 04-M1 |
| X5 | upheld | 04-M2 |
| X6 | upheld in part | 04-M3 (s.e. on grid rows). Dismissed: request to extrapolate the deficit to zero spacing; the chapter says only that it was not looked for |
| X7 | upheld | 04-M5 |
| X8 | split | (i) legend overprint, (ii) type = "b" dashes: form, quant-editor, dismissed here. (iii) one-population caption sentence: 04-M4 |
| X9 | upheld | 04-M8 |
| X10 | dismissed | the identity is verified live and the hedge is accurate; independence of lines is declared in the sketch (04:213). The independence failure for the bulk is handled in 04-D2 |
| X11 | upheld | 04-M3 |
| X12 | upheld | 04-D1 (and 04-M11 for the steps table) |
| X13 | dismissed in framing | scope is declared (SA9, callout 04:148-158, 04:1178-1183); trait response and cost are excluded by declaration, not silently. Table part -> 04-M6 |
| X14 | upheld | 04-M7. Sensitivity runs are not required while the chapter scopes the number to one configuration, as it does at 04:148-158, 869 |
| X15 | upheld | 04-D3 |
| X16 | upheld | 04-D2 (Major in my ruling, not Minor: the heading reports as a result a deficit that the control run shows is 11-62% resampling) |
| X17 | upheld | 04-D5, verified against Teuscher & Broman Table 1 |
| X18 | dismissed | figure form (legend, dashed closed form): quant-editor |
| X19 | dismissed | the bracket (230 to 290) lies above the closed form 186 by more than one grid step; same-grid comparison already done for k = 3 (04:859-862) |
| X20 | upheld | 04-M15 (with C6) |
| X21 | upheld | 04-M5 |
| X22 | upheld as non-disqualifying | 04-M16 |
| X23 | split | readability -> 04-M16; "precision of p_hat" row without criterion -> 04-M6 |
| X24 | upheld as non-disqualifying | 04-M16 |
| X25 | upheld | 04-D1 |
| X26 | upheld as non-disqualifying | 04-M16 (table layout is also quant-editor's) |
| X27 | upheld as non-disqualifying | 04-M16 |
| X28 | upheld | 04-M9 |
| X29 | dismissed | figure form: quant-editor |
| X30 | split | form dismissed (quant-editor); caption "sit at the three distorters" -> 04-M4 |
| X31 | dismissed here | notation clash list belongs to 90-notation (C9, Owed to 90) |
| X32 | upheld as non-disqualifying | 04-M16 |
| X33 | upheld as non-disqualifying | 04-M16 |
| X34 | upheld | 04-M5 |
| X35 | upheld | 04-M8 |
| X36 | upheld | 04-M9 |
| X37 | upheld | 04-D1 (arithmetic reproduced: 81.25 / 177.3 / 232.1; fit a = 0.00927, c = 0.8926) |
| X38 | upheld | 04-M1 (0.624, 0.059 at n = 14, 0.030 at n = 15 reproduced) |
| X39 | upheld | 04-D3 (Syn2 below SSD at 20 of 20 sizes reproduced) |
| P1 | upheld | 04-D1 (N90 90, 210, 270, 270 for grid starts 10, 30, 50, 70 reproduced; pmin 90, 170, 170, 210) |
| P2 | upheld | 04-D2 (64%/47%/20%/13% in the panel against 62%/51%/28%/11% here: different seeds, same size of effect) |
| P3 | upheld | 04-M7 (quantiles reproduced: 188/203/229/276/348/406/529 against 184/200/225/273/345/402/524; 72.5% against 73.8%) |
| P4 | upheld | 04-M1 |
| P5 | upheld | 04-D3 |
| P6 | upheld | 04-D3 (cached D deficits reproduced; the fresh recovery runs of the panel not re-run) |
| P7 | upheld | 04-M5 (formula and three predicted values reproduced) |
| P8 | upheld | 04-M2 (a = 0.00927, s.e. 0.00016 reproduced; panel's 0.00927/b 0.0176 not re-run) |
| P9 | upheld | 04-M10 (zygotic F4 heterozygosity 0.1957 reproduced by recursion) |
| P10 | upheld | 04-M3 |
| P11 | upheld | 04-M6 |
| P12 | upheld | 04-D3 (by-construction independence of N) and 04-M3 (unweighted slope s.e., z = 1.99 printed 2) |
| P13 | split | package contradictions -> 04-M8; legend overlap: quant-editor; label density -> 04-M16 |

Audit and refs IDs not in the X/P tables: R1 -> 04-D4; R2 -> 04-M11; R3, R5, R9, R11 -> 04-M4; R4 -> 04-M5 (first half) and closed (second half); R6 -> 04-M13;
R7 -> 04-M17; R8 -> 04-M3; R10 -> 04-M18; R12 -> 04-M8; B1, B3-B8 -> 04-M12; B2 -> 04-D5; B9 -> 04-M13.

## Continuity items: owner of each C, and what can be fixed now

Earlier chapters (index, 00, 01, 02, 02b, 03, 05b): fix now. Later chapters: Owed.

| C | Fix in | Status |
|---|---|---|
| C1 | 04 (04-M13) now; 04c later | 04 part: open. 04c:799-800 (same retarget): Owed to 04c |
| C2 | 04 (04-M14) now; 11c keep true | open in 04; no 11c change unless the pointer stays as written |
| C3 | 05 | Owed to 05 (05:21-26 list of departures, and 03 now maps its generator) |
| C4 | 04 (04-M15) | open |
| C5 | 00 or one clause in 04 | **fix now, outside this chapter if done in 00:232**; or in 04 (04-M15) |
| C6 | 04 (04-M15, with X20) | open |
| C7 | 04 (04-M15) | open |
| C8 | 04b | Owed to 04b (04b:54-55 "the minor allele frequency" should be 04's min(p, 1-p)) |
| C9 | 90 | Owed to 90 (local-symbol note of the sizing block: d, r, g, H, P, n) |
| C10 | index | **fix now, outside this chapter**: index.qmd:133-134 ("a panel cannot be selected back up to variation it never sampled") is broader than 04:1161-1162 |
| C11 | 08 | Owed to 08 (08:418-419 credits 03 with a genetic map) |

Also Owed once 04-D1 and 04-D3 are fixed: 04b:54-56, 756, 1011-1012, 1071-1074 (restates "diversity saturates earlier than recovery") and 04b:568
(drag falls with N, against 04-D3); 90-notation:446 cites eq-sizing-n95 only (no number). THREAD entry 04 quotes "closed form 185" and "within 2 s.e. of zero step by step": update when the entry is next edited.

Items to fix now outside the chapter file: `index.qmd:133-134` (C10); `00-hybrid-programme.qmd:232` (C5, optional if 04 takes it); `R/06_f2size.R`
roxygen and header (04-M8) with `devtools::document()`, then `devtools::install()` before any render; `f1_sizing()` column naming (04-M9) with
`tests/testthat/test-f2size.R` and `man/f1_sizing.Rd`; `book/references.bib` (teuscher2007, broman2012 for 04-D5); `git rm` of the tracked duplicates
(04-M17). Any new per-locus-set output from `multilocus_recovery()` (for 04-M7) must leave the default return unchanged.

## Regeneration

No finding requires regenerating `book/data/f2_results.csv` or `f2_multilocus.csv`. I re-ran `f2_run_experiment(f2_opt)` here (41 s, scratch): both CSVs are
byte-identical (md5 2ead873d... and cd03bed3...) to `book/data`. The reproducibility statement of the chapter holds; the cache is not an external result.
Every new arm the findings ask for can be computed live with its own `set.seed()` immediately before the draw, as the chapter already does for recovery:
the beta = 0 bulk arm (04-D2; `run_scheme("bulk", ..., opt = within(f2_opt, beta_bulk <- 0))` runs as is), the drag-at-target measurement (04-D3), per-set recovery (04-M7).
If the author instead adds an arm inside `f2_run_experiment()`, the cache must be regenerated and the single `set.seed(opt$seed)` at its top means an arm inserted before
the existing ones shifts every cached number (append last, or give the arm its own seed); every hard-coded value of the chapter (alt text 0.74, brackets, 270, the asserted
constants at 04:9-12) must then be rechecked. Editing the qmd re-executes the chapter (about 35 s per format) and requires `make_downloads.R` and a full render.

## WHAT WAS VERIFIED

- Closed-form N95 and the ceiling: `a.R`, k = 3, 5, 8, 10 -> 34.254, 185.400, 2230.421, 11659.14; printed (round) values give P = 0.948875, 0.949676, 0.949972, 0.949998; ceilings 35, 186, 2231, 11660 give 0.95316, 0.95048, 0.95004, 0.95001.
- N90 dependence on grid ends: `a.R` on `f2_results.csv` SSD rows: lower end 10/30/50/70 -> D 90/210/270/270, pmin 90/170/170/210; upper end 190/290/390 -> D 70/90/90; analytic 81.25/177.27/232.14.
- `1 - D = a + c/N`, weights n_rep/s^2: a = 0.009269 (0.000162), c = 0.8926 (0.0196).
- Syn cost: SSD vs Syn1 vs Syn2 vs bulk D at N = 10, 30, 110, 390 from the cache (0.9028/0.8786/0.8472/0.7380; 0.9614/0.9498/0.9391/0.8859; 0.9820/0.9766/0.9730/0.9391; 0.9886/0.9859/0.9805/0.9540); Syn1 and Syn2 below SSD at 20 of 20 sizes, 20 of 20 beyond 2 s.e.; mean -0.00584, -0.01244.
- Resampling confound: `c.R`, 6 cores, bulk with beta = 0: D 0.8006 (0.0099), 0.9232 (0.0026), 0.9699 (0.0011), 0.9848 (0.0005); share of bulk-SSD gap 0.620, 0.507, 0.281, 0.111. Bulk margin to next scheme 6.65 to 20.88 s.e., positive at all 20 sizes.
- Per-set N95 distribution: `b.R`, seed 11 (40 000 SSD lines, 2 cM, distortion active) and seed 12 (20 000 random sets): q mean 0.4150; k = 5 quantiles 184/200/225/273/345/402/524, max 943; at N = 270 mean P 0.956, 73.8% of sets >= 0.95; k = 3, N = 50: mean P 0.970, 86.1% of sets.
- F1 probabilities: `d.R`: n = 9, 10, 14, 15 -> P(no allele lost) 0.141, 0.376, 0.941, 0.970; P(no monomorphic locus) 0.395 (n = 9), 0.629 (n = 10).
- Bridge finite-set deficit: `d.R`, seeds 3 + n: GD panel 0.4824, 0.4926, 0.4938; predicted random deficit (1/10 - 1/n)(f_d - f_o) 0.0287, 0.0395, 0.0424.
- Steps table: `e.R`: 15 steps past N90, 14 within 2 s.e., step 250 -> 270 z = 3.10; ssd_attr sums 0.0770 and 0.0790 (103%); grid s.e. at N = 110, 390 = 0.00071, 0.00055.
- Algebra by hand: Var(dosage) = (1 - H)/4, E[D] = 1 - (1 - H)/N, GD = D/2, N_s = 1/(2 - D) in [1/2, 1], junction recursion 1.75L (SSD F4), 2.25L (Syn1), (2 + g/2)L; coancestry of two F4 plants of one line (1 + 0.75)/2 = 0.875; Haldane 2 cM deficit -2.0%; zygotic-locus F4 heterozygosity 0.1957 (single-locus recursion).
- Teuscher & Broman 2007 Table 1 and the IRIP(s) derivation read in the PDF text (kbroman.org copy): map expansion n + (s + 1)(1 - 2^-n) for IRIP(s) by selfing.
- Cached results reproducible: `f.R` rerun of `f2_run_experiment(f2_opt)`, md5 identical for both CSVs.
- 06 frozen output shows `alpha` = -0.01344 for greedy_div (`_freeze/06-metric-catalogue/execute-results/html.json`); 00:86-100 holds the F^(t) convention under @sec-hp-cycle; 11c has no match for sec-sizing / recover / restore; index:133-134 and 00:232 read as quoted by C10, C5.

## NOT VERIFIED

- Audit R3 (alt-text assertion pass fractions over 40 seed sets, 25 of 40 all four), R4 (3 of 60 panels, greedy above panel), fig-ancestry 39 of 40, spacing and recovery-grid seed-set passes: taken from it1-audit, not re-run here; none is decisive.
- Fresh recovery runs of the panel (P6: 0.959/0.951/0.942 at N = 270) and the neutral-twin multi-seed claim (R8): not re-run; the D deficits that carry 04-D3 were recomputed from the cache.
- Lee 2002, Winkler 2003, Falque 2009, Lu 2002, Sedcole 1977, Haldane 1919: abstract or no access (it1-refs B3-B7); Broman 2012 Table 5 taken from it1-refs. Not decisive for any number; the chapter flags Lee and Winkler as UNVERIFIED itself.
- Tracked duplicates (04-M17): no git command run; taken from the audit.
- Figures were not viewed; legend overlap is quant-editor's.
- Whether 04-D1 is cured by an absolute criterion for D or by dropping the D/min(p) rows from the contrast is the author's choice; not judged.

## FINAL OPEN-ID LIST

For the writer (qmd and bib): 04-D1, 04-D2, 04-D3, 04-D4, 04-D5, 04-M1, 04-M2, 04-M3, 04-M4, 04-M5, 04-M6, 04-M7, 04-M10, 04-M11, 04-M12, 04-M13, 04-M14, 04-M15, 04-M16, 04-M18; M9 chapter side.
For the programmer: 04-M8 (R/06_f2size.R docs, `devtools::document()`, install), 04-M9 (`f1_sizing()` column, test, Rd), 04-M17 (`git rm`, orphan svgs), support code for the new arms of 04-D2, 04-D3 and 04-M7 without changing existing defaults, `make_downloads.R`, full render, freeze and docs refresh.
Owed to later chapters: C1 (04c), C3 (05), C8 (04b), C9 (90), C11 (08), plus the 04b restatements listed above. Fix now outside this chapter: C10 (index), C5 (00 or 04), bib entries, `R/06_f2size.R`.
