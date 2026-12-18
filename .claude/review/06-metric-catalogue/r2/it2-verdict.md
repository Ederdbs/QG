# 06-metric-catalogue -- round 2, iteration 2, verdict (quant-head)

Text judged: `book/06-metric-catalogue.qmd` (1243 lines, uncommitted edits of the writer's it1 response) and the one-sentence edit at `book/05-genomic-era.qmd:337`. Read: it1-verdict.md, it1-response.md, the chapter in full, the 05 chunks the new text cites (`tbl-era-step6-seeds`, `tbl-era-signature-z`, `tbl-era-hom-two-levels-null`), 02b (`sec-response-genic`), 07:925-985 and 07:991-999. Chapter knitted end to end in a scratch copy (`.../scratchpad/h06c/book/ch.Rmd`, no Quarto render; installed `hybdiv` compared with the source tree, 216 exported functions, 0 differ): exit 0, 32 s, every `stopifnot()` passes.

VERDICT: REJECTED

## PREVIOUS IDS

- 06-D1 -- CLOSED -- opening (06:15-17), section opening (06:1104-1113), caption of `tbl-catalogue-z` and 05:337 now say "eight"; the metrics not read here are listed; the claim that 05 reads `cov_diag`, `rare_retained` (`tbl-era-signature-z`) and GD_BS, F_hom, F1 heterozygosity (`tbl-era-hom-two-levels-null`) against the same null holds (05 builds `null60` with the identical call, `B = 2000, B_full = 1000, seed = 7`).
- 06-D2 -- CLOSED -- chunks `gdbs-permutation` and `tbl-catalogue-gdbs-shares` run the exact control (permutation of truncation's usage counts within pool, as `step6_draw()` of 05). Independent re-run (own script, 4000 permutations, seed 99): permutation mean 0.05107, s.d. 0.001201, share 0.919, z 1.12, `GD_BS` from usage weights asserted equal to `gd_partition()`; chapter 0.0511 / 0.00119 / 92 % / 1.1 / p 0.25. Single baseline (300-draw mean 0.0358) throughout, every share carries its Monte Carlo s.e., "the matched rule" and "not settled" removed, the interpretation is aligned with 05 ("mostly the concentration of usage ... smaller contribution of which lines"), the 8 % remainder is declared not shown to be zero, the delta-method formula re-derived by hand (d/dg = 1/den, d/dR = (g - T)/den^2).
- 06-D3 -- CLOSED -- chunk `alpha-draws`, 40 founder draws: 2.00 % to 5.83 %, median 3.82 %, at least 5 % on 3 of 40 (chapter). Independent re-run with a different null (B = 2000, seed 11): 2.02 % to 5.85 %, median 3.84 %, 3 of 40 (5.85, 5.16, 5.05 %). The text states draw 1 as one draw, gives range and count, and scopes the transfer.
- 06-D4 -- CLOSED -- the z side (12 of 20 at z < -2, all losses, exact 95 % interval 0.36-0.81; ANE 20 of 20) and the alpha side (capped truncation 0.03-0.94 %, below 1 % on 40 of 40; my re-run 0.051-0.936 %) are now stated as two different quantities; the bridge "z = -2 is alpha = 2 x CV of GD" is correct (alpha = 2 s.d./GD_ref) and the stated limits (20 / 40 draws, one n, one scale, smaller nulls) are in the paragraph.
- 06-M1 to 06-M14 -- CLOSED (counted items resolved: "largely" with the two Spearman values -0.76 / -0.44 live; A-NE gap `N^-1 sum_S min_j eta_ij` re-derived and asserted; "fixed theta_AB" qualifier; A2 at first F1 statement; `fL` description; frequency group; "candidate set"; N_s bounds sentence; five-selection wording; explicit `seed = 7`; the Toro gloss separated; signature wording; timing sentence with the ratio asserted > 1; new CV paragraph printing 0.0012 / 0.053).
- 06-M15 -- CLOSED as declared second-hand: the text says the reference was not read, no verifiable record was found, no bib entry; no attribution rests on it beyond "as reported there, p. 3".
- Owed, correctly not counted against 06: 07:1024 ("re-measures theta"), 07 `sec-choosing-ane` (07:995-999 still says the constraint on GD "fails to flag capped truncation on some draws"; 06 now says that holds for a z threshold and not for an alpha budget), 90 rows (`rare_retained`, `cov_diag`, H_lambda, A_lambda, B_full, theta_N, S_L), `alleles_retained()` oracle and test, "candidate pool" residue in 08b/10b/11b/12 (12:198 cites `tbl-catalogue-gdbs-conc`, still valid).

## DISQUALIFYING FAILURES

- **06-D5** [criterion 5; created by the 06-M9 rename] `06:1014` (caption of `tbl-catalogue-gd-baseline`) against the table it captions (`06:1022`) -- the row was renamed `GD_population` -> `GD_candidates` and the caption's first definition says "GD_candidates: GD of all 625 hybrids", but the same caption defines the last row as "$100(\text{GD\_population} - \text{GD\_ref})/\text{GD\_population}$". A name that no longer exists in the table survives inside the formula of the same caption, so the caption defines one quantity under two names. The identical sentence is in the generated `book/downloads/06-metric-catalogue.R:1077`. Criterion 5 names a renamed metric that differs between text, table and caption.

## NON-DISQUALIFYING OBSERVATIONS

- **06-M16** `06:1144-1146` -- "truncation's change in theta (+2.01 %, ...) is 17.1 null s.d. of GD": the +2.01 % is measured from the chapter's random subset (seed 42), the 17.1 from the null mean; the two agree only approximately (2.01 % / CV 0.0012 = 16.8). The inference "which is why" is sound in direction; the sentence reads as an identity.
- **06-M17** `06:1219-1221` -- "a budget of 1 % or more" is a threshold equal to the observed maximum rounded up (0.94 %); not declared exploratory. It is a count over the 40 draws and scoped to them, so not disqualifying; the per-draw Monte Carlo error of alpha (null of 300 subsets, about CV/sqrt(300), 0.01-0.02 pp) is not stated (my re-run with a different null moves the minimum 0.026 -> 0.051 %, the maximum 0.940 -> 0.936 %).
- Two non-disqualifying items, below the threshold of three; they do not enter the verdict.

## WHAT WAS VERIFIED

- Chapter knit: `Rscript -e 'knitr::knit("ch.Rmd")'` in the scratch copy: exit 0, 32 s, all assertions pass. Live values equal the text: shares 80.6 / 49.3 / 27.2 / 91.9 % (s.e. 0.4 / 0.4 / 0.3 / 0.2), N_e,lines 4.5 and 11.8, z -17.1 / 35.1, capped z on GD -4.16 to -0.35 (12 of 20), ANE 14.0 to 18.8, alpha 4.13 %, 2.00-5.83 % (3 of 40), capped alpha 0.03-0.94 %, CV 0.0012 / 0.053, Rayleigh excess 0.017 %, Spearman -0.76 / -0.44.
- Permutation control and 40-draw alpha: independent script `.../h06c/v.R` (outputs quoted above).
- Algebra: share SE by the delta method; A-NE gap; alpha = 2 CV at z = -2; $\mathrm{Var}(x_k) = H_{S,k}/4$ in 02b supports "genic variance contains the within-pool part and not the between-pool part".
- Cross-references: all labels the new text uses resolve (`tbl-era-step6-seeds`, `tbl-era-signature-z`, `tbl-era-hom-two-levels-null/-het`, `sec-era-step2/3/6`, `sec-response-genic`, `sec-choosing-recommendation`); 05:337 "reads eight of the metrics against it" matches 06; 07:938-947 puts N_e,par inside the optimiser as 06:295-296 says; `GD_population` occurs in no other chapter, R/ file or README.

## NOT VERIFIED

- Rendered HTML/Typst, `_freeze`, `docs/` (stale by the render batch). Toro 2020, Cockerham 1967, Lacy 1989, Bell & Dean 1970, Bennewitz & Meuwissen 2006: declared in the text, no number rests on them. `alleles_retained_fast()` against its literal definition (owed to the package).

IDs the writer must fix: 06-D5.

REJECTED
