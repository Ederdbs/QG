# 00-hybrid-programme -- round 2, iteration 1 -- continuity (chapter mode)

Scope: `book/00-hybrid-programme.qmd` against what precedes it (`book/index.qmd`), `book/90-notation.qmd`, and every later chapter that cites a 00 label (`@sec-hp-*`, `@eq-hp-*`, `@tbl-hp-*`, `@sec-hybrid-programme`) or that 00 points to. Context read: `.claude/review/THREAD.md` (00 entry, Owed lists), `.claude/review/part-introduction.md`. Round-1 reports not read. Line numbers are those of the working tree at the time of this pass (branch `review-round2`).

No H findings. 00's opening says why it follows the preface (00:8-16); every forward promise of 00 that was checked is kept in its target (list at the end).

## Findings

- **00-C1 (M) -- notation and quotation: the GCA of the cross mean, $p_{Bk}$ against $\bar v_k$.** `00:121-126` says "@sec-mating-estimation writes the GCA of a pool-A line as $\sum_k [a_k + d_k(1 - 2p_{Bk})]\,\delta u_{ik}$". 04e does not write that. It writes $\sum_k [a_k + d_k(1 - 2\bar v_k)]\,\delta u_{ik}$ with $\delta u_{ik} = u_{ik} - \bar u_k$, where $\bar u_k$ and $\bar v_k$ are means "**over the candidate lines of the factorial**, not over the pool" (`04e:266-271`), and it shows that the identity fails when "the frequencies of the *pool* that generated the lines" are used in their place (`04e:280-282`). 00 (`00:367-369`), 05b (`05b:948-951`, `05b:975-977`, which quotes the same formula from 04e) and 90 (`90:219`, $\delta u_{ik} = u_{ik} - p_{Ak}$) define $p_{Ak}$, $p_{Bk}$ as frequencies "among the lines of pool A/B". When the factorial takes in every line those are $\bar u_k$, $\bar v_k$, so the substance agrees. But the book uses two symbols for one quantity, and the word "pool frequency" has two meanings: the lines' own mean (00, 05b, 90) and the generating population (04e), the second being exactly the one 04e says breaks the identity. A reader who follows 00's pointer into 04e meets a warning against what 00 seems to state. 00's own example adds a third reading: it takes its testers as halves of pool B (`00:139-141`), so the frequency at work there is that of each half (`00:127-128` says so). Owner: **04e** (adopt or declare the $p_{Bk}$ of 00/05b/90 for the factorial's lines, and say which "pool" its warning means). 00 and 05b should then quote 04e's symbol as 04e prints it; nothing else changes in them.

- **00-C2 (M) -- cross-reference: `@sec-hp-inbreeding` cited for statements it does not contain.** The subsection `### The inbreeding coefficient, and the quantities that share its letter {#sec-hp-inbreeding}` runs from `00:538` to `00:589`. (a) The selfing convention $1 - F^{(t)} = (1/2)^t$, "$F^{(t)}$ after $t$ selfings, the filial generation F$_{t+1}$", is at `00:78-89`, inside @sec-hp-cycle. Yet `04:1060-1062` ("the convention of @sec-hp-inbreeding: $F^{(t)}$ after $t$ selfings") and `04c:799-800` ("the halving of heterozygosity per selfing of @sec-hp-inbreeding") send the reader to @sec-hp-inbreeding, and THREAD records these as the 04 and 04c "Takes from". (b) `11b:641-642` says "@sec-hp-inbreeding says the two are not read against each other". @sec-hp-inbreeding does say that $F_{drift}$ is taken on merged hybrid frequencies (`00:573-577`), but the sentence saying that 11b's rates are not read against @eq-hp-drift is at `00:699-703`, in `### Drift and effective size`, and that subsection has no label. The content of 00 agrees with what 04 and 04c take from it (F3 has $F^{(2)}$; 04c's index shifted by one). Only the target is wrong. Owner: **04** and **04c** (retarget to @sec-hp-cycle); **00** (the drift subsection, the most-cited part of the chapter by equation, has no section label for 11b to cite); **11b** (retarget once it has one).

- **00-C3 (L) -- number: "near twice".** `00:583`: $F^{\text{btw}}_{ST}$ is "near twice" $F_{ST}$. 08 gives the ratio exactly as $2 - F^{\text{btw}}_{ST} \in [1, 2]$, equal to 2 only as divergence goes to 0 (`08:185-196`), falling from 1.96 to 1.59 across the cached $F_{BN}$ grid (`08:198`), and 05 reports 1.81 on the teaching-scale pools (THREAD 02 entry). "Near twice" holds only at low divergence. Owner: **00**.

- **00-C4 (L) -- "derives" attributed to 00.** `08:114` ("@sec-hp-cycle derives that opposition for drift in two closed pools") and `11:288-290` ("@sec-hp-cycle derives that under drift alone ... That derivation does not cover selection"). 00 states the result and points to @sec-subdivided for it (`00:335-338`). The derivation is 02's (`02:605-616`). Owner: **08**, **11** (cite @sec-subdivided for the derivation and @sec-hp-cycle for the statement and its scope).

- **00-C5 (L) -- notation: $\pm a_k$ attributed to 00.** `02b:540-543`: "this is the additive effect $a_k$ of @sec-hybrid-programme and @sec-heterosis ..., since the two homozygotes, worth $\pm a_k$ there". 00 names $a_k$ "the additive effect" (`00:124-125`) without fixing its scale. The convention that the homozygotes are worth $\pm a_k$ is 04e's genotypic value $a_k(u + v - 1) + \dots$ (`04e:273-274`). Owner: **02b** (cite where the scale is fixed). Alternatively 00 fixes it where $a_k$ first appears.

- **00-C6 (L) -- assumption label: A5 and neutrality.** The 00 bullet labelled A5 (`00:29-32`) reads "markers neutral and biallelic". 05's A5, which 00 says it restates (`00:18-20`), says that "the statement 'markers are neutral' is not made without that qualification, and it is not true of this chapter's own data in general" (`05:111-115`). It also limits linkage equilibrium to the founding draw (`05:136-140`), which the bullet states without that limit. 00 does qualify neutrality in the next paragraph (`00:37-42`), so no number is affected. The point is that the bullet assigns to A5 a claim A5 explicitly withholds. Owner: **00**.

- **00-C7 (L) -- @tbl-hp-stages, last column, against chapters that place themselves at a stage.** S2's "Where the book treats it" lists @sec-stages only (`00:183`). Meanwhile 04 places its sizing at S2 (`04:23-25`), 05b ties the usefulness criterion to S2 (`05b:1435`), and 04e assigns its within-pool cross literature to S2 (`04e:119-122`). Separately, `04e:1620-1624` calls a design's choice of which 50 lines per pool are fielded (by CDmean) "line selection, stage S3 of @tbl-hp-stages". 00 defines S3 as reducing the DH lines "on what a line shows per se" (`00:195-197`), and CDmean is not a per-se criterion. Owner: **00** (the column); **04e** (the S3 label, or a qualification that the criterion differs).

- **00-C8 (L) -- @tbl-hp-stages restated incompletely.** `08:716-717`: "@tbl-hp-stages assigns S4 to the chapters on the collapse, OCS, combinatorial and advanced selection". The table's S4 row also lists @sec-genomic-prediction (`00:185`). Owner: **08**.

- **00-C9 (L) -- redundancy: the random-subset bias is run three times on the same 625 hybrids.** 00 (`00:286-304`: $n$ = 20, 200 subsets, the formula $(1/n - 1/N)(\bar f_d - \bar f_o)$ checked within 3 s.e.), 03 (@tbl-gd-baseline, `03:711-730`: the candidate-set against random-subset gap) and 06 (@tbl-catalogue-bias, `06:820-850`: $n$ = 60, 400 subsets, the same formula within 4 s.e., with its derivation @eq-catalogue-bias) all run it. 06 owns the derivation and the check. What 00 adds that the others do not is the selected-subset contrast (diversity greedy above the candidate set). 00 already cites @sec-baseline, so this is declared, but the Monte Carlo check of the formula is developed in full twice. Owner: **06** keeps the check; **00** cross-references it for the formula check; 03 already points to @sec-baseline.

- **00-C10 (L) -- a later chapter claims as its own a check 00 already makes.** `01:233-235`: "What this chapter adds is that $F_i$ is numerically the fraction of markers at which $i$ is homozygous, which the chunk below checks". 00 defines the molecular $F_i$ as that fraction (`00:542-543`) and asserts $s_i = (1 + F_i)/2$ with $F_i$ = `rowMeans(X != 0.5)` on all 625 hybrids (`00:550-556`). Owner: **01**.

Checked and consistent (not findings):
- 00 against the preface. The problem statement, the random-subset *mean* as the reference (`index:36-37`), $\mathbf f$ restricted to the coancestry-based metrics (`index:28`), the three departures (`index:56-69` against `00:721-731`), the teaching scale (`index:169-171` against `00:44-46`) and the order of parts (`index:138-146` against `00:742-751`) all agree. `00:755` points to the preface table.
- A1-A4 and A6-A8 as restated at `00:22-35` against `05:54-156`.
- The dominance draw for the GCA example (`00:137-138`, seed 4, `rgamma(m, 2, 4)`) is the one at `05b:15-16`, as `00:130` and `02b:589-590` say.
- The numbers later chapters take from 00 (0.3617 = 0.3281 + 0.0336 in 01, 05, 05b; the @kadoumi2025 values in `11:370-381` and `04f:1036`) agree with the frozen output of 00.
- "$GD_{BS}$ rises in every run of @sec-cycles" (`00:341-342`) agrees with 11b (15 of 15 runs above cycle 0, rendered 11b).
- The S2-ledger sentence (`00:327-331`) agrees with `08:849-855`.
- C7 and C8 (`00:221`) are 11b's C7 (index known) and C8 (no per-se selection, no stages) (`11b:178-188`).
- Every complete-factorial condition attached to $H_o = GD_T + GD_{BS}$ is carried where the identity is reused (`06:228-231`, `04e:1630`, `02:1044-1052`).
- The drift trade-off keeps "two closed pools of equal weight, drift alone" in 08, 11 and 11b.

## Forward promises of 00, checked in the target

@sec-mating-estimation treats estimation (04e:215-); @sec-stages names and measures S1-S4 (08); @sec-baseline derives the subset bias (06:814-); @sec-identity derives $GD_S = H_e$ (06:100); @eq-gd-partition (02:434); @eq-het-wi-hyb in @sec-heterosis-hybrid-identity, @eq-het-split in @sec-heterosis-identity (05b:267-390); @sec-why-not-g, @sec-f-molecular (01); @sec-notation shows that $F_{BN}$ and $F_{ST}$ differ (90:158-174); @sec-era-step4 (DH sampling unit and reading $\Delta F$, 05:1155-); @sec-ns (06:176); @sec-cycles fits rates against a neutral arm (11b, per THREAD and 11b:640-644); @sec-plant-literature reads @kadoumi2025 inside a window that excludes @vanheerwaarden2012 (11:66-74); @sec-era-transposition (05:2110); @sec-collapse (07:79); @sec-heterosis (what divergence buys and when it buys nothing). All kept.

## Status of the THREAD `Owed` items naming chapters downstream of 00 (observed on this pass, for the THREAD update; not findings)

Now settled in the text: `05` Comstock (05:92-95, title only); `10` "candidate pool" (none left); `04e` Comstock (04e:226-228, title and existence only); `04e` `mating_*` wildcard (04e:139-146 lists the three files and the figures); `04g` `n_unc` (04g:597, `format(..., big.mark)`); `11` Kadoumi (11:370-381, with Hamming, NSS, merger, "can only speculate"); `11` "invariant to $F_{ST}$" (gone); `11c` slope and level (11c:125-138); `12` and `92` $F_{ST}$ for the setting (no $F_{ST}$ left in either); `90` link between the two $g^A_i$ rows (90:223, 90:513).

Still open: `04c` Comstock (user); `10b` "candidate pool" (10b:303, 456, 578, 895, 1748, 1804); `04e` restates @eq-hp-gca-sca with its definitions (04e:232-236); `90` "candidate hybrids in the pool" (90:20) and "frozen candidate-pool allele frequency" (90:31); `90` $\Delta F$ row (90:91) still "per-generation rate of inbreeding" only; `90` $p_0^{(0)}$ (90:210); `90` rows for $GD_S$, $\bar e_{ij}$ (own row), S1-S4, $p_{b,k}$, $q_{b,k}$ (rows for $\theta_w$ 90:346, $G_{ST}$ 90:268, $GD_{\text{ref}}$ 90:292 and $\bar y_{ij}$ 90:509 now exist); `92` items (92:344 "hand-extracted", 92:367 "single place"). Also stale in 90: `90:161-164` still says @sec-heterosis, @sec-choosing and @sec-verification write $F_{BN}$ as $F_{ST}$. 05b (40 occurrences of $F_{BN}$), 07 and 92 no longer do (already owed to 90 from the 05b entry). `04f-D1` not re-checked on this pass.

## Inbound `@sec-` count

Each `@sec-` citation resolved to the file that owns its `{#sec-...}`. Self-citations discarded. `index.qmd` and `99-references.qmd` own no section label. No `{#sec-}` defined twice and no broken `@sec-` target. Non-`@sec` labels seen to be unresolved by a plain label search (`@tbl-alphasimr-split-1..5`, `@tbl-alphasimr-paired-1..2` in 04c, `@fig-mating-acc-c` in 04e) are probably sub-table and sub-figure labels generated by Quarto. They were not checked against the render and are outside this chapter.

| Chapter | Inbound | Citing files |
|---|---|---|
| 00-hybrid-programme | 77 | 20 |
| 01-coancestry | 43 | 16 |
| 02-subdivided | 66 | 18 |
| 02b-response | 57 | 16 |
| 05b-heterosis-dominance | 119 | 22 |
| 03-simulating-crosses | 48 | 21 |
| 04-population-sizing | 31 | 13 |
| 04b-backcross-introgression | 17 | 10 |
| 04c-alphasimr-pipeline | 31 | 13 |
| 05-genomic-era | 89 | 23 |
| 06-metric-catalogue | 87 | 24 |
| 07-choosing-metrics | 102 | 21 |
| 08-pipeline-stages | 54 | 17 |
| 08b-genomic-prediction | 41 | 18 |
| 09-optimal-contributions | 82 | 20 |
| 10-combinatorial-selection | 53 | 15 |
| 10b-advanced-selection | 55 | 15 |
| 04e-mating-design | 95 | 18 |
| 04f-sparse-testing | 60 | 12 |
| 04g-joint-allocation | 26 | 11 |
| 11-plant-literature | 19 | 9 |
| 04d-breeding-programme | 29 | 9 |
| 11b-diversity-across-cycles | 64 | 20 |
| 11c-limits | 23 | 10 |
| 12-case-study | 22 | 14 |
| 90-notation | 40 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |

00's 77 come from 01 (15), 05b (10), 02 (6), 02b, 04, 08, 11 (5 each), 90 (4), 04c, 05 (3 each), 03, 04b, 04e, 08b, 11b, index (2 each), 04g, 06, 07, 92 (1 each). Labels of 00 by external citations (any prefix): @sec-hp-cycle and @sec-hybrid-programme lead, then @sec-hp-ibd, @eq-hp-gca-sca, @sec-hp-popgen, @sec-hp-inbreeding, @eq-hp-drift, @eq-hp-gd, @tbl-hp-stages. The population-genetics half now has readers (01, 02, 04, 06). `@sec-hp-not-animal` has 2 (02, 11) and `@sec-hp-reading-map` has 0, which is expected of a navigation section. Low inbound: 91 (0, package reference appendix), 93 (2), 92 (7). No chapter in scope has zero or one.
