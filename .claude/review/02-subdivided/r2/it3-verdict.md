# 02-subdivided -- round 2, iteration 3 -- verdict

Scope:
- `book/02-subdivided.qmd`, working tree of `review-round2`, not re-rendered. The changed text is `ct-example-loss` (885-917), 938-1003, 1179-1188 and 1376-1385.
- The departure-2 sentence of `book/00-hybrid-programme.qmd` (854-857).
- `book/index.qmd:62-65`.

Inputs: it2-verdict and it2-response. No it3 audit, refcheck or continuity report was supplied.

Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/it3v/`. The C&T 2002 PDF text is `../verdict/ct.txt`.

```
VERDICT: APPROVED
```

## PREVIOUS IDS

- 02-D12 -- CLOSED -- All three passages now state the non-reproduction, and every number matches my own run.
  - **Sub2 split (968-977).** It is now inline from `wb2`: +9.62/−7.77 (census) and +18.64/−12.17 (equal). Each is set beside the printed value, with the statement that the equal-weights within part does not reproduce at the printed digit and that the signs do.
  - **Open-difference paragraph (989-1003).** It now reports:
    - the two totals of column 4 (−6.92 and −6.94 against −6.8 and −7.0);
    - 6 of the 8 column-4 components, +18.7 among them, every sign agreeing (asserted);
    - 2 of the 8 column-3 components, both for Sub3. The printed −1.2 has the opposite sign of the recomputed +1.25, and only the recomputed pair sums to the printed −3.9 (asserted). The "sign misprint" is offered as a suggestion, not as a result.
  - **Ledger (1382-1385).** It no longer certifies agreement. The typed values agree with the PDF (checked against Table 3 below), and the recomputed values are said to reproduce Table 3 except the differences listed.
- 02-M27 -- CLOSED -- 1179-1188 now states what the formula returns: $1/(1-F_{ST})$ unbounded as $F_{ST}\to 1$, hence an unbounded metapopulation $N_e$. It quotes C&T 2002 p. 298, verified word for word in the PDF text under the page header 298. It separates that from the per-pool drift rate, and states that the @sec-ct-species drift paragraph does not rest on @eq-ne-meta. That paragraph (690-707) says the same.
- Cross-chapter 00:854-857 -- CLOSED -- It now reads "monitored, not minimised as a symptom of drift, and not a target either (@tbl-keystone)". That matches the $GD_{BS}$ row at 02:1407 and the derivation at 02:1491-1507. The deferral to @sec-heterosis is kept.
- Cross-chapter index:62-65 -- CLOSED -- It now reads "to be *monitored*, not held as a target (@tbl-keystone)" and "conserve within, monitor between". The latter matches 02:1483 verbatim. "Engine of heterosis" remains, and the next sentence bounds it (flat dominance, inbred parents, complete factorial; drift buys no expected heterosis), which is consistent with 02's $GD_{BS}$ row.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

None new. 02-M24 (published HTML) stays to be confirmed at the part render; see NOT VERIFIED.

## CROSS-CHAPTER (not counted against 02)

These are later chapters, so each is an **Owed** item for `quant-continuity`. 02 now says $GD_{BS}$ is "monitored ... and not a target either" and that holding it is "neither necessary nor sufficient" for the F1 heterozygosity. Each of these prescribes or attributes the opposite.

- **03:377-379.** "Whether $GD_{BS}$ is to be preserved ... @tbl-keystone in @sec-subdivided states it for those conditions." The keystone row now states that it is not a target, so 03 misdescribes what 02 says.
- **08:277-281 and 08:950-951.** "Hold $F_{ST}$ in a band, not at a maximum", justified there by within-pool diversity, not by heterosis. A band is a target range, which is in tension with "not a target either".
- **11:709-710.** "Hold between-pool divergence in a band", citing Trap 3 of @sec-stages. Same tension as 08, this time stated for the divergence itself.
- **09:50-51.** "the between-pool term $GD_{BS}$ that a hybrid programme wants preserved". This is the direct contrary of 02:1407. Not reported by the writer.
- **04g:698-700.** "Between heterotic pools this component is the heterosis engine, to be preserved". Again the direct contrary of 02:1407, and also not reported by the writer.
- Unchanged from it2: 05b (02-C14); 90 (rows and wordings listed in it1).

**Package consistency, reported only (not a condition).**
- **Behaviour matches the book.** No selector, fitness or constraint in `R/` reads `GD_BS`. It appears only where it is computed or reported: `gd_partition()` (R/01_metrics.R:161), `ct_partition` (R/07_caballero_toro.R:96), the stage-2 printout (R/11_stage2.R:155-158), the per-cycle record (R/14_cycles.R:145), and the dominance documentation (R/13_dominance.R:66-83). The DE constrains $\theta$ only. So the package monitors $GD_{BS}$ and does not hold it, which is what 02, 00 and index now say.
- **The documentation does not match.** The roxygen of `gd_partition()` (R/01_metrics.R:136-137, rendered in man/gd_partition.Rd:28) still says "the one component that must be *preserved* rather than minimised". The same holds for CLAUDE.md's design note. Both contradict the book's wording, but neither is part of the book.

## WHAT WAS VERIFIED

- **Whole chapter.** `it3v/run.R` is a copy of `book/downloads/02-subdivided.R` plus a print block. It ran with the installed `hybdiv`, exited 0, and every `stopifnot()` passed.
- **Downloads script is current.** `knitr::purl` of the qmd against the download script, ignoring comments and blank lines: the only difference is the `_common.R` header, which is inlined in the script.
- **D12 numbers.** My output:
  - `wb2`: census 9.615 / −7.771; equal 18.639 / −12.167.
  - `wb_all` equal: (−9.129, 2.207), (18.639, −12.167), (−2.004, −4.940), (−7.507, 3.944).
  - `wb_all` census: (−11.306, 4.659), (9.615, −7.771), (1.247, −5.155), (−3.080, 2.269).
  - `wb_bad`: census 2, equal 6.
  - The absolute differences from the printed table put both census failures on Sub3 (2.447 and 0.055). The equal failures are Sub1 between, Sub2 within, and Sub3 and Sub4 both parts.
  - Totals, census: −6.647, 1.844, −3.908, −0.810. Totals, equal: −6.922, 6.473, −6.944, −3.562.
  - The corrected-diagonal removal of Sub2 is +2.226 %.
- **Table 3 typed values.** `wb_printed` against Table 3 in `ct.txt`: all 16 component entries and the totals match. The printed Sub3 column-3 row is "−1.2 − 5.1 = −3.9", which does not add up, so the sign-misprint suggestion is supported.
- **M27 quote.** `ct.txt` lines 597-601: "the lines will become completely inbred but genetic drift will be minimised as different alleles will be fixed in the different groups", under page header 298.
- **00 and index.** I read 00:845-859 and index:55-70 against 02:1407 and 02:1483-1507.
- **Later-chapter wording.** I read 03:370-382, 07:975-982, 08:275-283 and 08:945-955, 09:47-54, 04g:695-702 and 11:700-716. I grepped `book/*.qmd` for "preserved", "maintained", "monitor between" and "held as a target".
- **Package.** I grepped `R/` for `GD_BS`, `gd_partition` and "preserv". I read the diff of R/01_metrics.R: comments and roxygen of `freq_metrics()` only, nothing touching `gd_partition()`.

## NOT VERIFIED

- **Rendered HTML/PDF of the changed text, and the 02-M24 fix.** The chapter is not re-rendered. This is non-decisive: the source knits and the inline values were checked from the code. To be confirmed at the part render.
- Unchanged from it2 and non-decisive: $N_e = 4N/(2+S_W^2)$ attributed to @falconer1996 (the text declares it unread), and the Toro & Caballero 2005 passages (taken from refcheck it1, full text).

## OPEN IDS BY OWNER

- **Writer (02):** none.
- **Programmer:** none for 02. For information, the `gd_partition()` roxygen "must be *preserved*" (R/01_metrics.R:136-137) disagrees with the book.
- **Later chapters, Owed (continuity):**
  - 03:377-379;
  - 08:277-281 and 08:950-951;
  - 09:50-51;
  - 04g:698-700;
  - 11:709-710;
  - 05b (02-C14);
  - 90 (it1 list).
- **Earlier chapters:** none open (00 closed).
