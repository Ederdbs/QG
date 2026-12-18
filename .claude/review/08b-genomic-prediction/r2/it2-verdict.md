# Verdict: 08b-genomic-prediction, round 2, iteration 2

Text judged: `book/08b-genomic-prediction.qmd` (1612 lines), read in full, with `book/scripts/regenerate.R` (`genpred_world`, `genpred`, `genpred_founders`), `book/data/genomic_prediction_{accuracy,pi_sensitivity,r2match,founders}.csv`, `01-coancestry.qmd:10-30, 266-290`, `04e-mating-design.qmd:1068-1082, 1180-1195`, `05-genomic-era.qmd:2236-2252`, `it1-verdict.md` and `it1-response.md` (writer and Rwrite sections). The chapter was knitted once to a scratch directory (`/private/tmp/claude-501/s/400852665412/scratchpad/it2/knit.R`, 2.6 min); every `stopifnot` in it passed, and the rendered numbers below are read from that knit (`08b.md`), not from `docs/` (stale, see Housekeeping). Nothing in the book was edited.

VERDICT: APPROVED

## PREVIOUS IDS

- 08b-D11 -- CLOSED -- `rank_375 <- rk_tt(train)` is computed and asserted (`genpred-rank-train`); the knit prints 289 / 33 / 48 / 48 (line-held-out, random 289, opening split) and the BayesC-pi paragraph (08b:1352) now cites 375 records and 48 dimensions. Matches my it1 value (48 = L - 2).
- 08b-D12 -- CLOSED -- the clause "the factorial bound below still does" is gone (08b:299-301). 08b:317-326 states the `-2` as two steps, gives the G_0.5 case (rank of f, bound L - 1, `@eq-era-rank`) and the sub-block bound `L_t - 1` (33 for 34 lines, asserted). Rechecked: rank f = 49, rank G_0.5 = 49, rank G = 48 on `book_cfg`; the sub-block bound follows because the columns of `Z[t,]` lie in col(B_t), of dimension `L_t - 1` (the constant vector is in col(B_t)).
- 08b-D13 -- CLOSED -- p-values, Bonferroni family and "p = 3.8e-9" are gone (grep: no `p-value` claim, only the sentence saying none is reported). The overlap (225 of 375 shared) and the single `g` are declared before the results (08b:1079-1097); s.e. are labelled naive; a corrected t is added and a 20-founder sweep supplies the missing unit of replication. Recomputed from the CSVs: paired t -2.05, -0.88, -0.80, -0.83, -3.17, -0.49, 2.82, 12.86; corrected = t / sqrt(11) gives 3.88 for BayesB oligogenic h2 = 0.5, as printed. Founders: BayesB oligogenic h2 = 0.5 +0.0096, t = 6.21, 19 of 20 positive; largest |t| of the other seven 2.97 (BayesA oligogenic 0.2), positives 5 to 14 of 20; all equal the knit. The result is now read as a descriptive scale, not a test.
- 08b-D14 -- CLOSED -- "distinguishable from nothing" is gone; `tbl-genpred-cv-blocks` gives six blocks of 20 (block means 0.144, 0.124, 0.176, 0.184, 0.057, 0.060; mean/s.e. 4.2, 2.5, 5.6, 4.7, 0.9, 1.3; share <= 0 20%, 35%, 15%, 15%, 35%, 40%), identical to my it1 blocks 2-6, and the text says the ratio is below 2 in 2 of 6 blocks. The 16 line values, the sets of 336/272/64 and the spread-of-true-values point are in the text (08b:624-633).
- 08b-D15 -- CLOSED -- the callout (08b:1561-1567) now calls the rank bound "a candidate explanation, tested only weakly" and says the share owed to rank is not separated; 08b:672-680 reports the rank of the random 289 set (48) against 33 and says the 15-dimension difference against 0.761 of accuracy means rank alone does not separate the schemes.
- 08b-D16 -- CLOSED -- the `R2 = 0.5` versus true-h2 asymmetry is declared as limit (iii) before any result (08b:1089-1097), every h2 = 0.2 statement says "under `R2 = 0.5`", and a refit at `R2 = 0.2` (`tbl-genpred-r2match`, `genomic_prediction_r2match.csv`) was added. I re-ran two rows of it (below): they reproduce the CSV to 4e-16. See M33 for how the new result is worded.
- 08b-D17 -- CLOSED -- 08b:286-289 now says what 01 says (the zero total makes a substitution into a coancestry formula return a non-coancestry; 01 presents the split as a convention). Read against `01:17-22` and `01:280-284`.
- 08b-D18 -- CLOSED -- BayesC-pi is described as point mass with one common variance for included markers, pi estimated (08b:1314-1316), and the BayesC-pi vs BayesB comparison says the two differ in the slab as well as in pi and that the bWGR implementation was not checked against Habier's definition (08b:1357-1360).
- 08b-M18 -- CLOSED -- asserts for N, m, seed, lines, 375/250, both-parents-seen, `nrow(cv)`, `k`, `nrow(cpi)`, `length(unique(sens$rep))`; the "between 0.9 and 1" claim is reworded with its margin. A few counts (40 draws, 30 draws) remain typed in prose, inert (not a finding).
- 08b-M19 -- CLOSED -- the hand-off passes `u_hat[cand]` and says why (08b:1458-1460).
- 08b-M20 -- CLOSED -- ridge-as-limit is stated as a limit of the written priors; the conditional posterior of sigma_k^2 (nu + 1 df, scale (nu S + beta_k^2)/(nu + 1)) is correct and the chain range is inline.
- 08b-M21 -- CLOSED -- both verification notes removed; Daetwyler Eq. 1 written as in the paper, `M_e` declared as this chapter's symbol.
- 08b-M22 -- CLOSED -- heading retitled, limits (ii)-(iii) at the section opening.
- 08b-M23 -- CLOSED -- "no LD" scoped to the generator, collinearity of the markers declared (08b:61-63), GBLUP accuracy across architectures reported (0.930/0.935, 0.789/0.799; equals CSV) and the rank-saturation reading marked untested.
- 08b-M24 -- CLOSED -- `bWGR` returns posterior means only (checked: `names()` of BayesA/B/Cpi output are mu, b, d, hat, vb, ve, h2, MSx, pi, PVAL; no draws), said in the text; surrogate diagnostics added and scoped (posterior means cannot show a stuck chain). The prior-vs-data decomposition is declared undone.
- 08b-M25 -- CLOSED -- "conservative" scoped to the 40 splits; "cannot distinguish" restated as a power statement.
- 08b-M26 -- CLOSED -- the h2/unit and `M_e` mismatches are named (08b:688-693) and the Daetwyler test is "consistent with, does not confirm".
- 08b-M27 -- CLOSED -- the PEV covariance as a function of G is stated; the sign is "expected rather than discovered".
- 08b-M28 -- CLOSED -- independent PEV oracle asserted in `genpred-gblup-oracle`; knit `dev_rel` < 1e-8 (passes; value 3.9e-15 in the author's run and in my it1 run).
- 08b-M29 -- CLOSED -- "offers family structure ... as a candidate explanation ... not tested there" (08b:1513-1516) against `04e:1187-1190`.
- 08b-M30 -- CLOSED (08b side) -- "every later chapter" gone, "candidate set", `@tbl-stage1-contract` cited for what stage 1 hands over, p0/null re-anchoring and absent `fL` stated, "(a later chapter)" at the four forward references (grep). The 08 sentence at `08:862` points here.
- 08b-M31 -- CLOSED (08b side) -- `g`, `u`, `G*`/epsilon, `k`, beta coding all noted (08b:251-261, 526-528, 801-803). The rows of 90 stay owed to 90.
- 08b-M32 -- CLOSED -- the 0.91/0.85/0.77 are no longer quoted in 08b; only the abstract-level range 0.75 to 0.92 and its ordering. Still listed under NOT VERIFIED (non-decisive); 04e still prints 0.91/0.77 (owner: 04e).
- Dismissed items (P6, R8, R11, R12) -- stay dismissed, no change in the text bears on them. R3 (git rm of tracked " 2" duplicates), C5, C6, C13: owed housekeeping, see below.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

Two, below the threshold of three.

- **08b-M33** `08b:1205-1213` (and 1247-1248). The new `R2 = 0.2` result is worded more broadly than its evidence. (a) "at a matched prior the point-mass prior helps on the oligogenic trait at h2 = 0.2 too" rests on one `g`, one architecture draw (the one with most variance on a single marker) and a naive s.e. (0.0081). I recomputed: naive t 7.9, Nadeau-Bengio-type corrected 2.4, positive in 15 of 15 splits; and the 20-founder sweep did not refit at `R2 = 0.2` (the text says so one paragraph later, 08b:1251), so nothing replicates the cell over founder draws. The chapter's own population gives the largest BayesB gain of the 20 founders at h2 = 0.5 (0.0207 against a mean of 0.0096), so the 0.0645 is probably not typical in size. (b) "the negative sign ... came mostly from the mismatch": paired change of BayesA from `R2 = 0.5` to `R2 = 0.2` is 0.0062 (s.e. 0.0019) of 0.0069 in the oligogenic arm, but 0.0022 (s.e. 0.0011) of 0.0039 in the polygenic arm, which keeps -0.0018 (naive t -1.8); no paired change is reported. (c) "the direction found on this chapter's population holds across populations" (1247) is a statement about this design (3 QTL, h2 = 0.5, `R2 = 0.5`, 25 + 25 lines), not about populations in general. Each is scoped elsewhere in the section; none is scoped in the sentence that makes it.
- **08b-M34** `08b:1135` (caption of `tbl-genpred-paired-values`) and `1145-1149`. The corrected t divides by `sqrt(n (1/n + n_test/n_train))`, a published correction for overlapping random splits; its source is named only in a code comment ("not cited in the text, no bib entry"). Reader-facing text gives the formula but not the author of the correction. The arithmetic is right (15 x (1/15 + 250/375) = 11) and the number is presented as a scale, not a test, so this is attribution and not content.

## WHAT WAS VERIFIED

- Full knit of the chapter -- `Rscript knit.R` (scratchpad `it2/`), 2.6 min, exit without error: all asserts passed (ranks 33/48/48; `dev_rel`; N, m, seed; 375/250; `nrow(cv)`, `nrow(cpi)`; 6 blocks with block 1 identical to `cv`; founders 20 x 4 x 3 rows).
- Paired contrasts, corrected t and cell means -- `chk1.R` on `genomic_prediction_accuracy.csv`: t = -2.05, -0.88, -0.80, -0.83, -3.17, -0.49, 2.82, 12.86; corrected 3.88 for BayesB oligogenic 0.5; GBLUP means 0.7994, 0.9348, 0.7888, 0.9299; equal to the knit.
- R2-match table -- `chk1.R`: GBLUP columns of `r2match` and `accuracy` equal (tolerance 1e-12); BayesA -0.0039/-0.0069 (R2 = 0.5) against -0.0018/-0.0007 (R2 = 0.2); BayesB oligogenic h2 = 0.2 -0.0009 against +0.0645 (s.e. 0.0081); equal to the knit table.
- Founders table -- `chk1.R`: BayesB oligogenic 0.5 +0.0096, t 6.21, 19/20; BayesA oligogenic 0.2 -0.0031, t -2.97, 5/20; positives 5 to 14 over the other seven; 3 splits per draw/arch/h2 cell for all 20 founders.
- Reproducibility of the new CSVs -- `rep.R`, running `genpred_world()` extracted from `regenerate.R`: founder draws 1 and 3 (rows 2 and 4 of their grid) and two rows of `r2match` reproduce the cached values (max abs difference 4.4e-16). Sampled, not the full 4.5-min sweep.
- CV blocks -- the knit table (blocks 1-6) equals my it1 block means for seeds 3001-3100 (0.124, 0.176, 0.184, 0.057, 0.060).
- Rank statements -- `rank f` = 49, `rank G_0.5` = 49, `rank G` = 48 (book_cfg); `rank(G[train,train])` = 48, `rank(G[tr_cv,tr_cv])` = 33 from the knit.
- Chain diagnostics -- knit tables: pi_hat 0.4390/0.4389 (between 0.0036/0.0033, within 0.0020/0.0021); accuracy between/within 0.0146/0.0006 and 0.0097/0.0007 (ratios 24 and 14, text "14-fold or more"); min cor 0.9999; long chains move pi_hat by <= 0.0030 and accuracy by <= 0.0015. Prose equals the tables.
- Cross-references -- anchors for every `@sec-`, `@eq-`, `@tbl-` cited exist (grep over `book/*.qmd`; `tbl-stage1-contract` is a chunk label in 03); all `@key` citations are in `references.bib`; 04e's simulated T0 accuracies 0.099 to 0.146 (≤ 100 lines, 2000 plots, from `mating_scenarios_summary.csv`) match "0.10 to 0.15".
- `bWGR` output fields -- `names()` of BayesA, BayesB, BayesCpi fits, as above.

## NOT VERIFIED

- Technow et al. (2014) range 0.75 to 0.92 and the order T2 > T1 > T0 -- full text not reached by refcheck; abstract-level only. Non-decisive: the conclusion drawn ("the CV0 of this chapter is not a forecast") is the chapter's own. The 0.91/0.85/0.77 of 04e remain unchecked (owner: 04e).
- Habier et al. (2011) definition of BayesC-pi (common variance) -- rests on refcheck's full-text reading; I did not open the paper. The chapter now says the bWGR implementation was not checked against it.
- Nadeau and Bengio (2003) as the source of the variance factor -- named only in a code comment; I checked the algebra of the factor from the stated formula, not the paper (M34).
- Henderson (1975) as the source of the joint-density derivation -- JSTOR not reachable; non-decisive (the derivation is written out and was checked by hand in it1).
- The full 4.5-min `genpred_founders` and the full `genpred` re-run -- only sampled rows reproduced (above); the author reports byte-identity of the two older CSVs by `cmp`.
- Typst/HTML rendering of the new tables (`tbl-genpred-cv-blocks`, `-founders`, `-r2match`, `-chain-splits`, `-chain-long`), `typ.json` freeze, `devtools::test()`/`check()` -- no render or test run here (form items owed to `quant-editor`; nothing under `R/` changed).

## Housekeeping owed (not a content finding)

- `docs/08b-genomic-prediction.html`, `book/_freeze/08b-genomic-prediction/` and `book/downloads/08b-genomic-prediction.R` pre-date the last edit of the qmd (downloads script lacks `cv_blocks`, `chain_one`, the founders chunk; `grep -c` = 0): `make_downloads.R` and a full render are needed before the commit, or the published chapter contradicts the text judged here.
- R3: tracked " 2" duplicates for 08b (`_freeze` html/typ json, two `_freeze` figures, `docs` figure, `book/downloads` and `docs/downloads` " 2.R") still tracked; needs `git rm`.
- CLAUDE.md and `regenerate.R` target lists elsewhere do not name `genpred`/`genpred_founders`/the two new CSVs; `09:25-27`, `90` rows, `92` remain owed to their own iterations.

IDs still to fix: none disqualifying. Non-disqualifying, recorded: 08b-M33, 08b-M34 (two, below the threshold of three).

APPROVED
