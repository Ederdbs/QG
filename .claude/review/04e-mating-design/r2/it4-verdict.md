# 04e-mating-design, round 2, iteration 4 (short diff check)

VERDICT: APPROVED

PREVIOUS IDS
- 04e-M40 -- CLOSED -- the text now says the guard of 2 "was set after the thirteen seed values below had been seen", that it is "a threshold, not a bound fixed beforehand" and that it does not guarantee a seed not run passes; "at every seed run" became "at each of those thirteen seeds, the seeds from which the guard was chosen". The disclosure is in the chapter (04e:1905-1907, 1916). Residue recorded as M43.
- 04e-M41 -- CLOSED -- Result 3 headline (04e:146-148), the sentence after it (155-156), crosscheck row 5 (1459), decision step 4 (1736-1740, both sentences): every one now says "in the point estimates" / "not distinguished" and carries "not excluded", matching the hedge of tbl-mating-cdmean (04e:1331-1335: differences up to about 2 x s.e. are not excluded). No new overclaim. Meaning change is the intended one: result (point estimates, non-distinguishable) separated from the interpretation. The Interpretation paragraph (04e:1360-1364, "not from the genomic arm rising") is untouched; it keeps its own scoping a few lines below ("does not show that CDmean picks better lines ..."), as approved in iteration 2.
- 04e-M42 -- CLOSED -- the callout (04e:203-208) lists mating_offsets_seeds.csv: in-repo, produced by `regenerate.R mating_offsets`, opt-in by name, about 8 min, not part of sparsex, read without re-running. Checked against the header of regenerate.R in iteration 3. "The core sweep was regenerated in December 2026" keeps its antecedent (the sentence about mating_core_sweep.csv).
- 04e-M13 -- still OPEN, owner render batch, not a defect of the text, not counted (as in iterations 2 and 3). book/data/mating_offsets_seeds.csv is untracked in git status and must be committed with the chapter, or a clean clone fails at book_data().

DISQUALIFYING FAILURES
None.

NON-DISQUALIFYING OBSERVATIONS
- 04e-M43 04e:1915-1916 -- "A check outside this chapter's data, run in review on eleven further seeds, also gave pooled z above 2." Honestly labelled as outside the chapter, and true: my own run in iteration 3 (seeds 13-23, pooled z 2.81 to 8.49). It is however not reproducible from the repository, quotes no number, and is a review-process remark in a book. It does not carry the claim (the claim rests on the printed range over the thirteen stored seeds and on c = 10), so it does not reject. If the author wants a published out-of-sample statement, it needs a stored file and a regenerate target like the thirteen seeds; otherwise the sentence adds nothing the chapter relies on. Accumulation: M43 alone (M13 not counted); below the threshold of three.

WHAT WAS VERIFIED
- Diff sentences read in the .qmd at the lines above, against it3-response.md "Iteration 4" rows.
- Knit: `pkgload::load_all("..")` + `knitr::knit("04e-mating-design.qmd")` from book/, output to /private/tmp/claude-501/s/400852665412/scratchpad/it4v/out.md (1983 lines): no error; every stopifnot chunk passes (the knit would have stopped). Rendered text reads "pooled z from 2.67 to 5.24, above 2 at each of those thirteen seeds, the seeds from which the guard was chosen"; the callout and headline render as written.
- References: script over book/*.qmd: every @sec-/@tbl-/@fig-/@eq- target of 04e resolves (the five fig- ids the regex missed, fig-mating-acc-c, -acc-hybrids, -frontier, -gain-cost, -genomic, are defined with `#fig-...` after fig-alt in image attributes; fig-mating-acc-c checked by grep, line 960).
- The eleven-seed statement: not re-run this iteration; it rests on my iteration-3 run (it3-verdict.md, WHAT WAS VERIFIED), pooled z 2.81 to 8.49 at seeds 13-23.
- Side effect to disclose: the knit wrote three figure files into book/figure/ (fig-mating-decision-1.png, fig-mating-grids-1.png, fig-mating-testers-1.png, created 09:19 today); I deleted those three. book/figure/fig-ne-par-at-fixed-theta-1.png (15 Dec) was not mine and is left.

NOT VERIFIED
- That Quarto (not knitr) renders the chapter and that docs/ and book/_freeze/ are current: render batch (M13).
- That `regenerate.R mating_offsets` rewrites the csv byte for byte (iteration 3: seed 1 reproduced, target not run).

APPROVED
