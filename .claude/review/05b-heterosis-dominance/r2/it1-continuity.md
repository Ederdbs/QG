# 05b-heterosis-dominance -- continuity, round 2, iteration 1

## Scope

- Judged: `book/05b-heterosis-dominance.qmd` (read in full) against index, 00, 01, 02, 02b (working tree, `review-round2`, uncommitted) and against what later chapters take from it. Checks 1-4, 6, 8, plus transition, imported results and `Owed` items.
- `book/90-notation.qmd` read. Earlier chapters read at the passages 05b draws on (00 in full; index in full; 01, 02, 02b by section). Later chapters read at the lines that cite 05b or share its wording.
- Numbers: `gd_partition()` recomputed on `book_cfg` (GD_T 0.3281, GD_BS 0.0336, F_ST 0.1024) agrees with 00 and 01. The chapter was not re-rendered; its other inline values were not re-checked. No numeric mismatch found.
- No broken `@sec-` target and no label defined twice.
- Round-1 reports of this chapter were not read.

File abbreviations: `05b:n` is line n of `book/05b-heterosis-dominance.qmd`; likewise for other chapters.

## Findings

### High

**05b-C1 (H) -- assumption/definition (checks 2, 8). Owner: 05b.**
05b:477-479 states that the quantity alpha budgets is GD_T "of the merged candidate set". The book's budgeted quantity is GD_T = 1 - theta_S of the **selected** hybrids against random subsets of the same size: 02:1410 and the caption 02:1413 (the table 05b cites at that point), 00:372-382, index:123-127, 02b:1189-1190. It also differs from what GD_T of the candidate set is in 05b's own partition check (05b:283-288), which no selection changes. The sentence opens an argument the chapter rejects, but the premise is asserted as fact.

**05b-C2 (H) -- imported result under the wrong conditions (checks 2, 8). Owner: 05b. Owed 02b-C8, declared disqualifying; not settled.**
05b:511-515 attributes to @sec-response-genic "only through GD_WS ... and only if effect sizes are unrelated to which loci lose diversity". 02b:527-531 and 02b:606-620 derive it for an **additive** trait (no dominance, no epistasis), inbred parents and the complete A x B factorial, give a condition that is **sufficient, not necessary**, and 02b:709-710 says the within-pool conclusion is not established with dominance. 02:1516-1529, 02b:1189-1199 and index:100-119 carry the same wording. The omitted additivity condition is the one this chapter's model breaks. 05b:541-542 refers back to the same "conditional question".

**05b-C3 (H) -- contradiction with the approved Foundations text (checks 2, 6, 8). Owner: 05b. Owed 02-C14 and the 05b/05 band item; not settled.**
- 05b:26-28: since @sec-subdivided the book "has repeated" that divergence is "to be maintained rather than minimised", "without proving it". 05b:43-50 claims *maintain* as one of the chapter's two halves; 05b:2150-2152 says GD_BS "is singled out for protection".
- 02:1411 and 00:854-858 and index:63-65 say GD_BS is monitored, not minimised, **and not a target either**. 02:1509-1510: holding GD_BS is neither necessary nor sufficient for holding the F1 heterozygosity. 02:1493-1509 already derives the identity and the neutral trade, so "without proving it" is also false at this point of the reading order.
- 05b:46-49 puts the factorial identity on "the quantity the alpha budget constrains", that is on a selected set. There GD_T + GD_BS = 1 - theta_AB is the value under re-pairing of the used lines, not the heterozygosity of the selected hybrids (05b:402-406, 02:1478-1482). The condition is not stated at 05b:46-49.
- "F_ST held in a band" (05b:789-790, 05b:1426-1427, 05b:1746, 05b:2153) has to be read against the same 02 wording.
- Later chapters carrying the older wording, to follow 05b: 03:21-22 (see C17), 05:1656-1658, 09:50-52, 10:112-114, 04g:699, 90:126.

**05b-C4 (H) -- notation/assumption: which frequencies weight a GCA (checks 1, 8). Owner: 05b. Owed 00-C1 and 02b-C3/C15; not settled.**
- 05b:38-41 reports that @sec-response says a GCA with dominance is evaluated "at the other pool's frequencies", and tester-independent without dominance. 02b:794-796 requires no dominance **and no epistasis**; 02b:841-845 says the **testers'** frequencies, equal to p_Bk only when the testers are all of pool B.
- 05b:975-977 quotes the whole GCA of @sec-mating-estimation with (1 - 2 p_Bk). 04e:266-282 (@eq-mating-gca) and 00:145-157 write v-bar_k, the testers' frequency.
- 05b:1086-1092 states that the row effect of a testcross mean is the additive part plus the GCA for heterosis (defined with p_B, 05b:966). With a tester set that is not all of pool B (the case of 05b:1074-1084, just above) the dominance part is at v-bar_k.
- 05b:1463-1467 makes the same identification for the rows of the two-way layout without the complete-tester condition.

**05b-C5 (H) -- broken forward promise (check 6). Owner: 05b.**
05b:913-914: @sec-stages "will log `frac_opposite_fixed` and `mean_abs_delta_p` every cycle as stand-ins for heterosis potential"; 05b:938-940 recommends `mean_sq_delta_p` over "the statistic already being logged". 08 does neither: it prints the whole `s1_monitor()` row, says to watch `mean_sq_delta_p` as the divergence term at d_k = 1 (08:265-269, 08:299-303) and that `frac_opposite_fixed` barely discriminates (08:269-272). The other two statements 05b makes about 08 (05b:786-791, 05b:1434-1436) hold.

**05b-C6 (H) -- one symbol set, two quantities (check 1). Owner: 02b.**
02b:798-804 writes the split of the additive `gv` "in the notation of @eq-het-gca-sca", with g^A_i = sum_k beta_k du_ik / 2 and s_ij = 0, and 02b:783-786 says the orthogonal split of a hybrid value is derived in @sec-heterosis-gca-sca. 05b:971-983 declares that mu, g^A_i, g^B_j, s_ij of those equations decompose the mid-parent heterosis H_ij, **not** the cross mean; under that definition g^A is identically zero when d_k = 0. 90:223 and 90:513 keep the two apart. The model 02b needs is @eq-hp-gca-sca, which it also cites.

**05b-C7 (H) -- contradiction on the condition of the neutral result (check 8). Owner: 02.**
02:1511-1513: "the trade does not hold for non-flat dominance". The trade defined just above (02:1501-1503) ends in "pushing the pools apart buys no heterozygosity". 05b:533-537 states that under neutral divergence expected heterosis is invariant for **any** d drawn independently of the frequencies (non-flat included; it follows per locus from @eq-het-bn-total), as do 00:79-81, index:67-69 and 11:405-408 without a flatness condition. What needs flat d is reading GD_BS and GD_T as the two terms (05b:297-305), not the invariance. 02 does not separate the two.

**05b-C8 (H) -- result attributed to 05b that its model excludes (checks 3, 8). Owner: 04f.**
04f:355-357: in the dominance-only model of @sec-heterosis-gca-sca the SCA:GCA variance ratio "grows with the mean degree of dominance and with how close the pools are". In that model both variances are homogeneous in d_k^2 (05b:1150-1152, 05b:1197-1200), so rescaling d leaves the ratio unchanged; the expected ratio (05b:1268-1269) has no dominance parameter, and a degree of dominance d/|a| (90:660) has no meaning with the additive part removed. Only the dependence on pool divergence is in 05b.

### Medium

**05b-C9 (M) -- transition (chapter-mode question). Owner: 05b.**
The opening (05b:26-41) does not say why the chapter follows @sec-response: that 02b treats the additive side and leaves dominance here. 02b:1244-1246 announces it; 05b only lists 02b's two GCA statements among hand-overs. It also omits that 02 already gives the sum identity and the neutral trade (see C3, C14).

**05b-C10 (M) -- imported definition credited to the wrong chapter (checks 2, 6). Owner: 05b. Owed 01-C5; not settled.**
05b:35-36: @sec-coancestry "introduces" d_k and H_i of @eq-het-value. 00 defines d_k (00:142-145) and introduces heterosis with @eq-het-value (00:73-82); 01:49-53 cites 00 for d_k. Related: 05b:32-34 sends 00's identity hand-over to @sec-heterosis-identity; 00:540-543 hands the derivation to @sec-heterosis-hybrid-identity.

**05b-C11 (M) -- false statement on naming (check 2). Owner: 05b.**
05b:154-155: "Other chapters (@sec-genomic-era among them) still use the older name for d_k". 05:421-422 writes "dominance effect", and a search across line breaks finds "dominance deviation" only for Fisher's term (04c:406; 05b:153, 157, 164) and in a test comment (`tests/testthat/test-dominance.R:160`). 05b:152-153 also lists @sec-response among chapters that call d_k the dominance effect; the approved 02b never uses the phrase (Owed, Low: confirmed).

**05b-C12 (M) -- misreport of a later chapter (check 6). Owner: 05b.**
05b:2159-2161: @sec-genomic-prediction lists SCA "first" among what it does not model. In 08b:1241-1253 the first item is "Marker panel = causal set"; SCA is second.

**05b-C13 (M) -- imported result with its condition dropped (checks 3, 8). Owner: 05b.**
05b:1587-1589: pool frequencies over hybrids give (p_A + p_B)/2 on the full factorial and "@sec-era-step1 checks the identity on selected sets". 05 Step 1 shows it holds under **uniform line usage within pool** (complete, unequal-pool, balanced incomplete sets) and **fails** on the 60-hybrid truncation selection, the one selected set in the usual sense (`tbl-era-p0-identity` and the prose after it).

**05b-C14 (M) -- redundancy (check 4). Owner: 05b should cross-reference; 02 owns the partition-level statement.**
GD_T + GD_BS = 1 - theta_AB is derived at 02:1493-1496 and again at 05b:349-375 ("this section is where it is derived", 05b:380); "GD_T pays, GD_WS falls by twice" at 02:1501-1509 and 05b:767-785. 05b cites @sec-keystone only for the accounting (05b:783). 05b keeps the per-locus split, @eq-het-bn-halves and the heterosis reading. (The 03/05b offset duplication is already Owed.)

**05b-C15 (M) -- one quantity, two symbols (check 1). Owner: 02b (90 to record).**
p_Ak q_Ak + p_Bk q_Bk is h_k in 02b:606-613 and H_{S,k} in 05b:2130-2133, 06:697 and 90:241 (H_S, per locus). h_i is also the heterozygous fraction in 05b:386-387 and 90:231.

**05b-C16 (M) -- one quantity, three symbols (check 1). Owner: 02b and 05 (90 to reconcile).**
The usage-weighted pool frequency is p^S_Ak in 02b:638-644, p_{A,w} in 05b:1635-1642 (90:234) and p-tilde_A in 05:259 (90:268).

**05b-C17 (M) -- later chapter misreports what Foundations established (checks 3, 6). Owner: 03.**
03:377-379 says @tbl-keystone "states" that GD_BS is to be preserved, for the flat-dominance conditions; 02:1411 says monitored and "not a target either". 03:21-22 ("divergence is maintained for") is the same reading.

**05b-C18 (M) -- appendix claims what 05b disclaims (check 8). Owner: 92.**
92:197 reads a failure of the alignment test as putting "the argument for @sec-cycles" in doubt. 05b:2174-2186 gives only an untested inference and says @sec-cycles, additive, does not test it; 11b:190-192 says the same.

### Low

**05b-C19 (L). Owner: 05b.** 05b:351 writes theta_AB = w_A' f^L w_B without saying w_A is rescaled to sum to 1 within pool (said only at 05b:1635-1636; 90:233). 00:673-675 uses w for the global usage vector, for which the block product is theta_AB/4.

**05b-C20 (L). Owner: 05b.** 05b:379-380 cites "the heterosis row of @tbl-keystone"; the table (02:1407-1411) has three rows, GD_WI, GD_BI, GD_BS, and the heterozygosity sits in the GD_BS row.

**05b-C21 (L). Owner: 05b.** 05b:134-135 calls beta_k "this book's additive marker effects" beside a_k without the relation; 02b:788-794 gives a_k = beta_k/2 at d_k = 0 (residue of foundations-C9).

**05b-C22 (L) -- assumption (check 8). Owner: 05b.** 05b:2174-2179 infers that per-se selection cannot move frequencies in a way that depends on where dominance is. This needs d independent of the additive effects; the loop 05b points to (05b:2183) draws d_k = delta_k |a_k| (04c:422, 04c:2253).

**05b-C23 (L) -- attribution (check 2). Owner: 05b.** 05b:1035-1037: @comstock1949 is "the procedure the book cites for" the tester-based schemes. The approved 00:257-265 reports that @kadoumi2025 trace the scheme to @hull1945 and cite @comstock1949 for its outcome.

**05b-C24 (L). Owner: 04f.** 04f:351-353 states the GCA weights as "the opposite pool's frequencies"; same condition as C4 (testers equal to all of the pool). Not yet in an Owed line for 04f.

## Owed items naming 05b

| THREAD.md line | Item | State |
|---|---|---|
| 81 | 00-C1, testers' frequency at 05b:975-977 | open (C4) |
| 260 | 01-C5, hand-over credited to 01 | open (C10) |
| 316 | 02-C14, "maintained" | open (C3) |
| 317 | F_ST band against 02:1411 | open, in C3 |
| 369 | 02b-C3/C15, 05b:38-41 | open (C4) |
| 370 | 02b-C8, 05b:511-515 (disqualifying) | open (C2) |
| 371 | "dominance effect" list includes @sec-response | confirmed (C11) |
| 496 | 05b/03 offset duplication, formulas equal with p* | formulas still agree; decision stays with the part |

"Keep true" items checked and still true: 04 SA9 (04:226-229); @eq-het-value and @sec-heterosis-flat as 01 states them; @eq-catalogue-lambda-d (06:709-720); the Trap 3 attribution (05b:786-791); the four-selection report of @sec-era-fhom (05b:413-418). 12:644-650 now cites @sec-heterosis-protocol and @sec-heterosis-lambda.

## Checked, no finding

- Premises (inbred parents, no epistasis, panel = dominance loci) against A2 and 00:136-157.
- d draw (gamma(2, 4), seed 4) is the one 00:161-171 says it uses.
- F_BN / F_ST separation (05b:617-628) against 00 and 90 (the stale 90 sentence is already Owed).
- 04c, 04e, 06, 07, 11, 12 uses of @eq-het-split, @eq-het-theta-ab, @eq-het-rho-k, @sec-heterosis-step6 keep the conditions (exceptions: C8, C24; 04e:258-260 is already Owed).
- 90 rows on heterosis that are stale (90:126, 90:161-164, 90:219, 90:223, 90:239) are already Owed.

## Inbound `@sec-` count (self-citations discarded)

| File | Inbound | Citing files |
|---|---|---|
| index | 0 (owns no label) | 0 |
| 00-hybrid-programme | 103 | 20 |
| 01-coancestry | 44 | 16 |
| 02-subdivided | 68 | 18 |
| 02b-response | 59 | 16 |
| 05b-heterosis-dominance | 120 | 22 |
| 03-simulating-crosses | 47 | 21 |
| 04-population-sizing | 32 | 13 |
| 04b-backcross-introgression | 17 | 10 |
| 04c-alphasimr-pipeline | 34 | 13 |
| 05-genomic-era | 95 | 23 |
| 06-metric-catalogue | 90 | 24 |
| 07-choosing-metrics | 103 | 21 |
| 08-pipeline-stages | 56 | 17 |
| 08b-genomic-prediction | 42 | 19 |
| 09-optimal-contributions | 83 | 20 |
| 10-combinatorial-selection | 53 | 15 |
| 10b-advanced-selection | 55 | 15 |
| 04e-mating-design | 96 | 18 |
| 04f-sparse-testing | 60 | 12 |
| 04g-joint-allocation | 26 | 11 |
| 11-plant-literature | 19 | 9 |
| 04d-breeding-programme | 30 | 9 |
| 11b-diversity-across-cycles | 65 | 20 |
| 11c-limits | 23 | 10 |
| 12-case-study | 22 | 14 |
| 90-notation | 41 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |
| 99-references | 0 (owns no label) | 0 |

91-package owns `{#sec-package}` and nothing cites it (outside this chapter's scope). 05b has a clear job: of its sections, those with no inbound citation are `sec-heterosis-premises`, `-distance`, `-step1` to `-step5`, `-step7`, `-step8`, all reached from inside the chapter or through `@sec-heterosis-protocol`.
