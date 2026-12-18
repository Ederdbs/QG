# 04-population-sizing -- round 2, iteration 1, continuity (chapter mode)

Scope: `book/04-population-sizing.qmd` (1190 lines; the working-tree file is identical to HEAD, last committed 2026-11-12) against 00, 01, 02, 02b, 05b, 03 (approved in round 2) and against what the later chapters rely on from it. Checks 1-4, 6, 8, plus the `@sec-` graph (check 5) and part order (check 7). THREAD.md read, not rewritten. Round-1 reports not read.

Verified clean:
- Opening (04:15-21): says why it follows 03 (03 draws lines "inbred by fiat", 0 or 2 at every marker, 03:206-212; 04 models the selfing path F1 -> F4) and what is sized (the F4 line panel, not the hybrid candidate set). Quote and pointer agree with 03:206-212 and 03:43-46. "Candidate pool" is gone from 04.
- Promise of 03 kept: 03:201-212 says @sec-sizing is where a map and recombination first appear (04 SA3, SA4) and that it models the selfing path for one cross.
- Promise of 04 kept: "@sec-backcross treats introgression on its own terms" (04:32) is kept by 04b:65-80, which maps A1-A8 as 04 says.
- A-label use against 00:18-37 and 05:47-160: A2 (parents; selfing to fixation allowed), A3 (recycling within pool; a cross between heterotic groups lies outside), A5 (linked markers, SA4), A8 (own scale), A1/A4/A6/A7 "not used": consistent with 00 and 05's wording of each label.
- Selfing convention at 04:1060-1062 and 04:1054-1056 (F3 plant, F^(2) = 0.75, F1 as base, coancestry (1 + F)/2 = 0.875) matches the convention of 00:86-95 (F_{t+1} has F^(t)) and 04c's shifted index (04c:799-800, H_{F_t} = (1/2)^{t-1}, same as 04's table).
- $H$ = $H_o$ of @sec-hp-popgen (00:442-, observed heterozygosity averaged over individuals) and $H_T$, $H_S$ of 02:413-418; $h_t$ against the $H_t$ of @eq-hp-drift; $n_{gam}$ = $N/(1 - H)$ against 00:740-745 (n DH lines pass n copies, a block of n plants 2n): consistent with 00 and 90:424-466.
- $\theta \in [1/2, 1]$ and $N_s \in [1/2, 1]$ for every set (04:1167-1175) match 06:176-200; $GD = D/2$, $N_s = 1/(2 - D)$ asserted in the chunk. The sentence at 04d:376-379 now cites @sec-ns and @sec-sizing for the same statement: the round-1 Owed -> 04d item is met.
- No broken `@sec-`, `@eq-`, `@tbl-` or `@fig-` target in 04 (all 48 distinct targets resolve; the cross-file ones are 00, 01, 02, 03, 04b, 05, 06, 08, 11c).
- Hard-coded prose numbers (n_rep 40/10, 20 populations, 100 replicates, 300 locus sets, 20 lines per replicate for `junctions_per_hap(pop, map, 20)` at R/06_f2size.R:662, alt-text values) are asserted in chunks or agree with the code defaults. The recursion $(2 + g/2)L$, 1.75L for F4, 2L to fixation, 0.5L per Syn cycle agree with `expected_junctions()`.

## Findings

### 04-C1 (M, carried from 00-C2; fix in 04 and in 04c) -- selfing convention cited to the wrong section
- 04:1060-1062: "$F$ in the last row is the inbreeding coefficient in the convention of @sec-hp-inbreeding: $F^{(t)}$ after $t$ selfings ..., with the F1 as the base generation."
- The $F^{(t)}$ convention (1 - F^(t) = (1/2)^t; the superscript counts selfings, F_{t+1} has F^(t)) is in @sec-hp-cycle (00:86-95). @sec-hp-inbreeding (00:643-) defines the coefficient and the quantities sharing its letter ($F_{drift}$, $F_{hom}$, $F_{ST}$, $F_{BN}$, molecular $F_i$) and has no selfing series. This is the open `Owed -> 04` item of THREAD (00-C2), still unsettled in the file.
- Same defect at 04c:799-800 ("halving of heterozygosity per selfing of @sec-hp-inbreeding"; named in part-introduction-r2.md:58). 04 changes (retarget to @sec-hp-cycle); 04c changes at its own review.

### 04-C2 (M; fix in 04, keep true in 11c) -- forward pointer to @sec-limits promises a contrast that 11c does not frame
- 04:1181-1183: "@sec-limits is where the same question is asked about the *variance* rather than the frequencies, and reaches a different conclusion about what is recoverable."
- 11c-limits.qmd asks about forecasting the cumulative gain and about the covariance term (11c:30-40); it never asks how many plants or what a panel can recover. `recover`, `restore` and `sec-sizing` do not occur in 11c. The only matching content is the closing "Interpretation" (11c: "allele-frequency change is permanent ... a fixed allele stays fixed" against a covariance loss "that recombination reduces"), which 04's sentence does not name. "The same question" and "a different conclusion" are therefore unsupported as written; 11c does not point back to 04 either. 04 should say what the conclusion is (the one 11c states) or drop "same question"; 11c needs no change unless the pointer is kept as is.

### 04-C3 (M; fix in 05) -- 05 says the Simulation part does not map its departures onto A1-A8, and states 04's departures differently
- 05:23-26: "A1-A8 are this chapter's list, not a list the Simulation part uses (@sec-sizing and @sec-backcross map their departures onto it; @sec-simulating-crosses and @sec-alphasimr do not)" and 05:21-22: the F4 panels "depart from assumptions A2 and A5".
- 03:195-199 now maps the generator onto the labels (meets A1, A2, A5, A7, A8, frozen base of A6 as `p0`; A3 and A4 do not arise), so the parenthesis is stale for 03. For 04: 04:33-40 uses A2 for the parents, departs from A5 (SA4) and A8 (own scale), and treats the F4 panel as not yet A2's product (04:26-27, 04:1085-1087); 05 names A2 and A5 only (no A8). Not a contradiction of substance, but 05's list of departures should say what 04 says.

### 04-C4 (L; fix in 04) -- bridge lists the assumptions it departs from without A6, while the opening says A6 is not used
- 04:35-37: "A1, A4, A6 and A7 are not used (no heterotic groups, cycles, frozen base or dominance in the simulator)."
- 04:1082-1089: later chapters budget GD "against a frozen base $p_0$ ... under A2, A5 and A8"; the panel "departs from each", and then "its frequency base is the panel itself". The frozen base is A6 (00:35, 05:A6), and the departure from it is stated in the bridge but A6 is not in the list there and is "not used" in the opening. State one position (A6 departed from, in the bridge only).

### 04-C5 (L; fix in 00, or one clause in 04) -- S2 is "DH induction" in 00; 04 sizes selfing, not DH
- 00:232 (@tbl-hp-stages): S2 "choosing parents and crosses for DH induction", where the book treats it: @sec-sizing, @sec-mating, @sec-stages. 04:23-27 places the selfing route as the alternative to DH that A2 allows, in S2, and 04c:743-747 says "@sec-sizing sizes that number for selfing-derived F4 lines, not for DH lines". 04 sizes no DH population and chooses no parents. The row points a reader looking for DH sizing to a chapter that does not do it, and 04 does not say so. Either 00's row says "or selfing" / what 04 does, or 04's opening says DH population sizing is not covered.

### 04-C6 (L; fix in 04) -- "N equivalent" column used 650 lines before it is defined
- 04:426 (`N equivalent` column of @tbl-sizing-ssd-grid) and its caption 04:414 do not define it; the definition $N_{eq} = (1 - H)/(1 - D)$ is the callout at 04:1067-1072, with no forward pointer from the table. 90:430-441 defines it. Add a pointer in the caption.

### 04-C7 (L; fix in 04) -- unflagged forward dependence inside the Simulation part
- 04:217: "the same sampling factor as the finite-set bias of @sec-baseline" (06, Metrics and prediction) is cited in the derivation sketch with no "later" marker. The citations in "Where this connects" (04:1076-1089, 1159, 1171, 1178: @sec-identity, @sec-baseline, @sec-ns, @sec-stages) are signposted by the section title and are fine. 04:1158-1159 (selection can have $\alpha < 0$, @sec-baseline) is supported: @tbl-catalogue-alpha (06:906-912) shows negative values; the round-1 doubt (04-M18) is closed.

### 04-C8 (L; fix in 04b) -- second sizing objective has two names
- 04:829 and 04:42-45 ("worst region of the genome, $\min(p, 1-p)$", `pmin`, "how close the panel came to losing a region entirely", R/06_f2size.R:438-441) against 04b:54-55 ("the diversity retained $D$ ..., the minor allele frequency, the standard error of $\hat p$"). The statistic is the genome-wide minimum of the per-marker minor ancestry frequency, not "the minor allele frequency". 04b should use 04's name.

### 04-C9 (L; fix in 90, optionally 04) -- local-symbol note of the sizing block is incomplete
- 90:461-466 lists the collisions of $N$, $n$, $L$, $k$, $\beta$, $p$ only. 04 also uses $d$ (cM distance, 04:103; the book's $d_k$ is dominance, 90:208), $r$ (recombination fraction, 04:103, 04:347; the book's $r$ is accuracy, 90:374, 90:604), $g$ (random-mating generations, 04:78; the book's $g$ is a genetic value), $H$ (panel heterozygosity; $H_i$ is the heterosis value of 05b, 90:646 already warns for @sec-response), $P$ (recovery probability; 04b's $P$ is the required level, 90:487) and $n$ for a pool of DH lines at 04:215 (90: F1 plants). Each is defined where used in 04, so no number is at risk; the appendix note should list them.

### 04-C10 (L; fix in index) -- carried: the index sentence is broader than what 04 claims
- index.qmd:133-134: "a panel cannot be selected back up to variation it never sampled (@sec-sizing)". 04:1161-1162 claims only the conditional "no selection of lines restores an allele that the panel does not carry", and says explicitly that the subset bound does not bind on the three panels (04:1145-1163). Carried from the round-1 Owed (04-C6); the index text is unchanged.

### 04-C11 (carried, H in the 03 entry; fix in 08) -- 08 credits 03 with a genetic map
- 08:418-419: "the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps". Only 04 (SA3, SA4) carries a map; 03:188-198 has none and 03:201-204 says so. Already owed to 08 (03-C2); listed here because 04 is the chapter that owns the map and the sentence misattributes it.

## Owed items naming 04 (THREAD) -- status
- 00-C2 `@sec-hp-inbreeding` at 04:1060-1061: NOT settled (04-C1).
- Settled in round 1 and still true: "candidate pool" (04:15-23), the A3 exception (04:23-40), GD cited to @eq-hp-gd and @sec-identity (04:1076-1078), -> 08 (04 states it varies no plants per cross, 04:1178-1181; 08:852-856 agrees), -> 04d (04d:376-379 now aligned).
- -> `index` (04-C6): still open (04-C10). -> `11c` (keep both true): see 04-C2.

## Inbound `@sec-` count (self-citations discarded; every `{#sec-*}` owned by 04)

Raw: `grep` over `book/*.qmd` with 04 excluded; one count per occurrence.

| id | inbound | from |
|---|---|---|
| `sec-sizing` | 30 in 13 files | 00:232, 00:877; 03:201, 03:212; 04b:53, 65, 756, 760, 1007, 1011, 1016, 1071, 1078 (9); 04c:52, 747; 04d:936; 05:17, 21; 05b:600, 601; 08:419; 11b:158; 90:461, 498, 500, 502; 91:65; 92:189, 236; index:134 |
| `sec-sizing-verify` | 2 | 04b:203, 04c:800 |
| `sec-sizing-ancestry` | 0 | cited inside 04 only |
| `sec-sizing-assumptions` | 0 | inside 04 only |
| `sec-sizing-results` | 0 | inside 04 only |
| `sec-sizing-f1` | 0 | inside 04 only |
| `sec-sizing-connects` | 0 | inside 04 only |

Non-section labels cited from outside: `eq-sizing-n95` 4 (04b:56, 756, 1012; 90:446), `tbl-sizing-saturation` 2 (04b:54, 1071), `eq-sizing-div` 1 (90:433). No other `tbl-`, `fig-` or `eq-` label of 04 is cited outside it.

Reading: 04 has a job (13 chapters; 04b depends on its four objectives, @eq-sizing-n95 and the junction-count deficit). Of its subsections only `sec-sizing-verify` is cited from elsewhere (twice); the other five have no outside reader, which is normal for sections of a long chapter. No chapter of Metrics and prediction (other than 05, 08), Optimisation, Mating and testing design, or 11/11c/12 cites 04; none quotes a number of 04 (04b and 04c use only the closed form, the four objectives, the junction deficit and "selfing-derived F4, not DH").
