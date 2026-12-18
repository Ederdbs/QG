# 02-subdivided -- round 2, iteration 2 -- verdict

Scope: `book/02-subdivided.qmd` (1485 lines, working tree of `review-round2`, not re-rendered), the item-4 edit of `book/index.qmd`, `book/scripts/make_downloads.R`. Inputs: it1-verdict, it1-response (writer and programmer), THREAD.md (read only), the C&T 2002 PDF text (`pdftotext`, scratch `verdict/ct.txt`). No it2 audit, refcheck or continuity report was supplied. Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/it2/`.

```
VERDICT: REJECTED
```

## PREVIOUS IDS

- 02-D1 -- CLOSED -- @eq-fbar-decomp is now presented as an allocation (374-383). The bracket equals $f_{ii}/2 - \tilde f/2 + f_{i\cdot}$, and @eq-removal-criterion is derived in the text (385-395); I re-derived the algebra. 944-959 no longer reads the allocation as a removal effect. Signs, positivity and the Sub1/Sub3 counter-examples are asserted in `ct-example-loss`. "Contributing negatively" is gone.
- 02-D2 -- CLOSED -- The callout at 82-94 now says the quantities are exact for the genotyped individuals and biased as estimates, and gives the excess. @eq-fst-null is derived correctly (re-derived), and its simulated value is 0.0508 against 0.0508. The corrected $F_{ST}$/$GD_{BS}$, the removal sign under the corrected diagonal and the instability of the OC vector are all computed inline. I checked the grid optimum against a continuous optimiser (below). The genebank callout carries the caveat (1000-1001).
- 02-D3 -- CLOSED -- "Assuming large $Nn$ and using a linear approximation" is now declared (1143-1144; p. 296 of the source, verified). The fixed-$F_{ST}$ condition is carried into the callout title and body (1258-1267) and into 1333-1335. $V_W = S_W^2(1+3F_{IS})/(2(1-F_{IS}))$ reduces to $S_W^2/2$ at $F_{IS} = 0$ (p. 296, verified).
- 02-D4 -- CLOSED -- In the @tbl-keystone $GD_{BS}$ row, flat dominance now conditions only the heterosis reading, and the heterozygosity identity carries no $d_k$ (1366, 1450-1454).
- 02-D5 -- CLOSED -- The row now reads "monitored, not minimised ..., and not a target either". 1448-1469 derives $GD_T + GD_{BS} = 1 - \theta_{AB}$ and shows that holding $GD_{BS}$ is neither necessary nor sufficient. The identity is asserted (`tbl-keystone-check`, 1e-12). See the cross-chapter note on 00 below.
- 02-D6 -- CLOSED -- 1303-1309: "keeps part of its rank variation", several metrics by comparable fractions, "not an axis independent of it". E-NE/A-NE point to @eq-catalogue-ene-ane, $\theta_S$ is used, the cached-external status is stated (06:336 and 07:394 confirm there is no producer), and no number is carried by hand.
- 02-D7 -- CLOSED -- The p. 297 quotes in 1287-1298 match the PDF word for word. "Pre-breeding" and "valid asymptotically" are gone. The two limits are labelled the book's. The Toro 2005 §2 statement matches refcheck it1 (full text).
- 02-D8 -- CLOSED -- 1310-1318: "arbitrary", the case-by-case heuristic solutions and the minimum contributions for a population kept subdivided are attributed to C&T 2002 p. 298 (verified in the PDF). Toro 2005 §3e and Table 5 are described as refcheck reports them.
- 02-D9 -- CLOSED -- (a) 333-334. (b) 114-116, "infinite number of loci" (p. 292). (c) 986, "might be desirable" (p. 295). (d) 659-662 (pp. 296-297, setting and plant remark). (e) 924-925 and 361-363 credit the paper.
- 02-D10 -- CLOSED -- 663-668 limits derivation to the two definitional statements, and the share $1 - G$, a little over half at the baseline, is correct. The outcrosser bullet points to $GD_{WS}$, and the selfer bullet to an allele frequency over lines. The maize conclusion rests explicitly on the drift argument (690-707).
- 02-D11 -- CLOSED -- $y$ is defined at 468 and reused at 1452. $\tilde H_o$ is used at 415-418, in @tbl-gd-partition and in the caption.
- 02-M1 -- CLOSED -- Both pools asserted (1404-1405); 14 and 18 distinct lines inline.
- 02-M2 -- CLOSED -- Parameters and computed values are inline (`toy-design`, `cap_toy`, `cap_keystone`, `R_ne`/`T_ne`/`L_ne`/`tol_z_ne`). "Twenty times with forty ears" removed.
- 02-M3 -- CLOSED -- $F^{\text{btw}}_{ST}$ is named, the ratio is stated as $2 - F^{\text{btw}}_{ST}$ identically and asserted (437). I re-derived the algebra.
- 02-M4 -- CLOSED -- Frequency form asserted; Nei's $D$ recovered from the literal double sum (635-640).
- 02-M5 -- CLOSED -- Seed-specific guard removed; per-locus mean restricted to polymorphic loci.
- 02-M6 -- CLOSED -- `make_downloads.R` adds the Suggests reached through hybdiv. Headers of 02, 09 and 10b now list 'quadprog'. The `git diff --stat` of `book/*.qmd` lists only 00, 01, 02 and index.
- 02-M7 -- CLOSED -- `f3()`/`f4()` for fixed decimals; `[[ ]]` throughout the chunks I read.
- 02-M8 -- CLOSED -- 118-121.
- 02-M9 -- CLOSED -- $L$, $T$, $R$ gone from the prose; $S_W^2$ in the prose, with `V_k` mapped at 1180.
- 02-M10 -- CLOSED -- 12-17, 202-203, @tbl-keystone caption.
- 02-M11 -- CLOSED -- @sec-hp-drift at 1155 and 1198, @eq-hp-drift at 1122 and 1192, "after @eq-hp-gd" at 23, @sec-hp-popgen in the $GD_{WI}$ row.
- 02-M12 -- CLOSED -- grep: "pool" now names a heterotic pool throughout.
- 02-M13 -- CLOSED -- 105-111.
- 02-M14 -- CLOSED -- The shared condition $\mathbb E[\theta_{AB}]$ unchanged is stated (1455-1463).
- 02-M15 -- CLOSED -- Intermediate row added; limit row reads "1".
- 02-M16 -- CLOSED -- 718-719.
- 02-M17 -- CLOSED -- 926-940. The Weitzman description, Reynolds' distance and "comparison with column 4" match p. 293 (verified). The separate diversity functions are named, and the omission of SELR/SEWP is stated (Table 5 verified).
- 02-M18 -- CLOSED -- 10-17, 1357-1358.
- 02-M19 -- CLOSED -- 1425-1438. $GD_{WI\text{-}hyb}$ is outside the sum; $2GD_{WI\text{-}hyb}$ (0.3613) is not $1 - \theta_{AB}$ (0.3620) on the sample, and the two are equal on the full factorial (asserted).
- 02-M20 -- CLOSED -- 1131-1137.
- 02-M21 -- CLOSED -- 230-233 and 296-300.
- 02-M22 -- CLOSED -- 697-699.
- 02-M23 -- CLOSED -- Ledger under "Sources read for this chapter"; the open difference now sits beside @tbl-ct-loss. The content of the ledger sentence is the subject of 02-D12.
- 02-M24 -- CLOSED (source) -- No line of the qmd starts with an example-list marker any more (grep). Line 1356 starts with `(@eq-gd-partition)` inside a paragraph, and `quarto pandoc` parses it as a citation, not a list. The published HTML is still the old render and is to be confirmed at the part render.
- 02-M25 -- CLOSED -- 228-229, 1134-1137, 1248-1250, 711.
- 02-M26 -- CLOSED -- 999-1002, 1320-1324, 1092-1093.
- 02-B1..B9, 02-C1..C11, 02-C13 -- CLOSED with the D/M IDs they were merged into.
- 02-C12 -- CLOSED -- 680-682 now states "an allele frequency over lines (in a hybrid programme, in each pool)", which is what 00:850-853 cites @sec-subdivided for.
- index (round-1 02-C4) -- CLOSED -- index:112-113 now reads $\theta_S$ in both places.

## DISQUALIFYING FAILURES

- **02-D12** [criteria 5, 6] 02-subdivided.qmd:949-955 against 885-901 (`ct-example-loss`), 965-971 and 1339-1344. The text presents the paper's within/between split for subpopulation 2 as the explanation of the removal result. It quotes "+9.6 % within and −7.8 % between with census weights, +18.7 % and −12.2 % with equal weights".
  - **Own computation disagrees.** The chapter's chunk computes the equal-weights split as 18.639 / −12.167 (`wb2`, run below), and 18.64 does not round to the printed 18.7. The chunk, which is echoed, says so in its own comment ("Equal: signs only; within is 18.64 against the printed 18.7"). It asserts only the census split to the printed digit.
  - **Rest of column 4.** The rest of the same column fails to reproduce at the printed digit in 6 of its 8 component entries. Recomputed against printed: Sub1 −9.13 + 2.21 against −9.1 + 2.3; Sub3 −2.00 − 4.94 against −1.9 − 5.1; Sub4 −7.51 + 3.94 against −7.7 + 4.1. These were recomputed from the published $\mathbf f$ and checked against Table 3 in the PDF.
  - **Open-difference paragraph (965-971).** It reports only the totals column. It opens "one entry differs from the paper" and then names two entries (Sub1 −6.92 against −6.8, Sub3 −6.94 against −7.0). It does not say that the quoted +18.7 is not reproduced.
  - **Sources ledger (1342-1344).** It states that "the removal analysis and the contributions of Table 3 ... were checked against the chapter, and the typed values agree, except the open difference stated under @tbl-ct-loss". For the column-4 components the chapter itself quotes, that statement is false.

  The signs, on which the argument rests, do reproduce for both weightings (asserted). So the defect is not in the conclusion. The defect is that the text omits a known non-reproduction of a number it quotes, while the visible code states it, and that the provenance ledger certifies agreement the chapter's own computation contradicts. Source: the programmer's discrepancy note (it1-response), recomputed independently here.

## NON-DISQUALIFYING OBSERVATIONS

- **02-M27** 02-subdivided.qmd:1147-1149. "For closed pools ... it tends to 1 and @eq-ne-meta has no meaning." This is asserted, not derived. As $F_{ST} \to 1$ the formula's denominator vanishes and $N_e \to \infty$, which is the reading the source gives for permanent subdivision ("genetic drift will be minimised as different alleles will be fixed in the different groups", C&T 2002 p. 298, verified). The drift paragraph of @sec-ct-species does not rest on @eq-ne-meta, so the claim is not decisive.

## CROSS-CHAPTER (not counted against 02)

- **00 (earlier chapter; owed now, for `quant-continuity` to confirm):** 00:854-857 (departure 2) says "Between-pool divergence $GD_{BS}$ is to be maintained, not minimised as a symptom of drift". After the 02-D5 fix, 02 says $GD_{BS}$ is "monitored, not minimised ..., and not a target either" (1366) and that "Holding $GD_{BS}$ is ... neither necessary nor sufficient" (1464-1466). It1 left 00's sentence alone because it defers to @sec-heterosis. 02 now states the opposite prescription, so 00 is the outlier. The 02 text is the one consistent with its own derivation and with 05b (@sec-heterosis-flat, "Divergence is not a bonus").
- Still owed from it1, not re-checked: 05b (02-C14); 90 (90:186, 90:125, bare $\theta$ at 90:82-83 and 90:734-736, rows $F_{IS}$, $F_{IT}$, $\tilde p_{k,i}$, $c_i$, 90:122 "pool").

## WHAT WAS VERIFIED

All runs used the installed `hybdiv`. The working-tree diff under `R/` touches roxygen and comments only (`git diff R/`: 00_data.R, 01_metrics.R, 11_stage2.R). Scratch is `.../scratchpad/ch02/it2/`.

- **Whole chapter.** `run.R` (copy of `book/downloads/02-subdivided.R`, current with the qmd, plus a print block) exits 0, and every `stopifnot()` passes.
  - Enumeration 4.0e-15. $\alpha_i$ −0.142/−0.043/−0.010 against −0.143/−0.043/−0.010. s.d. 0.009/0.006/0.003.
  - $F_{ST}$ 0.1263, $F^{\text{btw}}$ 0.2242, ratio 1.7758 = 2 − 0.2242.
  - Toy ratio of means 0.2836 against mean of ratios 0.2715.
- **@eq-fst-null.** Algebra re-derived: $\mathbb E\tilde f = P + (1-P)n/(2N_T)$ and $\mathbb E\bar f = P + (1-P)/(2N_T)$ give $(n-1)/(2N_T-1) = 3/59 = 0.05085$. Chunk (seed 42, 100 draws × 2000 loci): 0.05076, s.e. 0.00009.
- **Corrected diagonal.** $F_{ST}$ 0.1897 → 0.1505; $GD_{BS}$ 0.1279 → 0.1030; removal of Sub2 +2.23 %; eigenvalues 1.459, 0.322, 0.160, −0.0186.
- **Corrected OC.** The grid gives (0, 0, 0.25, 0.75) with $GD$ 0.70313, and the plug-in $\mathbf c$ scores 0.0029 below it. `oc.R` (2000 softmax-BFGS starts, seed 1) gives a continuous optimum of $GD$ 0.7031265 at (0, 0, 0.2511, 0.7489). The exact 3-4 edge optimum is $c_3$ = 0.2511.
- **D1 algebra.** $\bar f_{-i} = (\bar f - 2w_if_{i\cdot} + w_i^2f_{ii})/(1-w_i)^2$, which gives @eq-removal-criterion (re-derived). Bracket = $f_{ii}/2 - \tilde f/2 + f_{i\cdot}$. Values:
  - criterion census −0.0403, +0.0701, −0.0532, −0.0175;
  - criterion equal −0.1002, +0.0937, −0.1005, −0.0516;
  - weighted brackets 0.1004, 0.0811, 0.0882, 0.0560.
- **D12.** `split_removal()` over all four subpopulations:
  - equal: (−9.129, 2.207), (18.639, −12.167), (−2.004, −4.940), (−7.507, 3.944);
  - census: (−11.306, 4.659), (9.615, −7.771), (1.247, −5.155), (−3.080, 2.269).

  Table 3 of the PDF: column 4 "−9.1 + 2.3 = −6.8 / +18.7 − 12.2 = +6.5 / −1.9 − 5.1 = −7.0 / −7.7 + 4.1 = −3.6"; column 3 "−11.3 + 4.7 / +9.6 − 7.8 / −1.2 − 5.1 = −3.9 / −3.1 + 2.3". The text on p. 293 quotes "+18.7%" and "−12.2%" for column 4.
- **D5.** $GD_T + GD_{BS}$ = 0.3214528 + 0.0405928 = 0.3620456 = $1 - \theta_{AB}$; $2GD_{WI\text{-}hyb}$ = 0.3612667. Distinct lines: 14 (A), 18 (B).
- **$N_e$.** 98.19 ± 1.57, 133.90 ± 1.70, 199.03 ± 2.54 against 100, 133.3, 200; $|z| \le 1.13$. $N_s$ for the example 1.536.
- **Source passages** (C&T 2002 PDF text):
  - p. 293: Weitzman, Reynolds, "comparison should be made with column 4", "largest overall distance";
  - p. 296: "any constant degree of migration", "Assuming large Nn and using a linear approximation", $\bar V_W = S_W^2(1+3F_{IS})/(2(1-F_{IS}))$;
  - p. 297: allelic-diversity passage, word for word;
  - p. 298: "five times more weight", "Although this was arbitrary, heuristic solutions", "sanitary, genetic or cultural", "minimum levels of contributions";
  - Table 5: FRBA +0.67, column 6 −0.0, SELR/SEWP "–".
- **Cross-references.** Every `@sec-`/`@eq-`/`@tbl-`/`@fig-` label in the chapter resolves to a label in the book (`refs.sh`).
- **Example-list markers.** grep finds none at the start of a line. `quarto pandoc` on the 1355-1357 pattern returns a citation, not a list.
- **make_downloads.R.** Read the diff. The `It also calls` headers list 'quadprog' for 02, 09 and 10b.
- **00/index.** 00:850-857 and index:90-115 read against the new 02 text.

## NOT VERIFIED

- $N_e = 4N/(2+S_W^2)$ attributed to @falconer1996. The text says it is unread. Non-decisive; it rests on C&T p. 296 and on the gene-dropping oracle, which was run.
- The Toro & Caballero 2005 passages (§2, §3a, §3d, §3e, §5a, Tables 4-5), not read by me. They are taken from refcheck it1 at full text. Non-decisive beyond what refcheck certified.
- Rendering of the M24 fix in HTML/PDF. The chapter is not re-rendered yet; to be confirmed at the part render.
- The cause of the column-4 discrepancy with the paper. Not needed: D12 concerns disclosure, not the cause.

## OPEN IDS BY OWNER

- **Writer (02 prose):** 02-D12 (949-955, 965-971, 1339-1344); 02-M27 (1147-1149).
- **Programmer:** none. The data behind 02-D12 already sit in `wb2`.
- **Earlier chapter, owed now:** 00:854-857 ("to be maintained"), against 02's "not a target either". Continuity to confirm.
- **Later chapters, Owed (unchanged from it1):** 05b (02-C14); 90 (rows and wordings listed in it1).
