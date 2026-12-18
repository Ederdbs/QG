# Verdict, part review round 2: Introduction (preface fix in `book/index.qmd`)

VERDICT: REJECTED

PREVIOUS IDS (re-review only)
- introduction-C1 (H) -- CLOSED -- index:128-132 now states the recycling rule under which the later-cycle reason holds (parents of the selected hybrids found the next pools, the rule of `run_cycles()`). It also states the testcross-merit alternative, in which the budget bounds the hybrid set alone, and points to @sec-hp-cycle. That matches 00:267-280 word for word in substance. The closure covers the condition only. Where the sentence then places @sec-programme is a new failure, introduction-D1 below.
- introduction-C2 (L) -- CLOSED -- index:94-95 now carries "two closed pools of equal weight", the conditions of 00:399-402 and 02:605-616. The drift-only scope ("does not cover selection") is kept. "The first" (between-pool) rises and "the second" (within-pool) falls, which agrees with 02:609-612 ($GD_{BS}$ +Delta/2, $GD_{WS}$ -Delta).
- introduction-C3 (L) -- CLOSED -- the uncomputed "half a percent" is gone (index:37-41). The replacement claim, that a random subset registers a loss in expectation, holds for every coancestry matrix of this book (derivation below). The pointer to @sec-hp-cycle, 20 of 625 hybrids, resolves to chunk `hp-subset-gd` (00:347), inside @sec-hp-cycle (00:67-441), and the numbers reproduce.
- introduction-C4 (M) -- not re-judged -- owned by 11, recorded as Owed. Not H, so it does not block.
- introduction-C5 (L) -- not re-judged -- owned by 08b/11b/12, recorded as Owed. Not H, so it does not block.
- 11c-D16 -- not re-judged -- awaiting the user's arbitration from round 1. Its text (index:136-139) is unchanged; it was only shifted by five lines.

DISQUALIFYING FAILURES
- introduction-D1 [criteria 2 and 5] index:132-136, chain item 7. The writer flagged this sentence as a wording risk; the risk is real.
  - What the sentence now says: "Under the first rule it is a claim about trajectories and is checked as one (@sec-cycles, with @sec-programme pointing the same AlphaSimR primitives at an inbred-line programme ...)". The new prefix "Under the first rule" puts @sec-programme inside the scope of the condition the C1 fix just declared: parents of the selected *hybrids* found the next *pools*, the rule of `run_cycles()`.
  - Why @sec-programme cannot be a check under that rule:
    - It has no hybrids, no pools and no S4. Its product is a line (04d:19-21; 04d:1060-1061 declares A1 left).
    - Its parents are recycled on their own trial merit, by phenotype or a GEBV proxy, from EYT+AYT (and PYT under lever 2) (04d:78, 04d:112, 04d:357, 04d:444). That is a merit-based rule, the analogue of the second rule, not of `run_cycles()`.
    - It has no $\alpha$ budget at all. It measures the stock cost of running faster, not what a budget leaves for later cycles.
  - The source contradicts the preface in two places:
    - 04d:1015-1025: the hybrid results of @sec-combinatorial/@sec-cycles are "none of this ... tested on the inbred-line programme of this chapter, and the application to line parents is a proposal".
    - 04d:1064-1065: "The results of @sec-genomic-era and of the hybrid chapters do not transfer to this chapter by that route, nor this chapter's to theirs."
    - 11b:46-50 restates this: @sec-programme "has no $\alpha$ budget".
  - Antecedent: "the same AlphaSimR primitives" is now read against @sec-cycles. But 11b's `run_cycles()` (R/14_cycles.R) does not use AlphaSimR; the grep in 11b and R/14_cycles.R finds AlphaSimR only as a back-reference to @sec-alphasimr. In item 7, "the same" has no AlphaSimR antecedent. (@sec-alphasimr is named only in item 5.)
  - Consequence: in the very sentence that declares the scope condition, the preface enlists, as evidence for item 7's claim under the `run_cycles()` rule, a chapter that violates that condition. The chapter's own text says its results do not transfer. That is an assumption declared and then violated in the next clause (criterion 2), and the preface contradicts 04d and 11b (criterion 5). The defect sits in changed text (the "Under the first rule" prefix) and in what depends on it (the unchanged parenthesis it now governs). The part closes only once this is resolved in `index.qmd`.

NON-DISQUALIFYING OBSERVATIONS
- None.

WHAT WAS VERIFIED
- The recycling rule of @sec-programme -- read 04d:1-140 (scheme and `fig-programme-stages`), 04d:1005-1070 (the budget paragraph and the assumptions), and grep for `recycl|alpha|run_cycles|hybrid` in 04d. Result: parents come from EYT+AYT (PYT under lever 2) by phenotype or GS. There is no hybrid, no $\alpha$ budget, and A1/A4 are declared left.
- That @sec-cycles is not AlphaSimR -- grep of `alphasimr|runMacs|quickHaplo` in book/11b-diversity-across-cycles.qmd and R/14_cycles.R. The only hits are back-references at 11b:47 and 11b:159.
- C1: the preface condition against 00 -- read 00:249-280. `run_cycles()` uses usage-proportional founding. The testcross-merit rule is used by the tester-based scheme and by the @sec-alphasimr loop, under which "the budget $\alpha_{\max}$ at S4 bounds the diversity of the hybrid set alone". index:128-132 matches.
- C2: the drift conditions -- read 00:399-402 and 02:605-616. Both carry "two closed pools of equal weight", with $GD_{WS}$ -Delta and $GD_{BS}$ +Delta/2.
- C3: the sign of the expected sampling effect -- algebra. Write $f = ZZ'/m$, with $Z$ the per-locus allele-dose indicators ($f$ is a Gram matrix; CLAUDE.md, `sel_exact`). Then $1'f1 = \|Z'1\|^2/m \le N\,\mathrm{tr}(f)$ by Cauchy-Schwarz. So $\bar\theta = \bar f_d/N + (N-1)\bar f_o/N \le \bar f_d$, which gives $\bar f_d \ge \bar f_o$. The expected excess $(1/n_{sel}-1/N)(\bar f_d-\bar f_o)$ of 00:336 is therefore non-negative, with equality only if all rows coincide. "Registers, in expectation, as a loss" is correct.
- C3: the pointed-to measurement -- scratchpad ck.R (pkgload::load_all of the repo; `book_cfg` parsed from book/_common.R; `simulate_data(book_cfg)`; `set.seed(5)`; 200 draws of 20). Output: N = 625; candidates 0.3281; random mean 0.3209; s.e. 0.00013; expected 0.3210; $\bar f_d-\bar f_o$ = 0.1475; relative loss 0.0220; fd>=fo TRUE. This agrees with 00:366-371 and with the preface's "20 of the book's 625 hybrids".
- Labels -- `{#sec-hp-cycle}` (00:67), `{#sec-baseline}` (06:814), `{#sec-programme}` (04d:1) and `{#sec-cycles}` (11b:1) exist.

NOT VERIFIED
- The rendered `docs/index.html` -- the response states that the change was not rendered. Publication is not a content criterion, and this does not bear on the verdict.
