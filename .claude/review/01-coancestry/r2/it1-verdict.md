# 01-coancestry -- round 2, iteration 1 -- verdict

Text judged: `book/01-coancestry.qmd` (545 lines, md5 f1988cb8ba920bf1cc53c802517f4ed4 = freeze hash).
Inputs consumed: it1-audit (01-R1..R7), it1-refs (01-B1..B7), it1-continuity (01-C1..C10),
it1-nature (advisory, 01-X1..X33), it1-panel (advisory, 01-P1..P17), THREAD.md (read only).
Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch01` (`v2.R`, `v_ch01.R`).

```
VERDICT: REJECTED
```

## DISQUALIFYING FAILURES

- **01-D1 [criteria 1, 5, 7] `01:74` (heading), `01:16-19`, `01:85`, `01:166-170`, `01:201-211` (callout), `01:481-492`, `01:505` and `01:513` (tbl-matrix-roles caption and `Use` column) -- "The VanRaden matrix ... cannot measure diversity" is wider than what the chapter shows, and contradicts the chapter's own objects, a later chapter and a cited source.**
  (Upholds 01-X1, 01-X15, 01-X25, 01-P1, 01-P4, the drift half of 01-P2, the `p_k = p_0` half of 01-P12, 01-B4 for the attribution; 01-C9 for index.)
  - What is shown is correct: $\mathbf 1'\mathbf G\mathbf 1 = 0$ over the set that fixed $\mathbf p$, so substituting $\mathbf G$ for $\mathbf f$ in $\theta_S$, $GD_S$ or $N_s$ over that set gives zero or a divergence; on a subset the quadratic form is not a coancestry.
  - What is not shown, and is false as stated: that $\mathbf G$ carries no diversity information. The centring vector of `ctx[["G"]]` is exactly `ctx[["p0"]]` (max abs difference 0; `vanraden_G(2*X)$G` equals `ctx[["G"]]` exactly). Hence, from $\mathbf Z'\mathbf 1_S = 2n(\mathbf p_S - \mathbf p_0)$, $(2n^2)^{-1}\mathbf 1_S'\mathbf G_{SS}\mathbf 1_S = \sum_k (p_{S,k} - p_{0,k})^2 / \sum_k p_{0,k}q_{0,k}$ for every $S$: the ratio-of-sums form of $F_{drift}$ against the frozen base. Verified to 7.4e-16 over 2000 random subsets of random size. Over 2000 sets of 40 its correlation with `freq_metrics()`'s `F_drift` is 0.998 (with $\theta_S$ on $\mathbf f$: 0.614). Truncation on the index (n = 40) gives 0.081 against a random median of 0.010. The zero at $S$ = candidate set is also what `F_drift` returns there (0 exactly), so the zero of @tbl-g-sums is the drift of the base from itself, not evidence of a defect peculiar to $\mathbf G$.
  - The callout (`01:204-209`) says "the reference moves with the set". For the object the chapter actually computes, $\mathbf G$ built once on the $N$ hybrids and indexed by $S$ (`01:123`, `01:176-188`), it does not. "Any matrix whose centering constant is estimated from the same data whose diversity you are measuring" applies identically to `F_drift` at $S$ = candidate set, which `01:493-495` presents as the lens $\mathbf f$ fails to pin.
  - `01:168-170` says the subset quantity "measures the subset against the sample's own frequencies". Those frequencies are `ctx[["p0"]]`, the frozen base of `F_drift`; the chapter never says so, and never says what the quantity is.
  - Contradiction with `05:34-37` ("If you constrain $\tfrac12\mathbf c'\mathbf G\mathbf c$ using a VanRaden $\mathbf G$, you are constraining drift"), `05:175` (drift lens = `G_VR2, G_VR1`) and `05:466-467` ($F_{drift}$ "is exactly the quantity constrained when `G_VR2` goes into the optimiser").
  - `01:85` calls the sample-centred matrix "VanRaden's first parametrisation" with no qualifier, while `05:1859-1862` states that the sample centring "is this book's construction, not claimed to be @vanraden2008's". The failure rests entirely on that centring.
  - The source the chapter cites against $\mathbf f$ manages diversity with VanRaden matrices. Meuwissen et al. (2020) abstract, the sentence immediately after the one quoted at `01:484-486`: "When genomic relationship matrices were based on drift, following VanRaden and as in GCTA, drift was low at the expense of a high rate of increase in homozygosity" (local PDF). Gómez-Romano et al. (2016, p. 13), next to the "intuition" sentence the chapter reports, say the cross-product matrices "will attempt to keep the gene frequency unchanged". The chapter promises at `01:390-394` to report what each source says. It reduces the second to "the choice ... depends on the objective" and omits the first.
  - **Ruling on 01-X1 / 01-P1: UPHELD.** The defensible claim, as a scope (not wording):
    1. A $\mathbf G$ centred on the frequencies of the set it is computed on cannot be substituted for $\mathbf f$ in any coancestry formula: $\theta_S$, $GD_S = 1 - \theta_S$, $N_s$, and therefore the $\alpha$ budget.
    2. Over that whole set its total is identically zero.
    3. On a subset of it, the same quadratic form is not a coancestry. It is a drift measure of the subset's allele-frequency displacement from the candidate-pool frequencies, which are `ctx[["p0"]]`: the ratio-of-sums counterpart of $F_{drift}$, the lens $\mathbf f$ does not pin.
    4. The book's restriction of $\mathbf G$ to prediction is a convention, a choice of lens (CLAUDE.md design decision, not under review). It is not a demonstrated incapacity of $\mathbf G$.
  - **Same wording elsewhere, with owner:**
    - `book/index.qmd:28-34` "zero and divergent by construction, and carry no information about the set" (owner **index**, earlier: fix now; also closes 01-C9).
    - `book/08b-genomic-prediction.qmd:271-272` "the reason $\mathbf G$ cannot measure diversity" (owner **08b**, Owed).
    - `R/00_data.R:89-91` roxygen of `vanraden_G()`, "It cannot measure diversity ... meaningless", and the generated `man/vanraden_G.Rd` (owner **programmer**).
    - THREAD.md:174 and :181, the 01 entry ("why the VanRaden $\mathbf G$ cannot measure diversity", "the reference moves with the set") (owner **orchestrator**, after the fix).
    - Checked and compatible as convention statements, no change required: `90-notation.qmd:47` and `91-package.qmd:127` ("prediction only"); `R/00_data.R:107,150`; `12-case-study.qmd:543-545` (diversity computed on $\mathbf f$, never on a centred $\mathbf G$); `05` (already states the drift reading).

- **01-D2 [criteria 6, 7] `01:412-422` -- invertibility reported on one side; $\mathbf f$ is as singular as $\mathbf G$ on the chapter's data.** (Upholds 01-X2, 01-X18, 01-P3.)
  - The chapter reports Gómez-Romano et al.'s "positive definiteness should hold" for allelic similarity. It omits the sentence that follows on the same page: "However, in practice ... non-positive definite", and the inverse "may not exist" when sibs share haplotypes or when SNPs are fewer than candidates (local PDF, p. 12).
  - It then closes on $\mathbf G$ being singular, "which is the non-invertibility the authors name". A reader concludes that $\mathbf f$ escapes the objection.
  - On the book data, with eigenvalues above $10^{-8}\lambda_{max}$: rank($\mathbf f$) = 49, rank($\mathbf G_{0.5}$) = 49, rank($\mathbf G$) = 48, all of order 625. Smallest eigenvalue of $\mathbf f$ $-4.3\times10^{-13}$.
  - This is the known limit that `05:1847-1866` (@eq-era-rank) and `08b:283-289` state. In 01 the limit is omitted exactly where the two matrices are contrasted on invertibility.

- **01-D3 [criterion 1] `01:492-495` -- "A constraint on $\theta_S$ computed from $\mathbf f$ pins the homozygosity lens only", with the reader sent to @sec-genomic-era for $F_{hom}$.** (Upholds 01-X9 and the managed-panel part of 01-X17.)
  - $\theta_S$ fixes $m^{-1}\sum_k(p_{S,k}^2+q_{S,k}^2)$, i.e. the unweighted panel-mean heterozygosity $GD_S$ (identity checked to 1e-16).
  - It does not fix $F_{hom} = 1 - m^{-1}\sum_k p_{S,k}q_{S,k}/(p_{0,k}q_{0,k})$ (`R/01_metrics.R:226`), which weights loci by $1/(p_0q_0)$. Over 2000 random sets of 40 (seed 9), cor($\theta_S$, $F_{hom}$) = 0.78. Among 1254 pairs whose $\theta_S$ differ by less than $2\times10^{-6}$, $F_{hom}$ differs by up to 0.0152, against a total $F_{hom}$ range of -0.0042 to 0.0290.
  - @sec-genomic-era's lens table (`05:168-176`) puts $F_{hom}$ in the homozygosity lens, so the natural reading of the sentence is false on the book data.
  - The sentence also drops the restriction that the quotation four lines above carries ("for the panel used for management, but not for unmanaged neutral loci").
  - Propagation, owner **programmer**: `R/01_metrics.R:199-203` (roxygen, "pins `F_hom`") and `R/11_stage2.R:148-151` (printed message "F_hom is what the constraint pins"). `09:47-49`, `07:988` and `12:158` define the pinned lens as $\theta$/$GD$/$\alpha$ and are consistent; no change is owed there.

- **01-D4 [criteria 1, 3, 5] `01:368-386` -- the Balding-Nichols paragraph states a realised quantity as independent of divergence, and attributes the flatness to evidence that 03 says cannot carry it.** (Upholds 01-X6, 01-X29, the `01:373-374` part of 01-X28, 01-P5, 01-P6, 01-R3, 01-R4, 01-C3.)
  - (a) `01:373-374`: "It is not set by how far apart the heterotic pools are". The antecedent is the realised identity $2(1-\bar s) = 1 - \bar f^L_{AB}$, a between-pool quantity of the draw. Only its expectation, $2p^*_k(1-p^*_k)$, is free of $F_{BN}$, and the qualifier arrives two sentences later.
  - (b) `01:382-384`: "What $GD_{BS}$ gains, $GD_T$ loses" is true in expectation only. 05b:606-610 says so, and on 03's single-draw grid the changes are +0.0674 against -0.0649 (audit).
  - (c) `01:384-386`: "@sec-simulating-crosses measures the heterozygous fraction flat across its grid of $F_{BN}$, one simulated pair of pools per point". `03:315-318` says the single-draw grid "cannot separate a flat line from a small trend". There, the 200 replicate pairs (paired change 2.2e-6, s.e. 4.0e-4) and the expectation carry the flatness. 01 cites the evidence 03 disowns and omits the evidence it relies on.
  - (d) The trade in (b) rests on $H_o = GD_T + GD_{BS}$. 01 calls the same 0.3617 "heterozygous fraction" and never names it $H_o$, the metric 00 defines (`00:489-491`) (01-C3, renamed metric).

- **01-D5 [criterion 7] `01:219`, `01:243-247` -- Caballero & Toro (2002) attribution.** (Upholds 01-X8, 01-X19 (attribution part), 01-B1, 01-B2.)
  - The chapter writes that they "state that molecular and pedigree coancestry give the same result **only if** the base population has ...". The source (p. 292, local PDF) gives a sufficient condition: "will gave exactly the same results ... **if** there is an infinite number of loci in the base population with all the alleles in each locus being different".
  - The chapter's next inference ("which biallelic markers cannot satisfy") needs the necessity that the authors did not state.
  - The definition of molecular coancestry by identity in state, cited as p. 292 at `01:219`, is on p. 291.

- **01-D6 [criterion 2] `01:41-46`, `01:343-347` -- markers are treated as the causal loci, undeclared.**
  - "The value 1 appears exactly at markers where the two lines differ ... heterosis ... is the sum of the dominance effects $d_k$ ... over exactly these loci". And at `01:345-347`, the markers where the parents agree are loci that "contribute no dominance effect to heterosis".
  - Both hold only if the marker panel is the set of loci carrying $d_k$, or is in complete LD with it.
  - A5 (`00:29-35`) declares biallelic markers and LE, not markers = QTL. 00 states markers = QTL only for its combining-ability example (`00:40-43`). The chapter declares A2 and biallelic markers (`01:13-14`) and not this.
  - (Upholds 01-X13.)

## NON-DISQUALIFYING OBSERVATIONS

- **01-M1** `01:8-12`, `01:232-237`, `01:353-354`
  - "What this chapter adds is that $F_i$ is numerically the fraction of markers at which $i$ is homozygous". 00 already defines $F_i$ so (`00:647-649`) and asserts $s_i=(1+F_i)/2$ on every hybrid (`00:656-662`). The opening at `01:8-11` itself says 00 defined it.
  - "The chunk below" is the @tbl-diagonal chunk, three chunks later.
  - The opening credits @sec-hp-popgen with the pointer to @eq-hybrid-dosage, which sits in @sec-hp-cycle (`00:107`).
  - (01-R1, 01-C1, 01-C8, 01-X10, 01-P11; owed 00-C10.)
- **01-M2** `01:76`, `01:250-252`, `01:312-316`, `01:377-380`, `01:426`, `01:449-451`
  - The base and frequency symbols are not related to one another:
    - $p_{b,k}$ (any base);
    - $p^*_k$ (the BN ancestral frequency);
    - $p_{0,k}$, used both for `ctx[["p0"]]` (`01:379`) and for Meuwissen's base generation (`01:426`);
    - the frequency set to 0.5, written $p_{0,k}$ at `01:426` and $p_{b,k}$ at `01:450`;
    - $p_k$ against 00's $\bar p_k$ for the same set frequency.
  - The audit's measurement (`pb.R`: base floor at $p^*$ 0.6384 against $\bar f^L_{AB}$ 0.6383; 20-seed check $z=-1.1$) shows the missing relation can now be stated with a check, as THREAD:209 requires.
  - (01-R2, 01-C2, 01-C7, 01-P12 except the part carried by D1; owed foundations-C8/part-M3; secondary 90.)
- **01-M3** `01:253-255`, `01:310-317`, `01:453-455`
  - "Panel floor" names a mean. 81.0 % of off-diagonal entries lie below it (0.6719), and so does min $\mathbf f$ (0.6448).
  - `01:453-455` grounds "$\mathbf G_{0.5}$ is not zero for unrelated individuals" on this mean, where the expectation for unrelated pairs is the base-population floor.
  - At `01:253-255` a minimum above 0.5 is offered as "consistent with" a floor $\ge 1/2$. It could hardly be inconsistent.
  - (01-X3, 01-X27, 01-P13.)
- **01-M4** `01:449-455`
  - "The constant that @eq-g05 removes is $\mathbf G_{0.5} = 4(\mathbf f - \tfrac12\mathbf J)$" names a matrix as the constant.
  - "That is why $\mathbf 1'\mathbf G_{0.5}\mathbf 1$ does not vanish" is unconditional. In fact $\mathbf 1'\mathbf G_{0.5}\mathbf 1 = (2N^2/m)\sum_k(2p_k-1)^2$ (268605 both ways on the book data), which vanishes when every $p_k = 0.5$. What the fixed convention removes is the identical vanishing.
  - (01-X4, 01-X22, 01-X28 part, 01-P9.)
- **01-M5** `01:166`, `01:195-197`, `01:343`, `01:441-442` -- statements with the wrong subject:
  - "It is $n^2$ times the scaled squared distance" follows the expectation but is an identity of the realised $\mathbf 1_S'\mathbf G\mathbf 1_S$.
  - The comment "exact given sum(G) = 0" belongs to the equality with `E100`, not to `E100_exact`.
  - "The value 0.5 is the minimum of the diagonal" reads as observed; the observed diagonal is 0.8038-0.8318.
  - "The range in @tbl-g05-range is positive" is said of a range.
  - (01-X5, 01-X28 part, 01-P15.)
- **01-M6** `01:424-430`, `01:473-479`
  - "The two derivations ... are independent" is asserted without support. The second route is one sentence of Meuwissen et al. citing Toro et al. (2014) plus this chapter's algebra, and the bibliography shows shared authors (Toro, Villanueva, Fernández, Woolliams).
  - The source says "proportional"; the chapter derives an affine map and does not reconcile the two.
  - The paper writes `GVR0.5` (p. 3) and `G0.5` (pp. 4, 6), not only the former.
  - (01-X7, 01-X16, 01-X20, 01-P10.)
- **01-M7** `01:519-526`
  - "`ctx[["G"]]` appears only where traits are predicted": no `R/` function reads it, and `03:497` and `05:1878` read it for diagnostics.
  - `theta_from_freq()` and `he_nei()` do not read `p0`; `alleles_lost` reads `maf_pop`. `gst()` is omitted.
  - (01-R7, 01-X12, 01-P14.)
- **01-M8** `01:132`, `01:529-530`
  - The bound `1e-6 * N^2` (0.39) is $9\times10^9$ times the residue ($-4.18\times10^{-11}$), and the prose calls it "floating-point tolerance". A $10^{-4}$ shift of every centring frequency passes (panel).
  - 03 already uses a bound relative to $\sum|\mathbf G|$.
  - (01-R5, 01-P8; the test bound itself is programmer, optional.)
- **01-M9** `01:255-256`, `01:317-339`
  - The MAF-class panels are selected on the same hybrids' frequencies, so the move of the mean (0.527 / 0.871) is by construction (ascertainment). Random panels of the same sizes give 0.6714 (s.d. 0.0038, 771 markers) and 0.6717 (s.d. 0.0055, 611), 100 draws each, seed 4.
  - The prose does not separate the two, and the table omits the marker counts.
  - (01-P7, 01-X14 part, 01-X32 part, AUD-09.)
- **01-M10** Notation:
  - $k$ indexes alleles in the allelic-similarity formula (`01:396-399`) and markers elsewhere;
  - $O(n^2m)$ is used for an $N\times N$ matrix (`01:264`, `01:280`) while $n$ is the subset size;
  - $\mathbf 1\mathbf 1'$ is $N\times m$ in @eq-g05 but $\mathbf J = \mathbf 1\mathbf 1'$ is $N\times N$;
  - $i$ indexes lines in $M^L_{ik}$ and hybrids in $x_{ik}$.
  - (01-X14, 01-X23, 01-X33, 01-P16.)
- **01-M11** Cross-references:
  - `01:115-118` gives $N_s\in[1/2,1]$ to @sec-ns only, although 00 states and asserts it (`00:832-838`, `00:525-526`).
  - `01:495-496` sends $F_{hom}$/$F_{drift}$ to @sec-genomic-era only, although 00 defines them (`00:682-693`).
  - "Measured where those metrics are reported" (`01:496-497`) names no section.
  - (01-C6, 01-X24, pointer part of 01-X31.)
- **01-M12** `01:43-46` -- $d_k$ is glossed as at first use. 00 defines it (`00:142-145`) and is not cited. (01-C5, secondary to the 05b item.)
- **01-M13** `01:9`, `01:217-218`, `01:242` -- three wordings for IBS ("by state", "*by state*", "in state"). (01-C4.)
- **01-M14** `01:87-94`
  - The text says `vanraden_G()` "returns a list holding $\mathbf G$, $\mathbf Z$ and $\mathbf p$". The chunk prints `args()`, which renders `function (M)` and `NULL`.
  - Unlike $\mathbf f$, no chunk checks `ctx[["G"]]` against @eq-vanraden-g. It does match: max abs deviation 0.
  - (01-X11, args part of 01-X32.)
- **01-M15** `01:85-87` -- "the right matrix for GBLUP" is unqualified. The matrix is additive, and the book's hybrids carry dominance (05b). (01-X21.)
- **01-M16** `01:390-394`, `01:481-497`
  - The section promises "what each says against it". It omits Meuwissen et al.'s comparative result, that IBD-based matrices "limited both drift and the homozygosity-based rate of inbreeding to their target values" (abstract).
  - It also omits the setting: repeated-generation GOC, not one round of F1 selection.
  - (Rest of 01-X17; IBD part of 01-P2.)
- **01-M17** `01:248-252`
  - The relation $\mathbb E[f_{ij}] = A_{ij}/2 + (1-A_{ij}/2)\times$ floor is stated on the very page the chapter cites (C&T 2002 p. 292, "$1-\bar f_m = (1-\sum p_k^2)(1-\bar f)$", crediting Caballero & Toro 2000) with "not without problems". It is credited only to @sec-hp-ibd.
  - (01-B3; the relation itself is derived and checked in 00.)
- **01-M18** `01:545` -- the generated footer says "install `hybdiv`, and run it". The script calls `knitr::kable`, and knitr is only in `Suggests` (`DESCRIPTION:30`). Book-wide; owner **programmer** (`book/scripts/make_downloads.R`). (01-P17.)

Eighteen non-disqualifying observations: the accumulation alone would also reject.

## RULINGS ON THE ADVISORY IDS

| ID | Ruling |
|---|---|
| 01-X1 | Upheld -> 01-D1 (the Meuwissen drift sentence included) |
| 01-X2 | Upheld -> 01-D2 |
| 01-X3 | Upheld -> 01-M3 |
| 01-X4 | Upheld -> 01-M4 |
| 01-X5 | Upheld -> 01-M5 |
| 01-X6 | Upheld -> 01-D4 |
| 01-X7 | Upheld -> 01-M6 |
| 01-X8 | Upheld -> 01-D5 (page). The relation and caveat part -> 01-M17 |
| 01-X9 | Upheld -> 01-D3 |
| 01-X10 | Upheld -> 01-M1 |
| 01-X11 | Upheld -> 01-M14 |
| 01-X12 | Upheld -> 01-M7 |
| 01-X13 | Upheld -> 01-D6 |
| 01-X14 | Upheld -> 01-M10 (notation) and 01-M9 (marker counts) |
| 01-X15 | Upheld -> 01-D1. Its sub-point on `01:230-231` is dismissed: "a negative value is a symptom of the wrong matrix" is said of what is stored as $\mathbf f$, which is correct |
| 01-X16 | Upheld -> 01-M6 (non-disqualifying: the chapter disclaims proof at `01:477-479`, and no conclusion rests on the independence) |
| 01-X17 | Upheld. The managed-panel restriction -> 01-D3; the IBD comparison and setting -> 01-M16 |
| 01-X18 | Upheld -> 01-D2 |
| 01-X19 | Upheld -> 01-D5 (page, "only if"), 01-M17 (relation and caveat) |
| 01-X20 | Upheld -> 01-M6 |
| 01-X21 | Upheld -> 01-M15 |
| 01-X22 | Upheld -> 01-M4 |
| 01-X23 | Upheld -> 01-M10 |
| 01-X24 | Upheld -> 01-M11 |
| 01-X25 | Upheld -> 01-D1 |
| 01-X26 | Dismissed. $\theta_S$ and $N_s$ are defined in 00 (@sec-hp-ibd), which the chapter cites at first use. $\mathbf f$ is a forward reference within the chapter. The $N_s$ table serves to check the interval, as stated |
| 01-X27 | Upheld -> 01-M3 |
| 01-X28 | Upheld -> 01-M5, 01-M4, and 01-D4 for the `01:373-374` antecedent |
| 01-X29 | Upheld -> 01-D4 |
| 01-X30 | Dismissed. Gloss density is style. "Gram matrix", "affine" and "positive definite" are standard for the stated readership. Not a content failure |
| 01-X31 | Pointer part upheld -> 01-M11. "End with a plain rule" and "move test coverage" dismissed (style and structure) |
| 01-X32 | `args()` part -> 01-M14; marker counts -> 01-M9. Row labels in code names dismissed: form, quant-editor's |
| 01-X33 | Upheld -> 01-M10 |
| 01-P1 | Upheld -> 01-D1 |
| 01-P2 | Upheld. Drift and G-R objective -> 01-D1; IBD -> 01-M16 |
| 01-P3 | Upheld -> 01-D2 |
| 01-P4 | Upheld -> 01-D1 (the attribution is also under NOT VERIFIED) |
| 01-P5 | Upheld -> 01-D4 |
| 01-P6 | Upheld -> 01-D4 |
| 01-P7 | Upheld -> 01-M9 |
| 01-P8 | Upheld -> 01-M8 |
| 01-P9 | Upheld -> 01-M4 |
| 01-P10 | Upheld -> 01-M6 |
| 01-P11 | Upheld -> 01-M1 |
| 01-P12 | Upheld. $p_k = p_0$ -> 01-D1; the symbol relations -> 01-M2 |
| 01-P13 | Upheld (the "consistent with" part) -> 01-M3. The two-pool objection is dismissed: relative to the ancestral base $p^*$ the relation holds in expectation (audit 01-R2(b), $z = -1.1$ over 20 seeds) |
| 01-P14 | Upheld -> 01-M7 |
| 01-P15 | Upheld -> 01-M5 |
| 01-P16 | Upheld -> 01-M10 |
| 01-P17 | Upheld -> 01-M18 (programmer, book-wide) |

House reports:
- 01-R1 -> M1; 01-R2 -> M2; 01-R3 -> D4; 01-R4 -> D4; 01-R5 -> M8; 01-R7 -> M7.
- 01-R6 is dismissed: the captions agree with the code today, and the risk of later drift is a form matter for quant-editor.
- 01-B1 -> D5; 01-B2 -> D5; 01-B3 -> M17; 01-B4 -> D1 and NOT VERIFIED; 01-B5 and 01-B6 -> NOT VERIFIED (non-decisive).
- 01-B7 is dismissed: @eq-balding-nichols carries @balding1995 one step away.
- 01-C1 -> M1; 01-C2 -> M2; 01-C3 -> D4; 01-C4 -> M13; 01-C5 -> 05b (Owed), secondary M12; 01-C6 -> M11; 01-C7 -> M2; 01-C8 -> M1; 01-C9 -> index (fix now, with D1); 01-C10 -> 07 (Owed).

## WHAT WAS VERIFIED

- **Chapter numbers.** Ran `v_ch01.R` (purl of the chapter, package via `pkgload::load_all` on the repo root, `book_cfg` = 25+25 lines, m = 2000, seed 1; chunk seeds 3, 1, 11, 2). Every `stopifnot` passed, and every value equals the freeze:
  - `sum_G` -4.179e-11, `Ns_on_G` -9.349e15, `min_G` -0.1389;
  - $N_s$ 0.7442, 0.6943, 0.7445;
  - MC 75.7129 against 75.5192, s.e. 0.1065 ($z$ = 1.82);
  - $\mathbf f$ 0.6448 / 0.8318 / 0.8192 / 0.6717;
  - floor 0.6719, MAF classes 0.5271 / 0.8710;
  - 0.3617 three ways;
  - $\mathbf G_{0.5}$ 0.579-1.327.
  - Freeze hash = source md5 (f1988cb8...).
- **G centring and the subset identity** (`v2.R`):
  - `max|vanraden_G(2X)$p - ctx$p0|` = 0, and `ctx[["G"]]` equals `vanraden_G(2X)$G` exactly.
  - $(2n^2)^{-1}\mathbf 1_S'\mathbf G\mathbf 1_S = \sum(p_S-p_0)^2/\sum p_0q_0$: max abs deviation 7.4e-16 over 2000 random subsets of random size (seed 5).
  - n = 40, 2000 sets (seed 9): cor(G form, `F_drift`) 0.998; cor(G form, $\theta_S$) 0.614. Truncation 0.0814 (`F_drift` 0.0834); random median 0.0103.
  - Whole population: `F_drift` = `F_hom` = 0.
- **$\theta_S$ vs $F_{hom}$** (same run): cor 0.782. Of the 1254 pairs with $|\Delta\theta_S| < 2\times10^{-6}$, max $|\Delta F_{hom}|$ = 0.0152. $F_{hom}$ range -0.0042 to 0.0290. $\theta_S - m^{-1}\sum(p_S^2+q_S^2)$ = -1.1e-16.
- **Ranks** (eigenvalues > 1e-8 max): $\mathbf f$ 49, $\mathbf G$ 48, $\mathbf G_{0.5}$ 49; min eigenvalue of $\mathbf f$ -4.3e-13.
- **$\mathbf 1'\mathbf G_{0.5}\mathbf 1$** = 268605 = $(2N^2/m)\sum(2p_k-1)^2$.
- **Panel mean.** 81.0 % of off-diagonal entries are below 0.6719. Diagonal range 0.8038-0.8318. MAF classes keep 771 and 611 markers. Random panels of those sizes: 0.6714 (s.d. 0.0038) and 0.6717 (s.d. 0.0055), 100 draws each, seed 4.
- **Algebra by hand:**
  - $\mathrm E[\mathbf 1_S'\mathbf G\mathbf 1_S] = n\bar G_d + n(n-1)\bar G_o$, with $\bar G_o = -\bar G_d/(N-1)$ from $\sum\mathbf G = 0$, giving $n\bar G_d(N-n)/(N-1)$: correct.
  - $\mathbf Z'\mathbf 1_S = 2n(\mathbf p_S-\mathbf p)$, giving the drift identity above.
  - @eq-f-matrix, @eq-g05, and $2p^*q^*$ expected F1 heterozygosity: correct.
- **Sources, local PDFs** (pdftotext):
  - Meuwissen 2020 abstract: the sentences following the quoted one (drift-based/VanRaden; IBD-based limited both). `GVR0.5` on p. 3, `G0.5` later.
  - Gómez-Romano 2016 p. 12: "However, in practice ... non-positive definite"; the inverse "may not exist" (sibs, fewer SNPs than candidates). P. 13: cross-product matrices "attempt to keep the gene frequency unchanged".
  - Caballero & Toro 2002: the IBS definition on p. 291; "if" (not "only if") and the $1-\bar f_m$ relation with "not without problems" on p. 292.
- **Package and test claims:**
  - `test-metrics.R:15-16` ([0,1] bound), `:30` (`1e-6 * N^2`), `:37-39` (`theta_group` = mean f, > 0.25).
  - `R/01_metrics.R:201` and `R/11_stage2.R:148-151` say theta/alpha "pins F_hom".
  - `ctx[["G"]]` is read in `03:497` and `05:1878`.
  - knitr is in `Suggests` only.
- **Cross-chapter text read:**
  - `03:309-318` (single draw cannot separate flat from trend);
  - `05:34-37`, `05:168-176`, `05:455-467`, `05:1847-1866`;
  - `08b:271-289`;
  - `00:22-43` (A1-A8; markers = QTL only in the combining-ability example);
  - `index.qmd:28-34`; `09:47-49`; `12:543-545`; `90:47`; `91:127`.

## NOT VERIFIED

- 01:85 "VanRaden's first parametrisation" with $p_k$ estimated from the population at hand. Full text of @vanraden2008 is unavailable (refcheck 01-B4: publisher 403, USDA copy unreachable, no PMC). This is **decisive**: the section heading names the VanRaden matrix. It is already carried by 01-D1 through the inconsistency with `05:1859-1862`. The full text would settle the attribution.
- Falconer & Mackay ch. 14 content for heterosis $=\sum d_k$ over differing loci (01-B5). The locator is consistent; the content is unread. Non-decisive: 05b derives it.
- Malécot (1948) gloss "relative to a base population" (01-B6); Lindgren et al. (1997), abstract level only; Eding & Meuwissen (2001), abstract level, as declared; Nejati-Javaremi et al. (1997) primary text (the formula as reproduced by Gómez-Romano, as declared); Toro et al. (2014), via Meuwissen only. All non-decisive.
- The Typst PDF and the rendered HTML of 01 were not regenerated. `devtools::test()` was not run; the test assertions were read, not executed.

## OPEN IDS BY OWNER

- **Writer, `book/01-coancestry.qmd`:**
  - disqualifying: 01-D1, 01-D2, 01-D3, 01-D4, 01-D5, 01-D6;
  - non-disqualifying: 01-M1, 01-M2, 01-M3, 01-M4, 01-M5, 01-M6, 01-M7, 01-M8 (chunk bound and prose), 01-M9, 01-M10, 01-M11, 01-M12, 01-M13, 01-M14, 01-M15, 01-M16, 01-M17.
- **Writer, earlier chapters, fix now:**
  - `index.qmd:28-34`: the D1 propagation, which also closes 01-C9.
  - `00:13` "by state" (note from 01-C4, optional).
- **Programmer:**
  - `R/00_data.R:89-91`, roxygen of `vanraden_G()`, then `devtools::document()` (D1 propagation).
  - `R/01_metrics.R:199-203` and `R/11_stage2.R:148-151`, "pins F_hom" (D3 propagation).
  - `tests/testthat/test-metrics.R:30`, the bound relative to $\sum|\mathbf G|$ (01-M8, optional).
  - `book/scripts/make_downloads.R` footer, knitr (01-M18, book-wide).
  - Already owed from THREAD:210: the `R/01_metrics.R:2-4` header.
- **Owed to later chapters:**
  - 08b `08b:271-272` (D1 propagation);
  - 05b `05b:35` (01-C5);
  - 07 `07:88-89` (01-C10);
  - 90 (rows for $p_{b,k}$/$q_{b,k}$ already owed at THREAD:206; `90:725` IBS wording, 01-C4).
- **Orchestrator:** THREAD.md:174 and :181. The 01 entry records "cannot measure diversity" and "the reference moves with the set"; it must follow the D1 fix.
- **User arbitration:** none needed for the verdict. The VanRaden full text (NOT VERIFIED) remains open.
