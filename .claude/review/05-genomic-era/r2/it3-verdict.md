# 05-genomic-era -- round 2, iteration 3, verdict (quant-head)

VERDICT: APPROVED

Text judged: `book/05-genomic-era.qmd` (2490 lines), only what changed since the it2 verdict (writer M12-M15, E5; editor form pass) and what depends on it. Read: opening of Step 6 (1820-1840), "Four readings" paragraph (425-445), the equivalence section (520-575), Step 6 seeds chunk and Result (1950-2035), Warning sign / Threshold (2085-2115), rank paragraph (2241-2250), `tbl-era-lenses` caption (186), checklist (2457-2483). No chunk code changed except the inline-R numbers of the Step 6 Result.

## PREVIOUS IDS

- 05-M12 -- CLOSED. Step 6 opening now says the identity @eq-het-wi-hyb needs inbred parents and the complete factorial and no assumption on dominance; the inference "a gain in GD_BS is not a gain in the total" is attributed to the neutral trade `GD_T + GD_BS = 1 - theta_AB` (flat dominance, @sec-heterosis-flat), with the reason the identity alone does not give it. Re-derived: `GD_BS = f~ - f-bar = (theta_A+theta_B)/4 - theta_AB/2`, `GD_T = 1 - f-bar`, so `GD_T + GD_BS = 1 - theta_AB`. Correct.
- 05-M13 -- CLOSED. Re-knit (below): live text reads "-31% to 17% of its excess over the random-subset mean" and "4 of 20 draws lie outside 2 s.d. ... against about one expected" (two-sided normal 4.6% x 20 = 0.9); 16 of 20 within 2 s.d. (z -2.4 to 2.2). Prose agrees with the output. "Not by which lines" is gone in all three places (440-442 "mostly ... not all of which lie within 2 s.d."; 1962 sets up the test only; 2016-2018 "mostly the concentration of usage, with a smaller contribution of which lines ... that these twenty draws do not size"). The wording is now what the data support (departure of mixed sign, up to about a third of the excess).
- 05-M14 -- CLOSED. Warning sign says drift loss within either pool can produce the same pattern, so the pattern alone is not evidence of divergence; the Ne_lines-over-draws claim is replaced by what @tbl-era-step6-seeds tabulates (9 of 20 theta_A > theta_B, live) and says Ne_lines over draws is not tabulated.
- 05-M15 -- CLOSED. 1950-1953: the 120 comparisons are stated as inside the one founder draw (seed 1) and "repeats of the line choice and not replicates of the draw". Claim stays scoped to five lines of this data set.
- 05-E5 -- CLOSED. G_LA glossed in the `tbl-era-lenses` caption, consistent with the body (721-728, "F_IBD via G_LA": linkage analysis infers transmitted haplotype, needs pedigree and markers).
- M10(a), O1, O2, O3, O4 -- unchanged, OWED elsewhere / process, not counted (package `theta_pools()` roxygen, 11b sentence, 90 rows and one symbol, render batch).
- Counted non-disqualifying failures: 0 (it2: 2). Below the threshold of three.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- 05-M16 (not counted, L) `05:2015-2019` -- "against about one expected if line identity played no part" is a normal-theory expectation over twenty draws that are not independent of the permutation SD estimate (1000 permutations per draw); the margin (4 vs 0.9) is modest. The text gives it as a comparison, not a test, and scopes the interpretation to "at this scale ... do not size". No criterion 3 failure.
- 05-E1 ... E3 (editor, form) stand as the editor left them: callout layout, Typst width of three tables, `formatC` text columns. Not content.

## Form edits: does any change a claim?

- `eq-era-expect` and `eq-era-cov`: `\;`/`\!` replaced by `\quad`/plain spacing, trailing period removed, display labelled. Same mathematics as it2 (the pre-edit text at HEAD has the same terms). Re-derived: `H_t = H_0 + 2 dp (1-2 p0) - 2 dp^2`; with `E[dp | p0] = 0`, `E[dp^2]/(p0 q0) = 1 - E[H_t]/H_0` marker by marker, hence `E[F_drift] = E[F_hom]` under definitions @eq-era-fhom (mean over markers of `H_t/H_0`) and @eq-era-fdrift. The cov equation is unchanged term by term (x = dp/sqrt(p0q0), y = (p0 - 1/2)/sqrt(p0q0), divisor m).
- `eq-era-rank` moved to its own block; statement unchanged. `He` -> `H_e` is notation only (checked: backticked column name `He` untouched).
- "Previous paragraph", "above" and similar replaced by named references: every `@sec-/@tbl-/@fig-/@eq-` key used in the chapter resolves to a label in `book/*.qmd` (scripted check, no MISSING); chunk `era-w1-equals-truncation` exists (1149) and is cited (1155); "remark on the divisor after @eq-era-cov" points to a remark that exists and precedes the table (612).
- Call / Check / Warning sign / Threshold: 28 run-in paragraphs = 7 steps x 4, none fused; wording unchanged in content.
- Checklist table: caption and label added; rows unchanged.
- ROH / BLAS acronym definitions: no claim touched.

## WHAT WAS VERIFIED

- Live re-knit: scratch copy `.../scratchpad/ch05it3/book/ch.Rmd` (copy of the current `.qmd`), `knitr::knit` with installed `hybdiv`, no quarto render: EXIT 0, 50 s, no error or warning in `knit.log`; every `stopifnot()` in the chapter passed.
- Live Step 6 Result (ch.md 2163-2183): F_ST trunc > maxdiv on 20 of 20; theta_A > theta_B on 9 of 20; within 2 s.d. on 16 of 20 (z -2.4 to 2.2); permutation mean 0.044-0.051 above random-subset mean 0.033-0.037 on 20 of 20; departure -31% to 17%; outside 2 s.d. 4 of 20. All equal the prose built from them; the "-31% to 17%" and "4 of 20" (and 16 of 20) are mutually consistent with the Interpretation.
- `GD_T + GD_BS = 1 - theta_AB` and `GD_BS = (theta_A+theta_B)/4 - theta_AB/2` re-derived by hand from the C&T weights used in the chunk's `gbs()` (asserted equal to `gd_partition()` in the chunk).
- Reference resolution (all keys) and structure counts by script.

## NOT VERIFIED

- Rendered Typst/HTML output (equation numbering, table widths, callout page breaks, E1/E3): no render in this run.
- Falconer & Mackay locators, Toro (2014), Comstock chain, mechanism of the half-panel drift excess: as in it2, non-decisive.
- Production-scale behaviour (A8): not run.
- `book/_freeze/05-genomic-era/`, `docs/`, `book/downloads/05-genomic-era.R` stale against the text (render batch, E6/O4; process).

IDs still to fix: none.

APPROVED
