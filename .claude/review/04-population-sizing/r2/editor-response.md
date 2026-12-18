# 04-population-sizing -- round 2, response to editor.md (writer rows)

| ID | Status | Change |
|---|---|---|
| 04-E6 | fixed | l.451 inline junction difference wrapped: `r fmt((...) / Lm, 2)`. Value unchanged (0.5, asserted at l.446). |
| 04-E7 | fixed | Callout "On the equivalent N" given id `{#wrn-sizing-neq .callout-warning}`; `tbl-sizing-ssd-grid` caption now says "in @wrn-sizing-neq" instead of "the callout that closes @sec-sizing-working". |
| 04-E8 | fixed | Caption of `tbl-sizing-verify-distortion` now names the printed headers (P2P2_exact, H_exact, P2P2_sim, H_sim, P2P2_se, H_se, z_P2P2, z_H). Chunk and `col.names` untouched: the headers are unambiguous, only the caption was out of step. |

`book/data/*.csv` untouched. `make_downloads.R` re-run. E1-E5 left to the programmer. Not rendered; `_freeze` for the chapter will re-execute at the next render.

## Programmer rows (04-E1 to 04-E5)

Verified in a scratch single-chapter project (copy of `book/`, chapter + index only, HTML and Typst/A4, 0 render errors, chunks execute in ~44 s). No number, seed or claim changed; `book/data/*.csv` md5 identical before/after; `make_downloads.R` re-run.

| ID | Status | Change |
|---|---|---|
| 04-E1 | fixed | `fig-sizing-multilocus`: legend moved from `bottomright` to `legend(x = max(mlr$N), y = 0.85, xjust = 1, yjust = 1, ...)`, the empty band between the k = 5 and k = 8 closed-form curves. Checked in the scratch PNG: no overlap with the k = 8 / k = 10 curves. |
| 04-E2 | fixed | `tbl-sizing-working-numbers`: header "Generation" kept; the cause was the pipe-table width (dashes proportional to cell length). Added `#\| tbl-colwidths: [15, 29, 56]`; Typst now prints "Generation" on one line. |
| 04-E3 | fixed | `tbl-sizing-bulk-control` (11 columns): headers overlapped in Typst. Underscored identifiers replaced by `col.names` with spaces (N, Pops, D SSD, D bulk0, SE bulk0, D bulk6, Lowest cached other, z below other, Resampling share, Selection share, Below others), caption renamed to match, `tbl-colwidths: [4, 7, 7, 8, 8, 8, 10, 11, 14, 12, 11]`. Same 11 columns, same values; no split needed. `tbl-sizing-saturation` (6 columns): `tbl-colwidths: [17, 16, 25, 11, 13, 18]`, header overlap gone. |
| 04-E4 | fixed | `tbl-sizing-saturation`: "Value at largest N" -> `paste0("Value at N = ", Nmax)` (= 390, computed); "2-s.e. bracket" -> "Bracket (2 s.e.)" (it overlapped its neighbour); both via `col.names`, prose at the column definitions updated (inline `r Nmax`). `tbl-sizing-working-numbers`: "Plants" -> "Size needed". |
| 04-E5 | fixed | `tbl-sizing-expected-junctions`: row names moved to a first column headed "Scheme" (`data.frame(rownames(ej), fmt(ej, 2), row.names = NULL)` inside `kable()`; `ej` itself unchanged, the `stopifnot` still uses it). `tbl-sizing-f4-identities` has no row-name column (checked in the Typst render), nothing to name. |

Also checked: `@wrn-sizing-neq` (caption of `tbl-sizing-ssd-grid`) resolves in HTML (`href="#wrn-sizing-neq"`, "Warning 1.1") and in Typst; no "Unable to resolve crossref @wrn" in either log. The remaining unresolved crossrefs in the scratch log are other chapters (absent from the scratch project). No chunk label added or renamed, so no orphaned figures.
