# 04-population-sizing -- round 2, iteration 3, verdict

Chapter `book/04-population-sizing.qmd` (uncommitted), `R/06_f2size.R` run_scheme roxygen, `man/run_scheme.Rd`. Previous: it2-verdict.md,
it2-response.md. Scratch: `.../scratchpad/ch04/v3/` (chapter knitted from a copy of the current qmd, cwd not `book/`, 39.9 s, no error, every
`stopifnot` passes, installed `hybdiv`). Cached CSVs: md5 2ead873d9ac5c4a0084d42974e1e6913 (f2_results) and cd03bed326b1303b3d65dc22a06c758c
(f2_multilocus), identical to it1 and it2.

VERDICT: APPROVED

PREVIOUS IDS (re-review only)

- 04-M8 -- CLOSED -- `run_scheme()` roxygen (R/06_f2size.R:347-352) and `man/run_scheme.Rd:24-27` now say "the reference scheme -- no selection by the
  breeder; its loss of diversity is the drift of sampling N plants, E[D] = 1 - (1 - H)/N without distortion, ... runs with whatever distorters `dist`
  carries, so 'reference' does not mean distortion-free". Agrees with SA6 and eq-sizing-div (04:255-262). Source and Rd identical; 0 non-ASCII bytes in both.
- 04-M16 -- CLOSED -- opening (04:22-62): H is defined at first use ("the fraction of loci at which an F4 plant is heterozygous"), D and p defined
  (mean over markers of 2p(1-p)/0.5, equal to 1 at p = 1/2), SSD defined (one seed per plant per generation), the (1 - H)/N shortfall stated with its
  condition (without distortion). "Junction" and "N90" no longer occur in the opening (N90 appears only as "the N at which each saturates", pointed to
  @sec-sizing-saturation). The caption of tbl-sizing-saturation (04:1100) is about 70 words; the column definitions are in the paragraph after the table
  (04:1149-1157) and agree with the chunk. Pointers to SA6/SA7 for definitions given later are acceptable.
- 04-M19 -- CLOSED -- (a) 04:963-964 now reads "20 of the 20 grid sizes (computed on all of them; tbl-sizing-bulk-vs-ssd prints ten)"; the 20 is
  `nrow(bk)`; recomputed from the cache: syn2 is the lowest non-bulk scheme at 20 of 20 sizes. (b) `z_below_other` replaces the comparison of bare means;
  recomputed in the knit and by hand from the cache: z = 4.45, 5.30, 2.14, -3.83 at N = 10, 30, 110, 390 (text 4.5, 5.3, 2.1, -3.8). The sentence is
  restricted to N = 10, 30, 110, states z and the normal approximation, names the thinnest point (N = 110, comparator syn2, 18 cached replicates against
  30 control populations, one set of populations), and reports N = 390 as not below (control above the comparator, z = -3.8). The remark that taking the
  lowest of four means makes z conservative for "below every other" is right in direction (the minimum of noisy means is biased downward).
- 04-M17 -- OPEN, not scored (hygiene, programmer, render batch) -- tracked " N" duplicates for the chapter are still in `git ls-files` (typ 2.json,
  two multilocus pngs, two typst svgs, `docs/04-population-sizing 2.html`, `man/f1_sizing 2.Rd`, ten `.claude/review/04-population-sizing/* 2.md`). Unchanged
  from it2; not a failure of the text.

DISQUALIFYING FAILURES

None.

NON-DISQUALIFYING OBSERVATIONS

- **04-M20** 04:857-865 -- the "more than two s.e." claim at N = 110 (z = 2.14) is a normal approximation on one set of 30 control populations against 18
  cached replicates, tested at three sizes with no adjustment for the three. By hand with the rounded table values a Welch t (df about 46) gives a
  two-sided p of about 0.03 at that size; it would not survive a Bonferroni factor of three. The text declares the margin as the thinnest, the
  approximation, the single set and the restriction of the inference to the sizes where z > 2, so it is a declared limit of a qualitative inference that
  already leans on N = 10 and 30 (z 4.5 and 5.3). One observation; with M17 unscored the accumulation is below the threshold of three.

WHAT WAS VERIFIED

- Chapter knit from the current qmd: `knitr::knit("ch04.Rmd")` in `scratchpad/ch04/v3`, 39.9 s, no error or warning, all `stopifnot` pass.
- Cached data unchanged: `md5 book/data/f2_results.csv book/data/f2_multilocus.csv` -> 2ead873d..., cd03bed3...; `git status --short book/data` empty.
- Control table (knit): D_bulk0 0.8006, 0.9232, 0.9699, 0.9848; se_bulk0 0.0099, 0.0026, 0.0011, 0.0005; lowest cached other 0.8472 (syn2), 0.9391 (syn2),
  0.9730 (syn2, n_rep 18, sd 0.003527), 0.9805 (syn2, n_rep 10); z 4.4504, 5.3036, 2.1400, -3.8269; shares 0.6203, 0.5067, 0.2806, 0.1106. Cache read
  independently (`w.R`): same lowest comparators and n_rep. Welch check at N = 110 with rounded inputs: t = 2.21, df 46, p = 0.032.
- Syn2 the lowest non-bulk scheme at 20 of 20 grid sizes (`w2.R`, from `f2_results.csv`).
- Algebra by hand: E[D] = 1 - 4 Var(p_hat), Var(dosage) = (1 - H)/4 at p0 = 1/2, so E[D] = 1 - (1 - H)/N; the opening and the roxygen restate it only
  "without distortion", the case checked in tbl-sizing-verify-diversity. H = 2^-3 = 0.125 for F4 from F1.
- Roxygen and Rd text of `run_scheme()` read; both equal; ASCII (`grep -P '[^\x00-\x7F]'` empty).
- `book/downloads/04-population-sizing.R` contains `z_below_other` (7 hits): regenerated.

NOT VERIFIED

- Lee 2002, Winkler 2003, Falque 2009, Lu 2002, Sedcole 1977, Haldane 1919: abstract-level or unreached (it1-refs); flagged in the chapter where used; no number
  rests on them. Not decisive.
- Fresh quant-refcheck report for the citations: none supplied; teuscher2007 and broman2012 read in it2.
- Figures not viewed (form: quant-editor). Alt-text pass fractions over many seed sets not re-run.
- Per-set distribution of N95 over locus sets, fallback frequency of `max_try = 60`, drag at a distorter: stated in the chapter as not measured; neither was.
- No render was run (part close); docs/ and _freeze are stale by design.

FINAL OPEN-ID LIST

- Writer: none.
- Programmer: 04-M17 (git rm of tracked duplicates, render batch), unscored.
- Owed to later chapters (not scored here, from it2): 04b (04b:54-56, 756-760, 1011-1016, 1071-1078, 568), 04c:799-800, 05:21-26, 90-notation:446, 08:418-419,
  THREAD entry 04.
