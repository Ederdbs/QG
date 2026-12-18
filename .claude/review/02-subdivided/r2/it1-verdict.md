# 02-subdivided -- round 2, iteration 1 -- verdict

Scope: `book/02-subdivided.qmd` (1118 lines, working tree of `review-round2`). Inputs consumed: it1-audit (02-R1..R12), it1-refs (02-B1..B9), it1-continuity (02-C1..C14), it1-nature (advisory, 02-X1..X35), it1-panel (advisory, 02-P1..P13), THREAD.md (read only). Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/verdict/`.

```
VERDICT: REJECTED
```

PREVIOUS IDS (re-review only)
- None. This is iteration 1 of round 2. No round-1 report was used.

## DISQUALIFYING FAILURES

- **02-D1** [criteria 1, 4] 02-subdivided.qmd:332-346 (@eq-fbar-decomp and its two bullets), 738-742, 760-761, 137-138. The text reads each bracket of @eq-fbar-decomp as the accession's contribution "to the *loss* of diversity in the pool" and says that a distance method seeing only term 2 "is the whole mechanism of the inverted conclusions". The decomposition is an additive allocation of $\bar f$ (Caballero & Toro 2002, Table 2b, last column, which calls the terms contributions to global coancestry). It is not the effect of removing an accession. With $m_i = \sum_j f_{ij} w_j$, removing $i$ raises $GD_T$ exactly when $2m_i - w_i f_{ii} > \bar f(2 - w_i)$, and that is neither term. The chapter's own example contradicts the gloss:
  - The weighted terms are 0.1004, 0.0811, 0.0882, 0.0560, all positive. Subpopulation 1 has the largest term and its removal lowers $GD_T$ the most (-6.65 %).
  - Subpopulation 3's bracket (0.3307) is above $\bar f$ (0.3256), yet removing it lowers $GD_T$ by 3.91 %.
  - The exact criterion gives -0.0403, +0.0701, -0.0532, -0.0175 and matches all four signs of @tbl-ct-loss.

  The two terms are also not separable. $D_{ij}$ contains $f_{ii}/2$, so the "distance" term rises with internal fixation, which 738-742 concedes. This contradicts "a distance tree cannot see" a rising $f_{ii}$ (137-138) and "sees term 2 alone" (345). The paper's own explanation of the subpopulation-2 result is the two-term leave-one-out split of Table 3, column 4 (+18.7 % within, -12.2 % between, p. 293). That split is not @eq-fbar-decomp, and the chapter does not show it. The callout's "contributing *negatively*" (761) has no negative term in the decomposition to refer to. A mechanism is asserted that the stated equation does not deliver. Merges 02-P1, 02-X1, 02-X10, 02-X22, 02-X34.

- **02-D2** [criteria 2, 6] 02-subdivided.qmd:72-79, 350-372, 679-690, 757-764, 772-784, 999-1000. The chapter derives the small-sample inflation of plug-in $f_{ii}$, $(1-\sum p^2)/(2N_i)$ (@eq-alpha-baseline), and then carries it only into $\alpha_i$/$G_i$. The same diagonal enters $\tilde f$, $\bar D$, $F_{ST}$, $GD_{BS}$, the removal analysis, the quadratic programme and the genebank advice. That advice concerns exactly the small accession, where the inflation is largest. The text never says whether these quantities describe the genotyped individuals (exact) or estimate accession parameters (biased). That is an undeclared assumption on which the decision statements rest.
  - Null level: with no differentiation, the expected plug-in $F_{ST}$ for $N_i$ = 12, 4, 8, 6 is $(n-1)/(2N_T-1) = 3/59 = 0.051$. This is derived below and simulated at 0.0507. Against it the chapter reports 0.190 and reads the "less than a fifth" at 687-690 as a property of the metapopulation.
  - With the diagonal corrected by $2N_i/(2N_i-1)$: $F_{ST}$ falls to 0.151 and $GD_{BS}$ to 0.103. The sign of the subpopulation-2 removal survives (+2.23 %). The corrected matrix is indefinite (smallest eigenvalue -0.0186). The optimal contributions move from (0.522, 0, 0.270, 0.208) to (0, 0, 0.25, 0.75) on a 0.005 simplex grid, for a $GD$ difference of 0.003. So the contribution vector, presented as a result and used for base-population and core-collection advice (786-814), is not robust to the estimator.

  The paper itself states that finite-sample corrections are needed when individuals are a sample (pp. 291-292, refcheck 02-B5). Merges 02-P3, 02-X2, 02-X12.

- **02-D3** [criterion 2] 02-subdivided.qmd:846-870, 956-964, 1009-1010. The body declares that the doubling of $N_e$ holds "the same $F_{ST}$ on both sides" and that $F_{ST}$ "depends itself on the contribution variances" (859-863). The callout ("Equal contributions of both parents double $N_e$") and the restatement at 1009-1010 drop that condition. In a subdivided population the intervention changes $F_{ST}$, so the fixed-$F_{ST}$ factor is not what it delivers. The oracle (`ne-gene-dropping`) covers $n = 1$ only, as 943 says. In addition, @eq-ne-meta is introduced in the source after "Assuming large Nn and using a linear approximation" (C&T 2002, p. 296, verified in the PDF). That condition is absent from the list of model assumptions at 856-859. The declared condition is silently violated, and the source's own condition is undeclared. Merges 02-P4, 02-X3, the scope part of 02-X16 and the scope part of 02-X27.

- **02-D4** [criterion 1] 02-subdivided.qmd:1040 (@tbl-keystone, $GD_{BS}$ row) and 1089-1093. The row makes flat dominance ($d_k \equiv 1$) a condition of "expected F1 heterozygosity per locus is exactly $GD_T + GD_{BS}$" and says that "outside those conditions it is not an identity". Heterozygosity does not involve $d_k$. Over the complete factorial with inbred parents, $p_A q_B + q_A p_B = 2\bar p\bar q + (p_A - p_B)^2/2$ holds for any dominance. 00 (00:515-516, 00:541-543, asserted) and 01 state the identity without a dominance condition. Flat dominance is the condition for reading that sum as heterosis (05b), not for the identity. "Outside those conditions it is not an identity" is therefore false for one of the three conditions it names. Source: 02-C1.

- **02-D5** [criterion 4] 02-subdivided.qmd:1040 ("there $GD_{BS}$ is the divergence term of heterosis, to be **preserved** not minimised"), against 1089-1102. Under the row's conditions (two pools of equal weight) $\bar f = (\tilde f + f_{AB})/2$, so $GD_T + GD_{BS} = 1 - \theta_{AB}$ exactly (0.362046 on both sides, keystone sample, seed 7). The heterozygosity the row invokes depends on between-pool coancestry alone. Holding $GD_{BS}$ is neither necessary nor sufficient to hold it:
  - Under the closed-pool drift of 605-613, $GD_{BS}$ rises by $\Delta/2$ while $1 - \theta_{AB}$ is unchanged.
  - At constant $GD_{BS}$, a fall of $GD_T$ lowers it.

  "To be preserved" is a management prescription presented as a consequence of the identity. The condition under which it follows (e.g. $GD_T$ fixed by the budget) and the grounds for it are not stated. The paragraph below (1095-1097: gains in $GD_{BS}$ are paid for "unit for unit, by $GD_T$") gives the opposite signal. 03:361-376 already records that preservation "does not follow from the flat line". Merges 02-P2, 02-X19. 00's departure 2 ("to be maintained", 00:854-857) defers its conditions to @sec-heterosis and is not reopened here.

- **02-D6** [criteria 1, 5] 02-subdivided.qmd:988-994. Each element below is checked against `book/data/metric_redundancy.csv` with 07's own formula (07:346-348):
  - "keeps more than half of its rank variation at fixed group coancestry". The 07 statistic is the ratio of residual to total rank **standard deviation** after a quadratic fit on $\theta$: alleles retained 0.5215, which is 27 % on the variance scale. 07:416 itself glosses 0.52 as $R^2 \approx 0.73$.
  - "one axis independent of $\theta$". A metric whose ranks $\theta$ explains at $R^2 \approx 0.73$ is not independent of it. The text contradicts 07 (criterion 5).
  - "as do E-NE, A-NE and between-pool coancestry". The list omits `n_lines_used` (0.5030), which also exceeds one half.
  - Bare $\theta$ where the chapter writes $\theta_S$ (830-835).
  - E-NE and A-NE are used without definition or pointer (defined in 06).
  - The number is carried by hand from another chapter's cached external file.

  Merges 02-R1, 02-X8, 02-X33, 02-P10, 02-C7, 02-X28.

- **02-D7** [criterion 7] 02-subdivided.qmd:983-989. "Allelic richness (which @caballero2002 [p. 297] call allelic diversity) is, they write, more sensitive to bottlenecks than average heterozygosity, and is often the more relevant criterion for pre-breeding." p. 297 (read in the PDF) says only that allelic diversity "can be considered a better criterion to ascertain past fluctuations in the population size". It then concludes that maximising gene diversity "is expected" to lead to maximum allelic richness in the long term "and will be appropriate as a general guide for conservation". Nothing on pre-breeding appears there, and the authors lean the other way. The chapter places "often the more relevant criterion for pre-breeding" under "they write", and it turns "it is expected" into "is valid asymptotically" with no derivation. Words are attributed to authors who did not write them. Merges 02-B3, 02-X7, 02-X11, 02-X32.

- **02-D8** [criterion 7] 02-subdivided.qmd:995-997. "Weighting between-group variation more heavily is arbitrary. A more defensible fix is to optimise $\mathbf c$ with per-accession minimum constraints, as @toro2005 [§3e, Table 5] do."
  - Toro & Caballero 2005 §3e proposes the weighting $\lambda(1-\tilde f) + \bar D$.
  - Its Table 5 combines $\lambda = 2$ with a minimum contribution of 0.02; it does not offer minimum constraints as an alternative to weighting.
  - "Arbitrary" and the minimum-contribution recommendation are Caballero & Toro 2002, p. 298 ("Although this was arbitrary"; "minimum levels of contributions of each breed", both verified in the PDF).

  The cited source is made to say the opposite of what it proposes. Source: 02-B2 (refcheck, full text at PMC).

- **02-D9** [criterion 7] Attribution inaccuracies, each a statement the cited source does not make as written:
  - (a) 298-301: the two forms of $D_{ij}$ are attributed to @toro2005 §3a, which only names $D_{ij}$. Both forms are Caballero & Toro 2002, Eq. 3 (p. 290) and p. 291 (02-B1).
  - (b) 94-97: the condition for molecular = pedigree coancestry omits the "infinite number of loci" of p. 292 (verified in the PDF) (02-B4, first part of 02-X20).
  - (c) 752-753: "the authors argue that weighting by size is desirable". p. 295 reads "might be desirable" (verified); the hedge is dropped (02-B8).
  - (d) 585-587: C&T 2002 is characterised as "a diploid, randomly mating setting". Its example has $\alpha_i$ from -0.3532 to +0.2059 and $F_{IS} = -0.0775$ (Table 2b, verified), and Eq. 15 carries $F_{IS}$ (02-B9).
  - (e) 733: "The ranking by mean Nei distance in @tbl-ct-loss is the book's". The paper identifies subpopulation 2 as "the subpopulation with the largest overall distance with all the others" (p. 293, verified). The identities of the callout at 312-327 are the paper's Eq. 1-3 and are presented with no source (02-X14).

- **02-D10** [criterion 4] 02-subdivided.qmd:585-604. The chapter labels the three bullets as its own reading, then says "The first two follow from the definitions". Only $GD_{WI}$ large for outcrossers and $GD_{WI} = 0$ for inbred material follow.
  - "Conserving means maintaining heterozygosity" (594) does not follow. Under random mating $GD_{WI}$ is regenerated from allele frequencies, so the definitions point to $GD_{WS}$, not heterozygosity.
  - "Maintaining the *number of distinct lines*" (597) does not follow either: $GD$ does not count lines.
  - Maize is classed among outcrossers with "$GD_{WI}$ large" (592). The next sentence ("This is the reason a hybrid maize programme ...", 603) then draws a conclusion about a programme whose parents are inbred ($GD_{WI} = 0$, 1038). The antecedent of "This" is the clonal bullet, and the support actually given is the drift paragraph that follows.
  - The selfer bullet also states a managed quantity (number of distinct lines) different from the one 00:850-853 attributes to this chapter ("an allele frequency in a pool"; 02-C12).

  Interpretation is presented as derivation. Merges parts (c) and (d) of 02-X13, the reconciliation part of 02-X26, 02-P7 and the 02 side of 02-C12.

- **02-D11** [criterion 5] Symbols:
  - The per-locus divergence $p_A - p_B$ is $\Delta p$ at 415-420 and $y$ at 1091-1093. $y$ is never defined in the chapter. The book's symbol is $y_k$ (90, 05b:269).
  - The $N_i$-weighted observed heterozygosity is $H_o$ at 366-367 and 448, and $\tilde H_o$ at 1038 and in the caption at 1042. By the chapter's own tilde convention (38-42) only the second is consistent.

  Merges 02-C2, 02-C9, and the $y$ part of 02-X9.

## NON-DISQUALIFYING OBSERVATIONS

There are 26 of them. That alone exceeds the threshold of three and would reject.

- **02-M1** 02-subdivided.qmd:1050-1053, 1067-1069. "The 30 line slots of each pool and not its 25 distinct lines". The seed-7 sample fills the slots with 14 distinct A lines and 18 distinct B lines; the 25 is the pool size. The prose says unequal usage is asserted for "its sample", but the assertion covers pool A only (02-R2, 02-X35).
- **02-M2** 02-subdivided.qmd:1017-1019, 481, 888-899, 1061, 135-137. Values are typed by hand:
  - computed values: -6.92, -6.94;
  - chunk parameters echoed in prose and captions: toy sizes, $N$, $L$, $T$, $R$, the 3-s.e. tolerance, 25 + 25 / 2000;
  - "twenty times with forty ears", which has no computation behind it.

  All agree today (02-R3, 02-R4, 02-R5).
- **02-M3** 02-subdivided.qmd:408-427. The second statistic carries no symbol, while 00, 08 and 90 write $F^{\text{btw}}_{ST}$. The ratio 1.78 is reported as "one draw, seed 7", although for any A x B set it equals $2 - F^{\text{btw}}_{ST}$ identically (1.775759 = 2 - 0.224241); only $F^{\text{btw}}_{ST}$ itself is the draw (02-R6, 02-C4).
- **02-M4** 02-subdivided.qmd:300-301, 476-477, 565-567. The frequency form of @eq-nei-distance is never asserted. The second distance assertion is algebraic by construction (`d_bar` and `ct$D_nei` come from the same `s_i`, `f`), while 476-477 says the chunk "asserts each identity". The identity itself is correct (02-R7).
- **02-M5** 02-subdivided.qmd:534. `stopifnot(all(H_T_l > 0))` is a seed-specific guard: per the audit it fails on 4 of 20 seeds (02-R8).
- **02-M6** book/scripts/make_downloads.R:56-60 (book-wide). Package detection sees only `pkg::` and `library()`. The header of `book/downloads/02-subdivided.R` therefore omits `quadprog`, which `optimal_contributions()` needs. The same gap applies to `highs` (`sel_exact`) and the other `Suggests` (02-R9).
- **02-M7** 02-subdivided.qmd:262-268, 700-708, 726, 735-736:
  - `fmt(x, 3)` prints "-0.01" beside three-decimal values;
  - `$` on data frames (`ct_loss_gain(...)$delta_pct`, `lg$dist`), the partial-matching pattern the project bans (02-R10, 02-R11).
- **02-M8** 02-subdivided.qmd:97-101. "The base-population floor of the panel" merges the two names 01 keeps apart: the base-population floor and the panel floor (02-R12).
- **02-M9** 02-subdivided.qmd:877, 887-899, 949. Symbols that collide with existing meanings:
  - $L$ is used for loci (90 reserves it for lines; the chapter uses $m$ elsewhere);
  - $T$ for generations (90: cycle length);
  - $R$ for replicates (90: response);
  - $V_k$ puts the allele index $k$ of 64-67 in a subscript where it is not an index (02-C3).
- **02-M10** 02-subdivided.qmd:12, 1039, caption 1042. "$\alpha$ ... bounds its total" and "$\alpha$ budgets $GD_T$". 00, index and 90 define $\alpha$ as the loss and $\alpha_{\max}$ as the budget; the forward pointer skips 00's definition (02-C5).
- **02-M11** Cross-reference targets:
  - 864-865 cites @sec-hp-popgen for the one-allele-per-line sampling unit, which is stated in @sec-hp-drift;
  - 841-844 and 895-898 restate @eq-hp-drift (and 00's $N_e = n$ check) without citing it;
  - 21-22 points to @eq-hp-gd for "the partition for a set of hybrids", but the partition is the prose after it (00:484-489);
  - 1038 cites only the forward @sec-catalogue for $GD_{WI} = 0$, which 00 already states (02-C6, 02-C13).
- **02-M12** "Pool" names the whole metapopulation at 30, 337, 340, 447 (@tbl-gd-partition), 702-725 and 762, and a heterotic pool (a subpopulation) at 603-615 and 1044-1046 (02-C8).
- **02-M13** 02-subdivided.qmd:90-92:
  - "Expected inbreeding $F = f_{ij}$" is unqualified before the identity-in-state reading is set; it holds for the molecular $F$ only.
  - "What do I gain by recombining these two accessions?" asks more than a coancestry, which carries no merit or dominance information, can answer.

  (02-C10, 02-P8, second part of 02-X20.)
- **02-M14** 02-subdivided.qmd:1094-1099. The drift accounting ($GD_{WS}$ falls by twice $GD_{BS}$'s gain) is transferred to Balding-Nichols redraws. It transfers because $\mathbb E[f_{AB}]$ is unchanged under both, and that shared condition is not stated. 05b:778-783 points back here for the same accounting (02-C11).
- **02-M15** 02-subdivided.qmd:274-286 (@tbl-mating-meter). There is no row for values between the baseline and 1 (partial selfing, mating among relatives, Wahlund), which 182-183 describes. For an all-homozygous sample $G_i = 1$ exactly, not "$\to 1$" (02-X5).
- **02-M16** 02-subdivided.qmd:624-627, 683-686. "Individual genotypes this chapter does not have". Table 1 of the paper prints all 30 genotypes, so leaving them out is a choice, not a lack of data (02-X6, 02-X15). The open equal-weights discrepancy (1017-1021) is honestly declared and is not a defect.
- **02-M17** 02-subdivided.qmd:725-736, 745-755:
  - The Weitzman approach and Reynolds' distance are never defined;
  - the reader is not told that -65.5 % and +1.84 % are changes in different diversity functions;
  - "would rank it first" has no object;
  - the weighted pig column omits SELR and SEWP, which is not said.

  (02-X23, 02-X17.)
- **02-M18** 02-subdivided.qmd:10-16, 270-271, 1029-1034. Three statements without support:
  - "Everything that follows" and "the object every later chapter operates on". 04b, 04d, 04f, 07, 08b, 10, 10b and 11c contain no reference to the partition, its labels, `gd_partition` or any $GD_{BS/BI/WS}$ symbol (grep).
  - The opening promises "which term ... you are allowed to minimise", and the chapter never names one.
  - "Probably the most underused quantity in the paper" has no support.

  (02-P11, 02-X18, 02-X30, part (d) of 02-X24.)
- **02-M19** 02-subdivided.qmd:1059-1081, 966:
  - @tbl-keystone-check is printed and never interpreted;
  - $GD_{WI\text{-}hyb}$ (0.1806) is listed beside the additive terms without saying that it lies outside the sum ($GD_T$ 0.3215 = 0 + 0.2809 + 0.0406);
  - the "Where it is managed" column mostly holds conditional theory;
  - "It is an intervention" (966) has lost its antecedent after the callout.

  (Parts (a)-(c) of 02-X24; 02-X9 apart from $y$.)
- **02-M20** 02-subdivided.qmd:851-852, 866-868, 948-949. The scale of $V_W$, $V_B$ ("variances of the long-term contributions") is not defined where @eq-ne-meta is introduced. $V_W = V_k/2$ appears only at 948, for one population, and $V_W = 1$ for Poisson depends on that scaling (02-P5, definitional part of 02-X27).
- **02-M21** 02-subdivided.qmd:206-207. "Only the departure of $\alpha_i$ from $-1/(2N_i - 1)$ is read". No between-sample spread and no reading rule are given, although the chunk computes the spread (254) (02-P9).
- **02-M22** 02-subdivided.qmd:605-608. The notation parenthesis nests three symbol sets, a function, a chunk label and a dangling "equal when" inside the first sentence of the drift argument (02-P12, parenthesis part of 02-X26).
- **02-M23** 02-subdivided.qmd:1002-1025 and the detours at 309-327, 357-361, 408-427. The source-reading ledger (1012-1025) sits under the heading "A correction published by the authors", which it does not concern, and is separated from @tbl-ct-loss, where the open discrepancy matters. The sentence "The 2005 review was consulted in excerpts" is accurate as a record of this chapter's reading; refcheck has since read it in full (02-P13, 02-X29, the provenance part of 02-X21).
- **02-M24** 02-subdivided.qmd:37, 149, 607. The line beginning `@sec-notation.` (37) is parsed by Pandoc as an example-list marker. Published `docs/02-subdivided.html` therefore:
  - ends the sentence at "candidate hybrids of" followed by an empty `<ol class="example">`;
  - prints "the within-individual frequency that 1 writes x" (line 768 of the HTML);
  - prints "and in 1" (line 1185 of the HTML).

  It is a confirmed published defect. Form is co-owned with `quant-editor` (02-X25, 02-X31).
- **02-M25** Sources and locators:
  - "the small-sample correction $2N_i/(2N_i - 1)$" and "the unbiased gene diversity" (75-76, 204-205) name an estimator without a source. Derived and asserted here, so not decisive (02-B5).
  - $V_W = V_k/2$ (948-949) has a source that was read (C&T 2002, p. 296); @falconer1996 and "ch. 4" remain unverified (02-B6).
  - Tables 1 and 2 are on p. 293, not p. 292 (619) (02-B7).
- **02-M26** 02-subdivided.qmd:757-764, 811-814, 999-1000. Three prescriptions are carried without derivation:
  - Regenerating the near-fixed accession "at larger $N$" does not lower its present $f_{ii}$.
  - "Use $\bar f$ to decide ... regeneration effort": no model links $\bar f$ or $c_i$ to effort, and the only optimisation shown gives that accession weight zero.
  - The core-collection QP is recommended over clustering with no comparison.

  Each is hedged or labelled as a rule of thumb, so none is disqualifying (parts (a), (b) and (e) of 02-X13).

## RULINGS ON THE ADVISORY IDS

### Nature-style referees (02-X)

| ID | Ruling |
|---|---|
| X1, X10, X22, X34 | upheld -> 02-D1 |
| X2, X12 | upheld -> 02-D2. The null-draw frequencies of X2 (43 %, 7 %, 1.5 %) were not re-run; the D rests on the analytic null and the corrected matrix, both recomputed. |
| X3 | upheld -> 02-D3. The migration simulation was not re-run; the D rests on the text. |
| X4 | **dismissed**; see the reasoning after this table. |
| X5 | upheld -> 02-M15 |
| X6, X15 | upheld -> 02-M16. The claimed errata and the closing of the discrepancy are NOT VERIFIED and not needed. |
| X7, X11, X32 | upheld -> 02-D7 |
| X8, X28, X33 | upheld -> 02-D6 |
| X9 | upheld: $y$ -> 02-D11; $GD_{WI\text{-}hyb}$ and "It" -> 02-M19 |
| X13 | upheld: (c), (d) -> 02-D10; (a), (b), (e) -> 02-M26 |
| X14 | upheld -> 02-D9(e) |
| X16 | partly upheld: scope -> 02-D3. The remark that the paper's equivalence "minimising coancestry = maximising $N_e$" is not restated is **dismissed**: 841-844 ($N_s$ static, $N_e$ a rate) is correct and does not contradict the source's long-run statement. |
| X17 | upheld -> 02-M17 (SELR/SEWP). The DESH section is part of 02-M23. |
| X18, X30 | upheld -> 02-M18 |
| X19 | upheld -> 02-D5 |
| X20 | upheld: condition -> 02-D9(b); "what do I gain" -> 02-M13 |
| X21 | partly upheld: provenance -> 02-M23; E-NE, A-NE and bare $\theta$ -> 02-D6. The demand for a schematic is **dismissed**: it is a form request, owned by quant-editor, and not a defect. |
| X23 | upheld -> 02-M17 |
| X24 | upheld: (a)-(c) -> 02-M19; (d) -> 02-M18 |
| X25, X31 | upheld -> 02-M24 (verified in the HTML) |
| X26 | upheld: maize and "This is the reason" -> 02-D10; parenthesis -> 02-M22 |
| X27 | upheld: scope -> 02-D3; definitions -> 02-M20 |
| X29 | upheld -> 02-M23 |
| X35 | upheld -> 02-M1 |

Why X4 is dismissed (this also covers P6, below). Per locus, $s_i - f_{ii} = \operatorname{mean}_l \sum_k (p_{k,l} - \tilde p_k)^2 = 2\,\mathrm{Var}_l(x)$ with $x$ = dosage/2, for any mating system. Verified numerically on an outbred and an inbred subpopulation: 0.1645262 against 0.1645263, and 0.3160889 against 0.3160889. So $GD_{BI}$ is exactly proportional to the among-individual variance of additive genotypic values, which is what selection among individuals acts on, whatever the inbreeding. Under Hardy-Weinberg, $GD_{BI} = pq$ and the additive variance among individuals is $2pq\alpha^2 = 2\alpha^2 \cdot GD_{BI}$. That $GD_{BI}$ is half of $GD_{WS}$ there is a fixed ratio, not a misattribution. The reading in @tbl-gd-partition is correct.

### Methodology panel (02-P)

| ID | Ruling |
|---|---|
| P1 | upheld -> 02-D1 |
| P2 | upheld -> 02-D5 |
| P3 | upheld -> 02-D2 |
| P4 | upheld -> 02-D3 |
| P5 | upheld -> 02-M20 |
| P6 | **dismissed**, same reasoning as X4 |
| P7 | upheld -> 02-D10 |
| P8 | upheld -> 02-M13 |
| P9 | upheld -> 02-M21 |
| P10 | upheld -> 02-D6 |
| P11 | upheld -> 02-M18 |
| P12 | upheld -> 02-M22 |
| P13 | upheld -> 02-M23 |

### Audit (02-R) and refcheck (02-B)

| ID | Ruling |
|---|---|
| R1 | 02-D6 |
| R2 | 02-M1 |
| R3, R4, R5 | 02-M2 |
| R6 | 02-M3 |
| R7 | 02-M4 |
| R8 | 02-M5 |
| R9 | 02-M6 |
| R10, R11 | 02-M7 |
| R12 | 02-M8 |
| B1, B4, B8, B9 | 02-D9 |
| B2 | 02-D8 |
| B3 | 02-D7 |
| B5, B6, B7 | 02-M25 |

## CONTINUITY ITEMS (02-C): owner and status

| ID | Owner | Disposition |
|---|---|---|
| C1 | 02 | 02-D4 |
| C2 | 02 | 02-D11. 90 also owes a $\Delta p$/$y_k$ note only if 02 keeps $\Delta p$. |
| C3 | 02 | 02-M9. If 02 keeps $L$, $T$, $R$ locally, 90 must declare them (Owed -> 90). |
| C4 | 02 | 02-M3 |
| C5 | 02 | 02-M10 |
| C6 | 02 | 02-M11 |
| C7 | 02 | 02-D6 |
| C8 | 02 | 02-M12. The 90:122 wording is Owed -> 90. |
| C9 | 02 | 02-D11 |
| C10 | 02 | 02-M13 |
| C11 | 02 | 02-M14 |
| C12 | 02 and **00** | The 02 side is in 02-D10. **00 is earlier and can be fixed now**: 00:850-853 cites @sec-subdivided for "the managed quantity is an allele frequency in a pool", which 02 does not state and which its selfer bullet contradicts. Either 02 states it after the D10 rewrite, or 00 narrows the citation. Re-check 00 against the rewritten bullet. |
| C13 | 02 | 02-M11 |
| C14 | **05b** (later) | Owed -> 05b. 05b:24 dates the pool-divergence claim to @sec-subdivided, but 00 and the index make it first. |

Carried items from earlier rounds, all still open:
- **index** (earlier, fix now): bare $\theta$ for the group coancestry at index:112-113 (round-1 02-C4).
- **90** (later, Owed):
  - 90:186 "against a base with all alleles distinct";
  - 90:125 "the term recurrent selection erodes";
  - bare $\theta$ at 90:82-83 and 90:734-736;
  - rows for $F_{IS}$, $F_{IT}$, $\tilde p_{k,i}$, $c_i$;
  - the local symbols of C2 and C3 if kept.

## WHAT WAS VERIFIED

Every run used the installed `hybdiv` in `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02/verdict/`.

- **Whole chapter.** `run/02-subdivided.R` (copy of `book/downloads/02-subdivided.R` with a print block appended) exits 0, and every `stopifnot()` passes.
  - Enumeration deviation 4.0e-15.
  - Simulated $\alpha_i$ -0.1421, -0.0433, -0.0105 and $G_i$ 0.4289, 0.4784, 0.4948; $|z| \le 1.04$.
  - $N_e$ 98.19 ($\pm$1.57), 133.90 ($\pm$1.70), 199.03 ($\pm$2.54); $|z| \le 1.13$.
  - $F_{ST}$ 0.1263 against $F^{\text{btw}}$ 0.2242 (ratio 1.7758).
  - Ratio of means 0.2836 against mean of ratios 0.2715.
  - $G$ 0.6441 against census mean 0.6490.
  - @tbl-ct-loss: -6.65 / +1.84 / -3.91 / -0.81 (census), -6.92 / +6.47 / -6.94 / -3.56 (equal).
  - @tbl-keystone-check: 0.1806 / 0.3215 / 0 / 0.2809 / 0.0406 / 0.1263.
- **02-D1.** `we.R`:
  - $\bar f$ 0.32557, $\tilde f$ 0.45348;
  - brackets 0.2509, 0.6080, 0.3307, 0.2798; weighted 0.1004, 0.0811, 0.0882, 0.0560, summing to $\bar f$;
  - exact removal criterion -0.0403, +0.0701, -0.0532, -0.0175, matching the signs of the removal %.

  Algebra: $\bar f_{-i} = (\bar f - 2w_i m_i + w_i^2 f_{ii})/(1-w_i)^2 < \bar f \iff 2m_i - w_i f_{ii} > \bar f(2 - w_i)$. Bracket $= f_{ii}/2 - \tilde f/2 + m_i$, from $\sum_j D_{ij} w_j = f_{ii}/2 + \tilde f/2 - m_i$.
- **02-D2, analytic null.** $\mathbb E[\tilde f] = P + (1-P)\,n/(2N_T)$ and $\mathbb E[\bar f] = P + (1-P)/(2N_T)$, so the ratio of expectations is $(n-1)/(2N_T-1) = 3/59 = 0.05085$.
  - Simulation `nullfst.R` (seed 42; 100 draws, 2000 loci, `ct_partition()`): mean 0.05071, s.e. 0.0001.
  - Corrected diagonal (`we.R`): $F_{ST}$ 0.1505, $GD_{BS}$ 0.1030, removal -5.90 / +2.23 / -3.31 / -0.53 %, eigenvalues 1.459, 0.322, 0.160, -0.0186.
  - Grid optimum (step 0.005): $\mathbf c$ = (0, 0, 0.25, 0.75), $GD$ 0.7031. The plug-in $\mathbf c$ evaluated under the corrected $\mathbf f$ gives 0.7002.
  - Plug-in OC: (0.522, 0, 0.270, 0.208), $GD$ 0.68737.
- **02-D3.** C&T 2002 p. 296 (`pdftotext` of the local PDF): "Assuming large Nn and using a linear approximation" precedes Eq. 14. Body 859-863 against callout 956-964 and 1009-1010, read.
- **02-D4, 02-D5.** Algebra: $p_A q_B + q_A p_B = 2\bar p\bar q + (p_A-p_B)^2/2$ holds with no $d_k$, and $GD_T + GD_{BS} = 1 + \tilde f - 2\bar f = 1 - f_{AB}$ for equal weights. Numerically (`ks.R`, seed 7): $GD_T + GD_{BS}$ = 0.3620456 = $1 - \theta_{AB}$.
- **02-D6.** `ks.R` with 07's formula on `book/data/metric_redundancy.csv`:
  - residual s.d. fractions: theta_between 0.6525, A_NE 0.5556, E_NE 0.5226, alleles_retained 0.5215, n_lines_used 0.5030;
  - $1 - x^2$ = 0.574, 0.691, 0.727, 0.728, 0.747.

  07:416 reads "a fraction of 0.52 corresponds to $R^2 \approx 0.73$".
- **02-D7, 02-D8, 02-D9.** PDF of C&T 2002 (`ct.txt`):
  - p. 297 text (no "pre-breed"; "it is expected ... general guide for conservation");
  - p. 298 "Although this was arbitrary" and "minimum levels of contributions of each breed";
  - p. 292 "infinite number of loci";
  - p. 295 "might be desirable";
  - p. 293 "the subpopulation with the largest overall distance";
  - Table 2b: $\alpha_i$ -0.3532 ... 0.2059, $F_{IS}$ -0.0775.

  Toro & Caballero 2005 §3a, §3e and Table 5 consumed from refcheck (full text, PMC).
- **02-M1.** `ks.R`: distinct lines used in the seed-7 sample are 14 (A) and 18 (B).
- **02-M24.** `docs/02-subdivided.html`: the empty `<ol class="example">` after "candidate hybrids of", "frequency that 1 writes", "and in 1"; no `sec-notation` link anywhere in the file.
- **02-M18.** grep across 22 later chapters: zero matches for the partition labels or symbols in 04b, 04d, 04f, 07, 08b, 10, 10b, 11c.
- **X4/P6 dismissal.** `gdbi.R` (seed 3): $s_i - f_{ii}$ = $2\,\mathrm{Var}(x)$ to 1e-7 for both subpopulations; outbred $H_e$ 0.3327 against $GD_{BI}$ 0.1645.
- **02-M6.** Read `book/scripts/make_downloads.R:41-88`. It detects packages by `pkg::` and `library()` only. It rewrites each qmd as (body truncated at the marker) + the same footer, which is idempotent when the footer is present.

## NOT VERIFIED

- The equivalence $N_e = 4N/(2+V_k)$ attributed to @falconer1996 "ch. 4". No copy is available. Non-decisive: the chapter's result rests on the gene-dropping oracle, which was run.
- The migration simulation of 02-X3 (ratios 1.44-1.97). Non-decisive: 02-D3 rests on the text.
- The genotype-level recomputation of Table 1 (02-X6, 02-X15) and the claimed paper errata ($F_2$ = 0.8383; "minimise effective size"). Non-decisive: the chapter declares the discrepancy open and does not rest on it.
- The Toro & Caballero 2005 text, not read by me. 02-D8 and 02-D9(a) are taken from refcheck at full text, as the procedure allows under criterion 7.

## OPEN IDS BY OWNER

**Writer (02 prose):**
- disqualifying: 02-D1, D2, D3, D4, D5, D6, D7, D8, D9, D10, D11;
- non-disqualifying: 02-M1 (prose), M2 (R5 sentence), M3 (naming), M8, M9, M10, M11, M12, M13, M14, M15, M16, M17, M18, M19, M20, M21, M22, M23, M24, M25, M26.

**Programmer (chapter chunks of 02):**
- 02-M1 (assert both pools; number inline);
- 02-M2 (inline values and parameters);
- 02-M3 (assert the $2 - F^{\text{btw}}$ identity);
- 02-M4 (assert the frequency form);
- 02-M5 (guard);
- 02-M7 (formatting, `[[ ]]`).

Any chunk added to back a narrowed claim of D1, D2 or D5 also falls here.

**Programmer (book-wide):** 02-M6 in `book/scripts/make_downloads.R`. **Fix now.**
- The change only alters the `# It also calls ...` header of `book/downloads/*.R`.
- The qmd rewrite in that script is idempotent (truncate at the marker, re-append the identical footer), so no chapter source changes, no `_freeze` hash moves and no chapter re-executes.
- Confirm with an empty `git diff --stat -- 'book/*.qmd'` after running it. The new download headers reach `docs/` only at the next render.

**Earlier chapters, fix now:**
- `00` (02-C12, citation at 00:850-853, re-checked against the rewritten 02-D10 bullet);
- `index` (bare $\theta$, index:112-113).

**Later chapters, Owed:**
- `05b`: 02-C14;
- `90`: the carried rows and wordings listed above, plus the declarations C2/C3 entail if 02 keeps $\Delta p$, $L$, $T$, $R$.
