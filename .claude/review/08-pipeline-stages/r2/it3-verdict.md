# Verdict: 08-pipeline-stages, round 2, iteration 3 (form diff check)

Text judged: `book/08-pipeline-stages.qmd` (1166 lines, md5 `7a11c005414ce300e2aeec61c3ffed47`) against the it2 text (1163 lines, md5 `93ab392fef6826690523125c75fafe5e`, my scratch copy of it2), plus `editor.md` and `it2-verdict.md`. Scratch: `/private/tmp/claude-501/s/400852665412/scratchpad/it3/` (`ch.qmd` copy, `run.R`, `ch.md` = knit). No edit of the book, no quarto render.

VERDICT: APPROVED

## PREVIOUS IDS

- 08-D1 ... 08-D5 -- CLOSED at it2; the lines they concern (445-451, 333-336, cost-cached chunk, 1010-1020, 298-303) are byte-identical in it3 (see diff below). Not reopened.
- 08-M1, M2, M4-M13, M15-M20 -- CLOSED at it2, unchanged text.
- 08-M3, 08-M22 -- OPEN, non-blocking, counted (2). Text unchanged; not touched by the editor.
- 08-M21, 08-M23, 08-M24 -- OPEN, non-blocking, not counted. Unchanged.
- 08-M14 / 08-E15 -- OWED to 05b (heading id for "Reading the S1 panel" still absent; `08:288` still cites by title).

## DISQUALIFYING FAILURES

None.

## Check of the editor's changes

`diff` of it2 against the current file gives exactly the edits of `editor.md`, and nothing else: W1 (id on line 72), W2 (318), W3 (215), W4 (311), W5 (516), W6 (604-605), W7 (619-621), W8-W11 (1137, 1141, 1143, 1149), T1 (tbl-s3-pools col.names), T2 (tbl-ledger col.names). No other line differs. Individually:

- W1/W2 -- the id `sec-stages-kernel` is defined once in `book/*.qmd` (grep). It sits on the heading that states $\theta\in[1/2,1]$ and "$N_s$ ... a monotone rescaling of $\theta$ and not a number of lines" (`08:84-85`), which is precisely what "as above" meant in the Ns_total sentence. Claim, range and hedge unchanged.
- W3 -- `4e-15` typeset as $4\times10^{-15}$; same number; the chunk's `stopifnot` tolerance and the it2 live value (5e-15 in the Trap 3 sweep, 4e-15 for the cached rows as inferred) unchanged.
- W4/W5/W8-W11 -- `sec-stages-trap1`..`trap5` are each defined once, on the heading that carries the Trap of that number (lines 90, 171, 232, 490, 629). Each pointer lands on what is meant: checklist 1 -> Trap 1 (MRD/coancestry), 2 -> Trap 2 (which $F_{ST}$) and Trap 3 (do not maximise), 3 -> Trap 4, 5 -> Trap 5. The checklist 2 text "arguments against a high value only, no lower edge or width" is untouched, and so are the "additive simulated model, one cached dataset" scope words of item 3. Captions of `tbl-s1-panel` and `fig-metric-pitfalls`: only the pointer added; the caption's own scope statements (cached, no generating code, scale unrecorded; withdrawn figure labels) intact.
- W6 -- new sentence cites @tbl-s3-loss and @tbl-s3-pools before their chunks and describes them correctly ("loss of the top 20 lines by merit", "the pool they come from"). It adds no number and no claim.
- W7 -- scale added to the `tbl-s3-pools` caption: "30 + 30 lines and 3,000 markers". Chunk `sim <- simulate_pools(n_A = 30, n_B = 30, m = 3000, ...)`, and `pool[top]` uses the same `sim` and the same `top` as `tbl-s3-loss`, whose caption already carried the same scale (knit: `c(lines, markers, hybrids)` = 60, 3000, 900 as the text at `08:50-53` says). "of @tbl-s3-loss" is correct: same `top`.
- T1 -- `as.data.frame(table(pool = ...))` has two columns (`pool`, `Freq`); `col.names` has two. Knit output: `|pool | number of lines|`, A 6, B 14, equal to the inline "6 lines from pool A and 14 from pool B".
- T2 -- `lg` has nine columns in the order Arm, Stage, GD_before, GD_after, `loss % (mean)`, `loss % (sd)`, `share % (mean)`, `share % (min)`, `share % (max)`; `col.names` has nine, same order and same meaning (sd, min, max over the 8 pools as the caption says). `lg` keeps its names, so `pick()` and `sum_loss` (which index `lg[["loss % (mean)"]]`) are unaffected. Knit output of the table checked: S2 UC only 9.404 / 1.223 / 77.464 / 63.001 / 81.412 etc., as in it2.
- Knit of the whole chapter (`knitr::knit`, `root.dir = book/`, installed `hybdiv`): no error, every `stopifnot()` passes, no warning.

None of the edits changes a claim, number, scope or hedge approved at it2.

## Ruling on the passed-on 08-E1 ... E15

Criterion for blocking: a defect of content under criteria 1-7, or a counted non-disqualifying failure that brings the total to three. None of the fifteen is a content defect; none changes a number, a scope or a hedge. Counted non-disqualifying observations stay at two (08-M3, 08-M22).

- 08-E7 (Schnell and Utz 1975, hand-typed, absent from the bibliography) -- NON-BLOCKING, owed. Reasons: (i) criterion 7 rejects an unnamed source, "the literature" with no reference, or an author made to say what they did not; here the source is named with author and year, the sentence says plainly that it is not in the bibliography and "was not checked here" (`08:462-463`), `93-corpora:218-220` repeats it, and the attribution is secondary ("after", "the package documentation attributes it"); (ii) not decisive: the argument rests on @lehermeier2017 and on the chapter's own definition of $h$ as the accuracy $r$ of @eq-response-breeders, with $h = 0.6$ declared illustrative; (iii) a Crossref query returned no record (93), so the entry may not be creatable and the honest form may be to leave it hand-typed and declared. An unconfirmed attribution is "unsupported", not "false", and it is flagged as such. It stays under NOT VERIFIED; it is not a condition of approval. Owed to quant-writer/quant-refcheck: either a bib entry from a source record, or keep as is.
- 08-E8 (NSS, SS unexpanded, `08:337`) -- NON-BLOCKING, not counted. Form (abbreviation expansion belongs to quant-editor); the parenthetical names @sec-hp-cycle, which defines both (`00:413`). Owed.
- 08-E9 (unanchored "previous chapters", `08:18`) -- NON-BLOCKING, not counted; form/cross-reference, no claim depends on it. Owed.
- 08-E1, E2, E4, E5, E6, E13 (table headers and decimals, `fmt()` use, palette, order-of-magnitude typesetting, inline `sprintf`) -- NON-BLOCKING, form; no number changes. Owed to quant-Rwrite (code).
- 08-E3 (raw console output without label: `c(lines, markers, hybrids)`, `part_dev`, `trap2`) -- NON-BLOCKING. The numbers are live and asserted by `stopifnot` (the `trap2` block asserts both the Trap 2 identity and the ratio $=2-F^{btw}_{ST}$), and the text states the values it discusses; the defect is the lack of a label, not of separation between result and inference. Owed to quant-Rwrite.
- 08-E10 (callout type), E11 (labels for two inline equations), E12 (`us` vs `µs`, book-wide) -- NON-BLOCKING, form/style decisions of the writer/editor; no content consequence.
- 08-E14 (width of `tbl-ledger`, `tbl-trap3-sweep`, `tbl-endpoints` in Typst) -- NOT a content matter; unverified until the next Typst render. Owed to the render pass; `tbl-ledger` headers were already shortened by T2.
- 08-E15 -- OWED to 05b (same as 08-M14).

Note on the count: E8 and E9 are the two items closest to a clarity observation. They are not counted because they are expansion/anchoring items the editor owns and neither obscures a claim; if the author edits them out, the question does not arise.

## STALE POINTERS TO 08 IN OTHER CHAPTERS (from it2, status checked now)

Still open by grep today, not conditions of this verdict, but they must close before the part is closed: 08-S1 (`05-genomic-era.qmd:2085`, "Trap 3 says to hold $F_{ST}$ in a band"), 08-S2 (`05b:932, 934`), 08-S3 (`05b:1854`), 08-S4 (`05b:2843-2844`: "@sec-stages Trap 3, later, recommends holding $F_{ST}$ in a band"). 08-S5 (`11:709-710`) owed. These are criterion 7 failures of 05/05b/11, to be judged in those chapters' reviews.

## WHAT WAS VERIFIED

- Diff it2 -> it3: `diff v08b/ch.qmd book/08-pipeline-stages.qmd` (it2 copy md5 93ab392f...): 11 hunks, all listed above, nothing else.
- Chunk/label ids: `grep "{#sec-stages-"`: kernel, trap1..trap5 once each in `book/*.qmd`; ledger and cost ids unchanged.
- Knit of the current chapter, `Rscript it3/run.R`: completes, no error, all stopifnot pass; `tbl-s3-pools` rendered with header `pool | number of lines`, 6 and 14; `tbl-ledger` rendered with the 9 new headers over 6 rows; inline values agree.
- Column count/order of `lg` (code at `08:925-936`) against the new `col.names`: 9 = 9.
- Scale of `tbl-s3-pools` caption against `simulate_pools(n_A = 30, n_B = 30, m = 3000, fst = 0.15, seed = 12)` at the top of the chapter and against `tbl-s3-loss`.
- `93-corpora.qmd:210-220` states that Wright (1978) and Schnell & Utz (1975) are not in `references.bib`; `grep` in `references.bib` finds no Schnell and Utz entry.

## NOT VERIFIED

- That Quarto resolves `@tbl-s3-loss`, `@sec-stages-trap2` inside `tbl-cap`/`fig-cap` strings in HTML and Typst (no render run; form, quant-editor). Non-decisive.
- Typst wrapping of the new `tbl-ledger` headers and widths of the wide tables (no render).
- Schnell and Utz (1975) at source; Lehermeier's own wording "trait heritability" vs the chapter's "of the unit selected" (from it2); 16.1 % / 1.4 % (Kadoumi) at full text (from it2). All non-decisive, as ruled at it2.
- `docs/` and `book/_freeze/08-pipeline-stages` currency (stale until the next render; the source edit forces re-execution).

IDs still to fix: none in 08 (non-blocking, owed: 08-M3, 08-M21, 08-M22, 08-M23, 08-M24, 08-E1 to E13 as ruled above, 08-M14/E15 to 05b). Dependent, outside 08: 08-S1 (05:2085), 08-S2, 08-S3, 08-S4 (05b), 08-S5 (11:709, owed).

APPROVED
