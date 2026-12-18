# Writer response: 02b round 2, after the form pass

Branch review-round2, uncommitted. Line numbers are of the files after these edits.
No chunk code, number, seed or assertion changed; one chunk (`response-recoding`) moved.

| ID | Status | Evidence |
|---|---|---|
| 02b-M18 / 02b-E11 | fixed | `02b:631` "a statement about equal effects, not about the `gv` above"; `02b:712` "As a proxy for the variance among hybrids, gene diversity is incomplete in two further ways." |
| 02b-E12 | fixed | `response-recoding`, its lead-in (rewritten) and its result moved after the callout (`02b:753-773`); "as the next box sets out" replaced by `(@eq-response-ld)`. |
| 02b-E13 | fixed | Expected-gain paragraph with `@eq-response-expected-gain` moved ahead of the sentence citing `@tbl-response-restricted` (`02b:1065-1079`); opening sentence adapted to the new position ("need not be" for Smith-Hazel, since the value is shown only afterwards). |
| 02b-E14 | fixed | `02b:119` "the cited textbook was not available to check one". |
| 02b-E15 | not applied | Optional. Chunks carry no number. |
| 02b-E16, E17, E18 | deferred | `book/90-notation.qmd`, to its own review. |
| Owed 02 (`it3-verdict.md`) | fixed | `02:1516-1530`: "only if effect sizes are unrelated ..." replaced by the sufficient, not necessary, condition of `02b:600-607` and index item 3 (effects fixed; not tested), with additive and complete-factorial conditions; "which @sec-response makes precise" (said of response) now says the derivation concerns genic variance, not response. `02:1118-1120`: same two conditions added, and "weighted locus by locus by squared effect". |
| Owed index item 2 | fixed | `index.qmd:97` "in expectation". Item with the 11c-D16 wording untouched. |

Checks: `knitr::purl` + `Rscript` and `knitr::knit` of 02 and 02b against the installed
`hybdiv` (229 functions of `R/` identical in formals and body to the installed ones), in
scratch: exit 0, no Error/Warning block. `Rscript book/scripts/make_downloads.R`: exit 0, by
checksum only `downloads/02-subdivided.R` and `downloads/02b-response.R` changed; both run
in an empty directory. Not done: Quarto render, `_freeze`, `docs/` (part close).

## Post-it4 fixes (`it4-verdict.md`)

| ID | Status | Evidence |
|---|---|---|
| 02-D13 | fixed | `02:1529-1531`: "@sec-limits is where it is pushed until it breaks" replaced by "@sec-limits measures, against a random-selection control, the covariance between loci that selection builds" (`11c:33-37`, `463-474`; agrees with `02b` on 11c). |
| 02b-M19 | fixed | Paragraph "Constraining a group coancestry while maximising gain", text unchanged, moved ahead of the head "Restricted selection indices" (`02b:1024-1042`). The restricted-index block, its table, check and "Four differences" now stand under their own head; `@eq-response-expected-gain` is still defined before its first use (02b-E13). |

Checks: `Rscript book/scripts/make_downloads.R` from the repo root: exit 0; by checksum only
`downloads/02-subdivided.R` and `downloads/02b-response.R` changed; both parse. Prose only,
no chunk changed. Not done: Quarto render, `_freeze`, `docs/` (part close).
