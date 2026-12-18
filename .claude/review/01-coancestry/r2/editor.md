# Editor report: book/01-coancestry.qmd (round 2, form pass)

Scope: the chapter as approved in it2 (the uncommitted content fixes kept). No figures and no static images. 8 tables, 8 labelled equations, 1 callout, 3 `{#sec-}` headings (4 after this pass). All `@sec/@eq/@tbl` targets resolve; no footnotes, no callout-caution, no hand-typed citations. The footer ("Reproduce this chapter") was not touched. `Rscript book/scripts/make_downloads.R` re-run from the repo root after the last edit; a scratch copy of the chapter knits with no error (`scratchpad/ch01/editor/01.md`). Not rendered, not committed.

## 1. Edits applied

### Tables (section 2)
- `tbl-f-summary` was cited only after it appeared (l.400, l.435). Added a lead-in between the `deparse` listing and the table (l.378): "@tbl-f-summary summarises the resulting $\mathbf{f}$ on the book data."
- Captions completed from the code only, so each stands alone:
  - `tbl-ns-on-f` (l.167): subsets are "of the $N$ hybrids, each of size drawn uniformly from 2 to $N$" (`sample(2:N, 1)`); "Book data."
  - `tbl-subset-sum-mc` (l.218): defines $N$ and $\overline{G}_{ii}$ (mean diagonal of $\mathbf{G}$); "standard error of the mean"; "Book data."
  - `tbl-panel-floor` (l.415): defines the panel floor $m^{-1}\sum_k(p_k^2+q_k^2)$ with $p_k$ the frequency in the $N$ hybrids.
  - `tbl-diagonal` (l.455): $\bar s$ named as the mean diagonal (it was used in the caption without definition).
  - `tbl-g05-range` (l.632): $\mathbf{G}_{0.5} = 4\mathbf{f} - 2\mathbf{J}$ (@eq-g05), "the VanRaden matrix centred at 0.5".
- `tbl-matrix-roles` header (l.704): `Centering` -> `Centring` (data-frame name acting as the column header; spelling, see section 5).

### Equations and cross-references (sections 3, 5)
- l.57-58: `in "Reading the diagonal" below` -> `in @sec-f-diagonal`; the heading at l.444 gets `{#sec-f-diagonal}` (id only; the heading was already numbered, so TOC and numbering do not change; label unique in `book/`).
- l.61: "homozygous parents declared above" -> "homozygous parents of assumption A2" (A2 is named at l.15).
- l.93: "for $\mathbf{1}'\mathbf{G}\mathbf{1}$ below" -> "in @eq-g-sum-zero".
- l.402-403: "the base-population floor above" -> "the base-population floor of @eq-hp-ibs-ibd" (the floor is the second term of that equation, `00:569-572`).
- l.592-593: "the map below is derived in this chapter" -> "the map of @eq-g05 is derived in this chapter".

### Callouts (section 4)
- l.270: `callout-warning` -> `callout-important`. Since it1 (01-D1) the callout no longer describes a trap that yields a wrong number. It says what $\mathbf{G}$ measures on a subset (drift, a well-defined quantity) and closes with "this book's choice of lens for its diversity budget, not a demonstrated incapacity"; its title is "... what the book chooses". That is a design decision of the book. The round-1 editor's "warning is right" judged the old text ("The root cause is the implicit base population"). The title is unchanged.

### Text (section 5)
- Acronym: IBD is used at l.659 and l.668 ("IBD-based") and was never expanded in the chapter. Now "identity by descent (IBD)" at its first mention in words (l.9).
- Spelling: the book's majority form is British (`centred` 49, `centring` 23 across `book/*.qmd`), and this chapter used both. Normalised the five US forms in prose: l.94 "centred matrix", l.116 "Centring on", l.160 "what centring means", l.317 "No centring", l.727 "a centred matrix". The label `tbl-era-centering-vs-structure` (l.582) is a cross-reference id in 05 and is left as it is.

No number, chunk code (beyond the one header name), claim or callout title changed.

## 2. Findings passed on

### For quant-writer
- **01-E7** `01-coancestry.qmd:483` -- the Balding-Nichols model is named and used (expectation of $H_o$, $p^*_k$) without a citation in this chapter; `references.bib:1856` has `balding1995`. Add `[@balding1995]` at first use, or confirm that the pointer to @eq-balding-nichols in @sec-simulating-crosses is meant to carry the attribution.
- **01-E8** `01-coancestry.qmd:666` -- "GCTA" appears inside a quotation from @meuwissen2020 and is not expanded anywhere in the chapter. The quote cannot be edited. Add a gloss outside it (e.g. "GCTA, the genome-wide complex trait analysis software") or a bracketed expansion.
- **01-E9** `01-coancestry.qmd:319` -- "as the paragraph "What the scale of $\mathbf{f}$ is" below states" is still a positional pointer, although it now names the paragraph (01-E1 of round 1; 01-E5 promotion was contested and is not reopened). It is acceptable as it stands. This is noted only so that a later restructuring of the paragraph knows the pointer is there.
- **01-E10** `01-coancestry.qmd:327-328` -- $\bar f$ is used for the *genealogical* coancestry in the Caballero-Toro relation $1 - \bar f_m = (1-\sum p^2)(1-\bar f)$. In `90-notation.qmd` (partition table and l.109) $\bar f$ is the mean coancestry over all pairs. The meaning is local and stated in the sentence, but the symbol clashes. Consider $f_{\text{ped}}$ / $f_{\text{mol}}$, or say explicitly that these are the source's symbols.

### For quant-Rwrite (chunk code, outside my remit)
- **01-E11** `01-coancestry.qmd:148, 173, 236, 388, 424, 468, 642` -- every Quantity/Value table prints raw R identifiers as row labels (`sum_G`, `theta_S_on_G`, `min_Ns_subsets`, `offdiag_maf_gt_30`, `one_minus_fL_AB`, ...) in plain text. The prose cites several of them in code font (`sum_G`, `Ns_on_G`, `min_G`, `heterozygous_fraction`), so in the table they should either be wrapped in backticks (code font, matching the prose) or replaced by typeset labels ($\sum G_{ij}$, $\theta_S$ on $\mathbf{G}$, ...) with the prose updated to match. Low priority: it is legible, but it is not what a monograph typesets.
- **01-E12** `01-coancestry.qmd:703` -- `tbl-matrix-roles`, column Matrix, writes "`G` (VanRaden)" and "`f` (molecular coancestry)" in code font, while the caption and prose use $\mathbf{G}$, $\mathbf{f}$. Use `"$\\mathbf{G}$ (VanRaden)"` and `"$\\mathbf{f}$ (molecular coancestry)"`. The table is five columns of wrapped text; check it at Typst width when the part closes and the chapter is rendered.
- **01-E13** `01-coancestry.qmd:142-150` -- `tbl-g-sums` formats with `format(digits = 4)`, not `fmt()`. This is a justified exception (recorded in round-1 editor-response: `fmt()` would round the residue `sum_G` to 0 and print `Ns_on_G` at a meaningless magnitude), and the caption says "four significant digits". Recorded so that no one "fixes" it to `fmt()`. No action.

### For the notation appendix (owner 90, carried over)
- **01-E14** `90-notation.qmd` -- symbols of this chapter still absent from the notation tables (01-E4 of round 1, still owed): $GD_S$ (only $GD$), $\overline{G}_{ii}$, $\mathbf{1}_S$, $p_{S,k}$, $p_{b,k}$ / $q_{b,k}$, $\bar f^{L}_{AB}$. New in this round: $\epsilon$ for the machine epsilon (`01:728-729`), whereas `90:268/278` reserves $\varepsilon$ for the ridge of a relationship matrix. Either add a row distinguishing the two or rename one. $p^{*}_k$ and $F_{BN}$ are present.

## 3. Orphaned figure files
None. The chapter has no plot chunks and no static images. `docs/01-coancestry_files/` does not exist, and `book/_freeze/01-coancestry/` holds only `execute-results/`. The new `{#sec-f-diagonal}` id renames no chunk.
