# 04c-alphasimr-pipeline -- round 2, iteration 3, verdict

Scope: only the diff made after the it2 approval. The it2 text is the copy `ch04c/it2/s1/04c.qmd` in the scratchpad; I diffed it against `book/04c-alphasimr-pipeline.qmd` (307 diff lines, all read). Consumed: `it2-verdict.md`, `editor.md`, `editor-response.md`. Not supplied: it3 refcheck or continuity reports. The citation edits are internal cross-references only, checked below.

Two fresh executions by me (`knitr::knit()` on copies, separate `Rscript` processes, scratchpad `ch04c/it3/k1` and `k2`, `_common.R` identical to `book/_common.R`, installed `hybdiv`): no warning, no error, every `stopifnot` held. The founders differed (e.g. pooled gene-diversity `t` -6.8 / -5.4, response product `t` 15.6 / 17.9, `GD_T` at split 1000 0.331 / 0.332, `cor_perse_GCA` 0.955 -> 0.895 / 0.952 -> 0.893). In both, the Step 8 conditional sentences rendered the branch "all three differences positive and beyond ... responds", "at least one is also beyond the Bonferroni point ... spends more ... with the correction" and the accuracy sentence "within both points"; every printed number in these sentences was read against the printed table (k1: `mean_tc_A` +2.52 against 2.525, smallest response `t` 14.2 against 14.249, `gd_elite_mean` -0.017 and t -6.8 against row 6, ratio 1 against 0.017/0.017). The branches that neither knit rendered were read as text (below).

VERDICT: APPROVED

## PREVIOUS IDS

- 04c-M16 -- CLOSED. (a) 04c:2276-2279: the diversity conditional now has four branches decided by sign and by point (`gd_more` = selected minus control < 0, per pooled statistic; `sig_bonf`, `sig_paired`). Each branch is correct as text: Bonferroni and lost more -> "spends more ... with the correction"; unadjusted only and lost more -> "unadjusted suggestion ... correction does not support"; significant with the selected arm keeping more -> "opposite sign ... which this design does not explain" (reachable only when no significant pooled statistic has the asked sign, because the second branch precedes it); nothing significant -> "no evidence, at either point". "An unadjusted suggestion" can no longer print when no `t` is beyond the unadjusted point. `gd_more` is indexed by the same names as `sig_*` (rows of `rep_tab`), so the element-wise `&` is aligned. (b) 04c:2262: the unconditional "responds" is inside the conditional; "responds" prints only if all three differences are positive and beyond the unadjusted point, otherwise "this render does not show a response". Correct in both branches. (c) 04c:1300 and 1309: three-branch accuracy sentence by `acc_t_unadj` / `acc_t_bonf` (defined in the check chunk, computed from `n_acc` and `nrow(grid)`, the same arguments as the inline `qt()` calls printed just before); the quoted '"No cell is shown to differ"' is printed only when `acc_max_z < acc_t_bonf`, and the other branch states that a cell differing is not attributed to a missing factor or to the surrogate. Branch 2 ("beyond the unadjusted point and within the Bonferroni point") is correct as text and the quotation at 1309 is a shortening of its wording, not a different claim. The chunk is deterministic; both knits printed "within both points".
- 04c-M13 -- OPEN, non-binding, unchanged (clarity/economy/redundancy; chapter now 2508 lines).
- 04c-M15 -- OPEN, programmer, unchanged: `git ls-files | grep -E ' [0-9]+(\.[A-Za-z0-9]+)?$'` still lists five `" 2"` files of this chapter outside `.claude/review/` (`_freeze/.../html 2.json`, `typ 2.json`, `figure-html/fig-alphasimr-cycles-1 2.png`, `docs/04c-alphasimr-pipeline 2.html`, `docs/.../fig-alphasimr-cycles-1 2.png`) plus 14 review `" 2.md"` files (editor E7). `book/downloads/04c-alphasimr-pipeline.R` is current (same mtime as the .qmd, contains `fmt_rn`, `acc_t_bonf`, `gd_more`). To be re-checked after the part-close render.
- Earlier closed IDs (D1-D6, M1-M12, M14): the diff touches none of their text except where noted below; the sentences of D3 (per-site mean at the sites not fixed for opposite alleles, 04c:1953 in the knit) read correctly in both knits and keep both branches correct as text.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- 04c-M13 (open, above).
- 04c-M17 (new, clarity, non-binding) 04c:2227-2229 -- "their correction is the one stated in the Multiplicity paragraph" sits inside the paragraph that opens with "**Multiplicity.**" (2208); the positional "stated above" of it2 was replaced by a pointer that points at its own paragraph. Related, in a branch no execution has rendered: 04c:2263-2264, after the "does not show a response" branch, "What dominance contributes to that response is not tested" has no response to refer to, and a significant negative difference of all three would print "does not show a response" although it shows a negative one (unreachable for selection on a positive trait; the earlier verdict sentences at 2200 and 2216 are sign-blind in the same way, unchanged from it2). Neither alters a conclusion of any render.
- 04c-E4 (editor, not done by the writer): static YAML numbers in captions and `fig-alt` ("cycle 1 to 4", "1000 QTL", "60 inbred founders", "30 pool-A lines", "20 draws", "4000 replicates"). Spot-checked against the chunk constants (`n_cycles` 4, `n_split_draws` 20, `n_mc` 4000): consistent in this configuration; a maintenance risk, not an inconsistency.
- Counting by the three non-disqualifying criteria (clarity/economy, notation, redundancy): clarity (M13, M17) and redundancy (M13) are open, notation none, so two criteria and below the threshold of three.

## WHAT WAS VERIFIED

- Diff of it2 against the current text, all 307 lines: the changes are exactly those listed in `editor.md`/`editor-response.md` (positional pointers, two anchors, E1 enumeration, E2 citations, `fmt_rn()`, `resp_m`/`gd_m`/`gd_more`, `acc_t_*`, the two inline conditionals); no chunk label added, renamed or removed, no `set.seed`, no RNG call, no seed or numeric constant moved.
- `fmt_rn()` (04c:17-23): `Rscript ../fm.R` in `ch04c/it3/k1` on a 4 x 3 matrix: `fmt_rn(m, "h", 3)` has the same rounded numbers as `fmt(m, 3)` (`all.equal`/`identical` on the numeric block), first column equal to `rownames(fmt(m, 3))`, names `c("h", colnames)`, row names reset to 1..4. The function uses no RNG. The 12 call sites (04c:306, 1268, 1414, 1664-1668, 1684, 2074, 2086, 2101) change only the last, printing expression of each chunk (diff). The writer's "11 tables" counts one fewer than the 12 call sites; the editor's own list also gives 12; immaterial.
- Printed headers in both knits: `engine` (@tbl-alphasimr-ld), `cell` (-jensen), `index` (-index), `split` x5 (-split a-e), `statistic` (-contrast, -paired a), `pools` (-paired b), `pool_arm` (-loss); none collides with a data column (`sw_mean[, cols_*]` excludes `split`). Captions agree: `cap_split` "row `split_<s>`", `cap_paired` "(a) Per statistic ... (b) pool-A and pool-B ...", `cap_loss` "per pool and arm", jensen "row `t<testers>_r<reps>`" of the accuracy table, ld "The `runMacs` row". No prose names the first column or row names.
- Cross-references: `grep -oE "@(sec|tbl|fig|eq)-..."` on the chapter gives 86 distinct targets; script `ch04c/it3/res.sh` finds a heading id or chunk label for every one (subtable suffixes `-1`, `-2`, `-4` resolved against their parent label), including `sec-response-weights` (`02b-response.qmd:857`, `## What `weights = NULL` is assuming {#sec-response-weights}`), `sec-alphasimr-testers` (04c:1123), `sec-alphasimr-trajectory` (04c:1959). `grep` shows the three ids defined once each. `04e` still quotes the unchanged heading text "How many testers, how many locations". "Evidence and practice" part (04c:92, 2495) matches `_quarto.yml`; the Step 8 pointer "The trait is rescaled draw by draw" (04c:1883) matches the bold text at 1527.
- Remaining "above/below" in the chapter: comparatives and code comments only (grep).
- Branch reading as text of the never-rendered branches: see M16 (a)-(c) above; the per-site-mean branches and the ceiling branches (04c:2370) are unchanged in logic from it2 and read correctly.

## NOT VERIFIED

- A positive `stage2_select()` ceiling in this iteration: both of my knits gave the non-positive branch (the writer reports a positive one in `w2`); the sentence is unchanged in logic from it2 and hedged, not decisive.
- The figure image `fig-alphasimr-cycles` and the Typst/HTML rendering of the renamed table headers (width fit reported by the editor/programmer): not viewed by me; form belongs to `quant-editor`.
- `devtools::test()` and `R CMD check`: not run (no `R/` change in this diff).
- Falconer & Mackay locators, Hallauer et al. (2010), Sprague & Tatum (1942), Smith (1936), Hazel (1943), Comstock et al. (1949): unchanged from it2, declared in the text as unchecked, non-decisive.

## OPEN, BY OWNER

- Writer: M17 (optional, non-binding), M13 (non-binding), E4 (not done, consistent now).
- Programmer: M15 (five tracked `" 2"` files of this chapter after the final render; `git rm` is the caller's); re-run `make_downloads.R` after any further `.qmd` edit.
- Owed to other chapters (unchanged): C7 -> 05, C10 -> 04d / 11c / index / CLAUDE.md (user decision), C14 -> 90 (the $t$ row; E3 symbols of the AlphaSimR table).
