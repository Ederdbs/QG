# Audit, chapter 03-simulating-crosses, round 2, iteration 1

Text judged: `book/03-simulating-crosses.qmd`, md5 `e2170af05d020da8fe099bae590196e4`, branch `review-round2`.
Read-only. Round-1 reports and the other r2 reports of this chapter were not read.
`03:N` = line N of the chapter. Scripts: `<scratch>/ch03/{mc.R,rank.R,rankfix.R}`, `<scratch>` =
`/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad`.

Count: 1 H, 4 M, 10 L in the chapter; 2 cross-chapter items (owners 05, 08).

## Findings

### 03-R1 (H) -- imported statement says the opposite of its source (Owed, 02 and 05b entries)
- `03:377-379`: "Whether $GD_{BS}$ is to be preserved ... @tbl-keystone in @sec-subdivided states it for those conditions and defers the argument to @sec-heterosis".
- `02-subdivided.qmd:1411`: $GD_{BS}$ is "monitored, not minimised as a symptom of drift, and not a target either"; `02:1509-1510`: holding it is neither necessary nor sufficient for the heterozygosity. The table states no preservation.
- `03:21-22`: "the heterosis that pool divergence is maintained for", against `05b-heterosis-dominance.qmd:34-36` (same "not a target either").
- Fix (03): replace both with the monitored / not-a-target statement.

### 03-R2 (M) -- alignment condition and missing comparator (foundations-C3, Owed to 03)
- `03:380-382`: alignment with the dominance effects is "what has to be true of the divergence ... for the divergence to be worth anything". `05b:940-951`: between-pool against within-pool crosses (or the random-mating mid-parent) is ahead by $\sum_k d_k y_k^2$, which neutral drift raises for $d_k>0$, "no association between $d$ and the divergence is needed"; alignment changes the term over the inbred mid-parent only.
- `03:375-377`: "neutral divergence ... creates no expected heterosis" names no comparator. True over the inbred mid-parent only (`05b:72-80`).
- Fix (03): name the comparator; restrict alignment to it, or delete the clause.

### 03-R3 (M) -- the rank assertion is numerical-tolerance luck, not the identity (items 3, 7)
- `03:434-435`: `rank_Z <- qr(vr$Z)$rank; stopifnot(rank_Z == n_A + n_B - 2)`; prose `03:453-458`.
- Data seeds 1-200 (`book_cfg` otherwise): passes 196, **fails at seeds 4, 24, 152, 155** (`qr` returns 49). The identity holds there: SVD rank 48, 49th singular value at most 4.6e-15 of the first, 48th at least 0.70. The default LINPACK tolerance of `qr()` counts a rounding-noise direction. Seed 1 passes (R 4.6.2, reference BLAS); another platform was not tried.
- Fix, tolerance from theory:
  `ev <- eigen(tcrossprod(vr$Z), symmetric = TRUE, only.values = TRUE)$values`
  `rank_Z <- sum(ev > max(dim(vr$Z)) * .Machine$double.eps * ev[1])`
  Tested at seeds 1-4, 24, 152, 155: 48 at all seven; largest discarded ratio 5.0e-15 against tolerance 4.4e-13, `ev48/ev1` >= 0.519; 0.15 s against 0.96 s for `qr`.

### 03-R4 (M) -- "the two generators consume R's random stream in the same order" is false in general
- `03:31-34`. `simulate_lines()` does not clamp, so a Beta draw can be exactly 0 or 1; the data show the streams then diverge (`rbinom` with p = 0 or 1 draws no uniform; the clamped p does).
- 30 seeds per `fst`: identical lines 30/30 at 0.02, 0.05, 0.10, 0.15; 26/30 at 0.25, and the 4 failures are exactly the 4 seeds with a draw equal to 0 or 1; **0/30 at 0.40**, a value on this chapter's grid (seed 1: 7 draws equal to 1).
- The result at `book_cfg` is right and asserted (`03:127-128`; also 50/50 data seeds). "Agree to within $10^{-6}$ and not exactly" (`03:39-41`) is right at `book_cfg` (6 draws clamped, max shift 9.999e-7; no chunk shows it).
- Fix: state the condition (no Beta draw exactly 0 or 1; holds at the `book_cfg` values, fails at `fst` = 0.40). Check `02b-response.qmd:69-73` ("returns the same homozygous lines") at the same time (02b asserts it at its own arguments only).

### 03-R5 (M) -- the bar and the dashed line are not the noise and expectation of the six points (item 8: shared founders)
- All six grid points use seed 1, hence one $p^*$ vector (caption `03:245` says so). The 200-replicate s.d. redraws $p^*$ in every replicate, a component common to the six points; caption "the bar is the scatter of a single draw", prose `03:320-324` "scatters by about 0.006" (the larger of the two, the 0.40 end).
- Conditional on the seed-1 $p^*$ (200 redraws of pools and lines): mean 0.36160 / 0.36168, **s.d. 0.0015 at 0.02 and 0.0049 at 0.40** (shown 0.0033 and 0.0059). Conditional expectation $2\,\overline{p^*q^*}$ = 0.36157, not the dashed 0.3650; all six plotted points lie above 0.36157.
- Flatness is unaffected (neither expectation depends on $F_{BN}$; paired change 0.01 s.e.).
- Fix: say the points share $p^*$, add the conditional level (one line from the redrawn `p_anc`, as `01-coancestry.qmd:504-536` does), and describe the bar as including a redraw of $p^*$.

### 03-R6 (L) -- the two trade ratios are one number
- `03:303-307`, `03:330-337`. Since $GD_T = GD_{WS} + GD_{BS}$, $-\Delta GD_{WS}/\Delta GD_{BS} = 1 + 1/(-\Delta GD_{BS}/\Delta GD_T)$ (1.9627 = 1 + 1/1.0387; max deviation 4.4e-16 over 200 replicate grids). Read as two agreements with 1 and 2. State the identity and assert it.

### 03-R7 (L) -- derived expectations never confronted with the replicates already computed (items 3, 7)
- `03:352-368`, `03:310-312`. No chunk checks $E[\Delta GD_{BS}] = -E[\Delta GD_T] = \Delta F\,E[p^*q^*](1-1/n)$ or $E[\text{het}] = E[2p^*q^*]$.
- At seeds 1-200 they hold: expected 0.06658; mean changes $GD_{BS}$ z = 0.03, $GD_T$ z = -0.01, $GD_{WS}$ z = -0.04 (unbounded-pool value 0.0693 is 10-25 s.e. away); heterozygous fraction |z| <= 0.82 at all six grid points (1200 draws, 2.7 s). An assertion at 4 Monte Carlo s.e. (the 05b convention) has ample margin; not rerun on independent seed blocks.
- Also unasserted, elementary: Beta variance and $F_{BN}/(2-F_{BN})$ (`03:94-107`), $GD_{WS} = GD_{WI} + GD_{BI}$ (`03:327`).

### 03-R8 (L) -- trait correlations rest on one draw; "not measured" is cheap to measure (item 8)
- `03:455-458`. 500 effect draws on the seed-1 panel: mean 0.292 / -0.298 / 0.102 against 0.3 / -0.3 / 0.1 (|z| <= 1.3), **s.d. 0.140 / 0.141 / 0.146**. The printed -0.440 is 1 s.d. from target. Report the dispersion.

### 03-R9 (L) -- pointer misreports which symbol 02 writes
- `03:350-352`: "$f_{AB}$ in @sec-subdivided and $\theta_{AB}$ in @sec-notation". 02 writes $\theta_{AB}$ (`02:461-463`, `02:1411-1413`); $f_{AB}$ only in the census-weight drift paragraph (`02:695-700`). Same defect as foundations-C4, fixed in `05b:400-402`; align.

### 03-R10 (L) -- finite-pool offset derived twice (foundations-C7, Owed to 03)
- `03:352-368` against `05b:814-838`. Formulas agree (checked: $(1-F)p^*q^*/n$ at $n_A=n_B=n$) and agree with simulation (03-R7). Still open: shrink to a cross-reference or keep, as the part close asked 03 to decide.

### 03-R11 (L) -- hand-typed numbers (item 1)
- `03:16` `n_prod <- 71` (mirrors roxygen of `R/00_data.R:9`; no object holds it).
- `03:85`, `03:91`, `03:244-245`: 0.05, 0.95 and `0.9^2/12` typed, mirroring `runif(cfg$m, 0.05, 0.95)`; nothing asserts it (a redraw plus `identical()` would).
- `03:246`, `03:322` "six" (`length(fst_grid)`).
- `03:365` "seed 5", a setting of 05b's `sweep_het()`, typed across chapters.
- `03:119`, `03:132-133` "5 lines and 200 markers" typed beside `L[1:5, 1:200]`.
- All values agree with the code today.

### 03-R12 (L) -- `set.seed()` not immediately before the draw (item 2)
- `03:426` against the draw at `03:432`. Nothing between draws random numbers, so moving it above `B <- ...` changes no value. `03:691` is correct; `simulate_lines()` / `simulate_pools()` seed internally.

### 03-R13 (L) -- tolerance comment misstates the theory
- `03:6-7`: "~1e3 terms summed in the largest sums". `sum(G)` has $625^2 \approx 3.9\times10^5$ terms; the worst-case bound $n\varepsilon$ is 8.7e-11, above `tol_exact` = 1e-12. Achieved: 1.5e-15, below tolerance at 50 data seeds. Correct the comment; do not loosen the tolerance.

### 03-R14 (L) -- "neutral" markers unqualified
- `03:158` "Biallelic, neutral, unlinked markers"; `03:180` effects at every marker. `05-genomic-era.qmd:108-115` (A5) says "markers are neutral" is not to be stated unqualified for `simulate_data()`. Say neutral in the draw of the pools.

### 03-R15 (L) -- tracked stale duplicate in the chapter's freeze (item 6)
- `book/_freeze/03-simulating-crosses/execute-results/typ 2.json` is tracked, hash `148136cf...` (source is `e2170af0...`), prints max(f) 0.8317. Remove with `git rm`.
- Outside this chapter: `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` returns 288 paths (CLAUDE.md requires none), among them `man/*" 2.Rd"` and `book/_freeze`, `docs/` copies.

## Cross-chapter (found here, sentence to change is elsewhere)

### 03-R16 (L, owner 05)
- `05-genomic-era.qmd:20-22`: A1-A8 are "not a list the Simulation part uses (... @sec-simulating-crosses and @sec-alphasimr do not)". `03:153-156` places the generator against all eight. False for 03; the `-> 03` item on this (THREAD, 05-C13) is satisfied on the 03 side.

### 03-R17 (M, owner 08)
- `08-pipeline-stages.qmd:418-420`: "the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps". `03:160-163` and `simulate_lines()`: no map, no recombination. Probably @sec-backcross or @sec-alphasimr was meant (not checked which).

## Owed items naming 03

| item | state |
|---|---|
| 02 entry: `@tbl-keystone` misdescribed | OPEN, 03-R1 |
| 05b entry: "maintained for" (`03:21-22`), "preserved" | OPEN, 03-R1 |
| foundations-C3: alignment | OPEN, 03-R2 |
| foundations-C7 (round 1): offset derived twice | OPEN, 03-R10 |
| 03 entry: f range 0.8317 / 0.8318 | closed: `docs/` 03 and 01 both print 0.8318 (0.8317 survives in the stale duplicate, 03-R15) |
| 05-C13: sentence against A1-A8 | satisfied (`03:153-156`); 05 now stale, 03-R16 |
| 02b entry: keep `simulate_pools()` description true | consistent with 02b; both subject to 03-R4 |
| 06 entry: baseline gap, same `ctx`, own subsets | true: both n = 60, N = 625; 0.681 % against 0.680 % |

## Checklist

| # | result |
|---|---|
| 1 inline numbers | computed except 03-R11 |
| 2 seeds | 03-R12; no AlphaSimR |
| 3 identities in chunks | asserted ones hold at 50 data seeds except rank (03-R3); gaps 03-R6, 03-R7 |
| 4 reads only data/figs/package | pass: `_common.R` and the installed package only |
| 5 exports | pass: all calls exported; installed package equals `R/` (221 functions compared by `deparse`). Download script equals a regeneration in a scratch copy and runs top to bottom (exit 0, 3.7 s); `eval: false` chunk commented out |
| 6 orphan figures | no chunk changed; the two tracked figures per format carry labels. `docs/.../figure-typst/unnamed-chunk-{5,15}-1.svg` are local, git-ignored. 03-R15 |
| 7 stochastic assertions | `rank_Z` 196/200 (03-R3); `gd_whole > gd_mean` 50/50 data seeds (z 48-67) and positive gap at 20 subset seeds (z 55-62, loss 0.664-0.707 %); lines/X identical to `simulate_pools()` 50/50 at `fst` 0.15; dosage-2 present 50/50 |
| 8 comparisons | grid: 1 draw per point, shared $p^*$ (03-R5); end change: 200 seeds, paired, s.e. given; ratios: 200 seeds, mean and s.d. (03-R6); traits: 1 draw (03-R8); baseline: 400 subsets, MC s.e. given |
| 9 `book/data` producers | not applicable: nothing read |

## Verified besides

- Fresh knit in a scratch directory (3.5 s) reproduces the `html.json` freeze; differences are the comment prefix and the wrapped warning. Both live freeze hashes equal the source md5. `docs/03-simulating-crosses.html` carries the key numbers and no unresolved `?@` reference.
- Observed random-subset gap against the bias formula of 06 over 50 data seeds: z in [-1.7, 2.2].
- Cost: chapter about 3.5 s at 25 + 25 lines, 2000 markers, 625 hybrids; the replicate chunk is O(n_rep L^2 m).

## Not verified

- Typst PDF output. `@balding1995`, `@vanraden2008`. The `sel_exact()` non-convergence cited at `03:489-492` was not rerun. Rank behaviour on another BLAS.
