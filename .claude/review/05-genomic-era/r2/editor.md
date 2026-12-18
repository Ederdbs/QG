# 05-genomic-era -- editor, round 2 (form pass)

File edited: `book/05-genomic-era.qmd` only. No render run. Chunk code untouched; only prose, `$$` blocks, one markdown table caption and callout title were edited.

## 1. Edits applied

### Figures
- `fig-era-lens-divergence`: already labelled, captioned, alt-texted, cited at 1420 before it appears, palette from `book_pal`, legend clear of the data (checked on `_freeze/.../fig-era-lens-divergence-1.png`). No change.

### Tables
- Operational checklist (pipe table, was unnumbered): added caption and label `{#tbl-era-checklist}`, cited in the sentence that introduces it.
- `tbl-era-step6-seeds` was never cited in the prose: now cited twice (`@tbl-era-step6-seeds` at "the twenty-draw counts are in ..." in Step 6 and after "discards line identity"). All 33 other `tbl-` labels and the figure are cited before they appear (script check).
- List item 2 of "Four readings": one continuation line was unindented (lazy continuation); indented to the item.

### Equations
- The unlabelled display equation of "The classical equivalence ..." (E[F_drift] = E[F_hom]) is now `{#eq-era-expect}` and cited. It was unlabelled, and Typst numbers unlabelled display equations while HTML does not, so PDF and HTML equation numbers disagreed from that point on (checked on the existing PDF: expectation equation numbered 10.4, `@eq-era-cov` 10.5). After this edit every display equation in the chapter (era-rate, era-fhom, era-fdrift, era-expect, era-cov, era-rank) is labelled.
- Typst spacing: `\;` and `\!` are dropped by the Typst writer (existing PDF shows `F_hom - F_drift=2cov(` with no space and `⇒F_drift` glued). In `eq-era-expect` and `eq-era-cov` replaced `\;\;\Longrightarrow\;\;` with `\quad\Longrightarrow\quad`, `\;=\;` with `=`, `,\;` with `,\quad`, and dropped `\!` before `\left(`. Trailing period inside the `$$` of the expectation equation removed (other equations carry none).
- `eq-era-rank` sat inside a paragraph (no blank lines around `$$`); it is now its own block, and the continuation reads "The bound holds however many hybrids there are (and also ...".
- Symbol: `$He$` -> `$H_e$` (5 places: lines 284, 361, 1022, 1868, 1869) to match `90-notation.qmd` ($GD$, $H_e$). The `He` column name in code/backticks is unchanged.

### Callouts
- No `callout-caution`; types are warning x2, tip, note, all titled. Title of the MAF warning shortened to "Your MAF spectrum decides how bad this is" (acronym already defined at A5). See 05-E1 for the note callout.

### Text
- Run-in blocks **Call. / Check. / Warning sign. / Threshold.** of the seven protocol steps were fused into one paragraph (confirmed on PDF page 268). Blank lines inserted so each is its own paragraph (21 breaks, steps 1 to 7).
- Relative references replaced: "the previous paragraph" (after the identity table) -> "the remark on the divisor after @eq-era-cov"; "asserted above" -> names the chunk `era-w1-equals-truncation`; "the single-replicate run above" -> "of this step"; "the contrast above" -> `@tbl-era-audit-gd`; "The audit above" -> `@tbl-era-audit-null`; "quoted from data seed 1 above" -> `@tbl-era-pools`; "(Warning sign below)" -> "the Warning sign of this step".
- Acronyms: ROH defined at first use (caption of `tbl-era-lenses`, which precedes the prose use; the prose definition at the F_hom section reduced to "ROH"); BLAS expanded at first use (basic linear algebra subprograms). DH, IBS, IBD, MAF, QTL, GBS, NCII, DE, GEBV, WGS, SNP checked: defined before first prose use.
- Citation syntax: no hand-typed "(Author, Year)" found. Example-list check (`^\s*(@label)` followed by space or end of line): none in this chapter.

## 2. Findings passed on

- 05-E1 (callouts, layout) `book/05-genomic-era.qmd` warning at ~646 (MAF) and note at ~2136 (ridge): each wraps a labelled table (`tbl-era-maf-weight`, `tbl-era-centering-vs-structure`), an R chunk and 50-70 lines of argument. Risk in Typst: a callout holding a captioned table and a long run of prose, page breaks inside the box. Check the PDF at close; if it breaks badly, move the chunk and its commentary out of the callout (moving content, so not applied). Separately, the note at ~2136 is mostly a derivation of why G_0.5 is rank-deficient (a trap that returns a wrong/flat optimum if the ridge is skipped); whether it is `note` (clarification) or `warning` is the author's call.
- 05-E2 (tables) Five tables print `formatC(..., format = "g")` strings, not `fmt()`: `tbl-era-p0-identity`, `tbl-era-identity-residual`, `tbl-era-w-overlap` (column w), `tbl-era-centering-vs-structure`, `tbl-era-rank-check`. Deliberate for values near 1e-17, but the columns are text (left-aligned in HTML). `tbl-era-reference-results` is a bare `knitr::kable(ref_res)` (transcribed values, no `fmt()`). Chunk code, so for quant-writer/quant-Rwrite if wanted; no number changes.
- 05-E3 (tables, Typst width) Not verifiable without a render; the existing PDF predates the current tables. Widest at risk: `tbl-era-step6-seeds` (6 numeric columns with names up to `GD_BS_random`), `tbl-era-traj-targets` (5 columns, fits in the old PDF), `tbl-era-audit-null` (4 columns, long captions only). Re-check these three on the closing PDF.
- 05-E4 (notation) Symbols used here and absent from `90-notation.qmd`: `$R^2$` (coefficient of determination), `$\mathrm{cov}_N$` (divisor-m covariance of @eq-era-cov), `$\tilde p_A$, $\tilde p_B$` (line-usage-weighted pool frequencies; notation lists $p_{A,w}$, $p_{B,w}$ instead, and the text already says they are the same quantity), `$ID$` (inbreeding depression). Notation is `quant-writer`'s file; not edited.
- 05-E5 (text) Pool labels "A", "G_VR1", "G_VR2", "G_i(p)", "G_LA", "G_0.5", "G_ROH" are used in `tbl-era-lenses` and `tbl-era-side-by-side` before "G_LA" is spelled out ("linkage analysis", in the text of the section on the other matrices); the matrix names are the paper's, so only a gloss in the `tbl-era-lenses` caption would fix it. Wording choice, not applied.
- 05-E6 (generated file) `book/downloads/05-genomic-era.R` is stale after these edits: run `Rscript book/scripts/make_downloads.R` before the closing render.

## 3. Orphaned figure files

None. No chunk label was added, renamed or removed; `fig-era-lens-divergence` keeps its two freeze files. The new `tbl-era-checklist` is a markdown table and creates no file. Because the source changed, `_freeze/05-genomic-era/execute-results/{html,typ}.json` will be re-executed at the next render (expected).

`book/Rplots.pdf`, `CLAUDE.md` and other chapters not touched.
