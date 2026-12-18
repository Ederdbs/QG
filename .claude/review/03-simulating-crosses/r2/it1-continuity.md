# 03-simulating-crosses -- continuity, round 2, iteration 1

Chapter mode. Text judged: `book/03-simulating-crosses.qmd`, md5 `e2170af05d020da8fe099bae590196e4` (working tree, `review-round2`). The `_freeze` html hash matches it.

## Scope of the reading

- Read: `_quarto.yml`; `90-notation.qmd`; 03 in full; prose of index, 00 and 01 in full (chunk bodies omitted); of 02, 02b and 05b the sections 03 draws on or that cite it (02: notation, F statistics and partition, drift paragraph, keystone; 02b: opening, generator chunk, "Where this connects"; 05b: opening, premises, identity, flat divergence, alignment, S1 panel), plus targeted searches; the 03-related lines of `THREAD.md`; `part-foundations-r2.md`.
- Later chapters: only lines citing a 03 label, their surroundings, and targeted searches.
- Numbers read from the frozen output of 03 and 05b. No render. No source or paper reread. Round-1 reports of this chapter not read.
- Checks applied: 1-4, 6, 8 between chapters, plus 5 (references) and 7.

## Findings

| ID | Sev. | Chapter to change | Subject |
|---|---|---|---|
| 03-C1 | H | 03 | $GD_{BS}$ "maintained" / "to be preserved"; misreports @tbl-keystone |
| 03-C2 | H | 08 | 03's generator said to carry a genetic map |
| 03-C3 | H | 12 | known-value index read as an upper bound, which 03 denies |
| 03-C4 | M | 03 | alignment stated as a condition of any value of divergence |
| 03-C5 | M | 03 | "neutral, unlinked" without the scope A5 gives it |
| 03-C6 | M | 03 | "everything downstream" uses these objects and this candidate set |
| 03-C7 | M | 02b | forward promise: 03 builds `simulate_pools()` step by step |
| 03-C8 | M | 05 | says 03 does not map itself onto A1-A8 |
| 03-C9 | L | 03 | which symbol 02 writes for between-pool coancestry |
| 03-C10 | L | 03 | $H_o$ and its identity not named |
| 03-C11 | L | 03 | bare $G$; $n$ and $n_A$ |
| 03-C12 | L | 03 | finite-pool offset derived twice |
| 03-C13 | L | 10b | wrong section for the Gram form of $\mathbf f$ |
| 03-C14 | L | 07 | "everywhere" the index is built from known effects |
| 03-C15 | L | 03 | package "stage 2" never said to be what |

### 03-C1 (H) -- owner 03 (checks 2, 8; Owed 02 and 05b entries, still open)

- `03:21-22`: "the heterosis that pool divergence is maintained for".
- `03:377-379`: "Whether $GD_{BS}$ is to be preserved is not a consequence of the flat line: @tbl-keystone ... states it for those conditions and defers the argument to @sec-heterosis".
- Against: `02:1411` (@tbl-keystone: "monitored, not minimised as a symptom of drift, and not a target either"; its argument is at the end of @sec-keystone, not deferred); `02:1509-1510` (holding $GD_{BS}$ neither necessary nor sufficient); `05b:33-35`; `00:855-857`; `index:62-65`.
- The opening states a management aim the Foundations part withdrew, and the later sentence attributes to 02 the opposite of what its table says.

### 03-C2 (H) -- owner 08 (check 8)

- `08:418-419`: "the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps; this chapter's formula is the free-recombination case".
- `03:158-164`: "There is no genetic map and no recombination"; loci drawn independently. `04c:47-49` says the same of 03. `simulate_pools()` (`R/09_reference.R`), which 08 runs on at `08:60-65`, has no map either.
- False for 03; true for @sec-sizing. It also hides that the free-recombination formula matches 08's own data. Not in `THREAD.md`.

### 03-C3 (H) -- owner 12 (check 8)

- `12:478-480`: "The reported `index` of a plan here should be read as an upper bound on what it would deliver in this one cycle". The plans there are DE (heuristic) plans on known values.
- `03:474-477`: "A feasible selection is not a bound ... a gain in `ctx$index` does not bound the gain that a selection on estimates could achieve". `09:39-42` limits the bound to an exact optimiser and does not extend it to heuristics; `11b:184-185` claims no upper bound.
- The older Owed item (`12:170`, "optimistic ceiling") is gone from the text; this sentence is a separate one. 12 should change.

### 03-C4 (M) -- owner 03 (check 8; foundations-C3, still open)

- `03:379-382`: @sec-heterosis-alignment "treats what has to be true of the divergence, namely its alignment with the dominance effects, for the divergence to be worth anything".
- `05b:940-951`: between-pool crosses beat within-pool ones by $\sum_k d_k y_k^2$ with no association between $d$ and the divergence; over the inbred mid-parent alignment changes the divergence term but is not what makes it positive.
- Same paragraph, `03:376-377`: "creates no expected heterosis" carries no comparator. `05b:71-80` ties the statement to the inbred mid-parent, because the excess over within-pool crosses does rise under neutral divergence.
- M as ruled in `part-foundations-r2-verdict.md`.

### 03-C5 (M) -- owner 03 (checks 2, 8)

- `03:158-164`: "Biallelic, neutral, unlinked markers", "no linkage disequilibrium arises beyond sampling noise", in a chapter whose traits have effects at every marker (`03:180`).
- `00:29-34`, `00:39-44` (citing 03): A5 does not assert neutrality; it depends on the simulator and on what selects; linkage equilibrium is within pool in the founding draw. `05:118-123` and `12:505-508`: the markers the metrics read are themselves under selection when the index is selected on.
- 03's explanation (drift alone after the split) is true of the frequency draw. The heading is not scoped to it, and the LD sentence omits "within pool" (the 50 lines pooled over two divergent pools are a structured set).

### 03-C6 (M) -- owner 03 (checks 6, 8)

- `03:43-46`: "Everything downstream of this chapter consumes three objects and knows nothing about where they came from"; `03:48-52`: the candidate set "the rest of the book selects from"; `03:673-674`: "the two quantities every later chapter trades: the index ... and the gene diversity of random subsets".
- `04:15-23` (an F4 line panel, not the hybrid set); 04b (own backcross simulator); `08:60-65` (own world, 30 + 30 lines, 3000 markers, seed 12); `11b:113-143` (`simulate_pools()` and `run_cycles()`); `04g:741-744` ("not the generator of @sec-simulating-crosses"); `index:192-196` (chapters set their own scale).
- Random-subset diversity is the reference of $\alpha$ (`00:372-378`), not a traded quantity; the traded one is the diversity of the selected set.
- `08b:1164-1165` ("`ctx$index`, which every later chapter selects on") repeats the overstatement; align it at 08b's review. `index:135-138` ("everything downstream is blind to which") is about the two generators and is not raised.

### 03-C7 (M) -- owner 02b (check 6)

- `02b:1248-1251`: 03 "builds step by step the generators, one of which (`simulate_pools()`) drew the data here in one call".
- `03:24-34`: 03 builds "the generator ... with `simulate_lines()` and `simulate_data()`"; of `simulate_pools()` it only states that lines and `X` are the same (asserted, `03:122-128`) and that the trait differs, in one sentence. Its QTL sampling, $h^2$ noise and `index` are never built.
- Half kept (lines, hybrids), so M and not H. The 02b sentence over-promises; 02b already describes the trait itself (`02b:72-77`). `THREAD.md` records only the description half as keep-true.

### 03-C8 (M) -- owner 05 (checks 6, 8)

- `05:19-22`: A1-A8 are "not a list the Simulation part uses (@sec-sizing and @sec-backcross map their departures onto it; @sec-simulating-crosses and @sec-alphasimr do not)".
- `03:153-156` maps the generator onto A1-A8; `04c:2277` onward does the same for Step 8. The 03 half of the 05-C13 Owed item is settled; the sentence in 05 is now false. `05:97` and the 05 items of the 00 entry stay as they are.

### 03-C9 (L) -- owner 03 (check 1)

- `03:349-352`: the quantity is "written $f_{AB}$ in @sec-subdivided and $\theta_{AB}$ in @sec-notation".
- 02 writes $\theta_{AB}$ in @tbl-keystone and its caption (`02:1411`, `02:1413`) and in $F^{\text{btw}}_{ST}$ (`02:461-463`); $f_{AB}$ is the census-weighted drift paragraph only (`02:695-699`). `05b:398-402` was corrected (foundations-C4); 03 keeps the old attribution.

### 03-C10 (L) -- owner 03 (checks 2, 4)

- 01 promises that 03 "measures $H_o$ across a grid of $F_{BN}$" (`01:498-500`). 03 writes only "heterozygous fraction" (`03:192`, `03:310-322`) and never $H_o$, the name in `00:489-541`, `01:472-481` and `90` (symbol table).
- `03:341-343` states "heterozygous fraction is exactly $GD_T + GD_{BS}$" without citing where it is established (@sec-hp-popgen, @eq-het-wi-hyb; `05b:431-441`). The promise itself is kept.

### 03-C11 (L) -- owner 03 (check 1)

- `03:149`, `03:518`, `03:535-536`: plain $G$ for the VanRaden matrix; the book writes $\mathbf G$ (`90`, matrices table; `index:28-36`), and plain $G$ is the Caballero-Toro quantity (`90:189`).
- `03:356-367`: $n$ is lines per pool, while $n$ is hybrids selected in `90:21`. `03:174`, `03:366`, `03:422`, `03:454` write $n_A$, $n_B$ for lines per pool; `90:23` has $L_A$, $L_B$ for that, and $n_A$, $n_B$ as candidate lines in the mating table (`90:511`). 03 declares the $n_A$ use (`03:422`), not the $n$ one. 90 could instead cross-link the two rows.

### 03-C12 (L) -- owner 03 (check 4; R1-C7, still open)

- `03:353-367` derives the sample-frequency offset that `05b:814-835` derives and `05b:858-905` replicates. The formulas agree.
- 03's own additions are the $(1 - 1/n)$ factor on the changes and the invariance of the ratios 1 and 2. 05b owns the offset (Foundations close). The grid and replicates stay in 03 (`01:498-505` depends on them). Ruled acceptable at 03 round 1 (THREAD, 03 entry); the decision to shrink was left to this review.

### 03-C13 (L) -- owner 10b (check 4 / references)

- `10b:141-144`: the Gram form of $\mathbf f$ "is stated in @sec-sim-assumptions and checked there numerically".
- The check is in the chunk of @sec-ctx-built (`03:495-503`, reported at @tbl-ctx-check), not in @sec-sim-assumptions; the form is established in 01 (@eq-f-matrix, `01:362-365`).

### 03-C14 (L) -- owner 07 (check 8)

- `07:669-671`: "Everywhere in this book `ctx$index` is built from known marker effects (@sec-simulating-crosses)".
- `ctx_from_pools()` sets `index` to the noisy `simulate_pools()` index ($h^2$ noise; `R/09_reference.R`), used at `10b:1551-1558`; `08:60-65` builds `ctx` the same way. True of 03's `ctx` only.

### 03-C15 (L) -- owner 03 (check 6)

- `00:225-227` sends the reader to @sec-simulating-crosses for "the package's stage 1 and stage 2 ... steps of the data flow".
- 03 names stage 2 only in the caption of @tbl-stage1-contract (`03:60`) and never says what it does (`stage2_select()`, selection and metrics).

## Checked and consistent

- **Transition (check 6).** The opening says why 03 follows 05b (`03:19-25`; `05b:93-95`, `02b:1248-1251`). 04 opens from 03 correctly (`04:6-9`, `04:19-23`).
- **Promises into 03.** `00:43` (effects at every marker), `00:49` (Balding-Nichols), `01:484-505` (@eq-balding-nichols, grid, replicates), `05b:93-95` (builds the generator): kept, subject to C7, C10, C15.
- **Promises out of 03**, targets spot-checked: @sec-sizing and @sec-backcross (maps), @sec-alphasimr, @sec-collapse, @sec-genomic-era, @sec-baseline, @sec-bound / @sec-oa, @sec-genomic-prediction, @sec-case-study, @sec-mating / @sec-joint.
- **Numbers (check 3).** 0.3617, $GD_T$ 0.3281, $GD_{BS}$ 0.0336 agree with 00, 01, 05b; expectation 0.3650 with `05b` (0.365); `sum(G)` $-4.18\times10^{-11}$ with @tbl-g-sums; $\mathbf f$ range 0.6448-0.8318 with @tbl-f-summary; $GD$ 0.32809 / 0.32586 with 06 (0.681 % against 0.680 %, different subsets, as stated).
- **Assumptions imported.** $F_{BN}/(2 - F_{BN})$ (90, 05b); drift ratios 1 and 2 (`02:700-703`); offset formula against the 05b code; conditions of the $GD_{BS}$ row (`03:373-376`, `02:1411`); $p^{*}_k$ against `ctx$p0` (00, 01, 05b, 11b).
- **Descriptions of `simulate_pools()`** in 02b and 03 agree with each other and with `R/`.
- **Part structure (check 7).** 03 leans on later chapters only through declared forward pointers.

## Redundancy (check 4)

| Material | Owner | Restated in | Verdict |
|---|---|---|---|
| Sample-frequency offset | 05b | 03 | C12 |
| Neutral flatness sweep | 05b (expectation), 03 (its grid, the 01 anchor) | -- | grid stays; no separate finding |
| Random-subset baseline gap | 06 (@sec-baseline) | 00, 03 | 03 points to 06; ruled earlier, no finding |
| Gram form of $\mathbf f$ | 01 | 03, 10b | C13 |

## `Owed` items naming 03 or about it

| Item | State in current text |
|---|---|
| $GD_{BS}$ "maintained" / "preserved" (02, 05b entries) | open: C1 |
| alignment sentence (05b entry; foundations-C3) | open: C4 |
| finite-pool offset (03 and 05b entries; R1-C7) | open: C12 |
| A1-A8 sentence for 03 (05-C13) | settled in 03 (`03:153-156`); 05 side is C8 |
| $\mathbf f$ range 0.8317 / 0.8318 (03 entry, optional) | settled: both freezes print 0.8318 |
| keep true: `simulate_pools()` description (02b entry) | holds |
| `04e` "derived populations" (03-C10 of round 1) | wording no longer in 04e (`04e:63` is correct); strike candidate |
| `12:170` "optimistic ceiling" | phrase gone from 12; strike candidate; see C3 |
| `90`: plain $p$ in the Balding-Nichols term; "candidate pool" (`90:20`, `90:31`); rows $\bar f^L_{AB}$, $q^{*}_k$ | open, owner 90 |
| `91`, `R/09_reference.R:13` "lighter" | open (`91-package.qmd:111`) |

For the close: the 03 `THREAD.md` entry says @tbl-keystone "states it for its conditions" (the preservation claim); it must be rewritten from the corrected text.

## Cross-reference graph (check 5)

No broken `@sec-` target. All outgoing `@sec-`, `@eq-`, `@tbl-`, `@fig-` references of 03 resolve in source.

Inbound to 03, self-citations discarded: 47 `@sec-` from 21 files (`@sec-simulating-crosses` 45, `@sec-sim-assumptions` 1, `@sec-ctx-built` 1): 04c 6; 00 4; 08b 4; 01, 05, 05b, 12 3 each; 02b, 04, 06, 07, 10, 90, 91 2 each; 04e, 04g, 08, 09, 10b, 92, index 1 each.

Inbound `@sec-` per file:

| File | Inbound | File | Inbound |
|---|---|---|---|
| index | 0 | 09 | 83 |
| 00 | 105 | 10 | 54 |
| 01 | 44 | 10b | 55 |
| 02 | 72 | 04e | 96 |
| 02b | 59 | 04f | 60 |
| 05b | 122 | 04g | 26 |
| 03 | 47 | 11 | 19 |
| 04 | 32 | 04d | 30 |
| 04b | 17 | 11b | 65 |
| 04c | 35 | 11c | 23 |
| 05 | 94 | 12 | 22 |
| 06 | 91 | 90 | 41 |
| 07 | 103 | 91 | 0 |
| 08 | 56 | 92 | 7 |
| 08b | 42 | 93 | 5 |

## Severity summary

H 3 (C1 in 03; C2 in 08; C3 in 12). M 5 (C4, C5, C6 in 03; C7 in 02b; C8 in 05). L 7 (C9-C12, C15 in 03; C13 in 10b; C14 in 07).
