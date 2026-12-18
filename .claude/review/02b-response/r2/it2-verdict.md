# 02b-response -- round 2, iteration 2 -- verdict (re-review)

Text judged: `book/02b-response.qmd` (1232 lines, uncommitted working tree of `review-round2`), the
`index.qmd` item 3 change and what depends on them. Checks run in
`/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02b/verdict2/`
(`ch.R` = purl of the chapter, `out.md` = knit of a copy, `v.R` = independent recomputation),
against the installed `hybdiv`. 11c-D16 not judged (user arbitration).

```
VERDICT: REJECTED
```

No disqualifying failure is open. The text is rejected by accumulation: six non-disqualifying
observations are open (02b-M10 narrowed, 02b-M13 to M17 new, all in text changed this iteration).

PREVIOUS IDS (re-review only)

- 02b-D1 -- CLOSED -- "Where this connects" (1211-1223) and the callout (756-759) now say what 11c says (11c:564-569, 628-639, 681-685, 694-697, 836-843); the dangling "that cost" is gone.
- 02b-D2 -- CLOSED -- additivity, inbred lines and complete factorial declared (522-525); genic variance separated from response (46-48, difference 3); pairing identity and one-locus dominance example reproduced; the next-cycle condition agrees with `next_pool()` (R/14_cycles.R:30-44); index item 3 carries the conditions.
- 02b-D3 -- CLOSED -- the three misreadings of 02 are corrected (02:1100-1122, 700-704). The wording of the first and third replacement sentences is taken up as M15 and M17.
- 02b-D4 -- CLOSED -- testers' frequency, "without dominance and without epistasis", $u_{ik}$, $v_{jk}$ attributed to 00 (00:137-162).
- 02b-D5 -- CLOSED -- the collisions listed ($n$, $\bar g$, $R$, $a$, $b$, $e$, $\mathbf G$, GCA/SCA symbols, "restricted direction") are gone from the current text.
- 02b-D6 -- CLOSED -- power statement, 95 % interval [-0.027, 0.039] and rank 1 of 30 with 1.45 per-seed s.d. recomputed independently; normality declared unchecked. The leftover paragraph is under M10.
- 02b-D7 -- CLOSED -- direction, column content and accuracy dependence declared; wrong moisture sign declared in text and caption; values recomputed. One later sentence under M14.
- 02b-D8 -- CLOSED -- "usually presented" removed; the BLP property is derived for known means and covariances and scoped to them; the Kempthorne and Nordskog provenance agrees with 09:127-131.
- 02b-D9 -- CLOSED -- penalty and possible violation stated, as in 09:117-123.
- 02b-M1 -- CLOSED -- case (a) is the limit of @eq-response-hybrid-var with a back-reference.
- 02b-M2 -- CLOSED -- second run removed; no `.qmd`, download, test or `R/` file cites @tbl-response-gca-sca, `cap_gca` or `seed_d`; the one stale pointer to $H$ is 90:646 (Owed).
- 02b-M3 -- CLOSED -- the check now uses A x A genotypes and `gd_partition()`.
- 02b-M4 -- CLOSED -- limits of the check, residual share (69 percent), both parts in the replicated table, finite-$N$ s.d. scope. Sign convention of the new parts under M13.
- 02b-M5 -- CLOSED -- states that the test cannot bear on (i) and (ii).
- 02b-M6 -- CLOSED -- `eff_dim()`, `ene()`, `ane()` named as multilocus and blind to the sign (swap rechecked). 11c now contradicts it (Owed).
- 02b-M7 -- CLOSED -- forced direction, expected-gain check and price of the restriction stated; values recomputed.
- 02b-M8 -- CLOSED -- agrees with 09:438-443.
- 02b-M9 -- CLOSED -- agrees with 03.
- 02b-M10 -- OPEN (narrowed) -- contest accepted for the figure (no criterion requires one), the deviation listings (convention declared in the setup) and the source disclaimers (limitations sit at their claims); not accepted for the error-rate apparatus, see below.
- 02b-M11 -- CLOSED -- each listed item is changed; the new form of the effect-size condition opens M16.
- 02b-M12 -- CLOSED -- constants in `cfg`, directional statements guarded.
- 02b-B1, B2 -- unverified, disclosed in the text, non-decisive.
- 02b-B3 -- contest accepted -- the expression is the maximiser of the correlation by Cauchy-Schwarz, so no conclusion rests on the attribution; it stays unverified.
- 02b-B4, B5 -- CLOSED through D8.
- 02b-B6 -- contest accepted -- the finite-$N$ claim is carried by the Monte Carlo (1.771 against 1.774, s.d. 0.044, 4000 draws); no source needed.
- Continuity H items owned by 02b (C1, C3, C4) -- CLOSED through D3, D4, D1.

DISQUALIFYING FAILURES

None.

NON-DISQUALIFYING OBSERVATIONS

- 02b-M10 `02b-response.qmd:379-389` (with `:292-338`) -- economy and redundancy. "The two sizes, 0.046 and 0.032" outlived the sentence that introduced the second size: 0.032 appears there for the first time in the section, no conclusion uses it (the interval replaced it), the first clause repeats the power statement of 329-338, and the ratios 1.42 and 1.43 support nothing. It sits on top of an error-rate block of about fifty lines about a render assertion.
- 02b-M13 `:166-168`, `:223-229` against `:245`, `:346-349` -- notation. "Intensity part" and "residual part" carry opposite signs: -0.245 and -0.546 for the seed-1 draw under "gap (realised minus predicted)"; $1 - i_{\text{real}}/i$ = +0.041 and $-\bar\nu_{\text{sel}}/(i r\sigma_A)$ = +0.092 for the same draw under "relative gap 1 - realised/predicted". Each formula is printed, the names and the change of orientation are not reconciled anywhere.
- 02b-M14 `:968` -- clarity of scope. "With predictions, $\mathbf b = \mathbf a$ holds for any fixed $\mathbf a$" has no restriction, while 874-891 limit the property to the joint best linear predictor with known means and covariances and say it fails in general for predictors that are not joint over the traits. On the chapter's own $\boldsymbol\Sigma_P$, $\boldsymbol\Sigma_G$, single-trait predictors give optimal weights (1.234, -0.469) for $\mathbf a$ = (1, 1). Read as shorthand because the next sentence returns to "the predictor above".
- 02b-M15 `:36-38` against `:46-48` -- clarity. "What selection *buys* is written down there for one case only", followed by a genic variance, and ten lines later "Genic variance is not response". 02 derives a variance for that case, no response.
- 02b-M16 `:601-613` -- precision. "Only if effect sizes are unrelated to which loci lose diversity" is stated as a necessary condition; the sentence introduced by "In symbols" gives a sufficient one that admits a nonzero covariance changing in the same proportion, and adds a condition on $\bar h$ over the trait loci that the verbal form does not contain. They are not one condition. The verbal form is also in `index.qmd` item 3.
- 02b-M17 `:751-754` -- precision. Under neutral drift "$GD_{BS}$ rises by half of it, so that $GD_T$ is not flat but falls by the other half" is stated of the outcome, in a callout about trajectories; 02:700-704 and 00:399-403 state it in expectation, and a single drift trajectory need not satisfy it. My iteration-1 wording of D3 used the same shorthand.

WHAT WAS VERIFIED

- Chapter code -- `Rscript run.R` on the purled chapter: "ran in 3.67358 secs", every `stopifnot()` passed. `knitr::knit` of a copy: all inline expressions evaluate; values below match the knitted text.
- Seed-1 split -- `v.R`: predicted 5.9077, realised 5.1164, intensity -0.2453, residual -0.5460; relative 0.1339 = 0.0415 + 0.0924.
- Seeds 1-30 -- `v.R`: mean relative gap 0.006314, s.e. 0.016106, 95 % t interval [-0.026626, 0.039254], 2 s.e. 0.032211, seed 1 rank 1; false alarm 0.054944, 0.8-power gap 0.04591. Knit: per-seed s.d. 0.088, z 1.45, realised intensity s.d. 0.053.
- Covariance term -- knit: -2.7214 (seed 1); seeds 31-230 mean -0.212, s.e. 0.326, z -0.65.
- @eq-response-subset-var -- `v.R`, 47 random hybrids, seed 9: max deviation 1.9e-16; chapter, 60 selected: 1.8e-16, largest pairing term 0.032.
- Dominance example -- `v.R` exact enumeration: 0.9216 and 0.5376.
- Recycling rule -- R/14_cycles.R:30-44: parents drawn with probability proportional to use, alleles Bernoulli on the parental mean, so the expected next frequency is the usage-weighted one.
- BLP and default weights -- `v.R`: max |Cov(ghat, g) - Var(ghat)| 2.1e-17; accuracies 0.7552, 0.5520; 1/sd(ghat) 0.9363, 3.3076; 1/sd(g) 0.7071, 1.8257; single-trait weights 1.234375, -0.46875.
- Restricted table -- `v.R`: yield, moisture, aggregate gain 1.8306, 0.2195, 2.0501 (Smith-Hazel) and 1.8706, -4.4e-17, 1.8706 (restricted).
- Allele swap -- `v.R`, first 1000 markers: max change of f 0; covariance term over all hybrids -2.7214 to 5.5229.
- Cross-references -- 40 `@sec/@eq/@tbl` labels resolve, the citation keys are in `references.bib`, no literal `@sec-` left in chunk comments; `downloads/02b-response.R` contains the three new chunks and not the removed table.
- Cross-chapter reading -- 11c:442-859; 02:695-707, 1085-1122, 1505-1522; 00:135-162, 396-406; 09:117-135, 438-445; 05b:36-46, 505-545; 04c:1315-1345, 1390-1410; 90:636-648; R/00_data.R:165-180.

NOT VERIFIED

- Falconer and Mackay (1996), Smith (1936), Hazel (1943), Bulmer (1971), Kempthorne and Nordskog (1959) at full text -- no copy read here; each disclosed in the text or resting on the 09 reference check; none decisive.
- The twenty-draw replication of 11c -- not rerun; 02b only reports what 11c states, and the numbers are 11c's review to judge.
- Quarto HTML and Typst render, `_freeze`, `docs/` -- not rendered (done at part close).

## Open IDs by owner

- Writer: 02b-M10, M13, M14, M15, M16, M17.
- Programmer: none (M13 touches labels of @tbl-response-replicated and its caption only if the writer's choice changes them).

## Owed (do not block 02b)

- `02`: 02:1116-1120 and 02:1514-1521 give the within-pool statement "among A x B hybrids" without the additive and complete-factorial conditions 02b now declares.
- `05b`: 05b:38-41 ("other pool's frequencies"); 05b:511-517 (within-pool statement without those conditions).
- `11c`: 11c:446-447 "`eff_dim()` is the exception" now contradicts 02b:737-741.
- `04c`: 04c:1318-1331 states the BLUP optimum without the known-means scope and says @sec-response does not treat the phenotypic case, which it now names; 04c:1400-1401.
- `90`: 90:646 points to an $H$ that 02b no longer has; rows still owed from iteration 1 and from the response ($\mathbf Q$, $\boldsymbol\Gamma$, $p^S_{Ak}$, $p^S_{Bk}$, $R$ per cycle, "opposite pool").
- `08`: 08:454. `09`: the restriction matrix is still $\mathbf R$ there.
- THREAD: the 02b entry (THREAD:343-384) describes the previous text and the removed GCA/SCA run.
