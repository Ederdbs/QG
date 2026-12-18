# 04-population-sizing -- round 2, iteration 4, verdict

Scope: only the diff after the it3 approval (editor form pass r2/editor.md; writer E6-E8 and programmer E1-E5 in r2/editor-response.md).
Method: the current `book/04-population-sizing.qmd` was diffed against the it3 knit source (`scratchpad/ch04/v3/ch04.Rmd`), then knitted
(`scratchpad/ch04/v4`, cwd outside `book/`, 39.2 s, no error or warning, every `stopifnot` passes) and `ch04.md` was diffed against the it3 `ch04.md`.

VERDICT: APPROVED

PREVIOUS IDS (re-review only)

- 04-M17 -- OPEN, not scored (hygiene, programmer, render batch) -- tracked " N" duplicates still outside this iteration's diff; unchanged, not a failure of the text.
- 04-M20 -- OPEN, not scored -- the N = 110 margin (z = 2.14) is unchanged and still declared as the thinnest in the text. One non-disqualifying observation; the
  accumulation stays below three.
- 04-M8, 04-M16, 04-M19 -- CLOSED in it3; the text of those fixes is not in the diff.

DISQUALIFYING FAILURES

None.

NON-DISQUALIFYING OBSERVATIONS

None new. (Form of the legend, column widths and caption wording belongs to quant-editor.)

WHAT WAS VERIFIED

- Cached data unchanged: `md5 book/data/f2_results.csv book/data/f2_multilocus.csv` -> 2ead873d9ac5c4a0084d42974e1e6913, cd03bed326b1303b3d65dc22a06c758c;
  the same hashes on the copies knitted in v4; `git status --short book/data` empty.
- No number changed: `diff v3/ch04.md v4/ch04.md` shows only (a) prose pointers, (b) headers, (c) the legend call, (d) the callout id. All table cells of tbl-sizing-bulk-control
  (D_bulk0 0.8006, 0.9232, 0.9699, 0.9848; z 4.4504, 5.3036, 2.1400, -3.8269; shares 0.6203, 0.5067, 0.2806, 0.1106), tbl-sizing-saturation, tbl-sizing-n90-ends and
  tbl-sizing-expected-junctions (29.22 / 37.57 / 45.92 junctions; 42.57 / 35.10 / 29.86 cM) are identical to it3 (only the header row and the added "Scheme" column differ).
- Renamed headers and the prose that defines them agree: caption of tbl-sizing-bulk-control now uses Pops, D bulk0, SE bulk0, Lowest cached other, z below other,
  Below others, Resampling share, Selection share, D SSD, D bulk6, matching the 11 `col.names`; the chunk's data-frame names (n_ctrl, ...) stay in code and the inline
  chunk text uses them as objects, not as headers. tbl-sizing-saturation: header "Bracket (2 s.e.)" matches the quoted name in the paragraph after the table;
  header "Value at N = 390" is `paste0(..., Nmax)` and the prose quotes it with inline `r Nmax`. The row scope is consistent: `Nmax = max(ssd$N)` = 390 (read from the cache in R)
  and `max(mlr$N)` = 390 (`f2_multilocus.csv`), so the recovery rows (taken at `max(mlr$N)`) and the cached SSD rows share the N the header names.
  tbl-sizing-n90-ends: caption "Columns 3 to 5 are N90 of D, of min(p, 1-p) and of the closed form" agrees with the three headers; the lower/upper-end definitions are unchanged.
  tbl-sizing-verify-distortion: caption names P2P2_exact, H_exact, P2P2_sim, H_sim, P2P2_se, H_se, z_P2P2, z_H, equal to the printed headers.
  tbl-sizing-working-numbers: "Plants" -> "Size needed"; the caption speaks of "Size for the objective that binds", no prose refers to the old header.
- tbl-colwidths sum to 100 in the three tables (bulk-control 11 values, saturation 6, working-numbers 3), matching the column counts.
- Cross-references: `@wrn-sizing-neq` points to the callout `{#wrn-sizing-neq .callout-warning}` titled "On the equivalent N" (l.1412-1413); "(SA2 of @sec-sizing-assumptions)",
  "(@sec-sizing-results)", "@sec-sizing-saturation", "@fig-sizing-multilocus", "@tbl-sizing-verify-diversity" all have a label in the chapter; chunks `junction-recursion`
  (l.121) and `ml-replicates` (l.1059) exist. "(SA7)" for H is where SA7 defines the F4 heterozygosity; the "(a later chapter)" deletion leaves `@sec-baseline`.
- Replaced pointers do not change meaning: "any number in this chapter", "every statement in this chapter about distortion", "This section therefore replaces it" are not narrower
  or wider than the originals in context.
- Legend (E1): code-only change to `legend()` position, same entries, same data; the comment's band bounds (k = 5 above 0.9, k = 8 below 0.45) are consistent with the checks at
  l.1211-1212 (P(k=5) > 0.95, P(k=8) about 0.3). Figure not viewed (form).
- No other chapter references the renamed headers (grep of n_ctrl, resampling_share, below_others, "Value at largest", "2-s.e. bracket" in `book/*.qmd` outside the chapter: no hit).

NOT VERIFIED

- Rendered HTML/Typst appearance of the new widths and legend (form, quant-editor; the programmer reports a scratch render, not re-run here).
- Lee 2002, Winkler 2003, Falque 2009, Lu 2002, Sedcole 1977, Haldane 1919: unchanged from it3 (abstract-level or unreached; no number rests on them; not decisive).
- No fresh quant-refcheck report supplied; the diff adds no citation.
