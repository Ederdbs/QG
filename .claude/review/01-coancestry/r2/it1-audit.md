# 01-coancestry -- round 2, iteration 1: audit

Scope: `book/01-coancestry.qmd` (545 lines, last commit 31c135a; working tree clean for the chapter).
Read-only. Fresh pass: round-1 reports not read. Inputs: `THREAD.md` (01 entry; every Owed item naming 01: 00-C10 at THREAD:92, foundations-C8/part-M3 at THREAD:209), `part-introduction-r2.md` (no new item for 01; it lists 00-C10 as already owed).
Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch01`. Files there: `ch01.R` (purl of the chapter, run against the installed package), `pb.R` (base-frequency check over 20 seeds), `ch01.RData`.

## Findings

**01-R1 (M, owed 00-C10) -- 01 claims as its own a definition and a check that 00 already makes.** `01:232-237`.
- What 01 says: "What this chapter adds is that $F_i$ is numerically the fraction of markers at which $i$ is homozygous, which the chunk below checks".
- What 00 already does: it *defines* the molecular $F_i$ as that fraction (00:647-649). It also asserts $s_i = (1 + F_i)/2$ with `F_hyb <- rowMeans(ctx[["X"]] != 0.5)` on all 625 hybrids, at `tol_id` (00:653-662).
- So the 01 sentence is a tautology given 00's definition. Its check (01:353-354) repeats 00's.
- "The chunk below" is three chunks below (the @tbl-diagonal chunk, 01:349), not the next one (the `deparse` chunk, 01:284).
- What 01 can add, and does not write: the one-line derivation from @eq-f-molecular. $f_{ii} = m^{-1}\sum_k[x_{ik}^2 + (1-x_{ik})^2]$, and the bracket is 1 at a homozygous marker and 1/2 at a heterozygous one. That derivation is what 00:633 points to @sec-f-molecular for.
- Fix:
  - Replace the sentence with that derivation. Cite @sec-hp-inbreeding for the definition and for the check on every hybrid.
  - Name the repeat check "the chunk of @tbl-diagonal repeats it on this chapter's data", or drop the repeated line 354.

**01-R2 (M, owed foundations-C8; part-M3) -- the three base-frequency symbols are still not related to one another.**
- Where the three symbols appear:
  - $p_{b,k}$ at 01:250-252 and 01:450-451: the base of @eq-hp-ibs-ibd, any base.
  - $p^{*}_k$ at 01:377-382: the Balding-Nichols ancestral frequency.
  - $p_{0,k}$ twice. At 01:379 it is "the frozen base ... of the candidate set", i.e. `ctx[["p0"]]`, which is `colMeans(X)` (`R/00_data.R:164,173`). At 01:426 it is Meuwissen et al.'s "base-generation frequency".
- What is stated and what is missing:
  - 01 says $p^{*} \ne p_0$.
  - 00:565-566 says $p_b$ "need not be" $p_0$.
  - Nothing relates $p_b$ to $p^{*}$.
  - Nothing says that the book's $p_0$ (frozen candidate-set frequencies) stands in for Meuwissen's base generation. The symbol at 01:426 is Meuwissen's own: the PDF writes $\mathrm{cov}(\delta p_{t,k}; p_{0,k})$ (Methods, pdf p. 4).
- THREAD:209 forbids asserting $p_b = p^{*}$ until a chunk checks it. I measured it (`pb.R`; read-only, nothing added to the book):
  - (a) Book data, seed 1. The base-population floor at $p_b = p^{*}$ is $m^{-1}\sum_k(p^{*2}_k + q^{*2}_k) = 0.6384$. Against it, $\bar f^L_{AB} = 1 - 0.3617 = 0.6383$ (@tbl-diagonal). Between pools $A_{ij} = 0$ relative to the ancestral population, so this is @eq-hp-ibs-ibd with $p_b = p^{*}$ on the chapter's own table. The panel floor of the same hybrids is 0.6719 (@tbl-panel-floor). That gives the "two floors" two numbers.
  - (b) 20 seeds, teaching scale, hybrid pairs sharing no parent line. Relative to $p^{*}$ these pairs have $A_{ij}/2 = F_{BN}/2$. The observed mean $f_{ij}$ minus $F_{BN}/2 + (1 - F_{BN}/2)\,m^{-1}\sum_k(p^{*2}_k + q^{*2}_k)$ is $-0.00073$ (s.e. over seeds 0.00066, $z = -1.1$). So the relation holds in expectation.
  - (c) $p_0$ against $p^{*}$ over the same 20 seeds: correlation 0.889-0.905, max $|p_{0,k} - p^{*}_k|$ 0.43-0.56. 01's "not the frozen base" is right, and by a wide margin.
- Fix: one sentence and one chunk.
  - The sentence: for the simulated pools, @eq-hp-ibs-ibd holds with $p_b = p^{*}$, $A_{ij}/2 = F_{BN}$ between distinct lines of one pool and 0 between pools; $p_{0,k}$ is the observed counterpart, `ctx[["p0"]]`, which the book uses where Meuwissen et al. use the base generation.
  - Caveat for the chunk: `simulate_lines()` does not return `p_anc`. Re-drawing it with `set.seed(cfg$seed); runif(m, 0.05, 0.95)` couples the chapter to the function's internal draw order. Two cleaner routes: return `p_anc` as an attribute (a package change, for quant-Rwrite), or state the check through the expected heterozygous fraction, $1 - $ base floor at $p^{*}$ = 0.3616 against 0.3617 realised. The chapter already writes that expectation, $2p^{*}_k(1-p^{*}_k)$, at 01:382.

**01-R3 (M) -- 01 attributes the flatness to 03's single-draw grid, which 03 itself says cannot establish it.** `01:384-386`.
- What 01 says: "@sec-simulating-crosses measures the heterozygous fraction flat across its grid of $F_{BN}$, one simulated pair of pools per point."
- What 03 says (03:318-324): "A single draw per point therefore scatters by about ... the figure by itself cannot separate a flat line from a small trend, and the replicate means and the expectation of @sec-heterosis-flat are what carry the flatness".
- The evidence 03 relies on: replicate pairs of pools at the two ends of the grid; paired change 2.2e-6, s.e. 4.0e-4, per the THREAD 03 entry.
- So 01 describes the weak evidence as the measurement and leaves out the strong one.
- Fix: "@sec-simulating-crosses measures it across a grid of $F_{BN}$, one draw per point, and over replicate pairs of pools at the two ends of the grid; the replicate means and the expectation carry the flatness."

**01-R4 (L) -- "What $GD_{BS}$ gains, $GD_T$ loses" lacks "in expectation".** `01:382-384`.
- The trade is exact only in expectation. Under neutral BN divergence $\mathbb E[H_o]$ does not depend on $F_{BN}$, and $H_o = GD_T + GD_{BS}$ on the factorial.
- 05b:606-610 says its sweep shows the two changes "are of the same size, not that they are equal".
- On 03's frozen single-draw grid (@tbl-divergence-grid), from $F_{BN}$ 0.02 to 0.40: $\Delta GD_{BS} = +0.0674$ against $\Delta GD_T = -0.0649$.
- Fix: add "in expectation".

**01-R5 (L) -- the $\sum\mathbf G = 0$ assertion has a tolerance about 1e10 times the achieved residue.** `01:132`.
- The assertion: `abs(sum(G)) < 1e-6 * N^2` = 0.39.
- Achieved: $-4.18\times10^{-11}$, i.e. $1.5\times10^{-15}$ of $\sum|\mathbf G| = 27192$. The tolerance is $9.3\times10^{9}$ times the residue.
- The bound is not set from theory, and a mis-centred $\mathbf G$ whose sum stays below 0.39 would pass.
- 03 asserts the same identity relative to $\sum|\mathbf G|$ (THREAD 03 entry, @tbl-ctx-check).
- Fix: `abs(sum(G)) < 1e-12 * sum(abs(G))` in the chunk.
- What to leave alone: 01:529, which describes the test's own bound (`tests/testthat/test-metrics.R:30`) and is accurate as a description. Tightening the test itself is a quant-Rwrite item, not this chapter's.

**01-R6 (L, check 1) -- design numbers hand-typed in captions, duplicated in code.**
- `01:145`: "1000 random subsets" (code 01:148).
- `01:174`: "$n = 100$", "20000 draws" (code 01:183, 01:185).
- `01:322`: "above 0.30 and below 0.15" (code 01:329-330).
- These are parameters, not results, but a change to the code would leave the caption wrong.
- Fix:
  - Define `n_sub`, `n100`, `n_mc`, `maf_hi`, `maf_lo` in an earlier chunk, and build each caption with `#| tbl-cap: !expr sprintf(...)`. Knitr evaluates `!expr` before the chunk runs, so the variables must exist beforehand.
  - Optionally print the marker counts of the two MAF classes (771 and 611).
- Caption-only edits add or remove no chunk, so no figure is orphaned (the chapter has no figures).

**01-R7 (L) -- the list of frequency-based metrics reads as exhaustive and is not.** `01:522-526`.
- What is missing: `gst()` (`R/01_metrics.R:292-298`), which reads `colMeans(ctx$X[idx, ])` and `colMeans(ctx$X[-idx, ])` and never reads `f`. The standalone `alleles_lost()` (`R/01_metrics.R:188`) appears only as a `freq_metrics()` component.
- What is too broad: "computed from `colMeans(...)` and the frozen base `ctx[["p0"]]`". `theta_from_freq()` and `he_nei()` do not read `p0`. `alleles_lost` reads `maf_pop`, which is $\min(p_0, 1 - p_0)$.
- THREAD:210 records the same omission for the `R/01_metrics.R` header (01-M16); the chapter carries it too.
- Fix:
  - Add `gst()`, or write "for example".
  - Write "and, for `F_hom`, `F_drift` and `alleles_lost`, the frozen base".

## Criteria checked without a finding

1. Numbers in prose. The prose carries no data-derived number. "Above 0.5 for the book data" (01:254) and "every $f_{ij}$ exceeds 0.5" (01:442) are asserted (`min(f) > 0.5`, 01:333, 01:463). Every table value comes from a chunk. Rerun from a purl of the chapter, every value matches the freeze:
   - `sum_G` $-4.179\times10^{-11}$, `Ns_on_G` $-9.349\times10^{15}$, `min_G` $-0.1389$;
   - $N_s$ 0.7442 / 0.6943 / 0.7445;
   - MC 75.7129 against 75.5192, s.e. 0.1065;
   - $\mathbf f$ 0.6448 / 0.8318 / 0.8192 / 0.6717;
   - floor 0.6719, MAF classes 0.5271 / 0.8710;
   - 0.3617;
   - $\mathbf G_{0.5}$ 0.579-1.327.

   The freeze is current: the `hash` in `_freeze/01-coancestry/execute-results/{html,typ}.json` equals md5 of the qmd, `f1988cb8...`. `book/downloads/01-coancestry.R` matches the chapter code line for line, and the `docs/downloads` copy is identical to it.
2. Seeds. `simulate_data()` seeds itself from `book_cfg$seed` (`R/00_data.R:39`, `:127`). `set.seed()` sits immediately before each draw that matters: 3 at 01:147, 1 at 01:175, 11 at 01:184, 2 at 01:461. No AlphaSimR.
3. Identities asserted, each at relative 1e-12 or as a theorem bound:
   - $\sum\mathbf G = 0$ (see R5 for the bound);
   - $N_s \in [1/2, 1]$;
   - $\mathbf 1_S'\mathbf G\mathbf 1_S \ge 0$;
   - the closed-form subset expectation;
   - the literal 5 x 5 double sum against `f`;
   - `f == tcrossprod(cbind(X, 1 - X))/m`. This is an independent route: `molecular_coancestry()` implements @eq-f-matrix with `outer`, not this form;
   - `mean(f)` = panel floor, and the off-diagonal mean from it;
   - $s_i = (1+F_i)/2$; $2(1-\bar s) = 1-\bar F = 1-\bar f^L_{AB}$;
   - $\mathbf G_{0.5} = 4\mathbf f - 2\mathbf J$ and the quadratic-form identity.

   Derivations checked by hand:
   - $\mathrm E[\mathbf 1_S'\mathbf G\mathbf 1_S] = n(N-n)/(N-1)\,\overline G_{ii}$, from the SRSWOR variance of a total;
   - @eq-f-matrix;
   - $(2x_i-1)(2x_j-1)$ summed gives $4f-2$;
   - $\mathbb E[\text{het}] = 2p^{*}q^{*}$;
   - the heterosis = $\sum d_k$ over heterozygous loci.
4. Reads only the installed package; no `book/data`, `report/`, `data/` or `reference/`.
5. Exported and installed: `simulate_data`, `vanraden_G`, `status_number`, `molecular_coancestry`, `theta_group`, `gene_diversity`. The installed bodies are identical to the working tree (`R/00_data.R`, `R/01_metrics.R`), so no install is needed.
6. No chunk is added, removed or relabelled by this audit. The chapter has no figures, and `_freeze/01-coancestry` and `docs/01-coancestry_files` hold none, so nothing can be orphaned. The chunk 01-R2 proposes adds no figure.
7. Monte Carlo. 01:194 asserts the difference within 4 s.e.; at the book seed, $z = 1.82$. Over seeds 1-20: $|z| \le 2.35$, 20/20 pass, sd of $z$ 1.14. The theorem checks (01:153, 01:180) pass on 20/20 seeds. The minimum subset sum at seed 1 is 0.88, far from the $-10^{-8}$ guard.
8. Comparisons. The MAF-class contrast is a deterministic recomputation on one panel, not a replicated comparison. No arm comparison.
9. No `book/data` file is read.

Package claims (01:519-535) verified against the code:
- `theta_group`, `gene_diversity` and `status_number` read `ctx[["f"]]`.
- `ctx[["G"]]` is read by no function in `R/`. Traits come from `vr$Z %*% B`, `R/00_data.R:130`.
- `test-metrics.R` asserts $\mathbf f \in [0,1]$ (lines 15-16), the sum bound (30), and `theta_group(all) == mean(f)` with a value > 0.25 (37, 39).
- Metrics reading `f` directly (`gd_partition`'s `GD_WI_hyb`, `ene`, `ane`, `eff_dim`, `mean_offdiag`) exist, as 01:533-535 says.

Quotations checked against the local PDFs:
- @caballero2002 p. 292, "infinite number of loci ... all the alleles in each locus being different" (pdf p. 4 = journal p. 292).
- @gomezromano2016:
  - the "range from -1 to x" sentence;
  - "tend to be within the valid range";
  - the minor-allele penalty;
  - "non-invertible" from centring;
  - "'natural' interpretation";
  - positive definiteness "should hold" for the Nejati-Javaremi method;
  - "Intuitively ... towards 0.5" (supports "by intuition, not by a measurement");
  - choice "may depend on which of these two objectives";
  - the $\delta$ formula on p. 3.
- @meuwissen2020:
  - "proportional to homozygosity and molecular coancestry (Toro et al., 2014)" on pdf p. 3;
  - the abstract sentence;
  - "pressure to move allele-frequencies toward 0.5" in Materials and Methods (pdf p. 4), with cov < 0 via Supplementary Information 1.

@eding2001 is abstract-level, as the chapter declares.

Cross-references: all 32 `@sec-`/`@eq-`/`@tbl-` targets resolve to a defining file, and all 10 citation keys are in `references.bib`.

## Severity summary

| ID | Severity | Locator | Owner |
|---|---|---|---|
| 01-R1 | M | 01:232-237, 01:354 | 01 (closes 00-C10) |
| 01-R2 | M | 01:250, 01:377-382, 01:426 | 01 (closes foundations-C8 / part-M3); optional `p_anc` export is quant-Rwrite |
| 01-R3 | M | 01:384-386 | 01 |
| 01-R4 | L | 01:382-384 | 01 |
| 01-R5 | L | 01:132 | 01 (test bound: quant-Rwrite, optional) |
| 01-R6 | L | 01:145, 01:174, 01:322 | 01 |
| 01-R7 | L | 01:522-526 | 01 |
