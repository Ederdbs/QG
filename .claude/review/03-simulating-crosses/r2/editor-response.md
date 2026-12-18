# 03-simulating-crosses -- writer response, round 2 (after the form pass)

Chapter md5 `dfa3016f71c435d44f539d5fca39950d` -> `27ccaa08017a880353f08596eaec6400`. Prose only, no chunk or inline R changed; chapter not re-knitted. Branch `review-round2`, uncommitted.
Also touched (reflow only): `book/00-hybrid-programme.qmd` (md5 `2140d649f8250bea28f1410b232d5580`), `book/01-coancestry.qmd` (md5 `e4c8684697b39c6d8fdcb9d60b8a9cfd`).
`Rscript book/scripts/make_downloads.R` run from the repo root. No render; `docs/` and freeze stale.

| ID | Status | What changed / evidence |
|---|---|---|
| 03-M30 | fixed | @sec-sim-divergence: the claim about @sec-heterosis is restricted to @eq-het-expected and @sec-heterosis-identity (line frequencies, `05b:276-283`, `05b:304`, `05b:357`); added that @sec-heterosis-flat writes $p_A$, $p_B$ for the Balding-Nichols draws and $\hat p_A$, $\hat p_B$ for the line frequencies (`05b:757-769`, `05b:822-823`). The double use of the symbol stays in 05b. |
| 03-E10 | fixed | $\bar p = (p_{Ak} + p_{Bk})/2$, mean of the two pool frequencies at marker $k$, defined at first use; with sampled lines formed in the same way from the sample frequencies (as `05b:822-823`; $\bar p_k$ of 90). |
| 03-E11 | fixed | Four paragraph breaks at the places the editor listed ("The Beta of ...", "Take instead ...", "Over the draw ...", "Whether $GD_{BS}$ ..."); no wording change from the breaks. |
| 03-E16 (00, 01) | fixed | Line reflow only, no word changed: the @ref no longer begins a line (`00:857-858`, `01:315-316`). `quarto pandoc` (3.10) on the prose with code chunks stripped: `class="example"` count 1 -> 0 in 00 and in 01, 0 in 03; the "before" count is obtained by undoing the reflow in a pipe. Parsing the raw qmd is not a valid check (it reports 0 for the defective 01), hence the stripping. `docs/` still shows the defect until the batch render. |
| 03-E12, E17; E16 in 04f, 04g, 07 | not addressed | Belong to later chapters. |
| 03-E13, E14, E15 | not addressed | quant-Rwrite. |

## quant-Rwrite: chunk fixes (E13, E14)

Chapter md5 `27ccaa08017a880353f08596eaec6400` -> `b8021dfec7cefdc3d7324e3cd67383f2`. Single-file scratch render (HTML and Typst, working-tree package) of both versions: all chunks execute; the rendered text differs only in the echoed source lines and the table strings below, no number changed. `Rscript book/scripts/make_downloads.R` run (only the 03 download changed). No book render; `docs/` and freeze stale.

| ID | Status | What changed / evidence |
|---|---|---|
| 03-E13 | fixed | `num()` replaces "-" by `"−"` (source stays ASCII); comment updated. No current `num()` call receives a negative value, so tested apart: `num(-0.1323)` identical to `"−0.1323"` and printed as a minus in HTML and Typst. The `$`r sprintf(...)`$` workaround for the two negative changes is left; it renders as -0.1323 and -0.0649 with a math minus. |
| 03-E14 | fixed | `tbl-divergence-trade` cells in math ($GD_{WS}$ etc., rendered in both formats); `tbl-trait-cor` header `target_R` -> `target`; `tbl-ctx-stored` header `n_values` -> `number of values` (`check.names = FALSE`); `tbl-stage1-contract` cell "coancestry between lines". |
| 03-E15 | not addressed | Optional. |
