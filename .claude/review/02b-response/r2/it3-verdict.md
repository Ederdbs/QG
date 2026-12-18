# 02b-response -- round 2, iteration 3 -- verdict (re-review, last content iteration)

Text judged: `book/02b-response.qmd` (uncommitted working tree of `review-round2`), the
`book/index.qmd` item 3 change and what depends on them. Changes were located by `diff` against the
iteration-2 judged snapshot (`scratchpad/ch02b/verdict2/`). Checks run in
`/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch02b/verdict3/`
against the installed `hybdiv`. 11c-D16 not judged (user arbitration).

```
VERDICT: APPROVED
```

No disqualifying failure is open. One non-disqualifying observation is open (02b-M18).

PREVIOUS IDS (re-review only)

- 02b-M10 -- CLOSED -- the "two sizes" paragraph (0.032, 1.42, 1.43) is gone and the error-rate prose is condensed to the rule, its assumption, the false-alarm rate, the power point and the pointer to the interval (`02b:297-337`); the limitation (a passing assertion excludes no gap of that size) is kept.
- 02b-M13 -- CLOSED -- one orientation, predicted minus realised, declared at `:166-172` and followed at `:203-209`, `:224-235`, in `cap_gap`, `cap_rep`, the chunk definitions (`rel_gap`, `rel_int`, `rel_res`), the replicated table labels, the rank and z statements and "residual part" throughout; seed 1 gives 0.791 = 0.245 + 0.546. @tbl-response-gap row labels carry no sign. The one later sentence found that reuses the response gap, 90:642-644, is sign-free.
- 02b-M14 -- CLOSED -- both statements are restricted to the joint best linear predictor with known means and covariance matrices (`:965-973`), as `:869-888` derive it.
- 02b-M15 -- CLOSED -- response is said not to be derived and the nearest result is named a variance; a search of 00, 01, 02 for response and variance results found no derivation of response.
- 02b-M16 -- CLOSED -- the necessary-condition form is gone from 02b and from index item 3; `:593-607` states the exact condition (constant ratio of the weighted sum), then a sufficient, not necessary one with effects fixed, both untested; index item 3 states the same sufficient condition, with fixed effects implied by its additive-trait condition. Copies of the old form outside this text are listed under Owed.
- 02b-M17 -- CLOSED -- the drift statement is in expectation and says a single trajectory need not satisfy it (`:746-751`); agrees with 02:700-707.
- 02b-D1 to D9, M1 to M9, M11, M12 -- remain CLOSED -- the iteration-3 diff reaches the text of D3 (opening, callout) and D6 (error-rate paragraph); neither is undone, and the D6 numbers were recomputed.

DISQUALIFYING FAILURES

None.

NON-DISQUALIFYING OBSERVATIONS

- 02b-M18 `02b-response.qmd:618` and `:699` -- clarity. "A statement about the proxy" and "The proxy is incomplete in two further ways" have lost their antecedent: the sentence that introduced gene diversity as a proxy was replaced under M16, and the word now occurs nowhere earlier in the chapter.

WHAT WAS VERIFIED

- Chapter code -- `knitr::purl` then `source("ch.R")`: ran in 3.7 s, every `stopifnot()` passed. `knitr::knit` of a copy (same sha1 as the tree file): no "## Error" or "## Warning" block, inline values evaluate.
- Download script -- `downloads/02b-response.R` runs top to bottom in an empty directory; `diff` against `knitr::purl(documentation = 2)` of the chapter shows only the setup header and the removed "Reproduce" footer.
- Gap, seed 1 -- independent `v.R` (own intensity, `lm()` residuals): predicted 5.9077, realised 5.1164, gap 0.7913 = 0.2453 + 0.5460, residual share 0.690; relative 0.1339 = 0.0415 + 0.0924.
- Seeds 1-30 -- `v.R`: additivity of the parts to 1.3e-14 (absolute) and 2.5e-15 (relative); mean 0.0063, s.e. 0.0161, s.d. 0.0882, positive in 19, seed 1 rank 1, z 1.45, 95 % t interval [-0.0266, 0.0393], mean parts -0.0012 and 0.0075.
- Rule error rates -- `v.R`: false alarm 0.0549, 0.8-power gap 0.0460; direct Monte Carlo (2e5 sets of 30 normals, seed 5) fails at 0.0556 and 0.8004.
- Drift in expectation -- `v.R`, Wright-Fisher, two pools, 2N = 40, 5 generations, 2e5 loci, seed 9: change in GD_BS / loss of GD_WS 0.49998, change in GD_T / change in GD_WS 0.50002.
- Sufficient condition (M16) -- algebra: with beta and the trait loci fixed, h_bar = c1 GD_WS and Cov = c2 GD_WS give sum beta^2 h = n (mean(beta^2) c1 + c2) GD_WS. The bracket identity holds numerically (`v.R`, 1.8e-15). It is not necessary because the two terms may vary in compensation.
- Knitted values elsewhere in the text -- pairing term 0.032; dominance example 0.9216 and 0.5376; covariance term seeds 31-230 mean -0.212, z -0.65; Monte Carlo gain 0.217 against 0.22 and -0.002 against zero.
- Cross-references -- 40 labels resolve; the nine citation keys are in `references.bib`.
- Dependent text read -- 02:700-707, 1105-1122, 1495-1521; 05b:36-42, 505-542; index:92-152; 04c:1318-1332, 1396-1403; 08:452-454; 09:46-56, 134-146; 11b:48-60; 11c:442-475; 90:610, 636-646; 03:20-40.

NOT VERIFIED

- Falconer and Mackay (1996), Smith (1936), Hazel (1943), Bulmer (1971), Kempthorne and Nordskog (1959) at full text -- not read here; each limitation is disclosed in the text or rests on the earlier reference checks; none decisive.
- The twenty-draw replication of 11c -- not rerun; 02b only reports what 11c states.
- Quarto HTML and Typst render, `_freeze`, `docs/` -- not rendered (part close).

## Open IDs by owner

- Writer (02b): 02b-M18 (non-blocking).
- Programmer: none.

## Owed (none blocks 02b: in each case 02b's own text is correct and does not take the result from the passage)

Earlier chapters, editable now:

- `02` (writer of 02): `02:1515-1521` still says gene diversity is a proxy "only if effect sizes are unrelated to which loci lose diversity", without the additive and complete-factorial conditions; `02:1116-1120` states the within-pool result for A x B hybrids without them. The "only if" is false as a necessary condition: if every h_k is scaled by one factor c, sum beta^2 h and GD_WS both scale by c however effect size relates to the loss (1 - c) h_k. It now contradicts `02b:600-607` and index item 3. This is a defect of 02 under criteria 1 and 2 that its approval (STATUS-r2) did not weigh against the present 02b; it does not reopen 02b, and it has to be settled before the Foundations part closes.
- `index` (writer): item 2 (`index.qmd:96-97`) states the drift directions without "in expectation" (the M17 shorthand). Non-disqualifying on the index; non-blocking.

Later chapters, to be judged in their own review:

- `05b`: `05b:511-517` attributes to @sec-response-genic the removed "only if" condition, which that section no longer states (disqualifying for 05b if left, criteria 5 and 7); `05b:38-41` "other pool's frequencies".
- `04c`: `04c:1318-1323` attributes to @sec-response the BLUP optimum without the known-means scope, which `02b:883-886` says is not shown for BLUP with estimated fixed effects; `04c:1329-1332` calls the phenotypic case one that @sec-response does not treat; `04c:1400-1401`.
- `11c`: `11c:446-447` "`eff_dim()` is the exception".
- `90`: `90:646` points to an $H$ that 02b no longer has; `90:610` "response to one cycle of selection".
- `08`: `08:454`. `09`: `09:138-146`, the restriction matrix is still $\mathbf R$.
- THREAD: the 02b entry (from THREAD:343) describes the earlier text (removed "power and threshold" pair, old line numbers).
