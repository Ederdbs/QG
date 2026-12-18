# 02-subdivided -- round 2, iteration 4 -- verdict

Scope: the diff of `book/02-subdivided.qmd` since the it3 approval. This covers the production-editor form pass (`editor.md`) and the writer's 02-E2, E3 and E4 (`editor-response.md`). The working tree of `review-round2` was not re-rendered.

How the diff was established:
- `diff` of the editor's pre-edit snapshot (`scratchpad/ch02/editor/02-subdivided.before.qmd`) against the current qmd.
- `diff` of the it3 copy of the downloads script (`scratchpad/ch02/it3v/run.R`) against the current `book/downloads/02-subdivided.R`.

Both give the same 14 hunks, all in prose: lines 159, 232, 397, 677, 709, 975-976, 1005, 1014, 1017-1018, 1021, 1103, 1141, 1356-1357, 1409 and 1495. Outside my own print block, the code is byte-identical to it3. No chunk and no inline R expression changed.

```
VERDICT: APPROVED
```

## PREVIOUS IDS

- 02-D12 -- CLOSED (it3) -- Untouched by this diff, apart from the pointer at 975-976 (see below).
- 02-M27 -- CLOSED (it3) -- 1141 gained only a heading label.
- 02-M24 -- still to be confirmed at the part render. This is non-decisive (see NOT VERIFIED).

## DISQUALIFYING FAILURES

None.

Each changed pointer was checked against its target:

- **159.** "sampling excess of the callout of @sec-ct-notation". The callout at 70-80 sits inside @sec-ct-notation (33) and states the plug-in form without the $2N_i/(2N_i-1)$ correction.
- **232.** "the simulation of `alpha-baseline-check`". The chunk (241) runs the 60-sample simulation, and 297-300 report the standard deviation of $\alpha_i$ between samples. That is the spread the sentence refers to. Lines 236 and 979 already use the same chunk-label convention.
- **397 / 1495.** The `{#sec-ct-fstats}` label covers 466, where $y = p_A - p_B$ is defined. The per-locus $2\bar p\bar q + y^2/2$ at 1495 is the same $1-\theta_{AB}$ denominator as 467. The symbol is consistent.
- **677 / 1141.** "effective-size result of @sec-ct-ne". The target is "Equal contributions and effective size".
- **709 / 1005.** "diagonal corrected for sample size as in @sec-ct-example". The correction is chunk `ct-example-corrected` (785), which sits inside @sec-ct-example (709-843).
- **975-976.** The paragraph opening "Two limits on this result" exists at 989. It is inside @sec-ct-removal (844), as is the sentence that points to it, and it lists the other differences of Table 3.
- **1103.** "(@sec-ct-fij)". The target defines $f_{ij} = \sum_k \tilde p_{k,i}\tilde p_{k,j}$ from subpopulation frequencies (99-103).
- **1356-1357.** The OCS penalty $\lambda$ of @sec-ct-oc is at 1136 ($\max \mathbf c'\mathbf u - \lambda\mathbf c'\mathbf f\mathbf c$), inside @sec-ct-oc (1039-1140). In $\lambda(1-\tilde f)+\bar D$, $\lambda$ multiplies $1-\tilde f = GD_{WS}$. "Within-subpopulation weight" is therefore a correct reading of the formula, and it is not presented as a quotation. It is also consistent with the fivefold between-breed weight reported one sentence earlier.
- **1409.** "(end of @sec-keystone)". The table sits in @sec-keystone (1395). The derivation it points to ("The between term is not a bonus", 1491-1512) closes that section, with only the "within term" paragraph after it.
- **Label uniqueness.** `sec-ct-fstats`, `sec-ct-example` and `sec-ct-ne` are each defined once in `book/*.qmd`. No other chapter refers to them.

## NON-DISQUALIFYING OBSERVATIONS

None new.

## WHAT WAS VERIFIED

- **The diff.** I diffed the editor snapshot against `book/02-subdivided.qmd`. I also diffed `it3v/run.R` against `book/downloads/02-subdivided.R`:
  - 14 prose hunks, all listed above;
  - the only non-comment difference is my it3 print block;
  - so the downloads script is current and the computation is unchanged. The it3 numerical verification therefore stands, and I did not re-run it.
- **02-E3 (breed codes).** In the C&T 2002 PDF text (`scratchpad/ch02/verdict/ct.txt`, lines 362-364), the footnote under Table 4 reads "SELR: Swedish Landrace (Sweden). SEWP: European Wild Pig (Sweden)." It also gives "FRBA: Basque (France)" and "DESH: Schwäbisch-Hällisches (Germany)". These match 1012, 1017-1018 and 1370.
- **02-E2 (Toro & Caballero 2005 weighting).** The formula $\lambda(1-\tilde f)+\bar D$ is quoted from §3e in refcheck it1 (it1-refs.md:36, full text). The gloss "within-subpopulation weight" follows algebraically from it.
- **Typeset signs, 1014 and 1021.** "$-15.2$ %" and "$+0.67$ %" leave the values unchanged from it3.
- **Every changed `@sec-` target.** I read each one in the source at the lines given above. Heading labels were checked with `grep`.

## NOT VERIFIED

- **Rendered HTML/PDF of the changed text, and 02-M24.** The chapter is not re-rendered, so the three new anchors and the 02-M24 list fix are not confirmed in output. This is non-decisive: each target exists and is unique in the source. To be confirmed at the part render.
- **The Toro & Caballero 2005 PDF.** It is not available locally. The §3e formula is taken from refcheck it1, as in previous iterations. This is non-decisive.

## OPEN IDS BY OWNER

- **Writer (02):** none.
- **Editor:** none.
- **Programmer:** none for 02. 02-E5 is informational and needs no action.
- **Continuity:** owed items unchanged from it3:
  - 03:377-379;
  - 08:277-281 and 08:950-951;
  - 09:50-51;
  - 04g:698-700;
  - 11:709-710;
  - 05b (02-C14);
  - 90 (the it1 list, plus 02-E1: missing notation entries and the $F_i$ row at 90:186).
