# 00-hybrid-programme -- round 2, iteration 3 -- verdict (re-review of the post-approval diff)

Text judged: `book/00-hybrid-programme.qmd`, working tree on `review-round2`.
Scope: the changes since `it2-verdict.md`. These were isolated by diffing the iteration-2 knit source (`scratchpad/it2/ch00.Rmd`, identical to the iteration-2 chapter except for the `source()` path) against the current file. That gives 24 changed hunks, all of them listed in `editor.md` and `editor-response.md`.
Inputs read: `editor.md`, `editor-response.md`. Recomputation was done in `scratchpad/it3/`, never with `book/` as working directory.

```
VERDICT: APPROVED
```

## PREVIOUS IDS

- 00-M12 -- CLOSED -- 00:421-426. SS $H_e$ is now read correctly against Table 2 of @kadoumi2025:
  - 0.278 in era 0, 0.281 in era 4, and a range of 0.272 to 0.290 over the five eras. The SS column, re-read from `kad.xml`, is 0.278 / 0.284 / 0.272 / 0.290 / 0.281.
  - The "20.76 %" ambiguity is no longer copied; it is stated. The two readings are 22.3/1.2076 = 18.47 (relative) and 22.3 - 20.76 = 1.54 (points), so "near 18.5 %" and "near 1.5 %" are correct.
  - "MAF below 0.05" is the source's own definition of "extreme-tail markers" (`kadoumi.txt` l. 63: "proportion of markers with a MAF below 5% ... labeled 'Extreme-Tail Marker'"). The source sentence is at l. 89.
- 00-M13 -- CLOSED -- 00:632-635. The relative clause "1 for an inbred line and 0.5 for an individual heterozygous at every marker" now attaches to $s_i$, and both values are correct: $s_i = (1 + F_i)/2$ with molecular $F_i \in \{1, 0\}$. The definition of the molecular $F_i$ follows and is unchanged. The IBD counterexample (0.818) is unchanged.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

None new. Nothing from iteration 2 is still open.

## Changed text checked (no finding)

- **00-E2 renames.**
  - 00:157-158, $\eta \to \zeta$: the epistatic row effect is unchanged.
  - 00:197-218, $h_i \to g^{\text{add}}_i$ and $\kappa_\pm \to C_\pm$. The rename is complete: no $h$, $\kappa$ or $\eta$ is left in the chapter (grep). The display and the two conditions after it (00:214-218) use the new names consistently.
  - $g^{\text{add}}_i$ does not collide with $g^A_i$ (00:121).
  - $C_\pm$, $\zeta$ and $g^{\text{add}}$ occur in no other `book/*.qmd` (grep).
- **Table** (00:229-236). The header is now "Activity" and the caption is "the activity at each". The S4 cell, "hybrid mining: selecting single crosses", agrees with the figure's S4 box ("select single crosses") and with 00:238-239. 08:4 quotes "S4 hybrid mining", which is still a prefix of the cell. No contradiction.
- **Figure** (00:284-325). `loss(80, 61); loss(80, 3)` was drawn from the current chunk at 6.5 x 4.4 in. Both recycling triangles sit on the horizontal dashed recycling segments. They are clear of the S1 boxes, the labels and S4. S1 and the trial box carry none.
  - The new alt text ("Red triangles mark S2, S3, S4 and the two recycling paths; S1 and the trial box carry none") matches the drawing.
  - The caption ("within a pool at S2, S3 and recycling; at S4 ...") is unchanged and matches the drawing.
- **Positional wording replaced by cross-references.** Each target exists and says what the pointer claims:
  - 00:101-102 -> @sec-hp-popgen. $GD_{WI} = 0$ is at 00:489 and $F_{(ab)} = f^L_{ab}$ at 00:651, both inside that section (00:442-839).
  - 00:448 -> @eq-x-freq (01:56). It defines $x_{ik} = M_{ik}/2$, the quantity meant.
  - 00:637 -> "the Monte Carlo check of @eq-hp-ibs-ibd". This is the `hp-ibs-ibd` chunk, whose `ibs_base` the inline value uses.
  - 00:675 -> departure 3 of @sec-hp-not-animal. Item 3 at 00:858-860 is "the coancestry ... is a quadratic form in how often each parent line is used".
  - 00:715 -> @eq-hp-drift. $H_t$ is defined right after it.
  - 00:583: "derived in the text" is true; the derivation is at 00:562-574.
  - 00:31 and 00:275 are wording only.
- **Unit spacing** at 00:417 ($-2.33$ %) now matches 00:424.
- `book/downloads/00-hybrid-programme.R` contains the new prose and the new `loss()` line (grep: 6 hits on the changed strings), with the same timestamp as the chapter.

## WHAT WAS VERIFIED

- **Scope of the diff.** `diff scratchpad/it2/ch00.Rmd book/00-hybrid-programme.qmd`: the only differences are the hunks listed above, plus the `source()` path line.
- **D3 identity under the new symbols.** R with seed 7, n = 50 and correlated $g^{\text{add}}, g^{(1)}, g^{(2)}$: the left side is 0.7584598 and the right side is 0.7584598. This is the same algebra as iteration 2 (0.9822258 on the chapter's own draw), with the symbols renamed.
- **Kadoumi numbers.** `kad.xml` Table 2, SS column: 0.278, 0.284, 0.272, 0.290, 0.281, so the range is 0.272 to 0.290. In R, 22.3/1.2076 = 18.46638 and 22.3 - 20.76 = 1.54. `kadoumi.txt` l. 63 (the definition of P[MAF < 0.05]) and l. 89 (the 20.76 % sentence) were read.
- **Figure.** The chunk body at 00:288-325 was run with `book/_common.R`'s palette and written to `scratchpad/it3/fig.png` (150 dpi), then inspected visually. The triangle placement is as described above.
- **Labels.** Each label is defined exactly once: `sec-hp-popgen` 00:442, `eq-x-freq` 01:56, `sec-hp-not-animal` 00:840, `eq-hp-drift` 00:722, `eq-hp-ibs-ibd` 00:572, `sec-f-molecular` 01:213, `sec-hp-inbreeding` 00:643.
- **Iteration 2's knit.** It is not repeated. No computing chunk changed except the two `loss()` coordinates and the `fig-alt` line, and neither feeds any inline value or assertion.

## NOT VERIFIED

- 00-B2, 00-B3, 00-B4. These are unchanged from iteration 2: declared unverified in footnotes, and not decisive.
- The rendered HTML and Typst output: no render was run. The Typst layout of the widened S4 table cell, and whether the `hp-drift` echo stays a console echo, are for the close re-render. Neither is decisive for content.
- The continuity follow-ons owned by other chapters (iteration 2 list; 00-E3 -> 90) are outside 00 and were not re-checked.
