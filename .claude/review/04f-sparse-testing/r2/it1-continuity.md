# 04f-sparse-testing -- continuity, round 2, iteration 1 (chapter mode; this file is the only thing written)

Chapter: `book/04f-sparse-testing.qmd` (2,117 lines, the round-2 text; the round-1 report was on a 1,511-line text and is used only to see what was settled). Read: `_quarto.yml`, `90-notation.qmd` (the mating, sparse-testing, joint-allocation and response tables), THREAD entries for 00-10b and the new 04e entry, `STATUS-r2.md`, the round-2 part reports naming 04f (foundations, introduction, metrics, simulation), `it1-continuity.md` of round 1, and the chapters it leans on: 04e (intro, 20-34, 236-262, 308-320, 1040-1048, 1590-1604, 1626-1636, 1748-1765, 1974-2008), 04g (60-66, 125-236, 286-296, 1084-1190, 1226-1236, 1486-1500), 08b (506-530), 05b (1360-1368, 1450-1458, 1620-1636), 02b (110-133), 00 (408-420), 04d (32-38, 1040-1048), 92 (405-415), plus `R/17_sparse_testing.R` and the cached CSVs where a number was checked. `quarto pandoc -t native` was run on the prose of 04f.

Owner key. THIS = 04f changes. EARLIER-NOW = an earlier chapter, fix now. LATER-OWED = a later chapter or appendix, goes to its Owed list. 90 is an appendix after the book and is marked "90, Owed".

## Verdict on the questions asked of a chapter

1. Does the opening say why 04f follows 04e? **Yes.** 04f:117-135 says 04e fixed which crosses with the field held fixed and G x L folded into plot error, this chapter takes the crosses as given and asks where to plant them, and names the joint problem as @sec-mating-open's second gap. 04e:1748-1761 gap 2 is exactly that gap, closed to @sec-joint; 04e:1046-1047 and 04e:2003-2004 hand "the environment axis on its own" to @sec-sparse. The handshake is reciprocal.
2. Does each result taken from an earlier chapter match what that chapter established, under the same assumptions? **Mostly yes, with three exceptions** (04f-C1, C2, C3). Settled since round 1 and now true: the variance mapping to 04e's pool symbols (04f:398-414, with 90's new sparse rows), the CV2/CV1/CV0 cross-mapping and the conditional "CV1 is T2" (04f:610-621, 1237-1238), the line-level estimand (04f:1219-1231, 04f:309-310), the dense-factorial scope (04f:207-216, 1844-1850), the 08b kernels (04f:419-423, 2097-2100), plot heritability cross-referenced (04f:1263-1266, but see C5), the SCA:GCA ratio caveat (04f:354-359, but see C2), 04g's `coverage` against `parentage` (04f:1277-1278 against 04g:1168-1190), 04d's analogy (04f:2101-2107 against 04d:32, 1044-1046).
3. Does it settle the Owed items naming 04f? **Three H items are still open** (below); the example-list item is confirmed open at two lines (C4); 04f-D1 is settled; the others are settled or "keep true" and hold.

## Status of each Owed or keep-true item naming 04f

| Item | Source | Status |
|---|---|---|
| sigma_g to sigma_A mapping, "must say sigma_g is the root of the mean GCA variance, not 02b's sigma_A" | THREAD 04e Owed -> 04f (i) | **Open, and the sentence says the opposite**: 04f-C1 |
| 05b-C8: "grows with the mean degree of dominance" | THREAD 05b -> 04f (H); part-foundations-r2-verdict.md:21, 24 | **Open**: 04f-C2 |
| 05b-C24: GCA weights are the testers' frequencies | THREAD 05b -> 04f (L) | Open, low: 04f-C8 |
| F_ST of 0.223 of @kadoumi2025 at 04f:1036 | THREAD 00 -> 04f (it2-verdict); part-introduction-r2.md:64 | **Open**: 04f-C3 |
| List-item lines starting with a reference (04f:238, 913, 1592) | THREAD 03-E16 and 10b; part-simulation-r2.md:64 | **Confirmed at 238 and 913, not at 1592**: 04f-C4 |
| 04f-D1 genotype and location ranges | THREAD 08/part item | Settled (04f:1184-1188 takes the ranges from @tbl-sparse-primary) |
| 04e keep-true (ii): 04e:1980-1984 describes 04f result 2 | THREAD 04e Owed | **Holds**: result 2 (04f:154-162, 1417-1454, 2091-2092) held two plots per hybrid fixed, spread 2 to 10 locations, never traded a location against a replicate; 04e says exactly that |
| 04e keep-true (iii): @sec-sparse takes the environment axis on its own | THREAD 04e Owed | Holds (04f:117-135, 2086-2094) |
| 04e keep-true (iv): "not the GCA accuracy of @sec-mating, a correlation over lines" | THREAD 04e Owed | Holds (04f:309-310, 1227-1228; `acc_gca_all` exists in 04e) |
| Preface identities sentence (index:79-86) | THREAD "keep true" | Holds: `stopifnot()` on the calibration (04f:36-40), the oracle deviation is printed (04f:2063-2070), the Monte Carlo comparison gives z (tbl-sparse-reproduce) |
| 08b "04f CV1 meaning" | THREAD 08b | Holds (04f:610-621 against 08b:519-525, 90:412-417) |
| 90 rows (sparse table, sigma^2_G mapped to sigma^2_u, c, L, k) | THREAD 08b/04e Owed -> 90 | Now in `90-notation.qmd:538-597`; two residual rows listed in C9 |
| Comstock | Round 1 | No occurrence in 04f; nothing owed |

## What 04e's circulant/span rule and line-level estimand mean for 04f

- **Span rule: no dependence.** 04f never calls `design_circulant()` (grep: no occurrence in the chapter). Its `parentage` allocation cuts the factorial into `nM` groups by `(m - f) %% nM` (`R/17_sparse_testing.R:123`), a different construction from 04e's offset rule, and the planted share of the 20 x 20 factorial is a random 80 %. The 04e Owed about the default `span` falls on 04g (04g:244, 763), not here.
- **Line-level estimand: handled.** 04f states its three accuracies are correlations over hybrids (all 400, never-planted, missing cells) and that none is 04e's `acc_gca_all` (04f:1219-1231). 04e's uncrossed-line convention (prior mean, zero) has no 04f analogue: every line is a parent of about 16 planted crosses, so every never-planted hybrid is T2 (04f:1237-1238, 618-621). Stated as a property of the configuration; good.

## Findings

### 04f-C1 [H] -- sigma_A is mapped to 04e's sigma_g, which 04e says it is not, and which 04f's own sigma_G also is not. Owner: THIS (04f:305-310); 90, Owed (the sd row).
Locations: `04f:302, 305-310, 332`; `04e:1597-1600` (the eq-mating-response paragraph); `02b:118-131`; `04f:405-409`; `90:556`.
- 04f:307-308: "$\sigma_A$ is the additive standard deviation of @sec-response (written $\sigma_g$ in @sec-mating)". 04e:1597-1600 says the opposite: "$\sigma_g = \sqrt{\sigma^2_g}$ is the square root of the mean GCA variance defined above, **not the additive standard deviation of @sec-response**". This is the Owed item "(i)" of the 04e entry, which asked 04f to say so at its close; the text of 04f still asserts the equivalence.
- It also contradicts 04f's own definitions. 04f:405-409 and 90:554 define $\sigma^2_G = \sigma^2_f + \sigma^2_m + \sigma^2_s$ (2.25 in `sparse_vc()`) and say it is "**not** the $\sigma^2_g$ of @sec-mating" (= 1 in `sparse_vc()`, asserted at 04f:40). For the target of @eq-sparse-breeder, the value of a hybrid, the relevant standard deviation is the root of $\sigma^2_G$ (1.5), not $\sigma_g$ (1). 02b:118-131 limits its own $\sigma_A$ to the case without dominance ("with dominance ... the genotypic standard deviation, and $\sigma_A$ would not stand for it"); 04f's model has SCA, so even 02b's $\sigma_A$ does not carry over unchanged.
- Net: three standard deviations (02b's $\sigma_A$, 04e's $\sigma_g$, 04f's root of $\sigma^2_G$) are given one symbol or equated in one parenthesis. 90:556 defines $\Delta G_T = i\rho\sigma_A/T$ by the same $\sigma_A$ and is therefore inherited.
To change: 04f:307-308 (say which standard deviation @eq-sparse-breeder uses and that it is neither 04e's $\sigma_g$ nor, under SCA, 02b's $\sigma_A$); 90, Owed: the $\sigma_g$ (sd) row that the 04e entry already lists.

### 04f-C2 [H] -- 05b-C8 not settled: a dependence on the "mean degree of dominance" that 05b's model does not have. Owner: THIS (04f:355-359).
Locations: `04f:355-359`; `05b:1450-1458` (eq-het-var-components), `05b:1629-1636` (eq-het-sca-gca-ratio); `04e:314-320`; THREAD 05b entry (05b-C8, upheld at it1); `part-foundations-r2-verdict.md:21, 24`.
04f:355-357: "In the dominance-only model of @sec-heterosis-gca-sca the corresponding quantity grows with the mean degree of dominance and with how close the pools are". In 05b both $\sigma^2_{GCA_A}$ and $\sigma^2_{SCA}$ are homogeneous in $d_k^2$ (05b:1454-1456), so the ratio is independent of the dominance degrees; @eq-het-sca-gca-ratio depends only on $p^*$ and $F_{BN}$ and falls in $F_{BN}$ (the "how close the pools are" half is right, the "mean degree of dominance" half is not in 05b). The next clause (04f:358-359, "@sec-mating notes that this is a different statistic ... so the statement is not transferred") is correct and reduces the harm, but the false clause is still printed and attributed to 05b. The dependence on dominance degree is the one @gonzalezdieguez2026 report in their own model (04f:360-361: 0.05, 0.23, 0.50 for 0.1, 0.5, 0.9), which is where it belongs.
To change: 04f only (attribute the dominance dependence to @gonzalezdieguez2026, keep "pools closer" for 05b if wanted). 05b needs no change.

### 04f-C3 [H] -- the Weir-Cockerham index of @kadoumi2025 is written $F_{ST}$ and read on a Nei-distance scale. Owner: THIS (04f:1033-1038).
Locations: `04f:1036-1038`; `00:411-416`; THREAD 00 entry (follow-on of 00-D8) and `part-introduction-r2.md:64`; `90` (the book's $F_{ST} = GD_{BS}/GD_T$).
00:411-416 says the PLINK Weir-Cockerham index (0.178 to 0.223) "is not the $F_{ST} = GD_{BS}/GD_T$ of @sec-hp-inbreeding, and its values are not read on that scale". 04f:1036-1037 writes "The $F_{ST}$ of 0.223 of @kadoumi2025 ... is placed by the same reading at about cycle 2", putting it on the same cycle axis as the Nei distance 0.17 of @gonzalezdieguez2026 (04f:1033-1036). That is the reading 00 forbids, under the book's symbol. The 04f:1037-1038 caveat ("second-hand") concerns the Nei figure only. This is the Owed item "-> 04f" of the 00 entry; 08 and 11 carry the same item.
To change: 04f (name the estimator and drop the cycle placement, or drop the sentence). 00 needs no change.

### 04f-C4 [M] -- list-item lines that begin with a reference are parsed as example lists: two confirmed, one not. Owner: THIS (source lines 238, 913; 1592 may stay).
Locations: `04f:238` (`@sec-sparse-reproduce.` starts a continuation line), `04f:913` (`@sec-sparse-foundations.`), `04f:1592` (`(@sec-sparse-overlap) has no coverage arm either.`); `docs/04f-sparse-testing.html:746, 1433` (`<ol class="example">`, the second with `start="2"`); THREAD 10b entry and 03-E16 and `part-simulation-r2.md:64`.
`quarto pandoc -t native` on the prose of the chapter returns `OrderedList (1, Example, Period) [ [] ]` for 238 (an empty item) and `(2, Example, Period)` for 913. 1592 is **not** parsed as a list: the 1592 item of the round-1 and 10b records is unconfirmed and stays so. Effect when it happens: every citation of the label (`@sec-sparse-reproduce`: 04f at 1504, 1509, 1590, 1657, 1852 and 92:412; `@sec-sparse-foundations`: 04f at 913 and 04g:206, 219) can render as a bare number, as the already-published HTML shows.
To change: re-flow the two source lines in 04f so none begins with a reference.

### 04f-C5 [M] -- "plot heritability is defined differently" in 04e: it is the same construct, and the stated difference is the wrong one. Owner: THIS (04f:1263-1266).
Locations: `04f:276-277 (Box 2), 1246, 1260-1266`; `04e:22-31` (`s2e <- (A + B + S) * (1 - 0.3) / 0.3`), `04e:305-306`; `08b` (single-environment h2); `90:555`.
04f:1263-1266: "Plot heritability is also defined differently in the other chapters: in @sec-mating the interaction with location is folded into the plot error ... The three values are not on one scale." In 04e the plot error is set by $h^2 = V_G/(V_G + s_{2e})$ with $V_G = \sigma^2_{gA} + \sigma^2_{gB} + \sigma^2_s$ and $s_{2e}$ standing for everything that is not genetic value, G x L included. That is 04f's Box 2 quantity, $\sigma^2_G/(\sigma^2_G + \sigma^2_{GE} + \sigma^2_e)$, with $\sigma^2_{GE}$ merged into the error. Both are the heritability of one plot in one environment, so 0.3 (04e), 0.2 and 0.4 (04f) are on the same scale numerically. What differs is the model of an added plot: in 04e an extra plot is an extra independent environment (so $r$ plots per cross averages G x L away), in 04f an extra plot in the same location shares the location deviation (04e:1978-1984 says this is optimistic when G x L is large). Round 1 asked for a cross-reference; the one given misstates the difference. Same repair as for 08b (single environment, the same construct, 08b says $h^2$ of one record).
To change: 04f only.

### 04f-C6 [M] -- the Scope paragraph says every simulated result is one 20 x 20, 400-hybrid configuration; the grid and the pooled summaries are not. Owner: THIS (04f:207-216, 1316-1324, 1837-1838, 1242-1243).
Locations: `04f:207-210` against `04f:1316-1324`, `1837-1838`, `1599-1714`; `book/data/sparse_scenarios.csv` (`nHyb` 100 with a 10 x 10 factorial: 80 rows; `nHyb` 400, 20 x 20: 80 low-SCA rows plus 23 `sca_level == "high"` rows; total `nrep` 2,630, checked); `04f:1242-1243`.
Scope says "Every simulated result below refers to one configuration: a 20 x 20 ... 400 hybrids ... and the calibration of `sparse_vc()`", and that each line is a parent of about 16 planted crosses. The cached grid has 100-hybrid cells (10 x 10, about 8 planted crosses per line) and a "high SCA" block, and result 5 (@tbl-sparse-median-bias, @tbl-sparse-s2s-spread, the 2,630 fits) and @tbl-sparse-minimal pool them. The calibration of the high block is never stated (the chapter writes $\sigma^2_s = 0.25$ and the ratio 0.25 for the low block only, 04f:1242-1243; "the high-SCA block run separately" is the only mention, 04f:1837-1838). The density statement and the SCA:GCA ratio used in the comparison with 04e therefore do not hold for every cell the chapter reports from.
To change: 04f (Scope, one clause for the 100-hybrid and high-SCA cells; the high calibration if it is known).

### 04f-C7 [M] -- recommendations carry results 2 to 4 without the dense-factorial qualifier that limitation 7 puts on them. Owner: THIS (04f:1863-1877, 1932-1933).
Locations: `04f:1844-1850` (limitation 7: results 2 to 4 "depend on this density and were not measured at another"), `04f:1592-1597` ("a coverage rule does not come for free" in 04e's sparse factorials), `04f:1863-1867`, `1874-1877`, `1932-1933` (Box 6 item 8); `04e:109-114, 404-420`.
The Stage 1 list and Box 6 item 8 recommend spreading plots over locations and keeping both pools in every location without saying that these results come from an 80 % planted 20 x 20 factorial (parents shared by construction), the regime 04e shows is the opposite of 04e's (2 to 10 crosses per line out of 200, where connectivity binds, 04e:404-420). Each item does name its result number and "(one configuration)" once; the density qualifier is only in limitation 7 and Scope. A reader of 04e who applies 04f's stage-1 advice to a sparse factorial is outside the support of both results.
To change: 04f (one clause on the recommendation list; no change to 04e).

### 04f-C8 [L] -- GCA weights described as "the opposite pool's frequencies" (05b-C24). Owner: THIS (04f:350-353).
Locations: `04f:350-353`; `05b:1362-1368`; `04e:322-339` (frequencies over the candidate lines of the factorial, not over the pool, THREAD 04e "@eq-mating-gca"); THREAD 05b -> 04f (L).
In the 20 x 20 factorial of 04f every candidate is a tester, so the difference does not matter for the numbers; it matters for the sentence "A GCA is therefore specific to the tester pool". 04e settled the wording for its own equation; 04f repeats the 05b-C24 phrasing ("the *opposite* pool's frequencies"). One word (the testers').

### 04f-C9 [L] -- symbol reuse not flagged: $\rho$, $i$, $T$. Owner: THIS (a clause); 90, Owed (rows).
Locations: `04f:302-316, 346`; `90:523` ($\rho$ in the mating table), `90:556-557`, the response table of 90 ($i$); `04e:1597-1600`.
- $\rho$: 90's mating row defines $\rho$ as the least-squares GCA accuracy of a $k$-tester design; 04f's $\rho$ in @eq-sparse-breeder is the accuracy of a BLUP for a hybrid's value. 04f:309-310 separates the two in words ("the accuracy reported by the simulation ... not the GCA accuracy of @sec-mating") but does not tie the sentence to the symbol; 90's sparse row for $\Delta G_T$ says "$\rho$ in the place of $r$" and the mating row stays narrow.
- $i$: selection intensity at 04f:302 and the line index of $\mathrm{GCA}^f_i$ at 04f:346, in one chapter; 04e flags the same clash for $i(p)$ (04e:1596), 04f does not.
- $T$: cycle length (04f:302, 316, 333) against the T2/T1/T0 classes it also uses (04f:619, 1237); 90:557 distinguishes them, 04f does not.

### 04f-C10 [L] -- $\sigma^2_{GCA}$ is undefined. Owner: THIS (04f:1168).
`04f:1168` writes "$\sigma^2_{SCA}/\sigma^2_{GCA}$ ratio"; 04f's symbols are $\sigma^2_s$ (alias $\sigma^2_{SCA}$), $\sigma^2_g$ (04e), $\sigma^2_f$, $\sigma^2_m$. 04f:354 and 1258 use $\sigma^2_s/\sigma^2_g$. $\sigma^2_{GCA}$ is in neither 04e nor 90. One symbol.

### 04f-C11 [L] -- one set of hybrids, four names. Owner: THIS.
`04f:1217` ("the CV1 hybrids"), `1216`, `1233-1236`, `2001` ("untested"), `681-688` ("never planted", "no plot"); `04e:119` (untested hybrids = cells not in the plan); `04g:291-293`. The set is the same (never-planted hybrids of the planted 20 x 20 factorial), 04g ties it to CV1 and to T2, 04f does not say once that 04e's "untested hybrids" are these. A pointer sentence at 04f:1217 would do.

### 04f-C12 [L] -- review-process wording inside the book text. Owner: THIS (04f:242-247).
`04f:242-247`: "were read against the full texts in the second review of this chapter ... the book's reference review". This is the same defect as 04e-M43 (a review-process remark in the book). State what was read, not when.

### 04f-C13 [L] -- an equivalence between sparse testcrossing and a diversity constraint that nothing in the book tests. Owner: THIS (04f:2108-2110, 1040-1043).
`04f:2108-2110` ("Sparse testcrossing does by design what a diversity constraint does by optimisation"); `04e:2029-2041` (the diversity of the line set is a hypothesis; no $GD$ or $\theta$ computed in the mating part); `09`/`10` (a constraint on contributions). The chapter never computes a diversity quantity; the claim restates the authors' "slowed the erosion of within-pool variance" (04f:1040-1043) as an equivalence. Mark it as a reading of @gonzalezdieguez2026, as 04e marks its own.

### 04f-C14 [L] -- two SCA:GCA calibrations, one reference run each, no pointer. Owner: THIS (a clause).
`04f:1242-1243, 1258-1259` ($\sigma^2_s/\sigma^2_g = 0.25$; "lies among the values reported by @gonzalezdieguez2026", whose values are 0.05, 0.23, 0.50: it lies inside their range, closest to 0.23); `04e:20-34` (the cached run's reference ratio, recomputed from `mating_validation.csv` V2: 0.378; SCA share 0.159 against 04f's 0.111). A reader taking "the SCA:GCA ratio" from 04e and from 04f meets two values. Both chapters report REML bias of the SCA component from different cached studies and neither mentions the other; no contradiction (04e's errors of the ratio at 2,000 plots range from about -8 % to +24 % as a ratio of means; 04f's median SCA variance bias is upward at small $k$).

## Promises and forward pointers (04f made, 04f received)

Kept: 04f:135 and 2094 to @sec-mating-open's second gap (04e:1748-1761); 04f:879-880 and 1964-1965 (@sec-joint-criteria "defines a pair of counts", a screen, 04g:545-547 "a screen, not the female x male x location metric @sec-sparse-limits asked for"); 04f:1251 ($\sigma^2_{s\ell}$ in @sec-joint-model, 04g:196-221); 04f:1825-1826 (@sec-joint-model measures the structured-kernel term, 04g:222-232); 04f:1277-1278 (`coverage` is the closest analogue, not the same, 04g:1168-1190); 04f:2086-2094 against 04g:164-175 (result 6 against the 04g trade); 04f:1832, 1967 (@sec-cycles exists); 04f:2101-2107 (04d is declared later, and its replicate semantics agree with 04d:32, 1044-1046, which says the replicates are not locations); 04f:1835 (@sec-mating-cost, `cross_cost()` structure, levels placeholders: 04f says "has the cost structure", true). Received and true: 00:880, 04d:38, 04e:1046-1047, 1980-1984, 2003-2004, 04g:62, 1089 (result 2 held 80 % planted, 2 to 10 locations), 04g:291-293, 08b:523-525, 90:412-417, 92:411-415 (the cached/in-repo structure).
Not kept / soft: none beyond C1 to C3.
Forward pointers to later chapters: 04g (declared as the joint problem), 04d (declared "a later chapter"), 11b (@sec-cycles, "does not treat"). No dependence on a later chapter without saying so.

## Assumptions across chapters (check 8)

Under 04e: G x L folded into plot error, inbred DH lines, 200 x 200, c = 2 to 10, line-level accuracy. Under 04f: G x L explicit, 20 x 20 at 80 % planted (and 10 x 10 for the 100-hybrid cells), pedigree matrices of half-sib families (4 or 5), hybrid-level accuracy. 04f states the difference at 04f:211-216 and 1263-1266 (C5 corrects the second). The only reuse across the assumption boundary is the advice list (C7). 04e's circulant rule does not enter 04f. 04g inherits the density from 04f (04g:62-64, 168).

## Inbound `@sec-` count for 04f (self-citations discarded; script over `book/*.qmd`, labels including those declared by `#| label:`; one count per mention; 0 broken targets among the 59 distinct labels 04f cites)

| Label | Inbound | From |
|---|---|---|
| `sec-sparse` | **38** | 00 (2), 04d (2), 04e (4), 04g (15), 11 (1), 11c (2), 12 (2), 90 (3), 91 (1), 92 (4), index (2) |
| `sec-sparse-results` | 9 | 04e (1), 04g (7), 92 (1) |
| `sec-sparse-validation` | 3 | 04g (1), 08b (1), 90 (1) |
| `sec-sparse-foundations` | 2 | 04g (2) |
| `sec-sparse-limits` | 2 | 04g (2) |
| `sec-sparse-components`, `-connectivity`, `-overlap`, `-reproduce`, `-testcross`, `-what` | 1 each | 92, 04g, 04g, 92, 04g, 04g |
| `sec-sparse-problem`, `-evidence`, `-phenomics`, `-simulation`, `-recommendations`, `-connects` | 0 | cited inside 04f only |
| `eq-sparse-breeder` | 1 | 90 |
| `tbl-`, `fig-` of 04f | 0 | no table or figure of 04f is cited from another chapter |

Total 61 mentions in 12 files (chapters 00, 04d, 04e, 04g, 08b, 11, 11c, 12 give 46; 90, 91, 92, index give 15). Round 1 counted 25 on `sec-sparse` in 7 files; the text and its neighbours have since grown. The chapter has a job: 04g takes its model, its CV1 meaning, `parentage` and result numbers (31 mentions), 04e hands it the environment axis, 90 and 92 carry the notation and the cached/in-repo contract. Chapters of the book that depend on 04f results and cite it: 04e (result 2), 04g (results 1, 2, 4, 5, 6), 08b (the CV meaning). Sections cited only from inside the chapter are the new "form" ids; not a defect.

## What was not verified

- The cached `sparse_*.csv` beyond the cells read (nHyb, nF, nM, `nrep` total, `sparse_vc()`), and the six primary papers; this review is continuity, not source checking.
- That the Quarto (not pandoc) render of C4 reproduces the bare-number citations in the current text (the published `docs/04f-sparse-testing.html`, dated 2026-11-15, shows `ol class="example"` at lines 746 and 1433).
- 04e numbers beyond those named (the SCA:GCA 0.378 and the ratio errors were recomputed from `mating_scenarios_summary.csv` and `mating_validation.csv`).
- `docs/` and `_freeze` currency for 04f; render pending per STATUS-r2.
