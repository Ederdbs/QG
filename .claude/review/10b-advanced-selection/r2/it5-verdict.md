# 10b-advanced-selection -- round 2, iteration 5 verdict (form-diff check after quant-editor, 10b-E11..E19)

Chapter: `book/10b-advanced-selection.qmd` (2764 lines, working tree of review-round2, uncommitted). Scope as given: did the editor change content, a number, a claim or chunk logic beyond form. Not re-judged: everything in it4-verdict.md that did not change.
Baseline: the iteration-4 text, rebuilt as `10b-before.qmd` + `r2it4/before_vs_now.diff` (2714 lines, same count as the it4 verdict). Scripts and outputs in `/private/tmp/claude-501/s/400852665412/scratchpad/r2it5/` (u.diff, ids.py, knit.R, knit.log, out.md, knit_diff.txt, rend2/ch4.html, 04f.native).
Package: scratch library `it3/lib` (no `R/*.R` file newer than it, checked with `find -newer`).

VERDICT: APPROVED

## PREVIOUS IDS

- 10b-M42 -- OPEN (carried, optional) -- "8,000 iterations, the count at which ocs_bound() stalls" is still typed in prose and caption, not asserted equal to `attr(bound, "iters")`; unchanged by the editor.
- 10b-M43 -- OPEN (carried, optional) -- row name and caption of `point_on_the_budget` unchanged.
- Everything else of it4: no longer in play (no text changed there).

## DISQUALIFYING FAILURES

None.

## What the editor changed, judged

Method: `diff -u` of the iteration-4 text against the working tree (540 lines, every hunk read), then a full knit of the working-tree chapter (111 chunks, 7.2 min, no Error, no Warning in `knit.log`; `bound-experiment-numbers` at 60/111 and `bound-point-numbers` at 64/111 executed, every `stopifnot` passed), then a diff of the knit output against the iteration-4 knit output (`it4/out.md`, same chapter state as the baseline).

1. **E12, the example list.** `quarto pandoc -f markdown -t native` on the chapter: 0 `Example` lists (the iteration-4 text: 1, positive control). Rendered to HTML (chunks and inline code stubbed out; only cross-reference resolution tested): all 4 uses of `@tbl-advanced-capped-exact` resolve to "Table 25" with a link; `@tbl-advanced-benchmark-book` Table 7, `-benchmark-production` Table 24, `-ffree` Table 23, `-old-construction` Table 14, `-eval-cost` Table 2, `-ls-modes` Table 5, `-ne-floor-greedy` Table 13, `-bound-grids` Table 16, `@eq-advanced-ne-par-counts` Equation 2, `@eq-advanced-oa-cut` Equation 3, the five section targets resolve. Only `@sec-case-study` and `@sec-relaxation` do not resolve in this stand-alone render (they live in other chapters; both exist once in the book). The step-3 edit is a reflow only (same words).
2. **Four tables, `col.names` and `tbl-colwidths` (warm-start, warm-effect, old-construction, tiny; also `tbl-advanced-which` colwidths).** `col.names` are display only: the data frames (`ws_tab`, `we`, `cmp_all`, `tiny_tab`) keep their names, so every hidden or prose chunk that reads by name (`ws_tab$best_greedy_index`, `we$seeds_above`, `cmp_all[["old_valid"]]`, `bound-experiment-numbers`, `bound-point-numbers`) is untouched, and both hidden chunks pass in the knit. The positional mapping of each `col.names` vector to the columns is correct (read against the `data.frame()` calls, and against the knit tables: the cell values under each new header are the values under the old header, to the digit). Captions read against headers: each name in the four captions matches a header (`trunc. index`, `trunc. loss %`, `greedy in budget`, `best greedy index`, `best greedy loss %`, `start index`, `start loss %`, `start is trunc.`; `start NULL`, `start trunc.`, `diff.`, `s.e.`, `seeds above/below`, `runs at start/trunc.`, `best run NULL`, `greedy cap live`; `alpha max`, `feasible plan`, `old bound`, `point lambda`, `point alpha %`, `old valid`, `lagr. valid`, `lagrangian`, `robust`; `budget %`, `optimum`, `local search`, `greedy`, `sel_de`, `sel_de loss %`, `Lagrangian`, `gap %`). The prose that named columns in code font now names them in italics (`old bound`, `feasible plan`, `old valid`, `robust`, `lagrangian`), matching the headers; no code-font column name of a renamed column remains in prose (grep). Added gloss "index in standard deviations of the (candidate) pool" is the chapter's own unit (it4 text, five captions; `mean_index()` = mean of `ctx$index`). "alpha max: budget (a fraction)": values 0.0025..0.02, true. The tiny caption now glosses `sel_de loss %`: the column is `sel_de_alpha_pct`, true.
3. **`format.args = list(scientific = FALSE)` (warm-effect).** Printing only: knit diff of that table shows the `se` column `0e+00 / 4e-04 / 3e-04` becoming `0.0000 / 0.0004 / 0.0003`, every other cell identical. No prose number reads it.
4. **`cat(deparse(x), sep = "\n")` for `theta_swap`, `sel_de_fast`, `ocs_bound`.** Knit diff: the only lines removed are the `<bytecode>` and `<environment>` lines; every line of the body, formals and defaults is identical. Same code, same defaults shown.
5. **`fmt_sci()`.** `format(gd_se, digits = 2)` printed 3.8e-05, now `$3.8 \times 10^{-5}$` (knit, two places); `sprintf("%.0e", ...)` printed 2e-14, now `$2 \times 10^{-14}$`. Same values (2 and 1 significant digits respectively), both outside math spans (`fmt_sci` is "not for use inside $...$"; neither is).
6. **"us" -> "µs".** Knit diff: only the unit changed (table headers of `tbl-advanced-scaling`, eight prose places, the two callout lines); no remaining " us" in prose; the cached CSV and `us_*` column names are untouched.
7. **Typed references.** Every changed pointer read in context and checked against its target: "(below)" -> `@sec-advanced-matroid` (the section states the intersection of p = 3 matroids; the added words "an intersection of three matroids" are true); `submatrix-sum`, `swap-identity` (it sits inside `sec-localsearch`, and asserts the N_e,par formula against `ne_parents()` and the O(1) update), `zero-weight-decode`, `highs-miqp`: chunks exist once with those labels; `@sec-defast-restrictions` carries "Pool balance cannot bind"; `@tbl-advanced-ne-floor-greedy` is the chunk that defines `pen()` and asserts it against `make_fitness_fast()`; `@tbl-advanced-ffree` is the chunk with `stopifnot(all.equal(gd_free, gdk))` (as before, `all.equal` default tolerance; the sentence "machine precision" is unchanged text); `@tbl-advanced-old-construction`, `@tbl-advanced-bound-grids`, `@tbl-advanced-ls-modes`, `@tbl-advanced-eval-cost`, both benchmark tables: each is the object the replaced "above/below" meant. "Step 1 of the loop that follows `@eq-advanced-oa-cut`" is the translate-the-budget step (b = n^2 theta_max). The two rewordings in the experiment prose ("the argument made for `ocs_bound()` in this section", "direction given with `ocs_bound()` (the value rises with the iteration count)") restate what the `ocs_bound()` paragraph says (monotone rise of the value with iterations). "(a later chapter)" removals: `@sec-mating` and `@sec-case-study` exist; no claim lost. `@eq-catalogue-ne-par` is in `06-metric-catalogue.qmd:267` and defines N_e,par as the reciprocal Simpson index of parent shares. `@eq-advanced-ne-par-counts` is now cited at line 1375 and reads `(2n)^2 / sum k_a^2`, as its definition.
8. **Ids.** Python scan of all `book/*.qmd` (31 files): zero duplicate `{#sec-/fig-/tbl-/eq-}` ids or chunk `label:`s across the book; the six new ids (`sec-advanced-lazy`, `-maxsum`, `-defast`, `-rounding`, `-multiobjective`, `-which`) each occur once; every `@` key of the chapter has a definition; every referenced target above occurs exactly once. Chapter: 55 chunks, 55 closing fences, no duplicate label, heading list identical to the iteration-4 text (24 headings at levels 2-4, 94 at levels 1-4), one reproduce-chapter footer. Chunk labels: the only differences against it4 are the three new `show-*` labels.
9. **Acronyms.** E-NE / A-NE expansions agree with `06-metric-catalogue.qmd:401`; NP = population size, `itermax` = generations (DEoptim); LP expansion is in the right place.
10. **Whole knit against iteration-4 knit.** 219 changed lines, all accounted for by items 1-9, plus live wall-clock timings (`secs`: e.g. 12.4 s -> 12.3 s, 0.005 -> 0.006 s) that are machine and run dependent and are computed inline, not typed. Every index, alpha, bound, count and verdict in the tables and prose is identical to the digit (12-row old-construction table, tiny table, warm-start and warm-effect values, scaling).

## NON-DISQUALIFYING OBSERVATIONS

Two, both carried from it4 (M42, M43). Below the threshold of three; none new. Form findings of the editor passed on to others (E14-E17, E19) are not content defects of this text and are not counted.

## WHAT WAS VERIFIED

- Diff of the iteration-4 text (rebuilt, 2714 lines) against the working tree: `diff -u`, 540 lines, all hunks read.
- Knit of the working-tree chapter, scratch copy of `book/` data, `it3/lib`: `Rscript knit.R`, DONE 7.195 min, 111 chunks, no Error/Warning; hidden assert chunks ran.
- Knit output diff (`knit_diff.txt`, 219 changed lines): content identical except items 2-6, 10.
- `quarto pandoc -f markdown -t native`: 0 Example lists in the chapter; 1 in the it4 text.
- `quarto render` (stubbed, `--to html`): references resolve with Table/Equation/Section labels as listed.
- `ids.py`: no duplicate ids across the book, no missing target, new ids unique.

## NOT VERIFIED

- Typst rendering (header overlaps, hyphenation, column widths) and the PDF page images: not rendered here; the editor read them. Form, quant-editor's.
- `make_downloads.R`, `devtools::install()`, `docs/`, `_freeze/`: close-step tasks, not run. The chapter script `book/downloads/10b-advanced-selection.R` is stale until `make_downloads.R` runs.
- `quarto render` of the full book with the chapter's live chunks (only the knitr route and a stubbed render were run).
- Bibliographic content: refcheck's domain; no citation text changed in this pass.

## IDs STILL TO FIX

None disqualifying; nothing required for this chapter. Optional, carried: 10b-M42, 10b-M43 (owner quant-writer).

## OWED (not 10b defects; recorded for the user / the other chapters' owners)

- Example-list hazard (a source line starting with `@label)` / `@label.` / `(@label)` read by pandoc as an example-list marker, so cross-references to that label render as an example number such as "1"). My `quarto pandoc -f markdown -t native` run over the two chapters:
  - `04g-joint-allocation.qmd:108` (`   @sec-joint-strategy) raises parent coverage ...`): one Example list. Owner: the 04g owner (quant-writer / quant-editor).
  - `04f-sparse-testing.qmd:913` (`   @sec-sparse-foundations. This is not Cullis' H^2 ...`): an Example list numbered 2.
  - `04f-sparse-testing.qmd:238` (`  @sec-sparse-reproduce.`): a second Example list, with an empty item, found by my run; the editor's report does not list this line.
  - `04f-sparse-testing.qmd:1592` (`(@sec-sparse-overlap) has no coverage arm`): listed by the editor; in my run this file produced exactly two Example lists (lines 238 and 913) and I did not observe a list at 1592, so I cannot confirm that line. The two confirmed lines are enough to owe the fix; the owner should re-run the native check after reflowing.
- E18 (`book/typst-style.typ`): table header cells inherit `justify` and `hyphenate` from the document, giving broken headers such as `in-dex`, `al-pha`, `opti-mum`, `produc-tion` in narrow columns; the editor proposes a table-cell rule for the whole book. Shared template, owner: user / quant-editor. Not a 10b content defect; the 10b tables read correctly in the knit and the HTML.
- Carried outside the chapter: `CLAUDE.md:313-320` ("measured invalid at all four budgets tested at book scale") against the chapter's converged-count result (three of four) -- owner: user.

VERDICT: APPROVED
