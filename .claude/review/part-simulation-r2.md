# Part review, round 2: Simulation (03-simulating-crosses, 04-population-sizing, 04b-backcross-introgression, 04c-alphasimr-pipeline)

## Scope and sources

- **Scope.** Coherence among 03, 04, 04b and 04c; the part against the preface (`book/index.qmd`), 00 and the Foundations part before it (01, 02, 02b, 05b); and against what later chapters and `90-notation.qmd` take from it.
- **Text judged** (working tree, `review-round2`, uncommitted; none of the four is rendered, `docs/` and `book/_freeze/` are stale for all four): 04c md5 `729e0f51` (2508 lines); 03, 04 and 04b as approved at their own closes (THREAD entries, md5 of 03 `b8021dfe`). Line numbers below are those read now.
- **How it was read.** The four `THREAD.md` entries (rewritten at each close; the 04c entry rewritten in this pass from the approved text and the it1-it3 verdicts); the openings, the A1-A8 mapping paragraphs, the closings and the cross-references of 03, 04, 04b and 04c in the source; 90-notation (local-symbol blocks); the lines of later chapters that cite a Simulation label. `@sec-` graph by script over `book/*.qmd` (labels from `{#sec-...}`, self-citations discarded).
- **Not checked.** No rendered output; nothing run from `book/`; no source paper re-read; chapter bodies of 04 and 04b were not re-read line by line (their own verdicts stand); the later chapters 06-12 were read only where they cite the part.
- **Already recorded.** Items that the `Owed` lines of `THREAD.md` already assign to a later chapter, to 90, to `R/` or to the user are referred to in "Already owed", not raised again. The only `Owed` line this part review adds is item (d) of the 90 line of the 04c entry (simulation-C4); the other lines of the 04c entry were written at its close.

IDs restart in round 2; "R1-Cn" is a round-1 finding of `part-simulation.md` (all closed in `part-simulation-verdict.md`).

## Status of the round-1 part findings

| Round-1 ID | State in round 2 |
|---|---|
| R1-C1 (A1-A8 mapping, one sentence per chapter) | Kept: 03:183-186, 04:43-47, 04b:67-87, 04c:2412-2431. Their wording is compared in simulation-C1 and C2 below; 05:19-22 still contradicts it (04c-C7, Owed to 05). |
| R1-C2 (04 and 04b on A2) | Kept (04:25-28, 04b:70-77). |
| R1-C3 ("diversity retained" against "gene diversity") | Kept (04b:54-55 disclaimer). |
| R1-C4 (map first appears in 04, 04b) | Kept (03:201-204); the mirror sentence 08:418-420 is still Owed to 08 (03-C2, **H**, see below). |
| R1-C5, C6 | Kept (04 `k` of the distorter table; 03 finite-pool offset, now cited to 05b). |
| R1-C7 (owed rows) | Round-2 owners are in the `Owed` lines of the four entries; the rows naming 04c (04d:244, 11c:195-198, index, R/13) are the MaCS item below. |

## Findings

- **simulation-C1 (M) -- an A-label used for something the label does not mean (checks 2, 8). Owner: 04c** (prose, one clause).
  - 04c:2414-2415: Step 8 keeps "for the trajectory, A6 (measured against the founders of cycle 0)".
  - A6 is the frozen frequency base `ctx$p0` that anchors $F_{hom}$ and $F_{drift}$ (00:35, 05:141-143; 03:185 reads it the same way: "the frozen base of A6 is the `p0` it stores once in `ctx`"; 11b:173 likewise). 04c computes nothing against a `p0`: its relative loss is (cycle 0 - cycle 4) / cycle 0 of the pools' gene diversity (@tbl-alphasimr-loss), 04c:2289-2290 itself says the frozen founding base "anchors only $F_{hom}$ and $F_{drift}$" of @sec-cycles, and the `stage2_select()` call of Step 8 builds its own `ctx$p0` from the final elite hybrids. A reference to the founding cycle's gene diversity is not A6.
  - Why it matters beyond the clause: the 05 `Owed` item (04c-C7) asks 05 to say that 03 and 04c place themselves against A1-A8; if 05 repeats 04c's gloss the mislabel reaches the chapter that defines the labels. 04, 04b and 03 use A6 correctly (04:47-50 "not used by the simulator", 04b:84-85 "unused", 03:185).

- **simulation-C2 (L) -- four vocabularies for the status of the same assumption (check 2). Owner: 04c, 04, 04b (one word each), or settled once in 05.**
  - A8 (the teaching scale of `_common.R`): 03:184 "meets A8"; 04:45 "departs from ... A8 (own scale)"; 04b:85-87 "not used in the main body"; 04c:2420-2421 "A8 does not apply, the chapter runs its own configuration" (and 04c:2440-2452 says the chapter is not at `book_cfg`). 04 and 04c describe the same state (a configuration of the chapter's own) with "departs" and "does not apply".
  - A7 (no dominance in any diversity metric, 05:145-148): 03:184 "meets"; 04:46-47 "not used (no ... dominance in the simulator)"; 04b:82-84 "used only in @sec-bc-connects"; 04c:2418-2421 "departs from A7 only in the trait" while the same sentence says the metrics have none (the chapter's one $d$-weighted statistic aside). 03 and 04 describe the same situation (additive trait, dominance-free metrics) as "meets" and "not used"; 04c uses "departs" for a trait property that A7 as worded does not constrain.
  - No number is affected; the labels are used as shorthand and each chapter's own sentence says what it means. Listed because 05:19-22 will have to describe the four in one sentence (Owed to 05).

- **simulation-C3 (L) -- a relaxation of 03's assumptions is not listed where 04c lists what it adds (check 8). Owner: 04c** (one clause).
  - 03:221-224 lists as the generator's third assumption "additive traits, effects at every marker, known without error" and its callout (03:647-675) the optimum on known values; 03:204-205 and 03:223-224 promise that @sec-alphasimr adds dominance (and outbred founders and several generations), and that prediction error is @sec-genomic-prediction's.
  - 04c:2391-2400 ("What is more realistic here") lists recombination, directional dominance, outbred founders and multi-generation selection with a control. It does not list that the index of Step 8 and of the `stage2_select()` call is built on single-plot phenotypes with error (04c:1387, 1933, 2316), not on known effects. The fact appears elsewhere (04c:1383-1395 and 2429-2431 as "still simplified: one phenotyping environment"), so nothing is hidden, but the section titled "what this adds over @sec-simulating-crosses" omits the one relaxation that bears on 03's callout (the claim that no selection on estimated values beats the optimum on known values).

- **simulation-C4 (L) -- one quantity, three symbols between 05b and 04c (check 1). Owner: 90** (`Owed` line added to the 04c entry).
  - 04c:731-737: the factorial mean of the F1 heterosis is $\bar H$ (@eq-alphasimr-hbar), "the $\mu$ of @sec-notation, renamed because $\mu_0$ is the intercept"; 90:662 repeats it ("the $\mu$ of the heterosis table").
  - The same quantity (mean of $H$ over the complete factorial, = `heterosis_expected()`) is $\mathbb E[H]$ in @eq-het-expected (05b:283), $\mu$ in the GCA/SCA decomposition, and $\bar H$ in 05b:1278 (`mu_vs_mean`, $|\mu - \bar H|$). 04c states the equality in words ("the identity of @sec-heterosis"). One of the three is the book's symbol; 90 should say which and list the others as its names, or 04c should write $\mathbb E[H]$.

- **simulation-C5 (L) -- later chapters named as definitions without saying they are later (check 7). Owner: 04b** (cosmetic).
  - 04:1433-1441 and 04:1498 say "the later chapters" when the bridge uses $\alpha$ and the $N_s$ of @sec-baseline and @sec-ns. 04b:79, 1392, 1516-1522 and 1565 cite @sec-ocs, @sec-combinatorial, @sec-choosing, @sec-baseline and @sec-stages for what they "define" (04b:1516 "@sec-ocs defines $\alpha$ for sets of hybrids") with no marker that the reader has not reached them. $\alpha$ itself is introduced earlier (index item 4, 02:13 and 02:1413), so nothing is needed to follow the argument; the pointers are for the definition and the untested `max_use` recommendation. 04c does say where its pointers lead ("here they are used only as outputs", 04c:2380-2382).

- **simulation-C6 (L, structural) -- 04b has no inbound dependence from the argument chapters (check 5). Owner: 07 / 10 (reverse pointer, already owed), recorded here for the count.**
  - Raw inbound to `sec-backcross` and `sec-bc-running`: 18 from 10 files (table below). Of the 18, 8 come from the other three chapters of the part, 5 from the preface and appendices, and 5 from `00:877`, `05:18`/`05:21` (scope statements of the A1-A8 list), `11b:159` (linkage "modelled in") and `11b:865` ("not what @sec-backcross simulates"). Only `index:135` and `11b:865` rely on a result of 04b (the near-copy ratio; the injection comparison). None of 06, 07, 09, 10, 10b, 12 cites 04b although 04b:1392-1568 states what they do with converted lines (the $\alpha$ budget charges near-copies; `max_use` and the `upper` cap are the candidates for capping them).
  - Not a chapter without a job (04b answers the sizing question 04 leaves, and states the near-copy consequence for the preface's item 5), but the chain from 04b into the Optimisation part is one-directional. The reverse pointer is already Owed (`10` still owes its side of `max_use`, 09 entry; 04b entry, items for `06` / `09` and `11`); no new `Owed` line is needed.

## H findings owned by a later chapter (for the verdict)

None of the six findings above is H, and no H is open in 03, 04, 04b or 04c. Two H items recorded in the entries are still owned by later chapters; they are not failures of this part, but they are false statements about it:

| ID | Owner | Locator | What is false |
|---|---|---|---|
| 03-C2 (H) | `08` | 08:418-420 | "the simulations of @sec-sizing and @sec-simulating-crosses carry genetic maps": 03 has none (03:201-204); true of 04 (and of 04b and the AlphaSimR cycles of 04c). Live at the time of this review. |
| 03-C3 (H) | `12` | 12:478-480 | "The reported `index` of a plan here should be read as an upper bound on what it would deliver in this one cycle": 03's callout limits the statement to the optimum on known values (03:647-675); a heuristic selection is not a bound. Live. |

Medium items owned by later chapters or the user and still open: 04c-C7 (05:19-22, **M**, now also about 04 and 04b's own labels), 04c-C10 (MaCS wording in 04d, 11c, index and `CLAUDE.md`, **M**, user decision for CLAUDE.md). The part can close on its own text; whether it closes before 05, 08 and 12 are reviewed is the verdict's decision, since these three statements contradict the part and are the first things a reader of 05, 08 or 12 will meet.

## Already owed, referred to only (see THREAD.md)

- **03:** 03-C2 -> 08 (H); 03-C3 -> 12 (H); 03-C8 -> 05; 03-C14 -> 07; 03-E16 -> 07, 04f, 04g; 03-C6 follower -> 08b; 03-C13 -> 10b; 03-D17 follower -> 11b; 03-M20 -> 02b, 90; 03-E12 -> 90; 03-R15 -> 91; Typst `\;`/`\!` (03-E17) -> render batch.
- **04:** 04-C3 -> 05; 90 rows ($N_{95}$ ceiling, local symbols $d$, $r$, $g$, $H$, $P$, $n_{rep}$); 08:418-419; Falque 2009 evidence-level note -> 04 (L); tracked `" N"` duplicates and Typst widths -> render batch.
- **04b:** 90-C6 ($d$, $q$, $r$, $P$, $n_{rep}$, SA3/SA4/SA7 codes); 05 (A2/A3/A5 wording); 92:310; 11-plant-literature:542; `R/08_mabc.R` and `run_mabc.R` roxygen/report text never run (test, install and driver `--test` before the batch); 04b-M18, M19 open non-blocking.
- **04c:** every item of the rewritten 04c entry: 05 (C7), 04d / 11c / index / `CLAUDE.md` (C10, MaCS), 90 (C14, E3, C13, $\bar H$), 09 (heading id), 11b:642, 04e:67 (heading quote), M13/M17/E4 open non-blocking, tracked duplicates (user decision), the five render-batch items, Comstock (user pending), `R/13:114`.
- **Cross-chapter, MaCS (C10):** `R/13_alphasimr_bridge.R:51-70` now records "first MaCS call of a process differs from later calls with the same seed; later same-seed calls repeat each other within a process in most processes; founders differ across processes" (measured outside the package). The chapter's own Step 1 pair (`ma` against `mb`) is that first-against-later comparison, which is why `same_twice` is expected FALSE in most renders and says nothing on a rate (it1-audit R7). 04c states one pair and no rate, and is true under either reading; `04d:244`, `04d:420-422`, `11c:193-205`, `11c:807-811`, `index:241-242` and `CLAUDE.md` state the rate form. Reconcile all or none.

## Checked and consistent (not findings)

- **Order and transitions.** 03 follows Foundations (03:19-30: 02b and 05b drew data from the generators without deriving them); 04 follows 03 ("inbred by fiat", 04:22-28, 03:201-212); 04b follows 04 as the other half of the sizing question and keeps 04's promise of 04:40 (04b:53-65, 67-87); 04c returns to 03's contract and says 04 and 04b are not prerequisites (04c:56-65), true (neither cites AlphaSimR). 04c closes the part and hands to @sec-genomic-era (04c:2499-2501); 05:14-22 says what it takes from the part.
- **Promises kept in the part.** 03:204 and 03:223 (@sec-alphasimr relaxes the generator: Steps 2, 8); 04:40 (donor introgression on its own terms: 04b); 04:1544-1551 (@sec-stages does not vary plants per cross; @sec-limits asks a different question) and 11c:828-836; 04b's keep-true pointers to 04c (04c:56, 2412, 2452) true; 04c:2432 "@sec-programme adds a genotype-by-environment term" kept by 04d:144-155; 04c:466 "this book does not measure" the marker-QTL gap, matching 05:128-133 and 08b:57-60.
- **Numbers.** 0.3617, 0.3281, 0.0336 (03, shared with 00, 01, 02, 05b) are printed from computed objects; 04b's quotations of 04 (junction deficit 4.2% / 2.2% at 2 / 1 cM, -3.8% to -6.4% in the grid, $H = 0.125$ at F4, the $k = 5$ understatement 186 against 270) are in prose that points to 04 or are computed; 04c quotes no hard-coded result of another chapter (Step 8 constants are read from `rrs_cfg`; the one literal pair in a caption, "meanDD = 0.4, varDD = 0.1", equals `rrs_config`). 03's baseline gap (0.681 %) and 06's (0.680 %) are the same example with different Monte Carlo subsets and both say so (round 1; both must stay true).
- **A5, A2, A3, A4, A1 across the four.** A5: 03 meets it; 04 departs (linked markers, SA4); 04b drops it in the main body and restores it in the last section; 04c relaxes the linkage-equilibrium half and keeps the marker = causal-set collapse as 05 states it. A2: 03 inbred by fiat; 04 uses it for the parents, F4 panel not yet A2's product; 04b holds of the recurrent parent and of DH-fixed lines; 04c outbred founders, DH lines inbred. A3: 03 and 04 not used or met only within a pool; 04b not met (donor outside the pool); 04c kept (recycling within pool). A1, A4: unused in 03/04/04b by construction, kept in 04c. No two chapters contradict each other on these.
- **Assumption carry-over.** 04b:1400-1404 declares its conversion-cost model (inbred 0/1 lines, independent markers, A5 restored) and does not use 04's distortion configuration (04b:1307-1310 says the BC3F2 binomial was checked against a distortion-free simulation only, consistent with 04's finding that distortion moves recovery). 04c Step 8 states that 05b's conditions for reading $GD_{BS}$ as divergence of expected heterosis (flat $d$, inbred parents, complete factorial, equal weights) are not met in its generator (04c:2385-2389). 03's callout (known effects) is relaxed in 04c Steps 6-8 (see simulation-C3).
- **Names.** "candidate set" for the hybrid set (no "candidate pool" left in 03, 04, 04b, 04c); "dominance effect" for $d_k$ (04c:406, 05b); "stage-1 contract" with `fL` named (04c:79, 2333); "diversity retained" for 04's $D$ with the disclaimer in 04b; "pooled drag ceiling" for 04b's criterion. The control of 04c ("paired no-selection control", random elites) is not the neutral arm of 11b nor the random-elite arm of 11c; 04c says so (04c:2285-2298) and 11b:697-700 agrees.
- **Cross-reference graph.** No broken `@sec-` target in the book (script: every `@sec-` resolves to one owner; no duplicated `{#sec-...}` id); the new ids of the part (`sec-response-weights` in 02b, `sec-alphasimr-testers`, `sec-alphasimr-trajectory` in 04c) are defined once. 04c's quoted heading "How many testers, how many locations" (04c:1123) is still quoted by 04e:67.

## Redundancy

| Material | Owner | Restatements | Verdict |
|---|---|---|---|
| Recovery of a homozygote at $k$ loci, $N_{95}(k)$ | 04 (@eq-sizing-n95) | 04b:1011-1014 (for the BC3F2 event) | 04b says 04 owns the derivation; cross-referenced. No finding. |
| Haldane map function and junction deficit | 04 (SA4, @sec-sizing-verify) | 04b:196-217 (page-level citation, the same eq. 3 p. 304; deficit cited from 04) | Cross-referenced. |
| Baseline gap of a random subset | 06 (@eq-catalogue-bias, @sec-baseline) | 03:962-1038 (own 400 subsets, 0.681 %) | Kept deliberately in round 1; 03 points to 06; decide at 06's review whether 03's table can be reduced to a pointer. |
| Smith-Hazel, restricted index, equal weights | 02b (@tbl-response-smith-hazel) | 04c Step 7 (04c:1398-1482) | 04c declares what it adds (realised covariance pair, numerical optimum); open as 04c-M13, non-blocking. |
| Founder reproducibility statement | 04c (callout 04c:239-280) | 04c:1542-1546, 2453-2456, ten captions (`founder_note`) | Repeated within 04c by design; 04c-M13. |
| Heterosis algebra ($H_{ij}$, $\bar H$, GCA terms) | 05b | 04c Steps 4 and 6 | 04c checks 05b's identities by AlphaSimR and says so; no re-derivation. |

## Inbound `@sec-` count

Every `@sec-` occurrence from a file other than the one that owns the target, appendices and index included; count per chapter, then the four chapters of the part split by origin. Zero or one inbound: none.

| Chapter | Raw inbound | Files | Part siblings | Preface and appendices | Other chapters (files) |
|---|---|---|---|---|---|
| 03-simulating-crosses | 48 | 21 | 8 (04: 2, 04c: 6) | 6 (90: 2, 91: 2, 92: 1, index: 1) | 34 (15) |
| 04-population-sizing | 36 | 13 | 19 (03: 2, 04b: 14, 04c: 3) | 8 (90: 4, 91: 1, 92: 2, index: 1) | 9 (6) |
| 04b-backcross-introgression | 18 | 10 | 8 (03: 2, 04: 3, 04c: 3) | 5 (90: 1, 91: 1, 92: 1, index: 2) | 5 (3: 00 1, 05 2, 11b 2) |
| 04c-alphasimr-pipeline | 36 | 13 | 3 (03: 3) | 6 (90: 1, 92: 1, index: 4) | 27 (9: 04d 9, 11c 4, 02b 3, 05b 3, 00 2, 05 2, 11b 2, 04e 1, 04f 1) |

By target: 03 `sec-simulating-crosses` 45, `sec-ctx-built` 1, `sec-sim-lines` 1, `sec-sim-assumptions` 1 (the other inner ids are cited from 03 only); 04 `sec-sizing` 34, `sec-sizing-verify` 2; 04b `sec-backcross` 16, `sec-bc-running` 2; 04c `sec-alphasimr` 36 (`sec-alphasimr-testers` and `sec-alphasimr-trajectory`: self only). Broken targets in the book: none. (Counts differ from the round-1 table, 39 / 29 / 12 / 26, because the book has grown and 03 and 04c now cite one another's sections more; the 04c count in the `THREAD.md` entry is updated.)

All other chapters, same script (raw inbound / files): 00 110 / 20; 01 44 / 16; 02 74 / 18; 02b 60 / 16; 04d 31 / 9; 04e 96 / 18; 04f 60 / 12; 04g 26 / 11; 05 95 / 23; 05b 123 / 22; 06 93 / 24; 07 103 / 21; 08 58 / 19; 08b 43 / 19; 09 86 / 21; 10 55 / 15; 10b 55 / 15; 11 19 / 9; 11b 64 / 20; 11c 23 / 10; 12 23 / 15; 90 43 / 12; 91 0; 92 7 / 7; 93 5 / 2.

## Render batch (for the verdict; nothing rendered in this review)

- 03, 04, 04b and 04c all re-execute at the batch: 03 and 04b (live seeded chunks, about 104 s for 04b), 04 (about 40 s, two freeze entries), 04c (every `runMacs2()` founder set redrawn, so `quant-advice` re-checks the hand-written qualitative claims of Step 8 against the new render), plus 02b (one id token) and any chapter whose source changes after this report. The five items of the 04c entry are the render-batch checklist of that chapter; the 03, 04 and 04b entries carry theirs (`book/downloads/*.R` regenerated, Typst items, widths of 04's tables and figure, 04b's two static figures never measured at 6.5 in, `R/08_mabc.R` tests not run after the roxygen edit).
- Tracked `" N"` duplicates: 04 (about 17 files), 04b (13), 04c (5 plus 14 review files) and others; `git rm` is the user's decision (CLAUDE.md sweep).

## Recommendation

Fixes before the part closes, in order of cost: simulation-C1 (one clause in 04c, M); the rest are L and may travel with the render batch. If the verdict wants the part to close without touching an approved chapter, C1 can instead be recorded as an `Owed` line against 05 (to avoid repeating the gloss) and fixed at the 04c re-execution, which the render forces in any case.
