# 05b-heterosis-dominance -- editor, round 2 (form pass)

Chapter: `book/05b-heterosis-dominance.qmd`. md5 before `64c0536248d418200c2fff25bd33b1c2`
(the text approved in it3), after `9ff086305869793a51cbdd1b8ce54275`. Chunk code is
unchanged (only `#|` lines and prose). No number or claim changed.
`book/scripts/make_downloads.R` re-run: the only other file it changed is
`book/downloads/05b-heterosis-dominance.R`.

Checked on a standalone scratch render of the chapter (Typst and HTML) in the session
scratchpad, `ch05b/editor/render/`; the book was not rendered. Cross-references: none
unresolved against `book/*.qmd`; every `tbl-`/`fig-` is cited in prose before it appears.

## Edits applied

### Figures
- `fig-heterosis-alignment`: `#| fig-height: 5.2`. The y label was cut off at Typst size
  ("... (trait units of d" without the closing "d_k)"); complete in both formats now.
- Same caption: added "simulated", pool seed 1, `fst` = 0.15, and the draw of `d_k`
  (gamma 2, 4, seed 4), all asserted or set in the setup chunk.
- `fig-heterosis-relocation` caption: added the distribution of `d_k` beside its seed.

### Tables
- Captions of `tbl-het-distance`, `tbl-het-sca-dc`, `tbl-het-relocation`: removed `\\,`,
  which printed as a literal comma ("m, MRD", "-m, DC", "d, y^2"). The comma is also in
  the committed HTML.

### Equations
- `eq-het-bn-total`, `eq-het-bn-halves`: removed `\!`. Typst turned it into a -1em shift
  and printed the bracket over the E; both equations were unreadable in the PDF.
- `eq-het-var-bn`: set on two aligned lines; it ran past both margins and under its number.
- `eq-het-split`, `-theta-ab`, `-id`, `-distance`, `-alignment`, `-expansion`, `-sca-dc`
  and one inline expectation: removed `\;` around operators (Typst printed zero space).
- `eq-het-gca-sca`: now cited in prose (it was cited in captions only).
- Inline math `$1/$` + R value printed literally as "$1/$25" in both formats; the closing
  `$` moved after the value.

### Text and cross-references
- GCA expanded at its first use (opening section).
- Positional pointers ("above", "below", "see below", "the next two tables", "the chunk
  above") replaced by `@eq-`, `@tbl-`, `@fig-`, `@sec-` or removed: 18 places. Generic
  scoping uses ("everything below", "no result below") are left as they are.
- Blank line restored between the `tbl-het-sca-dc` chunk and the following paragraph.

### Callouts, headings
No change: types match their function, all titled, headings in sentence case.

## Findings passed on

Numbering continues after round 1 (`../editor.md`, E1-E11).

### quant-writer
- 05b-E12 `book/05b-heterosis-dominance.qmd:32` -- "The Introduction and
  @sec-hybrid-programme": the part named Introduction holds only that chapter, and the
  unnumbered `index.qmd` is titled "Preface". Say which is meant, or drop "The
  Introduction and".
- 05b-E13 `book/05b-heterosis-dominance.qmd:1253-1254` -- "that of the sources cited
  above": name the citation keys (not chosen here: @sprague1942, @griffing1956 and
  @comstock1948 are all candidates).
- 05b-E14 `book/05b-heterosis-dominance.qmd:37` -- `GD_T` and `theta_AB` are used in the
  first paragraph and defined later (:62 and the "third form" subsection). Optional.
- 05b-E15 `book/90-notation.qmd:707-708` (outside the chapter) -- "paid for exactly out of
  the within-pool term" contradicts 05b:917-927 (paid out of `GD_T`, "not the within-pool
  term").
- 05b-E16 `book/08-pipeline-stages.qmd:87,211` (outside the chapter) -- Trap 1 and Trap 3
  have no section id, so "@sec-stages Trap 3" (05b:926, 1848, 2836) and "Trap 1 of
  @sec-stages" resolve to the chapter. Add `{#sec-stages-trap1}`, `{#sec-stages-trap3}`;
  05b can then be repointed.
- 05b-E17 `book/05b-heterosis-dominance.qmd:1617` -- `F_eff`, `p_pool`, `q_pool` are not
  in `90-notation.qmd`. Local and defined at use; add a row or leave.
- 05b-E18 chapter-wide -- table column headers and the `quantity` column are R
  identifiers; units are in captions, not headers. Changing it needs code around the
  `fmt()`/`kv()` calls, so not done. Optional.

### quant-Rwrite
- 05b-E19 `book/05b-heterosis-dominance.qmd:961-968` -- unlabelled chunk prints a raw named
  vector (`#> divergence from_parts`) as a result. Make it a table: label
  `tbl-het-alignment-identity`, a `tbl-cap`, `kv(c(...), 5)`, cited before the chunk; or
  hide the output if only the assertion is wanted.
- 05b-E20 `book/05b-heterosis-dominance.qmd:793-810` (`fig-heterosis-sweep`, follows E8)
  -- the 0.05 tick label is dropped in both formats although the comment says "every grid
  point" (try `las = 2` or `gap.axis = 0`, checking 0.02/0.05 overlap); `grid()` is called
  last, so it draws over the data and places vertical lines off the grid points (use
  `panel.first = grid(nx = NA, ny = NULL)`).
- 05b-E21 `book/05b-heterosis-dominance.qmd:2403` (`tbl-het-step6-testers`) -- `mc_se`
  prints "3e-04" beside four-decimal columns; format with `sprintf("%.4f", )`, keeping the
  numeric value used by the inline text.
- 05b-E22 `book/05b-heterosis-dominance.qmd:1965` (`tbl-het-step1-noninbred`) -- unit cells
  show a literal "d_k"; use `$d_k$`.
- 05b-E23 `book/05b-heterosis-dominance.qmd:2419,2674` -- negative values formatted inline
  print a hyphen ("-0.0022", "-4.0") where the rest of the book prints a minus sign.
  Cosmetic.

### Book-wide (template; not patched chapter by chapter)
- 05b-E24 Typst smart quotes print the apostrophe after a digit as a prime ("F1's",
  05b:107, 220, 222, 362) and after inline code or a citation as an opening quote
  (05b:208, 2150, 2153, 2291). Fix once in `typst-style.typ`, or use U+2019 in sources.
- 05b-E25 The Typst defects fixed here occur elsewhere: `\!` in
  `03-simulating-crosses.qmd:87` and `05-genomic-era.qmd:512`; `\\,` in a caption at
  `01-coancestry.qmd:218`, `06-metric-catalogue.qmd:747`, `08-pipeline-stages.qmd:516`,
  `09-optimal-contributions.qmd:109` (found by grep, not checked on a render); `\;` in 16
  chapter files (zero spacing around operators in Typst).

## Orphaned figure files

None created: no chunk label added or renamed. Pre-existing and git-ignored, not
referenced by the HTML: `docs/05b-heterosis-dominance_files/figure-typst/unnamed-chunk-9-1.svg`
and `unnamed-chunk-11-1.svg`. `book/_freeze/05b-heterosis-dominance/` and
`docs/05b-heterosis-dominance.html` are stale against the source until the part-close
render.
