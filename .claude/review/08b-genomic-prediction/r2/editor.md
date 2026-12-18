# Editor report: 08b-genomic-prediction, round 2 (form pass)

File edited: `book/08b-genomic-prediction.qmd` only. No render, no commit, no chunk code changed.
Method: full read of the qmd against `_common.R`, `_quarto.yml`, `_rules.scss`, `90-notation.qmd`; all `@sec-/@eq-/@tbl-` anchors and `@key` citations resolved by grep (all exist, except the one noted in 08b-E1); figure `fig-genpred-accuracy` inspected in `_freeze/.../figure-html/` (stale, Nov 15, still the same plot). HTML/Typst widths judged from source only.

## 1. Edits applied

### Figures
- `fig-genpred-accuracy` caption: now says what is plotted (correlation of predicted and true genetic value over candidates), the split size (375 training / 250 candidates, 2000 markers), `R2 = 0.5` for BayesA/BayesB, that circles are splits beyond the whiskers (one is visible in the figure), and that the vertical axis does not start at zero.
- `fig-genpred-selection`: label, caption, alt, citation-before-figure all conform; unchanged.

### Tables
All 15 table chunks have `tbl-` labels and `tbl-cap`, and every one is cited before it appears (the only exception, `tbl-genpred-r2match`, fixed below).
- `tbl-genpred-r2match`: first citation was after the table; now cited from limit (iii) of the sweep section ("(below)" -> "(@tbl-genpred-r2match)"). Caption now explains the four headers all called `se`, the `A`/`B` abbreviations, and "one row per architecture"; "(the sweep above)" -> "(the sweep of @tbl-genpred-paired)".
- `tbl-genpred-cv-blocks`: `col.names` added (`CV0 mean`, `CV0 se`, `CV0 mean / se`, `CV0 share <= 0`; the bare `mean`/`se` columns were ambiguous next to the `CV2`/`CV1` block means); caption rewritten to the column order and the new names; "block 1 is the table above" -> "block 1 is @tbl-genpred-cv". Only print headers change, the `bl` object and all inline `bl[, "mean"]` etc. are untouched.
- `tbl-genpred-paired` caption: added "BayesA and BayesB are fitted at `R2 = 0.5` in every cell, GBLUP is given the true $h^2$ of the cell" (text already states it, section opening limit (iii)).
- `tbl-genpred-seeds` caption: "(used in the last section)" -> "(used in @tbl-genpred-errstructure)".
- `tbl-genpred-chain-splits` caption: states that `min cor` is not defined for `pi_hat` (shown as NA).

### Equations
- Labelled (they were central or cited but unlabelled): `eq-genpred-joint` (joint density; "the two stationarity conditions" now "of @eq-genpred-joint"), `eq-genpred-g1` (G1 = 0; cited in "G is therefore singular (@eq-genpred-g1)"), `eq-genpred-prior-ridge-a` and `eq-genpred-prior-b` (the two prior displays; cited in the "limit of the priors" sentence and in "the quantities the priors ... are about").
- Daetwyler's $\lambda = n_P/n_G$ collided with the variance ratio $\lambda$ of @eq-genpred-mme in the same section: now "their $\lambda = n_P / n_G$ (not the variance ratio of @eq-genpred-mme)".

### Callouts
- Two callouts (`callout-warning` "Report which parents the training set had seen", `callout-note` "What this chapter still does not model"): types, titles and sentence case conform. No `callout-caution`. No change.

### Text
- Headings: all sentence case; no change.
- Acronym: PSD defined at first use ("positive semi-definite (PSD)"). Others (GBLUP, BLUP, GLS, GEBV, QTL, SCA, GCA, REML, OCS, CV0/1/2) already defined before first use.
- Cross-references replacing positional words (exact wording changed, listed in section 2): "the notation appendix" x4 -> @sec-notation; "below"/"above"/"last section"/"previous section"/"follow this table" -> @sec-, @tbl- or @eq- targets (11 places).
- Citations: all in Quarto syntax; no hand-typed "(Author, Year)" in reader-facing text.

## 2. Exact prose and caption wording changed (for the quant-advice diff check)

Old -> new (qmd line numbers are post-edit, approximate).

1. L159: `"which model wins" below.` -> `"which model wins" (@sec-genpred-sweep).`
2. L132: `the Matrices table of the notation appendix` -> `the Matrices table of @sec-notation`
3. L226: `as in the notation appendix)` -> `as in @sec-notation)`
4. L232-237: `and the two stationarity conditions, multiplied through` -> `and the two stationarity conditions of @eq-genpred-joint, multiplied through`; label `{#eq-genpred-joint}` added to the display above.
5. L290-297: `positive semi-definite, and a quadratic form of a PSD` -> `positive semi-definite (PSD), and a quadratic form of a PSD`; label `{#eq-genpred-g1}` on `G1 = 0`; `G is therefore singular whatever` -> `G is therefore singular (@eq-genpred-g1) whatever`.
6. L301: `its rank bound is also different, see below.)` -> `its rank bound is also different, as stated after @eq-genpred-rank.)`
7. tbl-genpred-seeds caption: `(used in the last section)` -> `(used in @tbl-genpred-errstructure)`.
8. L524: `(the notation appendix lists both)` -> `(@sec-notation lists both)`
9. L529: `the CV2 row below draws` -> `the CV2 row of @tbl-genpred-cv draws`
10. L594: `beside the block above` -> `beside the block of @tbl-genpred-cv`
11. tbl-genpred-cv-blocks caption: `block 1 is the table above (seeds 1 to 20) ... \`mean\`, \`se\`: ...; \`mean / se\` their ratio; \`share <= 0\`: ...; \`CV2\`, \`CV1\`: block means of the other two rows.` -> `block 1 is @tbl-genpred-cv (seeds 1 to 20) ... \`CV2\`, \`CV1\`: block means of the accuracy of the other two schemes; \`CV0 mean\`, \`CV0 se\`: ...; \`CV0 mean / se\` their ratio; \`CV0 share <= 0\`: ...` (same definitions, reordered to match the columns). Plus the `col.names` argument.
12. L631: `(the point made for the reliability above)` -> `(the point made in @sec-genpred-reliability)`
13. L646: `the model's own reliability, below, registers it` -> `the model's own reliability (its implied accuracy, @tbl-genpred-cv) registers it`
14. L682-683: `with $\lambda = n_P / n_G$, the ratio of` -> `with their $\lambda = n_P / n_G$ (not the variance ratio of @eq-genpred-mme), the ratio of`
15. L696-699: `the formula gives the value in the first column below; taking n as the number of training records gives the last. Measured CV0 accuracy over 30 draws at each of three numbers of held-out lines k per pool (@tbl-genpred-daetwyler):` -> `the formula gives the column \`formula, n = lines\` of @tbl-genpred-daetwyler; taking n as the number of training records gives the column \`formula, n = records\`. The table sets both against the measured CV0 accuracy over 30 draws at each of three numbers of held-out lines k per pool:` (the table is no longer cited in that sentence's tail but is cited just before it and again after it).
16. L777: `as a limit of the priors written below, not by a cited result` -> `as a limit of the priors of @eq-genpred-prior-ridge-a and @eq-genpred-prior-b, not by a cited result`; labels added to the two prior displays.
17. L799: `the hybrid dosage matrix of the notation appendix` -> `... of @sec-notation`
18. L872: `the quantities the priors above are about` -> `the quantities the priors of @eq-genpred-prior-ridge-a and @eq-genpred-prior-b are about`
19. L875: `the cached sweep below uses` -> `the cached sweep of @sec-genpred-sweep uses`
20. L983: `the $\pi$ sweep below is consistent with` -> `the $\pi$ sweep (@sec-genpred-pi) is consistent with`
21. L987: `@tbl-genpred-paired below gives BayesB` -> `@tbl-genpred-paired gives BayesB`
22. L1088: `a second sweep over 20 draws of the founders is read after it;` -> `... is read after it (@tbl-genpred-founders);`
23. L1096: `refitted with \`R2 = 0.2\` (below)` -> `refitted with \`R2 = 0.2\` (@tbl-genpred-r2match)`
24. tbl-genpred-paired caption: appended `BayesA and BayesB are fitted at \`R2 = 0.5\` in every cell, GBLUP is given the true $h^2$ of the cell.`
25. fig-genpred-accuracy caption: see section 1 (added correlation definition, split size, `R2 = 0.5`, circles, axis note).
26. tbl-genpred-r2match caption: `(the sweep above)` -> `(the sweep of @tbl-genpred-paired)`; `Mean paired difference from GBLUP and its naive standard error over the 15 splits of one $g$.` -> `One row per architecture; \`A\` and \`B\` are BayesA and BayesB, and each column of a mean paired difference from GBLUP is followed by \`se\`, its naive standard error over the 15 splits of one $g$.`
27. L1208: `the negative sign read above came mostly` -> `the negative sign read from @tbl-genpred-paired came mostly`
28. L1248: `of the 15 splits of one draw above.` -> `of the 15 splits of one draw (@tbl-genpred-paired).`
29. L1298: `(as in the previous section)` -> `(as in @sec-genpred-sweep)`
30. L1349: `convergence summaries follow this table.` -> `convergence summaries follow (@tbl-genpred-chain-splits, @tbl-genpred-chain-long).`
31. L1362: `and the sweep above remains the route used.` -> `and the sweep of @sec-genpred-sweep remains the route used.`
32. tbl-genpred-chain-splits caption: appended `(not defined for \`pi_hat\`, shown as NA)` after the `min cor` definition.

No number, claim or code (other than the `col.names` argument of item 11) was changed.

## 3. Findings passed on

- **08b-E1** `book/08b-genomic-prediction.qmd:1135` (caption of `tbl-genpred-paired-values`) and the code comment at ~1145. The corrected $t$ (variance factor $1/n + n_{test}/n_{train}$) is a published correction, named only in a code comment ("not cited in the text, no bib entry"); `references.bib` has no Nadeau-Bengio entry (grep: 0). Needs a bib entry (refcheck) and `[@...]` in the caption or in the paragraph at L1087-1088. Same item as 08b-M34. Owner: quant-writer.
- **08b-E2** Table widths at Typst A4 (6.5 in text width), not checkable without a render; judged from column counts and header lengths. `tbl-genpred-founders` has 9 columns (arch, h2, GBLUP, `A - GBLUP`, `t A`, `n > 0 A`, `B - GBLUP`, `t B`, `n > 0 B`), `tbl-genpred-r2match` 9 columns with headers such as `A, R2 = 0.5`, `tbl-genpred-paired` 8. All three are at risk of overflow or very small type. Suggest transposing or splitting by method (A | B). The HTML is unaffected. Owner: quant-writer (layout change); check in the PDF after the next render.
- **08b-E3** Raw console output as results, not tables: `genpred-bayes-fit` (`c(BayesA, BayesB)` accuracy on one split), `genpred-oligo` (`round(share, 3)`), `genpred-oligo-fit` (d and vb values), `genpred-reliability`, `genpred-gblup` (`cat(...)`), `genpred-gibbs-ridge`, `genpred-identity`, `genpred-handoff` (`head(s1$hybrids)`). The verification ones (oracle deviations) are legitimately console checks; the three that carry findings quoted in prose (`genpred-reliability`, `genpred-oligo-fit`, `genpred-bayes-fit`) could be `#| output: false` with the numbers already inline, or a small `tbl-`. Changing this alters chunk code/options beyond my remit. Owner: quant-writer / quant-Rwrite.
- **08b-E4** `fig-genpred-accuracy` chunk (L1114-1131): group labels are `oligogenic\nh2=0.2` (plain `h2`, not $h^2$) and the y label is `accuracy (candidates)` without saying it is a correlation (the caption now does). Axis-label code is outside my remit. Owner: quant-Rwrite (cosmetic). Legend (bottom right) sits in empty space, nothing hidden; labels do not overlap at 6.5 in.
- **08b-E5** Symbols used in this chapter and absent from `90-notation.qmd`: $\mathbf{y}$ and $\mathbf{e}$ (phenotype and residual vectors; `y`, `e` only as code), $\mathbf{1}$, $L_t$ (number of training lines), the subscript $t$ in $\mathbf{G}_{tt}$, $\mathbf{G}_{\cdot t}$, $\mathbf{Z}_t$, $\hat\pi$, and Daetwyler's $n_P$, $n_G$ (the chapter says $M_e$ is its own symbol but not these). Present and consistent: $\mathbf{u}, \hat{\mathbf{u}}, \boldsymbol\beta, \sigma^2_u, \sigma^2_e, \lambda, h^2, r_i^2, \mathrm{PEV}_i, \pi, \nu, S, M_e, \sigma^2_\beta, \sigma^2_k, \lambda_\beta, \mu, \mathbf{V}, \mathbf{G}^*, \mathbf{W}, \mathbf{Z}, \mathbf{M}^H$, $w_G$. The $\mathbf{g}$ clash with the notation chapter's trait vector is already declared in the text (L259-261). Owner: 90-notation iteration.
- **08b-E6** Very long captions: `tbl-genpred-seeds` (~600 characters), `tbl-genpred-paired-values` (~800 characters, contains a formula and a methodological caveat). They render in Typst but run to 6-8 lines. Consider moving the caveat ("both are a scale ... not a test") into the paragraph at L1154-1163. Content move: owner quant-writer.
- **08b-E7** Residual positional wording left on purpose because the target is in the same paragraph or the next chunk: "the chunk below" (L379, L452), "the next paragraphs show" (L647), "declared above" (L1183), "the last paragraph of this section" (L1459). Code comments `# used in the last section` (L476) and the Nadeau-Bengio comment (L1145) are chunk code and untouched.
- **08b-E8** Minor, no action needed unless the book decides otherwise: `tbl-genpred-rank` passes an integer matrix to `kable` without `fmt()` (harmless); `%` is written without a space ("40%", "5%") throughout, as elsewhere in the book.

## 4. Orphaned or stale figure files

- No chunk label was added, renamed or removed, so the edits orphan nothing. Labels `fig-genpred-selection`, `fig-genpred-accuracy` unchanged.
- Freeze for this chapter is stale (all `book/_freeze/08b-genomic-prediction/` files date from Nov 15, before the new tables); any edit to the qmd forces re-execution (~3 min with the new Gibbs chunks) and the `html.json` and `typ.json` will change. `book/downloads/08b-genomic-prediction.R` must be regenerated with `make_downloads.R`.
- macOS " 2" duplicates in this chapter still tracked (owed `git rm`, same as verdict item R3): `book/_freeze/08b-genomic-prediction/execute-results/html 2.json`, `.../typ 2.json`, `.../figure-html/fig-genpred-accuracy-1 2.png`, `.../figure-typst/fig-genpred-selection-1 2.svg`; and their counterparts in `docs/08b-genomic-prediction_files/` and `book/downloads`/`docs/downloads` (" 2.R"). Not touched.
