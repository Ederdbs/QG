# Part close, round 2: "Metrics and prediction"

Scope: the five chapters `_quarto.yml` lists in this part, in order: `05-genomic-era`, `06-metric-catalogue`, `07-choosing-metrics`, `08-pipeline-stages`, `08b-genomic-prediction` (05 is in the part; the task named four, 05 was read as well). All APPROVED in STATUS-r2.md. Read-only on the book; THREAD.md not touched. Line numbers are of the working tree on 2026-12-15.

Checks run: 1 notation, 2 names, 3 numbers, 4 redundancy, 5 reference graph, 6 transitions and promises, 7 part structure, 8 assumptions across chapters. Every `@sec/@tbl/@fig/@eq` of the five chapters resolves to a label (none broken; a global scan finds only subfloat labels of 04c/04e, outside the part).

## Verdict

**1 blocking finding (H): part-metrics-C1.** Everything else is M or L and owned by a named chapter. Inside the part, every Owed item between two of its chapters is settled (06->07, 07->08, 08->08b, 05->08b rank, 05->06 production scale; see the table at the end). The three pointers the task named are clean: the Trap 3 band wording, the 08b rank numbers and "candidate pool" vs "candidate set" (section "Checked and consistent").

## Findings

### part-metrics-C1 (H, BLOCKING) -- `N_e` in 08's ledger prose is a second quantity under the symbol that means 1/(2 DeltaF)
- 08-pipeline-stages.qmd:886 reads the ledger's `Ne` column as $N_{e,\text{par}}$ ("read as this quantity"). The prose and the table then write plain `$N_e$`: 08:1029 ("merit, $N_e$ and marker alleles retained"), 08:1054 ("$N_e$ differs by ..."), 08:1066 ("For $N_e$ and for alleles retained ..."), table row label 08:1039 "`Ne` (set unrecorded)".
- 90-notation.qmd:77, 92 reserve $N_e$ for the rate-based effective size $1/(2\Delta F)$; 05-genomic-era.qmd:198 (@eq-era-rate) defines it; 06-metric-catalogue.qmd:229-234 separates it from $N_s$ and $\theta$; 07-choosing-metrics.qmd:1141 says "Do not report a rate-based $N_e$ under active management". Read with those, 08:1054 reports exactly the quantity 07 says not to report, as a paired result of a managed (`UC + div`) arm.
- Same quantity, two symbols ($N_e$ vs $N_{e,\text{par}}$) and one symbol, two quantities.
- Owner: **08** (three prose tokens, one table label, plus say once that `Ne` is $N_{e,\text{par}}$ by inference; 90 already records the inference for `alleles`, not for `Ne`).

### part-metrics-C2 (M) -- the hand-off of 08b drops `fL`, which the route 07 recommends needs
- 08b-genomic-prediction.qmd:1456-1459 and the chunk at :1464-1472: `stage1_build(cand_X, cand_ped, traits_G)` with no `fL`; "$\theta_A, \theta_B, \theta_{AB}$ are not available". 08b says nothing of what else goes with `fL`.
- 07-choosing-metrics.qmd:1086-1100 ("compute it by the line route, never by scanning genotypes") and the drop-in code (:1255-1320, `sel_de_fast()`) need `ctx$fL` (R/04_fast_metrics.R:87, 108; R/12_search.R:300). On the object 08b builds, the recommended optimiser route cannot run; only the $N \times N$ hybrid-matrix route does (N = 250, cheap).
- Assumption stated in 07 (line route, `fL`) not carried into 08b's hand-off, although 08b holds the line genotypes (it computes `ctx$fL` upstream).
- Owner: **08b** (pass `fL`, or one sentence saying the 07 route needs it and is not exercised).

### part-metrics-C3 (M) -- unmarked forward dependencies in 05, 06 and 08; 07 and 08b mark them
- 07 uses "(later)" 10 times, 08b "a later chapter" 4 times (e.g. 07:74, 167, 664, 1068, 1184, 1211, 1226, 1242; 08b:523, 1486, 1515, 1600). 05, 06 and 08 use none, and make claims that depend on later chapters:
  - 05-genomic-era.qmd:299-301 (`sel_greedy()`, `w = 0` "as defined in @sec-combinatorial"); :1035, :2127, :2460 (@sec-case-study reports); :1245, :1580, :1598-1601, :2109-2111 (what @sec-cycles shows: the 0.999 threshold does not separate the arms, caps of 6 and 3 not repaid by cycle 15; both are true of 11b:692-697, 840-843 today, so the exposure is to future edits of 11b, not a present error); :2345 (@sec-ocs).
  - 06-metric-catalogue.qmd:555-559 (what @sec-cycles plots and reads), :1099-1101 (@sec-ocs finds no sharp knee, @sec-combinatorial "gives the recipe"; both true of 09:487 and 09:88 now).
  - 08-pipeline-stages.qmd:324-339 (@sec-cycles logs 17 columns; true: R/14_cycles.R:136-152 has 17), :864 (@sec-genomic-prediction is the next chapter, not marked, acceptable), :57 (@sec-verification).
- Check 7: nothing here is false, but the reader cannot tell a result they have from one they will get. Owners: **05, 06, 08** (add "later" where a sentence states a result of a later chapter); 05:1598-1601 and 05:2109-2111 are the two that restate a number-bearing result.

### part-metrics-C4 (M) -- 08 cites a section of 05b by its title, because the section has no id
- 08-pipeline-stages.qmd:288 `(@sec-heterosis, "Reading the S1 panel": ...)`; the target is 05b-heterosis-dominance.qmd:1166 `## Reading the S1 panel`, no `{#sec-...}`. Owed since the 08 entry (08-M14); still open.
- Owner: **05b** (give the heading an id), then **08** (cite it). A rename of that heading silently breaks the pointer.

### part-metrics-C5 (M) -- 09 still promises what 08b disclaims
- 09-optimal-contributions.qmd:25-27: "@sec-genomic-prediction shows how a real programme obtains a `traits` matrix to hand to `stage1_build()` and what accuracy to expect".
- 08b-genomic-prediction.qmd:1478-1483 (one trait only; multi-trait fit not run), :1517-1518 ("the CV0 of this chapter is not a forecast for a real programme"), :1592-1595. 08b hands over one column and says its accuracies are not what to expect.
- A broken promise, H-class for 09's own close; not blocking this part because 09 is pending in round 2. Owner: **09** (reword to "one trait" and to what accuracy depends on). Same item as THREAD 08b Owed (09:25-27).

### part-metrics-C6 (M) -- Owed rows and notes in 90 that the part's chapters depend on, still open
All owned by **90** (pending in round 2); none changes a number. Listed so the part does not close with them unowned.
- 05: no row for `G_VR1`, `G_VR2`, `G_i(p)`, `G_LA`, `G_ROH` (grep of 90: none); 05:50-52, 196, 496-497 use them.
- 08: 90-notation.qmd:362 gives `dh_pool_theta()`, argument `n_per` as the function of $n_{DH}$ (it is the lines per cross, $n_c$); also see C1 for `Ne`.
- 08b: no rows or "not X" notes for $y$, $e$, $\hat\pi$, $L_t$ (08b:322), $n_P$, $n_G$ (08b:684-689); $\mathbf u$, $\hat{\mathbf u}$ (90:372, breeding values) and $u_i$ (90:294, the multi-trait index) have no cross-warning although 07 and 08b use the same letter for related but different objects (08b:254-261 does the warning, in the chapter only); the $\mathbf G^*$ row (90:54) has no pointer to $\varepsilon$ (90:278); the $\mathrm{rank}(\mathbf G) \le L - 2$ row (90:65) lacks "complete factorial, inbred parents" and the $L_t - 1$ block rule (08b:322-324); 90:58 "unusable for diversity" against 01 "a convention".
- 90:31 writes "frozen **candidate-pool** allele frequency" where the five chapters write "candidate set" (see "Checked": the only residue in 90 and in `CLAUDE.md:92, 121`, `R/00_data.R:150`, `R/01_metrics.R:181, 209`; the others, `03:964` and `10b`, `11b:368`, `12:171`, are outside the part). L on its own; "pool" is also the heterotic pool.

### part-metrics-C7 (M) -- 04e still prints three Technow numbers that 08b no longer quotes and that were not verified
- 04e-mating-design.qmd:1048 ("0.91, 0.85 and 0.77 ... [@technow2014]"), :1186 and :1242 ("0.14 and 0.12, 0.91 to 0.77, @technow2014"). 08b-genomic-prediction.qmd:1514-1516 quotes only the abstract-level range 0.75 to 0.92 and the order, and the THREAD records them NOT VERIFIED. The simulated T0 range 0.10-0.15 that 08b quotes from 04e at :1515 is right: recomputed from `book/data/mating_scenarios_summary.csv` (GBLUP, 2000 plots, lines tested <= 100): 0.099 to 0.146.
- Owner: **04e** (verify against the paper or soften). 08b needs no edit.

### part-metrics-C8 (L) -- names of scale
- "production scale" means 71 + 71 lines, 25000 markers in 05-genomic-era.qmd:150-156 and 06-metric-catalogue.qmd:1095, and the cost-benchmark scale is explicitly *not* that (07:265-266). 07-choosing-metrics.qmd:739-769 and :1117 also write "benchmark production scale" for N = 10,000, L = 200 (a label of `search_benchmark.csv`, defined in place), a third meaning. 08-pipeline-stages.qmd:1080 writes "benchmark scale" where 07 writes "cost-benchmark scale" (07:11, 260-270), while 07:739-768 uses "benchmark book scale" for another file.
- 08b writes "the book's scale" (08b:350) and `book_cfg` (08b:56-68) where 05 (A8), 06, 07 write "teaching scale".
- Owners: **07** (say once that "benchmark book/production scale" are the file's labels, not A8's), **08** (:1080 -> cost-benchmark scale), **08b** (name the scale "teaching scale" once, A8). Low: every use has its numbers beside it.

### part-metrics-C9 (L) -- who names $F^{\text{btw}}_{ST}$, and the ratio $2 - F^{\text{btw}}_{ST}$ is developed in four places
- 05-genomic-era.qmd:2064 calls `Fst_Wright` "the $F^{\text{btw}}_{ST}$ of @sec-subdivided". 02-subdivided.qmd:~455-460 says @sec-stages names it and that 02 "does not use" it (while computing it at :433-452). 08-pipeline-stages.qmd:187-190 says @sec-subdivided "does not use it". 90-notation.qmd:277 says it is written $F^{\text{btw}}_{ST}$ "in @sec-stages". Three chapters each point to another as the namer; the symbol is only defined once, in 08 (@eq-stages-fst-btw).
- The ratio $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST}$: proved with closed forms and asserted in 02:433-452; asserted again in 00:521-523; stated with @eq-stages-fst-ratio and asserted in 08:195-210 plus the 7 cached rows; 05:2064-2078 repeats the three-way distinction. 02 should own the derivation; 08 owns the cached-row check and the code-column names; 05 and 00 should cross-reference. No number differs.
- Owners: **05** (:2064 "of @sec-stages Trap 2" rather than @sec-subdivided), **02** and **08** (neither claims the other defines it).

### part-metrics-C10 (L) -- "Trap N of @sec-stages" cited by words, not by id
- `@sec-stages-trap2`, `-trap3`, `-trap5`, `-cost`, `-kernel` have 0 inbound citations; the traps are cited as "@sec-stages Trap 3" at 05:1836, 2085; 05b:928, 1854, 2843; 11:409, 709; and "(@sec-stages Trap 2)" at 90:353; 92:179-182. The wording is consistent (all one-sided, "no lower edge, width or procedure for a band", 08:298-303, 1141; 05:2085-2091, 2478; 05b:2316, 2845-2847; 11:709-711), but a retitled trap would not break the link.
- Owners: low, **05, 05b, 11, 90, 92** at their own review.

### part-metrics-C11 (L) -- counts of validation items: 07 against 11
- 07-choosing-metrics.qmd:33 "**four** at validation" (items 3-6 of the section "At validation", the last being the monitoring of $F_{drift}$/$F_{hom}$); the table's Role column (07:48) has two rows "Validation", one "Rescaling", one "Monitoring". 11-plant-literature.qmd:90-93 says "three at validation ... and $F_{drift}$ and $F_{hom}$ as monitoring" (also THREAD 07). Same set, counted two ways.
- Owner: **07** (align the sentence at :33 to the table's roles, or 11 at :92); decide at 11's review.

### part-metrics-C12 (L) -- ledger aliases in 08
- 08-pipeline-stages.qmd:910-914 defines the stage loss as $100(GD_{\text{before}} - GD_{\text{after}})/GD_{\text{before}}$ with `GD_before` "that stage's own same-size resampling baseline", i.e. $\alpha$ of @eq-catalogue-alpha with `GD_before` for $GD_{\text{ref}}$ and "loss" for $\alpha$ (08:31-39 says "proportional loss $\alpha$"). The correspondence is stated in words, not in the symbol table (08:147-160, 90:303 `gd_ref`).
- Owner: **08** (one clause in the ledger paragraph or the symbol table).

### part-metrics-C13 (L) -- regeneration targets of 08b not in `CLAUDE.md` and `92`
- 08b's four `genomic_prediction_*.csv` are reproducible in the repository (`regenerate.R genpred`, `genpred_founders`; THREAD 08b Owed, `book/scripts/regenerate.R:15-16, 191`). `CLAUDE.md` Commands lists neither; `92-verification.qmd` has no `genomic_prediction` line (grep: none) and so lists them neither as reproducible nor as external. Owners: **92** (pending), and the user for `CLAUDE.md` (I do not edit it).

## Carried Owed items between the part's chapters (all settled) and from it (owned)

| Item | State |
|---|---|
| 05 -> 06 "production scale" (05:150-156) | 06 settled (06:1095-1098 names both scales); 12 remains (outside the part) |
| 05 -> 08b: cite @eq-era-rank instead of rederiving | settled (08b:303-326; numbers consistent, below) |
| 06 -> 07: `eff_dim` form of the cached column, "cheaper still" at 06:173 | settled (07:376-386; 06:185-186 now says it depends on $n$) |
| 06 -> 07/09/10/11b forward promises | 07 and 09 settled, 11b settled (06:554-558 says it does not demonstrate that within-pool diversity delivers response); `10` ("recipe", 06:1101) pending with 10's review |
| 07 -> 08 (metric set wording) | settled (08:31-39) |
| 07 -> 08b ($r$ nominal vs realised; "same structure in its real residuals") | settled (08b:1496-1555; 07:808-817 "in one simulation", numbers 0.9 and 0.5-0.7 hold: 08b CV2 0.905, CV1 0.665) |
| 08 -> 08b (S4 saving is memory, not phenotyping) | settled (08b:189-202; 08:860-864) |
| 08 -> 05b id for "Reading the S1 panel" | open (C4) |
| 08 -> 90 `n_per` row; roxygen of `dh_pool_theta()`/`sigma2_dh()` | open, owner 90 / R (C6) |
| 08b -> 09:25-27 | open (C5) |
| 08b -> 04e Technow numbers | open (C7) |
| 08b -> 90 symbol rows, 92 genpred, `CLAUDE.md` | open (C6, C13) |
| 05 -> 90 rows for `G_VR1`... | open (C6) |
| 05 -> `R/00_data.R` (`ctx$traits` carry no per-marker effects) ; 05 half-panel unexplained | open, non-decisive, as the THREAD says |
| 08b-M33, 08b-M34 (Nadeau and Bengio, no bib entry; wording of the `R2 = 0.2` and founders results) | open, non-decisive, refcheck / 08b |
| Comstock et al. 1949 (title only) | user |
| Render batch (docs/, `_freeze`, downloads, Typst widths E1/E2/E8, `devtools::install()` before the render) | pending for all five |

## Checked and consistent (so the next reader need not redo it)
- **Trap 3 band wording.** Always one-sided and says the book establishes no lower edge, width or band procedure: 08:298-303 and 08:1141; 05:2085-2091 and table row 05:2478; 05b:928, 1854, 2316, 2843-2847; 11:409, 709-711. 05:1836-1837 states the warning as "F_ST is the wrong target to maximise", the same claim. No stale "keep it in a band" wording remains in any chapter.
- **08b rank numbers 48 / 49 / 33.** 08b: 48 = $L - 2$ at $L$ = 50 (asserted, `genpred-rank`), 33 = $2(25 - 8) - 1 = L_t - 1$ for 34 lines (asserted at 08b:668-669), 48 for a random 289 and for the 375-record split. 05: rank($\mathbf f$) = 49 = $L - 1$, rank($\mathbf G_{0.5}$) = 49, rank($\mathbf G$) = 48 (05:2183-2218, 2313-2316, live). They agree and carry the same assumptions (inbred parents, complete factorial; $\mathbf G$ centred on the hybrids' own frequencies). All are live inline values, none hard-coded in a second chapter.
- **"candidate pool" vs "candidate set".** None of the five chapters writes "candidate pool" (05, 06, 07, 08b use "candidate set"; 08b:105 and 1454 settled). Residue only in 90:31 (C6) and the R documentation.
- **Numbers.** The same call `null_distribution(ctx, 60, B = 2000, B_full = 1000, seed = 7)` is made in 05:346 and 06 (THREAD) and every figure derived from it is inline; 06's 40-draw statement (capped truncation $\alpha$ below 1 %, asserted at 06:1198-1200) is quoted correctly by 07:1156-1157; `run_cycles()` logs 17 columns (R/14_cycles.R:136-152) as 08:325 says; 07:808-817 and 08b:1496-1520 agree on the Finding 5 grid; $N_s \in [1/2, 1]$ in 06, 07, 08 (08:318 "0.76").
- **Names.** $GD$ = $H_e$ = $1 - \theta$ (05, 06, 07, 08, 90); $N_s$ a rescaling, not a head count (06, 07, 08); $N_{e,\text{par}}$ the second constraint (07, 08:31-39); allelic richness one of several metrics at fixed $\theta$ (07, 08; 90:99). $\theta_B$ clash (`theta_decompose()` between pools, `theta_pools()` within pool B) stated at 08:130-136 and 05:2065; $\theta_{AB}$ usage-weighted (06) vs census-weighted (08) stated at 08:139-141.
- **Transitions.** 05 -> from Simulation (05:12-31), 06 -> from 05 (06:12-17), 07 -> from 06 (07:21-23), 08 -> from 07 via rule 2 (08:31-39, 08:15-17 only says "previous chapters"), 08b -> from 08 (08b:13-18, 200-202). 05's opening placing of the four Simulation chapters against A1-A8 matches their own placements.
- **Part structure.** Inside the part, each chapter cites only its predecessors for results and later ones for pointers (see C3); 07's Finding 4 is declared a preview of 10; 08b declares its forward use of 04e/04f/09/11b.

## Inbound `@sec-` count table

Count = occurrences of any `{#sec-...}` id owned by the chapter, cited from another file (self-citations discarded; a grep of `@sec-<id>` followed by a non-identifier character; appendices and `index` included; the "within part" column excludes them). A raw grep over-counts: 07's `@sec-choosing` has 41 lines, 06's `@sec-baseline` 30, 08's `@sec-stages` 57.

| Chapter | Inbound occurrences | Files | From the other four chapters of the part | Sections with 0 inbound by id |
|---|---|---|---|---|
| 05-genomic-era | 108 | 23 | 06: 18, 07: 6, 08: 4, 08b: 5 (33) | `sec-era-fdrift`, `sec-era-protocol` (steps 3, 5 have 1 each) |
| 06-metric-catalogue | 97 | 24 | 05: 6, 07: 18, 08: 5 (29; 08b: 0) | `sec-catalogue-neparents` |
| 07-choosing-metrics | 104 | 21 | 06: 14, 08: 8, 08b: 3 (25; 05: 0) | `sec-choosing-ane`, `sec-choosing-dropin` |
| 08-pipeline-stages | 59 | 19 | 05: 4, 06: 2, 08b: 2 (8; 07: 0) | `sec-stages-kernel`, `-trap1` to `-trap5`, `-cost` (the traps are cited in words, C10); `sec-stages-ledger` 2 |
| 08b-genomic-prediction | 44 | 20 | 05: 1, 07: 1, 08: 1 (3; 06: 0) | `sec-genpred-truth`, `-mme`, `-reliability`, `-bayes`, `-pi`, `-sweep` (cited from 90 or inside 08b only); `sec-genpred-handoff` 1 (03), `sec-g-singular` 2 (05, 90), `sec-hybrid-cv` 6 |

No chapter of the part has zero or one inbound reference. The thinnest links inside the part are 08b <- 06 (none), 07 <- 05 (none) and 08 <- 07 (none by id; 08 cites 07 eight times the other way). None is a defect: 06 and 05 precede what they would cite, and 07 -> 08 is carried by 08's rules (08:31-39). 08b's own inbound weight is outside the part (17 files). Broken `@sec-` targets: none in the part or from it.
