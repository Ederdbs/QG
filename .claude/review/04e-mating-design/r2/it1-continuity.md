# 04e-mating-design -- round 2, iteration 1, continuity (chapter mode, read-only)

Chapter: `book/04e-mating-design.qmd` (1653 lines, as in the working tree). Read in full, against `CLAUDE.md`, `_quarto.yml`,
`90-notation.qmd` (mating, heterosis, sparse-testing rows), `THREAD.md` (entries 00, 03, 04c, 05b, 07, 08b, 09, 10, 10b, 11b), STATUS-r2,
`part-metrics-and-prediction-r2.md` (C7), `part-optimisation-r2.md` (no 04e item), the round-1 `it1-continuity.md`, `it1-refs.md`, `it2/it3-verdict.md`,
and the text of 00, 03, 04c, 05b, 08b, 09, 10b, 11b, 04f, index where they touch 04e. Nothing was edited, THREAD.md not touched.
IDs `04e-C<n>`. Owner: **this** = 04e; **earlier (fix now)** = an approved earlier chapter or 90; **later (Owed)** = a chapter after 04e in `_quarto.yml`.

The round-1 continuity set (C1-C17) is largely settled by the rewrite: the three senses of "cross" are separated (04e:115-122) and 09:210-226 agrees with them;
the opening no longer says 03 "derived populations" (04e:61-64); the SCA:GCA ratio and the SCA share are separated (04e:250-256, 1634-1638); $\sigma^2_g$ is defined
as the mean of the two pool values (04e:243-247) and 90:508-516 now carries the mapping; 03:606 and 90:578 agree on $n_A$, $n_B$; the file attribution is explicit
(04e:132-149, index:217-235); 11b:197 states that its cycle has no crossing design (11b, 04e:1642-1644 agree); the kernel sentences match 08b:55-64.
What remains is below. No broken `@sec-`, `@tbl-`, `@fig-` or `@eq-` target in 04e (all 25 distinct `@sec-` ids, and every `@tbl/@fig/@eq`, resolve; `@fig-mating-acc-c`, flagged
in part-foundations-r2, now has its label at 04e:816).

## Findings

**04e-C1 (H) Owner: this (one sentence in the opening or in the closing). The opening promises a measurement that the closing says the chapter does not make.**
- 04e:70-73: this chapter "removes the assumption, made by the Optimisation part, that the values of the whole factorial are known: what that part receives after a sparse plan is a prediction, and this chapter measures how good it is."
- 04e:1605-1616: "Which values a sparse plan passes on for the unfielded cells -- the GCA sum without SCA, or a genomic prediction -- is a choice this chapter does not make", and the accuracies it lists as "the accuracies measured here" are all-lines GCA accuracies (04e:1609-1612).
- The estimand of every accuracy in the chapter is a correlation over *lines* with the true GCA (04e:316-322; also 04f:309-310, "not the GCA accuracy of @sec-mating, which is a correlation over lines"). The Optimisation part handles a value per A x B hybrid (GCA_A + GCA_B + SCA, or the genomic prediction). The only hybrid-level accuracies in 04e are the genomic T2/T0 figures of @tbl-mating-gblup, one cached run, and there is no hybrid-level accuracy for the phenotypic BLUP of a sparse plan, which is the arm the chapter recommends (04e:1448-1464). So the quantity the opening says is measured (accuracy of the values handed to selection) is not the quantity measured (GCA accuracy of lines), and the 1609-1613 sentence presents the second as if it were the first.
- Needed: either narrow the opening ("measures how well the GCA of lines is recovered") or add the line "line-level GCA accuracy is not the accuracy of a hybrid value; the hybrid-level accuracy of a sparse plan is not measured except for T2/T0". This is also where assumption 8 bites: the "values known" of 03/09/10/10b (03:170-178; 07:793-796, "every result so far assumes the breeding values are predicted without error") is relaxed by 04e only at the level of the GCA of lines.

**04e-C2 (M) Owner: this (one clause). The Technow figures: the THREAD and part-metrics-C7 say NOT VERIFIED; 04e's own round-1 check says verified; 04e does not name the model.**
- 04e:1048 "0.91, 0.85 and 0.77 with 300 training hybrids [@technow2014]", 1186 and 1242 "(0.91 to 0.77, @technow2014)". part-metrics-and-prediction-r2.md:48-50 and THREAD.md:810 record these as NOT VERIFIED (08b's refcheck reached the abstract only) and name 04e as owner.
- `04e-mating-design/it1-refs.md:134` read Table 2 of the paper (PMC4125404): N_H = 300, grain yield, **BayesB** T2 0.91, T1 0.85, T0 0.77 (GBLUP T0 0.78). So the numbers are verified at table level, in the other report; the THREAD status is stale in that respect, and 08b's "0.75 to 0.92" (08b:1514-1516, range over all N_H and traits) is consistent with, not contradicted by, 04e's three values.
- What 04e should still change: it compares the published BayesB gap (0.14) with the simulated *GBLUP* T2 minus T0 (04e:1181-1187, 1242) without naming the model of the published figures; and "T3" (04e:1059, for @technow2019's hybrids in the training set) is used without definition, in a chapter whose hierarchy is T2/T1/T0 (04e:1046-1047; 90:411-415). Record in THREAD that the 0.91/0.85/0.77 are verified (it1-refs.md:134); name BayesB at 04e:1048 and 1186; define or drop T3.

**04e-C3 (M) Owner: this (one clause). CDmean line choice is still labelled S3 (00-C7, Owed to 04e).**
04e:1619-1624 calls a choice of 50 lines per pool by CDmean "line selection, stage S3 of @tbl-hp-stages, which @sec-stages already measures". 00:226-246 defines S3 as "selecting lines per se" and says S3 "reduces the DH lines to those that enter crosses, on what a line shows per se"; CDmean (04e:1198-1199, 1106) uses genomic relationships with no phenotype of the line. The role (which lines enter crosses) is S3's; the criterion is not per se. The sentence should say "takes the place of S3 in the pipeline, but on a relationship criterion", or drop the stage label. Also, 08's S3 panel measures per-se selection, not a CDmean-chosen subset, so "which @sec-stages already measures" overstates (check against 08:408-420 at the 08 render).

**04e-C4 (M) Owner: this. A "caution of this book's own" that the book says it does not test.**
04e:1226-1228: "The long-term caution is this book's own: cross selection controls inbreeding and the divergence of the pools, and a design chosen once should not be held fixed across cycles." Against 04e:1495-1500 (open problem 5: "not validated"), 1642-1644 ("how a design chosen once behaves while the pools drift is not tested there, and not in this book") and 11b:197 (no crossing design in the cycle). Decision step 6 (04e:1443, 1472-1473, "the pools drift (@sec-mating-connects)") cites for the drift a section that says it is not tested. The evidence offered is only @lorenzi2024 (SCA shares differ between two cycles of one programme) and 05b's neutral-divergence statistic, which 04e itself says is a different quantity under narrower assumptions (04e:1634-1638). Label 1226-1228 and step 6 as a hypothesis resting on Lorenzi et al. and on 05b's direction.

**04e-C5 (M) Owner: earlier, 90 (Owed to the 90 close). $\delta u_{ik}$ is centred two ways in the book, and 90 has no row for the factorial-set means.**
90:218 defines $\delta u_{ik} = u_{ik} - p_{Ak}$ (pool frequency); 04e:266-272 defines $\delta u_{ik} = u_{ik} - \bar u_k$ over the candidate lines of the factorial and shows (chunk 04e:284-308, `max_abs_diff_pool_freq` asserted above $10^{-3}$) that the pool-frequency version does not give the row effect; 00:146-153 and 05b:1250-1252 use 04e's centring. $\bar u_k$, $\bar v_k$ have no row in 90 (neither the heterosis table nor the mating table), and the mating table (90:508-516) has no row for $g^A_i$'s formula or $\delta u$. 04e is correct; 90 should say "$p_{Ak}$ when the factorial is all of pool A, $\bar u_k$ otherwise" and add $\bar u_k$, $\bar v_k$. Not a 04e edit, but 04e:258-262 flags the difference only for $g^A_i$ (whole against dominance part) and not for $\delta u$.

**04e-C6 (L) Owner: this (clause) and 00 (earlier, optional). Stage S2 points to 04e, and 04e only reviews the literature.**
00:232 lists @sec-mating as a place where the book treats S2 ("choosing parents and crosses for DH induction"). 04e:115-122 and 1207-1224, 1644-1646 say the within-pool cross (the S2 object) is "not designed here", reviewed in one paragraph, "nothing in this book implements it". The pointer is true but over-promises; 00's last column (or 04e:1207) should say "review only". 09:210-226 is already worded correctly.

**04e-C7 (L) Owner: this. `$i$`, `$\sigma_g$`, `$c$` at the edges of the chapter.**
- 04e:1337 "$R = i\,\rho\,\sigma_g$": $i$ is selection intensity here and the line index in $g^A_i$, $\delta u_{ik}$ (04e:233-267); $\sigma_g$ (not squared) is defined nowhere in 04e or in the 90 mating table (which has $\sigma^2_g$ only), and 04f:307-308 states that "$\sigma_A$ ... (written $\sigma_g$ in @sec-mating)" -- the chapter's $\sigma_g$ is the square root of the mean GCA variance, not 02b's additive standard deviation. One clause in 04e (and the 04f mapping to be checked at the 04f round: owner later, Owed to 04f).
- $c$ is crosses per line throughout (04e:332, 1340...) and the contribution vector $\mathbf c$ in 09/10/10b; the closing section (04e:1644, "contributions of @sec-ocs") sits next to $c$ with no note. 90:513 notes it; 04e need not, but the hand-off paragraph is the one place both meet.
- 04e uses $n_A$, $n_B$ for the candidate lines; 90:23 writes $L_A$, $L_B$ for the parent lines of the pools and has no equivalence $n_A = L_A$ (only 90:578, 03:606 map $n_A$ to the same count). One sentence in 90.

**04e-C8 (L) Owner: this. Two internal numbers and one term (check 3 and 2).**
- SCA share: 04e:579-580 "In material where SCA is 20 to 30 % of the genetic variance [@giraud2017; @lorenzi2024]" against 04e:1228-1230, where @lorenzi2024 gives "up to 30 % in one cycle's data and up to 10 % in the other". The 20-30 % is a range for the two papers together; 04e:579 should not attach it to both. (The running example's own share is 0.159, 04e:252-254.)
- "untested": 04e:119 "untested hybrids" (cells outside the design) and 04e:436 `untested = 2n - lines_A - lines_B` (candidate *lines* with no cross, used at 04e:447, 863) and T0/T1/T2 "untested hybrids" by parents (04e:1046-1047, 90:411-415) are three uses of one word. Rename the table column ("lines uncrossed").
- 04e:1616 "the Finding 5 of @sec-choosing-error" (grammar). 07's Finding 5 is in the Metrics part, so the "where the two meet" pointer is backward and correct.

**04e-C9 (L) Owner: this. The model identity needs "no epistasis" and inbred lines; the chapter says it only for the sweep.**
@eq-mating-gca (04e:266-282) is derived for inbred lines and an additive-plus-dominance trait; 00:150-156 states that the first statement (GCA independent of the testers when $d_k \equiv 0$) needs no epistasis between loci, and 04e:1580-1581 lists "no epistasis" only among the sweep's assumptions. Add "no epistasis" to the sentence at 04e:269-274, or point to 00:150-156.

## Checked, no finding

- **Opening and why it follows 10b.** 04e:61-73 names the Optimisation part's input (a list of predicted hybrids, 03's complete factorial), lists the earlier chapters that deferred to it (00, 04c, 05b; also 03:219 and 09:223) and says what it adds. 04c:1123 heading quoted at 04e:67 matches; 04c's `r` there is replicate plots (04c:1126), and 04e's opening does not read it as locations. index:139-140 ("before any of it") is the logical order, the opening gives the reading order.
- **Hand-off to Optimisation.** 04e:1605-1617 (the part takes the whole factorial's values as known; a sparse plan fields 1.0 to about 5 % of it; the choice of what is passed on is not made) agrees with 09:223-226, 07:793-796 and 10:122; apart from C1.
- **Promises to later chapters kept.** @sec-sparse, @sec-joint, @sec-mating-open gap 2: 04f:2086-2094 and 04g take them up; 04e:1584-1588 against 04f result 2 (04f:153-161: two plots per hybrid over 2 to 10 locations) agrees. @sec-cycles: kept in the negative sense (11b:195-197, 11b C10).
- **Inbound promises to 04e resolve.** 00:114-115, 129, 146 (@eq-mating-gca, $\bar v_k$, $\bar u_k$ as in 04e:266-272); 03:219; 04c:1166-1170; 05b:1242-1259, 2324-2328, 2373; 08b:1515 (T0 0.10-0.15: recomputed 0.099-0.146, part-metrics-r2:49); 09:223-226; 90:411-415, 508-533, 578; 04f:233-235, 307-310, 400-409; 04g (female = pool A). 11b:309 and 10b:326 cite 04e for what is cached and not regenerable, consistent with 04e:132-149.
- **GD_BS, N_e, theta.** 04e uses none of $N_e$, $N_{e,par}$, $\sigma^2_u$, $\sigma^2_G$ as its own symbols; the only diversity statement (04e:1619-1630) says the $GD_T + GD_{BS}$ identity is for the complete factorial (00:462, 543, 03:216-217 agree) and that no diversity metric is computed; it does not call $GD_{BS}$ a target. $\sigma^2_G$ and $\sigma^2_u$ are mapped in 90:553-554.
- **Assumptions.** Complete factorial known values (03) relaxed here, see C1. The tester closed form is declared least-squares/tester-only (04e:338-345, 397-402) and 05b and 04c use it only with $c = k = t$. The inbred-line assumption is explicit at 04e:269. The cost placeholders are declared. The three-standard-error rule is the same in 04f and 04g.
- **Cached numbers.** The `book/data/mating_*.csv` file split (three external, one in-repo core, one unread literature extraction) agrees with index:217-235 and CLAUDE.md. Own arithmetic ($4 \times 400 - 16 = 1584$; $2.5$ to $7.5$ %, $1.25$ to $3.75$ % at two plots) correct.

## Owed items naming 04e (status after this iteration)

| Owed | Source | Status |
|---|---|---|
| "derived populations from crosses already chosen" | 03-C10 | SETTLED (04e:61-64) |
| 09's per-hybrid $c$; crosses under a field limit | 09 entry | SETTLED (04e:1207-1224, 1644-1646; 09:210-226) |
| three senses of "cross" | round-1 C1 | SETTLED (04e:115-122) |
| "dominance deviation" for $d_k$ | 05b entry | SETTLED (no occurrence in 04e) |
| Comstock et al. (1949) as attribution | 00, 05b | SETTLED (04e:226-228, title and existence only) |
| `mating_*.csv` wildcard | index/00 | SETTLED (04e:132-149, index:217-235) |
| kernels not fitted in 08b | 08b-C5 | SETTLED (04e:1031-1035, 1639-1641) |
| $\sigma^2_u$ / $\sigma^2_G$ / $\sigma^2_g$ mapping | 08b-C19 | SETTLED in 90:553-554 and 04e:243-247; 04f:307 mapping to check (C7) |
| @eq-hp-gca-sca restated inline | 00-C25 | ACCEPTED as a declared reminder (04e:232-237); no edit |
| CDmean "S3" | 00-C7 | OPEN, C3 |
| Technow 0.91/0.85/0.77 not verified | 08b-M32, part-metrics C7 | OPEN as to the record: verified at it1-refs.md:134; C2 |
| $\delta u$ centring, $\bar u_k$, $\bar v_k$ rows | 90 | OPEN, C5 (owner 90) |
| "keep true": $\bar v_k$ in @eq-mating-gca; complete factorial in 03 relaxed here | 05b, 03 | TRUE; C1 for the second |

## Inbound `@sec-` citations of 04e labels (self-citations discarded; grep -o over `book/*.qmd` other than 04e, one count per mention)

| Label | Inbound | From (files) |
|---|---|---|
| `sec-mating` | 63 | 00, 03, 04c, 04d, 04f, 04g, 09, 10b, 11, 11b, 11c, 12, 90, 91, 92, index |
| `sec-mating-estimation` | 3 | 00, 90 |
| `sec-mating-connectivity` | 5 | 04f, 04g, 05b |
| `sec-mating-tester` | 7 | 00, 04c, 05b, 92 |
| `sec-mating-sparse` | 4 | 00, 04f, 04g |
| `sec-mating-genomic` | 6 | 04f, 04g, 08b, 90 |
| `sec-mating-cost` | 2 | 04f, 04g |
| `sec-mating-open` | 3 | 04f, 04g |
| `sec-mating-reproduce` | 1 | 92 |
| `sec-mating-connects` | 2 | 04g |
| `sec-mating-binding`, `-analysis`, `-decision` | 0 each | cited inside 04e only |

Total 96 inbound (matches part-simulation-r2.md: 96 raw / 18 files; 18 files include index and 91/92). 04e has a job; the three zero-inbound ids are sections of the
chapter, not chapters. `sec-mating-analysis` (BLUP against least squares) is the result 04f and 04g assume and neither cites it. 04e's own outbound: 25 distinct `@sec-` ids, backward to
00, 03, 04c, 05b, 07, 08, 08b, 09, 10, 10b, forward to 04f (`sec-sparse`, `sec-sparse-results`), 04g (`sec-joint`) and 11b (`sec-cycles`), all declared as later.

## Summary

H 1 (C1), M 4 (C2, C3, C4, C5), L 4 (C6-C9). Owners: this chapter C1-C4, C6-C9; earlier/90 C5 (and C6 optional 00, C7 optional 90); later (Owed to 04f) the $\sigma_g$ mapping in C7.
