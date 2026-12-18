# 02b-response -- round 2, iteration 1 -- verdict

Text judged: `book/02b-response.qmd` (932 lines, working tree of `review-round2`, no diff against HEAD).
Inputs consumed: it1-audit (02b-R1..R14), it1-refs (02b-B1..B6), it1-continuity (02b-C1..C18),
it1-nature (advisory, 02b-X1..X44), it1-panel (advisory, 02b-P1..P12), THREAD.md (read only).
Every decisive number below was recomputed in
`/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02b/verdict/`
(`ch.R` = purl of the chapter, run against the installed `hybdiv`; `v1.R`, `v2.R` my checks).
No reviewer number was copied without being rerun.

```
VERDICT: REJECTED
```

Nine disqualifying failures (three of them the open H continuity items owned by 02b: C1, C3, C4)
and twelve non-disqualifying observations (which would reject on their own by accumulation).

## DISQUALIFYING FAILURES

- **02b-D1** [criteria 5, 7] `02b-response.qmd:916-921` (Where this connects) and `:520-523`
  (callout) -- 02b reports conclusions of @sec-limits that 11c no longer draws. 02b says 11c finds a
  term "largest in early cycles and decaying with recombination", "argues from the decay that
  constraining allele frequencies and ignoring this term is justified" and "ranks that cost below the
  permanent cost of changed allele frequencies, on the condition that the decay is fast"; the callout
  says 11c measures "how quickly it decays". 11c as it stands: "'no trend detected' is not evidence of
  no decay" (`11c-limits.qmd:628-631`); "Whether the term decays to a negligible equilibrium at longer
  horizons is not shown either way" (`11c:694-697`); "The ordering of the two bills is therefore not
  established here, and neither is whether the variance deficit lowers the *response*" (`11c:836-843`).
  What survives in 11c: a negative term against the random-selection control, larger early on the
  index scale, replicated on twenty further draws (`11c:681-684`). "That cost" at 920 also has no
  antecedent. The THREAD "keep true" item (THREAD:372) is broken from the 11c side and 02b has to
  follow. Judged only as "does 02b state what 11c currently says" (11c-D16, under user arbitration,
  concerns five-draw means in 11c and the index, not these sentences). Merges 02b-C4 (H), 02b-R1,
  02b-X18, 02b-X40 (dangling "that cost"), 02b-X43, 02b-P1.

- **02b-D2** [criteria 2, 4] `02b-response.qmd:33-34`, `:475-480`, `:514-517`, `:881-885`,
  `:907-909` -- the within-pool conclusion is carried beyond the conditions it was derived under.
  What is derived (and correct, verified below) is an identity for the genic variance
  $\sum_k\beta_k^2\operatorname{Var}(x_k)$ of an additive trait over the **complete** A x B factorial.
  It is then stated as "the diversity that protects response is the within-pool part" (33-34, attributed
  to the Preface as what @sec-response-genic "establishes"), "the restricted direction is therefore not
  the one that carries response ... it protects variance only through $GD_{WS}$" (881-885), and "only
  $GD_{WS}$ enters $V_{genic}$ among hybrids" in the callout (515-516), without the three conditions:
  (a) *additivity*. With dominance the variance among hybrids, and the GCA variance a cycle transmits
  (the object 114-116 names), depend on between-pool divergence at fixed within-pool diversity:
  exact enumeration with $a = d = 1$ gives 0.9216 at $p_A = p_B = 0.2$ and 0.5376 at
  $p_A = 0.2, p_B = 0.8$, with $p_Aq_A + p_Bq_B = 0.32$ in both (0.32 and 0.32 when $d = 0$). In a book
  whose 05b makes dominance central, the additive condition is used and not declared where the
  conclusion is drawn. (b) *genic variance is not response*: the covariance term, accuracy and
  transmission sit between them, as the chapter itself says at 114-119 and 499-523; "protects response"
  is an inference presented as what the section establishes. (c) *the complete factorial*: difference 3
  applies the identity to $GD_T = 1 - \theta_S$ of a selected set $S$, over which
  $\operatorname{Var}_S(x_k) = (p_{Ak}q_{Ak} + p_{Bk}q_{Bk})/4 + \operatorname{Cov}_S(u_k, v_k)/2$ with
  usage-weighted frequencies (verified: max deviation 0.045 without the pairing term, 1.9e-16 with it, on
  a 60-hybrid subset); the result holds for the next cycle's complete factorial under the `run_cycles()`
  recycling rule of 00 (00:267-280), not for $S$, and that condition is not stated where the result is
  reused. Dependent text: `index.qmd:100-106` (item 3, earlier, fixable now) and `05b:513-514` (Owed).
  Merges 02b-X1, 02b-X12 (rescoping part), 02b-X13, 02b-X39 (the "guarantee" reading), 02b-C8.

- **02b-D3** [criteria 5, 7] `02b-response.qmd:25-34`, `:490-491`, `:517` -- three statements about
  @sec-subdivided that 02 does not support. (1) "None of them writes down what selection *buys*" and
  02 "defers the genic-variance argument for a mixture base": 02 derives the mixture base in full
  (`02-subdivided.qmd:1103-1115`: $\bar p_k\bar q_k/2$, $\sum_k\beta_k^2\bar p_k\bar q_k/2$,
  $m\beta^2 GD_T/4$, "maximising $GD_T$ maximises genic variance") and defers only the A x B hybrid case
  to 02b (`02:1116-1120`). The chapter's stated reason for following 02 therefore inverts which chapter
  owns which case. (2) Case (a) is "the statement that @sec-subdivided uses for a base population and
  defers here" (490-491): same error. (3) "a flat $GD_T$ can accompany a falling $GD_{WS}$ whenever
  $GD_{BS}$ rises (@sec-subdivided gives the drift case)": in 02's drift case $GD_T$ is not flat; it
  falls by $\Delta/2$ while $GD_{WS}$ falls by $\Delta$ (`02:700-704`, `02:1501-1506`). A flat $GD_T$
  needs $GD_{BS}$ to rise by exactly the within-pool loss, which the cited case does not give. Merges
  02b-C1 (H), 02b-R5, 02b-C9, 02b-R6.

- **02b-D4** [criteria 5, 2] `02b-response.qmd:583-586`, `:537-544`, `:419-420` -- statements
  attributed to @sec-hybrid-programme that 00 no longer makes. (1) "the dominance part of a line's GCA is
  an average effect evaluated at the **opposite** pool's allele frequencies (@sec-hybrid-programme)": 00
  says the **testers'** frequency $\bar v_k$, "the pool-B lines in the factorial, not pool B as a
  population", equal to $p_{Bk}$ only when the testers are all of pool B (`00:146-157`). The difference
  is not academic in this section: 02b's own additive chunk uses five of 25 pool-B lines as testers
  (552-553, 564). (2) "a line's GCA does not depend on the tester set (@sec-hybrid-programme)" is given
  under "without dominance" only; 00 makes it conditional on the absence of epistasis as well
  (`00:157-160`). `gv = X beta` meets that condition by construction, but the condition is not stated.
  (3) $u_{ik}$, $v_{jk}$ are attributed to @sec-heterosis-gca-sca (419-420), a later chapter, although
  00 defines them first (`00:140-141`). Dependent text, Owed: `05b:38-41` (reports 02b's sentence),
  `90:223`, `90:621`, `90:718`. Merges 02b-C3 (H), 02b-R3, 02b-P12, 02b-C15, 02b-C14.

- **02b-D5** [criterion 5] notation -- symbols redefined inside the chapter and against the book.
  $n$ is the number selected at 191 ("$n =$ 60") and the number of seeds at 244 ("$n =$ 30"), with
  $t_{n-1}$ and $\delta\sqrt n/s$ at 246-249, in adjacent paragraphs. $\bar g$ is used at 243 for the mean
  relative gap without definition and at 776 for $\mathbf c'\hat{\mathbf g}$. $R$ is the response
  (@eq-response-breeders, 93) and the restriction matrix (760-767). $a$ is the locus effect $a_k$ (541),
  the line value $a_i$ (545) and the economic weight $a_j$ / $\mathbf a$ (650-657); $b$ is the regression
  slope (153, 166), the line value $b_j$ (545) and the index weights $\mathbf b$ (659, 679); $e$ is the
  regression residual (170) and the phenotypic error (671). $\mathbf G$ is used for Meuwissen's
  diversity-management matrix (779-781) although the book reserves it for VanRaden's centred matrix
  (`90:47`, Preface), which 02b itself presupposes at 682-683 and which 09 handles by renaming
  (`09:166-169`). The GCA/SCA terms are written $\mathrm{GCA}_A$, $\mathrm{GCA}_B$, $\mathrm{SCA}$
  (547-548, 578-579, 621) where 00, 05b and 90 write $g^A_i$, $g^B_j$, $s_{ij}$ for the same quantities
  (@eq-hp-gca-sca, @eq-het-gca-sca). "Restricted direction" is defined for the columns of $\mathbf R$
  (761) and then applied to the $\theta_S$ budget (788, 884). Merges 02b-C10, 02b-C11 (the 90 rows stay
  Owed to 90), 02b-C12, 02b-X10, 02b-X24, 02b-X27 (symbol part), 02b-X39 (term part), 02b-P4.

- **02b-D6** [criteria 3, 1] `02b-response.qmd:263-292`, `:141`, `:279-280` -- the replicated check is
  read wrongly. (1) "A passing assertion therefore excludes biases of about that size and above"
  (268-269): $\delta_{80} = 0.046$ is a power point; at a true gap of 0.046 the rule still passes with
  probability 0.200 (the chapter's own `p_accept(delta80)` = 0.1996), so passing excludes nothing at
  any stated level; "with probability 0.8 only when" (264-265) is also wrong (power exceeds 0.8 for every
  larger gap). (2) "a mean relative gap smaller than about [0.032] cannot be excluded, and the result is
  the absence of a detectable gap above that size" (281-284) reads the rule's threshold as a confidence
  limit; with mean 0.0063 and s.e. 0.0161 the 95 % $t_{29}$ interval is $[-0.027, 0.039]$, so gaps
  between 0.032 and 0.039 are not excluded either, and the interval, the quantity that answers the
  question, is never reported. (3) The worked example, seed 1 (gap 0.1339, "about 13 percent", 141), is
  the largest of the 30 gaps (rank 1; the table maximum), which the text does not say; and "the
  replicated mean gap is within two standard errors of zero, so ... the seed-1 overprediction is
  consistent with sampling variation" (279-280) infers the typicality of one draw from a test on the mean,
  where the yardstick is the per-seed s.d. (0.088). The conclusion that there is no detectable mean gap
  at this scale is not what is wrong; the quantified statements of what the 30 seeds exclude are.
  Merges 02b-X2 (a-d), 02b-X19, 02b-X28, 02b-X29, 02b-P6 (nature AUD-06, AUD-07).

- **02b-D7** [criteria 2, 6] `02b-response.qmd:640-741` (What `weights = NULL` is assuming) -- the
  section whose job is to state what the default assumes omits or misstates three of its assumptions.
  (1) "The criteria it weights are not phenotypes but the *predicted* trait values" (643-645), and the
  acquittal at 736-737 ("not a defect of `weights = NULL`, whose criteria are predictions"): the book's
  AlphaSimR route passes phenotypes, `traits = as.data.frame(hybrid_pop@pheno)`
  (`R/13_alphasimr_bridge.R:196-198`), and 04c Step 8 runs the default on them (`04c:1328-1332`). The
  stage-1 contract expects predictions and does not check it. (2) With BLUP criteria, the property the
  section relies on gives $\operatorname{Var}(\hat g_j) = r_j^2\sigma^2_{g_j}$, so the default's
  $a_j = 1/\operatorname{sd}(\hat g_j) = 1/(r_j\sigma_{g_j})$: the implied economic weight per genetic
  unit rises as a trait's accuracy falls and moves with the candidate set. With the chapter's own
  matrices and $\hat{\mathbf g} = \boldsymbol\Sigma_G\boldsymbol\Sigma_P^{-1}\mathbf y$, $1/\operatorname{sd}(\hat g)$
  is (0.936, 3.308) against $1/\operatorname{sd}(g)$ = (0.707, 1.826), accuracies 0.755 and 0.552. Calling
  this "an economic statement" (651) without saying that its content is set by prediction accuracy omits
  the principal practical limit of the default; $\mathbf b = \mathbf a$ holds for any fixed $\mathbf a$ and
  cannot vindicate this particular one. (3) Equal positive weights assume every trait is
  higher-is-better; that assumption is not declared, and the worked example gives grain moisture an
  economic weight of +1 (689, 702), the wrong sign for maize harvest moisture, while the caption says only
  "invented". Merges 02b-X3, 02b-X16, 02b-X37, 02b-X9, 02b-P5, 02b-P7, 02b-P8.

- **02b-D8** [criterion 7] `02b-response.qmd:750`, `:662-666`, `:754-758`, `:896` -- citation and
  provenance. (1) "That argument is usually presented as a point about human decision-making" (750): no
  source says who presents it so. (2) "$\operatorname{Cov}(\hat{\mathbf g}, \mathbf g') =
  \operatorname{Var}(\hat{\mathbf g})$ (a standard property of BLUP, used here without a citation ...)":
  the conclusion $\mathbf b = \mathbf a$ rests on it and it is stated for multi-trait BLUP in general. I
  confirm it line by line for the best linear predictor with known means (the prediction error
  $\mathbf g - \hat{\mathbf g}$ is uncorrelated with every linear function of $\mathbf y$, hence with
  $\hat{\mathbf g}$, so $\operatorname{Cov}(\hat{\mathbf g}, \mathbf g') = \operatorname{Var}(\hat{\mathbf g})$),
  which is all the chunk checks (`dev_blup1`); for BLUP with estimated fixed effects the chapter names no
  source and I could not confirm one (refcheck's Henderson 1975 is a candidate it did not read; 02b-B5).
  (3) 02b says Kempthorne & Nordskog (1959) "was not read for this book" and that what it contains "is not
  verified here" (754-758, 896); 09 says "the problem statement was read in the full text by the
  reference check of this chapter; their solution was not read" (`09-optimal-contributions.qmd:126-131`),
  and the 09 refcheck quotes p. 12. The book gives two provenance statements for one paper; the open
  Owed item 09-M12c (THREAD) asks 02b to follow 09. Dependent: `04c:1400-1401` (Owed). Merges 02b-B5,
  02b-C6, 02b-X15 (the unverified-precedent part), 02b-X44.

- **02b-D9** [criteria 5, 6] `02b-response.qmd:877-880` (difference 2) -- "$\alpha(S)$ is a
  deterministic function of the selected set, so the bound holds on the realised set itself". The
  definition is deterministic; the book's search enforces it by a penalty and can return a plan that
  violates it: "a plan can end with a small violation, and `alpha_loss()` of the returned plan must be
  checked" (`09:120-123`); `R/03_de_select.R` prices an overshoot rather than refusing it. The sentence
  states as a property of the method a guarantee the method does not give. Merges 02b-X6 (and the
  panel's below-threshold note on 02b:878-880; nature AUD-08).

## NON-DISQUALIFYING OBSERVATIONS

- **02b-M1** `02b-response.qmd:482-497` -- the mixture-base case (a) repeats, nearly word for word,
  the derivation 02 now carries in full (`02:1103-1122`), instead of being the $p_{Ak} = p_{Bk}$ limit of
  @eq-response-hybrid-var with a back-reference. Redundancy. The THREAD 02b entry (line 353, "02 keeps
  three sentences") is stale. (02b-C2)
- **02b-M2** `02b-response.qmd:587-638` -- the dominance-only $H$ decomposition is run a second time
  (seed 7, $N(0.3, 0.1^2)$, three assertions, @tbl-response-gca-sca) after the text says 05b "owns the
  decomposition and its tests" (590-591). Nothing in the book cites @tbl-response-gca-sca; the shares
  (0.238/0.228/0.535) depend on an invented $d$ and are tied to no claim about response; $H$ and
  "breeding value" (528) are not defined in words; the five-tester result is printed only as a deviation.
  Open Owed foundations-C6 / part-M4. (02b-C7, 02b-R4, 02b-P3, 02b-X22 shares part, 02b-X36)
- **02b-M3** `02b-response.qmd:444-446`, `:456`, `:475-478` -- `dev_mix` compares
  `sum(pH*(1-pH)/2)` with `m*mean(2*pH*(1-pH))/4`, the same arithmetic on both sides (both 164.0464),
  and is printed among the deviations as "the mixture-base limit" (456). It checks nothing about
  $\operatorname{Var}(x_k) = \bar p_k\bar q_k/2$; the identity itself is correct by two lines of algebra
  ($p_A = p_B = \bar p$ in @eq-response-hybrid-var). "The two symbols are one number here"
  ($GD_{WS} = GD_{BI}$) is true (`gd_partition()`: $GD_{BI}$ 0.2944960 = `GD_WS`, $GD_{WI}$ -4.4e-16) but
  not asserted. (02b-R8)
- **02b-M4** `02b-response.qmd:89-301` -- the scope of the breeder's-equation check is not stated
  fully. With $r$ and $\sigma_A$ computed in sample from the true values and an index built as value plus
  independent normal noise, only the realised intensity and the mean residual can differ from the
  prediction; in seed 1 the residual is 0.546 of the 0.791 gap (69 %), which the text does not say; the
  replication drops the residual and reports skewness, which no sentence interprets; @tbl-response-gap
  is said to "split that gap into the intensity and the regression parts" but has no row for either part;
  the finite-$N$ reference s.d. 0.044 is that of i.i.d. draws, while the realised intensity across the 30
  seeds has s.d. 0.053 (factorial candidates share 50 parents); "a property of the selected fraction
  alone" (95) is corrected only at 191-196; and with the chapter's own definition of response (the
  differential of the selected hybrids themselves) the general form uses the genotypic s.d., which equals
  $\sigma_A$ here only because $d_k \equiv 0$. (02b-X4, X5, X17, X25, X31, X32, X42, P9, P11)
- **02b-M5** `02b-response.qmd:382-412` -- with $\beta$ redrawn per seed, independent and mean zero,
  $E[\beta_k\beta_l] = 0$ for $k \neq l$ makes the expected covariance term zero for *any* genotype matrix;
  the $|z| < 3$ test over 200 seeds therefore cannot support assumptions (i)-(ii), and the text does not
  say that it shows the spread of the term and nothing more. (02b-X34)
- **02b-M6** `02b-response.qmd:504-524` (callout) -- "`eff_dim()` is the exception" implies the only
  multilocus metric; `ene()` and `ane()` (`R/01_metrics.R:257-271`) are nearest-neighbour statistics on
  $1 - \mathbf f$ and are not functions of one-locus frequencies either; `eff_dim()` is also invariant to
  allele recoding ($\mathbf f$ is a Gram matrix of $[\mathbf X, 1 - \mathbf X]$), so blind to the sign of
  the covariance term. (02b-X7, X23, X35)
- **02b-M7** `02b-response.qmd:793-854` -- with two traits and one restriction, $\mathbf R'\boldsymbol\Sigma_G\mathbf b = 0.3b_1 + 0.3b_2 = 0$
  forces $\mathbf b \propto (1, -1)$ for any $\mathbf a$ and $\boldsymbol\Sigma_P$ (verified:
  $\mathbf a = (7, -3)$ gives $(4.577, -4.577)$; a changed $\boldsymbol\Sigma_P$ gives $(0.254, -0.254)$), so
  the example and its Monte Carlo ("an independent check of the formula", 825) test the constraint and the
  expected-gain formula, not @eq-response-restricted as a maximiser (the chapter says the derivation is
  not given, 771-772, so nothing false is claimed); the cost of the restriction, the quantity a
  constrain-against-price comparison turns on, is not reported: aggregate gain 2.050 (Smith-Hazel) against
  1.871 (restricted), yield 1.831 against 1.871. (02b-X14, X38, X11 Monte Carlo part, P10)
- **02b-M8** `02b-response.qmd:888-890` -- 09 "notes that a budget above the attainable maximum
  restricts nothing": 09 places the non-binding ceiling at $\alpha_{\text{trunc}}$ and says explicitly that
  it is not the largest attainable $\alpha$ (`09:437-443`). Two names for one ceiling, and the weaker one
  attributed to 09. (02b-C16, 02b-R7)
- **02b-M9** `02b-response.qmd:48-51` -- "the same pool allele frequencies": 03 now says the two
  generators agree "to within $10^{-6}$ and not exactly" (clamp in `simulate_pools()`, `03:37-41`); the
  lines are identical (asserted at 71-72). THREAD asks 02b:48-59 to stay equal to 03. (02b-C13, 02b-R12)
- **02b-M10** exposition -- deviation listings and render-gate error rates interrupt the argument
  (187-189, 242-269, 363-366, 451-456, 575-581, 620-624, 740-741); no figure; the roadmap (41-46) omits
  the combining-ability and weights sections; $h$ ("for $r = h$", 99) is not defined and $h^2$ is never
  named heritability; $\theta_S$, $N_s$, $F_{hom}$, $F_{drift}$ appear in the callout without a pointer;
  "covariance term", "gametic-phase disequilibrium", `ld` and "Bulmer effect" are never tied in one
  definition; source disclaimers are scattered. (02b-X11, X20, X21, X26, X27 definitions part, X30, X33,
  X35 prose part, X41, P2)
- **02b-M11** precision of wording -- "the sum of the *whole* covariance matrix" (316) is the
  $\beta_k\beta_l$-weighted sum (`sum(Cx)` = 179.70 against `var(gv)` = 22.48); Bulmer is cited for
  selection making the term negative (323) where the secondary evidence restricts it to selection that
  reduces phenotypic variance (02b-B2); "effect sizes unrelated to which loci lose diversity" (479) is not
  stated as the covariance of $\beta_k^2$ with $p_{Ak}q_{Ak} + p_{Bk}q_{Bk}$ across trait loci; "Finding 5
  of @sec-choosing" (912-913) has its own label `sec-choosing-error`; the code comments at 63 and 70
  print a literal "@sec-simulating-crosses"; the `tol_exact` comment (16-17) gives ~1e3 terms where `ld`
  sums $300^2$ non-zero products. (02b-R11, R13, R14, B2, X8)
- **02b-M12** `02b-response.qmd:141, 224, 243, 259, 265, 396, 407, 564, 590, 708, 718, 727, 846, 854` --
  assertion constants (2 s.e., 0.8, $\pm 3$, 4 s.e., 0.5, five testers, "seed 4") are typed in the prose
  separately from the code, and three directional statements ("overpredicts", "do **not** give equal index
  weights", "the spread ..., not an effect") have no guard. All agree with the code today. (02b-R9, R10)

## RULINGS ON THE ADVISORY IDS (nature X, panel P)

| ID | Ruling | Where |
|---|---|---|
| X1 | upheld | D2 |
| X2 | upheld (a-d); (e) the render-gate assertion is disclosed with its error rates and is not a defect in itself; the normality of per-seed gaps is not checked, recorded under D6 | D6 |
| X3 | upheld | D7 |
| X4 | upheld | M4 |
| X5 | upheld (s.d. 0.053 against 0.044 recomputed) | M4 |
| X6 | upheld | D9 |
| X7 | upheld | M6 |
| X8 | upheld (condition wording); the "equivalently" in (a) holds for the variance and is dismissed | M11 |
| X9 | upheld | D7 |
| X10 | upheld | D5 |
| X11 | upheld | M10 (apparatus), M7 (what the Monte Carlo checks) |
| X12 | upheld as rescoping; the demand for a new replicated diversity-to-gain simulation is dismissed: rescoping meets the criterion, and the chapter need not demonstrate what it does not claim once rescoped | D2 |
| X13 | upheld | D2 |
| X14 | upheld; not disqualifying, because the chapter already says only $\mathbf C'\mathbf b = 0$ is checked | M7 |
| X15 | upheld for the precedent asserted from a source the chapter says it did not read and the unsourced "usually presented"; dismissed for "genic variance ... a definition of the chapter" (a disclaimer of attribution, not a novelty claim) and for "the book's own" split (derived in 05b, which owns that claim) | D8 |
| X16 | duplicate of X3 | D7 |
| X17 | upheld as a scope statement; the demand to vary $h^2$, fraction or architecture is dismissed (the chapter scopes the check to this generator) | M4 |
| X18 | upheld | D1 |
| X19 | duplicate of X2 | D6 |
| X20 | upheld | M10 |
| X21 | upheld | M10 |
| X22 | upheld (roadmap; shares tied to nothing) | M10, M2 |
| X23 | upheld | M6 |
| X24 | upheld | D5 |
| X25 | upheld as part of the intensity reading | M4 |
| X26 | upheld | M10 |
| X27 | upheld: symbol collisions in D5, undefined terms in M10 | D5, M10 |
| X28 | upheld | D6 |
| X29 | duplicate of X2 | D6 |
| X30 | upheld | M10 |
| X31 | upheld; "r near h" is a non-decisive aside | M4 |
| X32 | upheld | M4 |
| X33 | upheld | M10 |
| X34 | upheld (algebra: $E[\beta_k\beta_l] = 0$) | M5 |
| X35 | upheld | M6, M10 |
| X36 | upheld | M2 |
| X37 | upheld (accuracy dependence, sign); the heading-is-a-code-argument point is dismissed as form | D7 |
| X38 | upheld (2.050 against 1.871 recomputed) | M7 |
| X39 | upheld: term collision in D5, guarantee reading in D2 | D5, D2 |
| X40 | upheld | D1 |
| X41 | upheld | M10 |
| X42 | upheld | M4 |
| X43 | upheld | D1 |
| X44 | upheld | D8 |
| P1 | upheld | D1 |
| P2 | upheld | M10 |
| P3 | upheld | M2 |
| P4 | upheld | D5 |
| P5 | upheld | D7 |
| P6 | upheld | D6 |
| P7 | upheld for "criteria are predictions"; dismissed for "every chapter takes that default" (no `stage2_select()`/`build_ctx()` call in `book/*.qmd` passes non-`NULL` `weights`; grep) | D7 |
| P8 | upheld | D7 |
| P9 | upheld | M4 |
| P10 | upheld; the two-line Lagrangian derivation is the author's choice, not required | M7 |
| P11 | upheld | M4 |
| P12 | upheld | D4 |

Audit, refs and continuity items not mapped above: **02b-R2** (caption thin spaces `\,` lost in the
`tbl-cap: !expr` strings at 123 and 798) is form, out of my scope: route to `quant-editor` /
programmer (the same pattern sits at `02-subdivided.qmd:542`). **02b-B1, B3, B4, B6**: see NOT VERIFIED;
non-decisive. **02b-C5, C17, C18**: owned by later chapters, Owed (below).

## CONTINUITY ITEMS: OWNER AND WHETHER THEY BLOCK 02b

| C | Sev | Owner | Status here |
|---|---|---|---|
| C1 | H | 02b | blocks -> D3 |
| C2 | M | 02b | M1 |
| C3 | H | 02b; dependents 05b:38-41, 90:223, 90:718 | blocks -> D4; dependents Owed |
| C4 | H | 02b | blocks -> D1 |
| C5 | H | 90 (90:556, 90:610 give $R$ as response per cycle) | Owed -> 90; does not block 02b |
| C6 | M | 02b; dependent 04c:1400-1401 | D8; 04c Owed |
| C7 | M | 02b | M2 |
| C8 | M | 02b; index.qmd:100-106 (earlier, fix now); 05b:513-514 | D2; index now; 05b Owed |
| C9 | M | 02b | D3 |
| C10 | M | 02b | D5 |
| C11 | M | 02b; 90 rows | D5; 90 Owed |
| C12 | M | 02b | D5 |
| C13 | L | 02b | M9 |
| C14 | L | 02b; 90:621 | D4; 90 Owed |
| C15 | L | 02b | D4 |
| C16 | L | 02b | M8 |
| C17 | L | 08 (08:454 "already checks that function"), 04c (04c:562-563 "the gametic-phase disequilibrium @sec-response defines") | Owed -> 08, 04c |
| C18 | L | 90 (missing rows; stale Robertson half-life row 90:633) | Owed -> 90 |

Earlier chapters: nothing in 00, 01 or 02 needs changing for 02b (02 and 00 are right; 02b follows
them). The index needs one change, item 3 (`index.qmd:100-106`), carrying D2's conditions.

## WHAT WAS VERIFIED

- Chapter runs end to end against the installed package -- `Rscript run.R` in the scratch dir: "ran in
  3.135088 secs", every `stopifnot()` passed.
- Seed-1 table -- `v1.R`: $i$ 1.77423, $r$ 0.7022172, sd(gv) 4.741703, predicted 5.907664, realised
  5.116368, gap 0.133944, $i_{real}$ 1.700566, mean selected residual -0.5460151; intensity part 0.245281,
  residual part 0.5460151.
- Identity (1) $b S_I = i_{real} r\sigma_A$ -- by algebra: $b S_I = [\operatorname{Cov}/\operatorname{Var}(I)]\,
  i_{real}\operatorname{sd}(I) = i_{real}\,[\operatorname{Cov}/(\operatorname{sd}(\mathrm{gv})\operatorname{sd}(I))]\operatorname{sd}(\mathrm{gv})$;
  the divisor cancels. Asserted in the chunk as well.
- Replicated gap -- `v1.R`: mean 0.00631419, s.e. 0.01610568, seed 1 rank 1 of 30 (max 0.133944); 95 %
  $t_{29}$ interval $[-0.02662562, 0.039254]$; false alarm 0.05494364; $\delta_{80}$ 0.04596515;
  P(pass | $\delta_{80}$) 0.1996383; P(pass | 2 s.e.) 0.4931741.
- Finite-$N$ intensity -- `v1.R`: i.i.d. mean 1.771328, s.d. 0.04432335; s.d. of realised intensity over
  the 30 seeds 0.05334436.
- Genic variance -- `v1.R`: var(gv) 22.48375, $V_{genic}$ 25.2051, term -2.721357; block 1-30 mean
  -0.1376958, block 31-230 mean -0.2118935, $z$ -0.6492413; seed-1 share -0.1079685, s.d. of share
  0.2049455.
- @eq-response-hybrid-var and partition -- `v1.R`: $GD_{WS}$ 0.294496, $GD_{BS}$ 0.0335968, $GD_T$
  0.3280928, ratio range 0.1071429-0.5; `v2.R` `gd_partition(seq_len(N), ctx_from_pools(sim))`:
  $GD_{WI}$ -4.44e-16, $GD_{BI}$ 0.2944960, $GD_{BS}$ 0.0335968, $GD_T$ 0.3280928.
- `dev_mix` is tautological -- `v1.R`: both sides 164.0464, dev 3.1e-15.
- Dominance counterexample (D2) -- `v2.R` exact enumeration of the four genotypes: 0.9216 and 0.5376 with
  $a = d = 1$; 0.32 and 0.32 with $d = 0$.
- Subset pairing term (D2) -- `v2.R`, 60 random hybrids, seed 3: max |Var_S - (pAqA+pBqB)/4| 0.04513889;
  with the pairing term 1.94e-16.
- `sum(Cx)` 179.7035 against var(gv) 22.48375 (M11) -- `v2.R`.
- GCA/SCA shares 0.2378137, 0.22757, 0.5346163 -- `v1.R`.
- Smith-Hazel $(0.6171875, -0.1406250)$, restricted $(0.6538462, -0.6538462)$, gain_m 0.2195255 and
  -4.38e-17, Monte Carlo 0.216964 and -0.001591606 -- `v1.R`.
- Aggregate gain 2.050104 / 1.870562, yield gain 1.830579 / 1.870562 -- `v1.R`.
- Restricted direction forced -- `v1.R`: `index_restricted(P, G, c(7,-3), R)` = (4.576923, -4.576923);
  with $\boldsymbol\Sigma_P$ = diag(3,2) + $\boldsymbol\Sigma_G$: (0.2537313, -0.2537313).
- Accuracy dependence (D7) -- `v1.R`: $1/\operatorname{sd}(\hat g)$ = (0.9363292, 3.307593),
  $1/\operatorname{sd}(g)$ = (0.7071068, 1.825742), accuracies (0.7551904, 0.5519851).
- BLP property (D8) -- by algebra: $\hat{\mathbf g} = \mathbf K\mathbf y$ with $\mathbf K = \boldsymbol\Sigma_G\boldsymbol\Sigma_P^{-1}$
  gives $\operatorname{Cov}(\mathbf y, \mathbf g - \hat{\mathbf g}) = \boldsymbol\Sigma_G - \boldsymbol\Sigma_P\mathbf K' = \mathbf 0$,
  hence $\operatorname{Cov}(\hat{\mathbf g}, \mathbf g') = \operatorname{Var}(\hat{\mathbf g})$.
- M5 -- by algebra: the term is $\sum_{k\ne l}\beta_k\beta_l C_{kl}$; with independent mean-zero $\beta$,
  $E[\text{term} \mid \mathbf X] = 0$ for every $\mathbf X$.
- Phenotypes passed by the bridge (D7) -- `R/13_alphasimr_bridge.R:196-198` read; `04c:1318-1334` read.
- No non-`NULL` `weights` in `book/*.qmd` calls -- grep, no match (P7 second half dismissed).
- Cross-chapter text (D1, D3, D4, D8, D9, M8, M9) -- read at `11c:620-635, 676-710, 815-850`;
  `02:696-706, 1098-1124, 1498-1524`; `00:136-162`; `09:122-134, 160-170, 434-446`; `03:33-42`;
  `index.qmd:96-112`; `05b:36-42, 510-516`; `04c:560-564, 1398-1402`; `08:452-456`; `90` grep lines
  208-234, 556, 610, 621; `R/01_metrics.R:250-292`; `R/00_data.R:170-180`.

## NOT VERIFIED

- Falconer & Mackay (1996) for @eq-response-breeders and the infinite-population $i$ (02b-B1) -- no copy
  reachable. Non-decisive: the accuracy form follows from identity (1), derived above.
- Smith (1936), Hazel (1943) for @eq-response-smith-hazel (02b-B3) -- not reachable. Non-decisive: the
  expression is the maximiser of $\operatorname{corr}(\mathbf b'\mathbf y, \mathbf a'\mathbf g)$, checked
  in the chapter by algebra.
- Kempthorne & Nordskog (1959) content (02b-B4) -- not reachable; 09's refcheck report says p. 12 was read.
  Decisive only for the provenance statement of D8(3), which is a contradiction inside the book whichever
  is right.
- Bulmer (1971) (02b-B2) -- primary unread; secondary (Bulmer 1974) via refcheck only. Non-decisive.
- BLUP property with estimated fixed effects -- no source confirmed; part of D8(2).
- Burrows (1972), Henderson (1975) -- candidates proposed by refcheck, not read; optional.
- Reviewer simulations not rerun (nature AUD-12: R1 2000-seed rerun, R2 proxy correlations, R3
  identical-loci check; panel's seeds 31-230 gap 0.0101) -- none is used as evidence in this verdict.

## OPEN IDS FOR THE NEXT ITERATION

**Writer (02b prose):** D1, D2, D3, D4, D5, D6 (prose), D7, D8, D9; M1, M4 (prose), M5, M6, M7
(prose), M8, M9, M10, M11.

**Programmer (02b chunks):** D6 (compute and inline the 95 % interval and the rank of seed 1); M2 (drop
or justify the second `heterosis_gca_sca()` run, with `seed_d`, `d_mean`, `d_sd`; update the THREAD
entry that quotes its numbers); M3 (replace `dev_mix` with a check on genotypes; assert
$GD_{WS} = GD_{BI}$); M4 (residual part in the replicated table, if kept); M7 (aggregate-gain row, if
kept); M11 (`tol_exact` comment; literal `@sec-` in code comments); M12 (constants in `cfg`, guards on
the three directional statements). After any change: `make_downloads.R`, re-render, freeze.

**Earlier chapters, fix now:** `index.qmd:100-106` (item 3) carries D2's conditions (C8).

**Owed (later chapters; do not block 02b):**
- -> `05b`: `05b:38-41` reports 02b's "other pool's frequencies" (follows D4); `05b:513-514` carries the
  within-pool conclusion unqualified (follows D2).
- -> `90`: $R$ as "response to one cycle" at 90:556, 90:610 (C5, H); 90:223, 90:718 "opposite pool"
  (C3); 90:621 attributes $u_{ik}$, $v_{jk}$ to 05b (C14); missing Response-table rows and the stale
  Robertson row 90:633 (C18, C11).
- -> `04c`: `04c:1400-1401` "a paper that chapter did not read" follows D8(3); `04c:562-563` "the
  gametic-phase disequilibrium @sec-response defines" (C17).
- -> `08`: `08:454` "@sec-response already checks that function" (C17).
- -> `quant-editor` / render batch: 02b-R2 (caption `\,` escaping at 123, 798; also 02:542).
- THREAD: the 02b entry (lines 344, 349, 353, 355, 358, 359) must be rewritten from the corrected text;
  the 11c, 04d and 00-C5 Owed items the continuity report found settled can be struck then.
