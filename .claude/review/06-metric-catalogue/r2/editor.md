# 06-metric-catalogue -- round 2, form pass (quant-editor)

File edited: `book/06-metric-catalogue.qmd` only. No render. Chapter has no figures (no figure files can be orphaned); 22 labelled tables, 14 labelled equations, all cited, every table cited before it appears.

## 1. Edits applied

Equations / Typst spacing
- Removed `\;` from eq-catalogue-theta, -split, -alleles-lost, -alpha and -het-hs-dg (Typst renders `\;` as zero space; `=`, `+` and `\wedge` space themselves). `\;` and `\!` now occur 0 times in the chapter.

Cross-references / Pandoc list bug
- Reflowed three lines that began `(@x) ` + text, which Pandoc reads as an example-list marker: former 1111-1112 (`(@tbl-era-signature-z)`, `(@tbl-era-hom-two-levels-null)`) and 1141 (`(@sec-genomic-era) separates`). `grep -nE '^\s*\(@[^)]*\) '` is now empty.
- Two list-item continuation lines that began with `@ref` (former 36 and 160) rejoined/reworded so no `@ref` starts a line inside a list item (line 160 now "The timings of both are in @tbl-catalogue-timing, at this chapter's scale.").
- "see above" / "(above)" / "argument above" replaced by references: `(@sec-choosing, external data, described in @sec-richness)`, "(the coefficients of variation after @tbl-catalogue-z)", "the argument at the head of this section".
- "as in the section on $N_{e,\text{par}}$" -> `@sec-catalogue-neparents`; the heading "Effective number of parents" gets `{#sec-catalogue-neparents}` (new label, nothing else in the book used it).

Tables
- 06-M26: `tbl-catalogue-ns-edge` now `fmt(data.frame(...), 3)`. Pure form: the values (0.5, 1) are unchanged; caption now ends "Dimensionless, three decimals." The chunk code changed, so this chapter's freeze re-executes at render.
- Caption of `tbl-catalogue-gdbs-conc`: missing semicolon ("with no s.e.; s_e: s.d. ...").

Text
- Fused run-in paragraph: "Interpretation." was glued to the "Result." paragraph (after "(two-sided permutation $p$ = ...)"); blank line added.
- $z$ set as math where it was bare ("($z$ = ...)", "does not report its $z$").

Checked, nothing to change: no `callout-caution`; callout types fit (warning on N_s = trap; note on global theta = clarification); every callout has a title; no footnotes; headings in sentence case; acronyms (E-NE, A-NE, MAF, SNP) defined at first use; citations in Quarto syntax; every `@sec-`/`@tbl-`/`@eq-` target exists; all chunk labels are `tbl-catalogue-*` for tables; `fmt()` used on every numeric table except those listed in E3.

## 2. Findings passed on to quant-writer

- 06-E1 (notation, `90-notation.qmd`): symbols used in this chapter and absent from the notation: $H_\lambda$, $A_\lambda$ (eq-catalogue-lambda, around line 805), $k_A$, $k_B$ (tbl-catalogue-gdbs-conc and the text at ~739-747), $B_{full}$ (~1161). ($\omega$, $\lambda_d$, $D_G$, $H_S$, $A_T$, $H_T$, $\bar d_H$, $\alpha_{\max}$, $D_{\text{eff}}$ are present.) Add the rows or drop the symbols.
- 06-E2 (citation, ~857): "Bennewitz and Meuwissen (2006)" is hand-typed because it has no bibliography entry (the text says so and why). Syntax is out of the rule but deliberate; decide whether to keep it as the one exception or to add an entry.
- 06-E3 (tables, form only, left as is): `tbl-catalogue-identity`, `tbl-catalogue-bias`, `tbl-catalogue-gd-baseline` build strings with `sprintf()`/`formatC()` instead of `fmt()` (needed for scientific notation and significant digits, which `fmt()` cannot do). Acceptable, but `tbl-catalogue-gd-baseline` puts a percentage in the same `value` column as dimensionless quantities (flagged in the caption and in the row name); splitting the row out would change the table, so it is your call.
- 06-E4 (captions, ~74, 283, 324, 424, 489, 576, 585, 789, 878, 1042, 1117): the same ~60-word description of the five selections is repeated in 11 captions. It satisfies "caption stands alone", but a typo or change in one place has to be repeated 11 times. Leaving it; if you shorten, do it in one pass.
- 06-E5 (structure, ~793): "Where this could go next" is the only `###` under "Decomposition by heterotic group"; a lone subsection. Promote to `##` or fold it into the text if you touch the structure.
- 06-E6 (generated file): `book/downloads/06-metric-catalogue.R` is now stale against the qmd (equations are comments, but the ns-edge chunk code changed). Regenerate with `Rscript book/scripts/make_downloads.R` before the render batch; I did not run it because it rewrites every chapter's script. The tracked `book/downloads/06-metric-catalogue 2.R` duplicate (06-M18) still needs `git rm`.

## 3. Orphaned figure files

None. No figure chunk or label was added, renamed or removed. Freeze: `book/_freeze/06-metric-catalogue/execute-results/{html,typ}.json` become stale (chunk code of `tbl-catalogue-ns-edge` changed) and are rewritten by the next render.
