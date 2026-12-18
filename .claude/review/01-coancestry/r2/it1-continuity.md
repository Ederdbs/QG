# 01-coancestry -- round 2, iteration 1 -- continuity (chapter mode)

Scope: `book/01-coancestry.qmd` (545 lines, freeze hash = source md5, so the frozen numbers are current), checked against `index.qmd` and `00-hybrid-programme.qmd` (round-2 working tree, approved) and against every later citation of an 01 label. Read: `CLAUDE.md`, `_quarto.yml`, `90-notation.qmd`, THREAD.md (00 and 01 entries, every `-> 01` item), `part-introduction-r2*.md`, `part-foundations.md`, `part-verdict.md`. Round-1 01 reports not read.

## Findings

- **01-C1 (M) -- Owed 00-C10 not settled: 01 claims as new a definition and a check that 00 already makes.** `01:233-236`: "What this chapter adds is that $F_i$ is numerically the fraction of markers at which $i$ is homozygous, which the chunk below checks". 00 defines the molecular $F_i$ as exactly that fraction (`00:633-635`, `00:647-649`) and asserts $s_i = (1+F_i)/2$ with $F_i$ = `rowMeans(X != 0.5)` on every hybrid (`00:656`, `00:662`). The 01 chunk repeats the same assertion (`01:353-354`). 01's own opening already says 00 defined $F_i$ (`01:8-11`), so the chapter contradicts itself. The duplicate assertion is a check-4 redundancy. 00 owns the definition and the check, and 01 should cite them. Owner: **01**.

- **01-C2 (M) -- Owed foundations-C8 / part-M3 (THREAD:209) not settled. The relation between the three base frequencies is still not stated, and inside 01 one role carries two symbols.**
  - $p_{b,k}$ is the base of @eq-hp-ibs-ibd (`01:250-252`). 00 says it "need not be the frozen $p_{0,k}$" (`00:563-565`).
  - $p_{0,k}$ has two meanings in 01. At `01:379` it is "the frozen base ... of the candidate set", as 00:449 defines it. At `01:426` it is @meuwissen2020's "base-generation frequency", the centring frequency that $\mathbf G_{0.5}$ replaces with 0.5. That is the base of another population, not `ctx$p0`.
  - Twenty-five lines later (`01:449-451`), the same replacement by 0.5 is read as "the base-population floor of @eq-hp-ibs-ibd for a base at $p_{b,k} = 0.5$". The frequency set to 0.5 is therefore written $p_{0,k}$ and then $p_{b,k}$, and no sentence says the two play one role there.
  - $p_{b,k}$ against $p^{*}_k$ is stated nowhere. As the part verdict notes, $p_{b,k} = p^{*}_k$ is not true for within-pool pairs without a check, so it must not be asserted unchecked.
  - Only $p^{*}_k$ against $p_{0,k}$ is settled (`01:378-380`).

  Owner: **01**. Secondary **90**: there is no $p_{b,k}$, $q_{b,k}$ row (already owed, THREAD:206), and the `p_0^{(0)}` row is already owed (THREAD:105).

- **01-C3 (M) -- One number, two names: 01's "heterozygous fraction" is 00's $H_o$, and 01 never says so (residue of foundations-C2).**
  - 00 defines $H_o$ as "the fraction of heterozygous loci actually present, averaged over the individuals of the set" (`00:489-491`). It computes `Ho_hybrid = mean(X == 0.5)` and echoes 0.3617 $= GD_T + GD_{BS}$ (`00:504`, `00:515`, `00:534-541`).
  - 01 computes the same 0.3617 as `heterozygous_fraction` $= 2(1-\bar s) = 1-\bar F$ (@tbl-diagonal, caption `01:351`, prose `01:368-386`) and never writes $H_o$.
  - `01:383` ("What $GD_{BS}$ gains, $GD_T$ loses (@sec-hp-popgen ...)") rests on $H_o = GD_T + GD_{BS}$ without naming the quantity it is about.
  - 90 lists $H_o$ (`90:89`) and the per-hybrid $h_i$ (`90:231`), not a set-level "heterozygous fraction".

  Owner: **01**.

- **01-C4 (L) -- Three wordings for IBS remain, two of them in 01 (residue of foundations-C10).** 01 writes "identity by descent and by state" (`01:9`) and "identity *by state*" (`01:217-218`), and "identity in state" at `01:242`. 00's heading and definition use "identity in state" and "identical in state" (`00:546`, `00:549`), but 00's own opening still says "by state" (`00:13`), and so does the 90 glossary (`90:725`, already owed). Owner: **01**. Notes for **00** (`00:13`) and **90**.

- **01-C5 (L) -- The hand-over of $d_k$ is stale after the round-2 changes to 00.** 00 now defines $d_k$ as the heterozygote's value on the midpoint scale, "the dominance effect" (`00:142-145`), and introduces heterosis with @eq-het-value (`00:77-78`). 05b still says "@sec-coancestry introduces the dominance effects $d_k$ and the heterosis $H_i$ of @eq-het-value" (`05b:35`). 01 glosses $d_k$ again as if at first use (`01:43-46`) and does not cite 00. Owner: **05b** (the hand-over sentence). Secondary **01** (cite @sec-hp-cycle for $d_k$).

- **01-C6 (L) -- 01 cites later chapters for things 00 already states, and the $N_s$ interval is asserted three times.**
  - `01:115-118` gives $N_s \in [1/2, 1]$ "(@sec-ns)" only. 00 states it with its one-line reason (`00:832-838`, $\theta_S = m^{-1}\sum_k(\bar p_k^2+\bar q_k^2)$) and asserts it (`00:525-526`); 01 asserts it again (`01:153`) and 06 derives it (`06:180-192`).
  - `01:495-496` cites @sec-genomic-era for $F_{hom}$ and $F_{drift}$, which 00 now defines in @sec-hp-inbreeding (`00:682-693`).

  Nothing here is false. 01 should cite back to 00 (@sec-hp-drift, @sec-hp-inbreeding) rather than only forward. Owner: **01**.

- **01-C7 (L) -- p_k against p̄_k for the same quantity.**
  - 01 writes the frequency in the $N$ hybrids as $p_k$ (`01:76`, `01:312-316`), and the code computes it as `colMeans(X)`.
  - 00 reserves $\bar p_k$ for the "frequency in a set $S$ computed as the mean of its members' $x_{ik}$" (`00:447-448`). With that symbol it writes the same panel floor, $\theta_S = m^{-1}\sum_k(\bar p_k^2+\bar q_k^2)$ (`00:836`); 06 does the same (`06:187`).
  - 00:445 allows $p_k$ "in a stated set", so this is a tolerance, not a contradiction. But the panel floor of 01 and the $\theta_S$ of 00 and 06 are one quantity written two ways.

  Owner: **01** (or accept, and declare it in 90's $p_k$ row).

- **01-C8 (L) -- The opening attributes all three pointers to @sec-hp-popgen.** `01:8-12`: "@sec-hp-popgen has ... defined ... and it points here for the equations (@eq-x-freq, @eq-hybrid-dosage, @eq-f-molecular)". @eq-hybrid-dosage is pointed to from @sec-hp-cycle (`00:107`), and @eq-x-freq first from the A5 list (`00:30`); only `00:448` and `00:560` lie in @sec-hp-popgen. The opening does say why 01 follows 00, so check 6 is met. Owner: **01**.

- **01-C9 (L) -- The preface still overstates what 01 shows for subsets.**
  - `index:30-34`: "the group coancestry and the status number computed from it are zero and divergent by construction, and carry no information about the set".
  - 01 shows that this holds for the whole population. For a subset, $\mathbf 1_S'\mathbf G\mathbf 1_S \ge 0$ is "a well-defined distance" from the centroid, not a coancestry (`01:156-170`, @tbl-subset-sum-mc). The preface sentence has no "of the whole population" qualifier.
  - The THREAD item at `THREAD:208` ("meaningless") is settled in fact: the word is gone. This scope residue remains.

  Owner: **index**.

- **01-C10 (L) -- 07 calls $\mathbf f^L$ IBS "with no base population", the phrasing 01 warns against.** `07:88-89`: "the probability that an allele drawn at random from line $a$ and one from $c$ are identical in state, with no base population". This is against `01:238-240` ("This is not the same as having no reference") and `01:242-259` (the floor set by the base and panel frequencies). `00:649` uses the same words for the *definition* of the molecular $F_i$; there they are read as definitional and are consistent. Owner: **07** (at its review).

## Owed items naming 01

| Item | Status |
|---|---|
| 00-C10 (THREAD:92) | **Not settled.** See 01-C1. |
| foundations-C8 / part-M3, base-frequency symbols (THREAD:209) | **Not settled.** See 01-C2. Only $p^*_k$ against $p_{0,k}$ is stated (01:378-380). |
| `-> index` "meaningless" (THREAD:208, in the 01 entry) | Settled in index (the word is gone). Strike it. The residue is 01-C9. |

## Checked and consistent (not findings)

- **Numbers.**
  - 01's frozen @tbl-f-summary gives diagonal mean 0.8192 and off-diagonal mean 0.6717. These are the $\bar f_d$, $\bar f_o$ behind 00's random-subset expectation (part-introduction-r2:41).
  - The panel floor 0.6719 $=$ mean($\mathbf f$) $= 1 - GD_T$, with $GD_T$ = 0.3281 at 00:366 / `hp-subset-gd`.
  - $N_s$ = 0.7442 $= 1/(2 \times 0.6719)$.
  - The 0.3617 of @tbl-diagonal $= GD_T + GD_{BS}$ = 0.3281 + 0.0336 of 00.
  - 03:194-199 asserts the same 0.3617 against @tbl-diagonal.
- **Transitions and promises (check 6).** The opening says why 01 follows 00 (01:8-22). Every forward promise is kept:
  - @sec-ns (06:180-192);
  - @sec-simulating-crosses flat grid (03, settled);
  - @sec-heterosis / @eq-het-value / @sec-heterosis-flat (05b, settled);
  - the $F_{hom}$/$F_{drift}$ consequence (05, settled);
  - the hand-over to @sec-subdivided (02:18-20).
- **Later chapters' use of 01 (checks 1-3, 8).** These agree with what 01 establishes, under the same conditions:
  - 02:96-104 (panel floor vs base floor, @tbl-panel-floor);
  - 02:830-835 ($N_s = 1/(2\theta_S)$ under census weights);
  - 02b:784-787 and 05:163-166 ($\mathbf G_{0.5}$ ordering only for $\mathbf 1'\mathbf c = 1$; 90:60 also);
  - 03:136-139, 03:533-547;
  - 04c:152;
  - 05:1866-1869;
  - 05b:352-356, 05b:376-380, 05b:550-554 (complete factorial, inbred lines);
  - 06:20-38 (the four inputs; only the first reads $\mathbf f$, matching 01:519-526);
  - 08b:30-32, 08b:268-285 ($\mathbf G\mathbf 1 = \mathbf 0$, singular; $\mathbf G_{0.5}$ exempt);
  - 10:88-90, 12:542-545, 92:156.
- **Assumptions (check 8).**
  - The heterozygous-fraction identity carries A2 and the complete factorial at every reuse.
  - The subset-sum expectation states sampling without replacement.
  - The $\mathbb E[f_{ij}]$ floor cites the assumptions of @eq-hp-ibs-ibd.
  - The independence from $F_{BN}$ is limited to neutral Balding-Nichols divergence.
- **Notation (check 1)** against 90: $\mathbf M^L$, $\mathbf M^H$, $\mathbf X$, $x_{ik}$, $\mathbf G$, $\mathbf Z$, $\mathbf J$, $\mathbf G_{0.5} = 4\mathbf f - 2\mathbf J$ (= $8\mathbf Z_h\mathbf Z_h'/m$, 90:62), $\theta_S$, $N_s$, $s_i$, $F_i$, $F_{BN}$, $p^*_k$ and $d_k$ ("dominance effect") all match. Missing rows ($\overline G_{ii}$, $\mathbf 1_S$, $p_{b,k}$, $q_{b,k}$, $\bar f^L_{AB}$, $GD_S$) are already owed to 90 (THREAD:206).
- **Package claims.**
  - `tests/testthat/test-metrics.R` has the $[0,1]$ bound (lines 15-16), $|\sum G| < 10^{-6}N^2$ (line 30) and `theta_group(all)` = mean($\mathbf f$) (line 37), as 01:527-535 says.
  - 01:519-526 agrees with 00:560-562.

## Inbound `@sec-` citations (self-citations excluded; source: `_quarto.yml` order, `{#sec-}` owners)

No broken `@sec-` targets.

| Chapter | Inbound |
|---|---:|
| index | 0 |
| 00-hybrid-programme | 79 |
| **01-coancestry** | **43** (from 16 files: 02 7, 05b 6, 03 5, 00 4, 06 3, 08b 3, index 2, 02b 2, 04b 2, 05 2, 92 2, 04 1, 04c 1, 10 1, 04g 1, 12 1; by target: sec-coancestry 34, sec-why-not-g 5, sec-f-molecular 4) |
| 02-subdivided | 66 |
| 02b-response | 57 |
| 05b-heterosis-dominance | 120 |
| 03-simulating-crosses | 48 |
| 04-population-sizing | 32 |
| 04b-backcross-introgression | 17 |
| 04c-alphasimr-pipeline | 33 |
| 05-genomic-era | 89 |
| 06-metric-catalogue | 87 |
| 07-choosing-metrics | 102 |
| 08-pipeline-stages | 55 |
| 08b-genomic-prediction | 41 |
| 09-optimal-contributions | 82 |
| 10-combinatorial-selection | 53 |
| 10b-advanced-selection | 55 |
| 04e-mating-design | 96 |
| 04f-sparse-testing | 60 |
| 04g-joint-allocation | 26 |
| 11-plant-literature | 19 |
| 04d-breeding-programme | 30 |
| 11b-diversity-across-cycles | 65 |
| 11c-limits | 23 |
| 12-case-study | 22 |
| 90-notation | 40 |
| 91-package | 0 |
| 92-verification | 7 |
| 93-corpora | 5 |
| 99-references | 0 |

No chapter in the book's chapter list (excluding the preface and appendices) has 0 or 1 inbound citations. `91-package` (0) is an appendix and outside this chapter's scope.
