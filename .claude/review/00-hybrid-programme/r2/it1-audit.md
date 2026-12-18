# 00-hybrid-programme -- round 2, iteration 1: audit

Scope: `book/00-hybrid-programme.qmd` (765 lines, committed at df05493; working tree clean for the chapter).
Read-only. Fresh pass: round-1 reports not read. Inputs: `THREAD.md` (00 entry and every Owed item naming 00),
`part-introduction.md`. Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad`
(`ch00.R` = purl of the chapter, `seeds00.R`, `sub500.R`).

## Findings

**00-R1 (M) -- the Kadoumi et al. passage leaves out two limits, and 08 and 11 cite it for "the limits".** `00:345-362`.
08:310 says "@sec-hp-cycle gives the numbers and their limits", 11:386 says "@sec-hp-cycle gives the same numbers with their limits", so 00 is where the book keeps those limits. Two that 11 reports are missing from 00:
(a) the survivor sample: 11:380-383 says that before the genomic-selection era (eras 0-2) the data hold only the inbreds that fed the modern programme, and the authors call the bias in the early diversity estimates uncertain in size and direction. The early values are exactly the starting points 00 quotes (F_ST 0.178, NSS H_e 0.371).
(b) "with SS stable" (00:352): 11:371-375 qualifies this. SS H_e is 0.278 -> 0.281, but the SS share of markers with MAF < 0.05 rose by 20.76 %, so stable H_e does not mean an unchanged frequency spectrum.
Fix: add (a) to the list of limits, and write "SS H_e stable" with the MAF qualification, or cite 11 for it.

**00-R2 (M) -- the prose defines $F_{hom}$ differently from the code.** `00:572-576`: "$F_{hom}$ ... is the proportional loss of expected heterozygosity against the same base".
The natural reading is $1 - H_e/H_{e,0}$, a ratio of means. `freq_metrics()` (`R/01_metrics.R:226`) and @eq-era-fhom (05:230-231) compute $1 - m^{-1}\sum_k H_{t,k}/H_{0,k}$, a mean of per-marker ratios. The $F_{drift}$ sentence two lines above does say "averaged over markers"; the $F_{hom}$ sentence does not.
On the chapter's own `S_div`: mean of ratios $-0.00697$ (what the code reports) against ratio of means $-0.00467$ (what the sentence describes), on the 1934 markers with $p_0 \in (0,1)$. The two differ by a factor of 1.5.
The difference matters because the per-marker standardisation is what 05 studies (the MAF weighting, @tbl-era-maf-weight). The same applies to "so $F_{hom}$ reads the $H_e$ of that pool" (00:575): it reads a marker-standardised loss, not $H_e$.
Fix: "the mean over markers of the proportional loss of expected heterozygosity, @eq-era-fhom".

**00-R3 (M) -- the restated A5 no longer matches the A5 that 05 declares.** `00:29-32` (and 00:18-20, "restated here").
00 lists "markers neutral and biallelic ... in linkage equilibrium within pool because `simulate_lines()` draws each locus independently (A5)". 05's A5 (05:109-140) differs on both points:
- 05 removed neutrality from the assumption itself: "the statement 'markers are neutral' is not made without that qualification", followed by three cases.
- 05 limits linkage equilibrium to the *founding draw*: recycled lines share ancestors.
00:37-42 qualifies neutrality in the next paragraph, but the bullet still presents it as part of A5, and the founding-draw restriction is absent. Every number in 00 uses founding draws, so nothing computed here is wrong. The defect is that the list a reader carries forward as "A1-A8" is not the one 05 declares.
Fix: rewrite the A5 bullet as "markers biallelic, coded 0/0.5/1 ...; in linkage equilibrium within pool in the founding draw; neutral only where stated (next paragraph)".

**00-R4 (L) -- "near twice" is not computed, and an exact identity lies behind it.** `00:578-584`.
"$F^{\text{btw}}_{ST}$ ... near twice the first" is a quantitative claim that no chunk of the chapter computes. For two pools of equal weight (always true for a set of A x B hybrids, and true for the 25 + 25 lines), $GD_{BS}/GD_T = F^{\text{btw}}/(2 - F^{\text{btw}})$ exactly, so the ratio is $2 - F^{\text{btw}}_{ST}$. Measured here: $F_{ST}$ 0.1024, $F^{\text{btw}}_{ST}$ 0.1858, ratio 1.814, identity residual $-1.9\times10^{-16}$.
`gp[["F_ST"]] == GD_BS/GD_T` is also stated (00:579) and not asserted; its residual is exactly 0.
Fix: add both to the `stopifnot()` of `hp-heterozygosity`. `theta_decompose(GL, pool, fL)` gives `Fst_Wright` and `Gst_Nei` directly. Print the ratio inline, or state the identity.

**00-R5 (L) -- the partition sum is stated but not asserted.** `00:401-406` states $GD_T = GD_{WI} + GD_{BI} + GD_{BS}$, and `hp-heterozygosity` already holds `gp` but asserts only $GD_{WI} = 0$, $H_e = GD_T$ and $H_o = GD_T + GD_{BS}$. Residual of the sum: 0. Fix: one line in the existing `stopifnot()`.

**00-R6 (L) -- the $N_s \in [1/2, 1]$ claim is not computed.** `00:704-710` derives the bound but shows no value on the book's data. Here $N_s$ = 0.744 on all 625 hybrids and 0.746 on `S_div`, both inside the bound. Fix: print one value inline and assert `0.5 <= Ns && Ns <= 1`. This illustrates "not a head count" with a number.

**00-R7 (L) -- the GCA-check tolerance is not set from theory.** `00:145-146`: `gca_err < 1e-10` is an absolute bound. Every other exact identity in the chapter uses the relative `tol_id = 2 m eps` (00:57-58).
The naive rounding bound for a row mean of $H_1$ is $m\,\varepsilon\,\max|H_1| = 2000 \times 2.2\times10^{-16} \times 391.4 = 1.74\times10^{-10}$, which is larger than the 1e-10 used. The check passes (observed $3.7\times10^{-13}$) because rounding errors cancel, not because the tolerance was derived. The bound also scales with $m$, so the check would get more fragile at a larger $m$.
Fix: `isTRUE(all.equal(g1, rowMeans(H1) - mean(H1), tolerance = tol_id))`, and keep `gca_err` for the printed deviation.

**00-R8 (L) -- Kadoumi et al.'s statistic uses the book's symbol without a qualifier.** `00:346`, `00:351`. "$F_{ST}$ between SS and NSS rising from 0.178 to 0.223" uses the symbol that 00:578-580 then fixes as the book's $GD_{BS}/GD_T$. The chapter itself rules that two different $F_{ST}$ statistics are never read against each other (00:583-584), and the book nowhere states Kadoumi et al.'s estimator. The argument at 00:349-351 does not depend on the estimator. Fix: "their $F_{ST}$ (estimator as in the paper; not necessarily the book's $GD_{BS}/GD_T$)".

**00-R9 (L) -- the heterosis sentence is compressed until it reads as a contradiction, and it drops a condition.** `00:72-74`: "divergence ... adds to that value only where it falls on loci with dominance: under neutral divergence expected heterosis does not move".
- A first reader sees divergence that adds, followed by divergence that changes nothing. The missing step is in 05b:770: under neutral divergence the divergence term rises and the shared term falls one for one, in expectation.
- The invariance also needs $d_k$ independent of the frequencies (05b:536; 11:682 carries the condition). 00 omits it.
Fix: "... does not move in expectation, for dominance effects independent of the frequencies: the divergence term gains what the shared term loses (@sec-heterosis)".

**00-R10 (L) -- the GCA tester example reports no dispersion, though one costs under a second.** `00:147-171`. The correlation 0.859 and "3 of the five best" come from one gamma draw of $d_k$. The text declares this ("one dominance draw, one seed ... not a general estimate"), so it is not a defect of honesty.
Over 20 draws of $d$ (seeds 1-20, same lines and halves) the correlation ranges 0.747-0.941, mean 0.870. Fix (optional): report the range over draws next to the single value.
The additive-part claim (00:164-171) was checked and holds:
- with $a_k \sim N(0, \bar d)$, 0 of 20 draws fall below 0.859 (range 0.927-0.968);
- with $a_k \sim N(0, \bar d/10)$, 9 of 20 fall below.
So the additive part "tends to raise" the correlation and "can lower" it on a single draw, as stated.

**00-R11 (L) -- a quotation that is not literal.** `00:121-122`: "@sec-mating-estimation writes the GCA of a pool-A line as $\sum_k [a_k + d_k(1 - 2p_{Bk})]\,\delta u_{ik}$". 04e writes $1 - 2\bar v_k$, with $\bar v_k$ the mean of the tester lines in the factorial (@eq-mating-gca, 04e:265-267). The quantities agree when the testers are pool B. Fix: cite @eq-mating-gca and say "with $\bar v_k$ the testers' frequency, $p_{Bk}$ when the testers are pool B".

**00-R12 (L) -- literature values are typed by hand, three times across the book.** `00:347-352`: 0.178, 0.223, 0.430, 0.420, $-2.33$%, 0.371, 0.279 are quoted from @kadoumi2025, which is not in the repository. They agree with 11:370-386, and $-2.33$% equals $(0.420 - 0.430)/0.430 = -2.326$%. The same values are also typed at 11:370-386 and 04f:1036 (0.223). Under criterion 1 this is a finding of record, not an error. Fix (optional): one versioned `book/data` file with the quoted values, read by the three chapters, keeps them in sync.

## Criteria checked without a finding

1. **Inline numbers.** Every computed number in the prose is inline `r`. The only typed numbers are the literature quotations (00-R12) and theory constants ($1/4$, the factor of two, three s.e.). The rendered `docs/00-hybrid-programme.html` carries the values of a fresh run: 0.859, 0.3281, 0.3209, 0.3296, 0.0336, 0.7264, 0.6351, 0.597, 0.612, 0.346.
2. **Seeds.** `set.seed()` sits immediately before each draw: 4 (`rgamma`), 5 (`replicate` of subsets), 21 (IBS), and 11, 12, 13 (one per drift arm). `simulate_data()` seeds internally (`cfg$seed`), and `sel_greedy(w = 0)` is deterministic. No AlphaSimR.
3. **Identities.** Asserted with `stopifnot()`:
   - $f^L$ against `molecular_coancestry(GL)`;
   - the GCA row effect;
   - the random-subset expectation (Monte Carlo);
   - greedy above the candidate set;
   - $H_e(A) = 1 - \theta_A$;
   - $GD = H_e$ on all hybrids and on `S_div`;
   - $H_e = GD_T$ and $H_o = GD_T + GD_{BS}$;
   - $GD_{WI} = 0$;
   - @eq-hp-ibs-ibd (Monte Carlo);
   - $F_{(ab)} = f^L_{ab}$, $s_i = (1 + F_i)/2$ and $\theta_S = \mathbf w'\mathbf f^L\mathbf w$;
   - @eq-hp-drift (Monte Carlo) and the selfing ordering.

   Not asserted: the partition sum, $F_{ST} = GD_{BS}/GD_T$, the "near twice" relation and the $N_s$ bound (00-R4 to 00-R6).

   The no-selfing recursion in `hp-drift` (00:665-672) was re-derived: the copy-pair correlation $(1+w_t)/(2n) + (1 - 1/n)c_t$ is exactly $E[\rho]$ over the $2n$ copies, so $H_t/H_0 = 1 - c_{t+1}$. The founding values $c_0 = 0$, $w_0 = -1$ are correct. The selfing and DH expectations are exact for the plug-in $H$.
4. **What the chapter reads.** Only `_common.R` and the installed package. No `report/`, `data/`, `reference/`, and no `book/data`.
5. **Exports.** The nine package functions the chapter calls are exported. The installed build (2026-11-17) is byte-identical to the working tree (deparse compare) for those and for `build_ctx` and `freq_metrics`. No `devtools::install()` is needed.
6. **Chunks and figures.** No chunk change is proposed. Every chunk is labelled except the `include: false` setup, and the only figure (`fig-hp-cycle`) is labelled. `docs/00-hybrid-programme_files/figure-html/` and `book/_freeze/00-hybrid-programme/` hold only `fig-hp-cycle-1.*`, and nothing would be orphaned. The freeze hash (html and typ) equals the md5 of the current qmd (`76536c84...`). The figure was inspected: its caption and alt text match it. `book/downloads/00-hybrid-programme.R` has the same code as the current chapter and, run standalone in an empty directory, reproduces every echo.
7. **Stochastic assertions over 20 seeds.**
   - Random-subset mean within 3 s.e.: 19 of 20 seeds pass. Seed 16 fails at $z = 3.50$. Over 1000 seeds the false-failure rate is 0.002, against a nominal 0.0027, so the check is calibrated and does not hold only on its own seed. Chapter $z = -0.67$.
   - IBS full sibs and unrelated pairs: 40 of 40 pass, max $|z|$ 2.08.
   - Drift, three arms: 60 of 60 pass, max $|z|$ 2.25. Pooled over the 20 seeds, bias $z$ is 0.41, $-0.43$ and 0.93, so there is no systematic bias, although all three chapter-seed $z$ are negative ($-1.14$, $-1.25$, $-1.61$).
   - Ordering no-selfing > selfing: 20 of 20, margin about 7.9 s.e. of the difference.
   - Cost: 27 s for the whole 20-seed rerun.
8. **Comparisons.**
   - Drift arms: the unit is the pedigree, $n$ = 1000 per arm, s.e. across pedigrees. Seeds are independent across arms, and pairing is not needed because the founders are deterministic and identical across arms.
   - Random subsets: 200 draws, with s.e.
   - GCA halves: one draw, declared (00-R10).
   - Greedy against random: one deterministic plan against 200 draws, with the maximum shown.
9. **Data producers.** No `book/data` file is read.

## THREAD Owed items naming 00, and part-introduction input

- THREAD:159 (00:575-581 against 08): settled. 00:578-584 agrees with 08's $F_{ST}$ / $F^{\text{btw}}_{ST}$ / $G_{ST}$.
- THREAD:518 (00:327-331 kept true): still true at 00:327-333 (usefulness criterion alone puts the loss at S2; a diversity term gives similar shares; cached and conditional).
- THREAD:633 ("candidate pool" in 10b): 00 contains no "candidate pool" (grep). The open text is 10b's.
- part-introduction C4 (owner 00, "used throughout the book"): settled. 00:173-178 now says the names are those of @sec-stages and "not all of them use the names"; @tbl-hp-stages is cited by 02, 04, 04b, 04e, 05b, 08 and 08b.
- part-introduction C9 (owner 00): settled. The repeated "readable after" sentence and the reading-map duplicate of the preface table are gone (00:755 points to the Preface), and @sec-hp-not-animal is now cited by 02:16 and 11:270.
- C1, C5-C8, C10 are owned by `index` and were not judged here.
- Cross-references: every `@sec-`, `@eq-` and `@tbl-` target resolves (no `?@` in the rendered HTML). The reading map agrees part for part with `_quarto.yml`.

## Summary

12 findings: 3 M (00-R1 Kadoumi limits, 00-R2 $F_{hom}$ definition, 00-R3 restated A5), 9 L. No H.
All asserted identities and all Monte Carlo checks hold, the latter over 20 seeds at their nominal rates.
The freeze, `docs/` and the download script are current.
