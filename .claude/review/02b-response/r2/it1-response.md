# 02b-response -- round 2, iteration 1 -- response

## Writer

Prose, two caption strings (`cap_sh`, `cap_restr`), one code comment and two
new labelled chunks where a D fix states a new claim (`response-scope`: D2, subset
pairing term and one-locus dominance example; `response-default-weights`: D7,
accuracy dependence of the default weights), both with `stopifnot()`. The whole
chapter and every inline expression knit without error against the installed
`hybdiv` in `scratchpad/ch02b/writer/` (outside `book/`); prose claims with no
chapter chunk were checked there by `chk.R`. Not rendered by quarto.

| ID | Status | Note |
|---|---|---|
| 02b-D1 | fixed | "Where this connects" now states what 11c says: a negative term against the random-selection control, larger early on the index scale, sign and early excess replicated on twenty further draws (11c:681-684); decay not established (11c:628-631, 694-697); the ordering of the two bills and whether the deficit lowers response not established (11c:836-843). The dangling "that cost" is gone. The replication is now said to be of the unconstrained against the random arm (11c: constrained arm not re-run) and the "no trend" is of the size relative to genic variance, as 11c words it. "Twenty" and "cycles 1 to 8" are typed by hand from 11c. Callout: "how its size changes over cycles" replaces "how quickly it decays". 11c not edited. |
| 02b-D6 | fixed (prose); interval and rank inline | (1) "with probability 0.8 at a true mean gap of"; power below 0.8 for smaller and above for larger gaps; at $\delta_{80}$ the rule still passes with probability `p_accept(delta80)` (inline, 0.200); "a detection rule with the error rates above, not a confidence statement". (2) The 2-s.e. "cannot be excluded" sentence replaced by the 95 % $t_{29}$ interval, inline from `rep_seeds`/`gap_se`/`qt()` ([-0.027, 0.039]), normality declared as unchecked. (3) Seed-1 gap, its rank among the 30 (inline `rank()`, with the "largest overprediction" clause conditional on rank 1), and its distance in per-seed s.d. from the mean (inline, 1.45); typicality judged on $s_\delta$, not the s.e. Line 141 points forward to this. Symbols: $\hat\mu_{\text{gap}}$, $\mu_{\text{gap}}$, $n_{rep}$, $s_{\text{gap}}$ replace $\bar g$, true bias $\delta$, $n$, $s$ (D5; $\delta$ is the centring operator of $\delta u_{ik}$). "Excludes nothing at any level" worded as: passing does not by itself exclude a gap of that size; exclusion is read from the interval. Programmer may move the interval/rank into a chunk and add a guard. |
| 02b-D2 | fixed | (a) additivity, inbred lines and complete factorial declared before the derivation; new paragraph "Two restrictions of scope" with @eq-response-subset-var (pairing term, usage-weighted $p^S$) and the dominance restriction; chunk `response-scope`: identity on the 60 selected hybrids, deviation 1.8e-16, largest pairing term 0.032; one locus, $a=d=1$ coded as homozygotes $\mp1$, heterozygote $+1$: variance 0.9216 against 0.5376 at equal $\sum pq$ = 0.32 (0.32/0.32 additive). (b) intro and difference 3 say genic variance, not response. (c) difference 3 and callout carry the next-cycle `run_cycles()` condition (@sec-hp-cycle; `next_pool()` draws parents in proportion to use). "Where this connects" scoped likewise. `index.qmd` item 3 rewritten with the same conditions; item 7 and the 11c-D16 wording untouched. |
| 02b-D3 | fixed | Intro: 02 derives the mixture base, defers the A x B case ("without deriving" for 02's $GD_{BI}$ sentence). Case (a) no longer says 02 defers to here. Callout: $GD_T$ flat only if $GD_{BS}$ rises by exactly the within-pool loss; under drift it rises by half and $GD_T$ falls by the other half (02:700-704). |
| 02b-D4 | fixed | Testers' frequency $\bar v_k$, equal to $p_{Bk}$ only when testers are all of pool B (00:146-157); tester independence conditioned on no dominance and no epistasis, the latter met by `gv` by construction; $u_{ik}$, $v_{jk}$ attributed to @sec-hybrid-programme. |
| 02b-D5 | fixed | $n_{rep}$ for seeds, $\bar g$ only Meuwissen's; restriction matrix $\mathbf Q$ (code argument `R` named once; $R$ is the response); line values replaced by $g^A_i$, $g^B_j$, $s_{ij}$ with $\delta u_{ik}$, $\delta v_{jk}$ (00/90 symbols), so $a_i$, $b_j$ survive only as code names; locus $a_k$ no longer written, $a_j$/$\mathbf a$ is only the economic weight; regression slope $b_{\mathrm{gv}\cdot I}$, residual $\nu$, $e$ only the phenotypic error; Meuwissen's matrix $\boldsymbol\Gamma$ ($\mathbf G$ stays VanRaden's); $H$ split in $g^A_i$, $g^B_j$, $s_{ij}$; "restricted direction" only for columns of $\mathbf Q$; second use of $z$ (z-score) removed from prose. 90 and 09:139 rows are owed (they still write $\mathbf R$). |
| 02b-D7 | fixed | Section rewritten around three stated assumptions: direction (higher-is-better; moisture $+1$ declared the wrong sign for maize harvest moisture, in text and in `cap_sh`); columns documented as predictions, unchecked, phenotypes on the AlphaSimR route (`R/13_alphasimr_bridge.R:196-198`); $a_j = 1/\operatorname{sd}(\xi_j)$, candidate-set dependent. Under the joint BLP, $a_j = 1/(r_j\sigma_{g_j})$; chunk `response-default-weights`: accuracies 0.755, 0.552; $1/\operatorname{sd}(\hat g)$ 0.936, 3.308 against 0.707, 1.826; deviation 1.3e-16. The acquittal now applies only to the joint-predictor case; $\mathbf b = \mathbf a$ stated not to support this particular $\mathbf a$. Values are not changed: the example still uses $\mathbf a = (1,1)$ because 09 quotes it. |
| 02b-D8 | fixed | (1) "usually presented" removed. (2) The property is derived line by line for the multi-trait best linear predictor with known means and covariances; BLUP with estimated fixed effects and estimated covariances stated as not shown; no source added. (3) K&N as 09:126-131: problem statement read in full text by the reference check of @sec-ocs, solution not read; callout agrees. 04c:1400-1401 owed. |
| 02b-D9 | fixed | Difference 2: the budget can be checked on the realised set (`alpha_loss()`); the search prices an overshoot and a returned plan can violate it (09:120-123). |
| 02b-M1 | fixed | Case (a) is the $p_{Ak}=p_{Bk}$ limit of @eq-response-hybrid-var with a back-reference to 02; the repeated derivation and the repeated LD sentence removed (LD point kept in the sentence before the callout). The chunk comment and `dev_mix` print stay for M3. |
| 02b-M4 | fixed (prose); table row is the programmer's | Residual share of the gap, finite-$N$ s.d. against across-seed s.d., skewness not interpreted, $i$ and $\sigma_A$ scope were in place (verified: -0.791 = -0.245 + -0.546, 69 percent; 0.044 against 0.053). Corrected the sign of the "intensity part" definition so the two paragraphs agree. Added that the replicated table does not report the residual. |
| 02b-M5 | fixed | Paragraph after `response-cov-term` states $E[\beta_k\beta_l]=0$ makes the expectation zero for any genotype matrix, so the test says nothing about (i)-(ii). |
| 02b-M6 | fixed | Callout names `eff_dim()`, `ene()`, `ane()`; all weight loci equally and are blind to the sign (invariance of $\mathbf f$ to allele swapping; `chk.R`, 1000 loci swapped: max change of f 0, the three metrics identical, covariance term on the selected set -15.48 against 3.83). |
| 02b-M7 | fixed (prose, inline); table row is the programmer's | Constraint alone forces $\mathbf b \propto (1,-1)'$ (checked with $\mathbf a=(7,-3)$ and another $\boldsymbol\Sigma_P$); example and Monte Carlo test constraint and expected gain, not maximisation; aggregate 2.05 against 1.871 and yield 1.831 against 1.871, inline. "Independent check of the formula" now "check of the expected-gain formula". |
| 02b-M8 | fixed | $\alpha_{\max} \ge \alpha_{\text{trunc}}$ restricts nothing; not the largest attainable loss. |
| 02b-M9 | fixed | In place and equal to 03:37-41. |
| 02b-M10 | fixed in part; rest contested | Fixed: roadmap, $h$/$h^2$, one definition of covariance term/Bulmer effect, pointers for $\theta_S$, $GD$, $N_s$, richness, $F_{hom}$, $F_{drift}$. Not applied: moving deviation listings and error rates, consolidating disclaimers, adding a figure. Evidence: 02b:18-19 "The achieved value is printed next to each identity" (the chapter's stated convention); the error rates are what D6 judges; source disclaimers sit where the claim is made, as the book requires of limitations; a figure needs a new chunk that no D fix requires. |
| 02b-M11 | fixed (prose); code comments and `tol_exact` are the programmer's | Weighted sum, Bulmer restriction (in place); effect-size condition now stated as $\operatorname{Cov}(\beta_k^2, h_k)$ across trait loci, as a sufficient condition; Finding 5 cites @sec-choosing-error. |
| 02b-M2 | open (programmer) | Second `heterosis_gca_sca()` run untouched apart from D5 symbols in its prose. Its prose part ($H$ and "breeding value" undefined in words) is also still open. |
| 02b-M3 | open (programmer) | |
| 02b-M12 | open (programmer) | |
| 02b-B1 | fixed | Footnote covers both Falconer citations. Still unverified at full text. |
| 02b-B2 | fixed | Bulmer restricted to selection that reduces phenotypic variance; primary unread, disclosed. Bulmer (1974) not added (optional, not in the bib). |
| 02b-B3 | contested (no action) | it1-refs: "No action needed beyond what the chapter discloses"; the text says both papers were not read. Remains UNVERIFIED. |
| 02b-B4 | fixed | Through D8(3). |
| 02b-B5 | fixed | Property derived in the text for known means and covariances, scope limited; Henderson (1975) not cited because not read. |
| 02b-B6 | contested (optional) | The claim is carried by the chapter's Monte Carlo (finite-$N$ 1.771 against 1.774); Burrows (1972) not read, not cited. |
| 02b-C1, C9 | fixed | D3. |
| 02b-C2 | fixed | M1. |
| 02b-C3, C14, C15 | fixed | D4; 05b and 90 locations owed. |
| 02b-C4 | fixed | D1. |
| 02b-C6 | fixed | D8; 04c owed. |
| 02b-C7 | open (programmer) | M2. |
| 02b-C8 | fixed | D2, including `index.qmd` item 3; 05b:513-514 owed. |
| 02b-C10, C11, C12 | fixed | D5; 90 rows owed. |
| 02b-C13 | fixed | M9. |
| 02b-C16 | fixed | M8. |
| 02b-C5, C17, C18 | not edited | Owed to 90, 08, 04c (verdict: do not block 02b). |

## Owed beyond the verdict's list (created by these edits)

- `90`: rows 608-632 still write $\mathbf R$ and $\mathbf C = \boldsymbol\Sigma_G\mathbf R$ (now $\mathbf Q$); new $\boldsymbol\Gamma$, $p^S_{Ak}$, $p^S_{Bk}$.
- `09`: 09:139 calls the restricted direction $\mathbf R$.
- `04c`: the Step 8 paragraph citing "What `weights = NULL` is assuming" states optimality for BLUP predictions without the known-means, joint-predictor scope and says @sec-response does not treat the phenotypic case, which it now names.

## Programmer

Chunks knit and the single chapter renders (HTML and Typst, in
`scratchpad/ch02b/prog/`, outside `book/`; about 4 s of R); the regenerated
`downloads/02b-response.R` and `02-subdivided.R` run top to bottom. All new
assertions are deterministic (fixed draws, exact identities at `tol_exact`). No
change under `R/`. The book itself was not rendered: `_freeze` and `docs/` are stale.

| ID | Status | Note |
|---|---|---|
| 02b-R1 | fixed | Writer (D1). Checked against 11c: replication seeds 101-120, "cycles 1 to 8" (11c:628, 662). Both numbers stay typed. |
| 02b-R2 | fixed | `\\\\,` in `cap_breeders`, `cap_restr` and `cap_toy` (02:542, that one change only). Scratch render: HTML gives `\(i\,r\,\sigma_A\)`, Typst `i thin r thin sigma_A`; the old form gave `i,r`. |
| 02b-R3 | fixed | Writer (D4); "as in the chunk below" removed with the second run (M2). |
| 02b-R4, M2 | fixed | Second `heterosis_gca_sca()` run, `cap_gca`, @tbl-response-gca-sca, `seed_d`/`d_mean`/`d_sd` removed (nothing cited the table); one pointer to @sec-heterosis-gca-sca. `H` is gone; "breeding value" glossed in words. Owed: `90:646` ("$H$ in @sec-response is...") is now stale; the THREAD 02b "Establishes" numbers (9.064/8.673/20.376, 0.238/0.228/0.535) not edited. |
| 02b-R5, R6, R7, R12, R13 | fixed | Writer (D3, M8, M9, M11). |
| 02b-R8, M3 | fixed | `dev_mix` is now Var(x_k) = pA qA / 2 on the A x A factorial genotypes (1.4e-16); `gd_partition()` on all hybrids asserts GD_T, GD_WI = 0, GD_BI = GD_WS, GD_BS (5.6e-16). Comment and sentence rewritten. |
| 02b-R9, M12 | fixed | `n_tester`, `c_prop`, `k_gap`, `power`, `level`, `k_z`, `k_mc` in `cfg`, inlined; `delta80` renamed `delta_pow`; "seed 4" gone with M2. |
| 02b-R10, M12 | fixed | `stopifnot()` on "overpredicts", on b not proportional to a, and on the worked share within 2 s.d. ("spread, not an effect"). |
| 02b-R11, M11 | fixed | `tol_exact` comment: 9e4 products, sqrt(n) eps = 7e-14, worst case 2e-11 stated; tolerance unchanged. No literal `@sec-` left in code comments. |
| 02b-R14 | fixed | Writer (`@sec-choosing-error`); code comments as above. |
| 02b-D6 | fixed | Chunk now computes `gap_ci` (equal to `t.test()`), `rank_1`, `z_1`; guards: seed-row gap equals the single-draw table, gap > 0, above the mean. [-0.027, 0.039], rank 1 of 30, 1.45 s.d. |
| 02b-M4 | fixed | Replicated table has intensity and residual parts (means -0.001, 0.008), sum asserted (6.0e-16); sentence saying the table omits the residual replaced; caption extended; "the last condition of the `stopifnot()`" is the chapter's claim. |
| 02b-M7 | fixed | Rows for expected gain in yield and in the aggregate genotype (2.0501 / 1.8706), guard restricted < Smith-Hazel; caption extended; forced (1, -1) direction asserted, also at another `a` and Sigma_P; code `R` renamed `Q`. |
| D5 (code) | fixed | Residual `e` renamed `nu`. |
| Writer's prose-only claims | fixed | New chunk `response-recoding`: f unchanged and covariance sign reversed with the first 1000 markers swapped (1.1e-15), one sentence added; `response-scope` asserts 1 - theta_S = GD_WS + GD_BS at usage-weighted frequencies (5.6e-17), one sentence added. |
