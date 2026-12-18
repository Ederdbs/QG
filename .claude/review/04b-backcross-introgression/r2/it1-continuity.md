# 04b-backcross-introgression -- continuity, round 2, iteration 1 (chapter mode)

Scope: `book/04b-backcross-introgression.qmd` (1215 lines) against index, 00, 01, 02, 02b, 05b, 03, 04 (earlier, changed, uncommitted) and against what later chapters take from it. Checks 1-4, 6, 8, plus the opening and the `Owed` items naming 04b. Nothing was edited except this file. Round-1 reports were not read. The chapter text is unchanged since the 04 entry was written: the five items owed to 04b by the 04 review are still in the qmd as described there, except where marked below.

## Status of the `Owed` items naming 04b

| Item (source) | Where | Status |
|---|---|---|
| 04 entry (a): "diversity retained saturates earlier than recovery" | 04b:1071-1073 | OPEN, H: 04b-C1 |
| 04 entry (b): "the minor allele frequency" | 04b:54-56 | OPEN, M: 04b-C2 |
| 04 entry (c): "closed form understated ... at k = 5" without scope | 04b:760-762, 1010-1013 | OPEN, M: 04b-C3 |
| 04 entry (c, second half): "four-fold" baseline | 04b:1014-1018 | TRUE as written: 04:110-114 says the same (baseline dependent, Lee 2002 UNVERIFIED); "it gives no rescaling procedure" has no clear antecedent (04b-C11) |
| 04 entry (d): alt text of `fig-bc-policies` ("mean drag at BC3 falls with population size") | 04b:568 | SETTLED, no change owed: `book/data/mabc_uniform.csv`, s = 0.60, BC3, 1 and 3 genes, falls with N under all four policies (e.g. rec_drag, 3 genes: 116.5 cM at N = 20 to 36.6 at N = 400; 1 gene: plateau at 5.0, the one-cell floor, from N = 160) and is lowest under rec_drag in both gene numbers at every N tested for 3 genes. Not strictly monotone (rec_drag 3 genes: 40.1 at 250, 40.5 at 320), the alt text does not say strictly |
| 04 entry (e): `04b:203` cites @sec-sizing-verify | 04b:203-205 | TRUE: 04:-4.2% (2 cM), -2.2% (1 cM) agree with "reduced but not removed at 1 cM" |
| 04's promise (04:40, "@sec-backcross treats introgression from a donor on its own terms") | 04b:65-69 | KEPT |
| 03/04/04c/05 "@sec-backcross maps all eight" A-labels | 04b:65-80 | KEPT in form (all eight labels are named), with inconsistencies in the account: 04b-C9 |
| 07 entry: "04b should cite @sec-combinatorial for `max_use`" | 04b:1195 | SATISFIED: it now cites both @sec-choosing and @sec-combinatorial; the text does not say which defines it, non-decisive |
| 09 entry: `upper` cap analogue | 04b:1195-1196 | TRUE: 09:717-730 says "same in kind, not the same constraint"; 04b says "its analogue" |
| 11b entry: injection is not what 04b simulates | 11b:865-868 vs 04b:1087-1093 | KEPT TRUE |
| own item 04b-M12 (caption of @tbl-bc-dragcmp) | 04b:870 vs 832 | OPEN, L: 04b-C12 |
| 90 entry items (a), (b) (04b-C12, C13: `d`, `q`, `r`, `P`, unsubscripted `theta`) | 90:468-503 | OPEN, M: 04b-C6 (owner 90) |
| 91, 92, index (provenance of `mabc_*`, item 5) | index:131-135, 216; 92:310; 91:65 | KEPT TRUE (index item 5 now at index:131-135, text agrees with 04b:1087-1100) |

## Findings

**04b-C1 [H] Owner: 04b. Contradiction with 04 on the ordering of diversity against recovery.**
04b:1071-1073 says the four objectives of @tbl-sizing-saturation are ones "of which the diversity retained saturates earlier than recovery of a homozygote at several loci". 04 withdrew exactly this: 04:975-1017 shows $N_{90}$ is fixed by the ends of the grid (@tbl-sizing-n90-ends: 90, 210, 270, 270 for $D$ as the grid start moves; closed form 81, 177, 232, 268), says "An ordering of diversity 'before' recovery by $N_{90}$ would therefore be produced by where the grid starts, and the chapter does not claim it" (04:1013-1017), repeats it in the opening (04:65-67, "does not rank diversity against recovery by the $N$ at which each 'saturates'") and the working table caption (04:1362, "$D$ has no size here"). 04b:1078 "In @sec-sizing that meant not sizing for the diversity retained alone" can stay only as the lesson (04:1362 "size for the objective that binds"), not as a ranking. The same sentence is the chapter's hinge ("the lesson that dominates both"), so the repair must keep the lesson without the ordering.

**04b-C2 [M] Owner: 04b. Name of the second objective.**
04b:54-55 "the minor allele frequency" for what 04 calls "the worst region of the genome, $\min(p, 1-p)$" (04:976, 987, 1141, 1146; table row label at 04:1141). MAF is a book symbol with its own definition (90:~97, `MAF`, $A_{lost}$ threshold 0.05) and 05 uses it for a per-marker weight rule; 04's quantity is a statistic over markers of the panel. Use 04's name. The "standard error of $\hat p$" in the same list is 04's "precision of the panel's $\hat p$" (04:1143), the same objective, two wordings; harmless once the first is fixed.

**04b-C3 [M] Owner: 04b. Scope of "understated what the simulated cross needed at k = 5".**
04b:760-762 and 04b:1010-1013 state it as a general finding "once distortion was active". 04 states it as: one distorter configuration (SA5), loci drawn at random on distinct chromosomes, a mean over locus sets, closed form 186 (the ceiling) against first grid crossing 270, with the per-set distribution not measured (04:1182-1192), and @eq-sizing-n95 itself as the neutral expression (04:1013-1030). 04b should carry that scope (and "neutral") when it borrows the result to qualify its own $q = (1/4)^k$ and $q = (1/2)^k$. The THREAD entry for 04b still quotes "185 against 270"; 04 now gives 186 (not in the qmd of 04b, which has no number there).

**04b-C4 [M] Owner: 04b (with 04 as precedent). A line-level ratio carried to the hybrid budget without saying so.**
04b:1186-1198 ("Two consequences for the rest of the book") says that conversions in the candidate set lower the $GD$ "of the set and of that reference alike" so that "$\alpha$ in @sec-ocs" does not charge their cost. But the measurement (@tbl-bc-conversion-cost, 04b:1101-1184) is the $\theta$ and $GD$ of eight inbred lines, diagonal 1, and the argument "the diagonal ... scales both gene diversities by the same factor" (04b:1175-1177) holds only for inbred lines (90:94, $GD = (1-1/n)GD_{off}$). The $\alpha$ of 09 is on hybrids: 09:12-24 ($S$ a set of $n$ hybrids, $f_{ij}$ of hybrids, reference the mean $GD$ of random hybrid subsets), where the diagonal is not 1 and $GD_{WI}$ and $GD_{BS}$ enter (02, 05b). 04 states the same limit for its own bridge ("the line-level quantity of one derived panel, not the later hybrid budget", 04:1430-1438). 04b should say that the ratio is line-level and that the step to $\alpha$ of hybrids (and to "the set and the reference lower alike") is not computed. Also 04b:1187 writes "the shortfall of the selected set's $GD$" where @eq-catalogue-alpha / @eq-ocs-alpha is the relative shortfall.

**04b-C5 [M] Owner: 04b. The conversion panel uses a donor dosage the chapter's own main body shows is too low.**
04b:1114-1116 and the caption of @tbl-bc-conversion-cost use $D = (1/2)^4 = 0.0625$, "the expected donor dosage at BC3 without selection". The main body establishes that foreground and drag selection raise the realised dosage above this: mean simulated IBD at BC3 is 0.946 to 0.964 at four genes, $s = 0.60$ (04b:344-352, @tbl-bc-ibd), against 0.975 unselected, i.e. a realised $D = (1 - \mathrm{IBD})/(1-s)$ of about 0.09 to 0.135. The ratio $2D(1-D)(1-s)$ then goes from 0.047 to about 0.066 to 0.093 (computed from the stated formula, not run). The limit at 04b:1181-1184 names "selection on the background" as missing, but it is the target and drag selection of the main body that moves $D$. Say that 0.047 is the unselected value and that the chapter's own selected programmes would give a larger ratio; the inference "a small fraction" survives, the number quoted to the index (item 5) does not become wrong but is a lower figure for the programmes of the main body.

**04b-C6 [M] Owner: 90 (with 04b). Local-symbol clashes the 90 note does not disclaim.**
(a) $d$: marker-interval length in @eq-bc-haldane (04b:188-195; 90 row "interval length, cM") and distance between two targets in @eq-bc-psame (04b:244-245, a use the chapter declares but 90 does not; 90 only gives $L = d/100$). (b) $q$: per-plant probability of the wanted genotype (04b:289, 749) against the allele frequencies $q_k$ of 90's response and heterosis blocks. (c) $r$: recombination fraction (04b:195; also 04 and 90's sizing row) against the accuracy $r$ of 90's genomic-prediction block and plots per cross in the mating block. (d) $P$: probability REQUIRED (0.95, 90 backcross row; 04b:754, 816) against $P(k, N)$ ACHIEVED in 04 (90 sizing row), and 04b also uses $P(\cdot)$ as a probability operator ($P(\text{IBD})$, $P(\text{both})$, $P(\text{Bin}(n,q) \ge n_{keep})$). (e) $\theta$ and $GD$ written unsubscripted for a set of eight lines at 04b:1101-1184 where 90:70-72 has $\theta_S$. The note at 90:496-503 disclaims $s$, $D$, $N$/$n$, $L$, $\nu$, $k$ only. Nothing in 04b is wrong inside the chapter; the book-level table is what lacks the entries. Already owed to 90 in the 04b and 04 entries; still open.

**04b-C7 [L] Owner: 04b. $n$ reused for replicates.**
04b:693-695 defines $z$ with "$n = `r n_re`$ the replicates per schedule"; 90 (backcross row, 90:~481) gives $n$ as "plants genotyped in one generation or step" and the book's replicate-count symbol is $n_{rep}$ (90 sizing block). Two meanings for $n$ inside one section (04b:754 uses $n$ for plants five paragraphs later).

**04b-C8 [L] Owner: 04b. A2 claimed for a line "fixed by selfing" that the chapter's own diagram does not fix.**
04b:70-72: A2 holds of "the converted line, which is fixed at the end by doubled haploids (DH) or by selfing". The selfing arm of @fig-bc-flow (04b:150-158) stops at BC3F3 "phenotypic confirmation", then "Converted elite line: k targets fixed". 04 makes exactly this distinction for its own F4 panel: selfing to a finite generation leaves residual heterozygosity ($H = 0.125$ at F4) and "is not yet A2's product" (04:31-35, SA7). "k targets fixed" is true; "A2 holds" holds for the DH arm and, for the selfing arm, only after further selfing, which 04b does not size. State the scope as 04 does.

**04b-C9 [L] Owner: 04b. The account of A1-A8 is not consistent within its own paragraph.**
04b:76-80 lists A7 among the labels "not used" and, in the same sentence, says "A7 holds there" in @sec-bc-connects; A5 is "dropped in the main body" and "restored" there; A6 and A8 "not used" while @sec-bc-connects simulates a panel (40 lines, `m_c` = 2000 markers, 04b:1130-1133), the marker count of the teaching scale A8 names (05:150-152) though with 8 + 40 lines, not 25 + 25. 03, 04 and 04c all point to @sec-backcross as the chapter that "maps all eight" (03:183, 04:43, 04c:2277), so the account is the one other chapters rely on. Rewrite as "main body / last section" columns, or state A7 once.

**04b-C10 [L] Owner: 04b. Falque 2009 stated at full-text strength; 04 says abstract level.**
04b:965-967 gives the two-pathway model with "shape $4.2 < \nu < 6.2$ on most chromosomes" as fact; 04:150-155 cites the same paper for "about 15% ... (6% to 23%)" with "figures as given in the abstract; the full text was not read". The UNVERIFIED list in the THREAD entry for 04b omits Falque (the 04 entry lists it). Same source, two evidence levels.

**04b-C11 [L] Owner: 04 and 04b. Haldane stated twice; its caveat in only one place.**
The map function is written inline at 04:148-150 ([@haldane1919], no caveat) and as numbered @eq-bc-haldane at 04b:191-199 with "the page-level attribution ... was not verified". 04 is first in reading order. Give the caveat once (04 or a cross-reference from 04b to SA4), and let 04b point to 04 for the formula instead of restating it. Also 04b:1016-1018 "it gives no rescaling procedure": "it" is not clear (04's SA3 says "Do not use" the IBM lengths; it gives the junction recursion, not a rescaling).

**04b-C12 [L] Owner: 04b (open since 04b-M12). "The programme above".**
Caption of @tbl-bc-dragcmp (04b:870) says "of the programme above"; @tbl-bc-traj (04b:832) is seeds 5 and 6, @tbl-bc-dragcmp reseeds with 7. Both say "one replicate, illustrative" so no claim is wrong; "the programme" invites matching the two BC3 drags (60.0 against 45 cM under rec_drag).

**04b-C13 [L] Owner: 04b. $r^2$ at 04b:972.**
"Haldane gives $r^2 =$ ..." squares the recombination fraction; 04c measures adjacent-site LD $r^2$ (04c Step 1) and 90 gives $r$ as accuracy elsewhere. Write the product of the two fractions or say $r_{5\,cM}^2$.

**04b-C14 [L] Owner: 11 (pointer), index/12 not needed. Inbound graph.**
See table. 04b is cited by 10 files, but 16 of 18 citations are the scope statements of the Simulation part, 00's part table, 90 and 91; the sections that carry its results (@sec-bc-model, @sec-bc-index, @sec-bc-fixation, @sec-bc-assumptions, @sec-bc-connects) are cited by nobody outside 04b, and the only citations that rely on a result are `index:135` (item 5, the near-copy ratio) and `11b:865`. `11-plant-literature.qmd:542` ("an accounting of introgression cost against a same-size resampling baseline is not established in the retrieved set") is the one place a later chapter states a gap that 04b's last section partly addresses (a ratio of gene diversities, not a resampling baseline), and does not point to it. Not an error.

## Checks with no finding

- Opening (04b:53-63): says why it follows 04 (the fourth objective of @tbl-sizing-saturation; the rest the mirror image) and states where it stands against A1-A8; 04's promise (04:40) is kept.
- Number checks against 04: 5 cM against 2 cM spacing (04:140) and the same `maize_chr_len`; the junction-count deficit (-4.2%, -2.2%); the cumulative binomial reduces to 04's @eq-sizing-n95 at $n_{keep} = 1$ and 04b says 04 owns that equation (04b:756-759); $q = ((1-H)/2)^k$ quoted correctly. 04b quotes no other number from 04. No number of 04b appears in another chapter's prose except the ratio as "small fraction" in the index.
- Redundancy: the Lee/IBM caution and the junction-count bias are cross-referenced, not re-derived; the interference limit is stated in 04 (SA4: effect on junction count and drag not measured) and 04b (direction for close-in trimming: sizes are lower bounds) with different content, no duplication of a derivation.
- Notation inside the chapter against 90:468-503: $k$, $s$, $D$, $\text{IBD}_E$, $L$, $P_{\text{same}}$, $n_{keep}$, $N$, $\nu$ consistent; $D$ is disclaimed against 04's diversity retained (04b:54 also does it in the opening).
- Forward references from the Simulation part to 06, 09, 07, 10 (04b:1187-1196) are marked "for the rest of the book"; no dependence on a later chapter's result for a number of the chapter.
- All `@sec-` targets cited from 04b resolve (no broken targets in the book).

## Inbound `@sec-` count table

Method: every `{#sec-...}` in `book/*.qmd` mapped to its file; every `@sec-...` resolved to a file; citations from a file to itself discarded; one count per citation occurrence. No broken targets. Chapters in `_quarto.yml` order.

| Chapter | Inbound | | Chapter | Inbound |
|---|---|---|---|---|
| index | 0 | | 08b-genomic-prediction | 43 |
| 00-hybrid-programme | 109 | | 09-optimal-contributions | 83 |
| 01-coancestry | 44 | | 10-combinatorial-selection | 54 |
| 02-subdivided | 74 | | 10b-advanced-selection | 55 |
| 02b-response | 60 | | 04e-mating-design | 96 |
| 05b-heterosis-dominance | 123 | | 04f-sparse-testing | 60 |
| 03-simulating-crosses | 48 | | 04g-joint-allocation | 26 |
| 04-population-sizing | 32 | | 11-plant-literature | 19 |
| **04b-backcross-introgression** | **18** | | 04d-breeding-programme | 30 |
| 04c-alphasimr-pipeline | 36 | | 11b-diversity-across-cycles | 65 |
| 05-genomic-era | 95 | | 11c-limits | 23 |
| 06-metric-catalogue | 93 | | 12-case-study | 22 |
| 07-choosing-metrics | 103 | | 90-notation | 42 |
| 08-pipeline-stages | 57 | | 91 / 92 / 93 / 99 | 0 / 7 / 5 / 0 |

Inbound to 04b by anchor: `@sec-backcross` 16 (`00:877`, `03:183`, `03:201`, `04:40`, `04:43`, `04:937`, `04c:53`, `04c:2277`, `04c:2313`, `05:18`, `05:21`, `11b:159`, `11b:865`, `90:496`, `91:65`, `index:135`) and `@sec-bc-running` 2 (`92:310`, `index:216`), from 10 files. `@sec-bc-model`, `@sec-bc-index`, `@sec-bc-fixation`, `@sec-bc-assumptions`, `@sec-bc-connects` have 0 inbound outside 04b. Reads as a chapter with a job as the second half of the sizing question and as the book's own conversion-cost measurement, whose results are cited by index and 11b only; the count (18) is above the "zero or one" alarm.
