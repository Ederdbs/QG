# 03-simulating-crosses -- writer response, round 2, iteration 1

Judged text md5 `e2170af05d020da8fe099bae590196e4`. Writer checks: scratch scripts
`ch03/w/ver.R`, `ver2.R` (working-tree package, `pkgload::load_all`). Line numbers in
the verdict refer to the judged text.

| ID | Status | What changed / evidence |
|---|---|---|
| 03-D17 | fixed | @sec-sim-lines: "from a common ancestral one" and "this book's own specification" removed; the Beta form is cited to the new key `obrien2016` (`references.bib`) as Eq. 7, with its scope (within-sample inbreeding coefficient, supports the density form only). Full text re-fetched from Europe PMC (PMC5025560 XML): Eq. 7 is `p_ij ~ B((1-f_i)/f_i p_j, (1-f_i)/f_i (1-p_j))`; authors, title, Malar J 15:473, DOI read from the same XML. `11b:122-123` not edited (Owed 11b). |
| 03-M27 | fixed | Generator reconciliation moved from the opening to @sec-sim-lines, after the chunk that asserts it; the identity of lines is stated once; the sentence disclaiming a ranking of `fst` deleted. |
| 03-M23 | fixed | Opening says what stage 1 and stage 2 are, names `stage2_select()` and `build_ctx_from_stage1()` (read in `R/11_stage2.R`); new heading id `sec-sim-contract` (old auto anchor cited nowhere). |
| 03-D14 | fixed | "Everything downstream", "the candidate set the rest of the book selects from", "every later chapter trades" (intro of @fig-candidate-pool and its caption) narrowed to the stage-2 route, the chapters that use this set, and the random-subset reference of alpha. "Gap in prediction is closed" replaced: 08b hands over one trait on a candidate subset and does not replace this `ctx$index`. `08b:1164-1165` not edited (Owed 08b). |
| 03-D13 | fixed | @sec-sim-assumptions: heading no longer says "neutral markers"; neutrality scoped to the frequency draw, markers under selection wherever the index is selected on (A5); linkage disequilibrium statement restricted to within pool, and the merged line set declared structured and its LD not measured (no number added). |
| 03-M20 | fixed | "allele coded 1" / "allele coded 2" replaced by "reference allele" (the term of A5 and of the $x_{ik}$ row of 90); genotype codes 0/2 stated once in @sec-sim-lines. Follower, not edited: `90:619-620` and `02b:531` still write "allele coded 1" (Owed 90, 02b). |
| 03-D8 | fixed | Opening no longer says divergence "is maintained for" heterosis. The $GD_{BS}$ sentence now reports the @tbl-keystone row (monitored, neither minimised as drift symptom nor a target) with its reason at the end of @sec-keystone (read at `02:1411`, `02:1492-1510`); "defers to @sec-heterosis" removed. `05b:33-35` already agrees. |
| 03-D9 | fixed | Comparator named (inbred mid-parent), expectation over the pool draw stated; the between-pool minus within-pool excess given as $2 GD_{BS}$ per locus at $d_k = 1$ (identity $(GD_T+GD_{BS})-GD_{WS}$; checked in scratch at all six grid points: 0.02135 to 0.15619, equal to het minus $GD_{WS}$), values inline from `d`; "no association needed" and the alignment statement restricted to the comparator of `05b:940-951`. |
| 03-D12 | fixed | Identity of lines claimed at `book_cfg`'s arguments only; condition declared (no Beta draw exactly 0 or 1) with the mechanism, checked in scratch: `rbinom` consumes no uniform at p = 0 or 1 and does at 1 - 1e-6; lines identical at `fst` 0.15, not at 0.40 (seed 1). Follower `02b:65-71` fixed (row 03-D12/02b). |
| 03-M19 | fixed | Plain $\sum G$ replaced by "elements of $\mathbf G$" in prose and in `cap_ctx`; the lines-per-pool symbol is now $n_A$ ($= n_B$), declared at its first use in @sec-sim-assumptions; the bare $n$ lines-per-pool is gone with M24. $n_A$ against $L_A$ of `90:23` kept (declared at @sec-sim-traits, follows 05b/04e). |
| 03-M21 | fixed | $\bar f^L_{AB}$ is now said to be the $\theta_{AB}$ of @sec-subdivided and @sec-notation (usage-weighted there, equal on the complete factorial); the $f_{AB}$ attribution removed. |
| 03-M22 | fixed | $H_o$ named at first use in @sec-sim-divergence (@sec-hp-popgen) and the identity $H_o = GD_T + GD_{BS}$ cited to @eq-het-wi-hyb. |
| 03-M24 | fixed | Re-derivation (binomial-variance step) removed; 05b's expectation and offset cited, only 03's additions kept (factor $(1 - 1/n_A)$ on the changes, invariance of the ratios, expected change on this grid). Typed "seed 5" removed. |
| 03-D11 | fixed (assertion: programmer) | The linear relation $GD_T = GD_{WS} + GD_{BS}$ written; the ratio identity displayed; the two ratios presented as one comparison; replicate summary for the first ratio only; table caption says the second is a function of the first. Needs `stopifnot` in chunk `divergence-trade` (see hand-off). Scratch: identity holds at all six grid points. |
| 03-M25 | fixed | 0.081 labelled unbounded-pool value in @sec-sim-lines with a pointer; @sec-sim-divergence connects it to the grid: sample ratios, ratio of expectations $[F + (1-F)/n_A]/[2 - F - (1-F)/n_A]$ and line-sampling share, all inline from `d`/`book_cfg` (scratch: 0.1013 and 0.0305 expected, 0.1024 and 0.0304 on the grid; shares 0.185, 0.662). |
| 03-D10 | fixed in prose, caption, alt (chunk: programmer) | Points declared to share the seed-1 $p^{*}$; their reference is the conditional expectation (dotted line) and the conditional redraws; the squares and dashed line are declared unconditional; "bar is the scatter of a single draw" and "scatters by about 0.006" deleted. DOES NOT RENDER until the programmer defines `het_cond`, `n_cond`, `m_cond`, `sd_cond` before the chunk that builds `alt_het` and draws the dotted line. Scratch: conditional expectation 0.36157, six points above it by 0.00012 to 0.0047. |
| 03-M18 | fixed | @sec-sim-traits states `scale()` of the traits, the three operations of the index, equal weights as a choice and the higher-is-better reading; "standardised once" replaced by "computed once". Scratch: `all.equal(scale(scale(traits) %*% rep(1,3)), ctx$index)` TRUE. |
| 03-D16 | fixed (demonstration chunk: programmer, optional but requested) | @sec-sim-contract lists what `stage1_build()` checks and the five requirements it does not; "only place that has to change" removed (opening). Scratch on the 625 hybrids: factor ids per pool give codes 1-25 in both columns, `n_lines` 25, `ne_parents` 7.74 against 9.60 on hybrids 1:60; pool B 1-25 the same; both stop in `theta_pools()` "non-conformable arguments" with `fL`; a dropped last line does too (`n_lines` 49); character ids give `NA` with coercion warning; one `NA` gives 1249 non-finite entries of `f` and `stage2_select()` stops "missing value where TRUE/FALSE needed"; 0.37 accepted; permuted trait rows accepted. |
| 03-M26 | fixed | Systematic subset-size gap (mechanism, @eq-catalogue-bias) separated from Monte Carlo error; effect size given on the subset s.d. scale (`gd_z / sqrt(n_subsets)`, 2.9) and as per cent. The sentence on the line itself depends on D15 (programmer). |
| 03-C1 | fixed | = 03-D8. |
| 03-C4 | fixed | = 03-D9. |
| 03-C5 | fixed | = 03-D13. |
| 03-C6 | fixed (03 part) | = 03-D14. Follower `08b:1164-1165` Owed to 08b, not edited. |
| 03-C9 | fixed | = 03-M21. |
| 03-C10 | fixed | = 03-M22. |
| 03-C11 | fixed (03 part) | = 03-M19. Cross-linking the $n_A$ / $L_A$ rows is Owed 90. |
| 03-C12 | fixed | = 03-M24. |
| 03-C15 | fixed | = 03-M23. |
| 03-C7 (02b) | fixed | `02b` closing paragraph no longer says 03 builds `simulate_pools()` step by step: 03 builds lines and hybrids with `simulate_lines()` / `simulate_data()` and states what `simulate_pools()` shares with them. |
| 03-D12 (02b follower) | fixed | `02b` opening: identity of `GL` and `X` conditioned on the arguments used there (asserted in its `sim` chunk for `GL`; `X` follows from the same factorial), and declared not to hold at every argument (@sec-sim-lines). Prose only; no chunk changed in 02b. |
| 03-B1 | fixed | = 03-D8. |
| 03-B2 | fixed | = 03-D9. |
| 03-B3 | fixed | = 03-D17. |
| 03-B4 | fixed | Clause "from a common ancestral one" removed; wording rests on the abstract (name, single parameter). The erratum (Genetica 133:107) was not read and no formula, table or number of the paper is cited; the bib entry is unchanged. |
| 03-B5 | no action | Verdict: no finding (non-decisive). The attribution of @eq-vanraden-g to @vanraden2008 is unchanged; primary full text not read. |

## Hand-off to the programmer (the chapter does not render until item 1 is done)

1. D10. Define, before the hidden chunk that builds `alt_het`: `p_star` (seed `book_cfg$seed`
   redraw of the ancestral vector, asserted to reproduce `L`, pattern at `01-coancestry.qmd:504-518`),
   `het_cond <- mean(2 * p_star * (1 - p_star))`, `n_cond`, and `m_cond`, `sd_cond` (numeric,
   named `lo`, `hi`: mean and s.d. of the heterozygous fraction over `n_cond` seeded redraws of
   pools and lines given `p_star` at `min`/`max(fst_grid)`). Assert `d$het_fraction > het_cond`
   (claimed in prose and alt text). Figure: `abline(h = het_cond, lty = 3)`, legend entries for
   dotted (conditional, circles) and dashed (over `p*`, squares), `ylim` including `het_cond`.
2. D11. In chunk `divergence-trade`: `stopifnot(rel_dev(d$GD_T, d$GD_WS + d$GD_BS) < tol_exact)`
   (cited in prose as asserted "in the code behind @tbl-divergence-trade").
3. D16. Chunk after the requirement list in @sec-sim-contract asserting each behaviour (per-pool
   factor ids, pool B renumbered, character ids, one `NA`, value 0.37, permuted `traits`).
   No number from it is cited in prose.
4. M26 (optional): assert `mean(diag(ctx$f)) > mean(ctx$f[upper.tri(ctx$f)])`.
5. D15, D18, D19, hygiene R15. `alt_cand` ("to the right of the bulk") to be checked with D15.

## Followers not edited (owed elsewhere)

`90:619-620` and `02b:531` ("allele coded 1"); `11b:122-123` ("this book's own specification");
`08b:1164-1165`; the 03 entry of `THREAD.md` (still says @tbl-keystone states the preservation,
keeps the 05b re-derivation and the "gap closed" callout wording).

## Programmer

Chapter md5 after the pass `8622bd3dc4ad240947c497d7b965c87d`. Checks: scratch knit of the
whole chapter at both figure sizes (`ch03/prog/`, about 4.4 s, 3.2 s before) and the
regenerated download script run in an empty directory (exit 0). No `R/` change. Of the 74
non-function objects shared with a knit of the judged text (HEAD, `e2170af0`), 70 are
identical; the 4 that differ are the writer's `alt_het`, `cap_cand`, `cap_ctx`, `cap_het`.
No previously computed number moved. Book not rendered: freeze and `docs/` of 03 are stale.

| ID | Status | What changed / evidence |
|---|---|---|
| 03-D10 | fixed | New chunk `divergence-conditional`: `p_star` redrawn and asserted `identical()` to `L`; `het_cond`; `n_cond` = 200 redraws per end, seeds 202-401; `m_cond`, `sd_cond`; E[het given p*] asserted at 4 Monte Carlo s.e. (observed 1.8 and 1.5; max 2.34 over 20 further seed blocks x 2 ends). Values 0.36157; 0.36136 (s.d. 0.0016); 0.36103 (s.d. 0.0052). `all(d$het_fraction > het_cond)` asserted: a fact of this draw (it holds for 4 of data seeds 1-50), margin 0.00012 to 0.0047. Figure: dotted line (lwd 2), four legend entries, `grid()` removed (its lines are dotted too), legend moved off the left bar. |
| 03-D11 | fixed | `divergence-trade`: `GD_T == GD_WS + GD_BS` and the displayed ratio identity asserted at `tol_exact`. |
| 03-D15 | fixed | `xlim = range(gd_random, gd_whole)`, `gd_whole` computed before the seed, `stopifnot(gd_whole < par("usr")[2])`; line seen in both renders, right of all 400 subsets (`alt_cand` unchanged, true). |
| 03-D16 | fixed | Chunk `stage1-unchecked-inputs` asserts permuted traits, pool B from 1 = per-pool factors (n_lines 25, `ne_parents` differs, `theta_pools()` non-conformable with `fL`), character ids, one `NA` (row and column of `f`; `stage2_select()` stops), 0.37. Error messages compared locale-independently. |
| 03-D18 | fixed | Rank from `eigen(tcrossprod(Z))` at `max(N, m) * eps * ev[1]`: 48 at data seeds 1-200 (including 4, 24, 152, 155); smallest kept `ev48/ev1` 0.49, largest discarded 0.017 of the threshold. |
| 03-D19 | fixed | Comment restated: worst-case `n * eps` for the element-wise identities (8.9e-13); for `sum(G)` the worst case 8.7e-11 exceeds the tolerance, which rests on the `sqrt(n) * eps` scale, declared not a bound. Tolerance unchanged; achieved 1.5e-15. |
| 03-M26 | fixed | `mean(diag(f)) > mean(f[upper.tri(f)])` asserted in `tbl-gd-baseline`. |
| R15 | fixed | `execute-results/typ 2.json` (hash `148136cf`) removed with plain `rm`; deletion uncommitted. |
| 03-R3, R5, R6, R13 | fixed | = D18, D10, D11, D19. |
| 03-R12 | fixed | `set.seed(cfg$seed + 99)` moved to the line before the `rnorm()` draw; `B` and `traits` identical. |
| 03-R7 | contested | Dismissed by the verdict. The conditional expectation is now asserted (D10); the drift expectations are not. |
| 03-R8 | contested | Dismissed by the verdict: the prose declares the average unmeasured and rests no claim on it. |
| 03-R11 | contested | Dismissed by the verdict. The 0.05 / 0.95 redraw is now tied to `L` by `identical()`. |
| 03-R1, R2, R4, R9, R10, R14 | fixed (writer) | = D8, D9, D12, M21, M24, D13. |
| 03-R16, R17 | not 03 | Owed 05, 08 (verdict: C8, C2). |
| 02b `cap_breeders` | no change | Scratch render of the caption line: HTML `\(i\,r\,\sigma_A\)`, Typst `$i thin r thin sigma_A$`; `docs/02b-response.html` agrees. 02b freeze hash differs from its current qmd (writer's follower edits): needs re-execution at render. |
