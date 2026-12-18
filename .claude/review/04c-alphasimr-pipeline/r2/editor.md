# 04c-alphasimr-pipeline -- round 2, editor (form pass)

File: `book/04c-alphasimr-pipeline.qmd` (content fixes of this round kept; only form edited).
Checked with a single-chapter scratch render (HTML and Typst, A4; scratchpad `ed04c/proj`, not in the repo). The Typst PDF of the scratch compiled (47 pp for the chapter plus cover); all 24 tables and the figure fit the page width; subtables print as "Table 2.22a/b". No chunk label was added, renamed or removed.

## 1. Edits applied

### Section 5 (text, cross-references): positional pointers
"above / below / the next paragraph / the open question above / just given / step 6" replaced by a labelled reference or a neutral wording (about 40 places; `grep -nE '\b(above|below)\b'` now returns only comparatives such as "sits above the homozygote midpoint" and code comments).
- Pointers to tables now use `@tbl-`: `@tbl-alphasimr-engines` (open question of runMacs repeatability), `@tbl-alphasimr-varcomp` (varD/genicVarD, inbred panel, the `1e-10` assertion), `@tbl-alphasimr-hw` (genicVarA identity), `@tbl-alphasimr-gca` (sigma^2_SCA), `@tbl-alphasimr-jensen`, `@tbl-alphasimr-index`, `@tbl-alphasimr-paired`, `@tbl-alphasimr-founders`.
- Two subsection anchors added so that "the next subsection" and "the loop above" could become references: `### How many testers, how many locations {#sec-alphasimr-testers}` and `### The trajectory across cycles, replicated, against a paired control {#sec-alphasimr-trajectory}`. Both resolve in the scratch Typst build.
- "the chunk above"/"the `bv()` assertion above" now name the chunk (`alphasimr-varA-LE`) or its table.
- "the Multiplicity paragraph" replaces "stated above / declared above / multiplicity above" (three places in the Step 8 verdict text).
- Inline-R verdict string for the per-site mean (was "the per-site mean above", both branches): now names the quantity ("the per-site mean at the sites not fixed for opposite alleles"). Only the text inside the two string literals changed.
- "step 6" (lower case, meaning list item 6 of the cycle list, easily read as Step 6) -> "item 6 of this list" (two places).
- "Steps 1 to 7 were one operation at a time" replaces "Everything above ..."; "Everything in Step 8 is computed from them" replaces "Everything below ...".
- "quantitative trait loci (QTL)" was expanded twice (Step 1 and Step 2); the second expansion dropped.

### Sections 1-4 (figures, tables, equations, callouts): no change needed
- All 24 tables carry `#| label: tbl-...` and `tbl-cap` (static or `!expr`); all are cited before the chunk. The one figure (`fig-alphasimr-cycles`) has label, caption that stands alone (what, units, 48 draws, bars = s.d., scale, source), `fig-alt`, book palette (A blue, B amber), legend placed under the axis, readable at 6.5 x 5 in.
- All 8 display equations are labelled `#eq-alphasimr-*` and cited by `@eq-`.
- `\!` and `\\,` do not occur anywhere in the chapter. `\;` and `\,` occur only inside the 7 labelled `$$` equations; the Typst compile renders them as `#h(0em) = #h(0em)` and `thin` (correct). The `\;` seen after `#ref(...)` in the Typst source is Pandoc's own escape of `;`, not chapter text.
- No `@ref` starts a list item; the lines starting with `(@tbl-...)`/`(@eq-...,` have no space after the closing parenthesis and are not parsed as example lists (the numbered lists render as lists in the Typst build, no "(1)" markers).
- The literal token `t_crit` occurs only in code (chunk lines 2057-2058 and the `cov_t_crit` helper), never in prose; the prose uses `$t_{0.975,\,19}$` or the value.
- One callout (`callout-warning`, titled): matches its function (a trap that gives a wrong number). No `callout-caution`. No footnotes.
- Acronyms (DH, RRS, LD, QTL, RIL, BLP, BLUP, GCA, SCA, MABC, GD) are expanded at first use.

### Regenerated
`Rscript book/scripts/make_downloads.R` run from the repo root after the edits. The "Reproduce this chapter" footer is untouched.

## 2. Findings passed on

### For quant-writer (wording or content)
- 04c-E1 -- `04c-alphasimr-pipeline.qmd:1546-1573` ("What `split` does"). The paragraph announces "measures three things on each:", gives the first (partition of @caballero2002), then a long explanation of the partition, and then continues with "The share of expected heterosis that the divergence term carries (...), and -- the Step 6 question with divergence -- how much of a DH line's exact GCA ... its own genetic value can see." That sentence has no verb: the list of three is broken. Not rewritten (needs the author's intended structure).
- 04c-E2 -- Cross-references by quoted section title, which cannot be linked and break if a title changes: `:1359` ("section "What `weights = NULL` is assuming"" of @sec-response; the target heading `02b-response.qmd:857` has no id), `:2363` ("Setting the budget" of @sec-ocs; target `09-optimal-contributions.qmd:436` has no id), `:1847` (`see "Founders from MaCS"`; a callout title, cannot carry a section id). Suggest adding `{#sec-response-weights}` and `{#sec-ocs-budget}` to the two headings and citing them with `@sec-`; for the callout, cite Step 1 (heading id) instead. I did not edit the other chapters.
- 04c-E3 -- Symbols used in equations that are not in the "AlphaSimR pipeline" table of `90-notation.qmd` (lines ~649-668): $\bar G$ (factorial mean, `:1049`), $\bar s_i$, $\bar e_i$, $e_{ij}$ (`:1123-1127`), the indicator $\mathbb{1}[\cdot]$ (@eq-alphasimr-gv, @eq-alphasimr-hij), $\sigma^2_e$ (`:1146`; notation has only the mating-design error variance). All are defined in the chapter text at first use, so this is a notation-table omission, not a missing definition.
- 04c-E4 -- Numbers hard-coded in static YAML options that duplicate chunk constants and will go stale if the scale is changed (they cannot read R objects unless converted to `!expr`): `tbl-subcap` "Cycle trajectory, cycles 1 to 4" (`:2335`), `fig-alt` "cycle 1 to 4" (`:2110`), and in tbl-caps "1000 QTL", "60 inbred founders", "30 pool-A lines", "20 draws", "4000 replicates". Low priority; consistent with the current config.
- 04c-E5 -- Informational, not changed: four chunks print raw console output (`alphasimr-varA-LE` `:528`, `alphasimr-accuracy-check` `:1219`, `alphasimr-selint-check`, `alphasimr-optim-check`). Each is labelled in a comment as a verification echo and its values are quoted in the prose, so none stands in for a table of results.

### For quant-Rwrite (chunk code, not edited)
- 04c-E6 -- Blank header of the first table column. Tables whose first column is the row names print with an empty header cell (confirmed in the Typst build): `tbl-alphasimr-ld` (`:297`), `tbl-alphasimr-jensen` (`:1257`), `tbl-alphasimr-index` (`:1404`), `tbl-alphasimr-split` panels a-e (`:1654-1658`), `tbl-alphasimr-contrast` (`:1674`), `tbl-alphasimr-paired` a-b (`:2064`, `:2076`), `tbl-alphasimr-loss` (`:2091`). Fix is chunk code: put the labels in a named column (e.g. `cbind(engine = rownames(x), x)` with `row.names = NULL`; names `split`, `cell`, `index`, `statistic`, `pools`, `pool_arm`), or give `fmt()` an option that does it for every chapter. The captions already describe the row labels, so no caption change is needed once the header is named.

### For the caller (git, not done by me)
- 04c-E7 -- Tracked macOS duplicates for this chapter need `git rm` (I ran no state-changing git command): `book/_freeze/04c-alphasimr-pipeline/execute-results/html 2.json`, `.../typ 2.json`, `book/_freeze/04c-alphasimr-pipeline/figure-html/fig-alphasimr-cycles-1 2.png`, `docs/04c-alphasimr-pipeline 2.html`, `docs/04c-alphasimr-pipeline_files/figure-html/fig-alphasimr-cycles-1 2.png`, plus 14 `... 2.md` files under `.claude/review/04c-alphasimr-pipeline/`. `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` is meant to stay empty.
- 04c-E8 -- `make_downloads.R` regenerates every chapter, and it now adds one line ("It also calls 'knitr', ...: install.packages(...)") to the header of about 20 other chapters' `book/downloads/*.R` (04d, 04f, 04g, 05, 07, 08, 08b, 09, 10, 10b, 11, 11b, 11c, 90-93). That comes from the generator being newer than the committed scripts, not from this chapter; review or revert those files separately if only 04c should move. `docs/downloads/` was not touched by me.
- Chapter-specific side effect on the render: the text edits change the chapter source, so `_freeze` for 04c re-executes on the next real render (MaCS founders move on every execution, as expected).

## 3. Orphaned figure files created by the edits
None. No chunk label or figure chunk was added, renamed or removed; `fig-alphasimr-cycles-1.png` (HTML) and `fig-alphasimr-cycles-1.svg` (Typst) keep their names. The only pre-existing orphans are the `" 2"` duplicates of 04c-E7.
