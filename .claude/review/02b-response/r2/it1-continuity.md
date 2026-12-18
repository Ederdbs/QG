# 02b-response -- round 2, iteration 1 -- continuity

Scope: `book/02b-response.qmd` against index, 00, 01, 02 (round-2 working tree, uncommitted) and against the later chapters that cite it. Checks 1-4, 6 and 8, plus the opening, the results taken from earlier chapters, and the `Owed` items naming 02b. Inputs: `.claude/review/THREAD.md` (entries 00, 01, 02, 02b), `part-introduction-r2.md`. Round-1 reports not read. Line numbers are those of the current working tree.

Severity: H = contradiction in notation, definition, number or assumption, or a broken promise (fix before 02b closes); M; L.

## Findings

### 02b-C1 (H) -- the opening's reason for following 02 is false of 02 as approved. Owner: 02b
- `02b:28-32` says 02 "defers the genic-variance argument for a mixture base". `02b:490-491` says the same: "the statement that @sec-subdivided uses for a base population and defers here".
- 02 does not defer it. `02:1100-1115` derives the mixture base in full: the per-locus variance $\bar p_k\bar q_k/2$, $V = \sum_k\beta_k^2\bar p_k\bar q_k/2$, $m\beta^2 GD_T/4$ for equal effects, "maximising $GD_T$ maximises genic variance", and the squared-effect caveat. What 02 defers is the **hybrid** case: "@sec-response, which derives the hybrid case and restates the case above as its limit" (`02:1116-1120`).
- So 02b's stated reason for following 02 inverts which chapter owns which case. `02b:27-28` ("None of them writes down what selection buys") is also too strong, because `02:1108-1114` writes down the genic variance of a base.
- The other half of the opening holds. 02 names $GD_{BI}$ as raw material and points to 02b (`02:1514-1521`).

### 02b-C2 (M) -- the mixture-base derivation is developed in full twice. Owner: 02b
- The same derivation appears in `02:1103-1122` and `02b:482-497`: Bernoulli($\bar p_k$) alleles, $\bar p_k\bar q_k/2$, $m\beta^2GD_T/4$, "with unequal effects the two differ by the squared-effect weighting", and "neither $GD_T$ nor $V_{genic}$ ... sees linkage disequilibrium". The wording is nearly identical.
- 02 now presents itself as the owner of this case and 02b as its restater (`02:1117-1118`).
- 02b case (a) should be the limit of @eq-response-hybrid-var, with a back-reference to 02. As written it repeats 02's derivation.
- THREAD 02b entry (line 353) records 02-M9 as settled with "02 keeps three sentences". That is no longer what 02 holds, so the THREAD entry for 02b must be rewritten from the new text.

### 02b-C3 (H) -- "at the opposite pool's frequencies" contradicts 00 as revised (Owed from 00, it2-verdict / 00-C1, part-introduction-r2:57). Owner: 02b; dependent locations in 05b and 90
- `02b:583-586` reads: "the dominance part of a line's GCA is an average effect evaluated at the **opposite** pool's allele frequencies (@sec-hybrid-programme)".
- The cited chapter now says otherwise (`00:146-156`). The dominance part is evaluated at $\bar v_k$, "the frequency of the reference allele among the **testers** -- the pool-B lines in the factorial, not pool B as a population". It equals $p_{Bk}$ only when the testers are all of pool B.
- 02b's own additive chunk estimates GCA against 5 of the 25 pool-B lines (`02b:552-553`, `564`). That is exactly the case where the testers' frequency and the pool's frequency differ.
- The `heterosis_gca_sca(U, V, d)` illustration does pass all of pool B, so it is not affected.
- Locations that carry the same wording and must follow the fix:
  - `05b:38-41`: "@sec-response states ... with dominance it is evaluated at the other pool's frequencies". This reports 02b's sentence.
  - `90:223`: $g^A_i$ "weighted by the **opposite** pool's frequencies".
  - `90:718`.
  - `02b:635-636`: "each against the opposite pool". This is true of the illustration only.
- The item is still open in the text.

### 02b-C4 (H) -- what 02b reports of 11c is no longer what 11c says (broken "keep true", THREAD 02b Owed line 372). Owner: 02b
- `02b:916-921` says 11c finds a term "largest in early cycles and decaying with recombination", "argues from the decay that constraining allele frequencies and ignoring this term is justified", and "ranks that cost below the permanent cost of changed allele frequencies, on the condition that the decay is fast".
- 11c now says the opposite on decay and on ranking:
  - `11c:628-631`: "no trend of the relative effect is detected ... 'no trend detected' is not evidence of no decay".
  - `11c:694-697`: "Whether the term decays to a negligible equilibrium at longer horizons is not shown either way".
  - `11c:837-843`: "Whether that is the right choice needs the two bills in a common unit ... The ordering of the two bills is therefore not established here".
- Only "larger size early on the index scale" survives (`11c:683`).
- The callout at `02b:520-523` ("measures ... how quickly it decays") also presupposes the decay 11c does not establish.
- THREAD 02b "Establishes" (line 359) records the old reading.

### 02b-C5 (H) -- the notation appendix defines $R$ as the response of a cycle, which 02b says it is not. Owner: 90
- `90:610` gives $R$ as "response to one cycle of selection". `90:556` gives $\Delta G_T$ as "the response per cycle $R$ of the response table divided by $T$".
- 02b defines $R$ as the response to one round of truncation selection, measured as the genetic selection differential on the selected hybrids, "not the change transmitted to a next generation ... not a test of the response transmitted across cycles" (`02b:91`, `02b:110-119`, `02b:296-297`).
- Three later chapters were corrected to "one round": 11c:83, 04d:453-457 and 04d:1099. Those 11c/04d Owed items look settled and can be struck at the 02b entry rewrite. Only 90 still carries the per-cycle reading.

### 02b-C6 (M) -- 02b and 09 disagree on whether Kempthorne & Nordskog (1959) was read (Owed 09-M12c, THREAD line 768). Owner: 02b; dependents 04c, index
- 02b says the paper was not read:
  - `02b:754-758`: "The paper is not open access and was not read for this book, so what it contains, and whether it solves the problem in the form below, is not verified here".
  - `02b:896`: "reported from @kempthorne1959, not read".
- 09 says otherwise. `09:126-131`: "the problem statement was read in the full text by the reference check of this chapter; their solution was not read".
- 04c relies on 02b's version. `04c:1400-1401` says "@kempthorne1959, a paper that chapter did not read".
- `index.qmd:106-110` (item 3) carries no qualifier.
- One status must hold book-wide. The Owed item asks 02b to say: problem statement read, solution not.

### 02b-C7 (M) -- the GCA/SCA split of $H$ is still re-run after 02b says 05b owns it (Owed foundations-C6 / part-M4, THREAD line 382). Owner: 02b
- `02b:587-638` runs a second `heterosis_gca_sca()` decomposition: chunk `response-gca-sca` (`02b:601-617`), @tbl-response-gca-sca (`02b:626-633`), seed 7, $d_k \sim N(0.3, 0.1^2)$. It asserts reconstruction, the variance sum and orthogonality.
- This is the same set of checks that @sec-heterosis-gca-sca owns (`05b:932-1130`, per THREAD). `02b:590-591` itself says "that chapter owns the decomposition and its tests".
- 00 also runs `heterosis_gca_sca()` (`00:166-184`), but for a different point (tester dependence), so 00 is not redundant.
- The item is unsettled.

### 02b-C8 (M) -- a complete-factorial result is applied to the selected set. Owner: 02b
- Where it is derived: @eq-response-hybrid-var and "V_genic among hybrids sees only $GD_{WS}$" are derived over the **complete** A x B factorial (`02b:417-424`, `02b:473-474`). There every pool-A allele meets every pool-B allele, so $\operatorname{Cov}(u_k, v_k) = 0$.
- Where it is used:
  - The callout drops that condition: "only $GD_{WS}$ enters $V_{genic}$ among hybrids" (`02b:515-516`).
  - Difference 3 (`02b:881-885`) applies the result to the budgeted quantity, $GD_T = 1 - \theta_S$ of a selected subset $S$.
- Why it matters: over a subset, $\operatorname{Var}_S(x_k)$ gains a pairing term $\operatorname{Cov}_S(u_k, v_k)/2$, with usage-weighted frequencies.
- What the argument needs: it holds for the next cycle's complete factorial, under the `run_cycles()` rule that 00 states (`00:267-280`). It does not hold for the set $S$ itself. The condition should be stated where the result is reused.
- Same unqualified reading elsewhere: `index.qmd:100-106` (item 3) and `05b:513-514`. Both inherit their wording from 02b.

### 02b-C9 (M) -- the drift case is cited for a flat $GD_T$ that it does not produce. Owner: 02b
- `02b:515-517`: "a flat $GD_T$ can accompany a falling $GD_{WS}$ whenever $GD_{BS}$ rises (@sec-subdivided gives the drift case)".
- In 02's drift case $GD_T$ is not flat: "$GD_{WS}$ falls by $\Delta$, $GD_{BS}$ rises by $\Delta/2$, and $GD_T$ falls by only $\Delta/2$" (`02:700-704`; `02:1501-1506`, "$GD_T$ falls by $\Delta/2$").
- The cited case shows that the total understates the within-pool loss, not that it stays flat.

### 02b-C10 (M) -- one symbol for two quantities inside 02b ($n$, $\bar g$). Owner: 02b
- **$n$.** At `02b:191-193`, $n$ is the hybrids selected (60), as in `90:17-21`. At `02b:244-249`, $n$ is the number of seeds (30), in "$t$ with $n - 1$ degrees of freedom" and "$\delta\sqrt n/s$". The two uses are in adjacent paragraphs of the same section.
- **$\bar g$.** At `02b:243-245`, $\bar g$ is the mean relative gap over seeds ("$|\bar g| < 2\,$s.e."). At `02b:776`, $\bar g = \mathbf c'\hat{\mathbf g}$ is the genetic level of the selected parents in Meuwissen's OCS.
- Lesser local reuses:
  - $s$ is the per-seed s.d. (`02b:249`), against the self-coancestry $s_i$ of 90.
  - $\delta$ is a true bias (`02b:248`), against $\delta u_{ik}$ of 00/90.
  - $z$ is the truncation point (`02b:192`) and also a z-score (`02b:407`).

### 02b-C11 (M) -- combining-ability symbols differ from 00/05b and collide with 02b's own index symbols. Owner: 02b (90 rows already owed)
- **Two symbols for one quantity.** 02b writes the GCA/SCA terms as $\mathrm{GCA}_A$, $\mathrm{GCA}_B$, $\mathrm{SCA}$ (`02b:547-548`, `578-579`, `621`: "$H = \mu + \mathrm{GCA}_A + \mathrm{GCA}_B + \mathrm{SCA}$"). Elsewhere these are $g^A_i$, $g^B_j$, $s_{ij}$ in 00 (`00:121-128`, @eq-hp-gca-sca), in 05b (@eq-het-gca-sca, $H_{ij} = \mu + g^A_i + g^B_j + s_{ij}$) and in `90:209`, `90:223`, `90:260`.
- **One letter for several quantities.**
  - $a$ is used three ways in one chapter: $a_k$, the additive effect at locus $k$ (`02b:541`); $a_i = \sum_k\beta_k u_{ik}/2$, the value carried by pool-A line $i$ (`02b:545`); and $a_j = 1/\operatorname{sd}(\hat g_j)$, the economic weight of trait $j$ (`02b:650`, `738`), the elements of $\mathbf a$.
  - $b$ is used the same way: $b_j$, the value of pool-B line $j$ (`02b:545`); $b$, the scalar regression (`02b:153`, `166`); and $\mathbf b$, the index weights (`02b:659`, `679`).
- $a_i - \bar a$ is the $g^{\text{add}}_i$ of `00:197`. THREAD Owed line 378 asks 90 for these rows. The collision itself sits in 02b.

### 02b-C12 (M) -- $\mathbf G$ is used for Meuwissen's diversity-management matrix. Owner: 02b
- `02b:779-781` writes "$K = \tfrac12\mathbf c'\mathbf G\mathbf c$, where $\mathbf G$ is the relationship matrix chosen for managing diversity".
- The book reserves $\mathbf G$ for the centred VanRaden matrix, "prediction only" (`90:47`; 01; the Preface `index.qmd:28-36`).
- 09 renames the same source matrix explicitly: "The paper writes the coancestry matrix chosen for managing diversity $\mathbf G$; it is written $\mathbf f$ here, because $\mathbf G$ is the VanRaden relationship matrix of this book" (`09:166-169`).
- 02b itself warns that "$\boldsymbol\Sigma_G$ is not the relationship matrix $\mathbf G$" (`02b:682-683`), which presupposes the reserved meaning.

### 02b-C13 (L) -- "the same pool allele frequencies" is stricter than 03 now allows. Owner: 02b
- `02b:49-50` says `simulate_pools()` "uses the same pool allele frequencies" as 03's generators.
- `03:37-40` says `simulate_pools()` clamps to $[10^{-6}, 1 - 10^{-6}]$, so the frequencies "agree to within $10^{-6}$ and not exactly". Only the lines and `X` are identical, which both chapters assert (`02b:71-72`, `03:122-128`).
- THREAD Owed (line 377) asks to keep 02b:48-59 equal to 03.

### 02b-C14 (L) -- $u_{ik}$, $v_{jk}$ are attributed to a later chapter although 00 defines them first. Owner: 02b (and 90)
- `02b:419-420`: "(the $u_{ik}$, $v_{jk}$ of @sec-heterosis-gca-sca without the line index)".
- 00 introduces them first (`00:140-141`, "with 0/1 genotypes $u_{ik}$ and $v_{jk}$").
- `90:621` cites 05b the same way.

### 02b-C15 (L) -- the condition for tester independence is not stated the way 00 states it. Owner: 02b
- `02b:537-544` says the GCA "does not depend on the tester set (@sec-hybrid-programme)" under "without dominance".
- `00:155-159` makes that statement conditional on no epistasis as well ("The first statement needs the absence of epistasis").
- It holds for `gv` by construction ($\mathbf X\boldsymbol\beta$), but the cited condition is incomplete.

### 02b-C16 (L) -- two names for the non-binding ceiling. Owner: 02b
- `02b:889-890`: "a budget above the attainable maximum restricts nothing".
- 09 and 90 name that ceiling $\alpha_{\text{trunc}}$: "$\alpha_{\max} \ge \alpha_{\text{trunc}}$ restricts nothing" (`09:443`); "the loss at which the budget stops binding, a ceiling for $\alpha_{\max}$" (`90:306`).

### 02b-C17 (L) -- later chapters attribute to 02b slightly more than it does. Owners: 08, 04c
- `08:454` says "@sec-response already checks that function" (`sel_intensity()`). 02b uses `sel_intensity()` (`02b:131`, `216`) and sets it beside a finite-$N$ Monte Carlo (`02b:226-230`, `274-277`). No chunk asserts it against $\varphi(z)/(n/N)$. Owner: 08.
- `04c:562-563` refers to "the gametic-phase disequilibrium @sec-response defines". 02b defines the covariance term (@eq-response-ld) and only reports Bulmer's gametic-phase mechanism, unread (`02b:323-326`). Owner: 04c.

### 02b-C18 (L) -- the Response to selection table of 90 is incomplete and has one stale row. Owner: 90
- Still open: THREAD Owed line 378. $i_{\text{real}}$, $e$ / $\mathbf e$, $\bar e_{\text{sel}}$, $a_i$, $b_j$, $K$, $\bar g$, $\mathbf y$ and $S_I$ are used by 02b; $S_I$ is present, the rest are missing.
- Stale row: `90:633` gives Robertson's limit with "half-life $1.4 N_e$". 11c corrected that to an upper bound, $t_{1/2} \le 1.4 N_e$: "'about $1.4 N_e$' is not what the source says" (`11c:91-101`). The row belongs to 11c's material, but it sits in the table 02b's symbols live in.

## Owed items naming 02b, status in the current text

| Owed item (THREAD) | Status |
|---|---|
| 00: "opposite pool's frequencies", 02b:584-586 (line 82) | **Open**. See 02b-C3. |
| 00-C5: $\pm a_k$ citation, 02b:540-543 (line 83) | **True, confirm only.** `00:142-145` fixes homozygotes at $\pm a_k$ about the midpoint. `05b:186` (@eq-het-genotypic-value, $\sum_k a_k(2x_k - 1)$) is the same scale. $2a_k = \beta_k$ follows. No change is needed and the item can be struck. |
| 02-M9: mixture-base derivation belongs to 02b (line 338, marked settled) | **Reopened in substance.** 02 now carries the full derivation. See 02b-C1 and 02b-C2. |
| 09-M12c: K&N "not read" (line 768) | **Open**. See 02b-C6. |
| foundations-C6 / part-M4: second GCA/SCA run (line 382) | **Open**. See 02b-C7. |
| 11c "keep true" (line 372) | **Broken by 11c's revision.** Fix in 02b, see 02b-C4. |
| 11c:21 / 11c:114-115, 04d:260 (lines 370, 371, 373) | Appear settled in 11c and 04d. `11c:83` and `11c:121` say "one round" and "neither the genetic selection differential"; `11c:470` says "two divergent pools do not add to it"; `04d:453-457` says "one round". Strike at the 02b entry rewrite after confirmation. |

## Transitions and promises (check 6)
- **Opening.** It names 02 as the predecessor and gives a reason. Half of that reason is false (02b-C1).
- **Close.** `02b:922-925` hands to 05b and then 03. That matches `_quarto.yml`. 05b's opening lists what 02b gave it (`05b:38-42`), and that list inherits 02b-C3.
- **Forward promises kept:**
  - @sec-cycles reports a seed-dependent crossover (`02b:36-38`; `11b:55`, `11b:722-727`).
  - @sec-limits supplies the random-selection control (`02b:341`; `11c:466-470`).
  - @sec-alphasimr is a different object, with $r$ taken against the breeding value (`02b:298-301`; `04c:939-945`).
  - The usefulness criterion uses `sel_intensity()` (`02b:104-105`; `08:419-424`).
  - @sec-ocs states the constraint as an inequality and does not derive it from the restricted index (`02b:887-890`, `914-915`; `09:155-161`, `09:443`).
- **Forward promise not kept as written:** @sec-limits (02b-C4).

## Numbers (check 3)
- No other chapter quotes a 02b number. Searched for 1.774, 0.702, 4.742, 22.48, 25.20, 0.6172, 0.6538, 0.2195 and 0.1406.
- 09 recomputes the restricted-index example with 02b's matrices (`09:144-145`, "as in 02b") and prints its own value.
- The frozen 02b values match THREAD's 02b entry: 13 percent, 0.006 (s.e. 0.016), 5.5 percent, 0.046, ratio range 0.107-0.5, 22.4837, 0.217 against 0.22.
- One wording error in THREAD (line 349): "mean realised intensity against the finite-N normal expectation 1.771" omits the realised value. It renders as 1.776.

## Broken references
None. Every `@sec-`, `@eq-` and `@tbl-` in 02b resolves: 38 distinct targets, in 02b, 00, 01, 02, 03, 04c, 05, 05b, 06, 07, 08, 08b, 09, 11b, 11c and 12.

## Inbound citations of 02b (self-citations discarded; one count per occurrence)

| Source file | `@sec-response` | `@sec-response-genic` | total |
|---|---:|---:|---:|
| 04c | 14 | 1 | 15 |
| 11c | 6 | 0 | 6 |
| 09 | 4 | 1 | 5 |
| 05b | 2 | 3 | 5 |
| 11b | 2 | 2 | 4 |
| 03 | 4 | 0 | 4 |
| 04d | 3 | 0 | 3 |
| 02 | 2 | 0 | 2 |
| 08 | 2 | 0 | 2 |
| 04f | 2 | 0 | 2 |
| index | 2 | 0 | 2 |
| 90 | 2 | 0 | 2 |
| 92 | 2 | 0 | 2 |
| 00 | 1 | 0 | 1 |
| 05 | 1 | 0 | 1 |
| 91 | 1 | 0 | 1 |
| **total** | **50** | **7** | **57** |

Equation and table anchors cited from outside 02b:
- @eq-response-breeders 4 (08:423, 04c:942, 04d:454, 90:665)
- @eq-response-genic 2 (02:1109, 04c:535)
- @eq-response-ld 2 (11c:450, 11c:849)
- @eq-response-restricted 1 (04c:1398)
- @eq-response-smith-hazel 1 (04c:1372)
- @tbl-response-restricted 1 (09:137)

57 matches `part-introduction-r2.md:95`. With 57 inbound citations from 16 files, 02b has a well-established role in the book.
