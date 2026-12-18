# 07-choosing-metrics, round 2, iteration 1: continuity (chapter mode, book view)

Scope: `book/07-choosing-metrics.qmd` (1095 lines) judged against the round-2 text of 00-04c, 05b and the round-2-approved text of 05 and 06 (current files), the open `part-*-r2` findings, and every `Owed` item naming 07 in `THREAD.md`. Read-only except this file. Numbers re-computed here: cached `metric_redundancy.csv` residual fractions (theta_between 0.653, A_NE 0.556, E_NE 0.523, alleles_retained 0.521, n_lines_used 0.503, within_B 0.391, within_A 0.373, Ne_parents 0.364, alleles_lost_MAF 0.352, eff_dim 0.250), band of 399 selections, Ne_parents 30.1-55.8, alleles retained span 171, `eff_dim` mean 1.486; `eff_dim()` 26.19 and uncentred 1.47 on 06's random subset; truncation alpha 4.129 % at B = 2000; cost ratios 14.2 h and 482x; `search_benchmark.csv` means. All agree with the typed or live numbers of 07 (no check-3 finding on those).

Opening and transition: 07:24-26 says what 06 built and why the next step is cost and redundancy; 06:25 and 06:1252 point forward to exactly that. Kept true. The collapse (@eq-collapse-f, @eq-collapse-theta) was re-derived here (hybrid marker = mean of the two inbred parents; f_(ab),(cd) = 1/4 sum of four line terms; theta_S = w' f^L w with w_a = k_a/(2n)); it holds under 07:83-93 and agrees with 00:664-675, 03:584-587, 06:270 and 06:568-574 (06's pool weights sum to 1 within pool, 07's to 1/2; 06 states the relation, so no clash).

## Findings

### 07-C1 (H, this chapter) -- the GD/ANE paragraph misstates what 06 now finds about a constraint on GD
- `07:995-1000` (and its use of @tbl-catalogue-z, @tbl-catalogue-seeds-z): "a constraint on `GD` alone fails to flag capped truncation on some draws and not on others". This is the Owed item "07:995-999" from 06.
- `06:1228-1250` (round-2 text): the sentence is true only of a threshold at z = -2 on `GD`. The constraint of the book is a budget on alpha, and on alpha the capped truncation is below 1 % on all 40 draws, so a budget of 1 % or more "would not flag it on any of them, whatever its z"; the "fails" count is for a z threshold, not for the book's constraint (06:1243-1247). The one robust statement 06 keeps is the contrast in magnitude (ANE beyond 2 null s.d. on 20 of 20), as detectability against random sampling, not as a size of loss.
- 07 wrote the sentence against the older 06 (z only). As it stands 07 attributes to 06 a result about "a constraint on GD" that 06 explicitly withholds for the alpha constraint 07 recommends (07:942-947). Not settled; fix in 07 (say which constraint form; keep the argument for A-NE as a validation item, which does not depend on the sentence).

### 07-C2 (M, this chapter) -- uncentred `eff_dim` "re-measures theta by construction" is stronger than 06 and than 07's own table
- `07:384-386` ("An uncentred ratio re-measures $\theta$ by construction") and `07:1023-1027` ("re-measures $\theta$ ($|\rho| = ...$) by construction"). This is the Owed item "07:1024" from 06.
- `06:523-529`: the uncentred version "would largely re-measure theta"; "Largely and not only: the rank correlation is not -1, and the Rayleigh bound fixes the leading eigenvalue, not the ratio". 07's own @tbl-redundancy-residual gives the uncentred column a residual fraction of 0.250 (|rho| 0.967), not 0, so "by construction" is not what the table shows. Align the wording with 06 (one of 07's claims about `eff_dim` already says "a statement about that form", 07:386-387, which is right).

### 07-C3 (M, this chapter) -- Gomez-Romano et al. factor of two, attributed to @sec-ocs
- `07:1053-1056`: "@gomezromano2016, as reported in @sec-ocs, find it biased downward ... by roughly a factor of two in their simulations with small candidate sets".
- `09:651-681`: reports Fig. 1 (about 1.4 %, 0.3 %, 0.2 % realised against a 0.1 % restriction at N = 20, 100, 200) and Fig. 2 (about double at N = 20), regional coancestry, and says "No single factor of two follows from these" (about 2 in one resampling analysis at N = 20; about 14, 3, 2 against the restriction). 07 attributes to 09 what 09 withholds. Open Owed item 09-M12a. Reword 07 to 09's figures or drop the number (and "small candidate sets").

### 07-C4 (M, this chapter; follow-up in 10 and 92) -- Finding 4 is the same development as 10, and the two disagree on pool balance
- Redundancy (check 4). `07:534-662` (preview paragraph 534-541, tbl-choosing-de, Result 583-604, Interpretation and limits (a)-(c) 606-662, benchmark paragraph 617-649) is developed in full again at `10:811-940` (tbl-combinatorial-de-cached, "Result", "Interpretation", limits (a)-(d), tbl-combinatorial-de-lines): the same file, the same table columns, the same sentences ("Penalty and repair returned numerically identical ...", "a slack constraint at the end of a run ... the sign of an unconverged search", the `NP` x 10 generations arithmetic, the `search_benchmark.csv` means and s.e.). 07 declares itself a preview (07:534-541) and 10 declares that it defines the restrictions "once" (10:761-762), so 10 is the owner; 07 should keep the setting, the verdict and the pointer and cross-reference the table and limits. The numbers agree (live in both), so this is redundancy, not contradiction.
- Assumption (check 8) and definition (check 2). 07:600-602 reads the pool-balance column as "slack in every configuration" and counts the restrictions that bind as "two of four at most". `10:783-800` (and `10b:860-868`, "Pool balance cannot bind") shows the restriction is identically 0 for every set of A x B crosses (n slots in each pool), so it is vacuous, not slack, and "four simultaneous restrictions" are at most three. 07:548-551 and 07:1067-1069 still present four. Fix in 07 (state the identity once, point to 10).
- 10 side: Owed to 10 only if it is the owner: 10:811-940 should not cite 07 back for what it restates (it does not, now); no change needed beyond the choice of owner.

### 07-C5 (M, this chapter) -- the drop-in code and recommendation against 10b's measured failure
- `07:1060-1088` recommends `sel_de_fast(..., ne_par_min = 50, max_use = 6, pool_tol = 0.05, NP = 10 * L, itermax = 300)` as the way to carry the restrictions, "carries all four restrictions of Finding 4", and 07:956-964 recommends enforcing the cap in the decoder. Open Owed item 10b-D6 (also `07:617`, `07:961`).
- `10b:860-868` (`pool_tol` is vacuous for any A x B set) and `10b:920-935` ("The floor of 30 binds, and the run did not meet it": one index and one usage in all four runs, floor 30 missed by 2.x also at 5x the iterations). 07 gives a floor with no statement that the only route with an `ne_par_min` argument was measured to miss it, and a pool tolerance with no statement that it is vacuous. Reword the box or the recommendation sentence; the metric recommendation itself (N_e,par as second constraint) is not contradicted.
- `07:1065-1067` "which @sec-combinatorial reports finishing below plain greedy at the package's simulation scale": 10 reports the cold arm (1.201) below the best greedy plans (1.378, 1.423) at book scale, 30,000 evaluations, 1 % budget only (10:55-66, 10:1085-1135). "package's simulation scale" is a third name for what 07 elsewhere calls the teaching scale; say book scale, 30,000 evaluations.

### 07-C6 (M, this chapter) -- the cached `w` of the greedy rows is not the index weight 07 says it is
- `07:372-373`: "the greedy ones are 11 index weights `w` from 0 to 1, eight selections each". In `book/data/metric_redundancy.csv` the mean index falls from 2.293 at w = 0.0 to -0.142 at w = 1.0, theta falls from 0.677 to 0.663 and `loss_pct` from +3.03 to -1.26. So the cached `w` is a weight on diversity (w = 1 is pure diversity, w = 0 is index only), the opposite of the package's argument `w` of `sel_greedy()`, which 07:495-498 itself defines as the index weight (w = 0 pure diversity; also 06:80-81, 09:311-315, 10:404-415). Under the package's `w`, any grid of round numbers from 0.1 to 1 returns the truncation plan (10:476-492), so these cannot be package `w` values.
- Same symbol, opposite direction, within one chapter; the file's setting is unrecorded and 07 already says so, so the fix is to say that `w` there is read from the data as a diversity weight (or drop "index"), not to rerun anything. Also the cached `truncation` mean index (1.59) is below that of `greedy w=0.0` (2.29), which truncation on one index cannot be at equal n and candidate set: another sign that the labels of the file are not those of the package (07 already warns "mix of strategies"; this makes one more reason).

### 07-C7 (M, this chapter) -- example-list marker eats the citation at 07:368
- `07:368` begins "(@sec-genomic-era) are not among them"; Pandoc reads `(@label) ` at the start of a line as an example-list item (stray numbered item, citation consumed). Confirmed in the stale render: `docs/07-choosing-metrics.html:1161` is `<li>are not among them, ...`. Owed item 03-E16 (from 03, also 04f, 04g). The other line-initial references of 07 (`07:88`, `416`, `670`, `946`, `1053`) are not markers (the closing parenthesis is not followed by a space). Move the citation off the start of the line.

### 07-C8 (M, this chapter) -- the index weight has two symbols in one sentence, and the pointer is wrong
- `07:495-498`: "the *index* weight of the greedy score $w\,u_i - \theta$ (the $\omega$ of @sec-notation, written `w` in @sec-combinatorial)". `90:` (row `$\omega$`): index weight $\omega$, "not the line-usage weights $\mathbf w$". `06` (all captions), `09:311-315`, `09:451-490` and `10:404-421` write $\omega$ in mathematics and `w` only for the code argument. So (a) 07 writes the quantity as $w$ in the formula and $\omega$ in the clause beside it; (b) it says @sec-combinatorial writes `w`, which 10 does not (in math). Use $\omega$ in the formula and say `w` is the code argument. (Check 1.)

### 07-C9 (M, this chapter; Owed 01-C10) -- "with no base population"
- `07:88-90` defines $f^L_{ac}$ as identity in state "with no base population". `01:317-319` ("This is not the same as having no reference") and `01:321-347` (unrelated individuals sit at the floor of their base, set by the marker panel; f is a comparison on the same markers, not an absolute coancestry); `06:181-191` repeats this for N_s (07:985-986 is consistent with it: N_s in [1/2, 1]). Open since round 1 (01-C10, L); not settled. Replace the phrase with 01's statement (identity in state on the panel's markers, floor set by the base frequencies). `00:649` uses the same words for the molecular F_i definition and 01-C10 accepted that use, so it is only 07 that must change.

### 07-C10 (L, this chapter; Owed 03-C14) -- "Everywhere in this book `ctx$index` is built from known marker effects"
- `07:669-671`. `03` ("The book therefore treats `ctx$index` as given throughout", then says @sec-genomic-prediction hands one noisy trait to stage 1 without replacing `ctx$index`) and `10b:1551-1553`, `08:63-64` (`ctx_from_pools()` takes the noisy `simulate_pools()` index). The sentence is true of 03's `ctx` and false as "everywhere". Say "in the chapters before this one" or name the exceptions. The 08b numbers 07 types at 07:679-681 (CV2 about 0.9, CV1 0.5-0.7) were re-checked against `08b` (0.905, 0.665) and agree, so the 08b-side owed item (real residuals) is settled by the new wording at 07:675-681.

### 07-C11 (L, this chapter) -- scale vocabulary
- 07 names the cost scale "benchmark scale" (07:251-255; L = 300, N = 22,500) and, in Finding 4 and the recommendation, "book scale" and "production scale" for `search_benchmark.csv` (07:618-641, 960-964; N = 625 and N = 10,000), and quotes the cached figure's "production scale" (07:246-247) for the cost study. 05:150-156 (A8) reserves "production" for 71 + 71 lines and 25,000 markers; 10:115-135 names the same two rows of `search_benchmark.csv` "benchmark book scale" and "benchmark production scale", and the cost study not at all. Two different things are called "benchmark scale" or "production scale" across 07 and 10. Use 10's names for the search benchmark; keep "benchmark scale" for the cost study only with that qualifier. The third scale, the identity sweep (L = 50, N = 625, m = 1500, printed inline at 07:158-161), is declared and needs no name.

### 07-C12 (L, this chapter) -- forward citations not marked as later (check 6/7; cf. simulation-C5)
- Unmarked pointers to later chapters used for content: `07:148` and `07:1016`, `07:1054` (@sec-ocs, chapter 09), `07:926` (@sec-case-study, chapter 12). Marked correctly: @sec-combinatorial/@sec-advanced (07:539-540), @sec-genomic-prediction ("later", 07:675), @sec-plant-literature ("(later)", 07:1042). Nothing depends on them to be read; add "later" where the reader is sent for a definition.
- `07:925-930`: "the choice between two diversity metrics is worth a fraction of a percent of index" has no computation in 07 (Finding 3 does not compare indices across metric choices) nor in 05/06/09/10. State as a judgement or remove; the second half (prediction accuracy worth tens of percent) is backed by the live table (truncation realised 1.99 at r = 1 against 0.92 / 1.00 at r = 0.5, per the round-1 verdict). (Check 3, unsupported number.)

### 07-C13 (L, this chapter) -- N_e,par given in a second form without the identification
- `07:949` $N_{e,par} = (\sum_a k_a)^2/\sum_a k_a^2$; `06:267-270` (@eq-catalogue-ne-par) $1/\sum_i p_i^2$ with "$p_i = k_i/(2n)$, the $w_a$ of @sec-choosing"; `90` row $N_{e,par}$ the same as 06. The two are the same number; 06 maps to 07 but 07 does not cite @eq-catalogue-ne-par or say that $\sum_a k_a = 2n$ makes it $1/\sum_a w_a^2$. One definition, two parameterisations: cite the equation (check 2).

### 07-C14 (L, 04b/10 reverse pointer; Owed simulation-C6) -- no pointer from 07 to 04b
- 04b:1565 cites @sec-choosing and @sec-combinatorial for `max_use`; no chapter of 06, 07, 09, 10, 10b, 12 cites 04b. 07 defines `max_use` once, as a preview (07:536-541), and 10:123-135 owns the definition. The cheapest place for the reverse pointer is 10 (which owns the cap); if the owner is 07, one clause at 07:536-541. Decide the owner; recorded here for the count. Not blocking.

## Owed items that name later or appendix chapters (not 07's to change)

- -> `10` (L): `10:475-476` "the grid of the benchmark of @sec-advanced and of @sec-choosing, so those chapters report this greedy". 07 does not report the 20-value benchmark-grid greedy: its greedy grids are the cached 11 weights (07:372-373), the 30-value grid 0 and 1e-5..1e-2 (07:470-476) and `w = 3e-4` (07:722-725); its only `search_benchmark.csv` rows are `de_hybrid`, `de_lines` and their `_cap` variants. Reword 10 (and, with 07-C4, decide which of the two chapters owns the cached DE table).
- -> `90` (H already owed, not 07's): `90:161-164` still says @sec-choosing writes $F_{BN}$ as $F_{ST}$ ("@sec-heterosis, @sec-choosing and @sec-verification write that parameter as $F_{ST}$"). 07 uses $F_{BN}$ throughout (07:76, 158, 358, 526); the sentence is false for 07 and should name only the chapters that still do so. Also `92:57` and `92:397` (00-C18 residue).
- -> `92` (L): `92:56-77` ("The identity sweep") rebuilds the same table from `theta_identity_check.csv` as 07's @tbl-choosing-identity (same `cols` vector) and asserts "thirty replicate selections each" and "Machine precision throughout", where 07:162-164 says the file does not record the count of thirty and gives the actual maximum (2.1e-14 for N_e,par, below the asserted 1e-12). 07 owns Finding 1; 92 should cross-reference and not state a count the file lacks.
- -> `11`, `12` (keep true; the wording is theirs): `11:23`, `11:306`, `12:222` ("the encoding, not the algorithm, decides") against 07:645-650 (a verdict on the N-key encoding only, not on `sel_de()`); `11:247-266` "consensus" with no source key (07-B3); `12:167`, `12:268` cite Finding 5 (07 is one scale, nominal r, no cycles). No change in 07.
- -> `08b` (settled in 07): the "same structure in its real residuals" claim is now a one-simulation statement (07:675-681). `09`, `10b`, `10`, `08` pointers to 07 re-read: 08:31 (settled in 08), 09:739-762 (richness, A-NE not computed; true), 10b:1508/1639/1662 (cost routes; true), 10:815, 878, 1600 (true). 02:1344-1351 and 06:296, 06:348-355 agree with 07's residual fractions (0.521 allelic richness, 0.364 N_e,par, A-NE, E-NE and between-pool above 0.5, `alleles_lost` 0.352 about as N_e,par).

## Owed items naming 07, disposition

| Owed item | Origin | Status |
|---|---|---|
| 07:88-89 "no base population" | 01-C10 (L) | NOT settled -> 07-C9 |
| 07:669-671 "Everywhere ... known marker effects" | 03-C14 (L) | NOT settled -> 07-C10 |
| 07:368 line begins "(@sec-genomic-era)" | 03-E16 (L) | NOT settled -> 07-C7 |
| 07:995-999 GD/ANE contrast | 06 | NOT settled -> 07-C1 (H) |
| 07:1024 uncentred eff_dim "by construction" | 06 | NOT settled -> 07-C2 |
| 07:1053-1056 factor of two, "as reported in @sec-ocs" | 09-M12a | NOT settled -> 07-C3 |
| 07:1049-1077 drop-in code, `pool_tol`, `ne_par_min` | 10b-D6 | NOT settled -> 07-C4, 07-C5 |
| reverse pointer from 07/10 to 04b | simulation-C6 | open, owner to choose -> 07-C14 |
| "real residuals" of 08b (07:670-672) | 08b | settled (07:675-681) |
| F_ST for F_BN (07:87, 257), "candidate pool" (07:481) | 00-C18, 00 | settled (no F_ST in 07; "candidate set") |
| `eff_dim` cache form, 12,000 = 2m, A-NE definition unrecorded | 06 | settled (07:355-389) |
| allelic richness "the one independent axis" | 02 | settled (07:437-443, 963-977) |
| line-usage observation of 03 made precise | 03 | settled (07:79-152) |
| 07's own figures 52 % / 36 % kept true | 06 | settled (0.521, 0.364 live and re-computed) |

## Check summary

1. Notation: 07-C8 (w / omega), 07-C13 (N_e,par forms); $F_{BN}$, $\mathbf T$, $\mathbf k$, $r$ (nominal), $A_{ret}$, $\mathbf G^L$, $\bar{\mathbf p}$, $\mathbf X = \frac12\mathbf B\mathbf G^L$ agree with 90, and with 06/05 where they overlap. `90:161-164` stale (owed to 90).
2. Names and definitions: 07-C2, 07-C9, 07-C13, "allelic richness" = $A_{ret}$ consistent with 06:329-342 and 90.
3. Numbers: every typed and live number re-checked and agrees (see top); unsupported claim at 07:925-930 (07-C12).
4. Redundancy: 07-C4 (Finding 4 against 10:811-940), identity sweep against 92:56-77 (owed to 92).
6. Transitions and promises: opening kept; 06's promises (06:25, 185, 270, 296, 1252) kept in 07 (07-C1 aside); 07's promises ("@sec-combinatorial ... full treatment") kept in 10; @sec-choosing-ane is kept by 07-C1's repair.
7. Part structure: later chapters named by 07 are marked later except the four in 07-C12.
8. Assumptions: the recommendation is stated under inbred parents and an index additive in the parents (07:934-936), consistent with 05 A2/A7 and 05b; Finding 4 reads pool balance as a restriction that can bind (07-C4), which fails for A x B crosses; Finding 3's cached `w` runs the other way from the package's (07-C6).

## Inbound `@sec-` citations (raw `grep` resolved to the owning file, self-citations discarded, `book/*.qmd` of the working tree; no broken `@sec-` target anywhere)

| chapter | inbound citations | from files |
|---|---|---|
| 00 | 112 | 20 |
| 01 | 45 | 16 |
| 02 | 77 | 18 |
| 02b | 61 | 17 |
| 03 | 50 | 21 |
| 04 | 36 | 13 |
| 04b | 18 | 10 |
| 04c | 36 | 13 |
| 04d | 32 | 10 |
| 04e | 96 | 18 |
| 04f | 60 | 12 |
| 04g | 26 | 11 |
| 05 | 103 | 23 |
| 05b | 127 | 22 |
| 06 | 94 | 24 |
| **07** | **103** | **21** |
| 08 | 59 | 19 |
| 08b | 43 | 19 |
| 09 | 86 | 21 |
| 10 | 56 | 16 |
| 10b | 55 | 15 |
| 11 | 19 | 9 |
| 11b | 64 | 20 |
| 11c | 23 | 10 |
| 12 | 23 | 15 |
| 90 | 43 | 12 |
| 91 | 0 | 0 |
| 92 | 7 | 7 |
| 93 | 5 | 2 |
| 99, index | 0 | 0 |

By section of 07 (from other files): `sec-choosing` 41 (15 files), `sec-collapse` 23 (10), `sec-choosing-recommendation` 13 (5), `sec-choosing-error` 10 (6), `sec-choosing-cost` 7 (5), `sec-choosing-search` 6 (2: `10`, `11`), `sec-choosing-redundancy` 3 (2: `02`, `11`), `sec-choosing-ane` 0 (cited inside 07 only; a subsection, no job of its own). 07 is far from the 0-1 inbound threshold; the chapters at or near it are 91 (0, an appendix of the package), 93 (5 from 2 files) and 92 (7 from 7), none of them part of this review. 07 itself cites (non-self, raw): 06 15 (`sec-catalogue` 11), 10 8, 05 6, 90 5, 09 3, 10b 3, 03 2, and one each of 00, 05b, 08b, 11, 12.
