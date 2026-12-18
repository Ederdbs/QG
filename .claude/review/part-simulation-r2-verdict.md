# Verdict: part Simulation, round 2 (03, 04, 04b, 04c)

VERDICT: APPROVED

Text judged: working tree of `review-round2`, rendered 2026-12-04 09:32. md5 of the sources equals the `hash` of both freeze entries (html, typ) for all four chapters: 03 `b8021dfe`, 04 `1d0174fa`, 04b `ab579a29`, 04c `8cbe14bb`. 04c Step 8 was judged against `docs/04c-alphasimr-pipeline.html` (render of that time) and, for the second format, against `book/_freeze/04c-alphasimr-pipeline/execute-results/typ.json`.

PREVIOUS IDS
- simulation-C1 (M, 04c, A6 mislabel) -- CLOSED -- `04c:2418-2423` now says Step 8 does not use A6, defines it as `ctx$p0` frozen at the founding cycle, says the trajectory is the relative change of gene diversity from cycle 0 to the last cycle (@tbl-alphasimr-loss) and that the `stage2_select()` call builds its own `p0`. Against `05:141-143` (A6 = `ctx$p0` computed by `build_ctx()` at the founding cycle) and `R/00_data.R:169-178` (`p0 = colMeans(X)` of the matrix handed to `build_ctx()`, here the final elite hybrids via `build_ctx_from_stage1()`), the statement is exact. Consistent with 03:185, 04:47-50, 04b:84-85.
- simulation-C2 (L, four vocabularies for A7/A8) -- CLOSED for 04c and 04; 04b left on purpose -- 04c:2426-2431 now "keeps A7 for the diversity metrics ... which have no dominance in them" (05's A7 is a statement about metrics, `05:145-148`) and "departs from A8 (own scale ...)", the verb of 04:45; 04:44-48 now "A7 is met", the verb of 03:184. 04b:79-87 ("used only in @sec-bc-connects", "not used in the main body") says where, not a status in conflict with the others; I accept the author's reason. The remaining difference of wording is for 05 to settle in its own sentence (04c-C7, Owed).
- simulation-C3 (L, relaxation of 03's known-effects assumption not listed in 04c) -- CLOSED -- `04c:2400-2404` adds that effects are not known without error, that `stage2_select()` receives single-plot phenotypes with error and that the optimum on known values of @sec-simulating-crosses is not the reference. Supported by `04c:1387-1388` (`alphasimr_to_stage1()` passes `hybrid_pop@pheno`, one plot per hybrid), `R/13_alphasimr_bridge.R:200` (`traits = as.data.frame(hybrid_pop@pheno)`) and `04c` Step 8 config (`n_testers = 2`, one plot per entry); 03:221 and 03:647-675 are what it relaxes.
- simulation-C5 (L, later chapters not marked as later in 04b) -- CLOSED -- `04b:79`, `:1392`, `:1516`, `:1520`, `:1522`, `:1565` now carry "later" on every pointer to @sec-ocs, @sec-combinatorial, @sec-baseline, @sec-stages, @sec-choosing. Book order checked: all follow 04b. The "later chapters" of 04:1433, 1441, 1498 were already marked.
- simulation-C4 (L, three symbols for the heterosis mean, owner 90) -- OPEN, Owed to 90, not blocking (text of 04c states the identity in words; no number depends on it).
- simulation-C6 (L, 04b inbound dependence, owner 07/10) -- OPEN, Owed to 07/10 (reverse pointer, already on the Owed lines), not blocking.
- 03-C2 (H, owner 08) -- OPEN, Owed to 08. `08:418-420` still reads "the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps"; 03:201-204 says 03 has no map. Live.
- 03-C3 (H, owner 12) -- OPEN, Owed to 12. `12:478-480` still reads "the reported `index` ... should be read as an upper bound"; 03:647-675 limits the bound to the optimum on known values. Live.
- 04c-C7 (M, owner 05) -- OPEN, Owed to 05. `05:19-22` still says 03 and 04c do not map their departures onto A1-A8; they do (03:184, 04c:2416-2431).
- 04c-C10 (M, owner 04d, 11c, index, CLAUDE.md) -- OPEN, Owed. MaCS wording: the rate form is stated in those files; 04c states one pair and no rate (see below, verified in the render).
- 11c-D16 -- not re-judged; awaits the user's arbitration.

STEP 8 HAND-WRITTEN CONDITIONAL SENTENCES, JUDGED AGAINST THE RENDER

Sign convention of `gd_m` / `gd_more` (the open point left by the writer): confirmed.
- Code (`04c:2162-2169`, the unlabelled prose-helper chunk): `diffs(m) = arm_last("sel", m) - arm_last("ctl", m)`, `rep_tab[, "diff_mean"] = mean(diffs)`, `t = mean(dd) / (sd(dd)/sqrt(n))`, `gd_more <- rep_tab[gd_m, "diff_mean"] < 0`. Gene diversity is `1 - mean(f)`: a smaller value is a larger loss. A selected-minus-control difference below zero, hence a negative paired t, is therefore "the selected arm kept less diversity", i.e. "selection spent more". The comment at `04c:2167` says so and is right. The third branch of the sentence (`any(sig_paired[gd_m])` without `gd_more`) is the opposite sign, "kept more", and is correctly worded.
- Numbers (HTML): `gd_elite_mean` diff -0.017 (paired s.d. 0.017, t = -6.8), `gd_pool_mean` -0.016 (t = -6.5). Independent of that table, the relative loss of @tbl-alphasimr-loss (`(cycle 0 - cycle 4)/cycle 0`, a separate code path) is larger in the selected arm: pool A 0.559 selected against 0.512 control, pool B 0.586 against 0.485. Both routes give the same direction.
- The sentence at `04c:2255-2257` ("the selected arm's mean loss exceeds the control's", branch `diff_mean < 0`) agrees with the loss table.

The conditional sentences of Step 8, each against its own render:
- HTML render (seed set, 48 draws, df 47, t_crit 2.01 recomputed, Bonferroni point for 11 tests 2.98 recomputed): response t 15.6 (smallest |t| 14.2), `gd_elite_mean` -6.8, `gd_pool_mean` -6.5, `GD_BS` 9.1, `F_ST` 7.8, all beyond 2.98. Text: "beyond ... beyond ... at least one also beyond the Bonferroni point ... selection spends more within-pool diversity than the bottleneck alone, with the correction": true of these numbers, with the direction as above. Ratio of mean to paired s.d. 1 (0.98 recomputed from t/sqrt(48)): consistent with t -6.8.
- Typst render (freeze `typ.json`, a second execution with other founders): `gd_elite_mean` -0.011, t = -4.6; `gd_pool_mean` t = -4.4; ratio 0.7 (0.66 recomputed). Same branch of the conditional, true there as well. Attainable ceiling: HTML -0.0001 (nothing to restrict, 1 distinct alpha), Typst 0.0216 (positive); each branch matches its own render.
- The two formats therefore carry different Step 8 numbers and, for the ceiling, different sign. The chapter declares this (`04c:2452-2468` (Scale), the Step 1 callout, "may differ between renders") and writes every verdict conditionally on the render's own t. Declared limit, correctly circumscribed (criterion 6 satisfied). It is a property of the book as published (HTML and PDF disagree on a qualitative sentence about the ceiling) and not a failure of the sentences.
- The inference "selection spends more within-pool diversity" is labelled exploratory (pooled means are post hoc constructions), carries its multiplicity (11 tests, Bonferroni, declared conservative), is paired on the founder draw (the unit of replication, 48 draws), has its scale named (12 + 12 founders, 4 cycles, 2 testers). Passes criterion 3 for the scope claimed.

DISQUALIFYING FAILURES
None.

NON-DISQUALIFYING OBSERVATIONS
- simulation-M1 `04c:2281-2285` (rendered "Per founder draw ... is 1, so a single draw does not settle its sign") -- the clause "so a single draw does not settle its sign" is hard-written while the ratio before it is computed. It holds at 0.98 and 0.66 (a draw of the paired difference has a wrong-sign probability of about 16% and 25% under normality) but would not hold at a ratio of 3; it is the one conditional of the passage that is not conditional. The value also prints as "1" (digits). Observation only; not an error in either render.
- simulation-M2 `04c` What-is-inferred paragraph, after `:2262` -- "per se selection would rank the lines close to GCA selection in these draws" quotes the `cor_perse_GCA` of the split sweep (20 draws per split time), not of the 48 Step 8 draws, whose own correlation is not computed; "in these draws" does not say which. Interpretive, bounded by "in the sweep", no number depends on it.
- No third observation; with M1 and M2 below the threshold of three.

WHAT WAS VERIFIED
- Edits present and md5/hash consistency -- `md5 book/*.qmd` against `hash` of `_freeze/<ch>/execute-results/{html,typ}.json` for the four chapters: all eight equal.
- C1 -- read `04c:2412-2432`, `05:138-150`, `R/00_data.R:166-178`, `R/11_stage2.R:21-28,77`: `p0 = colMeans(X)` inside `build_ctx()`, called by `stage2_select()` on the matrix it receives.
- C2 -- read `04:40-52`, `04b:75-90`, `04c:2412-2432`, `05:145-152`.
- C3 -- read `04c:1380-1396`, `2393-2404`, `R/13_alphasimr_bridge.R:178-200`.
- C5 -- `grep -n later` on 04b; `04b:79, 1392, 1516-1522, 1565`.
- Sign convention -- code at `04c:2060-2075`, `2163-2168`; the rendered text of `docs/04c-alphasimr-pipeline.html` converted to text (scratchpad `part-sim-v/04c.txt`): diffs, t, loss table as quoted above.
- Critical points -- `Rscript -e 'qt(.975,47); qt(1-0.05/22,47)'` = 2.0117, 2.9805 (text: 2.01, 2.98).
- Ratio against t -- `6.8/sqrt(48) = 0.981`, `4.6/sqrt(48) = 0.664` (text: 1 and 0.7).
- HTML and Typst Step 8 sentences -- Python read of the `markdown` field of `html.json` and `typ.json`: numbers and branches quoted above.
- H items owed -- `sed -n` of `08:416-420` and `12:476-480`: both sentences unchanged.
- Order and the STATUS table -- 05, 08, 12 are `pending` in `STATUS-r2.md`.

NOT VERIFIED
- A new execution of Step 8 (not run; the two executions in the freeze entries are the evidence for the format dependence) -- non-decisive: every Step 8 conclusion is written conditionally and was checked on both executions.
- Sources of 03, 04 and 04b outside the C2/C5 hunks -- not re-read line by line; their own chapter verdicts stand (round 2 rule: only changed text and dependents). The numbers of 04b's cached figures were not recomputed (`run_mabc.R` not run, as instructed).
- Rendered Typst layout items listed in the entries (widths, `\;`) -- form, owned by `quant-editor`.

RULING ON CLOSING THE PART WITH LATER-OWNED ITEMS CARRIED AS OWED

The part can close. Precedent: `part-foundations-r2-verdict.md`, "Ruling on the Owed findings" (APPROVED with foundations-C1 H owned by 04c, C2 H owned by 90, C3 M owned by 03; also 02b-C5 and 05b-C8 at chapter level). The same procedure applies here and I follow it, without relitigating:
- Ownership. In 03-C2 the sentence that must change is `08:418-420`; in 03-C3, `12:478-480`; in 04c-C7, `05:19-22`; in C10, 04d/11c/index/CLAUDE.md. All five are later than this part (or outside the text). The Simulation text each contradicts is the correct side: 03 has no map (03:201-204), 03's bound is on known values (03:647-675), 04c does map itself onto A1-A8, 04c states one pair and no rate. No sentence of 03, 04, 04b or 04c carries the false statement.
- Record. The items sit with owner and locators in the `Owed` lines of `THREAD.md` and in this part review; 05, 08 and 12 are `pending`, so each review receives its line as input.
- No block. "An open H finding rejects" is applied to the text under judgement. Neither H item falsifies the text of this part.
- What stays binding. Severity is not lowered. 08 cannot pass with 03-C2 unfixed, 12 cannot pass with 03-C3 unfixed, 05 cannot pass with 04c-C7 unfixed, and the book cannot close with any of them open. As in Foundations, this is my reading of the procedure and the arbitration belongs to the user.
- M/L Owed (04c-C7 to 05, C10 to the wording owners, C4 to 90, C6 to 07/10): none is H; none changes a number or a conclusion of the part.

OPEN IDS BY OWNER
- 05: 04c-C7 (M).
- 08: 03-C2 (H).
- 12: 03-C3 (H).
- 90: simulation-C4 (L).
- 07 / 10: simulation-C6 (L).
- 04d, 11c, index, CLAUDE.md (user for CLAUDE.md): 04c-C10 MaCS wording (M).
- User: 11c-D16 (arbitration), tracked `" N"` duplicates, Comstock.
- 04c: simulation-M1, simulation-M2 (non-blocking observations); 04c-M13, M17 (already open, non-blocking).
