# Part review, round 2: Introduction (00-hybrid-programme)

## Scope and sources

- **Scope.** This review covers the part as the opening of the book: chapter 00 against the preface (`book/index.qmd`) that precedes it, and against what later chapters take from it.
- **Text judged.** The approved round-2 `book/00-hybrid-programme.qmd` (it3-verdict APPROVED). `book/index.qmd`, `book/90-notation.qmd` and every later chapter that cites a 00 label, as they stand in the working tree on `review-round2` (main checkout, uncommitted).
- **Not checked.** A full render was running in parallel, so no rendered output was checked; `docs/` is stale for 00 until it finishes.
- **Already recorded.** The chapter findings 00-C1..C10, the it2 follow-ons and 00-E3 are recorded as `Owed` lines in the 00 entry of `.claude/review/THREAD.md`. They are referred to here, not repeated.

## Status of the round-1 part findings (`part-introduction.md`)

| ID | Round-1 owner | Status in round 2 |
|---|---|---|
| introduction-C1 (H) | index | Settled. `index:76-83` now promises a printed deviation only "where a chapter reports one". 00 keeps it: the GCA row-effect error is $3.7 \times 10^{-13}$ (00:186-188), $F_{(ab)}$ deviation "exactly 0" (00:670-671), and the three Monte Carlo checks give estimate, s.e. and expectation (00:366-371, 00:611-617, 00:816-823). The freeze caveat (part-M1) stays as a `Not a chapter` Owed line. |
| introduction-C2, C3 | 01 | Settled in round 1 (01 entry). |
| introduction-C4 | 00, 05b | Settled. 00:222-225 now says that not every chapter of the last column uses the stage names; 05b's pointers were settled in round 1. |
| introduction-C5 | index | Residual: `index:30` writes plain $G$. Already Owed (`Not a chapter (index)`). |
| introduction-C6 | index | Settled: "carries on average" (`index:24`) and "the mean over random subsets" (`index:36`). |
| introduction-C7 | index | Settled: "The coancestry-based diversity metrics are computed on ... $\mathbf f$" (`index:28`). |
| introduction-C8 | index | Settled: "builds the theory first (the second half of the Introduction, then Foundations)" (`index:71-72`). |
| introduction-C9 | 00 | Settled. The reading map points to the preface table (00:884), and the departures are declared as restated (00:847-848). |
| introduction-C10 | index | Settled in the preface: "The teaching scale of the live examples (assumption A8 ...)" (`index:169`). "book scale" in later chapters is left to their own reviews. |

## Findings

- **introduction-C1 (H) -- assumption (check 8): the later-cycle reason for the budget, stated without the recycling rule that 00 makes decisive.** Owner: **index**.
  - What the preface says: `index:127-131`, chain item 7, "The budget is worth paying because of what it leaves for later cycles, which is a claim about trajectories and is checked as one (@sec-cycles ...)".
  - What round 2 of 00 establishes: the S4-to-next-cycle link holds only under one recycling rule (00:267-280). Under the rule of `run_cycles()` (the parents of the selected hybrids found the next pools in proportion to use), the S4 choice under $\alpha_{\max}$ acts on the next cycle's within-pool diversity. Under testcross-merit recycling, "no S4 choice founds a later pool, and the budget $\alpha_{\max}$ at S4 bounds the diversity of the hybrid set alone" (00:279-280).
  - Why the two conflict: testcross-merit recycling is the rule of 00's own description of the programme (00:249-251, "the lines that prove themselves in cross"), of the tester-based scheme it attributes to @kadoumi2025 (00:257-262), and of the @sec-alphasimr loop (00:276-278). Under that rule the preface's reason for paying the budget does not hold. @sec-cycles checks the claim under the `run_cycles()` rule only (11b:75, fig-cap: "The usage weights are the only channel between the two pools").
  - What the preface must do: state the condition (the recycling rule) under which item 7 holds. No chapter needs to change.

- **introduction-C2 (L) -- assumption (check 8): the drift trade-off loses its conditions in the preface.** Owner: **index**.
  - What the preface says: `index:93-94`, chain item 2, "under drift alone the first rises while the second falls".
  - Where the conditions are attached: 00:399-402 and the derivation at 02:605-616 attach "two closed pools of equal weight".
  - Why closedness matters: it is the condition the book's own empirical case violates. NSS absorbed Iodent and Lancaster and "was not a closed pool" (00:431-434).
  - What is unaffected: the drift-only scope ("an argument that does not cover selection") is kept.

- **introduction-C3 (L) -- number (check 3): a figure the book computes nowhere.** Owner: **index**.
  - What the preface says: `index:37-39`, "Comparing a selected set of 100 against a candidate set of 2500 ... the sampling effect alone can look like a loss of half a percent."
  - What the book computes: no chapter computes the bias at $n_{sel} = 100$, $N = 2500$. 00 computes it at 20 of 625 (candidates 0.3281, random mean 0.3209, a loss of about 2.2 %, 00:366-371), and @tbl-catalogue-bias at 60 of 625.
  - Whether the figure is plausible: the formula of 00:336 with the teaching-scale $\bar f_d - \bar f_o$ (0.8192 - 0.6717, @tbl-f-summary of 01) gives about 0.43 %. The figure is plausible, but it depends on the panel.
  - What the preface must do: either label it as an illustration of the formula on teaching-scale coancestries, or point to where it is computed.

- **introduction-C4 (M) -- number (check 3): the Kadoumi values 00 corrected are still printed the old way in 11.** Owner: **11** (Owed line added).
  - What 00 now says: 00:421-426 (after 00-M12) gives SS $H_e$ as 0.278 in era 0, 0.281 in era 4, and between 0.272 and 0.290 over the five eras (Table 2 of the source). It states that the "20.76 %" rise of the MAF < 0.05 share is either relative (a start near 18.5 %) or in points (near 1.5 %).
  - What 11 says: `11:371-374` writes "$H_e$ of SS remained stable (0.278 to 0.281)", which reads as the range 00 refutes, and it quotes "20.76 %" without the ambiguity.
  - The book therefore prints the same source two ways. The $F_{ST}$ naming in the same paragraph is a separate item, already Owed (it2-verdict: 11:370, 393, 396).

- **introduction-C5 (L) -- name (check 2): "candidate pool" for the hybrid set, in chapters not covered by the existing Owed lines.** Owners: **08b**, **11b**, **12** (Owed line added).
  - Where it occurs: `08b:1146` ("the result is a candidate pool of 250 hybrids"), `11b:368` ("the genic variance of the candidate pool of each cycle") and `12:171` (tbl-cap, "the candidate pool's rare alleles").
  - What 00 writes: "candidate set" for the $N$ hybrids (00:332, 00:341, 00:449), the term settled in 03, 04, 05, 05b, 07, 09 and 10 (00-C13). In a two-pool programme "pool" means a heterotic pool.
  - What is already owed: the 10b and 90 occurrences.
  - What is not a finding: `90:667` ("candidate pool-A lines") means lines of pool A.

## Already owed, not repeated here (00 entry of THREAD.md)

- 00-C1 / 00-E3: GCA frequency $\bar v_k$ against $p_{Bk}$. Owners 04e (04e:259-282), 05b (05b:975-977), 02b (02b:584-586, "opposite pool's"), 90 (90:219, 90:223).
- 00-C2: @sec-hp-inbreeding cited for text in @sec-hp-cycle or @sec-hp-drift. Owners 04 (04:1061), 04c (04c:800), 11b (11b:642).
- 00-C4: "@sec-hp-cycle derives". Owners 08 (08:114) and 11 (11:289).
- 00-C5: confirm only. Owner 02b (02b:540-543).
- 00-C7: CDmean choice called S3. Owner 04e (04e:1623).
- 00-C8: S4 row restated without @sec-genomic-prediction. Owner 08 (08:716-717).
- 00-C10: 01 claims as its own a check 00 makes. Owner 01 (01:233-236).
- Kadoumi's W&C index written $F_{ST}$. Owners 08 (08:310-311), 11 (11:370, 393, 396), 04f (04f:1036).
- `index:30` plain $G$; `index:109-110` bare $\theta$; the `index:76-83` freeze caveat.

## Checked and consistent (not findings)

- **Transitions.** 00's opening says why it follows the preface (00:8-16), and the preface sends new readers to 00 (`index:148-149`). 01's opening says why it follows 00 (settled in round 1).
- **The problem statement.** $n_{sel}$ of $N$, $\alpha_{\max}$, and the reference as the *mean* of random subsets of the same size are the same at `index:20-24`, `index:36-40` and 00:238-239, 00:375-378.
- **The three departures.** `index:56-69` and 00:850-860 agree; 00 declares them restated (00:847-848).
- **Item 4 and the partition.** Chain item 4 ($GD_T$ = within-pool plus between-pool term with inbred parents, `index:108-114`) agrees with 00:484-489 ($GD_{WI} = 0$).
- **Item 1 and heterosis.** Chain item 1 (between-pool diversity pays only on loci with dominance) agrees with 00:73-82.
- **The part table.** The preface's Introduction row (`index:140`) and 00's two halves agree, and the part order agrees between `index:138-146`, the reading map (00:871-880) and `_quarto.yml`.
- **Teaching scale.** 25 + 25 lines, 2000 markers and 625 hybrids are the same at `index:169-170` and 00:46-51.
- **What later chapters take from 00 (spot-checked):**
  - 01 takes 0.3617 and $F_{(ab)} = f^L_{ab}$ (01:373 cites @sec-hp-inbreeding correctly);
  - 02:411 and 08:154 take the $F_{ST}$ / $F^{\text{btw}}_{ST}$ distinction, which 00:694-703 now states with the exact ratio. No "near twice" is left anywhere in `book/`;
  - 05 A5 (05:109-140) matches 00's restated A5 (00:29-34);
  - 05b:1579 cites @sec-hp-inbreeding for the two lenses, which are at 00:682-693;
  - 08:310 and 11:386 cite @sec-hp-cycle for the Kadoumi numbers, which are in that section (00:411-440);
  - the 90 $F_{hom}$ row ($1 - \overline{H_t/H_0}$) matches 00's per-marker description (00:685-689).
- **Assumptions reused.** No 00 assumption is reused where it fails. A2 is restated wherever $GD_{WI} = 0$ or $F_{(ab)} = f^L_{ab}$ is used (01, 02:1046-1049). The complete-factorial condition travels with $H_o = GD_T + GD_{BS}$ (06, 04e, 02, per it1-continuity).
- **Cross-reference targets.** No broken `@sec-` target in the book, and no `{#sec-}` defined twice.

## Inbound `@sec-` count

Method: each `@sec-` citation is resolved to the file that owns its `{#sec-...}`, and self-citations are discarded. The chapters are the `_quarto.yml` chapters plus the appendices; `index.qmd` and `99-references.qmd` own no section label.

| Chapter | Inbound | Citing files |
|---|---|---|
| 00-hybrid-programme | 77 | 20 |
| 01-coancestry | 43 | 16 |
| 02-subdivided | 66 | 18 |
| 02b-response | 57 | 16 |
| 05b-heterosis-dominance | 120 | 22 |
| 03-simulating-crosses | 48 | 21 |
| 04-population-sizing | 32 | 13 |
| 04b-backcross-introgression | 17 | 10 |
| 04c-alphasimr-pipeline | 32 | 13 |
| 05-genomic-era | 89 | 23 |
| 06-metric-catalogue | 87 | 24 |
| 07-choosing-metrics | 102 | 21 |
| 08-pipeline-stages | 55 | 17 |
| 08b-genomic-prediction | 41 | 18 |
| 09-optimal-contributions | 82 | 20 |
| 10-combinatorial-selection | 53 | 15 |
| 10b-advanced-selection | 55 | 15 |
| 04e-mating-design | 96 | 18 |
| 04f-sparse-testing | 60 | 12 |
| 04g-joint-allocation | 26 | 11 |
| 11-plant-literature | 19 | 9 |
| 04d-breeding-programme | 29 | 9 |
| 11b-diversity-across-cycles | 65 | 20 |
| 11c-limits | 23 | 10 |
| 12-case-study | 22 | 14 |
| 90-notation | 40 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |

**Who cites 00.** 00's 77 inbound citations come from 01 (15), 05b (10), 02 (6), 02b, 04, 08 and 11 (5 each), 90 (4), 04c and 05 (3 each), index, 03, 04b, 08b, 04e and 11b (2 each), and 06, 07, 04g and 92 (1 each).

**Which of 00's sections are cited:**
- @sec-hybrid-programme 25;
- @sec-hp-cycle 16;
- @sec-hp-popgen 14;
- @sec-hp-inbreeding 11, of which three belong elsewhere (00-C2);
- @sec-hp-ibd 9;
- @sec-hp-not-animal 2;
- @sec-hp-drift 0: the label is new, and 11b:642 is owed the retarget;
- @sec-hp-reading-map 0, as expected of a navigation section.

**Low inbound counts.** No chapter has zero or one, except the appendix 91-package (0, the package reference). 93 has 5 and 92 has 7; no owner change follows.

## Severity summary

| ID | Severity | Owner |
|---|---|---|
| introduction-C1 | H | index |
| introduction-C2 | L | index |
| introduction-C3 | L | index |
| introduction-C4 | M | 11 |
| introduction-C5 | L | 08b, 11b, 12 |

The part closes only once introduction-C1 is fixed in `index.qmd` and a `quant-advice` verdict on that change is APPROVED. C2 and C3 are in the same file and can be fixed in the same edit. C4 and C5 are owned by later chapters and are recorded as `Owed` in the 00 entry of `THREAD.md`.
