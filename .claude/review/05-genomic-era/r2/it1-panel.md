# 05-genomic-era -- external advisory panel, round 2, iteration 1

Mode: academic-paper-reviewer, **methodology focus**, bounded to one chapter.
Subject: `book/05-genomic-era.qmd` (2176 lines, read in full). Advisory only: another agent rules on every finding. The book was not edited.

## Assessment boundary

- The object is a **chapter of a Quarto book** on hybrid selection under a diversity constraint (quantitative genetics), not a manuscript. Journal fit, novelty and venue tier are out of scope. Only methodological soundness is judged: identities, estimands, controls, calibration, claim-to-evidence fit.
- `THREAD.md` was used only as the record of what earlier chapters establish (the 05 entry, THREAD.md:653-680, and the 00/06/11b cross-entries). Nothing in it was treated as evidence that a claim of 05 is true.
- Not done: no R chunk was executed and no render was made, so every number interpolated by inline R (`r ...`) is unverified by this panel. The algebra was checked by hand (see "Verified by hand"). No source (Meuwissen et al. 2020, Falconer, Caballero & Toro, VanRaden, Wright) was opened, so every statement of what a paper says is unchecked here.
- **Not run:** the installed copy of the skill lacks `shared/` and `scripts/`. These checks therefore did **not** run: `check_phase_conformance.py`, `check_panel_synthesis.py`, `check_sprint_contract.py`, `check_author_letter.py`, `check_acronyms.py`, `verify_panel_recommendations.py` (suggested-reference check), `audit_panel_claims.py` (reviewer claim check), the `review_panel_provenance.py` provenance artifact, the two-call sprint-contract Phase 1/2 split (paper-blind Phase 1 was not enforced), the cross-model reviewer track, and the author letter. This report is a single-session, role-separated read, not an independently dispatched five-seat panel; all five seats share one model family and one context, so agreement between seats is not corroboration. No sub-reviewers were spawned.
- User decision for this round, quoted: the user said to SKIP the reviewer-card confirmation for the whole round (**"Pular em toda a rodada"**). Phase 1 therefore proceeded without the Checkpoint Rule 1 pause. Coverage and the cards are still recorded below, as the skill requires of a skipped pause.

## Coverage

| Part | Status |
|---|---|
| Whole `.qmd` text, lines 1-2176 | read |
| Inline R chunks (about 40) | read, **not executed** |
| Rendered figure `fig-era-lens-divergence` | **not readable** (no render; the build-time figure was not seen, so the legend placement and three-panel legibility, THREAD E14, are not judged) |
| `R/01_metrics.R` (`freq_metrics`), `R/00_data.R` (`build_ctx`, `simulate_*`), `R/03_de_select.R` (`sel_greedy`) | **not read**; behaviour inferred only from how the chapter describes and calls it |
| `book/_freeze`, `docs/`, `book/downloads/05-genomic-era.R` | not read (stale per THREAD.md:678) |
| Meuwissen et al. 2020 and all other sources | **not read** |

Stakeholder Coverage (#1098): no card has the competence to check who a hybrid programme's constraint benefits or burdens. The chapter is a methods chapter and makes no such claim, so this is a recorded gap, not a finding.

## Reviewer cards (recorded, not confirmed; confirmation skipped by the user)

1. **Journal-Fit Reviewer** (internal `EIC`): book chapter as a methods reference for a hybrid-maize breeding programme; judges whether the protocol is usable and honestly scoped.
2. **Reviewer 1, Methodology**: quantitative-genetics statistician; estimands, identities, null models, calibration, what the simulation can and cannot support.
3. **Reviewer 2, Domain**: population and plant-breeding genetics; faithfulness to the animal-to-plant transposition.
4. **Reviewer 3, Perspective**: computational / optimisation view; matrix rank, regularisation, reproducibility of stated counts.
5. **Devil's Advocate** (fixed seat): strongest counter-argument to the chapter's central claim (that a constraint pins one lens and leaves the other unmeasured, and that the seven-step protocol is the remedy).

Devil's Advocate, strongest counter-argument (about 150 words): every empirical claim of the protocol rests on one simulator whose markers are independent, all causal, in linkage equilibrium, with inbred parents, at 25+25 lines. Several of the "warning signs" are then offered as general rules (rising F_ST, R-squared below 0.995, audit-half sign reversal). Two of them are, on inspection, either not specific to the failure they name (05-P2) or confounded with the generic optimism of any optimiser (05-P1). The chapter's own hedges are good, but the Check / Warning sign / Threshold boxes read as operating rules and a reader will use them as such.

## Verified by hand (no finding)

- @eq-era-cov: with `s2 = p0(1-p0)`, `p_t(1-p_t) = s2 + dp(1-2p0) - dp^2` gives `F_hom - F_drift = 2 mean(dp (p0-1/2)/s2)`, exactly `2 mean(x y)` of the standardised vectors, divisor `m` (05:230, 450, 512-514, 556). The `cov()` versus `mean(x*y)` remark (05:517-523) is correct.
- Under A2, `f-bar = mean(pbar^2 + (1-pbar)^2)` and `2 GD_WI_hyb = F1 heterozygosity = GD_T + GD_BS` on the full factorial (05:262-269, 294-297). Checked algebraically: both sides equal `a + b - 2ab` per marker.
- `f = 0.5 + 2 Z_h Z_h'/m` and `G_0.5 = 4f - 2J = 8 Z_h Z_h'/m` (05:1899-1905); the rank bound @eq-era-rank (05:1920-1942) follows from `B 1_L = 2 1_N`.
- Meuwissen Panel N sign pattern of `gap` against `dF_hom - dF_drift` is internally consistent for all eight rows (05:775-777).
- Drift model `pool_traj()`: `E F = 1 - (1 - 1/n_gam)^t` for both lenses under binomial resampling (05:1176-1199, 1254-1330).

## Concerns

Severity: **Major** = a claim or rule is not supported as written; **Moderate** = supported only under a stated scale or one draw, or a control is missing; **Minor** = wording or robustness. Each has a proposed fix; the ruling agent decides.

### 05-P1 (Major) -- Step 5 audit: the gap is not separated from generic optimiser overfit

Where: 05:1503-1534 (design), 05:1580-1627 (result and interpretation), 05:1641-1651, and the downstream use at 05:2062-2072 ("Do not maximise marker heterozygosity").

The plan is optimised on the odd half of the markers (`sel_greedy(c_mgmt, 60, w = 0)`, 05:1518) and read on both halves. The chapter concludes that "the homozygosity lens does not generalise off the panel it was maximised on" (05:1622-1624) because the audit-half `F_hom` exceeds the managed-half value by more than the random-subset gap noise. But what the optimiser maximises is `GD = 1 - theta` on the managed half, which is nearly the same quantity as `-F_hom` there. Any optimiser overfits the half it sees: the managed-half value of the optimised criterion is optimistic and the unseen half regresses toward the null, **whatever lens is read**. The comparison needed to attribute the shrinkage to the lens, and not to optimisation, is the same managed-versus-audit gap for the optimised criterion itself (`GD` or `theta` on each half), against the same random-subset gap null. It is not reported. Without it, "the sign reverses" is an optimiser-selection effect that the chapter then recommends against ("do not maximise marker heterozygosity", 05:2062-2066), and the `F_drift` agreement on both halves (05:1583-1588) is uninformative, because `F_drift` is not what was optimised.

Fix: add the optimised criterion's managed/audit gap as a third row of @tbl-era-audit and @tbl-era-audit-null, or state in the interpretation that the gap cannot be assigned to the lens.

### 05-P2 (Major) -- Step 6 Warning sign: "F_ST up while GD_T down" is not specific to a one-pool collapse

Where: 05:1714-1734 (argument) and 05:1795-1798 (Warning sign: "by the algebra of this step the signature of a one-pool collapse ... not evidence of divergence").

The step itself says a within-pool collapse and a genuine divergence are indistinguishable in `F_ST` (05:1733-1734). The Warning sign then labels the joint pattern (F_ST up, GD_T down) as the signature of a one-pool collapse. That pattern is equally what independent drift in **both** pools produces (each pool loses diversity, between-pool variance rises, `GD_T = GD_WI + GD_BI + GD_BS` falls and `F_ST = GD_BS/GD_T` rises). The algebra of the step (`f-tilde` moves about twice as fast as `f-bar` under concentration in one pool, 05:1721-1723) shows how concentration contributes, not that nothing else does; it is also derived "at fixed theta_AB, which also moves" (05:1723-1724). The warning therefore does not separate the cases it appears to, and only the `theta_A` / `theta_B` asymmetry (which the same box lists separately) does.

Fix: rewrite the sign as "F_ST up with GD_T down is ambiguous (concentration in one pool, or drift in both); read theta_A and theta_B", and keep the one-pool reading only conditional on the asymmetry.

### 05-P3 (Major) -- Step 6 / @tbl-era-hom-two-levels: the GD_BS rise is attributed to usage concentration without a matched-concentration control

Where: 05:412-414 ("the rise of GD_BS under truncation is the usage-concentration effect @sec-era-step6 derives"), 05:1714-1734 (the derivation; no control).

The only evidence here is the algebra plus one selection on one draw. Truncation on an additive index also moves each pool's frequencies toward favourable alleles, so selection on the index is a second, unseparated cause. THREAD.md:694 records that the later chapter 06 measured the share of the rise reproduced by concentration alone at 81 %, 49 % and 27 % depending on the control arm, and that "the right control is NOT settled". 05 states the attribution as settled and points forward to a step that does not measure it. The text at 05:413-414 does say "measured there on this one draw only", which is not true of a decomposition: Step 6 measures the rise, not its causes.

Fix: say the concentration effect is derived and sufficient in principle, that its share of the observed rise is not measured here (and is 27-81 % in 06 depending on control), and drop "is the usage-concentration effect".

### 05-P4 (Moderate) -- Step 4: the R-squared threshold is calibrated and read on the same data, on a series the user will not have

Where: 05:1277 (`stopifnot(all(fit_n[, "R2"] >= 0.999))`), 05:1372 (`stopifnot(all(fit_m[, "R2"] < 0.995))`), 05:1472-1483 (Threshold).

(a) The chunk asserts the very outcome the box then turns into a threshold, so the render cannot disagree; the chapter admits this (05:1478-1479: "the thresholds were set from the same data they are read on"). (b) The calibration series are means of 20 replicates over 12 cycles; a cumulative stock `F_t` is monotone and smooth, and log(1 - F) on t gives a high R-squared almost whatever the rate structure, so 0.995 versus 0.999 is a statement about averaged, 20-replicate series. A programme has one realisation and, per 05:213-216, perhaps 8 cycles. Single-replicate behaviour (its R-squared under a constant rate, and under the managed pull) is not simulated, although `pool_traj()` already returns replicates. (c) The managed arm differs from the neutral one by a deterministic, monotone drift, so a shape test would likely fire for any compounding displacement; the chapter's own @sec-cycles result (THREAD.md:913) is that the rule also fires on the 0.02 arm and not on the neutral arm at 0.999, i.e. it does not separate arms there.

Fix: report the single-replicate R-squared distribution for both arms (min, median) and state the rule as a rule of thumb for averaged series only.

### 05-P5 (Moderate) -- Step 5 / Step 2: an unexplained half-panel drift excess that contradicts the full-panel reading, with an untested artefact route

Where: 05:1076-1078, 05:1605-1612; also the Interpretation at 05:1070-1092 ("no measurable drift excess").

On the full panel the max-diversity plan shows no drift excess (z between about -1.6 and 1.5, THREAD.md Step 2); on half the markers it shows an excess on both halves, including the half it was optimised on (managed-half `F_drift` z above 0 on 19 of 20, THREAD.md:673). The chapter reports this, says no mechanism is claimed, and moves on. But the managed-half run is the same optimisation as the full-panel run on half the markers, so the change is in `m`, in `split_ctx()` (`build_ctx(..., cfg = NULL)`, 05:1506-1508, which may differ from the full `build_ctx()` in what it computes beyond `p0` and `f`), in the null (300 subsets versus the 1000 of @tbl-era-hom-two-levels-null) or in tie-breaking of the greedy at `m = 1000`. None of these is excluded. Because Step 2's headline ("no measurable drift excess", 05:1073-1076) depends on the full panel being the faithful object, an unexplained contradiction one step later is a methodology gap, not only an open question.

Fix (cheap, uses code already in the chapter): run the same optimisation on a **random** half and on a **nested pair** of full-m contexts built by `split_ctx()` with all markers, to see whether the excess follows `m` or follows `split_ctx()`.

### 05-P6 (Moderate) -- Step 1: the "exact zero" of a rebased base is a tautology, and the common failure is not the one shown

Where: 05:186-189 ("measures the size of that mistake: it is not an attenuation, it is an exact zero"), 05:906-928.

`freq_metrics(seq_along(i_md), rebase)` scores the selected set against `p0 = colMeans` of that same set: `F_hom = F_drift = cov_diag = 0` by definition (05:922 asserts it). It is a correct reminder, but it is not a measurement of "the size of a mistake", and the language of 05:186-188 and 05:926-928 presents it as one. The error that actually occurs in cycle reports is rebasing on the **previous** cycle, which returns a per-cycle displacement and loses the cumulative history; that case is not shown, and the Check at 05:960-963 (identical to cycle 0) covers it only implicitly.

Fix: say the zero is a definition, add one row with the base rebuilt from cycle t-1 (the realistic failure), and drop "measures".

### 05-P7 (Minor) -- Hard-coded "on every draw" prose beside live counts, with no assertion

Where: 05:394-396 ("truncation has a high F_hom z on every draw"), 05:1597 ("close to each other on every draw"), 05:1624 ("exceeds the sampling noise of the split on every draw"), 05:2064-2065 ("a gap above the noise of the split on all 20").

Neighbouring sentences interpolate counts (`sum(... > 0)` of 20, THREAD.md:678 says they are live and seeded), but these four universals are typed. A different seed family or a change in `null_distribution()` can make the count 19 of 20 and leave a false sentence. Compare the chunk-level `stopifnot()` discipline used elsewhere (05:1277, 1372).

Fix: assert each universal (`stopifnot(all(...))`) or interpolate the count and phrase it as "on N of 20".

### 05-P8 (Minor) -- Heuristic explanation of the w = 1 equals truncation identity

Where: 05:1102-1112.

The identity is asserted (05:1099) and holds. The explanation compares `sd(index)` to the s.d. of `theta` across random subsets (a ratio "three orders of magnitude"). The relevant quantity for a greedy is the marginal change in `theta` from one swap against differences in index between candidates, not the across-subset s.d. of `theta`. The conclusion (a linear weight must be calibrated, hence a logarithmic grid in `sel_greedy_budget()`) is sound; the stated reason is a plausible scale argument, not a derivation.

Fix: either call it a scale argument, or compare the largest marginal `theta` gain per swap with the smallest index gap among the 60 retained candidates.

### 05-P9 (Minor) -- The classical-equivalence display omits the expectation

Where: 05:505-508.

`var(p_t,k)/(p0(1-p0)) = 1 - H_t/H_0 => F_drift = F_hom` holds only in expectation over drift realisations, given `E[dp | p0] = 0` (shown by the identity at 05:512-514 with `cov = 0` in expectation). As displayed it reads as a per-realisation equality, which the chapter's own tables contradict (the two lenses agree on 20-replicate means, 05:1254-1330, not on single trajectories).

Fix: put `E[.]` on both sides and name it as an expectation over replicates.

### 05-P10 (Minor) -- "Close to an upper bound" on the audit gap is asserted without an LD experiment

Where: 05:1629-1636.

That linkage disequilibrium would shrink the audit gap is a sound expectation and is clearly labelled as such, but "the gap measured here is close to an upper bound" is stronger than the argument: with real LD and real structure the audit half can also inherit part of the managed half's optimisation, so the gap shrinks, but nothing in the chapter bounds it, and 05-P1 says part of the present gap is optimiser overfit that LD does not remove. Soften to "expected to be larger than under LD" or run the audit on an LD-carrying generator (the book has one in `04c`).

## Positive observations (evidence-driven, no quota)

- The `stopifnot()`-on-render discipline (identities at 05:292-297, 549, 556, 577, 922, 1678, 1763-1765, 1881-1887) is exemplary and makes the exactness claims checkable.
- The hedging of what is measured here against what is Meuwissen et al.'s argument is explicit and consistent (05:2054-2108); the `gain_per_dF` caveat at 05:758-765 and reading 1 at 05:799-815 correct a tempting but non-robust ranking.
- The one-draw problem is handled well: `random`-versus-selection is replaced by a resampled null, and the sign claims are tested over twenty founder draws (@tbl-era-seeds-z, 05:357-388).

## Items for the ruling agent

No concern asks for new science beyond the book's own tooling. 05-P1, 05-P2 and 05-P3 are claim-to-evidence mismatches the chapter can fix by wording plus one added row; 05-P4 to 05-P6 need small extra runs of code already in the chapter; 05-P7 to 05-P10 are robustness and wording. Verification of every number against a rendered output, the cited sources, and the code of `freq_metrics()` / `split_ctx()` remains with the agents that can run R and open the papers.
