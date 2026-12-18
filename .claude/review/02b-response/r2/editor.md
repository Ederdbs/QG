# 02b-response -- round 2, editor report (form pass)

File: `book/02b-response.qmd`, uncommitted tree of `review-round2`; line numbers are of the file after
these edits. IDs start at E11 (E1-E10 are the round-1 editor report). No figure chunk, no static
image, no `callout-caution`. The seven table chunks have `tbl-` label and `tbl-cap` and are cited
before they appear. Both callouts are titled and of the right type. Headings are in sentence case.
The "Reproduce this chapter" footer is unchanged.

## 1. Edits applied

Tables (checklist 2)
- `cap_gap` (caption string only): adds the selected fraction and the scale (top `n_sel` of `N_hyb`,
  `simulate_pools()`, `cfg_txt`, seed), so the caption stands alone.

Equations (checklist 3)
- Hand-numbered "identity (1)" and "(2)" -> display equations `@eq-response-gap-intensity` and
  `@eq-response-gap-residual`; the four mentions now cite them. The second is written
  "realised response - b S_I = nu-bar_sel", the statement the sentence already made in words.
- `Cov(x_k, x_l)` design identity (cited twice by name) -> `@eq-response-cov-design`.
- Default index ("that line") -> `@eq-response-default-index`.
- Expected gain per round (referred to as "the expected-gain formula") -> `@eq-response-expected-gain`,
  labelled in place, cited at its two earlier mentions.

Callouts and citations (checklist 4, 5)
- Lineage note: narrative `@key` inside hand-typed parentheses -> bracketed citations with suffix
  ("for a trait" moved into the sentence; Typst drops citation prefixes, tested in scratch). Keep
  "@meuwissen1997, reported" on one source line: with a line break after the comma Typst printed
  a double comma.

Text and cross-references (checklist 5)
- GCA expanded at first use (`:655`); the later expansion reduced to "GCA".
- Positional pointers replaced by the object: "intensity below" (twice), "defined below",
  "identity (2) below", "interval given below", "assumed above", "term of the table", "answer
  below", "scale factor below", "equal-effect statements below" (-> case (b)), "predictor above"
  (twice), "The table", "assumptions above", "differences above" (-> "listed differences"),
  "the form below".

Checks: scratch copy rendered with Quarto (HTML and Typst; scratchpad only, book not rendered): every
chunk and `stopifnot()` ran, no intra-chapter reference unresolved, the two table pages viewed fit A4.
Chunk contents differ from the pre-edit file only in the `cap_gap` call.
`Rscript book/scripts/make_downloads.R` re-run; by checksum only `02b-response.qmd` and
`downloads/02b-response.R` changed.

## 2. Findings passed on

### quant-writer, chapter

- 02b-E11 -- `book/02b-response.qmd:631` and `:712` -- "the proxy" has no antecedent (open 02b-M18 of
  `it3-verdict.md`). Wording, not applied.
- 02b-E12 -- `:715-737` against `:739-757` -- order: chunk `response-recoding` and its result ("the
  largest deviation of the two statements") precede the callout that states the two statements; "as
  the next box sets out" and "The next chunk checks one step of it" point to unnumbered objects.
  Move chunk and result after the callout, or state the two statements before the chunk.
- 02b-E13 -- `:1106` and `:1139` against `:1153-1167` -- `@eq-response-expected-gain` is defined after
  the Monte Carlo check and the cost paragraph that use it. Move the paragraph "For the restricted
  index ..." ahead of `@tbl-response-restricted`.
- 02b-E14 -- `:119-120` -- footnote "the book was not available to check one": "the book" reads as this
  book; presumably Falconer and Mackay is meant.
- 02b-E15 (optional) -- `:217`, `:472`, `:660`, `:804`, `:911` -- pointers to code chunks ("the chunk
  below", "asserted next", "the chunk on the predicted index below") remain: chunks carry no number.

### quant-writer, notation appendix (does not change 02b)

- 02b-E16 -- `book/90-notation.qmd:608`, `:630-632` -- restriction matrix listed as `R`, and
  `C = Sigma_G R`; the chapter uses `Q` (`:1027-1036`).
- 02b-E17 -- `book/90-notation.qmd:646` -- says `H` is used in @sec-response; the chapter has no `H`.
- 02b-E18 -- `90-notation.qmd`, response table -- symbols of the chapter not listed there: `Q`,
  `Gamma`, `K`, `g-bar` (`:1027-1050`); `i_real`, `nu`, `nu-bar_sel` (`:195-215`; `nu` already means
  a gamma shape and a chi-square d.f. in other tables); `mu_gap`, `s_gap`, `n_rep` (`:307-314`;
  `n_rep` has another meaning in the sizing table); `Cov_A`, `Cov_B` (`:433-440`); `h_k` (`:608`; `h`
  and `h_i` have other meanings); `Var_S`, `Cov_S`, `p^S_Ak`, `p^S_Bk` (`:638-648`); `v-bar_k`
  (`:840`); `y`, `e`, `c`, `r_j`, `sigma_gj` (`:906-1110`; `c` is crosses per line in the mating table).

### quant-Rwrite

None.

## 3. Orphaned figure files

None. The chapter has no figure (`docs/02b-response_files/` does not exist). The two freeze entries
under `book/_freeze/02b-response/execute-results/` are stale and are replaced at the next render.
