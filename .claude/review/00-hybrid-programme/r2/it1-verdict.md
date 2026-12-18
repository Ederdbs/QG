# 00-hybrid-programme -- round 2, iteration 1 -- verdict

Text judged: `book/00-hybrid-programme.qmd` (765 lines, branch `review-round2`). Inputs consumed: `it1-audit.md` (00-R1..R12),
`it1-refs.md` (00-B1..B4), `it1-continuity.md` (00-C1..C10), `it1-nature.md` (advisory, 00-X1..X35), `it1-panel.md`
(advisory, 00-P1..P11); `THREAD.md` read only. Every decisive number below was recomputed in
`/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/verdict/`
(`ch00v.R` = fresh `knitr::purl` of the chapter, `checks.R`), never with `book/` as working directory.

```
VERDICT: REJECTED
```

## DISQUALIFYING FAILURES

- **00-D1** [criteria 1, 5] `00:121-128`, the GCA formula quoted from @sec-mating-estimation -- (merges 00-R11, 00-C1 (00's part), 00-X24, nature AUD-01)
  The text says @sec-mating-estimation writes the GCA as $\sum_k[a_k + d_k(1-2p_{Bk})]\,\delta u_{ik}$, "evaluated at **pool B's** frequencies $p_{Bk}$". 04e does not write that: @eq-mating-gca (04e:265-271) uses $\bar v_k$, the mean over the tester lines *of the factorial*, "not over the pool", and 04e:280-282 shows that the pool's frequencies break the identity. In 00, $p_{Bk}$ is fixed at 00:368-369 as the frequency among the lines of pool B, so the formula as printed gives one and the same GCA against both halves of pool B. That contradicts the chunk 6 lines later, which gets correlation 0.859 between the halves. `heterosis_gca_sca()` (`R/13_dominance.R:182,186`) uses the tester set's own frequencies. $\delta u_{ik}$ is "centred" with no mean named.
  Recomputed: with each half's own frequencies, the formula reproduces `g1` exactly (max |diff| 0). With whole-pool-B frequencies it misses `g1` by up to 2.997 and `g2` by up to 2.766 (s.d. of `g1` 5.897).

- **00-D2** [criterion 2] `00:119-128`, `00:157-161` (also `00:72-74`), the genetic model behind the combining-ability claims -- (merges 00-P2, 00-X14, the model part of 00-X23, the scale part of 00-C5)
  "Without dominance ($d_k \equiv 0$) the GCA of a line is the same against every tester set" and "with $d_k \equiv 0$ it would not depend on the testers" need a model with no epistasis. That assumption is used and not declared: A1-A8 as restated (00:22-35) do not contain it, and 00 states no genotypic-value model. 01:42, 05b:93 and 05b:976 state "no epistasis"; this chapter comes first and does not.
  Derivation: add a term $e\,u_{ik}v_{jl}$ ($k \neq l$). Its mean over the testers $j$ is $e\,u_{ik}\bar v_l$, and centring over the lines $i$ gives the row effect $e\,(u_{ik} - \bar u_k)\,\bar v_l$. That depends on the testers' $\bar v_l$ with every $d_k = 0$.
  The scale of $a_k$, $d_k$ is also not fixed (homozygotes $\pm a_k$; 04e:273 gives $a_k(u+v-1) + d_k(u+v-2uv)$). Yet 02b:540-543 cites @sec-hybrid-programme for "the two homozygotes, worth $\pm a_k$ there".

- **00-D3** [criteria 1, 4] `00:164-171`, the stated reason why an additive part can lower the tester-half correlation -- (merges 00-P1, 00-X1)
  "because on 25 lines the realised additive part is not orthogonal to the difference between the two dominance parts" is not the mechanism. Write $h$ for the additive part, $v_1 \approx v_2 = v$ (the text's own condition), $c = \mathrm{cov}(g_1,g_2)$, $s = \mathrm{cov}(h, g_1+g_2)$ and $\delta = \mathrm{cov}(h, g_1-g_2)$. Then $\mathrm{cor}(h+g_1, h+g_2) = (c + \mathrm{var}\,h + s)/\sqrt{(v + \mathrm{var}\,h + s)^2 - \delta^2}$.
  A non-zero $\delta$ (the non-orthogonality the text invokes) shrinks the denominator and *raises* the correlation. With $\delta = 0$ the correlation falls iff $\mathrm{var}\,h + s < 0$. The condition is therefore neither necessary nor sufficient, and it points the wrong way. Recomputed on the chapter's objects:
  - $h \perp (g_1 - g_2)$ (cov $-3\times10^{-17}$) lowers the correlation to 0.652;
  - $h \perp (g_1 + g_2)$ with $\mathrm{cov}(h, g_1 - g_2) = 4.87$ raises it to 0.877 (base 0.859).
  The conclusion that 0.859 is not a lower bound stands. The causal explanation given for it is wrong.

- **00-D4** [criteria 1, 2] `00:86-89` -- (merges 00-X2, 00-X17)
  "Either route delivers a line with no heterozygous locus" follows directly on $F^{(6)} = 0.9844$. Selfing reaches $F = 1$ only in the limit. After six selfings, a plant heterozygous at 100 unlinked loci has probability $(63/64)^{100} = 0.207$ of no residual heterozygous locus. A2 (00:24-25) says "selfing to fixation", an idealisation. The sentence states it as a property of the route, and the exact identities the chapter builds on that "fact" ($GD_{WI} = 0$, $F_{(ab)} = f^L_{ab}$) hold for selfed lines only under that idealisation, which is not said.

- **00-D5** [criteria 2, 5] `00:215-218` and the caption of @fig-hp-cycle (`00:225`), how the S4 budget reaches the next cycle -- (00-X12)
  The claim that "the choice made at S4 under $\alpha_{\max}$ acts on within-pool diversity in the next cycle" holds only if recycling is driven by usage in the selected commercial hybrids. The sentence calls this "the book's model". The caption presents it as "one cycle of a two-pool hybrid programme", with loss "at S4 ... through line usage, in the next cycle's pools".
  The chapter's own account of recycling (00:200-202, "lines that prove themselves in cross") and the scheme it names (tester-based modified RRS, 00:208-210) recycle on testcross merit. The book's other cycle model (04c:1843-1864) recycles elites on mean testcross phenotype and forms the commercial set only from the last cycle's elites, so there no S4 choice founds a later pool.
  The recycling rule on which the S4-to-next-cycle link depends is not stated as an assumption of that link, and "the book's model" is not the only cycle model in the book.

- **00-D6** [criterion 5] `00:325-326` against `00:189-190` -- (merges 00-X6, 00-P11)
  S4 is defined as the preface's problem, selection of $n_{sel}$ under $\alpha_{\max}$ (00:189-190), and 00:216-218 depends on that budget acting at S4. Then 00:325-326 states as a property of the programme that "at S3 and S4 lines and hybrids are truncated on merit". The same stage carries two incompatible descriptions, and the text does not say which setting the second one describes. 08 records no S4 rule for the ledger that the next sentence cites.

- **00-D7** [criteria 3 (provenance), 5] `00:327-333`, the loss ledger -- (merges 00-P5, 00-X7, 00-X18, nature AUD-03)
  "In the end-to-end simulation of @sec-stages ... where the largest share of the loss falls" contradicts the section it reports on twice.
  - 08:742-746: the ledger is a "cached result of an external simulation study; the code ... is not in this repository, they cannot be regenerated here". "Read from a cached table" does not say external or non-reproducible, and "the end-to-end simulation of @sec-stages" presents it as the book's own.
  - 08:763-766 and 08:849-853: each share is "a share of a sum of re-based proportional losses (which do not add), not of an end-to-end loss". 00 calls it a share of "the loss" of an "end-to-end" simulation.
  The ordering itself (S2 largest under `UC only`) agrees with 08. The quantity and the provenance do not.

- **00-D8** [criteria 6, 5] `00:345-355`, the report of @kadoumi2025 -- (merges 00-R1, 00-R8, 00-X19, the estimator part of 00-X29, and the refcheck advisory on Weir & Cockerham)
  (a) The survivor-sample limit is omitted. The authors write that before era 3 the genotypes "only reflect selected parental inbreds actively used in the current breeding program", and that diversity in eras 0-2 "may differ substantially" in either direction (Discussion; full text in scratchpad `kadoumi.txt`, l. 152; 11:380-383). The starting values 00 quotes (F_ST 0.178, NSS $H_e$ 0.371) are era-0 values. 08:310 and 11:386 send the reader to @sec-hp-cycle for "the numbers and their limits", so the omission lands where the book says the limits are.
  (b) "$F_{ST}$ ... rising from 0.178 to 0.223" is Weir & Cockerham's estimator (Kadoumi Methods, "Weir and Cockerham fixation index ... as implemented in PLINK"). The chapter uses the book's symbol for it with no qualifier, then fixes $F_{ST}$ as $GD_{BS}/GD_T$ at 00:578-579 and rules at 00:583-584 that two $F_{ST}$ forms are never read against each other. One symbol names two estimators in one chapter.
  (c) "with SS stable" omits the qualification 11:371-375 carries: the SS share of markers with MAF < 0.05 rose by 20.76 %.

- **00-D9** [criterion 7] `00:211-212` -- (00-B1)
  "cite @comstock1949 for the scheme" misreports Kadoumi et al. They cite Comstock et al. (1949), with three later papers, for the scheme's *outcome*: "a distinct heterotic structure ... and increased genetic differentiation (Comstock et al. 1949; Menz Rademacher et al. 1999; Hinze et al. 2005; Edwards 2011)" (scratchpad `kadoumi.txt` l. 7, matching refcheck). The tracing to @hull1945 is correct.

- **00-D10** [criteria 2, 5] `00:18-20`, `00:29-32`, the restated A5 -- (merges 00-R3, 00-C6, 00-X5, 00-X16, 00-P8)
  00 says it restates the A1-A8 that @sec-era-programme declares. Its A5 reads "markers neutral and biallelic ... in linkage equilibrium within pool". 05's A5 (05:109-140) differs on both points:
  - it states that "the statement 'markers are neutral' is not made without that qualification";
  - it limits linkage equilibrium to "the *founding draw*", because "lines recycled under A3 share ancestors".
  00:37-42 repairs neutrality in a separate paragraph, but the bullet labelled A5 still asserts what A5 withholds, and the founding-draw limit is absent from a chapter that describes recycling. No number of 00 is affected (all use founding draws). The defect is the assumption list a reader carries forward.

- **00-D11** [criteria 1, 5] `00:530-534`, $s_i = (1 + F_i)/2$ -- (merges 00-P9, 00-X9)
  $s_i = f_{ii}$ is the molecular (identity-in-state) self-coancestry, and "identical" at 00:531 does not say in which sense. $F_i$ is sent to @sec-hp-inbreeding, whose definition at 00:540-541 is the identity-by-descent probability. The molecular counterpart (00:542-543) gets no symbol of its own. Read as the chapter defines $F_i$, the identity is false.
  Example: a non-inbred individual in Hardy-Weinberg proportions (IBD $F_i = 0$) would have $s_i = 0.5$. Its molecular $f_{ii}$ is $(1 + \overline{p^2+q^2})/2$, i.e. $(1 + 0.635)/2 = 0.818$ at the base of `hp-ibs-ibd` (`ibs_base` = 0.6352). The chunk asserts the molecular version only (00:556). 01:234 already writes "molecular $F_i$"; 00 does not.

- **00-D12** [criterion 1] `00:572-576`, $F_{hom}$ -- (merges 00-R2, 00-X4, 00-P3)
  "the proportional loss of expected heterozygosity against the same base", with "$F_{hom}$ reads the $H_e$ of that pool", describes $1 - \bar H_S/\bar H_0$, a ratio of means. The quantity the book computes is a mean of per-marker ratios over markers polymorphic in the base: $1 - m'^{-1}\sum_k p_kq_k/(p_{0k}q_{0k})$ (`R/01_metrics.R:216,226`; @eq-era-fhom). These are different estimators, and the per-marker standardisation is what 05 studies.
  Recomputed on `S_div`: code $-0.006969$ against ratio of means $-0.004666$ over the 1934 base-polymorphic markers.

- **00-D13** [criteria 1, 5] `00:581-584`, "the second near twice the first" -- (merges 00-R4, 00-C3, 00-X3, 00-X15, 00-X27, 00-P4)
  For two pools of equal weight (always the case for a set of A x B hybrids), $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST}$ exactly.
  Derivation: with $D = 1 - \theta_{AB}$ and $x = \theta_w - \theta_{AB}$, $\bar\theta = (\theta_w + \theta_{AB})/2$, so $F_{ST} = (x/2)/(D - x/2) = F^{\text{btw}}/(2 - F^{\text{btw}})$.
  The ratio lies in $[1, 2]$ and is near 2 only at weak divergence. 08:185-198 states the identity and its range (1.96 to 1.59). Recomputed on this chapter's data: $F_{ST}$ 0.1024, $F^{\text{btw}}_{ST}$ 0.1858, ratio 1.8142 = $2 - F^{\text{btw}}_{ST}$. The unconditional "near twice" is wrong at the divergences the book simulates and looser than the chapter it summarises.

- **00-D14** [criterion 5] `00:225`, caption of @fig-hp-cycle against `00:198` -- (merges 00-X10, the caption part of 00-X31)
  The caption says "grey: the stages that act on A x B crosses". One of the two grey boxes is "A x B crosses in trials" (`00:247-248`), i.e. testing in cross, which 00:198 states "[is] not [a] stage". The caption contradicts the text on the one distinction 00:195-198 is written to make. The triangle positions and the alt text (the rest of 00-X31) are form and belong to `quant-editor`.

## NON-DISQUALIFYING OBSERVATIONS

- **00-M1** `00:72-74` (00-R9, 00-X8). "Divergence ... adds to that value only where it falls on loci with dominance: under neutral divergence expected heterosis does not move." As a necessary condition the sentence is correct. The colon makes it read as divergence that adds and then adds nothing. The step that reconciles the two (the divergence term gains what the shared term loses, 05b:768-773) and the alignment condition (@sec-heterosis-alignment) are not given.
- **00-M2** `00:380-384` (00-P7, 00-X26). "Neither of the two sets ... is in those proportions" is true at set level for these data. The reason given for the hybrid set (each A allele paired with a B allele) does not imply a departure. In the complete factorial the per-locus heterozygote excess is $(p_A - p_B)^2/2$, which is zero at the 185 of 2000 teaching markers with $p_A = p_B$ (identity residual $1.5\times10^{-16}$).
- **00-M3** `00:340-343` (00-P6, 00-X35). "$GD_{BS}$ ... rises in every run of @sec-cycles" holds as a net change, cycle 15 above cycle 0: trajectory 15/15, injection 10/10, maxuse 15/15, selector 4/4. It does not hold as a monotone rise: monotone in 14/15, 5/10, 15/15 and 3/4 runs. The quantity logged is the $GD_{BS}$ of the 60 selected hybrids at unequal line usage (11b C10, 11b:198-200), and the sentence does not say which set.
- **00-M4** `00:557-561`, `00:665-672`, `00:628-629` (00-P10, 00-X28).
  - The `hp-f-hybrid` comment says "the text reports these values", but the prose after it reports neither the deviation nor the asserted $\theta_S = \mathbf w'\mathbf f^L\mathbf w$, which appears only in code until "a quadratic form" at 00:729-731.
  - The no-selfing recursion that supplies an expected value exists only as a code comment, with symbols ($c_t$, `within_t`) that appear nowhere in the prose.
- **00-M5** `00:105-106`, `00:211-213`, `00:359-361` (00-X11, 00-X20, 00-X32; 00-B4 for context). Provenance notes from the review process ("an attribution not verified for this book", "cited here for its title and existence only") sit in the running exposition. The remark on the publication window of 11's corpus has no use in this chapter. They are honest disclosures, not a criterion-7 failure.
- **00-M6** Whole chapter (00-X22, the flow part of 00-X29, 00-X34, the readability remainder of 00-X23).
  - Several terms appear in the first half without a pointer to their definitions, which come in the second half: the inbreeding coefficient and IBD (00:79-82), drift (00:335), $F_{ST}$ (00:346) and $H_e$ (00:352).
  - "Heterosis" and "dominance" are used without a definition.
  - $H_t$ is called "the expected heterozygosity" and then placed inside $\mathbb E[\cdot]$ (00:600-606), so "expected" has two senses.
  - $\bar p_k$ is "a group mean" at 00:369 and "the frequency in $S$" at 00:398.
- **00-M7** `00:145-146` (00-R7). `gca_err < 1e-10` is an absolute tolerance, below the naive rounding bound of the row means ($m\varepsilon\max|H_1| \approx 1.7\times10^{-10}$), while every other exact identity uses the chapter's relative `tol_id`. It passes because rounding errors cancel (observed $3.7\times10^{-13}$), and the bound grows with $m$.
- **00-M8** `00:182-183`, @tbl-hp-stages (00's part of 00-C7). The caption promises "the chapters of this book that treat it", but S2 lists only @sec-stages, while 04 (sizing, 04:23-25), 05b (usefulness criterion, 05b:1435) and 04e (04e:119-122) place themselves at S2.
- **00-M9** `00:590` (00's part of 00-C2). The drift subsection, the most cited part of the chapter by equation, has no section label. 11b:642 therefore cites @sec-hp-inbreeding for a sentence that is in the drift subsection.
- **00-M10** `00:286-304` (00-C9). The Monte Carlo check of $(1/n - 1/N)(\bar f_d - \bar f_o)$ duplicates @tbl-catalogue-bias (06:820-850) on the same 625 hybrids. What 00 alone adds is the selected-subset contrast.
- **00-M11** `00:714-718` (00-X21). "Most theory for managing diversity under selection ... was developed for a randomly mating population of non-inbred individuals" quantifies over a literature and is supported by two citations of one group.

The 11 non-disqualifying failures also reject on their own (three or more).

## Ruling on the advisory IDs

| ID | Ruling |
|---|---|
| 00-X1 | Upheld as **00-D3** (mechanism). The mean-zero part is dismissed: draws of $a_k \sim N(1, 0.2^2)$ also raise the correlation (mean 0.950, 0/2000 below 0.859), so the tendency claim does not hinge on it here, and D3 already covers the paragraph. |
| 00-X2 | Upheld, **00-D4** |
| 00-X3 | Upheld, **00-D13** |
| 00-X4 | Upheld, **00-D12** |
| 00-X5 | Upheld, **00-D10** |
| 00-X6 | Upheld, **00-D6** |
| 00-X7 | Upheld, **00-D7** |
| 00-X8 | Upheld as **00-M1**. Not D: "only where" states a necessary condition, which is correct. |
| 00-X9 | Upheld, **00-D11** |
| 00-X10 | Upheld, **00-D14** |
| 00-X11 | Upheld as **00-M5**. The "verify or remove" demand is dismissed: the attributions are declared unverified, non-decisive, and refcheck classes 00-B4 as honest. |
| 00-X12 | Upheld, **00-D5** |
| 00-X13 | Dismissed. The chapter makes no claim about the direction of the loss under merit selection, so there is no unsupported claim. Adding a truncation example is a suggestion. (Context, not a finding: `sel_truncation(ctx, 20)` gives GD 0.2859 against a random-subset mean of 0.3209.) |
| 00-X14 | Upheld, **00-D2** |
| 00-X15 | Upheld, **00-D13** |
| 00-X16 | Upheld, **00-D10** |
| 00-X17 | Upheld, **00-D4** |
| 00-X18 | Upheld, **00-D7** |
| 00-X19 | Upheld, **00-D8**. The "not restricted to commercial hybrids" part is dismissed: 00:349-350 is conditional ("between inbred parents"), and the mean over all SS x NSS pairs is the $H_o$ of the complete factorial, which is the quantity named. |
| 00-X20 | Upheld as **00-M5** |
| 00-X21 | Upheld as **00-M11**. The S1-S4 status part is dismissed: 00:174-176 says the names are those of @sec-stages. |
| 00-X22 | Upheld as **00-M6**. Restructuring the chapter is not required. |
| 00-X23 | Split. The model part goes to **00-D2**, the $\delta u_{ik}$ centring to **00-D1**, the rest to **00-M6**. |
| 00-X24 | Upheld, **00-D1** |
| 00-X25 | Dismissed. $GD_{BS}$ is defined by pointer to @eq-gd-partition and @caballero2002 under the chapter's declared policy (derivations stay where they are used, 00:15-16), and $H_o = GD_T + GD_{BS}$ is asserted in code. |
| 00-X26 | Upheld as **00-M2** |
| 00-X27 | Ratio part upheld, **00-D13**. The parse part is dismissed (style). |
| 00-X28 | Upheld as **00-M4** |
| 00-X29 | Estimator part upheld, **00-D8**. The flow part is upheld as **00-M6**. |
| 00-X30 | Dismissed. Table form and column naming belong to `quant-editor`. |
| 00-X31 | Caption part upheld, **00-D14**. The triangle positions and alt text are dismissed (figure form, `quant-editor`). |
| 00-X32 | Upheld as **00-M5** |
| 00-X33 | Dismissed. It asks for motivation that the preface and @sec-response own; no claim of 00 is affected. |
| 00-X34 | Upheld as **00-M6** |
| 00-X35 | Upheld as **00-M3** |
| 00-P1 | Upheld, **00-D3** |
| 00-P2 | Upheld, **00-D2** |
| 00-P3 | Upheld, **00-D12** |
| 00-P4 | Upheld, **00-D13** |
| 00-P5 | Upheld, **00-D7** |
| 00-P6 | Upheld as **00-M3**. Not D: the claim is true as a net change, and $GD_{BS}$ is defined at 00:405-406 as the usage-weighted partition of the hybrid set's parents, which is what 11b logs. |
| 00-P7 | Upheld as **00-M2** |
| 00-P8 | Upheld, **00-D10** |
| 00-P9 | Upheld, **00-D11** |
| 00-P10 | Upheld as **00-M4** |
| 00-P11 | Upheld, **00-D6** |

Audit and refcheck items not mapped above:
- 00-R5 and 00-R6 are dismissed. The partition sum and the $N_s$ bound are true: residual 0; $N_s$ 0.744 (all hybrids) and 0.746 (`S_div`); the bound is derived line by line at 00:707-709.
- 00-R10 and 00-R12 are dismissed. The single draw is declared, and the hand-typed literature values match the source.
- 00-B2 and 00-B3 are under NOT VERIFIED.
- 00-B4 is context for 00-M5.

## Continuity items: owners

| ID | Owner | What stays open |
|---|---|---|
| 00-C1 | **04e** (symbol for the factorial's line frequencies; which "pool" its warning at 04e:280-282 means); **05b** (05b:975-977 quotes the same $p_{Bk}$ form); **00** through 00-D1 | open |
| 00-C2 | **04** (04:1061) and **04c** (04c:800) retarget to @sec-hp-cycle; **00** labels the drift subsection (00-M9); **11b** (11b:642) retargets once the label exists | open |
| 00-C3 | **00**, through 00-D13 | open |
| 00-C4 | **08** (08:114) and **11** (11:289): "derives" is attributed to @sec-hp-cycle; the derivation is 02's | open |
| 00-C5 | **02b** (02b:540-543 cites 00 for a $\pm a_k$ scale 00 does not fix); **00** through 00-D2 if 00 fixes the scale | open |
| 00-C6 | **00**, through 00-D10 | open |
| 00-C7 | **00** (column, 00-M8); **04e** (04e:1620-1624 calls a CDmean choice "stage S3", which 00 defines as per-se selection) | open |
| 00-C8 | **08** (08:716-717 omits @sec-genomic-prediction from the S4 row) | open |
| 00-C9 | **06** keeps the check; **00** through 00-M10 | open |
| 00-C10 | **01** (01:234-236 claims as new a check 00 already makes, 00:550-556) | open |

## Final list of open IDs

- **Writer (00):** 00-D1 to 00-D14, and 00-M1 to 00-M6, 00-M8, 00-M10, 00-M11.
- **Programmer (00):** 00-M7 (tolerance in `hp-gca-tester`) and the chunk-comment part of 00-M4. Any change to the chunks requires a re-purl (`make_downloads.R`) and a re-render of 00 (html + typst freeze), since `docs/` and `_freeze` are current.
- **00-M9:** the label is the writer's.
- **Other chapters:**
  - 00-C1: 04e, 05b
  - 00-C2: 04, 04c, 11b
  - 00-C4: 08, 11
  - 00-C5: 02b
  - 00-C7: 04e's part
  - 00-C8: 08
  - 00-C9: 06 (no action; it keeps the check)
  - 00-C10: 01

## WHAT WAS VERIFIED

All in `scratchpad/verdict/`.

- **Package identity.** The installed `hybdiv` equals the worktree for the 12 functions used (`deparse` compare: `simulate_data`, `simulate_lines`, `molecular_coancestry`, `heterosis_gca_sca`, `gene_diversity`, `he_nei`, `gd_partition`, `sel_greedy`, `sel_truncation`, `line_weights`, `freq_metrics`, `build_ctx`): all TRUE.
- **Chapter echoes reproduced** by a fresh purl run, at the chapter's seeds:
  - GCA: correlation 0.8587, top-5 shared 3, `gca_err` 3.7e-13;
  - GD: candidates 0.32809; random mean 0.32087 (s.e. 0.000132, expected 0.32095); random max 0.32512; diversity greedy 0.32962;
  - heterozygosity: $H_e$(pool A) 0.2953, $H_o$ 0.36169, $H_e$ 0.32809;
  - IBS: full sibs 0.72642 (exp. 0.72637), unrelated 0.63509 (exp. 0.63516);
  - drift: 0.5971 / 0.6116 / 0.3458 against 0.5987 / 0.6131 / 0.3487.
- **00-D1.** The `heterosis_gca_sca()` source uses the tester set's `colMeans(V)`. Each half's own frequencies reproduce `g1` exactly (0); whole-pool frequencies miss `g1` by up to 2.997 and `g2` by 2.766 (s.d. 5.897).
- **00-D3.** Constructed additive parts: $h \perp g_1 - g_2$ gives correlation 0.652; $h \perp g_1 + g_2$ with $\mathrm{cov}(h, g_1 - g_2) = 4.87$ gives 0.877. Over 2000 zero-mean draws (seed 99, additive variance equal to the mean dominance-part variance): mean 0.928, 0.55 % below 0.859. Algebra written out in D3.
- **00-D4.** $1 - 0.5^6 = 0.984375$; $(1 - 0.5^6)^{100} = 0.207$.
- **00-D11.** `ibs_base` 0.6352, so molecular $s_i$ for a non-inbred HW individual is about 0.818, not 0.5. The mean diagonal of the hybrid $\mathbf f$ is 0.819.
- **00-D12.** `freq_metrics(S_div, ctx)["F_hom"]` = $-0.006969$; ratio of means $-0.004666$ (1934 markers).
- **00-D13.** $F_{ST}$ 0.10240, $F^{\text{btw}}_{ST}$ 0.18578, ratio 1.81422 = $2 - F^{\text{btw}}_{ST}$ (agrees to 7 digits). Partition sum residual 0.
- **00-D7.** 08:742-746 and 08:763-766 / 849-853 read: external, not reproducible, re-based shares that do not add.
- **00-D5.** 04c:1843-1864 read: elites by mean testcross phenotype are recombined; only the last cycle's elites form the commercial set.
- **00-D8 and 00-D9.** Kadoumi et al. full text (scratchpad `kadoumi.txt`, from PMC12397178 via refcheck): survivor-sample paragraph (l. 152), W&C $F_{ST}$ in PLINK (l. 53, 119, 123), Comstock et al. 1949 cited for the outcome (l. 7). 08:310 and 11:386 cite 00 for the limits.
- **00-D10.** 05:109-140 read.
- **00-M2.** 185 markers with $p_A = p_B$; heterozygote excess $= (p_A - p_B)^2/2$ to $1.5\times10^{-16}$.
- **00-M3.** GD_BS net and monotone counts recomputed from `book/data/cycles_{trajectory,injection,maxuse,selector}.csv`: end > start 15/15, 10/10, 15/15, 4/4; monotone 14, 5, 15, 3.
- **Identities checked by hand, no finding:**
  - the random-subset bias $(1/n - 1/N)(\bar f_d - \bar f_o)$ (from $\theta_N = \bar f_d/N + (1 - 1/N)\bar f_o$);
  - @eq-hp-gd;
  - @eq-hp-ibs-ibd;
  - @eq-hp-drift and the per-copy WF argument for the selfing block ($2n$ iid copies) and the DH pool ($n$);
  - $\Delta F$ for a DH pool as $(\mathbb E\theta_{t+1} - \theta_t)/(1 - \theta_t)$ = the fraction of $H_t$ lost;
  - $N_s \in [1/2, 1]$ (values 0.744, 0.746);
  - the selfing/filial-index convention ($F_{t+1}$ has $F^{(t)}$);
  - $F_{(ab)} = f^L_{ab}$ for 0/1 lines.
- **Continuity items confirmed in their owners' text:** C2 (04:1061, 04c:800, 11b:642), C4 (08:114, 11:289), C5 (02b:540-543), C7 (04e:1620-1624), C8 (08:716-717), C9 (06:823-842), C10 (01:234-236).

## NOT VERIFIED

- **00-B2:** that @eding2001 use the form of @eq-hp-ibs-ibd. Their full text was not reachable here (refcheck UNVERIFIED). Not decisive: the equation itself is verified by the chapter's Monte Carlo and by the hand derivation. Reading Eding & Meuwissen (2001) would verify it.
- **00-B3:** that the $g$, $s$ notation is @griffing1956's. UNVERIFIED by refcheck; not decisive (notation credit only). Reading Griffing (1956) would verify it.
- **00-B4:** @comstock1948 for Design II. Declared unverified in the text itself; not decisive.
- **Falconer & Mackay chapter locators** (ch. 1, 3-4, 5): checked by refcheck against the table of contents only; not decisive.
- **11b's live runs** (as opposed to the cached csv files) for the GD_BS trajectory of 00-M3: not re-executed. Re-rendering 11b would verify them.
