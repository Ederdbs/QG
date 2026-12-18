# 00-hybrid-programme -- round 2, iteration 2 -- verdict (re-review)

Text judged: `book/00-hybrid-programme.qmd`, working-tree version on `review-round2` (890 lines, uncommitted diff against HEAD).
Inputs: `it1-verdict.md` and `it1-response.md` (writer and programmer). `THREAD.md` was read and not edited.
Recomputation was done in `scratchpad/it2/`, never with `book/` as working directory:
- `ch00.Rmd` is the current chapter with only the `source()` path made absolute. `knitr::knit` gives 0 `## Error`, every `stopifnot()` passes, and every inline value renders.
- `checks2.R` holds the identities below.
- `R/` is unchanged since iteration 1, so the installed `hybdiv` = worktree comparison of iteration 1 still holds.

```
VERDICT: APPROVED
```

## PREVIOUS IDS

- 00-D1 -- CLOSED -- 00:145-164 now quotes @eq-mating-gca as 04e:265-271 prints it: $\bar v_k$ is the testers' frequency ("the pool-B lines in the factorial, not pool B"), and $\delta u_{ik} = u_{ik} - \bar u_k$ with the mean named. $p_{Bk}$ appears only for testers that are all of pool B (05b's case). Recomputed with $a_k \sim N(0,1)$ added (seed 99): the 04e form reproduces the factorial row effects to 9.1e-13 and 9.3e-13 on the two halves. Whole-pool-B frequencies miss by 2.997 and 2.766.
- 00-D2 -- CLOSED -- the model is declared where $a_k$, $d_k$ first appear (00:138-145): @eq-het-genotypic-value, additive plus dominance within locus, no epistasis. $a_k(u+v-1) + d_k(u+v-2uv)$ equals 05b:186's $a_k(2x-1) + d_k\mathbb 1\{x = 0.5\}$ on all four genotype pairs, so the homozygotes are $\pm a_k$ and the heterozygote is $d_k$. The epistasis counterexample (row effect $\eta\,\delta u_{ik}\bar v_l$) is exact: residual 2.8e-16, $\bar v_l$ = 0.25 vs 0.46 on the two halves. "and no epistasis" is added at 00:193-194. 00:74-76 names the model.
- 00-D3 -- CLOSED -- the wrong mechanism is gone. The displayed identity (00:207-212) matches my own derivation: cov = var h + $\kappa_+$ + $\sigma_{12}$, and var$(h+g^{(1,2)})$ = $\sigma^2_{1,2}$ + var h + $\kappa_+ \pm \kappa_-$. Numerically both sides are 0.9822258 (seed 99). At $\kappa_- = 0$ the "falls iff var h + $\kappa_+ < 0$" claim reduces to $V(\sigma^2 - \sigma_{12}) < 0$. A constructed $h \perp (g^{(1)} - g^{(2)})$ with var h + $\kappa_+$ = -26.9 gives 0.357, against 0.859.
- 00-D4 -- CLOSED -- the DH and selfing routes are separated, $(1 - 2^{-6})^{100}$ = 0.207 renders inline, and A2 is named as the idealisation behind $GD_{WI} = 0$ and $F_{(ab)} = f^L_{ab}$ (00:95-102).
- 00-D5 -- CLOSED -- the recycling rule is stated as the assumption the S4-to-next-cycle link depends on (00:267-280) and in the caption. Testcross-merit recycling (00's own description, MRRS, and the @sec-alphasimr loop) is named as the alternative. Checked against 04c:1843-1864 (elites on mean testcross phenotype; commercial set from the last cycle only) and against `R/14_cycles.R:158-162` (`line_weights()` -> `next_pool()`).
- 00-D6 -- CLOSED -- 00:385-388 now has S3 per se and S4 on predicted merit "with or without the budget $\alpha_{\max}$". This no longer contradicts 00:238-239.
- 00-D7 -- CLOSED -- 00:388-397 calls the ledger external, cached and not regenerable, with stage losses re-based on same-size baselines whose shares do not add. This matches 08:742-765 and 08:849-853. The ordering is scoped to "that ledger".
- 00-D8 -- CLOSED -- (a) the survivor-sample limit and the era-0 start values are at 00:423-428. The source (scratchpad `kadoumi.txt` l. 152) names "the pre-GS period (eras 0-2)", so "before the genomic-selection era" is the authors' own division. (b) The W&C/PLINK estimator is declared not to be the book's $F_{ST}$ (00:411-416). (c) SS $H_e$ and the MAF < 0.05 share are added: Table 2 gives SS 0.278 in era 0 and 0.281 in era 4, and the text at l. 89 gives "increased by 20.76%, reaching 22.3%". See 00-M12 for the precision of this rendering.
- 00-D9 -- CLOSED -- Comstock et al. (1949) is now cited "with three later papers, for its outcome". This matches Kadoumi Par5 (`kad.xml`).
- 00-D10 -- CLOSED -- the A5 bullet (00:29-34) no longer asserts neutrality and limits linkage equilibrium to the founding draw, as 05:109-126 does. `simulate_lines()` draws each locus independently (`R/00_data.R`, rbeta/rbinom per locus).
- 00-D11 -- CLOSED -- $s_i$ is now "identical in state" with the *molecular* $F_i$, and the IBD reading is shown false inline: $(1 + 0.63516)/2 = 0.818$, recomputed from `ibs_base`. @sec-hp-inbreeding names the molecular $F_i$. The chunk asserts $s_i = (1 + F_i)/2$ on all 625 hybrids. A new wording defect at the same place is 00-M13.
- 00-D12 -- CLOSED -- 00:682-690 describes the per-marker mean of @eq-era-fhom (05:231). `freq_metrics(S_div)` gives $F_{hom}$ = -0.006968893, identical to $1 - \overline{p q/(p_0 q_0)}$ over the base-polymorphic markers.
- 00-D13 -- CLOSED -- "near twice" is replaced by $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST} \in [1,2]$. This is now asserted in `hp-heterozygosity` (0.1024003 on both routes; ratio 1.814223 = 2 - 0.185777).
- 00-D14 -- CLOSED -- the caption now says "the two steps that act on A x B crosses, testing in cross (not one of the four stages) and S4", which is consistent with 00:244-247.
- 00-M1 -- CLOSED -- 00:74-82 gives the model, the compensation step and the @sec-heterosis-alignment pointer. The compensation is checked against 05b:690 and the alt text of 05b:708.
- 00-M2 -- CLOSED -- the factorial excess is $(p_A - p_B)^2/2$, with residual 1.7e-16. The hybrid per-marker heterozygosity equals $p_Aq_B + p_Bq_A$ to 1.1e-16.
- 00-M3 -- CLOSED -- the new wording is "higher at the last cycle than at cycle 0 in every run ... though not in every cycle of every run". Recounted from `book/data/cycles_*.csv`: net 15/15, 10/10, 15/15, 4/4; monotone 14, 5, 15, 3.
- 00-M4 -- CLOSED -- the `hp-f-hybrid` echo is now reported ("exactly 0" renders), and $\theta_S = \mathbf w^\top\mathbf f^L\mathbf w$ is stated with $w_a$ = slots/$2n_{sel}$ (sum 1, pool A 0.5). The no-selfing recursion is in the prose with its symbols defined. I derived it independently: the IBS probability over random pairs of the $2n$ copies, with replacement, is $[1 + c_{t-1} + (2n-2)c_t]/(2n) = c_{t+1}$, so $\mathbb E[H_t]/H_0 = 1 - c_{t+1}$, with $c_{-1} = -1$ and $c_0 = 0$ for heterozygous founders. The recursion gives 0.6131158, the chunk's expected value. The chunk comment uses the prose symbols only.
- 00-M5 -- CLOSED -- the provenance disclosures are moved to footnotes, and the remark on the 11-corpus window is removed.
- 00-M6 -- CLOSED -- pointers are added at first use (inbreeding coefficient, IBD, drift, $H_e$, the fixation index); heterosis and the dominance effect are defined; $H_t$ and $\mathbb E[\cdot]$ are separated; $\bar p_k$ is defined once (00:444-446) and is consistent with 00:451 and 00:461.
- 00-M7 / 00-R7 -- CLOSED -- the check is relative at `tol_id`; `gca_err` = 3.7e-13 is printed.
- 00-M8 -- CLOSED -- the S2 row now reads @sec-sizing, @sec-mating, @sec-stages. Leaving out 05b is argued (a pointer, not a treatment) and accepted.
- 00-M9 -- CLOSED -- the `{#sec-hp-drift}` label exists at 00:706. 11b's retarget stays with 11b.
- 00-M10 -- CLOSED -- @tbl-catalogue-bias (06:839) is cited for the Monte Carlo check of the formula; the chunk's random subsets are declared as the reference only.
- 00-M11 -- CLOSED -- the sentence is scoped to "the theory ... that this book draws on".
- 00-R1, R2, R3, R8, R11 -- CLOSED -- through D8, D12, D10, D8(b) and D1.
- 00-R4, R5, R6 -- CLOSED -- the new assertions (`Gst_Nei`, the ratio identity, the partition sum, $N_s \in [1/2, 1]$ with values 0.7442 and 0.7458) pass in a fresh knit.
- 00-R9 -- CLOSED -- the first part is fixed through M1. The withdrawal of the second part is accepted. For fixed $d_k$ and independent neutral drift of the two pools from $p_{0k}$, $\mathbb E[p_Aq_B + p_Bq_A] = 2p_{0k}q_{0k}$ by independence and $\mathbb E[p] = p_0$. The condition is therefore not needed.
- 00-R10 -- CLOSED (contested, upheld) -- iteration 1 dismissed it: the single draw is declared at 00:194-196.
- 00-R12 -- CLOSED (contested, upheld) -- iteration 1 dismissed it: the hand-typed values match the source (re-checked against Table 2 and l. 89 of the source).
- 00-B1 -- CLOSED -- see 00-D9.
- 00-B2, 00-B3, 00-B4 -- CLOSED as findings -- each attribution is now declared unverified in a footnote, nothing is taken from those papers, and none is decisive. They remain under NOT VERIFIED.
- 00-C1, C2, C3, C5, C6, C7, C9 (00's part) -- CLOSED -- through D1, M9, D13, D2, D10, M8 and M10. The other owners' parts are listed below.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- **00-M12** `00:421-423` -- the precision of the Kadoumi quotation added under D8(c). There are two problems.
  - "SS $H_e$ stayed at 0.278 to 0.281" reads as a range the SS values stayed within. Table 2 of the source gives 0.278, 0.284, 0.272, 0.290, 0.281 for eras 0 to 4. 0.278 and 0.281 are the era-0 and era-4 endpoints, not the range.
  - "rose by 20.76 %, to 22.3 % of markers" copies the source's own ambiguous sentence. A relative rise, and percentage points (a start near 1.5 %, set beside NSS 3.68 % -> 18.28 %), give very different starting shares, and the text does not say which.
  No inference of 00 depends on either number.
- **00-M13** `00:629-632` -- the D11 fix inserts ", with $F_i$ the *molecular* inbreeding coefficient ... (the fraction of markers at which $i$ is homozygous)" before "which is 1 for an inbred line and 0.5 for an individual heterozygous at every marker". The relative clause now attaches to $F_i$, for which 0.5 is false: the molecular $F_i$ of a fully heterozygous individual is 0. The values are those of $s_i$, and the parenthetical definition next to it lets a careful reader recover the meaning.

Two non-disqualifying observations; the threshold of three is not reached.

## Continuity follow-ons created by the fixes (owners, not 00)

- From D8(b): 00 now declares Kadoumi's W&C/PLINK index not to be the book's $F_{ST}$. Three chapters still write it $F_{ST}$:
  - 08:310-311 ("while $F_{ST}$ rose", citing @sec-hp-cycle for the numbers);
  - 11:370, 11:393, 11:396;
  - 04f:1036 ("The $F_{ST}$ of 0.223 of @kadoumi2025").
  Owners: 08, 11, 04f.
- From D1: 02b:584-586 cites @sec-hybrid-programme for a GCA dominance part "evaluated at the opposite pool's allele frequencies". 00 now says testers' frequencies, which equal pool B's only when the testers are all of pool B. This joins 00-C1 (04e:259-262 and 05b:975-977 still print the pool-frequency form). Owners: 02b, 04e, 05b.
- From D13 and D1: the 00 entry of `THREAD.md` still says "near twice it" and "an average effect at the opposite pool's frequencies". To be updated at close.
- Still open with their owners from iteration 1:
  - 00-C1: 04e, 05b
  - 00-C2: 04 (04:1061), 04c (04c:800), 11b (11b:642, now retargetable to @sec-hp-drift)
  - 00-C4: 08, 11
  - 00-C7: 04e
  - 00-C8: 08
  - 00-C10: 01
  These were not re-checked as settled in this iteration.

## WHAT WAS VERIFIED

- **Fresh knit** of the current chapter (`it2/ch00.Rmd`): 0 errors, all assertions pass. Rendered values:
  - $F^{(6)}$ = 0.9844, 0.207;
  - `gca_err` 3.7e-13; correlation 0.859; top-5 shared 3; s.d. 5.90 / 5.84;
  - GD 0.3281 / 0.3209 (s.e. 0.00013, expected 0.3210) / max 0.3251 / greedy 0.3296;
  - $H_e$(A) 0.295, $H_o$ 0.362, $H_e$ 0.328, $GD_{BS}$ 0.0336;
  - IBS 0.7264 / 0.6351;
  - $s_i$ 0.818; max $|F_{(ab)} - f^L_{ab}|$ "exactly 0";
  - drift 0.597 (0.599), 0.612 (0.613), 0.346 (0.349).
- **D1**: `checks2.R`, $a \sim N(0,1)$ with seed 99. The 04e form against the factorial row effects with $a_k + d_k$ gives 9.1e-13 / 9.3e-13; whole-pool-B frequencies give 2.997 / 2.766.
- **D2**: genotype-value equivalence with 05b:186 checked on the four $(u, v)$ pairs; epistatic row effect residual 2.8e-16.
- **D3**: identity, both sides 0.9822258. Counterexample at $\kappa_- \approx 1.5\times10^{-16}$, var h + $\kappa_+$ = -26.88: correlation 0.357 against 0.859.
- **D12**: `freq_metrics()` $F_{hom}$ = per-marker form = -0.006968893.
- **D13**: 0.1024003 (`gd_partition`) = 0.1024003 (`Gst_Nei`); 1.814223 = 2 - 0.185777.
- **M2**: residuals 1.7e-16 and 1.1e-16.
- **M3**: counts from the four csv files, as listed above.
- **M4**: recursion 0.6131158 (independent loop); $\sum w$ = 1, pool A 0.5.
- **D8, D9, M12**: the Kadoumi full text. `kadoumi.txt` l. 89 (He, MAF tail) and l. 152 (pre-GS eras 0-2, survivor sample); `kad.xml` Table 2 (SS He by era) and Par5 (Comstock et al. 1949 cited for the outcome).
- **D5**: 04c:1843-1864 and `R/14_cycles.R:158-162` read.
- **D7**: 08:740-765 and 08:849-853 read.
- **D10**: 05:109-126 read.
- **Cross-reference labels** used by the changed text exist:
  - in 05b: @eq-het-genotypic-value, @eq-het-value, @sec-heterosis-alignment, @sec-heterosis-gca-sca;
  - in 04e: @eq-mating-gca;
  - in 08: @sec-stages-ledger, @eq-stages-fst-ratio;
  - elsewhere: @sec-sizing (04), @sec-alphasimr (04c), @eq-era-fhom (05), @tbl-catalogue-bias (06), @sec-hp-drift (00).
- `[@caballero2002, Eq. 8]` (unchanged text, checked for context): Eq. 8 of the paper is $GD_{BS}/GD_T = F_{ST}$ (scratchpad `ct2002.txt`).
- `book/downloads/00-hybrid-programme.R` has the same timestamp as the chapter and contains the new prose and chunk code.

## NOT VERIFIED

- 00-B2 (that @eding2001's estimator has the form of @eq-hp-ibs-ibd), 00-B3 (@griffing1956 notation) and 00-B4 (@comstock1948 for Design II). Each is declared unverified in a footnote of the text, and none is decisive. Reading the three papers would verify them.
- Whether Kadoumi's "+20.76 %" is relative or in percentage points (00-M12). Not decisive; Fig. 3 of the source would settle it.
- Falconer & Mackay chapter locators: not decisive (refcheck, table of contents only).
- The rendered HTML/Typst: the chapter is not re-rendered yet (done at close). That the cross-references resolve was checked by label search only; a render would verify it.
