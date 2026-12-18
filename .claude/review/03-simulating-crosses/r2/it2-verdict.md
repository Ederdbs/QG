# 03-simulating-crosses -- verdict, round 2, iteration 2 (re-review)

Text judged: `book/03-simulating-crosses.qmd`, md5 `8622bd3dc4ad240947c497d7b965c87d`, branch `review-round2` (working tree, not re-rendered). `03:N` is line N of that file.
Inputs consumed: it1-verdict, it1-response (writer and programmer), `git diff` of 03, of the 02b followers and of `book/references.bib`, THREAD.md (searched). No new specialist report was supplied for this iteration.

VERDICT: REJECTED

## PREVIOUS IDS

- 03-D8 -- CLOSED -- "maintained for" gone; `03:506-510` reports the @tbl-keystone row (monitored, not a target) with the reason at the end of @sec-keystone, which agrees with `02-subdivided.qmd` as it now reads.
- 03-D9 -- CLOSED -- comparator named (inbred mid-parent, expectation over the pool draw), within-pool comparator separated, no association required, as in @sec-heterosis-alignment; the excess 0.0213 to 0.1562 recomputed. The formula added in this replacement is a new defect, D20.
- 03-D10 -- CLOSED -- the points are referred to the conditional expectation 0.36157 and to redraws with $p^{*}$ held (s.d. 0.0016, 0.0052; independent 2000 redraws: 0.0015, 0.0053); the unconditional pair is labelled as such; the two false sentences are gone. "All above" is a property of this draw (recomputed: 4 of data seeds 1-50, 3 all below) and the text scopes it to the vector of seed 1.
- 03-D11 -- CLOSED -- $GD_T = GD_{WS} + GD_{BS}$ written, the ratio identity displayed and asserted, one comparison reported, replicate summary for one ratio only.
- 03-D12 -- CLOSED -- condition declared; over seeds 1-30 at six $F_{BN}$ every non-identical case has a Beta draw of 0 or 1 and every identical case has none; `rbinom` consumption confirmed. 02b follower conditioned on its own arguments.
- 03-D13 -- CLOSED -- neutrality scoped to the frequency draw; linkage disequilibrium statement restricted to within pool, merged set declared structured and unmeasured.
- 03-D14 -- CLOSED -- claims about later chapters narrowed; the prediction gap is no longer reported as removed. `08b:1164-1165` stays Owed.
- 03-D15 -- CLOSED -- line visible in a fresh render, right of all 400 subsets; assertion on `par("usr")` passes.
- 03-D16 -- CLOSED -- the requirements named in the finding are declared and each is asserted in `stage1-unchecked-inputs`, which runs. A further omission in the new list is M29.
- 03-D17 -- CLOSED -- Beta form cited to @obrien2016 Eq. 7 with its scope; full-text XML re-read; the clause attributed to @balding1995 is now within its abstract. `11b:122-123` stays Owed.
- 03-D18 -- CLOSED -- eigenvalue rank is 48 at data seeds 1-200; smallest kept ratio 0.49, largest discarded 0.006 of the threshold.
- 03-D19 -- CLOSED -- the comment states the worst-case bounds correctly (8.9e-13, 8.7e-11) and declares the $\sqrt n\,\varepsilon$ scale not a bound.
- 03-M18 -- CLOSED -- the three operations of the index, `scale()` and the equal-weight choice are in @sec-sim-traits.
- 03-M19 -- CLOSED -- $\mathbf G$ and $n_A$ used; $n_A$ declared at first use.
- 03-M20 -- CLOSED -- "reference allele" throughout; `90:619-620`, `02b:531` Owed.
- 03-M21 -- CLOSED -- $\theta_{AB}$ only, with the weighting stated.
- 03-M22 -- CLOSED -- $H_o$ named and the identity cited to @eq-het-wi-hyb.
- 03-M23 -- CLOSED -- both stages and `build_ctx_from_stage1()` named; agrees with `R/11_stage2.R`.
- 03-M24 -- CLOSED -- derivation step removed, offset cited; formula agrees with @sec-heterosis-flat.
- 03-M25 -- CLOSED -- unbounded value, grid ratios, ratio of expectations and sampling share connected; recomputed.
- 03-M26 -- CLOSED -- bias and Monte Carlo error separated; sign asserted.
- 03-M27 -- CLOSED -- reconciliation moved to @sec-sim-lines, identity stated once.
- 03-C1, C4, C5, C6 (03 part), C9, C10, C11 (03 part), C12, C15 -- CLOSED -- with D8, D9, D13, D14, M21, M22, M19, M24, M23.
- 03-C7 (02b) -- CLOSED -- the closing paragraph of 02b no longer says 03 builds `simulate_pools()`.
- 03-C2, C3, C8, C13, C14 -- not open against 03 -- remain Owed to 08, 12, 05, 10b, 07.
- Contested 03-R7 -- CLOSED, dismissal stands -- the drift expectations are derived in the text; no criterion requires the assertion.
- Contested 03-R8 -- CLOSED, dismissal stands -- the average is declared unmeasured and nothing rests on it.
- Contested 03-R11 -- CLOSED, dismissal stands -- the typed constants agree with the code.
- R15 (hygiene) -- done in the working tree (`execute-results/typ 2.json` deleted, uncommitted).

## DISQUALIFYING FAILURES

- **03-D20** [criteria 5, 1] `03:499-502` (@sec-sim-divergence), against `03:84-91`, `03:197`, `03:716-717` and `90-notation.qmd:619`. The paragraph computes the excess of between-pool over within-pool crosses on the sampled lines, $(GD_T + GD_{BS}) - GD_{WS} = 2\,GD_{BS}$ (0.0213 to 0.1562 on the grid), and continues "For general $d_k > 0$ that excess in expected dominance value is $\sum_k d_k (p_{Ak} - p_{Bk})^2$". In this chapter $p_{Ak}$, $p_{Bk}$ are the Beta draws of @eq-balding-nichols, the frequencies from which the lines are then sampled and which the chapter sets apart from sampled line frequencies; the notation appendix gives the same reading for this chapter. With those symbols the expression is not "that excess": at $d_k = 1$ the per-locus mean of $(p_{Ak} - p_{Bk})^2$ over the chapter's own draws is 0.0075 against $2\,GD_{BS}$ = 0.0213 at $F_{BN}$ = 0.02 (factor 2.8), and 0.0572 against 0.0672 at 0.15; the expectations are 0.0073 against 0.0216 at 0.02. The difference is the line-sampling term that `03:451-482` itself quantifies. The formula holds in @sec-heterosis, where $p_{Ak}$ is declared as the frequency over the pool's lines (`05b-heterosis-dominance.qmd:276-277`, "each computed over that pool's lines"); carried here without that declaration it changes the meaning of the symbol. The text is new in this iteration (replacement of D9).

## NON-DISQUALIFYING OBSERVATIONS

- **03-M28** `03:90` against `03:156-162` -- $p_{Ak}, p_{Bk} \in (0, 1)$ is declared, and the same section then conditions the D12 identity on Beta draws being "exactly 0 or 1", frequent at the upper end of the grid, without saying how a variable in the open interval takes those values.
- **03-M29** `03:752-781` -- the list of what "the caller has to guarantee" and `stage1_build()` does not check omits that column `a` holds the pool-A parent and `b` the pool-B parent for every hybrid. With `a` and `b` exchanged in every second row of the simulated pedigree, with `fL`, nothing stops or warns, $GD_{BS}$ goes from 0.0336 to $9.8 \times 10^{-6}$ and $\theta_{AB}$ from 0.6383 to 0.6719. Not rated disqualifying: the convention is declared for `ped` in the caption of @tbl-ped-head and carried by the names `line_A`, `line_B`.

Two non-disqualifying observations; below the accumulation threshold. The rejection rests on D20.

## OPEN IDS AND OWNERS

- **Chapter 03, writer:** D20, M28, M29.
- **Chapter 03, programmer:** none (any assertion the writer's changes require).
- **Owed elsewhere, not open against 03:** `90:619-620` and `02b:531` ("allele coded 1"); `11b:122-123`; `08b:1164-1165`; C2 (08), C3 (12), C8 (05), C13 (10b), C14 (07). The 03 entry of THREAD.md still carries the superseded statements (preservation attributed to @tbl-keystone, Beta form "the book's own", single-draw scatter "about 0.006", "gap closed", the 05b re-derivation), to be brought into line when the chapter closes.

## WHAT WAS VERIFIED

Scripts and outputs in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch03/v2/` (working-tree package, `pkgload::load_all`; R 4.6.2).

- Whole chapter -- `knit.R` (`knitr::knit` of a scratch copy with `book/_common.R`, PNG): ran to the end in 4.5 s with all `stopifnot()`; inline prose, tables, captions and alt texts read in `ch03.md`; both figures viewed.
- Grid -- het fraction 0.3622, 0.3619, 0.3654, 0.3617, 0.3663, 0.3647; $GD_{BS}$ 0.0107 to 0.0781; changes $-0.1323$, 0.0674, $-0.0649$; ratios 1.0387, 1.9627; replicate means 1.0047, 2.0026 (s.d. 0.0864, 0.0856).
- D10 -- `ver.R`: `het_cond` 0.3615672; conditional means 0.361365, 0.361028 (s.d. 0.001613, 0.005211); `set.seed(991)`, 2000 redraws: 0.361608, 0.361442 (s.d. 0.001548, 0.005264); six margins 0.00012 to 0.0047. `c.R`, data seeds 1-50: all above in 4 (seeds 1, 19, 20, 32), all below in 3.
- D12 -- `ver.R`, seeds 1-30: identical 30, 30, 30, 30, 26, 0; cases with a draw in {0, 1}: 0, 0, 0, 0, 4, 30, with no overlap; at seed 1 frequencies beyond the clamp 0, 0, 0, 6, 37, 196.
- D15 -- `p.R`: whole 0.3280928, subset mean 0.3258591, maximum 0.3274885, 0 of 400 at or above, gap 58.6 s.e., 2.93 subset s.d., 0.681 %.
- D18 -- `ver.R`, seeds 1-200: rank 48 in all.
- D17 -- `curl` of the Europe PMC full-text XML of PMC5025560 (Eq. 7, subpopulation = parasites within a clinical sample, title, volume 15, DOI) and of the abstract record of 10.1007/BF01441146.
- D20 -- `ver.R`: sample $(p_A - p_B)^2$ equals $2\,GD_{BS}$ at all six points; Beta-draw $(p_A - p_B)^2$ 0.00755, 0.01929, 0.03971, 0.05724, 0.09698, 0.14524 against $2\,GD_{BS}$ 0.02135, 0.03208, 0.05340, 0.06719, 0.10734, 0.15619.
- M29 -- `ver.R`, outputs as quoted.
- $E[GD_{BS}] = p^{*}q^{*}(F + (1-F)/n)$, $E[GD_T] = p^{*}q^{*}(2 - F - (1-F)/n)$, the factor $(1 - 1/n_A)$ and the sampling share -- derived line by line from $\mathrm{Var}(\hat p) = F p^{*}q^{*} + (1-F)p^{*}q^{*}/n$; printed values 0.101, 0.031, 0.662, 0.185, 0.0666, 0.0693 agree.
- Ratio identity: $\Delta GD_{WS} = \Delta GD_T - \Delta GD_{BS}$ gives $-\Delta GD_{WS}/\Delta GD_{BS} = 1 + (\Delta GD_{BS}/(-\Delta GD_T))^{-1}$ (algebra).
- Identities -- deviations printed: `sum(G)` 1.5e-15, `f` 0, het 5.6e-17, `p0` 1.1e-16, grid 1.1e-16.
- Download script -- `rundl.R`: the 142 expressions of `book/downloads/03-simulating-crosses.R` run in an empty directory (package loaded from the working tree); the only chunk lines absent are those of the `eval: false` example.
- References -- all 59 `@sec-`, `@tbl-`, `@fig-`, `@eq-` keys of 03 have a label in `book/*.qmd`; the three citation keys have one bib entry each (source check).
- Cross-chapter passages read: @tbl-keystone and the end of @sec-keystone, @sec-heterosis-identity, -flat and -alignment, @sec-baseline, @sec-genpred-handoff, @sec-hp-popgen, the 02b opening and closing paragraphs.

## NOT VERIFIED

- Full text and erratum of @balding1995 -- not available; the chapter now declares the text unread and attributes no formula. Non-decisive.
- @vanraden2008 primary text -- abstract and secondary only (it1-refs). Non-decisive.
- `sel_exact()` non-convergence at the teaching scale and `ocs_bound()` validity (callout) -- not re-run; owned by 10b. Non-decisive.
- Quarto HTML and Typst render, `docs/`, freeze of 03 and 02b -- not run; stale until the batch render. Non-decisive.
- 02b changes other than the C7 and D12 followers -- outside this re-review.
