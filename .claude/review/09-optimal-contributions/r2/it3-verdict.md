# 09-optimal-contributions -- round 2, iteration 3 verdict (form diff after quant-editor, E8-E21)

Text judged: `book/09-optimal-contributions.qmd` (working tree, mtime 15:57, uncommitted, not rendered). Scope: whether the editor's changes touch content, a number, a claim or chunk logic. No pre-editor copy of the file exists (the tree is uncommitted since it1), so the comparison is of each change the editor lists (editor.md section 1) with the text, plus a full re-execution.

VERDICT: APPROVED

PREVIOUS IDS
- 09-D10..D13, 09-M12(a-c), M13-M24, M26 -- CLOSED at it2, text of those passages unchanged in substance by the editor (the edits touch cross-reference wording only; see below).
- 09-M12(d) -- OPEN, owed to user (CLAUDE.md wording; not this file).
- 09-M25 -- OPEN, owed to user (R in 09 and 90 against Q in 02b; cross-file decision).
- 09-M27 -- OPEN, counted (clarity; the "not all search headroom" opening, 09:458, unchanged by the editor).
- 09-M28 -- recorded, not counted; unchanged.

DISQUALIFYING FAILURES

None.

NON-DISQUALIFYING OBSERVATIONS

- **09-M29** [form, counted only if it accumulates; flagged to quant-editor] 09:316 -- `tbl-ocs-relaxation` caption still has "columns:" in lower case after a full stop ("...less than 0.1%). columns: ..."), which E13 changed to "Columns:" in three other captions (penalty, convergence, frontier). Same lower-case pattern in the captions of `tbl-ocs-panel-seed1` (09:691, "markers: panel size") and `tbl-ocs-thin` (09:771). Inconsistent, no content effect.
- Count of non-disqualifying failures: M25, M27, M29 = 3 if M29 is counted. I do not count M29: it is a form observation owned by quant-editor (out of scope for this reviewer) and it breaks none of the three non-disqualifying criteria of content (clarity, notation, redundancy). M25 and M27 stand at 2, below the threshold. If quant-editor wants M29 closed it is a one-character edit; it does not affect the verdict.

WHAT WAS VERIFIED

- Every `@sec-`, `@eq-`, `@tbl-`, `@fig-` target used in 09 (45 distinct) is defined exactly once across `book/*.qmd` (bash loop counting `{#id}` / `label: id` over `cat *.qmd`: no id with a count other than 1). New ids `sec-ocs-assumptions` (09:38), `sec-ocs-constraint` (65), `sec-ocs-budget` (592), `sec-ocs-qp` (931) each appear once and nowhere else in the book.
- The nine relative pointers turned into references point at the right place: `@sec-ocs-constraint` holds the printed `make_fitness` (chunk `ocs-make-fitness`, 09:100); `@sec-relaxation` holds `project_capped_simplex` (chunk `ocs-project`, 09:244); "the end of @sec-ocs-qp says where it enters" is the N_e,par paragraph at 09:975-979, inside that section; `assumption 4 of @sec-ocs-assumptions` is the marker-panel item (09:54-56) and is what 09:903 invokes; `@tbl-ocs-panel-spread` is the spread table (09:723); "given after @tbl-ocs-gap" is the 1.98%-of-the-gap sentence that follows the table (09:540-546 region); "the paragraphs after @fig-ocs-relaxation" are the certificate paragraphs; "as for @eq-ocs-gr" matches 09:193-197 (G written f). No pointer misdirects.
- @eq-ocs-gap as `aligned`: terms and signs are those of the identity (bound - F(theta_max)) + (F(theta_max) - F(theta_g)) + (F(theta_g) - u_g) = bound - u_g, a telescoping sum; parts printed by the chunk are asserted to sum to bound - best_greedy. Re-executed values: parts 0.012895 / 0.087209 / 0.030490 (9.9 / 66.8 / 23.3 %), identical to it2.
- CV0 at first use (09:34): "neither parent in the training set". 08b:526 "neither parent seen (CV0)" and 08b:574 "CV0 -- both parents unseen" say the same. 09 first uses CV0 only there (grep).
- "1 us" -> "1 µs" at 09:992 is prose; the other chapter (07) statement it echoes is unchanged by this edit.
- Whole chapter re-executed from `knitr::purl` in the scratchpad with `pkgload`/installed package as in `_common.R`, working directory `book/`, graphics to PDF at 6.5 x 4 in: 2.93 min, no error, every `stopifnot` passed. Two runs: the second printed bound 1.553244, lambda* 68.129, best greedy 1.42265, gd_ref 0.3258386, duality gap 0.001081, certified term 1.554325, gap parts as above -- all equal to the it2 numbers. So no number moved.
- Print chunks `ocs-make-fitness` and `ocs-project` (`cat(deparse(x), sep = "\n")`) ran and print the source of `make_fitness` and `project_capped_simplex` with no `<bytecode>` or `<environment>` line; the printed `make_fitness` has the absolute-excess `viol` that the text at 09:104-107 describes (`viol <- max(0, (gd_ref - gd)/gd_ref - alpha_max)` is divided by `gd_ref` to give alpha, and the excess is in units of alpha, absolute, as stated).
- Figure chunks `fig-ocs-relaxation`, `fig-ocs-frontier` drawn and read as PNG: relaxation figure shows grey dashed circles, red greedy points, the open red circle inside the budget below the triangle, the heavy dotted vertical line at 1%, "truncation" label whole, legend over no point; frontier figure shows the dotted black line (heavy) labelled "1% budget" and the dashed red line labelled "truncation" at alpha_trunc ~ 4.1%. Both captions describe what is drawn (heavy dotted vertical/black line = 1% budget; dashed red = alpha_trunc; open red circle; triangle). `tbl-ocs-penalty` caption "0.1 alpha_max" and the `col.names` agree with the printed columns.
- No `\\,`, `\!`, `\;` remains in a caption or in the aligned display (grep).

NOT VERIFIED

- Typst/HTML rendering (page of @eq-ocs-gap, the widest table `tbl-ocs-thin`, final figure size): nothing is rendered; form, owed to the close render (editor.md E21).
- The statement that no content changed, beyond the passages listed in editor.md section 1: no pre-editor copy exists, so what is established is that the listed changes are form and reference wording, that the whole chapter runs, and that the decisive numbers equal it2's. A change in prose I did not read against it2 cannot be excluded by diff; the chapter was read in full in the passages touched by the list.

IDs STILL TO FIX (none blocks)
- 09-M29 -- quant-editor (lower-case "columns:" / "markers:" after a full stop, 09:316, 691, 771), optional.
- 09-M25 -- user (R vs Q across 09, 90, 02b); 09-M12(d) -- user (CLAUDE.md wording); 09-M27 -- quant-writer (clarity), counted, below the threshold.
- 09-E16 (editor) -- owner 04c: `04c-alphasimr-pipeline.qmd:2376` still says "the budget section of @sec-ocs"; `@sec-ocs-budget` now exists. Not a defect of 09.
- 07:1226-1231 -- owner 07: still contradicts 09 on the paper's regional quantity (carried from it2).
- Close-out chores (editor.md section 3): `git rm` the tracked " 2" duplicates of this chapter, commit `book/data/ocs_panel_sweep.csv`, re-run `make_downloads.R`, full render, sweep duplicates.
