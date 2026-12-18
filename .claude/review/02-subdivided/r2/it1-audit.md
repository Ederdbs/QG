# 02-subdivided -- round 2, iteration 1, audit

Scope: `book/02-subdivided.qmd` (1118 lines), read-only. Inputs: THREAD.md entry `02-subdivided`
(every Owed item naming 02 is `[settled ...]`; the open items that cite 02 locators are owed by
`90`, `index` and `01`, and the 02 locators they quote still point at the right passages:
02:94-101, 02:827-846, 02:1036-1040), `part-introduction-r2*.md` (C2 closed against 02:605-616,
still true). Round-1 reports not read. Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/`.

## Findings

| ID | Sev | file:line | Finding | Evidence | Suggested fix |
|---|---|---|---|---|---|
| 02-R1 | Medium | 02-subdivided.qmd:990-994 | "in the cached redundancy analysis it keeps **more than half of its rank variation** at fixed group coancestry, as do E-NE, A-NE and between-pool coancestry, so it is **one axis independent of $\theta$**". The 07 statistic is a ratio of residual to total rank **standard deviation**, not of variation (variance); 07 itself glosses 0.52 as $R^2 \approx 0.73$ (07:416). On the variance scale alleles retained keeps 27 %, and a metric whose ranks $\theta$ explains at $R^2 \approx 0.73$ is not "independent of $\theta$". The "more than half" is also a number carried by hand from another chapter's cache. | `book/data/metric_redundancy.csv` with 07's formula (07:346-348): residual s.d. fraction alleles_retained 0.5215 (variance 0.272), E_NE 0.5226 (0.273), A_NE 0.5556 (0.309), theta_between 0.6525 (0.426). | Say "keeps about half of its rank standard deviation after a quadratic fit on $\theta$ (0.52, @tbl-redundancy-residual; $R^2 \approx 0.73$), as do ..." and "so it is not a function of $\theta$" instead of "independent of $\theta$". |
| 02-R2 | Low | 02-subdivided.qmd:1050-1053 | "the individuals are the 30 line slots of each pool and not its 25 distinct lines". Hand-typed; and the sample of 30 hybrids (seed 7) uses 14 distinct A lines and 18 distinct B lines, so the "25" (pool size) is not the count the sentence contrasts slots with: lines of the pool absent from the sample have weight 0. | `tabulate(ctx$ped$a[idx_h])`: 14 lines > 0 in A, 18 in B (nums.R). | "the 30 line slots of each pool, not the `r sum(use_A > 0)` distinct pool-A lines they fill" (inline, from `use_A` of `tbl-keystone-check`; that chunk runs after the paragraph, so move the sentence below it or compute `use_A` earlier). |
| 02-R3 | Low | 02-subdivided.qmd:1017-1019 | "$-6.92$ and $-6.94$ %" are computed values of @tbl-ct-loss typed by hand (criterion 1). The paper's $-6.8$ and $-7.0$ are quotations and may stay typed. | `ct_loss_gain(res, "equal")`: -6.921816, -6.944269 (nums.R). | `` `r fmt(lg$delta_pct_equal[1], 2)` `` and `` `r fmt(lg$delta_pct_equal[3], 2)` ``. |
| 02-R4 | Low | 02-subdivided.qmd:481 (caption), 888-899, 1061 (caption) | Parameters of chunks echoed by hand in prose and captions: toy "10 and 6 plants ... 8 inbred lines, 400 biallelic loci, seed 1" (481; code `N_toy`, `m_toy`); gene dropping "$N = 100$ ... $L = 500$ ... $T = 25$ ... $R = 30$ ... 3 standard errors" (888-899; code `N0`, `L_ne`, `T_ne`, `R_ne`, and the `< 3` of line 932); "25 + 25 lines, 2000 markers" (1061; `book_cfg`). All agree with the code today; they move silently if a constant changes. | Read against the chunks: all equal. | Inline from the variables (`book_cfg[["n_pool_A"]]`, `book_cfg[["m"]]`, `N0`, ...). The captions can take inline R or be built with `#| tbl-cap: !expr`. Hold the tolerances in a named variable (`tol_z <- 3`). |
| 02-R5 | Low | 02-subdivided.qmd:135-137 | "A landrace accession regenerated twenty times with forty ears per cycle accumulates coancestry and watches $f_{ii}$ rise silently": a numerical scenario with no computation behind it. The sentence stays qualitative, but the numbers invite a reader to expect a rise of a certain size. | None in the chapter. | Drop the numbers ("regenerated repeatedly from few ears"), or give the expected rise from the drift recursion of @sec-hp-drift, computed. |
| 02-R6 | Low | 02-subdivided.qmd:408-427 | Book-wide naming: 00 (00:694-703) and 08 (08:161) now write the second statistic $F^{\text{btw}}_{ST}$ and state the exact ratio $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST}$ for two pools of equal weight. 02 still calls it "the between-referenced statistic", says only that it "is also written $F_{ST}$", and proves the ratio bound at one locus. It reports the locus-averaged ratio 1.78 as "one draw, seed 7", but for equal weights that ratio is an identity, $2(1-\bar f)/(1-f_{AB}) = 2 - F^{\text{btw}}_{ST}$, not a sampling result. (Round 1 left 02 label-free because 08 was unsettled; 08 has since settled.) | Algebra: $\bar f = (\tilde f + f_{AB})/2$ with equal weights, so $\tilde f - \bar f = (\tilde f - f_{AB})/2$. Seed 7: $2 - 0.2242 = 1.7758$ = ratio printed 1.78. Over seeds 1-20 the ratio is 1.775-1.798. | Name it $F^{\text{btw}}_{ST}$ as 00 and 08 do. Add to `fst-two-forms` `stopifnot(all.equal(fst_cmp[["ratio"]], 2 - fst_between, tolerance = 1e-12))` and say the ratio is $2 - F^{\text{btw}}_{ST}$ exactly. |
| 02-R7 | Low | 02-subdivided.qmd:300-301, 565-567 | The frequency form of @eq-nei-distance, $D_{ij} = \sum_k \frac12(\tilde p_{k,i} - \tilde p_{k,j})^2$, is never asserted (criterion 3). The second assertion at 566-567 is tautological: `d_bar` is built (line 564) from the same `s_i` and `f_ct` that define `ct$D_nei` (`R/07_caballero_toro.R`), so $\bar d_{ij} - (\bar d_{ii} + \bar d_{jj})/2$ equals `D_nei` by construction. The first assertion (literal double sum) is a genuine check. | Toy, seed 1: `max|D_nei - mean((p_i - p_j)^2)|` = 4.4e-16 (nums.R), so the identity holds; it is just unasserted. | Add `stopifnot(all.equal(unname(ct[["D_nei"]]), outer(1:3, 1:3, Vectorize(function(i, j) mean((p_i[i, ] - p_i[j, ])^2))), tolerance = tol))` after `p_i` is built. |
| 02-R8 | Low | 02-subdivided.qmd:534 | `stopifnot(all(H_T_l > 0))` holds on the chapter's seed but not in general. It is a guard for the mean of per-locus ratios (a locus fixed in the pooled toy gives 0/0). Criterion 7: it fails on 4 of 20 seeds. The two negative controls next to it (ratio of means != mean of ratios, line 537; census-mean $G$ fails the identity, line 552) hold on 20/20 seeds (gap 0.0010-0.0086). | seeds1.R: `HTpos` TRUE on 16/20 seeds (1-20). | Compute the mean of ratios over polymorphic loci (`keep <- H_T_l > 0`) and say so in the comment. The ratio of means is unchanged, because monomorphic loci contribute 0 to both of its sums. |
| 02-R9 | Low (book-wide) | book/downloads/02-subdivided.R:11; book/scripts/make_downloads.R | The standalone script calls `optimal_contributions()` (chunk `ct-example-oc`), which stops without `quadprog` (a `Suggests`). The header lists only `knitr`, because `make_downloads.R` detects direct `pkg::` / `library()` calls and misses the indirect `Suggests`. A reader who follows the header with `remotes::install_github` (no Suggests) fails at that chunk. | `R/07_caballero_toro.R` `optimal_contributions()`: `if (!requireNamespace("quadprog")) stop(...)`. | In `make_downloads.R`, map exported functions that need a Suggests package (`optimal_contributions`/`ocs_quadprog`/`ocs_round` -> quadprog, `sel_exact` -> highs, ...) into `extra`. This is a process item for whoever owns the script. |
| 02-R10 | Low (cosmetic) | 02-subdivided.qmd:262-265 | `fmt(x, 3)` rounds without padding: the rendered text reads "-0.142, -0.043 and -0.01" and "baseline -0.143, -0.043, -0.01" (freeze). The mixed digits read as a different precision. | `_freeze/02-subdivided/execute-results/html.json`. | `formatC(x, format = "f", digits = 3)` for these six values, as line 780 already does for $\mathbf c$. |
| 02-R11 | Low (style) | 02-subdivided.qmd:700, 702, 706-708, 735-736 | `$` on data frames (`ct_loss_gain(res, "equal")$delta_pct`, `lg$dist`, `lg$delta_pct`) where the rest of the chapter uses `[[ ]]`. No wrong value today (the names match exactly), but this is the partial-matching pattern the project bans. | Read. | `[["delta_pct"]]`, `[["dist"]]`. |
| 02-R12 | Low (wording) | 02-subdivided.qmd:97-101 | "the expected $f_{ij}$ is the base-population floor of the panel" mixes the two names 01 keeps apart: the base-population floor of @eq-hp-ibs-ibd against the panel floor (01:402-411). The sentence goes on to name the panel floor correctly. | 01:334-337, 01:402-409. | "... is the base-population floor $m^{-1}\sum_k(p_{b,k}^2 + q_{b,k}^2) \ge 1/2$ (@eq-hp-ibs-ibd)". Drop "of the panel". |

No High finding. 02-R1 is the only claim that is wrong as written.

## Checklist (criteria 1-9)

1. **Numbers.** Results in the prose are inline, except R1 (carried from 07), R2, R3 and the parameter echoes of R4/R5. The published values (Tables 2b, 3 and 5, Eq. 14 and the quoted percentages) are quotations, labelled as such. They agree with the local annotated reading in `reference/caballero_toro/` (provenance only; the book does not read it).
2. **Seeds.** `set.seed()` sits immediately before every draw that matters: 5 (line 246), 7 (377, 1062), 11 (403), 1 (486), and `100 + scheme` (923). `simulate_data(book_cfg)` seeds itself (`R/00_data.R:39, 132`). No AlphaSimR or MaCS call.
3. **Identities.** Asserted: $\bar f \le \tilde f \le \tilde s$; @eq-fbar-decomp (a genuine check: `contrib_fbar` sums to $\tilde f - \bar D$); $\bar D = \tilde f - \bar f$, which follows because `ct_partition()` computes `F_ST` from `D_bar` and the chunk compares it with $(\tilde f - \bar f)/(1 - \bar f)$; @eq-self-coancestry; @eq-alpha-g; $(1-F_{IT}) = (1-F_{IS})(1-F_{ST})$; @eq-f-stats-het; @eq-gd-partition; @eq-ratio-identities with the $N_i(1-f_{ii})$-weighted $G$; the census mean of $f$; the literal double sum; $GD_T = 1 - \theta_S = GD_{BI} + GD_{BS}$; $GD_{WI} = 0$; $GD_{WI\text{-}hyb} = H/2$; $\mathbf c$; and the $N_e$ algebra. Not asserted: the frequency form of the Nei distance (R7) and the exact $F^{\text{btw}}$ ratio (R6). The drift accounting of 02:605-615 is algebra plus an expectation, measured in 03 (03:322-330); that is acceptable.
4. **Reads.** Only the installed package and `_common.R`; no `book_data()`, `report/`, `data/` or `reference/`.
5. **Package.** Installed `hybdiv` (packaged 2026-11-26 15:07 UTC) is identical to the working tree for all ten functions the chapter reaches: `simulate_data`, `simulate_lines`, `build_ctx`, `theta_pools`, `gd_partition`, `line_weights`, `ct_partition`, `ct_loss_gain`, `optimal_contributions` and `molecular_coancestry`. All exported. The uncommitted diffs in `R/00_data.R`, `R/01_metrics.R` and `R/11_stage2.R` are roxygen and comments only. `inst.R`.
6. **Orphans.** The chapter has no figure chunks; `docs/02-subdivided_files/` does not exist; `_freeze/02-subdivided/` holds only `execute-results/{html,typ}.json`, with hash `01c90e43...` = md5 of the current source. Nothing is orphaned and the freeze is current. `book/downloads/02-subdivided.R` matches `knitr::purl` of the qmd, code line for code line. Its only diff against HEAD is the new header line (R9).
7. **Stochastic assertions, rerun over 20 seeds.**
   - `alpha-baseline-check`, simulation arm: seeds 1-20 in place of 5. Max $|z|$ per seed 0.25-2.78, against the tolerance 4; 0/20 fail.
   - `ne-gene-dropping`: 20 independent seed sets x 3 schemes (60 slope tests). Max $|z|$ 2.19 against the tolerance 3; 0/60 fail. Mean $z$ is -0.13 (random), -0.30 (mother once) and -0.31 (both once): no detectable bias at this resolution, which agrees with the THREAD note on $(4N-2)/(V_k+2)$.
   - Toy negative controls: 20/20. The `H_T_l > 0` guard: 16/20 (R8).
   - `tbl-keystone-check`, unequal usage: 20/20.
   - `fst-two-forms` ratio: 1.775-1.798, an identity (R6).
   - The exact-enumeration arm is deterministic.
8. **Comparisons.**
   - $N_e$: the unit is the pedigree, R = 30 per scheme, s.e. of the slope reported. The schemes are not paired, and they need not be: each is tested against its own formula, and the "doubling" is the formula's.
   - $\alpha_i$ baseline: 60 independent samples, s.e. reported.
   - `fl-ranges` and the seed-7 hybrids: one draw, and labelled as such.
9. **book/data.** The chapter reads none. The only cached result it cites is 07's `metric_redundancy.csv`, which 07 declares external with no producer. 02 calls it "cached", correctly (but see R1 for what it says about it).

## Also checked, no finding

- The open difference at 02:1017-1021 (equal weights, $-6.92/-6.94$ against the printed $-6.8/-7.0$). Two alternative readings were tried: change relative to the census $GD_T$ (-11.2, +1.6, -11.2, -8.0) and off-diagonal-only means (-1.6, +4.2, -4.9, +2.3). Neither reproduces the printed column, so the difference stays open, as the chapter says (`eqw.R`).
- Algebra re-derived and found correct:
  - $\mathbb E[f_{ii}]$ and @eq-alpha-baseline;
  - the unbiased $2N/(2N-1)$ removes the bias;
  - $\tilde f \le \tilde s$ (Jensen);
  - $d_{ll'} = (p_l - p_{l'})^2$;
  - the genic-variance bullet ($m\beta^2 GD_T/4$);
  - @eq-het-split's terms equal $GD_T$ and $GD_{BS}$ per locus;
  - the expectation of $GD_T + GD_{BS}$ is invariant under independent Balding-Nichols redraws, finite line samples included;
  - $GD_{WS}$ falls by twice $GD_{BS}$'s gain;
  - $N_e$ = $Nn/(1-F_{ST})$ against $2Nn/(1-F_{ST})$, and 4/3;
  - $N_e = 1/(2(1 - e^{\text{slope}}))$.
- Cross-references read against their targets, all true:
  - @sec-hp-not-animal: departure 2;
  - @sec-hp-inbreeding: both statistics, which differ;
  - @eq-hp-gd and the partition at 00:484-488;
  - @sec-hp-popgen: the line as one allele identity counted twice;
  - @sec-catalogue: $GD_{WI}$ asserted $< 10^{-12}$ (06:534);
  - @sec-f-molecular and @tbl-panel-floor;
  - @eq-het-split, @tbl-het-partition-identity, @sec-heterosis-flat and @sec-heterosis-alignment;
  - @sec-response and @eq-response-genic: the hybrid case, 02b:492;
  - @sec-limits: the genic-variance gap, 11c:449-476;
  - @sec-stages S1.
- Rendered `docs/02-subdivided.html`: no `?@` unresolved reference. It will need the batch re-render anyway, for the cross-chapter text that has changed in 00 and 01.
