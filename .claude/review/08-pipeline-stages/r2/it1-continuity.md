# 08-pipeline-stages -- round 2, iteration 1, continuity (chapter mode)

Chapter: `book/08-pipeline-stages.qmd` (976 lines), against the round-2 text of 00, 01, 02, 02b, 03, 04, 04b, 04c, 05b and the current text of 05, 06, 07, plus `90-notation.qmd`, `R/09_reference.R`, `R/14_cycles.R`. THREAD.md entries for 05, 06 and 07 are not yet written (part close), so they were judged from the chapter text.
Read-only except this file. THREAD.md entry not written.

Verdict: one H that was already owed (03-C2), one H of notation (the Kadoumi index written $F_{ST}$), three M, four L. No number in 08 differs from where it is computed, and no `@sec-` target is broken.

## Findings

### 08-C1 (H, this chapter) -- "the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps" (03-C2, 04-C-map, both Owed to 08)
- 08:418-420: "With linkage the covariances between loci enter and this is not the variance (the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps; this chapter's formula is the free-recombination case)."
- 03:196-198 says the opposite: "There is no genetic map and no recombination", and 03:202-204 names @sec-sizing and @sec-backcross as where "a map and recombination first appear". The map (SA3) and Haldane recombination (SA4) belong to 04 (04:92-161); 04b carries them too.
- The sentence is also the one place where 08 relates its formula to the book's linked simulators. 08's own data come from `simulate_pools()`, which draws loci independently (03), so for 08's data free recombination is not an approximation; it is the only case that exists.
- Change: 08. Name 04 (and 04b) as the chapters with a map, drop 03, and say that 08's own world has no linkage. Nothing owed to 03 or 04; both are true.
- Status: open since round 1; unchanged.

### 08-C2 (H, this chapter) -- $F_{ST}$ used for a quantity that 08 itself reserves for another one
- 08:44-46: "$F_{ST}$ is reserved for the statistic of Trap 2 (@sec-stages-trap2)", i.e. $GD_{BS}/GD_T$.
- 08:310-311: for @kadoumi2025 the text says the between-group Hamming distance "fell slightly while $F_{ST}$ rose". The quantity is the Weir and Cockerham index computed by PLINK (0.178 to 0.223), which 00:411-416 states "is not the $F_{ST} = GD_{BS}/GD_T$ of @sec-hp-inbreeding, and its values are not read on that scale". 08:307-309 ("differentiation ... increased") uses neutral wording; only the last clause breaks it.
- One symbol for two quantities in one paragraph, in a chapter whose Trap 2 is about exactly this. Owed to 08 since the part-introduction review (00 entry, "it2-verdict, follow-on of 00-D8"); still open.
- Change: 08 (write the index as "the fixation index of @kadoumi2025" or equivalent, not $F_{ST}$). The same slip is owed to 11 (11:370, 393, 396) and 04f (04f:1036); not 08's.

### 08-C3 (M, this chapter) -- the "band" is recommended with a wording that the earlier chapters now contradict or qualify
- 08:277-281: "**Hold $F_{ST}$ in a band, not at a maximum:** the reasons are the two of @sec-heterosis (a diversity-side one ... and a prediction-side one); this chapter does not establish the width of the band". Checklist item 2, 08:949-951, repeats "hold it in a band whose width is a programme decision".
- What the cited chapter supports: 05b:932-936 ("this chapter supplies arguments against a high value only ... no lower edge, no bounds and no procedure"), 05b:1849-1855 ("Neither argument supports a lower edge: in @tbl-het-relocation the SCA variance and the total are largest in the row of lowest divergence"), 05b:2313-2315, 05b:2842-2845. 05:2085-2089 (round-2 approved) now says the same and defers the word "band" to 08.
- So 08 is the only place that turns two one-sided arguments into a two-sided object, and 08 never says the arguments are one-sided. A band has a lower edge; the book's evidence has none. 08:277-281 does say the width is not established, which is weaker than "no lower edge is supported".
- Tension with 02:1411: $GD_{BS}$ is "monitored, not minimised ... and not a target either". A range for $F_{ST} = GD_{BS}/GD_T$ is a target range. Neither 02 nor 08 reconciles the two; 02 is true as written. Owed to 08 in the 02 entry (it3-verdict); not settled by the round-2 rewording.
- Citations: 08:278 cites the whole chapter @sec-heterosis for "the two reasons"; the two are @sec-heterosis-flat (diversity side) and @sec-heterosis-relocation (prediction side), which 05b:2843-2845 and 05:2085 name.
- Also kept true: 11:709-710 (checklist, "the width of the band is a programme decision") follows 08; whatever 08 changes, 11 and 05b:1854, 05b:2843 ("Trap 3 ... will recommend/recommends") need a re-read.
- Change: 08 (state that the reasons are against a high value only, that no lower edge is established, and cite the two sections); then 05/05b/11 are consistent without edits.

### 08-C4 (M, this chapter) -- the opposition of within-pool erosion and between-pool inflation is credited to the wrong chapter
- 08:113-117: "@sec-hp-cycle derives that opposition for drift in two closed pools of equal weight". 00:399-409 (inside @sec-hp-cycle) only states the drift-only result and points to @sec-hp-drift and @sec-subdivided. The argument is 02:695-708 (@sec-ct-species): $f_{AB}$ unchanged, $f_{AA}$, $f_{BB}$ rise by $\Delta$ on average, so $GD_{WS}$ falls by $\Delta$, $GD_{BS}$ rises by $\Delta/2$, $GD_T$ falls by $\Delta/2$.
- 00:405-409 and 08:116-117 agree on the scope (drift only; the rise of $GD_{BS}$ under `run_cycles()` is a simulation result, "though not in every cycle of every run").
- Owed to 08 as 00-C4 since round 2; open. Change: 08 (cite @sec-subdivided for the derivation, keep @sec-hp-cycle for the scope statement). The twin item at 11:289-290 is 11's.

### 08-C5 (M, this chapter) -- the S1 panel is "from the five traps" but the nearest earlier sections for two statements are cited by chapter, not by section
- 08:213 and 08:265-267 cite @sec-heterosis for "expected heterosis does not depend on $F_{BN}$" and for the sentence that half of `mean_sq_delta_p` is $GD_{BS}$ ("Reading the S1 panel"). Both are true (05b:682-927 and 05b:1166-1176, `tbl-het-msdp` asserts it), but "Reading the S1 panel" is quoted by title and the heading has no id in 05b. This is a pointer that cannot be followed by link. 08:213 uses `@sec-heterosis (@sec-heterosis-flat)` correctly.
- Not a contradiction. Reported as M only because 08:265-268 is the single sentence that ties the 08 identity $\text{mean\_sq\_delta\_p} = 2F_{ST}GD_T$ to 05b's "half of it is $GD_{BS}$", and the id is what keeps it checkable. Change: 05b (give the heading an id, owner: earlier chapter fix now) and 08 (cite it). Downgrade to L if the editor prefers; nothing is false.

### 08-C6 (L, this chapter) -- S4 pointer omits one of the stage's chapters
- 08:716-717: "@tbl-hp-stages assigns S4 to the chapters on the collapse, optimal contribution selection (OCS), combinatorial and advanced selection". The S4 row of @tbl-hp-stages (00:234) also lists @sec-genomic-prediction, which 08b:13 and 08b:191 in turn cite back for S4. Owed as 00-C8; open. Change: 08.

### 08-C7 (L, this chapter) -- Trap 1 and Trap 3 have no section ids
- Headings at 08:87 and 08:211 carry none; Trap 2 (08:150) and Trap 5 (08:535) do. Citations of "@sec-stages Trap 1/3" resolve to the chapter: 05b:653, 05b:928, 05b:1854, 05b:2843, 05:1836, 05:2085, 11:307, 11:409, 11:709, 11:722. Owed as 05b-E16; open. Change: 08 (add the ids), then 05b/05/11 can be repointed at leisure.

### 08-C8 (L, this chapter) -- "@sec-response already checks that function"
- 08:454. 02b uses `sel_intensity()` and sets it beside a finite-$N$ Monte Carlo (02b:158, 02b:274); no chunk asserts it against $\varphi(z)/(n/N)$ (02b-C17). 02b:131-133 in turn promises the use "inside the usefulness criterion (@sec-stages)", which 08 keeps. Change: 08 (reword "checks" to "uses and compares with a Monte Carlo", or assert it in 08).

## Closed or kept true (checked against the round-2 text)

- **Opening and order.** 08:18-23 follows 07 by saying 07 chose the metric set and this chapter places it at S1-S4; rule 2 (08:31-39) states 07's recommendation as 07 does ($\theta$/$GD$/$\alpha$, $N_{e,\text{par}}$ as second constraint, $N_s$ a rescaling in $[1/2, 1]$, allelic richness one of several). 07 never names 08 (0 citations of @sec-stages), so the hand-off is one-way; nothing is false. L, owner 07 (earlier, optional): a sentence at the close of 07 pointing to 08 would give the sequence a visible joint. Not required.
- **Scale and "production scale" (06/12 wording owed from the 05 entry).** 08 does not use "production scale" anywhere. Its three scales are named where used: 30 + 30 lines, 3,000 markers (08:50-53; also `index.qmd:195`), the teaching scale 25 + 25, 2,000 (agrees with 05 A8 and `_common.R` `book_cfg`), and the ledger's 120 lines / 6,000 markers, taken from the file's description and marked unchecked (08:748-756). 05 A8 lists the 71 + 71 / 25,000 and 50 + 50 / 5,000 scales; 08 runs neither and does not claim to. Nothing owed to 08.
- **$F_{ST}$ / $F^{\text{btw}}_{ST}$ / $G_{ST}$ / $F_{BN}$.** 08's $F_{ST} = GD_{BS}/GD_T$ (08:157-158) is 02's @eq-f-stats and 00:696; $F^{\text{btw}}_{ST}$ is named the same in 00:696-701, 02:464-465, 05:2064-2067, 90:353; the ratio $2 - F^{\text{btw}}_{ST} \in [1, 2]$ (@eq-stages-fst-ratio) is quoted at 00:700-702 and asserted in 08 (live chunk, and 7 cached rows to $4.4\times 10^{-15}$, range 1.589 to 1.955, as the caption says). 00's "which every set of A x B hybrids has" (equal weights) and 08's "exact for equal pool weights" agree. $F_{BN}$ throughout 08 (08:44-46, tables) as 02, 05b, 90:159-170. "Wright" is the code's label in 08:166, 05:2064-2067; 02:407 cites @wright1969 only as the source of F-statistics, no conflict.
- **$\theta_{AB}$ and the package clash.** 08:130-139 writes $\theta_{AB}$ (census-weighted), says `theta_pools()` uses `theta_B` for within-pool B, and distinguishes the usage-weighted $\theta_{AB}$ of @eq-catalogue-theta-pools (06:565). Matches 90:341-363 and 02:696-699 (usage weights equal to census weights coincide). $\theta_T = \bar f$, $\theta_w = \tilde f$ match 90:108-125 and 02 @eq-gd-partition. $N_{e,\text{par}} = (\sum k_a)^2/\sum k_a^2$ (08:737) equals 90's $1/\sum p_i^2$.
- **S4 and the collapse.** 08:693-698 states 07's assumptions (homozygous parents, one A x B cross per hybrid, distinct crosses) and @eq-collapse-theta; the memory-not-time statement (08:713-716, @sec-stages-cost) agrees with 07:75 and the 07 cost section ("slower at $N = 2{,}500$, $n = 50$"). The DH version (@eq-stages-dh-theta, 08:340-350) is "the same construction", not the same assumptions: all parents are in one pool there, so 07's "each pool's weights sum to 1/2" does not apply. 08 does not claim it does.
- **Assumptions across chapters.** 08's identities are for inbred or DH lines coded 0/1 (A2), additive merit, no dominance, no frozen base; 08:106-109 restricts Trap 1 to homozygous lines; Trap 3's sweep is neutral, and 08:259-264 says the identity is algebra for equal pool sizes and that selection-driven divergence is unexamined. 05b's heterosis results are quoted only as 05b states them ($d_k \equiv 1$, expectation over Balding-Nichols draws; 05b:925-927 says 05b does not measure $GD_{WS}$ along its sweep, and 08 measures it in its own sweep, 08:253-255, without attributing the measurement to 05b). The ledger's two arms and the 8 pools are carried unchanged into 00:384-397, 12:515-520 and `index`: no differing numbers.
- **`s1_monitor()` columns vs 11b.** 08:302-305 lists six columns `@sec-cycles` logs. `R/14_cycles.R:136-152` also logs `gd_ref`, `alpha`, `theta`, `theta_A`, `theta_B`, `GD_T`, `Ns`, `var_g`, `var_genic`. "A different set" and "does not show this panel as a time series" stay true. L, optional, already listed under 11b's entry; no action beyond not reverting.
- **Kadoumi numbers.** 08:307-314 defers to 00's numbers and limits (Hamming fell slightly, within-group decline in one group that merged others, selection only speculated). Only the symbol is open (08-C2).
- **Forward promises into 08, kept.** 00:222-233 and 00:384-397 (stage names, ledger re-analysis, shares of re-based losses; "which stage carries the largest share depends on the S2 criterion" = 08:849-861); 02:464-465 (second statistic named $F^{\text{btw}}_{ST}$); 02:1489 (S1 as a separate monitoring stage); 04:1547 ("@sec-stages ... does not vary the number of plants per cross", 08:856-858); 04b:1522; 04e:1622-1625 (S3, line selection) -- but 04e's CDmean "S3" label is 00-C7, owed to 04e; 05b:40 (monitoring panel); 05b:928 (Trap 3 content: $\text{mean\_sq\_delta\_p} = 2F_{ST}GD_T$, no decoupling, heterosis decouples, band); 05:1836, 2074 (Traps 2, 3); 08b:13, 191 (S4 section, memory saving); 02b:131-133 (usefulness criterion); 11b:188. No broken promise.
- **Owed items naming 08 and decided.** 02b-C14 (08 cites @eq-response-breeders and @sec-response, 08:421-424), 00-E4 (renaming $\theta_B$), 00-C1, 00-C15, 00-C18 ($F_{BN}$), 00-C25, 00-C35, ledger provenance: all settled in round 1 and still true in this text. `92` still owes the five cached artefacts a producer note; 08:55-58 points to @sec-verification, which 92 lists (92 inbound from 08: 2).

## Cross-reference graph (inbound `@sec-` citations, self-citations discarded; computed by script over `book/*.qmd`, every `{#sec-...}` mapped to its file; no duplicate id; no broken target)

| chapter | inbound citations | citing files |
|---|---:|---:|
| 00-hybrid-programme | 112 | 20 |
| 01-coancestry | 46 | 17 |
| 02-subdivided | 77 | 18 |
| 02b-response | 61 | 17 |
| 03-simulating-crosses | 50 | 21 |
| 04-population-sizing | 36 | 13 |
| 04b-backcross-introgression | 19 | 11 |
| 04c-alphasimr-pipeline | 36 | 13 |
| 04d-breeding-programme | 32 | 10 |
| 04e-mating-design | 96 | 18 |
| 04f-sparse-testing | 60 | 12 |
| 04g-joint-allocation | 26 | 11 |
| 05-genomic-era | 103 | 23 |
| 05b-heterosis-dominance | 127 | 22 |
| 06-metric-catalogue | 97 | 24 |
| 07-choosing-metrics | 103 | 21 |
| **08-pipeline-stages** | **59** | **19** |
| 08b-genomic-prediction | 43 | 19 |
| 09-optimal-contributions | 87 | 21 |
| 10-combinatorial-selection | 56 | 16 |
| 10b-advanced-selection | 57 | 15 |
| 11-plant-literature | 19 | 9 |
| 11b-diversity-across-cycles | 64 | 20 |
| 11c-limits | 23 | 10 |
| 12-case-study | 23 | 15 |
| 90-notation | 43 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |
| 99-references, index | 0 | 0 |

08 inbound by section: `sec-stages` 57, `sec-stages-ledger` 2 (from 00); `sec-stages-trap2`, `sec-stages-trap5`, `sec-stages-cost` have none outside 08. By citing file: 00 (11), 05b (8), 11 (7), 12 (5), 05 (4), 90 (4), index (3), 02 (2), 04e (2), 06 (2), 08b (2), 92 (2), 02b, 03, 04, 04b, 04g, 11b, 91 (1 each). 08 has a job in the book; no chapter in this part has zero or one inbound citation. 91 has 0 inbound (reference appendix, no `{#sec-}` of its own cited), index and 99 carry no section ids; none is a finding of 08.
