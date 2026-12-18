# Chapter 10 (book/10-combinatorial-selection.qmd, 2209 lines) -- ROUND 2, iteration 4 (form-diff check), verdict

VERDICT: APPROVED

Scope: what changed against the text I approved at it3 (2117 lines; scratch copy `k10c/ch.qmd`, `diff` saved as `d10.diff`, 423 lines). The diff holds three layers: (1) the editor's form changes (10-E1..E11) and the E12 split; (2) the writer's it3-response changes (M34, M35) that were made BEFORE the editor and that I had not yet judged: they are content/chunk logic, so I judged them here; (3) nothing else. The file was unchanged between my knit and my verdict (`diff` of the knit input against the working tree: identical).

## PREVIOUS IDS

- 10-M34 -- CLOSED -- `bud_tab` count assertion `c(0,10,10)` replaced by an assertion on the means (30,000 evaluations below the 60-value plan, the two larger budgets above it, means rising), counts printed inline; capped-seed block asserts only structural facts (`>=` the best seed, `csv_dev < 0.05`), equality with the starting plan is a `warning()`; `de-budget` vs `wa` tolerance 1e-6. All pass in my knit (csv_dev 2.7e-15). Residual: see M37.
- 10-M35 -- CLOSED -- (a) row 6 computed (`dir500`, `tie500`: |difference| < seed s.d./sqrt(10)); knit text: "below it by 0.0000098 index standard deviations (5 of the 10 seeds above it; seed standard deviation 0.0028, so a tie within Monte Carlo error)": agrees with my it3 numbers (-9.77e-6, 5/10, 0.002754). (b) "of $\alpha$ against the budget of 1%" now. (c) third arm `cap 5` in the floor chunk, asserts, row 5 and summary state that the floor's binding depends on the cap: cap 5 floor 30 5 of 20, 0.6731 vs 1.1122; uncapped 1.378 -> 0.499. Agrees with 10b's frozen figures that I reproduced at it3.
- 10-M5 -- OPEN -- process only (" N" duplicates); orchestrator's close step; not counted.
- All earlier IDs closed at it2/it3 stay closed; nothing they rest on was touched.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- 10-M36 10:1470-1474 (`tbl-combinatorial-budget-position`) -- the caption says "fixed decimals, 0.00000 is exactly no excess", but `sprintf("%.5f")` also prints 0.00000 for any excess below 5e-6. Not wrong in this table (the one nonzero excess is 0.00006 and the `over budget` column counts it), a latent overclaim of the caption if a run ever has an excess below the print resolution.
- 10-M37 10:1066-1081 and the Interpretation at 10:1216-1222 -- the prose states unconditionally that the capped DE rows are the value of a starting plan; the guard is now a `warning()` (`cap_is_start`), so on another platform the render completes with the sentence unchanged and a warning in the log. The writer declared this ("Not changed"); it is the price of removing the halting assertion. Low.
- Form items from the editor still unapplied and not mine (E13 console output standing for result tables, E14 hex palette / amber as non-pool, E15 `\mathcal{A}` not in 90, E16, E17): no content effect.
- Two non-disqualifying items open (M36, M37); M5 is process. Threshold of three not reached.

## THE QUESTIONS PUT TO ME

- **Five new section ids and ~15 relative pointers.** Every new target exists once. Python scan of all `book/*.qmd` (`{#sec-...}`, `{#eq-...}`, chunk `#| label: fig-/tbl-`): all 61 distinct `@sec-/@fig-/@tbl-/@eq-` targets used in chapter 10 resolve to exactly 1 definition; the 9 new ids (`sec-combinatorial-greedy/de/cached/bound/strategy`, `tbl-combinatorial-floor`, `tbl-combinatorial-budget-position`, `fig-combinatorial-greedy-frontier`, `fig-combinatorial-warm-start`) are defined once and are not cited from another chapter. Landing, read in the file: @sec-combinatorial-greedy (the "empty alpha intervals" are in that section: `largest_alpha_interval_pct`, "no plan exists between two grid values"); @sec-combinatorial-de (listing of `sel_de()`); @sec-combinatorial-cached (the `de_constraints.csv` run, the dim, the "external run"); @sec-combinatorial-bound (the Lagrangian bound, "stalling flag is TRUE", 3 sections before the grid section; the corrected pointer); @sec-combinatorial-warm (a seeded DE cannot return less than its best seed: line 1312); @sec-combinatorial-budget (`over budget` column at 1177 is in `tbl-combinatorial-budget-position`, and the tables of 1396); @sec-combinatorial-grid, @sec-combinatorial-frontier, @sec-combinatorial-strategy as stated. No old label (`ne-par-floor`, `greedy-frontier`, `warm-start`) is referenced from any other chapter, R/, README or review file.
- **Floor table.** The only code change is the last line (`knitr::kable(fmt(floor_tab, 4), ...)`); the cap-5 arm (M35c) is the writer's. My knit: none 6/5/4/3 plans, 1.3782/0.8672/0.4987/0.3045; cap 4 20/20/20/6, 0.8207/0.8207/0.8207/0.6536; cap 5 20/18/5/3, 1.1122/1.1097/0.6731/0.3045. Equal to the it3 verdict (and cap 5 floor 30 = the 10b figures). `cap_d` = the default of `sel_truncation_cap()` (R/03:50 `ceiling(2*n_sel/n_lines)+1` = 4), `cap_5` = `ceiling(4*60/50)` = 5.
- **Budget split.** `bud_tab` construction unchanged (diff shows no line of it touched). Table 1: NP, itermax, evaluations, mean index, sd, min, max, mean seconds; table 2: evaluations, above fine greedy, above benchmark greedy, over budget, above fine greedy within budget, max excess (pp), mean alpha (%). Union = the 14 original quantities (`evaluations` is the key repeated). Printed values (my knit): means 1.33432/1.43835/1.48135, sd 0.01689/0.00885/0.00275, above fine greedy 0/10/10, over budget 0/1/0, within-budget above 0/9/10, max excess 0.00000/0.00006/0.00000, alpha 0.97460/0.98137/0.98930. Every `@tbl-combinatorial-budget` in the chapter now names the table the quantity lives in: counts/seeds -> both, index, sd, seconds -> table 1. 10b:723 "the wall-clock of the DE rises with the budget (@tbl-combinatorial-budget)": `mean seconds` is in table 1, correct. The wall-clock prose is computed inline ("0.8 to 12.4" in the previous knit, now 12.3 in mine; times are timing, not asserted).
- **callout-note -> callout-important (E10).** Appropriate. The editor's own taxonomy (`quant-editor.md:57-59`) reserves `important` for a design decision of the book or package; the repair that fills the lowest free index is a package design decision with a measured cost and an explicit "not measured" limit. Content unchanged.
- **`cat(deparse(x))` for printing functions.** Same code and defaults as the printed object (`function (ctx, n_sel, alpha_max, gd_ref, NP = 300, itermax = 2000, ...` in my knit); no `<bytecode>` or `<environment>` line in the output. The prose that quotes the "printed defaults" still reads from the header. No sentence refers to comments of a printed listing (grep). `deparse` drops source comments; the chapter's only reference to a source comment (`ponytail:`) says "in the source".
- **Figures.** Three figure chunks re-run inside the full knit; images read. `grid()` now under the data in all three; "truncation" label legible below-left of the cross (no longer on the cloud); arm names of the warm-start figure not cut at the bottom (`mar` 9); the frontier figure unchanged otherwise. Labels `fig-combinatorial-greedy-frontier`, `-warm-start`, `-frontier` each defined once and cited before they appear.
- **Citation syntax.** `[@storn1997]` for DE and `@mullen2011` narrative for `DEoptim`; `[@mullen2011]` at 979. Both keys are in the chapter's bibliography (book .bib lines 243 and 252). Attribution unchanged.

## WHAT WAS VERIFIED

- `diff k10c/ch.qmd book/10-combinatorial-selection.qmd` read in full (423 lines) and classified.
- Whole chapter knitted in scratch from the working-tree file: `Rscript k10g/run.R` (knitr::knit, root.dir = book/): "KNIT DONE", no error, every `stopifnot` passed, no `warning()` raised by `cap_is_start` (`grep -i warning` on the output shows only `suppressWarnings` calls). Floor table, both budget tables, deparse output, strategy row 5 and 6, figures read from `k10g/ch.md` and `k10g/fig/*.png`.
- Reference scan (Python, all `book/*.qmd`): 61/61 targets resolve once.
- Source file identical between knit input and final tree.

## NOT VERIFIED

- Typst/HTML rendering of the two budget tables and of the other tables (editor's scratch compile only); `_freeze`, downloads, docs: the orchestrator's close step. Layout, not content.
- Not re-run: the 10-seed DE at 600,000 evaluations beyond what the knit executed (it ran inside the knit and its asserts passed).

## IDs STILL TO FIX (owner)

None blocking. Optional: 10-M36 (caption wording, quant-writer), 10-M37 (guard as warning, quant-writer; accepted as declared). Editor residuals E13/E14/E15 (quant-editor / quant-Rwrite). Close step (orchestrator): M5 duplicates, `make_downloads.R`, full render, orphaned figure files `greedy-frontier-1*`, `warm-start-1*` under `_freeze` and `docs`, duplicate sweep last.

VERDICT: APPROVED
