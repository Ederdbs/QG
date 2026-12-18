# 00-hybrid-programme -- round 2 -- form review (quant-editor)

Text: `book/00-hybrid-programme.qmd`, working tree on `review-round2`. The content fixes of this round were kept.
Scope:
- the whole checklist;
- the form items the verdict passed on: 00-X30 (table form) and the triangle and alt-text part of 00-X31.

Constraints:
- no chunk code changed, only one `#|` line;
- nothing committed, no render;
- R was run only from the repo root (`make_downloads.R`) and in the scratchpad (the figure drawn at Typst size).

## 1. Edits applied

### Figures (checklist 1)
- `00:285` `fig-alt` of `fig-hp-cycle` (00-X31, alt-text part). The old text said "Red triangles sit above S2, S3, S4 and the two recycling arrows". The pool-A recycling triangle is below its dashed line. New text: "Red triangles mark S2, S3, S4 and the two recycling paths; S1 and the trial box carry none." It is true for the current drawing and stays true after the move proposed in 00-E1.

### Tables (checklist 2)
- `00:229-236` `tbl-hp-stages` (00-X30).
  - Column header "What is selected" -> "Activity". Every cell names an activity, and the S1 cell names no selected unit.
  - S4 cell "hybrid mining" -> "hybrid mining: selecting single crosses". This is the wording of the figure's S4 box, and it follows from 00:238-239.
  - Caption "what is selected at each" -> "the activity at each".
  - The cells are otherwise untouched, because 08:20-21 quotes them as stage names. "S4 hybrid mining" there is still a prefix of the cell.

### Cross-references replacing positional wording (checklist 5)
- `00:31` "(next paragraph)" deleted. The paragraph follows the list directly.
- `00:101-102` "$F_{(ab)} = f^L_{ab}$ below" -> "$GD_{WI} = 0$ and $F_{(ab)} = f^L_{ab}$, @sec-hp-popgen".
- `00:275` "The recycling described above" -> "The recycling this section describes".
- `00:445` "$x_{ik}$ (below)" -> "$x_{ik}$ (@eq-x-freq)".
- `00:580` footnote: "derived above" -> "derived in the text".
- `00:634` "the base of the chunk above" -> "the base of the Monte Carlo check of @eq-hp-ibs-ibd".
- `00:672` "departure 3 below" -> "departure 3 of @sec-hp-not-animal".
- `00:712` "$H_t$, defined below," -> "$H_t$, defined with @eq-hp-drift,".

### Units (checklist 5)
- `00:417` "($-2.33$%)" -> "($-2.33$ %)". It now matches "20.76 %" and "22.3 %" at 00:423.

### Downloads
- `Rscript book/scripts/make_downloads.R` was run from the repo root, and every script reported ok. Only `book/downloads/00-hybrid-programme.R` changed.

### Checked, nothing to change
- Every `@sec/@eq/@tbl/@fig` label used by the chapter is defined exactly once in `book/*.qmd`, and every citation key is in `references.bib`.
- The figure is cited before it appears (00:267) and its caption stands alone. The 00-D14 wording ("the two steps that act on A × B crosses") is in place. It uses the book palette, and at 6.5 x 4.4 in there are no overlaps.
- Both tables are cited before they appear.
- The four labelled equations are cited, and their symbols are defined at or next to them.
- There are no callouts. The three footnotes are provenance only.
- Headings are in sentence case.
- DH, GCA, SCA, IBD, IBS, SS and NSS are defined at first use.
- There are no hand-typed citations.
- The echo chunks are declared verification echoes, and the prose carries their values.

## 2. Findings passed on

- **00-E1** -> quant-Rwrite. `book/00-hybrid-programme.qmd:324` (00-X31, triangle part). `loss(13, 58.5); loss(13, 5.5)` puts the two recycling triangles in the corner next to the S1 boxes, in the same style as the S2/S3 marks. S1 can therefore be read as a loss step: one triangle sits below the pool-A dashed line, the other above the pool-B line.
  - Proposed: `loss(80, 61); loss(80, 3)`. This is chunk code, so I did not apply it.
  - The proposal was drawn at 6.5 x 4.4 in. It puts both triangles on the horizontal dashed recycling segments, clear of the labels and of S1.
  - The caption and the new alt text need no change after the move.
- **00-E2** -> quant-writer. Symbol clashes with `book/90-notation.qmd`. All three were introduced by this round's fixes.
  - $h_i$ at `00:197` and `00:203-216` (the D3 identity) is the additive part of the GCA. In 90:211/231 and 05b:387, $h_i$ is the heterozygous fraction of hybrid $i$.
  - $\kappa_\pm$ at `00:205`. In 90:267, $\kappa$ is the panel statistic of @sec-genomic-era.
  - $\eta$ at `00:157-158`, the epistatic coefficient. In 90:79, $\eta_{ij}$ is the distance $1 - f_{ij}$.
  - 00:441-442 declares local symbols, so none of these is an error. But $h_i$ has the same form as a book-wide symbol. Renaming it (e.g. $g^{a}_i$) changes the D3 display, so the choice is the writer's.
- **00-E3** -> owner 90, joining 00-C1 (04e, 05b). 90:219 defines $\delta u_{ik} = u_{ik} - p_{Ak}$, $\delta v_{jk} = v_{jk} - p_{Bk}$, centred at the pool frequencies. 00:146-154 (the 00-D1 fix) centres at $\bar u_k$, the mean over the factorial's pool-A lines, and introduces $\bar v_k$, the testers' frequency. 90 has no entry for either.
  - In 00's own example $\bar u_k = p_{Ak}$, because the factorial uses all pool-A lines.
  - 90's definition is the special case 00 now states ("testers that are all the lines of pool B"), not the general one.
- Not re-raised: 00-M12 (00:421-423) and 00-M13 (00:629-632). These are the verdict's non-disqualifying wording items, owned by the writer. M13 is a misplaced relative clause and is not purely mechanical: the fix moves "which is 1 ... 0.5 ..." onto $s_i$.

## 3. Orphaned figure files

None. The `fig-hp-cycle` label is unchanged and no chunk label was added or renamed. `book/_freeze/00-hybrid-programme/` and `docs/00-hybrid-programme_files/figure-html/` each hold only `fig-hp-cycle-1.png`. Both are stale for the alt text and the content fixes, and are refreshed by the re-render at close.

## Not verified

- No render was run. Whether `round(dr, 4)` in `hp-drift` stays a console echo under `df-print: kable` (round-1 00-E3) still needs checking at close. So does the Typst layout of the table with the new S4 cell.
