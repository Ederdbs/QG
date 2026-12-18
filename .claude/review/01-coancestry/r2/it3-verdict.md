# 01-coancestry -- round 2, iteration 3 -- verdict

Text judged: `book/01-coancestry.qmd` (md5 c40e5cd42b9943766315dec2557188d1), as a diff against the it2 text (scratch copy `ch01/it2/01.Rmd`, md5 7ebee09b6d1e99ebccc6dbab8a28501a, the md5 recorded in it2). Also judged: `R/01_metrics.R:201-205` (roxygen of `freq_metrics()`), `man/freq_metrics.Rd`, `book/downloads/01-coancestry.R`.
Inputs: it2-verdict, editor.md, editor-response.md (writer and programmer). Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch01/it3`.

```
VERDICT: APPROVED
```

## PREVIOUS IDS

- 01-M19 -- CLOSED -- 01:684-688 now reads "fixes m^{-1} sum_k (p_{S,k}^2 + q_{S,k}^2), the unweighted mean over the managed panel of the expected homozygosity, and with it GD_S = 1 - theta_S of @eq-hp-gd, the same mean of the expected heterozygosity". The formula is named as homozygosity and GD_S as its complement, consistent with @eq-hp-gd (00:478, GD_S = 1 - theta_S = m^{-1} sum 2 p q = H_e). Roxygen `R/01_metrics.R:203-205` says "the unweighted expected homozygosity, and with it the unweighted `He = 1 - mean(p^2 + q^2)`", which is what `he_nei()` (R/01_metrics.R:76-79, `mean(2 * p * (1 - p))`) computes; `man/freq_metrics.Rd:33-34` carries it.
- All other IDs closed in it2 stay closed: the diff touches none of their text except by the form edits listed below, none of which changes a claim.

## DISQUALIFYING FAILURES

None.

Changed text checked:
- **01-E10, f_mol / f_ped (01:327-328, 338).** Caballero & Toro 2002, p. 292 (local PDF text): "infer (relate) genealogical coancestry (f-bar) from molecular coancestry (f-bar_m) using the relationship 1 - f-bar_m = (1 - sum_k p_k^2)(1 - f-bar), where p_k is the allele k frequency in the base population (Caballero and Toro 2000)". The chapter's relation is the same equation with f-bar_m -> f_mol and f-bar -> f_ped; the symbols are defined in the same sentence and the text does not present them as the source's. The source applies it to mean coancestries; the chapter applies it per pair with f_ped = A_ij/2. The relation is affine in f, so it holds for every pair in expectation when it holds for the mean, and the per-pair form is exactly @eq-hp-ibs-ibd (00:570: E[f_ij] = A_ij/2 + (1 - A_ij/2) floor), so "their relation with f_ped = A_ij/2, written per biallelic marker and averaged over markers" is correct. Neither symbol occurs elsewhere in `book/*.qmd` (grep); 00 writes the pedigree coancestry as A_ij/2, which the chapter keeps. No clash with 90's f-bar remains.
- **01-E7 (01:483).** `[@balding1995]` added at first use of the Balding-Nichols model, the key 03 uses for the same model. Attribution of the model's name to its authors; nothing beyond it is attributed.
- **01-E8 (01:667-668).** The gloss is outside the quotation, which is unchanged against the Meuwissen 2020 abstract text (local PDF, line 43 of the extraction: "on drift, following VanRaden and as in GCTA, drift was low at the expense of a high rate ..."). See NOT VERIFIED for the expansion.
- **Captions (01:167, 218, 415, 455, 632).** Each now matches its chunk: subsets of size `sample(2:N, 1)` over 1000 draws; `se100 = sd/sqrt(20000)` is the s.e. of the mean; panel floor with `p <- colMeans(X)`, the frequency in the N hybrids, as the prose at 01:402-409 states; s-bar as mean diagonal, as 01:474; G_0.5 = 4f - 2J as @eq-g05 and the chunk's `all.equal(G05, 4 * f - 2)`. No caption contradicts the text.
- **Pointers (01:57-58, 61, 93, 403, 592-593).** @sec-f-diagonal resolves to the new id at 01:444 (unique in `book/`); A2 is named at 01:15; @eq-g-sum-zero is the 1'G1 equation; the base-population floor is the second term of @eq-hp-ibs-ibd (00:570); "the map of @eq-g05" is the derived map. The sentence at 01:402-403 keeps the panel floor and the base-population floor distinct, as before.
- **Table row labels in code font, `Centring` column, math in the Matrix column, callout class, British spelling, IBD expansion.** Form; no number, claim or cross-reference changed. Prose that cites row names in code font (`sum_G`, `theta_S_on_G`, `Ns_on_G`, `min_G`, `heterozygous_fraction`) now matches the tables. No text in `book/`, `R/` or THREAD.md refers to the old `Centering` column or to "Reading the diagonal" by position.

## NON-DISQUALIFYING OBSERVATIONS

None.

## WHAT WAS VERIFIED

- **Diff it2 -> it3.** `diff ch01/it2/01.Rmd book/01-coancestry.qmd`: 27 hunks, all listed in editor.md / editor-response.md; no unlisted change.
- **Whole chapter, executed.** `knitr::knit` of a scratch copy with the book's `_common.R` (installed `hybdiv`): no error or warning, every `stopifnot` passes. Tables unchanged from it2: sum_G -4.179e-11, theta_S_on_G -5.348e-17, Ns_on_G -9.349e+15, min_G -0.1389; Ns 0.7442 / 0.6943 / 0.7445; MC 75.7129 vs 75.5192, se 0.1065; f 0.6448 / 0.8318 / 0.8192 / 0.6717; floor 0.6719, 0.5271 / 0.8710; diagonal 0.8192 / 0.6383 / 0.3617 / 0.3617; G_0.5 0.579 / 1.327. Row labels render as code spans.
- **Package.** `git diff R/01_metrics.R`: only roxygen/comment lines changed. `devtools::test(filter = "metrics")`: all pass (metrics and stage-metrics). `man/freq_metrics.Rd` carries the new text.
- **Download script.** `book/downloads/01-coancestry.R` carries the new text (f_mol/f_ped at 391-392, @sec-f-diagonal at 122, callout-important at 334, backticked labels) and the knitr line at 11: regenerated after the last edit.
- **Algebra.** Mean of f over S x S = m^{-1} sum_k (p_{S,k}^2 + q_{S,k}^2) (from @eq-f-molecular, averaging x_i x_j + (1-x_i)(1-x_j) over i, j in S), so 1 - theta_S = m^{-1} sum 2 p_S q_S: the M19 sentence is an identity. Rearranging the C&T relation: f_mol = f_ped + (1 - f_ped) sum p^2, i.e. @eq-hp-ibs-ibd with f_ped = A_ij/2.
- **Source.** Caballero & Toro 2002 p. 292 symbols and relation, and the Meuwissen 2020 abstract sentence containing "GCTA", read in the local PDF extractions (`ch01/r2-vm3/ct2002.txt:226-236`, `meu2020.txt:43`).

## NOT VERIFIED

- 01:667-668 "GCTA: the genome-wide complex trait analysis software". Meuwissen et al. 2020 do not expand or cite GCTA (grep of the full extraction finds it only in the abstract), and `references.bib` has no entry for it. The expansion agrees with the software's published name as I know it (Yang et al. 2011, AJHG), but I did not check it against a source in the tree. Non-decisive: it glosses an acronym inside a quotation; no argument rests on it.
- Items carried from it2 (VanRaden 2008 full text for "first parametrisation", falconer1996 ch. 14, Malecot gloss, Lindgren 1997, Eding & Meuwissen 2001, Nejati-Javaremi 1997, Toro 2014): unchanged, non-decisive.
- Rendered HTML/Typst not produced (deferred to part close); the Typst width of tbl-matrix-roles with math in the Matrix column is the editor's open check, not mine.

## OPEN IDS BY OWNER

- **Writer / programmer (01):** none.
- **Owed to other chapters (unchanged from it2):** 08b:272 (01-D1 propagation); 05b:35 (01-C5); 07:88-89 (01-C10); 90 notation rows (01-E14: GD_S, G-bar_ii, 1_S, p_{S,k}, p_{b,k}/q_{b,k}, f-bar^L_AB, epsilon vs varepsilon).
- **Orchestrator:** THREAD.md:174/:181 wording (from it2); 01-M18 footer at next full regeneration (recorded).
- **Editor:** Typst-width check of tbl-matrix-roles at part close (01-E12 follow-up).
