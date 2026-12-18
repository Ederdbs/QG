# Verdict: 08b-genomic-prediction, round 2, iteration 3 (form-diff check)

Scope: `book/08b-genomic-prediction.qmd` (1614 lines) against `editor.md` section 2 (32 items) and section 3 (08b-E1..E8). Content approved at it2 (`it2-verdict.md`); only what the editor changed is judged here. Nothing was edited.

VERDICT: APPROVED

## The 32 wording changes

Each item was located in the current file (grep of every `@sec-/@eq-/@tbl-` target plus a read of the changed blocks: L290-330, 590-612, 685-730, 806-818, 1100-1135, 1186-1215, 1244-1252, 1374-1408). Result: all 32 are present as the editor lists them, and none changes a claim, a number, a scope or a hedge that it2 approved.

- Items 1-3, 8, 17 (positional pointer or "notation appendix" -> `@sec-genpred-sweep` / `@sec-notation`): pure pointers; the targets are the sections the old words meant.
- Items 4, 5, 16, 18 (new equation labels `eq-genpred-joint`, `eq-genpred-g1`, `eq-genpred-prior-ridge-a`, `eq-genpred-prior-b`): the label sits on the display it names; no equation text changed; every citation points at the equation it describes (stationarity conditions of the joint density; `G1 = 0`; the two prior displays). The "(PSD)" definition adds no claim.
- Item 6 ("as stated after @eq-genpred-rank"): the text after the equation (L317-326) does state the G_0.5 case (rank of f, bound L - 1) that it2 closed under D12. Same content as before.
- Items 7, 9, 10, 12, 13, 19-23, 27-31 (positional words -> `@tbl-`/`@sec-` targets): the cited table or section holds the thing the sentence refers to (e.g. the implied-accuracy column is in `tbl-genpred-cv`, the `t` and `n > 0` columns in `tbl-genpred-founders`, the R2 = 0.2 refit in `tbl-genpred-r2match`). The M33 sentences ("the negative sign ... came mostly from the mismatch", "holds across populations") are word for word as at it2; the editor did not touch them, so M33 stays as it was and does not widen.
- Item 11 and the `col.names` change in `tbl-genpred-cv-blocks`: the data frame has 7 columns (block, CV2, CV1, mean, se, mean / se, share <= 0) and `col.names` has 7 entries in that order; `bl` and the inline `bl[, "mean"]`, `bl[, "share <= 0"]` are untouched, so the numbers in the prose still read the same objects; the caption definitions agree with the new headers and with the six block values approved at it2.
- Item 14 (Daetwyler's lambda vs the variance ratio): a disambiguation of a symbol, the formula `n_P / n_G` unchanged; `@eq-genpred-mme` exists and is the variance-ratio lambda.
- Item 15: the column names quoted (`formula, n = lines`, `formula, n = records`) are exactly those of the table's `col.names`; the "consistent with, does not confirm" hedge below it is intact.
- Items 24, 25, 26, 32 (captions): `R2 = 0.5` for BayesA/B with GBLUP given the true h2 repeats limit (iii) approved at it2 (D16); 375/250, 2000 markers and 15 splits agree with the asserted values and the CSV; the figure caption's shade order equals the `shade` vector and legend; "axis does not start at zero" holds (smallest accuracy in `genomic_prediction_accuracy.csv` is 0.676); `min cor` is `NA` for `pi_hat` in the chunk (`c(NA, ...)`), as the caption now says; the `tbl-genpred-r2match` header explanation matches the nine columns of the chunk.

Mechanical checks (script over `book/*.qmd`): every `@sec-`, `@eq-`, `@tbl-`, `@fig-` target used in the chapter has a definition (0 missing); no label is defined twice in the chapter; every `tbl-`/`fig-` is cited before its definition. No change of chunk code beyond `col.names`.

## Passed-on items 08b-E1..E8

- **E1** (Nadeau-Bengio, = my M34): does not block. Non-disqualifying attribution item, same ruling as it2: the corrected t is presented as a scale, not a test, the formula is written out and its arithmetic checked (15 x (1/15 + 250/375) = 11). It remains open as M34 and is owed as a bib entry (refcheck) plus a `[@...]` in the caption or paragraph (writer). `references.bib` still has no Nadeau-Bengio entry (grep: 0 hits).
- **E2** (Typst widths of 8-9 column tables): does not block. Layout, not content, and it cannot break the render (tables overflow or shrink, they do not fail). Unverified without a PDF render; check in the PDF after the next render. Owner: editor/writer.
- **E3** (raw console output as results): does not block. Form of results display, owned by editor; the numbers are the ones already in the prose and were checked at it2 (asserts passed in the it2 knit). Owner: writer/Rwrite.
- **E4** (`fig-genpred-accuracy` axis labels `h2=`, `accuracy (candidates)`): does not block. Cosmetic; the caption now states what the vertical axis is. Owner: Rwrite (figure code).
- **E5** (symbols y, e, 1, L_t, t-subscripts, pi-hat, n_P, n_G absent from `90-notation.qmd`): does not block this chapter. The symbols are defined where used in 08b (model at L222, L_t at L322, n_P/n_G at L685-688). The gap is in 90; owed to the 90 iteration (continuity/it2 M31 already owes the 90 rows).
- **E6** (very long captions): does not block; form. Caption content that carries a methodological caveat is correct as written; moving it is the writer's choice.
- **E7** (residual "below"/"above" kept on purpose, same paragraph or next chunk): does not block; none of them points across a section.
- **E8** (`kable` on an integer matrix without `fmt()`; "40%" spacing): does not block; harmless.

Count of non-disqualifying observations that are mine: M33 and M34 (two). E2-E4, E6-E8 are form items owned by quant-editor and out of my scope; E5 belongs to another file. The count stays below three.

## Disqualifying failures

None introduced by the form pass.

## Not verified

- Typst/HTML appearance of the new tables and equation labels (no render run here). A render defect is not expected from the source (labels unique, targets exist, `col.names` length matches), but it was not seen.
- Nadeau and Bengio (2003) as the source of the factor (as at it2; M34).

## Housekeeping still owed (not a content finding, not part of the verdict)

- `book/_freeze/08b-genomic-prediction/`, `docs/08b-genomic-prediction.html` and `book/downloads/08b-genomic-prediction.R` are stale against this qmd (the editor reports the same); run `make_downloads.R` and a full render before the commit.
- R3: tracked " 2" duplicates for 08b still need `git rm`.

IDs still to fix: none disqualifying. Open, non-disqualifying: 08b-M33 (writer), 08b-M34 = 08b-E1 (bib entry by refcheck, citation by writer). E2, E4, E5 owed to the PDF check, Rwrite and the 90 iteration respectively.

APPROVED
