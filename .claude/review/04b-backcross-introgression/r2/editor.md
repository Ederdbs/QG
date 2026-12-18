# 04b-backcross-introgression: editor report, round 2 (form pass)

File: book/04b-backcross-introgression.qmd. Content fixes of this round kept. No label added, renamed or removed. book/data/mabc_*.csv and book/figs/mabc_*.png: md5 identical before and after (8 files). No git command run. docs/ and book/_freeze/ untouched; all rendering done in a scratch copy of book/ (scratchpad .../ch04b/render, HTML and Typst, no error; the Typst pass renders the whole book, 658 pp, chapter on pp. 184-207).

## 1. Edits applied

### Figures
- fig-bc-index `fig-alt`: now says what is plotted (two panels, three and four genes, joint criterion, red background-priority and green drag-priority, 95 % Clopper-Pearson bars, dotted line at 0.95). It only named the plot.
- fig-bc-alloc `fig-alt`: same treatment (one and three genes, faint points = schedules, four bin-mean lines with the bin limits, dotted line at 0.95, index named).
- fig-bc-policies `fig-alt`: the tail "; one and three genes" replaced by a sentence naming the line styles (solid 1 gene, dashed 3 genes, as in the caption) and the four policies. Content of the alt text checked against the PNG (left panel drag, right panel P(drag <= ceiling); rec_drag lowest/highest or tied from 40 plants; 20 plants, three genes, rec_bg and rec_drag not distinguished): matches.
- fig-bc-sizing: caption colours (light blue, dark blue, red, green), counts and four-bars-per-group alt text checked against mabc_sizing.png (5/125/23/11 ... 47/1006/1610/99): match. fig-bc-f2 alt "factor of about four per gene" matches the computed 4.3, 4.05, 4.01.
- fig-bc-index (width 9), fig-bc-alloc (9), fig-bc-f2 (8): read in the Typst PDF, tick labels and legends readable; no change of fig-width.

### Tables
- Vague or unit-less headers (col.names / data.frame names only, no numbers touched):
  - tbl-bc-ibd: "N = 20" ... -> "IBD, N = 20" ...
  - tbl-bc-s0: "lo", "hi" -> "P(IBD) lo", "P(IBD) hi"; caption sentence updated.
  - tbl-bc-index: "drag cM" -> "drag (cM)", "lo" -> "P(both) lo"; caption updated.
  - tbl-bc-pergene: "N" -> "N (plants/gen)", "pooled" -> "P, pooled drag", "per gene" -> "P, per-gene drag"; caption updated.
  - tbl-bc-s0-index: "N" -> "N (plants/gen)".
  - tbl-bc-recheck: "drag cM" -> "drag (cM)", "lo", "hi" -> "P(both) lo", "P(both) hi"; caption updated.
  - tbl-bc-traj: col.names added, "drag" -> "drag (cM)" (other names unchanged, so the caption still reads right).
  - tbl-bc-dragcmp: "drag cM" -> "drag (cM)".
- Positional pointers in table captions replaced by cross-references (tbl-cap, verified resolved in HTML): tbl-bc-psame "of the equation above" -> @eq-bc-psame; tbl-bc-dragcmp "the previous table", "that table" -> @tbl-bc-traj; tbl-bc-sizing-live "the foreground-sizing table", "the fixation table" -> @tbl-bc-foreground, @tbl-bc-fixation.
- tbl-bc-alpha caption: tried @tbl-bc-conversion-cost; a cross-reference inside a knitr::kable(caption =) is NOT resolved by Quarto (printed literally in the HTML), so the original wording "the conversion-cost table" was restored. See 04b-E6.
- Checked, no change: every tbl- and fig- chunk has label, caption and (figures) alt; every one is cited with @ before it appears (tbl-bc-conversion-cost at the "Where this connects" paragraph before its chunk; tbl-bc-s0 at the section opening); numbers go through digits/fmt consistently per column; tbl-bc-sizing-live (9 columns) and tbl-bc-index (14 rows) fit the Typst page.

### Equations
- eq-bc-haldane, eq-bc-ibd, eq-bc-psame labelled and cited. No `\!`, `\;` or `\\,` anywhere in captions or equations (grep). The unlabelled display equation of the "Recovering the elite" paragraph is a numeric instance, not referenced: left unlabelled.
- Symbols vs 90-notation: all backcrossing symbols (k, s, D, IBD_E, d, r, L, P_same, q, n, N, n_keep, P) are in the Backcrossing table. Not there: see 04b-E7.

### Callouts
- "If the alleles come from different donors, none of this applies": callout-important -> callout-warning (a model applied to repulsion gives wrong numbers; important is reserved for design decisions of the book).
- callout-caution: none present. All four callouts have a title.

### Text
- Example-list hazard: two lines began with `(@label)` followed by a space (the Pandoc example-list marker): "(@tbl-bc-s0-index) does not favour ..." (the "reframing" callout) and "(@eq-sizing-n95) understated ...". Re-wrapped so no line starts with `(@`. The other lines beginning `(@` are followed by `,`, `)` or `.` and are not markers. No unresolved `?@` and no `<ol class="example">` in the scratch HTML.
- Positional pointers replaced (all computed or cross-referenced, no number typed): "a case no reported number below contains" -> "of this chapter"; "as the index comparison below shows" -> @sec-bc-index; "foreground loss falls with N above" -> "(the proportions lost at 40 and 60 plants quoted for four genes in this section)"; "This table is rec_drag only" -> "@tbl-bc-s0 is rec_drag only"; "computed below" (z values) -> "computed"; "the earlier sections (drag, IBD)" -> @sec-bc-criteria; "the chunk above reproduces it" -> "the chunk of @tbl-bc-sizing-live"; "the sizes below" -> "the sizes of this chapter"; "the generating model below" -> "of this section"; "see below" -> "see the second qualification of this section"; "above the unselected values of the table" -> the two values `r fmt(exp_s, 3)` and `r fmt(exp_0, 3)` (already computed in the chunk); "the replicate dispersion above" -> "reported here"; "The ratio above is line-level" -> "The ratio of gene diversities of @tbl-bc-conversion-cost is line-level"; "the small ratio above" -> "the small gene-diversity ratio of this section".
- Acronym: theta and GD first appear in the section "Where this connects" without expansion; now "theta (group coancestry) and GD = 1 - theta (gene diversity)". MABC, DH, IBD, QPM, QTL, IBM already expanded at first use.
- Headings are sentence case; citations are Quarto syntax throughout (no hand-typed "(Author, Year)"); no footnotes.
- `book/downloads/04b-backcross-introgression.R` regenerated with `Rscript book/scripts/make_downloads.R` (twice: after the edits and after the tbl-bc-alpha revert). The other downloads that git shows modified were already modified before this pass (the script is deterministic); the footer wording is untouched.

## 2. Findings passed on

Writer (wording or content):
- 04b-E1 `04b:1034-1064` (chunk order). fig-bc-sizing is cited (04b:1001, "@fig-bc-sizing") before fig-bc-f2 (04b:1009) but placed after it, so the numbers read Figure 8.5 = f2 and 8.6 = sizing while the text cites 8.6 first. Move the fig-bc-sizing chunk before fig-bc-f2 (or cite f2 first). Not applied: moving a figure.
- 04b-E2 `04b:180`. The flow diagram contains the drawn pointer "(see the limits)". A cross-reference cannot be drawn into a base-R plot; the pointer is positional and non-specific. Suggest "(see Assumptions)" or removing it. Chunk code, not applied.
- 04b-E3 static PNGs, cannot be regenerated (must stay byte-identical): mabc_policies.png has x-label "Plants per generation (balanced schedule)" where the text says "uniform schedule"; mabc_sizing.png labels "BCnF2 selfing" and "1 gene(s)" where the chapter says BC3F2. Captions are correct and each states what the legend shows; if the writer wants the vocabulary aligned, one sentence in the caption ("balanced = uniform") is enough.
- 04b-E4 `04b:1336-1361`. The callout "Two rules the tables follow" mixes two functions: the first rule ("Select on the interval") is a trap that produces a wrong number (warning), the second ("Never type a number into the prose") is a design decision of the book (important). Split into two titled callouts. Not applied: restructures the argument and its title is quoted.
- 04b-E5 `04b:79` and `04b:1387`. "the candidate set of the later chapters" and "the set the rest of the book selects from" are positional and unspecific; name the chapters with @sec- (probably @sec-ocs, @sec-combinatorial). Not applied (needs the author's choice of chapters).
- 04b-E7 `04b:941-944`, `04b:1400-1401`. Symbols n_rep, z, p-hat (the separation statistic of the allocation recheck), theta_S and GD_S are not in 90-notation (the Backcrossing table has n_keep but not n_rep). Add them or state they are local. Also the "SA3, SA4, SA7" and "A1-A8" codes are used with a cross-reference but not expanded; acceptable if the Preface defines them.
- 04b-E8 `04b:1297`. "136 000" (thin-space style) against "1000", "4000", "1610" elsewhere in the chapter; pick one convention for thousands.

Programmer (execution):
- 04b-E6 tbl-bc-alpha (04b:1545) and the other four tables whose caption is the `caption =` argument of `knitr::kable` (tbl-bc-ibd, tbl-bc-s0, tbl-bc-index, tbl-bc-pergene, tbl-bc-s0-index, tbl-bc-conversion-cost): Quarto does not resolve @-references inside them (verified: `@tbl-bc-conversion-cost` printed literally in the scratch HTML). Today none of them contains a reference, so nothing is broken, but a pointer cannot be added until the caption moves to `#| tbl-cap: !expr cap_<name>` with the string built in the setup chunk, as the other tables do. Moving the sprintf into the setup chunk is a code change beyond options; left to quant-Rwrite or the writer.
- 04b-R1 re-execution: the chapter source changed (writer's fixes and the edits above), so book/_freeze/04b-backcross-introgression/execute-results/{html,typ}.json and docs/04b-backcross-introgression.html are stale until the render batch. Known open item from it3 (R6): tracked ` N` duplicates, among them `book/_freeze/04b-backcross-introgression/execute-results/typ 2.json`, need `git rm` (not done here).

## 3. Orphaned figure files
None. No chunk label was added, renamed or removed; fig-alt and caption edits do not change a PNG name. The two cached figures mabc_policies.png and mabc_sizing.png are untouched.
