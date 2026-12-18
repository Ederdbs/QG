# 05-genomic-era, round 2, iteration 1: continuity (chapter mode)

Text judged: `book/05-genomic-era.qmd`, 2175 lines, md5 `ddcf9921`, unchanged since commit `9095dbd` (no round-2 edit yet; every round-1 locator of the THREAD entry still matches). Earlier chapters judged at their round-2 working-tree text: 00, 01, 02, 02b, 05b, 03, 04, 04b, 04c (and 90, 11b, 12, 04d as readers/owners). Read: `THREAD.md` (05 entry and every Owed line naming 05), `part-foundations-r2*.md`, `part-simulation-r2*.md`, `part-introduction-r2*.md`. Nothing run; chapter chunks were read, not executed. Cross-reference resolution by script (labels `{#sec-|eq-|fig-}` and `#| label: tbl-`).

Owner vocabulary: "this chapter" = 05 changes; "earlier fix now" = an approved earlier chapter or 90 must change before 05 closes; "later Owed" = a not-yet-reviewed chapter.

## Findings

### 05-C1 (H; recorded as M in 04c-C7, binding by part-simulation-r2-verdict:65) A1-A8 scope sentence is false for 03 and 04c and wrong in its wording for 04 and 04b. Owner: this chapter.
- `05:17-22`: the F4 panels, backcross populations and AlphaSimR cycles "depart from assumptions A2 and A5", and "A1-A8 are this chapter's list, not a list the Simulation part uses (@sec-sizing and @sec-backcross map their departures onto it; @sec-simulating-crosses and @sec-alphasimr do not)".
- `03:183-186`: the generator "meets A1, A2, A5, A7 and A8", stores the frozen base of A6, and A3/A4 "do not arise". `04c:2412-2431`: Step 8 keeps A1, A3, A4, relaxes A2 (outbred founders) and the linkage half of A5, keeps A7 for the diversity metrics, does not use A6, departs from A8. So 03 and 04c do map themselves; the clause is simply false for them.
- `04:43-52`: A2 is used for the parents (the F4 panel is "not yet A2's product"), A3 only if within a pool, departures A5 and A8, A1/A4/A6 not used, A7 met. `04b:67-87`: A2 holds of the recurrent parent and DH-fixed lines, A3 does not hold, A5 dropped in the main body and used in @sec-bc-connects, A1/A4/A6 unused, A8 not used in the main body. "Depart from A2 and A5" is therefore neither what 04 nor 04b says of its own populations.
- Pointer mismatch that 05 should not repeat: 03:183, 04:46-47, 04c:2412 all say the labels are "listed in @sec-hybrid-programme" (00:18-37 restates them); 05:47-156 declares them. 05 says nothing of 00's restatement.
- 05:14-16 uses `simulate_lines()`/`simulate_data()` of 03 as the candidate set of every selection in the chapter; that is the one Simulation chapter whose generator IS this chapter's data, and 03 says it meets A1, A2, A5, A7, A8. The sentence hides this.
- The four chapters place themselves in their own words; 05 can say that and name where. This is the Owed line "04c-C7 / 04-C3 / 03-C8 / 04b" (THREAD 03:508, 04:562, 04b:597, 04c:631). Not settled. part-simulation-r2-verdict:65: "05 cannot pass with 04c-C7 unfixed".
- Open wording of 04c for the A7/A8 verbs is for 05's sentence to avoid, not to settle (simulation-C2, closed in 04c and 04).

### 05-C2 (H) "preserve divergence ... the heterosis engine" contradicts 05b, 00, the preface and A7 of this chapter. Owner: this chapter.
- `05:1655-1659` (Step 6): "between pools, *preserve* divergence, because that is the heterosis engine (@sec-heterosis proves the identity, @sec-stages Trap 3 states the prescription)".
- Against: `05b:31-35` and `05b:2841-2846` (GD_BS "monitored, not minimised, and not a target"; paid for out of GD_T in expectation under neutral divergence; heterosis moves with divergence only where it falls on the dominance loci, `05b` @sec-heterosis-alignment, @sec-heterosis-flat "Divergence is not a bonus"); `05b:335-342` (a gain in GD_BS is not a gain in the total; shared term GD_T is the larger one, 0.3281 against 0.0336); `index:62-72` (the "engine" wording was withdrawn at foundations-C5, CLOSED in part-foundations-r2-verdict); `00:73-82` (divergence raises expected heterosis only through loci with dominance, not in expectation under neutral divergence). `05:145-148` (A7) itself sends "what the divergence between pools is worth in heterosis" to @sec-heterosis and says "the two must not be mixed".
- "@sec-heterosis proves the identity" has no antecedent in the sentence: 05b proves `2 GD_WI_hyb = GD_T + GD_BS` (@eq-het-wi-hyb) and the per-locus split (@eq-het-split), neither of which says divergence is the engine.
- Owed as THREAD 05b entry "-> `05`: 05:1656-1658" (05b-C3), also in part-foundations-r2 "Already owed" ("preserve"/engine wording). Not settled.

### 05-C3 (M) "F_ST held in a band" is more than 05b derives and than 08 claims. Owner: this chapter.
- `05:1792-1794` (Step 6 Check) and `05:2165` (checklist row): "F_ST held in a band, not maximised".
- `05b:932-936`, `1849-1855`, `2313-2315`, `2842-2845`: only the upper side is argued, "no lower edge, no bounds and no procedure". `08:277-281`: "hold F_ST in a band ... this chapter does not establish the width". The same wording is already withdrawn from 05b (05b-D11) and the 05 half is Owed ("`05` open" in the 02 entry, THREAD:317). 05 carries the recommendation with neither the caveat nor the pointer to the one-sided derivation. Not settled.
- Same cluster as 05-C2; one edit may serve both, but the claims differ (engine vs band), so they are listed apart.

### 05-C4 (M) The usage-weighted pool frequency has two symbols across the book. Owner: this chapter, 05b/02b or 90 (one of the two sets must change).
- `05:259-260`: $\tilde p_A$, $\tilde p_B$ (also `03:533` and the 90 row at `90:268`, `90:276` "$\tilde p_A$, $\tilde p_B$, $\bar p$").
- `05b:2154-2159`: $p_{A,w}$ (and $p_{B,w}$); `02b:640-648`: $p_{Ak,w}$ with $p_{A,w}$ named in the same sentence; `90:212`: row "$p_{A,w}$ ... $\sum_i w_{A,i}u_{ik}$". 90 therefore carries both rows for the same quantity.
- Owed since 05b-C16/M26 (THREAD 05b entry "-> `05`: 05:259"); the part-foundations-r2 "Already owed" repeats it. Not settled. The 05 use is one sentence plus the 90 row; the $w$-set is in two approved chapters. Not for me to pick; the finding is that one quantity has two names.

### 05-C5 (M) Attribution of Comstock et al. (1949) differs from 00 and 05b. Owner: this chapter. (The user-pending item "is the paper read" is unchanged and stays OPEN.)
- `05:91-95`: "@comstock1949 is the paper the book cites for the tester-based scheme".
- `00:256-264` and footnote: Kadoumi et al. describe the scheme, "trace it to @hull1945 and cite @comstock1949, with three later papers, for its outcome (a distinct heterotic structure and increased differentiation)"; Comstock "is cited here for its title and existence only". `05b:1313-1318`: same, "this chapter reports nothing of that paper beyond its title". So the book does not cite Comstock for the scheme: Hull 1945 is the scheme's origin via Kadoumi, Comstock the outcome via Kadoumi. 05 adds "as @sec-heterosis-gca-sca does", which is right for the title-only treatment and wrong for the first clause.

### 05-C6 (M) A4: "no later chapter treats it" is not true of 04d. Owner: this chapter (the sentence), with 04d as the reader that makes it false.
- `05:102-107`: "This book neither models nor measures that bias, and no later chapter treats it".
- `04d:8-14`, `04d:452-462`, `04d:1052-1064`: 04d simulates an overlapping line pipeline ("a stage holds cohorts of five different ages, parents of one cycle come from three stages"), cites A4 of @sec-genomic-era as the assumption it leaves, and reports a stock after 15 years and a gain per year because "the cycles overlap" and "a per-cycle rate is not computed". It models overlap; it does not measure the clock bias of a per-cycle $\Delta F$, which is what 05 means by "that bias".
- The old Owed line "-> `11c`: overlapping cycles" (THREAD 05 entry; 11c:116 only cites A4) did not name 04d. Both halves of 05's sentence need to say what 04d does and what it does not.

### 05-C7 (L) The matrix names G_VR1/G_VR2 are not tied to the book's $\mathbf G$ of 01; the 90 rows are still missing. Owner: this chapter (one sentence), 90 (rows).
- `01:96-100`: `vanraden_G()`'s $\mathbf G = \mathbf Z\mathbf Z'/(2\sum p_k(1-p_k))$ is "VanRaden's first parametrisation", and `01:198-210` (@eq-g-subset-drift) gives $\mathbf 1'\mathbf G\mathbf 1/2n^2$ as "the ratio-of-sums counterpart of $F_{drift}$".
- `05:36-39`, `05:466-467`, `05:497`: "a VanRaden $\mathbf G$ constrains drift", "$F_{drift}$ is exactly the quantity constrained when `G_VR2` goes into the optimiser"; `05:594-597` table: G_VR1 is "G_VR2 reweighted by 2p0(1-p0)", sign "positive, attenuated". Read together the book's $\mathbf G$ is Meuwissen's G_VR1, the attenuated case, not the one $F_{drift}$ is exactly; no sentence of 05 or 01 says so. The 05 wording "VanRaden $\mathbf G$ ... reporting $\Delta F \approx 1\%$ has reported $\Delta F_{drift}$" (05:497-499) is the exact form for G_VR2 only.
- 90 has no row for $G_{VR1}$, $G_{VR2}$, $G_i(p)$, $G_{LA}$, $G_{ROH}$ (grep of `90-notation.qmd`): Owed to 90 since 05-C19, open. $\mathbf G_{0.5}$ is in 90 (`90:51-62`).

### 05-C8 (L) $G_i(p)$ in 05 reuses $G_i$ of 02/90. Owner: this chapter / 90.
- `05:175`, `05:597`, `05:730` (matrix $G_i(p)$, Meuwissen's intensity-based relationship matrix) against `02:200` and `90:189` ($G_i = (s_i - f_{ii})/(1 - f_{ii}) = (1+\alpha_i)/2$, a per-individual statistic that 90 marks "**not** a relationship matrix $\mathbf G$"). 90 warns for $G$ and not for $G_i(p)$.

### 05-C9 (L) Three naming gaps with the Foundations/stages chapters. Owner: this chapter.
- `Fst_Wright` (05:1764-1787) is the quantity written $F^{\text{btw}}_{ST}$ in `02:461-473`, `00:696-702`, `08:165-167` and `90:277`; 05 never writes the symbol, so a reader cannot connect "three quantities in play" to 00's ratio $2 - F^{\text{btw}}_{ST}$. 05:1780-1781 prints the ratio without naming it.
- `05:1773-1776` calls `F_ST` "the standardised-variance form of @sec-subdivided (@eq-f-stats)"; 02 gives @eq-f-stats in coancestry form and the per-locus $y^2/(4\bar p\bar q)$ (02:466-470) but not that phrase; `05:454-457` is where the phrase is made.
- `05:1775` writes $\Delta p$ for the pool difference in space where `02:466`, `05b` and `90:211` write $y_k$ ($p_{Ak} - p_{Bk}$), and 05 itself uses $\delta p$ for the displacement in time (@eq-era-cov).

### 05-C10 (L) Two cross-references say more than their targets. Owner: this chapter.
- `05:83-84` cites @eq-het-wi-hyb for "that fraction is exactly twice `GD_WI_hyb`". That equation is `2 GD_WI_hyb = GD_T + GD_BS` (`05b:440`); the half-of-heterozygosity statement is the sentence before it (`05b:434-439`). `05:268-271` has it right.
- `05:432-435` says @sec-heterosis-id "measures that exact zero" (an inbred line's dominance contribution); `05b:574-580` says the chunk, on lines coded 0/1, "illustrates the algebra and tests nothing about the pool".

### 05-C11 (L) Forward promises to 11b only partly kept. Owner: this chapter (wording); 11b is true.
- `05:1481-1483`: "@sec-cycles shows that case -- there the diagnostic fires on the **unconstrained** run". `11b:692-697`: the $R^2 < 0.995$ rule also fires on the $\alpha_{\max} = 0.02$ arm and the neutral arm is under 05's 0.999, so "the threshold does not separate the arms in this chapter". True but incomplete (Owed in the 11b entry).
- `05:1809`: the price of the cap of 4 on truncation, with no budget, "is where it is paid back or not" in @sec-cycles. `11b:808-810` and `11b:841-843`: that arm is not run; the chapter answers for caps 6 and 3 at $\alpha_{\max} = 0.02$, neither repaid by cycle 15.

### 05-C12 (L) Selectors and panels used before the chapters that define them, without a forward pointer. Owner: this chapter.
- `05:278-283`, `05:1099`, `05:1111`, `05:1677`: `sel_greedy(w = 0/1)`, `sel_truncation()`, `sel_greedy_budget()`, `max_use` (defined in @sec-ocs/@sec-combinatorial, Optimisation part, after this chapter); the only citation of that part is `@sec-ocs` at 05:2037. `05:1742`: `s1_monitor()` is introduced without a pointer to the S1 panel of @sec-stages (cited elsewhere in 05 for Traps 2 and 3). The null and baseline machinery is flagged (05:307-312 "used here before it is reached"), which makes the omission for the selectors visible. 00:343 and 05b:2236 use the same `sel_greedy(w = 0)` the same way.

### 05-C13 (L) Opening and transition. Owner: this chapter.
- 04c's hand-over (`04c:2499-2501`) says the part "turns from generating populations to measuring their diversity, starting with @sec-genomic-era". 05:12-22 names what it takes from the Simulation part but not that move, and does not say why it opens the part before the catalogue (06) whose null and baseline it uses (05:307-312, 05:980). 05:41-45 gives the two halves of the chapter. The hand-over is true of the opening; the opening is silent on why this chapter first.

### 05-C14 (L) Ownership of two derivations. Owner: this chapter (cross-references).
- $\mathbf G_{0.5} = 4\mathbf f - 2\mathbf J$ is derived and asserted in 01 (`01:586-625`, @eq-g05, @tbl-g05-range); `05:165` calls it "this book's algebra, asserted in @tbl-era-centering-vs-structure" and `05:1865-1876`, `05:1904` re-state it without citing @eq-g05.
- Re-anchoring the base: 05 Step 1 (@tbl-era-rebase, `05:906-928`) and 11b @sec-cycles-freezing (`11b:228-290`, neutral arm, frozen against rebuilt, seeds 1-5, 15 generations) both demonstrate "rebased base gives exactly zero". They differ in object (selected set against a neutral pool across cycles) and 11b cites 05 (`11b:284`); acceptable, 05 owns the single-cycle zero. No action beyond the 01 cross-reference.

### 05-C15 (L) Checklist and names inside the chapter. Owner: this chapter.
- `05:2167`: "Is true genetic variance (or the best estimate of it) being tracked? | @sec-response". 02b says one-locus metrics cannot see the covariance term and that a flat gene diversity trajectory does not imply flat additive variance (`02b:718`, `720-760`); it gives no instruction to track it. The row is the only one with no step of this chapter, and the chapter does not say it is a pointer to a limit.
- The same selection (`sel_greedy(w = 1)`, equal to truncation) is "balanced" in `05:282`, `05:343` and "index-weighted greedy" in `05:1521`, `05:1615`, `05:1665`. 00:343 and 05b:469 call the `w = 0` plan "diversity-only" / "max-diversity" greedy.

## Owed items naming 05: state at this iteration

| Item (source) | State |
|---|---|
| 04c-C7 / 04-C3 / 03-C8 / 04b: A1-A8 sentence at 05:17-22 | OPEN -> 05-C1 |
| 05b-C3 and Foundations "preserve/engine", F_ST band (05:1656-1658, 1792, 2165) | OPEN -> 05-C2, 05-C3 |
| 05b-C16/M26: $\tilde p_A$ against $p_{A,w}$ | OPEN -> 05-C4 |
| Comstock (1949), user decision | OPEN, PENDING (unchanged); the wording issue is 05-C5 |
| 90 rows $G_{VR1}$, $G_{VR2}$, $G_i(p)$, $G_{LA}$, $G_{ROH}$ (05-C19) | OPEN, Owed to 90 (90 pending) -> 05-C7 |
| 11b side: R^2 fires on unconstrained run (05:1482-1483); cap "paid back" (05:1805-1809) | OPEN, wording in 05 -> 05-C11 |
| 11c: overlapping cycles (05-C6 old) | OPEN, and now also 04d -> 05-C6 |
| 12: "production scale" wording (00-C22) | SETTLED in 12 (`12:57-58` names 71 + 71, 25000 as the package's production and the `sim_config` default as something else); 06 settled earlier (`06:936-939`). Strike. |
| Keep true: A5 against 03:188-205; A6 / `ctx$p0` against 03:756-765 and `04c:2418-2423`; marker = QTL collapse against `04c:466`, `04d:1052-1056`, `08b:57-60` | TRUE, unchanged |
| Keep true: ID formula for the crossing block, not computed (05:416-446) against 05b:600-607 | TRUE |
| 05b:2101 "@sec-era-step1 shows the identity failing on a 60-hybrid truncation selection" | TRUE (`05:898-904`, @tbl-era-p0-identity) |
| 08b @sec-g-singular cites @eq-era-rank | SETTLED in 08b (`08b:289-298`), 05 owns |
| 01:487-491 promise (gap measured where reported) | KEPT (05:503-600, 617-664, 1350-1460) |
| 00-C6, 00 C-items on A3/A5/A8, "candidate pool", $d_k$ name, $\Delta F = 1 - e^{\text{slope}}$ | SETTLED in 05, still true against round-2 00, 11b |

## Checked and consistent against the round-2 earlier text (not findings)

- A1-A8 wording of 05 against 00:18-37 (A2, A3, A4, A5 incl. "founding draw only", A6, A7, A8 teaching scale), 03:188-205 (A5, effects at every marker, `n_qtl = 300` for `run_cycles()`), `R/00_data.R:9-10, 19` (71 + 71, 25000; sim_config 50 + 50, 5000) and `book/_common.R:22-24` (25 + 25, 2000).
- $\Delta F = 1/n_{gam}$, $N_e = 1/(2\Delta F)$, DH pool at $n/2$ (05:1161-1166, 1332-1339) against `00:@eq-hp-drift` and `00:750-760`; `next_pool()` (`R/14_cycles.R:30-44`) draws one Bernoulli per locus per new line, equivalent to `rbinom(m, n_gam, p)` with $n_{gam} = n$; 11b C2 states the same.
- $F_{hom}$, $F_{drift}$ against 00:681-690 and `90:267-274`; both the same definitions (per-marker ratio, polymorphic markers only, never-negative $F_{drift}$).
- $He = GD_T$, $\bar f = (\theta_A + 2\theta_{AB} + \theta_B)/4$, $GD_{BS} = \tilde f - \bar f$ against 02:489 (@eq-gd-partition) and `90:109-130`; `F_ST = GD_BS/GD_T` (@eq-f-stats) and $F^{btw}_{ST}$ ratio $2 - F^{btw}_{ST}$ against 02:455-480; $p_0$ as colMeans over the candidate set and the mean of the pools' sampled line frequencies (03:756-765, asserted there for equal pools; 05 owns the general uniform-usage statement).
- $\mathbf G_{0.5} = 4\mathbf f - 2\mathbf J = 8\mathbf Z_h\mathbf Z_h'/m$ (01 @eq-g05; 90 rows $\mathbf Z_h$, $\mathbf G_{0.5}$); $\mathrm{rank}(\mathbf G) = \mathrm{rank}(\mathbf f) - 1$ (01:580-585); $\mathbf B$ as the parent-usage incidence (90:53; 03:605 distinguishes its code-object `B`; 07:112, 08b:289-296 use 05's).
- $ID = 2F\sum d_kp_kq_k$ (@eq-het-id) and the shared term (05b:482-486); "dominance effect" for $d_k$; "candidate set" (no "candidate pool" left in 05; remaining in 90:36, `90:19` row "frozen candidate-pool allele frequency", Owed to 90, L).
- `run_cycles()` reduced form (05:97-100) against 11b C7, C8, C10, C11, C12: true. `ne_parents()` and both lenses per scenario (05:1820-1822) against 12:120-122, 164-170: true. 12's checklist (12:538-625) repeats items and owns the status number and richness as 05:2144-2149 says.
- Outbound references of 05: every `@sec-`, `@eq-`, `@tbl-`, `@fig-` target resolves (none missing). No number typed by hand in 05's prose corresponds to a computed quantity elsewhere (grep of 0.3617, 0.3281, 0.0336, kappa values: none); the 0.3617 of THREAD is computed live in both 00 and 05.

## Inbound `@sec-` citations to 05 (self-citations discarded; script over `book/*.qmd`, labels resolved to 05)

| 05 section | inbound | from |
|---|---|---|
| `sec-genomic-era` | 50 | 00 (2), 01 (4), 02b (2), 03 (2), 04c (2), 04d (6), 05b (2), 06 (7), 07 (4), 08 (1), 08b (1), 09 (1), 10 (1), 11 (2), 11b (4), 11c (1), 12 (2), 90 (4), 92 (2) |
| `sec-era-programme` | 22 | 00 (4), 04 (2), 04b (1), 05b (1), 06 (1), 07 (2), 08 (2), 09 (4), 11b (3), 12 (2) |
| `sec-era-step4` | 9 | 00 (2), 11b (3), 11c (3), 12 (1) |
| `sec-era-step7` | 4 | 01 (2), 10b (1), 90 (1) |
| `sec-era-step1` | 3 | 04g, 05b, 11b |
| `sec-era-step2` | 2 | 04g (2) |
| `sec-era-step6` | 2 | 06 (2) |
| `sec-era-fhom` | 1 | 05b |
| `sec-era-step5` | 1 | 12 |
| `sec-era-transposition` | 1 | 00 |
| `sec-era-fdrift`, `sec-era-protocol`, `sec-era-step3` | 0 | |
| **total, `@sec-` only** | **95** from 23 files | |

Non-section labels of 05 cited from outside: `eq-era-rank` 3 (01, 08b, 90), `tbl-era-signature-z` 2 (06), `eq-era-fhom` (00), `eq-era-rate` (06), `eq-era-cov` (12), `tbl-era-centering-vs-structure` (01), `tbl-era-seeds-z` (06), `tbl-era-hom-two-levels-het` (06); 106 label citations in all.

Reading: the chapter has a job (95 `@sec-` from 23 files, most of the book cites A1-A8 or the lens definition). Inside it the protocol is read mostly as a whole: Step 3 (`cov_diag`) and the $F_{drift}$ section have no outside reader, Step 5 (the audit, the chapter's own unexplained finding) one (12:593); the Optimisation part (09, 10, 10b) cites 05 for the assumption labels and `ctx$p0` and not for Steps 2 and 5, though it constrains the lens Step 2 and Step 5 audit. Broken targets: none.
