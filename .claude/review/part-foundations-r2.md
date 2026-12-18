# Part review, round 2: Foundations (01-coancestry, 02-subdivided, 02b-response, 05b-heterosis-dominance)

## Scope and sources

- **Scope.** Coherence among 01, 02, 02b and 05b; the part against the preface (`book/index.qmd`) and 00 before it; and against what later chapters and `90-notation.qmd` take from it.
- **Text judged** (working tree, `review-round2`, uncommitted), md5: index `abf45cf4`, 00 `f79bf9ef`, 01 `c40e5cd4`, 02 `1729dbd9`, 02b `d7c169ab`, 05b `3929635a`, 90 `a81fb588`.
- **How it was read.** index, 00, 01, 02, 02b and 05b: prose, captions and chunk labels (chunk bodies omitted); 90 in full. Later chapters: only the lines that cite a Foundations label, plus targeted searches. 05b values were read from a scratch knit.
- **Not checked.** No rendered output (a full render was running); nothing run from `book/`; no source or paper reread.
- **Already recorded.** Items owned by later chapters in the `Owed` lines of `.claude/review/THREAD.md` are referred to, not repeated. foundations-C1 to C3 below were not recorded before this review; their `Owed` lines are now in the 05b entry.

IDs restart in round 2. "R1-Cn" means the round-1 finding of `part-foundations.md`.

## Status of the round-1 part findings

| Round-1 ID | State in round 2 |
|---|---|
| R1-C1 ($\theta_A$, $\theta_B$, $\theta_{AB}$ pointer) | Settled in 02 (02:697-699). The 90:10-11 half stays Owed to 90. |
| R1-C2 ($H_o$ pointer) | Settled (00:540-543; 05b:431-439). |
| R1-C3 ($GD_{BI}$ / $GD_{WS}$) | Settled (02b:603-606; 05b:919-921). |
| R1-C4 (90) | Open, Owed to 90. |
| R1-C5 ($H_T = GD_T$) | Settled (02:413-415). |
| R1-C6 (second GCA/SCA run) | Settled (02b:849-853). |
| R1-C7 (offset derived twice) | Open, Owed to 03. |
| R1-C8, C11, C14 | Settled in 01 and 05b. |
| R1-C9 ($a_k = \beta_k/2$) | Settled (02b:794-797; 05b:166-170). |
| R1-C10 (identity in state) | Settled in the chapters; 90:725 stays Owed to 90. |
| R1-C12, C15 | Settled. |
| R1-C13 (protocol uncited) | 12:649 now cites the protocol, but for a claim 05b does not make; replaced by the 12 item in the 05b entry. 08 still does not cite it. |

## Findings

- **foundations-C1 (H) -- imported result withdrawn by its source (checks 6, 8). Owner: 04c** (`Owed` line added).
  - 04c:2182-2186: "@sec-heterosis infers, and says it has not shown, that selection on cross performance is the only process considered there that can move frequencies according to where the dominance is".
  - 05b:2869-2878 no longer says so: per-line selection leaves the frequency changes independent of $d$ under a condition stated as sufficient ($d$ independent of the additive effects, genotypes and noise), which "does not hold" in the generator of @sec-alphasimr, $d_k = \delta_k|a_k|$ (04c:420-423), "so per-line selection there can move frequencies in a way that depends on $d$"; cross-performance selection "responds to $d$ directly", with no exclusivity.
  - The attribution is false, and false for 04c's own model. 04c should change; 05b is true.

- **foundations-C2 (H) -- definition (checks 2, 8). Owner: 90** (`Owed` line added).
  - 90:623: inbreeding depression, $2F\sum d_kp_kq_k$, "a **constant** with fully inbred parents".
  - 05b:556-564: no inbred parent carries a dominance contribution, and the gap @eq-het-id describes "*shrinks* as $p_kq_k$ shrinks". The 05b review withdrew the "constant" claim from the chapter and from the roxygen of `inbreeding_depression()` (05b-D7, disqualifying there). In the book sources searched, 90:623 still makes it. 90 should change.

- **foundations-C3 (M) -- assumption: alignment made a condition of any value of divergence (check 8). Owner: 03** (`Owed` line added).
  - 03:379-381: @sec-heterosis-alignment "treats what has to be true of the divergence, namely its alignment with the dominance effects, for the divergence to be worth anything".
  - 05b:940-951: between-pool crosses are ahead of within-pool crosses by $\sum_k d_ky_k^2$ with "no association between $d$ and the divergence" needed; over the inbred mid-parent alignment *changes* the divergence term, which at zero covariance is still $\tfrac m2\bar d\,\overline{y^2}$.
  - The same sentence group is already Owed for a different reason ($GD_{BS}$ "to be preserved", 03:377-379, 02 entry). 03 should change.

- **foundations-C4 (L) -- notation: 05b misreports which symbol 02 writes (check 1). Owner: 05b.**
  - 05b:398-401: the between-pool coancestry is "written $f_{AB}$ in @sec-subdivided and $\theta_{AB}$ in @sec-catalogue (later)".
  - 02 writes $f_{AB}$ only in the census-weighted drift paragraph (02:696-700). It writes $\theta_{AB}$ in @tbl-keystone and its caption (02:1411, 02:1413), in the sum identity (02:1494-1495) and in $F^{\text{btw}}_{ST}$ (02:461-463); 00 does too (00:697-698). 05b's own opening reports 02 stating the identity with $\theta_{AB}$ (05b:35-39).

- **foundations-C5 (L) -- the preface keeps a framing 05b no longer makes (check 2). Owner: index.**
  - index:62-66: between-pool divergence "is the engine of heterosis", and "@sec-heterosis derives that claim as an identity (under flat dominance, inbred parents and the complete factorial), and then bounds it".
  - What 05b derives is that $GD_{BS}$ is one of the two additive terms of expected heterosis, and it adds that this "does not make a gain in it a gain in the total" (05b:335-342). No identity states that divergence is the engine; under the same conditions the shared term $GD_T$ is the larger one (0.3281 against 0.0336, @tbl-het-partition-identity). The 05b review removed the same reading from its own callout.
  - The comparator of "drifting the pools apart buys no expected heterosis" (index:67-68) was ruled consistent with 05b at its iteration 2 and is not raised again.

## Already owed, referred to only (see THREAD.md)

- **03:** 03:21-22 and 03:377-379 ("maintained", "preserved"); the finite-pool offset (R1-C7).
- **04c:** the 02b items (BLUP scope, phenotypic criteria, Kempthorne and Nordskog, disequilibrium definition).
- **04f:** 04f:355-357 (H, ratio against degree of dominance); 04f:351-353 and 04e (testers' frequencies).
- **04g, 05, 09, 10, 11, 08:** "preserve" / engine wording and the $F_{ST}$ band; 05:259 $\tilde p_A$; 08b:270 (reason given for @sec-why-not-g); 07:88-89 ($\mathbf f^L$ "no base"); 08 headings of Trap 1 and Trap 3.
- **12:** 12:647-650 (two covariances and the protocol).
- **11c, 11b, 09, 92, 91:** the 02b items; 92:197.
- **90:** 90:126, 90:707-708, 90:223 and 716-719, the $H_{S,k}$ and $p_{Ak,w}$ rows, the older rows (R1-C4).
- **Render batch and code:** Typst items (05b-E24, E25), roxygen of `gd_partition()` and `theta_pools()`, `test-dominance.R` ordering.

## Checked and consistent (not findings)

- **Order and transitions.** 01 follows 00 (01:8-16), 02 follows 01 (02:19-25), 02b follows 02 (02b:33-50), 05b follows 02b (05b:31-58). 02b hands to 05b and to 03 (02b:1248-1251); 03 opens on what the part defined (03:19-24). Forward dependences inside the four chapters on 03 and later parts are declared and restate what they need.
- **Conditions of the $GD_{BS}$ reading** (flat $d$, inbred parents, complete factorial, equal pool weights): index:62-66, 00:540-543, 01:481-503, 02:1411 and 1493-1518, 05b:315-345. The drift ratios 1 and 2 agree in 02:700-703, 02b:743-746 and 05b:919-926.
- **Neutral invariance** with its comparator: 00:73-82 (heterosis defined over the mid-parent), 02:1510-1517 (changed by the 05b round), 05b:73-80 and 907-917.
- **Genic variance** (additive, inbred, complete factorial; sufficient, not necessary; nothing with dominance): index item 3, 02:1520-1535, 02b:527-620, 05b:584-595.
- **Recycling rule** carrying the budget to the next cycle: index item 7, 00:267-280, 02b:647-653.
- **GCA.** 00, 02b and 05b use the testers' frequencies, with no dominance and no epistasis for tester independence; "GCA for heterosis" is declared once and 02b no longer runs the split on $H$.
- **Symbols renamed in the 05b round** ($H_{S,k}$, $p_{Ak,w}$) agree between 02b and 05b and with 02:413-415; $h_i$ is now only the heterozygous fraction.
- **Names.** "dominance effect" for $d_k$ and "candidate set" for the hybrid set throughout the part; "dominance deviation" only for Fisher's term (05b, 04c:406).
- **Numbers.** 00, 01, 02 and 05b share the pool pair and print 0.3617, 0.3281 and 0.0336 from computed objects; a search of the other chapters for these and for the main 05b values (0.605, 0.263, 1.54, 153.6) found no hand-typed copy (not an exhaustive scan).
- **Later chapters, spot-checked true:** 05:84 and 270-271 (@eq-het-wi-hyb), 05:419-427 (ID for the crossing block), 06:231 and 697-770, 08:211-281, 11:409 and 682, 11b:979-983, 12:196-205, 04e:1632-1636, 04g:687-697.

## Redundancy

| Material | Owner | Restatements | Verdict |
|---|---|---|---|
| $GD_T + GD_{BS} = 1 - \theta_{AB}$ and the neutral trade | partition level 02; per locus and Balding-Nichols 05b | 00, 01, 03, 06 | 05b credits 02; the 02 paragraph now also carries the invariance (05b-D27), with conditions. No finding. |
| Finite-pool offset | 05b | 03 | R1-C7, Owed to 03. |
| Genic variance among hybrids | 02b | 02 (three sentences), 05b | Cross-referenced. |
| GCA/SCA | model 00; additive case 02b; dominance 05b; estimation 04e | -- | No duplicate run left. |

## Inbound `@sec-` count

Every `@sec-` occurrence from a file other than the one that owns the target, index and appendices included.

| Chapter | Inbound | Citing files |
|---|---|---|
| 00-hybrid-programme | 105 | 20 |
| 01-coancestry | 44 | 16 |
| 02-subdivided | 71 | 18 |
| 02b-response | 59 | 16 |
| 05b-heterosis-dominance | 122 | 22 |
| 03-simulating-crosses | 47 | 21 |
| 04-population-sizing | 32 | 13 |
| 04b-backcross-introgression | 17 | 10 |
| 04c-alphasimr-pipeline | 35 | 13 |
| 05-genomic-era | 94 | 23 |
| 06-metric-catalogue | 91 | 24 |
| 07-choosing-metrics | 103 | 21 |
| 08-pipeline-stages | 56 | 17 |
| 08b-genomic-prediction | 42 | 19 |
| 09-optimal-contributions | 83 | 20 |
| 10-combinatorial-selection | 54 | 15 |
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

- No `@sec-` target is broken and no label is defined twice.
- Cited sections: 01 `sec-coancestry` 35, `sec-why-not-g` 5, `sec-f-molecular` 4 (`sec-f-diagonal` 0). 02 `sec-subdivided` 67, `sec-keystone` 3, `sec-ct-notation` 1 (the other `sec-ct-*` are cited inside 02 only). 02b `sec-response` 51, `sec-response-genic` 8. 05b 14 sections cited; without outside citations: premises, distance, steps 1, 2, 3, 5, 7, 8.
- No Foundations chapter is at zero or one; the appendix 91 is at 0.
- Outside the scope of this part and not counted as a finding: 04e:1463 cites `@fig-mating-acc-c`, for which no label exists (the figure near 04e:816 has none).

## Severity summary

| ID | Severity | Owner |
|---|---|---|
| foundations-C1 | H | 04c (later; Owed) |
| foundations-C2 | H | 90 (later; Owed) |
| foundations-C3 | M | 03 (later; Owed) |
| foundations-C4 | L | 05b |
| foundations-C5 | L | index |

No H is owned by a chapter of this part, index or 00. C1 and C2 are carried as `Owed` lines under step 3 of the review procedure; whether "no H finding open" lets the part close on carried items, or wants the two one-sentence fixes now, is for the orchestrator and the `quant-advice` verdict. C4 and C5 can be fixed in one edit each.
