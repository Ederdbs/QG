# 02-subdivided -- round 2, iteration 1 -- continuity (chapter mode)

Read: `CLAUDE.md`, `book/_quarto.yml`, `book/90-notation.qmd`, `book/index.qmd`,
`book/00-hybrid-programme.qmd`, `book/01-coancestry.qmd` (round-2 working tree, uncommitted),
`book/02-subdivided.qmd` (unchanged in round 2: `git diff --stat` empty), `THREAD.md`
entries 00, 01, 02, and every later passage that cites a 02 label (02b, 03, 04, 04c, 04g,
05, 05b, 06, 08, 09, 11, 11b, 12, 90, 91, 92). Rendered inline values taken from
`book/_freeze/02-subdivided/execute-results/html.json`.

## Opening, hand-over, Owed

- Opening (02:8-24) says why 02 follows 01 (f between individuals -> averaged over
  subpopulations) and where the step to hybrids is made (@sec-keystone). Kept.
- 01's hand-over (01:742-743) is true of 02.
- Owed items naming 02 in THREAD: all marked settled. Re-checked against the text:
  opening (01-C12) still settled; $\theta_S$ (01-C9) settled at 02:830-835 and @tbl-keystone,
  but a residual bare $\theta$ remains at 02:993 (02-C7). The round-1 F_ST attribution item
  (00 entry, line 128) still holds (02:354-361).
- Numbers drawn from earlier chapters agree: between-pool line coancestry mean 0.638
  (02:118-122, rendered) = $\bar f^L_{AB}$ 0.6383 of 01 (@tbl-diagonal); the two F_ST
  values on the 30 hybrids, 0.126 and 0.224, ratio 1.78, satisfy 00's exact relation
  $2 - F^{\text{btw}}_{ST} = 1.776$ (00:699-702); 02's $N_e$ oracle (98.2, 133.9, 199.0)
  and 00's drift check use the same $\Delta F = 1 - e^{\text{slope}}$ convention as 05/11b.
  No number contradiction found.

## Findings

**02-C1 (M) -- flat dominance attached to the heterozygosity identity.** Owner: **02**.
02:1040 (@tbl-keystone, $GD_{BS}$ row): "with flat dominance ($d_k \equiv 1$), inbred
parents and the complete A x B factorial, expected F1 heterozygosity per locus is exactly
$GD_T + GD_{BS}$ ... outside those conditions it is not an identity"; 02:1089-1093 repeats
it with four conditions. Heterozygosity does not involve $d_k$: 00:541-543 and 00:515-516
(asserted) give $H_o = GD_T + GD_{BS}$ on the complete factorial with no dominance
condition; 01 (@sec-f-diagonal, 01:444-502) calls it an identity of the realised
factorial; 05b:269-273 states the per-locus split of heterozygosity "exactly" and only then
sets $d_k \equiv 1$ (05b:277) to read it as heterosis; 05b:299-304 is where flat dominance
belongs (divergence term of heterosis = $GD_{BS}$); 90:89 states the heterozygosity
identity without $d_k$. Read literally, 02's "outside those conditions it is not an
identity" is false for heterozygosity under non-flat $d_k$. Flat dominance is the condition
for the heterosis reading, not for the identity. (12:201-202 and 11b:200 cite these
conditions for heterosis only; they are consistent.)

**02-C2 (M) -- one quantity, two symbols, one undefined.** Owner: **02**.
02:415-420 writes the per-locus divergence $\Delta p = p_A - p_B$; 02:1091-1093 writes the
divergence term as $y^2/2$ with $y$ never defined in 02. The book's symbol is $y_k$
(90:208, 90:222; 05b:269 "$y = p_A - p_B$"; 06:699). 00:463-465 writes it out as
$(p_{Ak} - p_{Bk})^2/2$.

**02-C3 (M) -- gene-dropping symbols collide with 90.** Owner: **02**.
02:887-899: "$L = 500$ unlinked biallelic loci", "$T = 25$ generations", "($R = 30$ per
scheme)". 90:17 reserves $L$ for parent lines (and 90:425, 90:473, 90:540, 90:597 already
carry three declared local meanings, none "loci"); 90:544/557 reserves $T$ for cycle length;
90:604 reserves $R$ for the response. Within 02 the number of loci is $m$ (02:799-801;
the toy "400 biallelic loci", `m_toy`). 00's drift chunk uses $t$ and $m$ for the same
roles (00:724, `m_dr`, `t_gen`). $V_k$ (02:877, 02:893, defined only at 02:949) also puts
the allele index $k$ of 02:64-67 in a subscript where it is not an index.

**02-C4 (L) -- the second statistic has no symbol in 02.** Owner: **02**.
02:408-427 describes "a statistic referenced to the coancestry between populations ... is
also written $F_{ST}$" and computes it (0.224), without the symbol $F^{\text{btw}}_{ST}$
that 00:696-703 (approved, round 2), 08:161 (@eq-stages-fst-btw), 90:277 and 90:353 use.
00 also states the exact relation for equal pool weights, $F^{\text{btw}}_{ST}/F_{ST} = 2 -
F^{\text{btw}}_{ST}$ (@eq-stages-fst-ratio); 02's one-locus ratio
$4\bar p\bar q/(2\bar p\bar q + \Delta p^2/2)$ is that identity at one locus, and its 1.78 on
30 hybrids is that identity (every A x B set has equal pool weights, 00:700), but 02 reads
both only as "lies in [1, 2]". Not a contradiction; the reader meets the quantity under a
name in 00 and without one in 02.

**02-C5 (L) -- $\alpha$ called "the diversity-loss constraint".** Owner: **02**.
02:12 ("the diversity-loss constraint $\alpha$ ... bounds its total"), 02:180, 02:1039
("$\alpha$ ... budgets $GD_T$"), caption 02:1042 ("$\alpha$: the diversity-loss
constraint"). 00:376-378, index:112-113 (item 4) and 90:291-292 define $\alpha$ as the
loss $(GD_{\text{ref}} - GD_S)/GD_{\text{ref}}$ and $\alpha_{\max}$ as the budget that bounds
it. 02 also points forward for $\alpha$ (@eq-catalogue-alpha, @sec-ocs) where 00
(@sec-hp-cycle, 00:376-378) has already defined it.

**02-C6 (L) -- drift material restated without citing @sec-hp-drift; one retarget.**
Owner: **02**. (Checks 4 and 6.)
- 02:864-865 cites @sec-hp-popgen for "one allele copy per line rather than two per plant";
  that statement is in @sec-hp-drift (00:740-746), which has one inbound citation in the
  book (01:137).
- 02:841-844 (N_e defined by a rate, N_s static) restates 00:832-838; 02:895-898
  ($H_t$ = mean of $2pq$ decays as $(1 - 1/(2N_e))^t$, $N_e$ from the slope) is
  @eq-hp-drift with $n_{gam} = 2N_e$ (00:718-731), uncited.
- Redundancy: 02's "random" arm of `ne-gene-dropping` (selfing allowed, random parents,
  $N_e = N$) is the `block_selfing` scheme of 00's `hp-drift` chunk (00:740-743,
  00:801-807) at another scale. 00 owns the definition and the $N_e = n$ check; 02 owns the
  equalised-contribution arms ($V_k = 1, 0$) that 00 does not have. 02 should cite
  @eq-hp-drift for its baseline arm rather than present it as new.

**02-C7 (L) -- residual bare $\theta$.** Owner: **02**.
02:993 "one axis independent of $\theta$" for the group coancestry; 01-C9 (THREAD, settled
in 02) asked for $\theta_S$ and was checked only at 02:827-833 and @tbl-keystone.

**02-C8 (L) -- "pool" for two objects.** Owner: **02** (and 90:122).
"Pool" names the whole metapopulation at 02:30, 02:337, 02:340, 02:447 (@tbl-gd-partition:
$GD_T$ = "$H_e$ of the whole pool if everything were recombined"), 02:702, 02:713, 02:722,
02:725, 02:762, and a heterotic pool, i.e. a subpopulation, at 02:603-615 and 02:1044-1046
("the two pools are the subpopulations"). 00:69-72 defines pools as the heterotic groups;
round 1 removed "whole pool" from 03 for the same reason. In @tbl-gd-partition, which is
generic, $GD_T$ is "the whole pool" while $GD_{BS}$ is "between subpopulations", which in
the keystone reading are the pools. 90:122 ("the pool's diversity" for $GD_T$) carries the
same wording.

**02-C9 (L) -- $\tilde H_o$ and $H_o$ for one quantity.** Owner: **02**.
02:366-367 writes $H_o$ for the $N_i$-weighted observed heterozygosity (and 02:448
"$H_o/2$"); 02:1038 and caption 02:1042 write $\tilde H_o$ for the same within-pool
weighted mean.

**02-C10 (L) -- unqualified "inbreeding" for a molecular quantity.** Owner: **02**.
02:90-91 "the progeny has expected inbreeding $F = f_{ij}$". 00:645-652 separates the IBD
$F_i$ from the molecular $F_i$ and shows $F_{(ab)} = f^L_{ab}$ for the molecular one; with
$f_{ij}$ identity in state (02:94-97, which follows), the statement holds for the molecular
$F$ only.

**02-C11 (L) -- drift accounting reused for Balding-Nichols redraws, condition unstated.**
Owner: **02**. (Check 8.)
02:1098-1099 applies "the drift accounting of @sec-ct-species" ($GD_{WS}$ falls by twice what
$GD_{BS}$ gains), derived for neutral drift in two closed pools of equal weight
(02:605-615), to neutral Balding-Nichols redraws (02:1094-1096). It transfers because
$\mathbb E[f_{AB}]$ is unchanged under both, which 02 does not say. 05b:778-783 derives the
same factor of two for Balding-Nichols draws (@eq-het-bn-halves) and cites @sec-keystone as
"the accounting", so each chapter points at the other for it. 02 should cite 05b's
derivation (or state the shared condition).

**02-C12 (L) -- 00's promise about 02 only partly kept.** Owner: **02** (or narrow the
citation in 00).
00:850-853 (departure 1) cites @sec-subdivided for "$GD_{WI} = 0$ exactly and individual
$F$ is uninformative; the managed quantity is an allele frequency in a pool". 02 supports the
first two (02:170-172, 02:588-589, @tbl-keystone). For selfers and DH collections, 02:595-598
says the target is "the *number of distinct lines*", not an allele frequency in a pool, and
nowhere states the third clause.

**02-C13 (L) -- pointers that skip the earlier chapter.** Owner: **02**.
- 02:21-22 "@sec-hybrid-programme states the partition for a set of hybrids (@eq-hp-gd)":
  @eq-hp-gd is $GD_S = 1 - \theta_S = H_e$. The partition over parent lines is the prose
  after it (00:484-489), in @sec-hp-popgen.
- 02:1038 "exactly zero with inbred parents (@sec-catalogue)": 00:489 and 00:850-851
  already state it (A2); the forward pointer to 06 is the only citation.

**02-C14 (L) -- later chapter: 05b's opening dates the claim to 02.** Owner: **05b**.
05b:24 "Since @sec-subdivided this book has repeated a claim without proving it: that the
divergence between the heterotic pools is the engine of heterosis". 00 makes and qualifies
the claim first (00:73-82, 00:854-857), and so does index item 1 (index:91-95). This is
separate from the open THREAD item 05b:35-36 (01-C5).

## Carried, still open, owners other than 02 (from the 02 entry; re-located)

- 90:186: $F_i$ "against a base with all alleles distinct", which 02:157-168 and 01 withdrew
  (round-1 02-C1).
- 90:125: $GD_{WS}$ "the term recurrent selection erodes (@tbl-keystone)"; @tbl-keystone
  says drift, with selection not separated (02:1039) (round-1 02-C9).
- Bare $\theta$ for the group coancestry: 90:82-83, 90:734-736; index:112-113 (round-1 02-C4).
- 90 rows: $F_{IS}$, $F_{IT}$ (90:188 mentions $F_{IS}$ only inside the $\alpha_i$ row),
  $\tilde p_{k,i}$, $c_i$ (round-1 02-C2, 02-C14, 02-E3). $\bar D$ (90:190),
  $F^{\text{btw}}_{ST}$ (90:353) and $\theta_w$ (90:352) now exist.
- New for 90 from this pass: 02-C2 ($y_k$ is in 90; $\Delta p$ is not) and 02-C3 (if 02
  keeps $L$, $T$, $R$ locally, 90 must declare them; better renamed in 02).

## Earlier text changed by this round that 02 relies on

00 and 01 changed in round 2. Against 02, they agree: drift conditions (00:399-402 against
02:605-616); $F_{ST} = GD_{BS}/GD_T$ "as in @sec-subdivided" (00:694-696); $H_o = GD_T +
GD_{BS}$ on the complete factorial (00:541-543; see 02-C1 for 02's extra condition); base
floor vs panel floor (01 @sec-f-molecular, @tbl-panel-floor, against 02:94-101); $N_s \in
[1/2, 1]$ biallelic (01:135-138 against 02:836-840); group coancestry with the diagonal
(00:639-641, @cockerham1967, against 02:72-79). The citation at 02:411 ("@sec-hp-inbreeding
records that the book computes both and that they differ") is true of 00:694-703.

## Inbound `@sec-` references (self-citations removed; no broken targets)

| Chapter | inbound | citing files |
|---|---:|---:|
| index | 0 | 0 |
| 00-hybrid-programme | 91 | 20 |
| 01-coancestry | 43 | 16 |
| **02-subdivided** | **66** | **18** |
| 02b-response | 57 | 16 |
| 05b-heterosis-dominance | 121 | 22 |
| 03-simulating-crosses | 49 | 21 |
| 04-population-sizing | 32 | 13 |
| 04b-backcross-introgression | 17 | 10 |
| 04c-alphasimr-pipeline | 33 | 13 |
| 05-genomic-era | 94 | 23 |
| 06-metric-catalogue | 87 | 24 |
| 07-choosing-metrics | 102 | 21 |
| 08-pipeline-stages | 55 | 17 |
| 08b-genomic-prediction | 42 | 19 |
| 09-optimal-contributions | 82 | 20 |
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
| 90-notation | 40 | 12 |
| 91-package | 0 | 0 |
| 92-verification | 7 | 7 |
| 93-corpora | 5 | 2 |
| 99-references | 0 | 0 |

02's subsections from outside the chapter: @sec-subdivided 64 citations; @sec-keystone 1
(05b:783); @sec-ct-notation 1 (04c:1495); @sec-ct-fij, @sec-ct-species, @sec-ct-removal,
@sec-ct-oc 0. @sec-hp-drift (00) has 1 inbound (01:137); 02-C6 would add one.
