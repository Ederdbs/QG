# 03-simulating-crosses -- editor report, round 2 (form pass)

Text edited: `book/03-simulating-crosses.qmd`, from md5 `50a20cbe36b610b606215a5eb7322d23` (content APPROVED, it3) to `dfa3016f71c435d44f539d5fca39950d`. Branch `review-round2`, uncommitted. Line numbers below are of the edited file. IDs continue from round 1 (03-E1..E9).

Checks: a single-file scratch render (HTML and Typst) outside `book/`, with the working-tree package (`pkgload::load_all`) and without the cover page, in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch03/ed/render/`. It ran to the end (all `stopifnot()` pass). `Rscript book/scripts/make_downloads.R` was run; the only file under `book/` (outside `_freeze`) that it changed is `book/downloads/03-simulating-crosses.R`. No book render, nothing committed.

## Edits applied

### 1. Figures
- `fig-candidate-pool`: `#| fig-width: 7`. At 6.5 in the Typst output clipped the right panel title ("... subsets of 60" lost its last digit).

### 2. Tables and output display
- `tbl-ctx-check` caption: "molecular coancestry f" written as $\mathbf f$ (`f` in the code).
- Chunk `coding-ambiguous`: `#| message: true`, so the warning the text says `stage1_build()` emits is printed (advisory X40).

### 3. Equations
- `eq-balding-nichols`: `\!` removed, `\;` replaced by `\quad`. Typst turned `\!` into a -1em space, so the opening bracket was printed over "Beta".
- Trade-ratio display: `\;=\;` replaced by `=` (Typst gave it no space at all).

### 5. Text, cross-references, definitions
- `@sec-genomic-prediction.` and `@tbl-stage1-contract.` each began a line inside a list item. Pandoc read them as example-list markers: a stray "1." was printed, and every citation of those two keys appeared as a bare "1" or "2" in both formats (including "@tbl-stage1-contract lists ..." printing as "2 lists ..."). Reflowed.
- Two inline negative numbers (changes in $GD_{WS}$ and $GD_T$) printed as literal `$-$0.1323` and `$-$0.0649`; now in math mode, same values and digits (root cause: 03-E13).
- Hand-typed `(section "Predicted traits")` replaced by `(@sec-sim-traits)`.
- `within_pool_f` and `between_pool_f` removed from the prose: they name columns of an object in a hidden chunk and are no longer headers of @tbl-divergence-grid.
- Defined at first use: $f^L_{ab}$; the Beta shape parameters $a$, $b$; F1 to F4 as filial generations; $GD_T + GD_{BS}$ (total plus between-pool gene diversity, @sec-subdivided).

### Checked, no edit
Both figures have label, caption, alt text, axis labels and a citation before they appear. All 13 tables have `tbl-` label, caption and a citation before they appear. One callout (`callout-important`, titled). No footnotes. Headings in sentence case. Citation syntax correct. Reproduce footer untouched.

### Advisory items routed to the editor
- X3, X41 (grid drawn over data, axis labels): no `grid()` in the current chunk; both axes labelled. Closed.
- P12 (legend crossing an error bar): not present in either format. Closed.
- X40: fixed above. X12, X33 (hidden chunks): 03-E15.

## For quant-writer (not applied)
- **03-E10** `book/03-simulating-crosses.qmd:474` -- $\bar p$ in "the shared term $2\bar p(1 - \bar p)$" is not defined in this chapter, neither the symbol nor which pool frequencies it averages.
- **03-E11** `:73-111` and `:505-545` -- two paragraphs of about 40 source lines, each carrying several arguments. Possible breaks, no wording change: `:96` "The Beta of @eq-balding-nichols has mean ..."; `:516` "Take instead within-pool crosses ..."; `:531` "Over the draw of pools and lines ..."; `:541` "Whether $GD_{BS}$ is to be preserved ...".

## For quant-Rwrite (not applied)
- **03-E13** `:17` -- `num()` returns `$-$0.1323` for a negative value; Pandoc does not close math before a digit, so the dollars are printed. Replace `"$-$"` by `"−"` (and fix the comment on `:16`). The prose workaround at `:437-438` can stay or go back to `num()` after that.
- **03-E14** `:398`, `:622`, `:736`, `:63` -- code names stand as table text: `change in GD_WS` etc. in `tbl-divergence-trade` (while @tbl-divergence-grid uses symbols), header `target_R` in `tbl-trait-cor`, header `n_values` in `tbl-ctx-stored`; the `tbl-stage1-contract` cell "coancestry BETWEEN LINES" is in capitals. The first three need a change to cell strings or a `knitr::kable()` wrap, not a chunk option.
- **03-E15** `:306-326` (optional) -- the grid `div`, source of `tbl-divergence-grid` and `fig-divergence-het`, is computed in an `include: false` chunk together with the caption strings. Splitting the two would show the computation on the page; it is already in the download script.

## Owed to other chapters
- **03-E12** (90) -- no row in `book/90-notation.qmd` for $\bar f^{L}_{AB}$ or $q^{*}_k$ (open since 03-E4); the rows for $p_{Ak}$, $p_{Bk}$, $p^{*}_k$ say "allele coded 1" where this chapter says reference allele; pool line counts are $L_A$, $L_B$ in the first symbol table and $n_A$, $n_B$ in the mating table (the one this chapter follows).
- **03-E16** -- the example-list defect also exists at `00-hybrid-programme.qmd:858`, `01-coancestry.qmd:316`, `04f-sparse-testing.qmd:238` and `:913`, `04g-joint-allocation.qmd:108`, `07-choosing-metrics.qmd:368`. The current `docs/` HTML of those five chapters contains `<ol class="example">`. 00 and 01 are already approved in round 2.
- **03-E17** -- Typst renders `\;` as zero space and `\!` as -1em. `\!` remains in `05-genomic-era.qmd` (one line, overlap expected); `\;` occurs in 00, 01, 02, 02b, 04c, 04g, 05, 06, 07, 08, 08b, 09, 10, 10b and 11c (spacing only; not inspected one by one).

## Orphaned figure files
None. No chunk added, renamed or relabelled; `fig-divergence-het-1` and `fig-candidate-pool-1` keep their names in `docs/` and `book/_freeze/`. Both trees are stale for this chapter until the batch render.
