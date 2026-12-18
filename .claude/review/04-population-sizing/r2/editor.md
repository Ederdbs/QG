# 04-population-sizing -- round 2, form pass (editor)

File: `book/04-population-sizing.qmd` (uncommitted content fixes kept). Cached CSVs untouched. No render, no git state change.
`Rscript book/scripts/make_downloads.R` re-run after the edit (it rewrote `book/downloads/04-population-sizing.R`; it also rewrote other chapters' scripts, which are uncommitted work of this round, not mine). Footer wording unchanged.

## 1. Edits applied

Figures (sec. 1): none needed. All three plot chunks have `fig-` label, `fig-cap`, `fig-alt`; each is cited before it appears.
Tables (sec. 2): all 21 table chunks have `tbl-` label and `tbl-cap` and are cited before they appear. Header/caption changes:
- `tbl-sizing-n90-ends`: columns 3-5 were headed `D`, `min(p, 1-p)`, `neutral` (vague: they are N90 values). Headers now `$N_{90}$ of $D$`, `$N_{90}$ of min(p, 1-p)`, `$N_{90}$ of closed form` (kable `col.names`), caption reworded to match.
- `tbl-sizing-expected-junctions`: added `col.names` with units: "junctions per haplotype", "mean block length (cM)" (kable call tested outside the book, row names kept).
- `tbl-sizing-saturation` caption: "defined in the text below" -> "defined in @sec-sizing-saturation".
Positional pointers replaced by `@` references or by neutral wording (sec. 5):
- l.37 "(SA2 below)" -> "(SA2 of @sec-sizing-assumptions)"
- l.50 "any number below" -> "any number in this chapter"
- l.60 "the F4 heterozygosity above" -> "(SA7)"
- l.109 "The chunk below checks" -> "The chunk `junction-recursion` checks"
- l.202 "every statement below about distortion" -> "every statement in this chapter about distortion"
- l.273 "(a later chapter)" deleted (the `@sec-baseline` ref stays)
- l.346 "the replicate-mean check below" -> "... check of @tbl-sizing-verify-diversity"
- l.507 "The chunk below measures" -> "The deficit is measured on ..." (still cites @tbl-sizing-verify-spacing)
- l.703 "The fit above" -> "The fit of $1 - D = a + c/N$"
- l.974 "(above)" -> "(@sec-sizing-results)"
- l.1031 "the chunk below asserts" -> "the chunk `ml-replicates` asserts"
- l.1036 "the grid below averages" -> "the grid of @fig-sizing-multilocus averages"
- l.1042 "The chunk below therefore replaces it" -> "This section therefore replaces it"
- l.1151 "defined above" -> "as in @fig-sizing-multilocus"
- l.1427 "What is established below" -> "What this section establishes"
Checked, no change needed: no `\!`, `\;`, `\\,` in captions or equations (only `\ ` inside inline math at l.376 and `\,` in `\mathrm{Var}` at l.266, both valid in Typst math); no list items in the chapter, so no `@ref` can open a list item. Lines that start with `(@...)` (l.60, 230, 298, 509, 1045, 1286, 1415, 1535) are followed by punctuation, not whitespace, so pandoc does not read them as example-list markers; they would become one if a rewrap left `(@x) text` at a line start. `@eq-sizing-div` and `@eq-sizing-n95` are labelled and cited; symbols D, H, h_t, A_t, L, N_eq, N_90, N_95(k), h_res, n_loc, n_rep, beta are in `90-notation.qmd` (l.424-433). Callouts: two warning, one note, titled, correct types, no `callout-caution`. Headings in sentence case. Citations in Quarto syntax. Acronyms (SSD, RIL, IBM, QTL, Syn1/Syn2, SA) defined at first use.

## 2. Findings passed on

For quant-Rwrite (code, not chunk options):
- 04-E1 `fig-sizing-multilocus` (qmd l.1218): `legend("bottomright", ...)` sits on the k = 8 and k = 10 curves (they end at about 0.3 and 0.06 at N = 390, bottom right); visible in the last PDF render (p.167). Move the legend (e.g. "right" at mid height, or `inset`/outside) or draw it in the empty upper-left band.
- 04-E2 `tbl-sizing-working-numbers` (l.1359): the first header "Generation" wraps letter by letter in the PDF ("Gen/er-/a-/tion", p.169) because the column is narrow. Needs a shorter header in the data frame (a header rename inside `data.frame()` is code, not `col.names`) or explicit column widths. Do not use "Stage" (S1-S4 in the book).
- 04-E3 `tbl-sizing-bulk-control` (l.848): 11 columns (N, n_ctrl, D_ssd, D_bulk0, se_bulk0, D_bulk6, lowest_cached_other, z_below_other, resampling_share, selection_share, below_others). Likely to overflow A4 in Typst; I could not check (the PDF in docs/ predates this table). Split in two (D values / tests and shares) or transpose. Also `tbl-sizing-saturation` has 6 columns with long text cells (N90 lists "(start 10), ..."): check width at the next Typst render.
- 04-E4 `tbl-sizing-saturation` header "Value at largest N" and `tbl-sizing-working-numbers` header "Plants" are vague (the first mixes D, min(p,1-p), SE and P; the second holds F1/F2 counts and non-counts). Renaming means changing data.frame names or adding `col.names` with computed `Nmax`; left alone.
- 04-E5 `tbl-sizing-expected-junctions`, `tbl-sizing-f4-identities` (no row-name column header; blank first header in the junctions table). Cosmetic; `kable()` cannot name row names.

For quant-writer (content):
- 04-E6 l.451 inline `r (expected_junctions(...)... ) / Lm` prints an unformatted number (it is exactly 0.5, asserted by `stopifnot` at l.446); wrap in `fmt()` if the style rule on numbers is applied to inline values.
- 04-E7 l.569 (`tbl-sizing-ssd-grid` caption) points to "the callout that closes @sec-sizing-working": a section reference to an unlabelled callout; acceptable but fragile if the callout moves; consider giving the callout an id (`#nte-...`) and citing it.
- 04-E8 `tbl-sizing-verify-distortion` caption speaks of columns "sim" and "s.e." and "z", but the printed headers are `P2P2_sim`, `P2P2_se`, `z_P2P2`, ... (and the same for H). Content is consistent; only the wording of the caption could say "P2P2_sim, P2P2_se, z_P2P2 and the same for H".

## 3. Orphaned figure files

None. No chunk label was added or renamed; the figure chunks keep `fig-sizing-diversity`, `fig-sizing-ancestry`, `fig-sizing-multilocus`. The edited table chunks (`tbl-sizing-n90-ends`, `tbl-sizing-expected-junctions`, `tbl-sizing-saturation`) have changed caption/`col.names`, so `book/_freeze/04-population-sizing/` will be re-executed at the next render (`execute-results/*.json` replaced, no PNG/SVG orphaned).
