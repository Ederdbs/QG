# 06-metric-catalogue, round 2, iteration 1: nature-reviewer (advisory)

Assessment boundary: a bounded review of one chapter, `book/06-metric-catalogue.qmd` (1028 lines), not a manuscript. Line numbers refer to the .qmd. THREAD.md was used only as the record of what earlier chapters establish. Another agent rules on these findings. Nothing in the book was edited.

Checks that did not run: the installed nature-reviewer copy lacks `nature-shared/` (so `core/consistency-sweep.md` was not applied) and lacks `scripts/`. Only the in-skill references (taxonomy, axes, forensic audit) were available. The forensic pass below is manual.

Isolation: three reviewers ran as separate sonnet subagents with the same packet and different emphasis briefs (R1 mathematical correctness, R2 evidence-to-claim fit and reproducibility, R3 significance and readability). Each was told not to read the others or any other file under this chapter's review folder. Mutual blindness holds at the context level. One caveat: all three could read THREAD.md and the repository, so shared prior knowledge is possible. R1 re-ran chunks in a scratch script and R2 read the frozen html.json; R3 read the source only.

## Shared claim summary

The chapter defines the diversity metrics once, shows that group coancestry and Nei's He are one quantity, derives the sampling bias of a whole-population baseline, replaces it with a random-subset reference (alpha), reads every metric as a z against that null, and adds the GD_BS heterotic-group partition and a dominance-weighted lambda_d.

## Overall verdict

No blocking concern. The algebra is sound (R1 re-derived the theta/He identity, the bias formula, the bounds on theta and N_s, the partition and the lambda_d identity). R2 found no arithmetic inconsistency. The concerns are claims worded more strongly than the printed output allows (06-X1, 06-X2), one unstated yardstick problem (06-X3), and framing (06-X4). Recommendation posture: minor revision of text, no new experiment required.

## Concerns (synthesis keys; reviewer origin in brackets)

### 06-X1 (Major, Blocking No) "Would a GD constraint flag it" is tested with |z| > 2, not with alpha [R2-M1, R1-m3, R3-M2 in part]
- Claim pointer: 1011-1017 ("holds ... on 8 of 20 draws at |z| <= 2"; "robust statement is the contrast in magnitude between GD and ANE"), and 961-968.
- Evidence pointer: the book's constraint is an alpha budget (eq-catalogue-alpha, 872; budget example 5 percent at 934-936). Capped truncation has alpha 0.00333 on the main draw (909-913), far below any budget, so on the alpha criterion the constraint flags it on no draw. The z criterion is a different test: GD flags it on 12 of 20 draws, median z -2.08. The main draw z (-1.4, 966) is at the weak end of the 20-draw range (-4.16 to -0.35), so the "another pattern" framing at 964-968 uses an atypical draw. R1 adds that a loss constraint is one-sided, so z < -2 is the right threshold (all 12 exceedances are negative on its re-run), and that the s.d. from 300 draws carries about 4 percent error that is not propagated into the counts (970-980).
- Why it matters: this sentence is the bridge to the recommendation in @sec-choosing (1020-1021) and reads as a statement about the alpha constraint.
- Resolution test: either compute alpha for the capped truncation on the 20 draws and compare with the stated budget, or restate the claim as a statement about z (drop "constraint" and "flag"), use the one-sided threshold, and say the large z are standardised effect sizes with no tail-probability meaning (null of 1000 draws has nothing near z = -17 or +35).

### 06-X2 (Major, Blocking No) The z yardstick is used to compare lenses and is also shown to track null spread, not harm [R3-M2, R2-m1]
- Claim pointer: 961-965 and 1005-1021 (F_drift "separates truncation from random subsets more strongly than" GD; recommendation that the constraint should look beyond GD).
- Evidence pointer: 278-281, where the chapter itself explains the N_e,par/theta order reversal by "theta varies far less among random subsets". There z measures discriminating power against sampling noise. R2 notes the null s.d. of theta and N_e,par are printed nowhere, so the "because" at 277-280 is untested (the z table 950-959 shows the reversal, not the cause). R1 re-ran the null (GD z -17.1, N_e,par -12.2) and confirms the reversal itself.
- Why it matters: the move beyond GD rests on z magnitudes whose meaning the chapter has already qualified.
- Resolution test: state that z compares discriminating power, not size of loss; print the null s.d. (or CV) behind 277-280, or soften "because" to "consistent with"; give each metric's truncation difference in its own units beside z, or drop the "more strongly than" comparison.

### 06-X3 (Major, Blocking No) The "most of the rise" attribution for GD_BS is stronger than a 27-81 percent band supports [R2-M2, R1-m6, R3-m8]
- Claim pointer: 639-645 ("Under the matched rule most of the rise is the usage-concentration effect ... none of it needs a heterosis reading"); 544-547.
- Evidence pointer: frozen output shares 81 percent (5x12), 49 percent (7x17), 27 percent (10x23) (565-621). The text says which rule is the right control "was not settled" (638-639) and then labels the 81 percent rule "the matched rule". The "rise" uses different baselines in two places: 0.0374 single random set, rise 0.0150 (546-547), against the 300-draw mean 0.0358, rise 0.0166 (591). R1 finds Monte Carlo error on the share negligible (about 0.5 percentage points), so matching rule, founder draw and subset size are the uncertainties that dominate.
- Resolution test: report the band, delete "most" unless one rule is justified in advance, use one baseline, say Monte Carlo error is negligible next to the rule dependence; or add a control that keeps index-based line choice and removes concentration. R3-m8 adds that the take-home (a rising GD_BS under truncation is not evidence of more heterosis potential) should come first and sits uneasily with presenting GD_BS as the heterosis divergence term at 497-499.

### 06-X4 (Major, Blocking No) No up-front decision aid; the "no loss" definition is thin and its scope implicit [R3-M1, R3-M3, R3-m9]
- Claim pointer: 12-35 (chapter "defines the catalogue once"), 16-17 ("settles what no loss means"), 920.
- Evidence pointer: no summary table of metric, question answered, input group, redundancy and role (constraint or post hoc) after 1021; the recommendation is deferred to @sec-choosing. alpha is relative to uniform random subsets of n hybrids (867-878), so it measures departure from sampling expectation in one selection step, not retention across cycles or against the founder pool (multi-cycle only in passing, 245-246). The limit-setting section computes one number at 25+25 scale and says it "does not transfer" (938-941). The capped truncation is compared with an uncapped random reference without saying alpha is conditional on that reference class (965-969).
- Why it matters: a breeder can take alpha as an absolute retention figure, which it is not.
- Resolution test: one-screen summary table early; two or three sentences of scope under eq-catalogue-alpha, including the reference class.
- Severity note for the editor: R3 rated these Major on framing alone; a ruling of Minor would be defensible, since no evidence claim fails.

### Minor comments

- 06-m1 "An uncentered version would only re-measure theta" [R2-m4, R1-m4, both independent]. Lines 472-479, 481-491. The Rayleigh argument gives only lambda_1 >= n*theta; the output shows the uncentered ratio nearly constant (1.47 on the random subset, cache range 1.44-1.51) and lambda_1 within 0.017 percent of the bound. That supports "dominated by the theta direction, nearly constant, uninformative", not "re-measures theta". Reword or show the correlation with theta.
- 06-m2 "about a third" and "more than half" mix an s.d. fraction with a variance share [R2-m3, R1-m2, both independent]. Lines 341-347, 303-306, 350-351. Chapter 07's residual (07-choosing-metrics.qmd:413-421) is a fraction of the s.d. of ranks after regression; line 347 gives rho^2 = 0.87 (variance left about 0.13) next to "a third" (sqrt(1 - rho^2) about 0.36). Say which quantity, show rho and sqrt(1 - rho^2). R2 adds these numbers are typed, not computed, so they go stale if chapter 07 changes.
- 06-m3 Cost comparison of the two routes to theta [R2-m2, R3-m6]. Lines 148-152, 166-175. The operation count is at n = 200, m = 25000 but timing is at n = 60, m = 2000 (7.55 against 112.89 microseconds, ratio 14.95); the N x N storage and construction cost of f is not stated; 172-174 reads as a fragment. Limit the claim to "once f is in memory" or state the scale.
- 06-m4 lambda_d demonstration cannot show a departure from 1/2 [R2-m6, R3-m7]. Lines 776-813, 718-725. d_k is drawn from a gamma law independent of H_S and D_G (801), so 0.505-0.512 is noise around 1/2 and the sign conditions (718-723) are never tested where they fail. The check is algebraic (relative error 3.8e-15). Say it tests the algebra; add a mixed-sign or D_G-correlated case; label the result as the book's own (R3: originality is not signalled).
- 06-m5 N_s edge example [R2-m5, R3-m3]. Lines 182-207. "Five individuals give N_s = 1, not 5" holds for the all-0.5 row only; the all-1 row gives 0.5. Say "at most 1". R3 adds one sentence on why N_s is kept (adds nothing beyond theta).
- 06-m6 GD_ref has a closed-form expectation that is not asserted against the Monte Carlo value [R1-m1]. Lines 822-823, 874-875, 885-895. Assert `null$gd_ref` equals 1 - theta_N - (1/n - 1/N)(f_d - f_o) within a few gap_se; a free check of the null generator.
- 06-m7 "twice as fast at fixed f^L" [R1-m5]. Lines 554-558. f_bar also contains 2*theta_AB, which depends on usage weights, so the factor 2 needs the stated condition that concentration is uncorrelated with between-pool coancestry, or the full difference including d theta_AB.
- 06-m8 Typed prose where the chunk computes the count [R2-m7]. Line 1011 "on every draw" and "small relative to that" against the computed count at 1003-1005 (20 of 20). Use the computed value.
- 06-m9 "The off-diagonal metric ranks correctly" [R3-m2]. Lines 96-98 against 92-95 and the condition at 61-63. Five selections check an ordering only; reinstate the condition ("ranks the same on these five selections").
- 06-m10 Authoring-process notes in reader-facing prose [R3-m1]. Lines 44, 216, 259-260, 447-448, 672-673, 731-732 ("not checked here", "UNVERIFIED", "only the abstract was read"). Honest, but they interrupt the argument; collect in one sources-not-checked note.
- 06-m11 Overloaded symbols [R3-m4]. 19 (f as a function signature) against 46 and 554-557 (f, tilde-f, bar-f as matrices or scalars); 318 (G^L); 677-717 (lambda and lambda_d); 68 and 510 (omega, w, w_A); A_lost, A_ret, A_T. Rename the signature (metric(idx, ctx)) and give tilde-f and bar-f their own names. Check against `90-notation.qmd` before ruling.
- 06-m12 Allelic richness section carries two quantities under one heading [R3-m5]. 314-332, 359-363, 378-382. A_ret needs its own heading; the recommendation at 378-382 rests on a multiallelic-haplotype source and a cache with no producer, so soften it to a direction.

## Forensic consistency audit (manual, post-review, separate from reviewer consensus)

- Passed (R1 re-derivation and R2 check): alpha 4.13 percent against GD values 0.3259 and 0.3124; the n^2 against nm counts at 148-151; the bias formula; the bounds theta and N_s in [1/2, 1]; the GD_BS = f_tilde - f_bar identity; the s.e. of a sample s.d., 1/sqrt(2(B-1)).
- Confirmed internal contradictions: none. The nearest are the "matched rule" label against "not settled" (06-X3), and the N_s example (06-m5), which is imprecise rather than wrong.
- Aggregation ambiguity: "the rise" in GD_BS uses two baselines (06-X3); "a third" mixes s.d. and variance fractions (06-m2).
- Provenance gaps: `book/data/metric_redundancy.csv` has no producer in the repo; the chapter says so. The Lacy 1989, Bell and Dean 1970, Toro et al. 2020 full text and Bennewitz and Meuwissen 2006 citations are marked UNVERIFIED by the chapter itself and are not assessable here.
- Not assessable: rendered inline values for the sources not re-run. R1 re-ran the GD column over 20 draws only, so "ANE far from the random subsets on every draw" (1011) was verified from the frozen output by R2 and not independently.

## Consensus readout (two or more independent reviewers)

- 06-m1 (uncentered D_eff wording): R1, R2.
- 06-m2 (a third as s.d. fraction): R1, R2.
- 06-X1 and 06-X2 overlap in part: R1 and R2 both question the |z| > 2 reading; R3 questions z as a yardstick. These are separate concerns that share a root, the use of z as the measure of constraint relevance.
- 06-X3 and 06-m4 each have two or three reviewers on the same location.
- 06-m3 (cost route): R2, R3.
- No concern was raised as Blocking by any reviewer.

## What stands

Identities are asserted in code with stated tolerance; scale is stated in captions; the external cache is flagged as non-reproducible; the null is close to normal (R1: skew -0.31, kurtosis 2.9 for GD), so the normal-theory s.e. at 970-980 is acceptable here; caveats and self-corrections (the uncentered D_eff, the A-NE departure from Odong et al., 427-439) are shown, not hidden. This is a consolidation chapter, not a discovery claim, and the chapter presents it so.
