# 04b-backcross-introgression -- round 2, iteration 3, verdict

Chapter: `book/04b-backcross-introgression.qmd` (1579 lines, uncommitted, not re-rendered).
Read: it2-verdict, it2-response, the whole chapter text changed since it2 (diff of the it2 knit copy `v2/ch.Rmd` against the current file: sections "Three criteria", `tbl-bc-pergene`, `tbl-bc-s0-index`, "Where this connects", "Assumptions", `tbl-bc-alpha`), the it3 knit output. No it3 audit, refcheck or continuity report was supplied; the it1-refs report stands for criterion 7 (no citation text changed in this iteration). Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch04b/v4/` and `v5/`. `run_mabc.R` not run. R never run with `book/` as working directory.

VERDICT: APPROVED

## PREVIOUS IDS (re-review only)

- 04b-D6 -- CLOSED -- the summary sentence of "Where this connects" (04b:1374-1384) now says what the tables carry: not met at 60-400 plants (unpaired runs, upper limits below 0.95, asserted at 04b:469), not certified at 400-4000 plants (paired runs, point estimates 0.867 to 0.940, "the interval at 4000 plants containing 0.95"), "depends on the index in these runs". The s = 0 paragraph (04b:778-794) replaces "does not show a plateau" by the 2000/4000 comparison (0.937 vs 0.940, difference 0.003 below the binomial s.e. 0.014, "neither a plateau nor a continued rise"), gives the Clopper-Pearson interval [0.907, 0.964] at 4000 containing 0.95, says the criterion is "not certified ... and it is not shown to be below it either", and states that the point estimate lies 0.010 below 0.95 "for this seed scheme and another could fall on either side". The seed dependence I found in it2 is therefore disclosed at the place where the strength of the claim was set, and the claim no longer exceeds the table. Fresh seed family (3300000 + N, 300 replicates, `v4/s0c.R`): rec_drag P(IBD) 0.840 / 0.917 / 0.930 at 400 / 2000 / 4000, Clopper-Pearson at 4000 [0.895, 0.956] (contains 0.95), at 2000 [0.879, 0.945]; the same picture as the chapter (index-dependence, not certified, not shown below at 4000).
- 04b-M12 -- CLOSED -- "by identity" gone (04b:369-376); the expectation form is stated as expectation only, and the realised gap is computed from the cell's own `rpg`: my recomputation from `mabc_uniform.csv` (rec_drag, k = 4, s = 0.60, BC3) gives realised mean IBD below 1 - (1 - s)(1 - rpg) by 0.0071 to 0.0112 (chapter: 0.007 to 0.011), IBD 0.946 to 0.964, D 0.072 to 0.107, D <= 0.25 for IBD_E >= 0.90.
- 04b-M13 -- CLOSED -- the two estimates of the (rec_drag, 400, s = 0) cell are named as one cell (04b:766-773): 0.822 [0.786, 0.855] (411/500) against 0.867 [0.823, 0.903] (260/300); my z of the difference is 1.72, intervals overlap, the overlap is asserted in the chunk (04b:752-753), the difference is read as Monte Carlo error, and the index comparison is confined to the paired table.
- 04b-M14 -- CLOSED -- "only criterion that a large population can buy" replaced by "still binding at the larger sizes of this scan under `rec_drag`" and the sentence that foreground loss and, at s = 0, the IBD shortfall also fall with N (04b:403-408).
- 04b-M15 -- CLOSED -- (a) captions of `tbl-bc-pergene`, `tbl-bc-s0-index` and `tbl-bc-alpha` are built by `sprintf` from the chunk variables `n_pg`, `seed_pg`, `n_s0i`, `seed_s0i`, `n_sub`, `n_sets`, `n_a`, `n_unr`, `n_cv`, `m_a` and from `MB`/`mabc_opt`/`expected_donor()`, so the typed counts can no longer disagree with the computation; the rendered captions in the fresh knit (`v5/ch.md`) read as intended (500 subsets, 100 sets, 300 replicates, seeds 777000 and 555000, donor dosage 0.0625). What remains typed in them (k = 4 / "Four genes", s = 0, uniform schedule) are design inputs, which the chapter's own rule (04b:1355-1358) allows. (b) the "20 independent seed schemes" comment and the "fails in about half" remark are gone (grep: no "20 independent", no "seed famil"); the comment now asserts inequalities for the one seed scheme only.
- 04b-M16 -- CLOSED -- the clause about the original, wrong conclusion is replaced by a pointer to `tbl-bc-pergene` (04b:602-603); no repair history in the argument.
- 04b-M17 -- CLOSED -- the sentence on field-area practice is gone; 04b:1248 keeps only the conditionality of the sizes on the assumptions.
- R6 -- OPEN for the programmer (unchanged): `git ls-files` lists 288 tracked ` N` duplicates in the repository, among them `book/_freeze/04b-backcross-introgression/execute-results/typ 2.json` and nine `.claude/review/04b-backcross-introgression/* 2.md`; removal needs state-changing git in the render batch. Not a content failure.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- **04b-M18** 04b:775-777 -- in the inference sentence the IBD criterion is "the one `rec_drag` fails slowly"; the next paragraph (04b:784-790) establishes that at 4000 plants the criterion is neither certified nor shown to be below 0.95. "Fails" is the point-estimate reading and is stronger than the interval at the largest sizes; the paragraph that follows circumscribes it, so the chapter does not contradict itself, but the sentence that carries the lesson is worded more strongly than the evidence. One item; below the threshold of three.

Accumulation: one non-disqualifying failure; does not reject.

## WHAT WAS VERIFIED

- Fresh knit of the current file from a scratch copy (`v5/ch.Rmd` = copy of the file as of this review, installed `hybdiv`, data and figs symlinked, `knitr::knit`): no error; every `stopifnot` of the chapter passes, including the new interval-overlap assertion for the (rec_drag, 400, s = 0) cell, the `tbl-bc-s0-index` inequalities and the `tbl-bc-alpha` guards. Tables of `v5/ch.md` identical to `v3/ch.md` (writer's knit; `v3/ch.Rmd` also identical to the current file, empty diff): s = 0 table (0.532 / 0.782 / 0.822 at 60 / 200 / 400, upper limits 0.576 / 0.817 / 0.855), `tbl-bc-s0-index` (rec_drag 0.867 / 0.880 / 0.937 / 0.940; rec_bg P(IBD) 1.000 at all four; P(both) rec_drag 0.850 / 0.880 / 0.937 / 0.940, rec_bg 0.737 / 0.887 / 0.953 / 0.997), `tbl-bc-pergene` (rec_drag pooled 0.987 / 1.000, per gene 0.500 / 0.847), alpha 0.423 / 0.951 / -0.035.
- M12 numbers and interval arithmetic (`v4/m12.R`, from `book/data/mabc_uniform.csv` and `qbeta`): see M12, M13 above; Clopper-Pearson for 282/300 [0.9068, 0.9641], binomial s.e. at 0.94 with n = 300 equal to 0.0137; 281/300 (2000 plants) [0.9029, 0.9614].
- Independent seed family for the s = 0 claims (`v4/s0c.R`, seeds 3300000 + N, recipe of `bc_cell`): see D6 above; no result contradicts a statement of the chapter as now worded.
- Captions agree with computed values: `tbl-bc-pergene`, `tbl-bc-s0-index`, `tbl-bc-alpha` captions (fresh knit) against the chunk variables; "Where this connects" numbers computed inline from `s0`, `s0i`, `MB$P` (400 to 4000, 0.867 to 0.940, 60 to 400).
- No tracked-data change: `git status` shows no modification under `book/data` or `book/figs`; md5 of `mabc_uniform.csv` 86712357984a0d76ead703a1247782a9 and of `mabc_policies.png` 550aee14fea2bfd5b4254d3e32d2aceb equal the it2 record (index_comparison and sizing files not modified per `git status`).
- Statements removed: no "by identity", no "only criterion", no "sort of result", no "original -- and wrong", no 20-family claim remain (grep).

## NOT VERIFIED

- `devtools::test(filter = "mabc")` and the roxygen/driver text: not rerun in this iteration (no change to `R/`, `tests/` or `inst/scripts/` content was part of the changed text); rely on the it2 run (PASS 55, FAIL 0). Non-decisive.
- Haldane eq. 3 p. 304, Hospital 2001, Falque 2009, Holding 2008, Lu 2002 attributions: as in it1/it2, from the it1-refs report; nothing changed in this iteration; non-decisive and hedged by the chapter.
- Rendered HTML/Typst, `_freeze/`, `docs/` consistency, `book/downloads/04b-backcross-introgression.R`: the chapter has not been rendered or re-purled in my view (`docs/04b-backcross-introgression.html` shows a six-line diff of unknown origin); belongs to the render batch, not to this verdict.
- Interference direction and the 5 cM lattice effect on drag: not computed; the chapter states this.

## OWNERS

- 04b (writer): nothing disqualifying; M18 is a wording residue at the author's discretion.
- Programmer: R6 (`git rm` of the tracked ` N` duplicates, 04b among them), re-execution, `make_downloads.R`, full render and the post-render sweep at part close.
- Needs the user's permission: nothing. No finding requires regenerating `book/data/mabc_*.csv` or running `inst/scripts/run_mabc.R`.
