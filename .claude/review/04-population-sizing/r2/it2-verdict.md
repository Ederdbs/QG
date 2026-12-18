# 04-population-sizing -- round 2, iteration 2, verdict

Chapter `book/04-population-sizing.qmd` (1518 lines, uncommitted), plus `book/index.qmd` item 5, `book/references.bib`
(teuscher2007, broman2012), `R/06_f2size.R` comments/roxygen, `f1_sizing()` column rename (`tests/testthat/test-f2size.R`,
`man/f1_sizing.Rd`). Previous: it1-verdict.md, it1-response.md (writer and programmer). Not re-rendered (part close).
Scratch: `.../scratchpad/ch04/it2/` (chapter knitted from a copy, cwd not `book/`, 39 s, every `stopifnot` passes, installed
`hybdiv` with `expected_alleles_lost`) and `.../scratchpad/ch04/v2/` (a.R, b.R). Cached CSVs: md5 2ead873d9ac5c4a0084d42974e1e6913
(f2_results) and cd03bed326b1303b3d65dc22a06c758c (f2_multilocus), identical to it1.

VERDICT: REJECTED

No disqualifying failure remains. The rejection is the accumulation of non-disqualifying failures (04-M8, 04-M16, 04-M19: three
documented, the threshold of the standard). All three are local.

PREVIOUS IDS (re-review only)

- 04-D1 -- CLOSED -- The N90 contrast is withdrawn as a result. `tbl-sizing-n90-ends` recomputed from the cache and matches: N90 of D 90, 210,
  270, 270 for lower ends 10, 30, 50, 70; of min(p, 1-p) 90, 170, 170, 210; neutral closed form 81.3, 177.3, 232.1, 267.6 (my `b.R`
  gives the same D and pmin). Opening, heading (04:949), working-numbers table row D and the saturation table say the value is a property
  of the grid ends. The chapter's own structure is used: WLS a = 0.00927 (s.e. 0.000165), c = 0.8926 (0.0199) recomputed (`b.R`),
  text 0.0093 (1.6e-4), 0.893 (0.020), 0.9 s.e. from 0.875, with the post hoc form, the too-small s.e. and "not a measured limit"
  declared (04:633-641). What survives (recovery depends on k) is an identity, stated as such. The text no longer claims the ordering.
- 04-D2 -- CLOSED -- Control `tbl-sizing-bulk-control` reproduces my it1 run exactly (same seeds): D(beta = 0) 0.8006 (0.0099),
  0.9232 (0.0026), 0.9699 (0.0011), 0.9848 (0.0005); resampling share 62%, 51%, 28%, 11%. Heading now "...resampling alone accounts for part
  of it"; sampling with replacement and non-independence of bulk lines (eq-sizing-div needs independent lines) are stated; the dependence
  of the weights part on beta (not varied) is stated; `stopifnot(bulk_lowest_all)` present and passes (margin 6.65 to 20.9). A thin
  point inside it is recorded as 04-M19.
- 04-D3 -- CLOSED -- The drag recommendation is deleted; the text says the flat junction slope could not have failed, that it is not linkage
  drag, that drag was not measured (04:905-916). `syn-cost` chunk: Syn1 and Syn2 below SSD at 20 of 20 sizes, each beyond 2 s.e. (asserted;
  my recomputation `b.R`: 20 and 20; mean -0.005839, -0.012442; at N = 10 -0.0242, -0.0555). Caption of fig-sizing-diversity states the
  dashed curve is the SSD expectation only. 04b:568 (alt text) and 04b:1071-1078 still carry the old claims: owed to 04b, not 04.
- 04-D4 -- CLOSED -- `ceiling()` throughout; chunk `ml-replicates` asserts against a literal search and that `round()` falls short. Recomputed
  (`b.R`): 35, 186, 2231, 11660 give P = 0.95316, 0.95048, 0.95004, 0.95001; N - 1 give 0.948875, 0.949676, 0.949972, 0.949998. No
  `round(n95_closed` left. P(k, N) defined in the text.
- 04-D5 -- CLOSED -- SA3 no longer claims the recursion; cites Fisher 1954 for the junction count, Teuscher & Broman 2007 Table 1 and Broman 2012
  Table 5. Verified here: Teuscher PDF text (kbroman.org copy, pdftotext) Table 1, "2n-way IRIP(s)  n + (s+1)(1 - 2^-n)" and the text
  "a slightly <1 unit increase in the map expansion for each additional generation of intermating"; IRIP(s) defined as intermating for s
  generations then selfing (s = 1 reproduces the plain selfed RIL, 2, so s = g + 1 is the chapter's mapping). Broman 2012 Table 5 read in
  the Europe PMC XML (PMC3276635): "Map expansion at generation F_k in the formation of RIL", two-way selfing 2 - (1/2)^(k-2). Chunk
  `junction-recursion` asserts (2 + g/2), the Teuscher expression, and Broman F2-F4 (1, 1.5, 1.75); passes. bib entries present (DOIs as
  in it1-refs).
- 04-M1 -- CLOSED -- P_none_lost and P_none_mono printed and used (n = 10: 0.377 and 0.623 chance of at least one loss; n = 9: 0.395;
  0.95 at 15 and 14); "minimum" and "the whole argument" gone. 0.3766 recomputed by hand from (1 - 0.05 * 2 * 2^-10)^10000.
- 04-M2 -- CLOSED -- a + c/N fit replaces the linear regression.
- 04-M3 -- CLOSED -- s.e. present in the junction-deficit table (-3.78 (0.27), -5.14 (0.15), -6.36 (0.21); orderings 4.4 and 4.6 s.e.,
  asserted), se_grid in the twin table (7.1e-4, 5.5e-4), 103% with s.e. 0.0074 and residual -0.27 s.e., difference-of-means yardstick
  (1.4 s.e., asserted < 2). The twin "5%" and "1.1 s.e." stay one set of 20 populations per size, which the text states, with the standard
  errors of both gaps (neutral gap 5.3e-4 (4.7e-4) and 1.2e-4 (1.1e-4) against grid gaps 1.0e-2 and 9.1e-3): the ratio is indistinct from
  zero and the contrast (about 13 s.e.) is resolved. Accepted as declared.
- 04-M4 -- CLOSED -- bulk_lowest_all, "below the curve at every N", `is.na(mlr_first[kk >= 8])`, junction recursion and factor of two are
  now asserted; alt-text assertions are 0.05 bands; fig-ancestry narrowed to one population and asserted for seeds 6 and 7; N_chk, N_twin
  are objects. (The alt-text claim "k = 5 from about 0.1" is unasserted; trivial.)
- 04-M5 -- CLOSED -- penalty column recomputed in the chunk (0.0287, 0.0395, 0.0424 against 0.0281, 0.0395, 0.0431, asserted within 4 s.e.);
  alpha_greedy -0.054, -0.075, -0.083; the hedge ("close to implied by the subset size", "other seeds were not drawn") is in the text.
- 04-M6 -- CLOSED -- p_hat row has a criterion (N = 0.25 (1 - H) / s^2: SE = 0.5 sqrt((1 - H)/N) inverted, correct); D row has no size; F2 row
  says SSD without attrition.
- 04-M7 -- CLOSED -- the estimand, the closed-form-versus-grid difference and the heterogeneity across sets are declared (04:1145-1160); the
  per-set distribution is stated as not measured. It is a declared limit, not a violated assumption.
- 04-M8 -- OPEN (partly closed) -- header, interference, `maize_chr_len`, `min_minor_freq`, `block_lengths()`, `max_try`,
  `multilocus_recovery()` are corrected (diff read). `run_scheme()` roxygen (R/06_f2size.R:347-348, man/run_scheme.Rd:24) still says
  "`ssd` ... the neutral reference -- no selection, no drift beyond the meiotic": against SA6 ("so 'reference' does not mean distortion-free")
  and against eq-sizing-div, whose whole content is the drift of sampling N plants. See 04-M8 below.
- 04-M9 -- CLOSED -- column `expected_alleles_lost` in code, roxygen, Rd, test; no other user of the old name (grep over R, tests, man, inst,
  README, book qmd, scripts, downloads); `devtools::test(filter = "f2size")`: FAIL 0, WARN 0, SKIP 0, PASS 20. Chapter caption defines
  p_loss_per_locus, P_none_lost, loci_monomorphic, P_none_mono.
- 04-M10 -- CLOSED, and my it1 value withdrawn -- The exact recursion table matches the simulator at all six comparisons (|z| <= 1.2). The
  writer's flag is right and my 0.1957 was wrong: I normalised the zygotic fitness over the whole generation; the simulator
  (`cross_indices()`, R/06_f2size.R:242-258) redraws the zygote of the same parent until accepted, i.e. normalises within the offspring of
  each parent. Recomputed here: within-parent recursion H = 0.19482, P2P2 = 0.24988; population-level normalisation H = 0.19570 (my it1
  number); direct simulation of the single-locus rule (2e6 lineages, seed 1) H = 0.19493, P2P2 = 0.24991, which agrees with the
  within-parent recursion. The chapter's 0.195 is right. SA6 and SA5 text no longer says "neutral reference"/"all 0.125".
- 04-M11 -- CLOSED -- steps table has neutral and z; 14 of 15 within 2 s.e., step 250 -> 270 z = 3.10 (recomputed in it1, reproduced in the knit).
- 04-M12 -- CLOSED -- B1, B4, B6, B8 rewritten as asked; the remaining sources (lee2002, winkler2003, falque2009, lu2002, sedcole1977,
  haldane1919) are abstract-level or unreached and the chapter says so where it uses them; none feeds a number. Listed under NOT VERIFIED.
- 04-M13 -- CLOSED -- F^(t) convention retargeted to @sec-hp-cycle, definition of F to @sec-hp-inbreeding (04:1356-1358). 04c:799-800 owed to 04c.
- 04-M14 -- CLOSED -- the @sec-limits pointer now states what 11c says (11c:828-836: allele-frequency change permanent with no mutation,
  migration or injection; covariance reduced by recombination) and that the question differs.
- 04-M15 -- CLOSED -- C4 (A6 not used by the simulator, departure stated once in @sec-sizing-connects), C5 (opening: sizes no DH population),
  C6 (caption of tbl-sizing-ssd-grid defines N equivalent and points to the callout), C7 ("a later chapter" at @sec-baseline).
- 04-M16 -- OPEN (partly done) -- see below.
- 04-M17 -- OPEN -- tracked " N" duplicates for this chapter still in `git ls-files` (read-only listing): `typ 2.json`, `fig-sizing-multilocus-1 2.png`,
  two typst svgs, `docs/04-population-sizing 2.html`, `docs/.../fig-sizing-multilocus-1 2.png`, nine `.claude/review/04-population-sizing/* 2.md`.
  Programmer, render batch; not scored as a failure of the text.
- 04-M18 -- CLOSED (moot) -- the D and min(p, 1-p) brackets are deleted; the recovery bracket states its own rule in the caption.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

Three documented failures accumulate (M8, M16, M19) and reject; M17 is hygiene and not scored.

- **04-M8** (reopened, package text) R/06_f2size.R:347-348, man/run_scheme.Rd:24 -- "`ssd` ... the neutral reference -- no selection, no drift
  beyond the meiotic". The grid runs SSD with the three distorters active (chapter SA6, 04:210 "'reference' does not mean distortion-free"),
  and the loss of D under SSD is precisely the drift of sampling N F2 plants, E[D] = 1 - (1 - H)/N. The programmer corrected the other package
  statements the it1 verdict named; this one was not in that list but is the same class and contradicts the chapter. Programmer.
- **04-M16** (clarity, partly open) 04:23-62, 1079-1081 -- done: plain-language sentence on independence and (1 - H), SA3 digression shortened,
  process remark removed. Not done (declared by the writer): the opening still uses H, D, SSD, junction and N90 before their definitions, and the
  caption of tbl-sizing-saturation still carries criteria of several rows (about 230 words). Writer.
- **04-M19** (new; precision, writer) 04:942-943 and 04:844-848 --
  (a) "Syn2 is the lowest of the four non-bulk schemes at 20 of the 20 sizes of @tbl-sizing-bulk-vs-ssd": that table prints ten of the 20 sizes;
  the count is computed in the chunk on all 20 (reproduced in the knit), the sentence misdescribes the table.
  (b) "at N = 10, 30, 110 the bulk with beta = 0 is already below every other cached scheme" rests on `bc$below_others`, a comparison of means with
  no assertion and no dispersion. At N = 110 the control (30 populations, 0.9699, s.e. 0.0011) is below cached syn2 (0.9730, 18 replicates, s.d.
  0.0035) by 2.2 s.e. (`b.R`; N = 10 and 30 are 4.7 and about 5), and the inference "does not need selection" is drawn from all three. Thin margin at
  the point, single set of populations; state the s.e. or restrict the sentence.

## Not disqualifying, owed to later chapters (not scored here)

04b:54-56 ("the minor allele frequency" for 04's min(p, 1-p)), 04b:756-760, 04b:1011-1016, 04b:1071-1078 (restates "diversity retained saturates
earlier than recovery", the withdrawn ordering, and "In @sec-sizing that meant not sizing for ..."), 04b:568 (alt text, drag falls with N, against
04-D3); 04c:799-800 (F^(t) retarget); 05:21-26; 90-notation:446 and the local-symbol note; 08:418-419. THREAD entry 04 quotes "closed form 185".
They must be corrected when those chapters are reviewed; 04b:1071-1078 now contradicts this chapter's saturation section.

## WHAT WAS VERIFIED

- Chapter knit, all stopifnot pass: `knitr::knit("ch04.Rmd")` in `scratchpad/ch04/it2` (cwd not book/), 39 s, no error or warning.
- Cached data unchanged: `md5 book/data/f2_results.csv book/data/f2_multilocus.csv` -> 2ead873d9ac5c4a0084d42974e1e6913, cd03bed326b1303b3d65dc22a06c758c.
- N90 and the analytic closed form on grid ends, WLS a, c: `v2/b.R` -> lower ends 10/30/50/70: D 90/210/270/270, pmin 90/170/170/210; a = 0.0092692
  (0.0001646), c = 0.892593 (0.019875); knit table neutral 81.3, 177.3, 232.1, 267.6.
- Closed-form N95 and ceilings: `b.R` -> 35, 186, 2231, 11660; P(N - 1) = 0.948875, 0.949676, 0.949972, 0.949998; P(N) = 0.95316, 0.95048, 0.95004, 0.95001.
- Syn cost: `b.R` -> Syn1, Syn2 below SSD at 20 of 20 sizes beyond 2 s.e.; means -0.005839, -0.012442; N = 10: -0.02419, -0.05552.
- Bulk control: knit table -> D_bulk0 0.8006, 0.9232, 0.9699, 0.9848; shares 0.6203, 0.5067, 0.2806, 0.1106; below_others TRUE, TRUE, TRUE, FALSE; N = 110
  against cached syn2: z = 2.21 (`b.R`).
- Zygotic F4 heterozygosity: `v2/a.R` -> within-parent recursion (0.5553, 0.1948, 0.2499); population-level normalisation (0.6850, 0.1957, 0.1193);
  direct single-locus simulation of the simulator's rule, 2e6 lineages, seed 1: P2P2 0.24991, H 0.19493. Gametic recursion 0.175 and 0.280 at k = 0.80, 0.68.
- Distortion check table: |z| <= 1.2 over the six comparisons; exact vs simulated P2P2 0.1750/0.1758, 0.2499/0.2459, 0.2800/0.2744; H 0.1250/0.1248, 0.1948/0.1962, 0.1250/0.1230.
- F1 table: n = 10 P(no allele lost) 0.377, n = 9 P(no monomorphic) 0.395, thresholds 15 and 14 (knit output).
- Teuscher & Broman 2007 Table 1 and IRIP(s) definition (PDF text), Broman 2012 Table 5 (Europe PMC XML PMC3276635): see 04-D5.
- `devtools::test(filter = "f2size")`: FAIL 0, WARN 0, SKIP 0, PASS 20. `f1_sizing(9:10)` returns `expected_alleles_lost` (installed package). No remaining
  `expected_loci_lost` in R, tests, man, inst, README, book qmd, scripts, downloads (grep).
- Steps table: 14 of 15 steps within 2 s.e., 250 -> 270 z = 3.10; neutral gain 0.00177 to 1.2e-4 (knit).
- Index item 5 (book/index.qmd:131-134) now reads "no selection of lines from a panel restores an allele the panel does not carry (@sec-sizing)", equal to
  04:1486-1488. 11c:828-836 as quoted in the 04 pointer.
- Algebra by hand: E[D] = 1 - (1 - H)/N at p0 = 1/2 (Var(dosage) = (1 - H)/4); N_s = 1/(2 - D) in [1/2, 1]; GD = D/2; the finite-set penalty (1/n_s - 1/n)(f_d - f_o);
  heterozygote proportion 1/2 for any k.

## NOT VERIFIED

- Lee 2002, Winkler 2003, Falque 2009, Lu 2002, Sedcole 1977, Haldane 1919: abstract-level or unreached (it1-refs B3-B7); the chapter flags each where used and
  no number rests on them. Not decisive.
- Fresh quant-refcheck report for the edited citations (no it2 refs/continuity/audit report was supplied): my own reading covers only teuscher2007 and
  broman2012; the new bib entries' DOIs are taken from it1-refs.
- Figures not viewed (form: quant-editor); the "falls off over tens of cM" description in the fig-ancestry caption is not asserted.
- Alt-text pass fractions over many seed sets (it1-audit R3) not re-run.
- Fallback frequency of `max_try = 60` and drag at a distorter: the chapter says not measured; neither was.
- Per-set distribution of N95 over locus sets (my it1 scratch: 184 ... 524, 73.8% at N = 270): not in the chapter; the text states it was not measured.
- Git state: read-only `git ls-files`/`git diff` only; no render, so docs/ and _freeze are stale by design (part close).

## FINAL OPEN-ID LIST

- Writer (qmd): 04-M16 (opening order, caption length), 04-M19 (a, b).
- Programmer: 04-M8 (run_scheme roxygen, then `devtools::document()`, install), 04-M17 (`git rm` of tracked duplicates, render batch, `make_downloads.R`).
- Owed to later chapters: 04b (items above, with 04b:1071-1078 the most urgent), 04c, 05, 90, 08, THREAD entry 04.
