# 03-simulating-crosses -- verdict, round 2, iteration 4 (post-approval diff only)

Text judged: `book/03-simulating-crosses.qmd`, md5 `b8021dfec7cefdc3d7324e3cd67383f2`, branch `review-round2` (working tree, book not re-rendered). `03:N` is line N of that file.
Scope: the diff against the iteration-3 approved text (md5 `50a20cbe36b610b606215a5eb7322d23`, scratch copy, md5 checked), and what the changed text depends on: passages of 05b, `R/10_stage1.R`, the 03 download script, and the reflow in 00 and 01.
Inputs consumed: it3-verdict, editor.md, editor-response.md. No new specialist report was supplied.

VERDICT: APPROVED

## PREVIOUS IDS

- 03-M30 -- CLOSED -- `03:537-541`: the line-frequency reading is now restricted to @eq-het-expected and @sec-heterosis-identity (`05b:276-283` declares $p_{Ak}$, $p_{Bk}$ over each pool's lines), and @sec-heterosis-flat is described as writing $p_A$, $p_B$ for the Balding-Nichols draws and $\hat p_A$, $\hat p_B$ for the line frequencies, which is what its term-by-term passage and the sample-frequency passage after @fig-heterosis-sweep do.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

None.

## WHAT WAS VERIFIED

Scratch directory `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch03/it4/`. Single-file `quarto render`, HTML and Typst, of the approved text (`old/`) and the current text (`new/`), with the working-tree package (`pkgload::load_all`), the scratch `_quarto.yml` and Typst style of the editor's setup (not the book's files; the setup part of `_common.R` is identical to the book's). All four renders exit 0, so every `stopifnot()` passes.

- No number or claim changed -- diff of the two HTML renders as plain text: differences are echoed source lines, table cell and header strings, the reworded or added definitions, paragraph breaks, restored cross-references and the printed warning. Table values identical (-0.1323, 0.0674, -0.0649, 1.0387, 1.9627; 0.3/0.259, -0.3/-0.440, 0.1/0.049; p0, maf_pop, index rows). Decimal tokens of the two PDF texts differ only by one added "0.5" and one added "1.4", from the restored contract sentence and "Section 1.4".
- @eq-balding-nichols (`03:85-87`) -- same two shape parameters; only `\!` and `\;` replaced by nothing and `\quad`. PDF page 1: renders with the bracket clear of "Beta".
- Trade-ratio display (`03:447-448`) -- same expression, `\;=\;` to `=`; PDF page 8 read. The identity it states is asserted in the chunk behind @tbl-divergence-trade (passed).
- Shape parameters (`03:99-103`) -- with $a = p^*(1-F)/F$, $b = (1-p^*)(1-F)/F$: $a+b+1 = 1/F$, so $ab/[(a+b)^2(a+b+1)] = p^*q^*F$. R at $p^*$ = 0.3, $F$ in {0.02, 0.40}: difference 0. The letters $a$, $b$ also index parent lines (`03:175`, `03:468`); both uses are declared where made, no finding.
- $f^L_{ab}$ (`03:175`) -- coancestry of parent lines $a$, $b$; the identity $1 - f^L_{ab}$ is the one asserted in the chunk of @tbl-ctx-check (passed).
- $GD_T + GD_{BS}$ "total plus between-pool" (`03:218-219`) and "filial generations F1 to F4" (`03:201`) -- match the use in 05b (@eq-het-theta-ab) and the simulator of @sec-sizing as described in the project file map.
- $\bar p$ (`03:479-482`) -- with $y = p_A - p_B$ and $\mathrm{Var}(\hat p) = p^*q^*[F + (1-F)/n]$ per pool, independent pools: $E[\hat y^2/2] = p^*q^*F + o$ and $E[2\hat{\bar p}(1-\hat{\bar p})] = 2p^*q^* - p^*q^*F - o$, $o = p^*q^*(1-F)(1/n_A+1/n_B)/2$, whose mean over $p^*$ is the offset printed. R, exact beta-binomial pmf, $p^*$ = 0.3, $F$ in {0.02, 0.40}, $n$ in {5, 25}: deviations at most 1.8e-15 on both terms.
- `num()` (`03:18`) -- `num(-0.1323)` identical to U+2212 followed by 0.1323; `num(0.5)` unchanged. The two math-mode replacements (`03:439-441`) print -0.1323 and -0.0649.
- Removed names `within_pool_f`, `between_pool_f` -- remain only in the chunk that computes them (`03:319-320`); no prose or caption refers to them. Headers `target` and `number of values` agree with their captions.
- `(@sec-sim-traits)` -- label at `03:589`, heading "Predicted traits". Labels @sec-heterosis-identity, @sec-heterosis-flat, @eq-het-expected exist in 05b.
- `message: true` on `coding-ambiguous` -- the warning ("X holds only 0 and 1: ambiguous coding, read as 0/0.5/1 ...") is printed once in the current HTML and PDF and not in the approved ones; it matches `R/10_stage1.R` and the sentence before the chunk.
- Reflows -- `class="example"` in the HTML: 2 in the approved 03 render, 0 in the current one; stray "1."/"2." gone and the references to @tbl-stage1-contract and @sec-genomic-prediction resolve as references. `quarto pandoc` on the prose with code chunks removed: 00 and 01 current 0, earlier scratch snapshots 1. Diff of 00 and 01 against those snapshots (01: md5 `c40e5cd4`, the iteration-3 approved one; 00: snapshot dated after its iteration-3 verdict) is the reflow alone, no word changed.
- Figure and tables -- PDF pages 1, 7, 17, 18 read: @fig-candidate-pool titles not clipped; math cells of @tbl-divergence-trade rendered.
- Download script -- the changed lines (`num()`, contract cell, equation, shape-parameter sentence, table strings, `message: true`, `fig-width: 7`) are present in `book/downloads/03-simulating-crosses.R` (read-only search).

## NOT VERIFIED

All non-decisive.

- Execution of the current download script -- not run: a command that evaluated it was denied by the permission classifier and was not retried. The chapter chunks themselves ran in the renders above; iteration 3 ran the earlier script.
- Full text and erratum of @balding1995; @vanraden2008 primary text; `sel_exact()` non-convergence and `ocs_bound()` validity (callout) -- unchanged from iteration 3, text untouched.
- Full book render, `docs/`, freeze -- not run; stale until the batch render.
