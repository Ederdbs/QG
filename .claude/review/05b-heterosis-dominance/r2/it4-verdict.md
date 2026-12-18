# 05b-heterosis-dominance -- verdict, round 2, iteration 4

Text judged: `book/05b-heterosis-dominance.qmd`, md5 `3929635a25222fb1023c9e03257f9bef`, branch `review-round2`. Scope: the diff against the text approved in iteration 3 (md5 `64c0536248d418200c2fff25bd33b1c2`) and what depends on it. Bare `NNN` locators are lines of the current file. No new refcheck or continuity report was supplied.

VERDICT: APPROVED

## PREVIOUS IDS (re-review only)

None open after iteration 3. 05b-D28, D29, M21, M27, M28, M29, M30 stay CLOSED; the diff does not reopen them.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

None.

## WHAT WAS VERIFIED

Scratch directory `<scratchpad>/ch05b/it4/` (`cmp.py`, `run.R`), package loaded from the working tree with `pkgload::load_all`, never run from `book/`.

- Diff scope: `diff -u` of the iteration-3 copy (md5 as above) against the current file, read in full. 51 chunks before and after.
- Equations: the 21 display equations, compared pair by pair after removing `\;`, `\!`, `\,`, `\\`, `&`, `\qquad` and the `aligned` environment, have 0 mismatches in content or label. This covers eq-het-split, theta-ab, id, distance, bn-total, bn-halves, alignment, expansion, sca-dc and var-bn. Pandoc to Typst compiled them without error and the page was read. Inline: `$1/25$` (1071) and the `\;` to `\,` change in the E[H] expression (1086-1087).
- Numbers: no literal number in the prose and no inline R expression added, removed or altered (counted on both versions).
- Code: non-`#|` lines differ only in `fig-heterosis-sweep` (grid and tick gap), `tbl-het-alignment-identity` (`kv(..., 5)`), the unit string of `tbl-het-step1-noninbred` and the display of `tbl-het-step6-testers`.
- Knit: `knitr::knit` of both versions with `error = FALSE` ran to the end, so every `stopifnot()` passed. `al`, `ts`, `rl`, `F_peak_axis`, `y2`, `d` and the alignment ratio are `identical()` between versions. Output differences: the identity values 32.94521 / 32.94521 now in a table (equal to the independent-row divergence 32.945 of `tbl-het-alignment`); `$d_k$` in unit cells; the tester table with the same values and `mc_se` 0.0003 for the former 3e-04; the wrapped negative inline values print the same numbers.
- Captions: pool seed 1, `fst` = 0.15, gamma(2, 4) and seed 4 of `fig-heterosis-alignment` match the setup chunk and its assertions (15-19); `d` is assigned only there, so the `d_k` description of `fig-heterosis-relocation` matches too. The evaluated alignment caption prints 1.54. Removing `\\,` from three captions changes no expression.
- Figures (knitr PNG): the sweep shows all six ticks and horizontal grid lines under the data; the relocation figure shows the flat top of the GCA curve cited at 1580.
- Pointers, each read at its target: 32 Preface (`index.qmd` ties heterosis to pool divergence); 38-39 `GD_T` (316-319, 347) and `theta_AB` (398-406) are both inside @sec-heterosis-identity; 45 "derived below" removed; 118 and 171 scope unchanged; 602 shared term of eq-het-split (the p_A = p_B = p reading is stated at 483-484); 920-921 budget argument at 534-540; 1040-1041 tbl-het-alignment; 1243 and 1351 eq-het-gca-sca; 1317 eq-het-gca-sca-terms; 1395 "this derivation" (tester-mean paragraph); 1490 sampling model declared at 1448-1451; 1519-1520 expected total used at 1743-1745; 1580 figure; 1634 `chk-het-sca-gca-ratio` asserts the fall on the grid; 1723-1724 offset in tbl-het-gca-peak; 1999 and 2062 draw and ratio are in tbl-het-step1-noninbred; 2611 tbl-het-step7-spread and -location; 2779 `chk-het-plan-split` asserts both decompositions and `GD_T = 1 - theta_S` on two selections.
- 962-972: the new sentence, label and caption describe what the chunk computes.
- 1259: the attribution to @sprague1942 and @griffing1956 names the two keys already cited for the same concept at 1231; no attribution added beyond them.
- Cross-references: 119 distinct `@eq-/@tbl-/@fig-/@sec-` keys of the chapter all resolve in `book/*.qmd`; no duplicate definition. No hard-coded table number in the chapter.
- Download: `book/downloads/05b-heterosis-dominance.R` is identical to a fresh `knitr::purl` of the chapter from the setup chunk to the footer.

## NOT VERIFIED

All non-decisive.

- Full HTML and Typst render of the chapter (table captions, the kable table, figure height in Quarto) -- not rendered here; only the display equations were compiled in Typst. The book render is due at part close.
- Sprague and Tatum (1942), Griffing (1956) -- not read; iteration-1 refcheck grades both ABSTRACT.
- Items listed as not verified in iteration 3 -- unchanged by this diff.
- `devtools::test()` and `check()` -- not rerun.

## OWED OUTSIDE THIS CHAPTER (not blocking)

- `book/90-notation.qmd:707-708`: "paid for exactly out of the within-pool term" contradicts 05b:919-921 (05b-E15, deferred; confirmed in the current file).
- `book/08-pipeline-stages.qmd:87,211`: Trap 1 and Trap 3 headings carry no section id (05b-E16, deferred).
- The remaining items of the iteration-3 list were not rechecked.

## OPEN IDS FOR THE FIX STEP

None.
