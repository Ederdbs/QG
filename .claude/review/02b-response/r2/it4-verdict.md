# 02b-response -- round 2, iteration 4 -- verdict (re-review of the post-it3 diff)

Text judged (uncommitted tree of `review-round2`): the changes to `book/02b-response.qmd`
(editor and writer), `book/02-subdivided.qmd` (two passages) and `book/index.qmd` (item 2), the
retained `@sec-limits` clause of 02, and what depends on them. Changes were located by `diff`
against `scratchpad/ch02b/verdict3/02b-response.qmd` (identical to `pre-editor.qmd`) and the
snapshots in `scratchpad/ch02b/writer-it4/`. Checks run in `scratchpad/ch02b/verdict4/`.
11c-D16 not judged (user arbitration).

```
VERDICT: REJECTED
```

By file: `02b-response.qmd` -- no disqualifying failure open; `index.qmd` item 2 -- no failure;
`02-subdivided.qmd` -- one disqualifying failure (02-D13), a retained clause in a paragraph
rewritten in this iteration. The rejection rests on 02-D13 alone.

PREVIOUS IDS (re-review only)

- 02b-M18 (= 02b-E11) -- CLOSED -- `02b:631` no longer uses "proxy"; `02b:712` introduces the noun with its referent ("As a proxy for the variance among hybrids, gene diversity ..."). It is the only occurrence left in the chapter.
- 02b-D1 to D9, M1 to M17 -- remain CLOSED -- the diff reaches text under several of them (response-gap identities, error-rate pointer, genic section, restricted index); none is undone and no chunk code changed apart from the `cap_gap` caption string and the position of `response-recoding`.
- Owed 02 (it3: "only if" condition; missing additive and complete-factorial conditions) -- SETTLED -- `02:1118-1121` and `02:1517-1529` carry the conditions and the sufficient, not necessary, condition of `02b:600-607` and index item 3, with effects fixed and "not tested"; response is said not to be derived.
- Owed index item 2 (it3) -- SETTLED -- "in expectation" at `index.qmd:97`; agrees with `02:700-707` and `02b` callout.

DISQUALIFYING FAILURES

- 02-D13 [criteria 5, 7 and 3] `02-subdivided.qmd:1529-1530` (copied to `downloads/02-subdivided.R:1594`), paragraph "The within term is the one with a future" -- "The proxy is also blind to disequilibrium; @sec-limits is where it is pushed until it breaks." "It" is the proxy the same paragraph defines: gene diversity, through its within-pool part, for genic variance. The current 11c contains no test of that proxy. Its variance experiment (`11c:463` onwards) measures $\operatorname{Var}(\mathbf X\boldsymbol\beta) - V_{\text{genic}}$ against a random-selection control; that difference is by construction the part that genic variance, the proxy's target, excludes. No gene-diversity quantity is set against any variance there (a search of 11c for `GD` finds it only in the list of one-locus metrics at `11c:445`). The one remark linking genic variance to allele-frequency drift is declared an untested hypothesis (`11c:302-307`), no response is computed (`11c:37-38`, `842`), and nothing varies $F_{ST}$, $N$, $n_{sel}$ or the number of markers (`11c:70-72`), so nothing is pushed to a point of failure. What 11c does show is that a covariance term which one-locus metrics cannot see is negative under selection at one scale. `02b:747-749` states this and adds that 11c "does not compare a gene-diversity trajectory with a variance trajectory"; the two chapters contradict each other, and 02 announces a result of the book that the cited chapter does not hold. It also follows, in the same paragraph, "this condition is not tested". The reading "the blindness is where 11c shows a nonzero term" was weighed and does not carry the words "the proxy ... breaks". Earlier records already noted the mismatch (11c continuity report item (b); 11c-M7, owed outside 11c; `part-foundations.md:95`, "keep true"); it is untrue against the present text and falls to 02.

NON-DISQUALIFYING OBSERVATIONS

- 02b-M19 `02b-response.qmd:1065-1079` -- structure (from the E13 move). The paragraph on the restricted index and `@eq-response-expected-gain` now stands under the run-in head "Constraining a group coancestry while maximising gain" (`:1045`), which is about optimum contribution selection; the restricted-index lineage it belongs to has its own head above. The paragraph names its object in its first line, so no claim is wrong. Non-blocking.

WHAT WAS VERIFIED

- Chapter code, 02b and 02 -- `scratchpad/ch02b/verdict4/run.R` (`knitr::purl` + `source`, then `knitr::knit`) on copies of the tree files: both ran, every `stopifnot()` passed, 0 "## Error"/"## Warning" blocks. The moved chunk `response-recoding` runs in its new place.
- Installed package -- `v.R`: 221 functions defined in `R/` compared in formals and body with the installed `hybdiv`, 0 differ.
- @eq-response-gap-intensity -- `v.R`, seed 1, `lm(gv ~ I)`: b S_I = 5.662383 and i_real r sigma_A = 5.662383.
- @eq-response-gap-residual -- algebra: nu has mean zero, so mean over the selected of nu = (mean_sel gv - mean gv) - b S_I; `v.R`: both sides -0.5460151. Same statement and sign as the old identity (2) and as chunk `dev2`; gap = intensity part minus mean nu follows.
- @eq-response-cov-design -- `v.R`, own factorial from `sim$GL`, population divisors, 60 loci: maximum deviation 9.3e-16.
- @eq-response-default-index, @eq-response-expected-gain -- text identical to the it3 text, moved or displayed; slope-times-differential form of the expected gain checked algebraically (i Cov(b'y, g)/sd(b'y)).
- `cap_gap` -- evaluated: "top 60 of the 625 hybrids on the index ... 25 + 25 lines, 2000 markers, 300 QTL, h^2 = 0.5, fst = 0.15, seed 1"; matches the chunk.
- Citations in the lineage callout -- `quarto pandoc --citeproc` on the cluster: order kept, "reported through it" follows the 2020 entry.
- E12, E13, E14 -- read: the recoding lead-in states the two statements the callout makes and the chunk asserts; the expected-gain formula precedes its uses; "the cited textbook" is unambiguous.
- Replaced pointers -- each new object (@tbl-response-gap, @tbl-response-breeders, @tbl-response-genic, @eq-response-restricted, case (b), interval of the mean relative gap, joint best linear predictor) read at its target and matches.
- 02 new statements -- `v.R`, pools of 10 and 30 inbred lines, 400 loci: population-scale genic variance 42.15975 = sum beta^2 h/4 = 42.15975; mean h = 1 - theta - GD_BS = 0.3719694. Sufficient condition: algebra on V = n[mean(beta^2) h-bar + Cov(beta^2, h)]/4 with effects fixed.
- Index item 2 -- read against `02:700-707`; the drift ratios were computed in it3 (0.49998, 0.50002).
- 11c, for 02-D13 -- read `11c:1-80`, `296-315`, `423-690`, `688-865`; header of `limits_variance.csv`; `grep` for diversity terms.
- Cross-references -- no duplicate label in `book/*.qmd`; 0 unresolved in 02 (64 references), 02b (45), index (29).
- Download scripts -- `make_downloads.R` run on a scratch copy of the tree: `02-subdivided.R` and `02b-response.R` byte-identical to the tracked ones; both run in empty directories, exit 0.

NOT VERIFIED

- Quarto HTML and Typst render, `_freeze`, `docs/` -- not rendered (part close); the Typst form of the citation cluster and of the new display equations rests on the editor's scratch render.
- Falconer and Mackay (1996), Kempthorne and Nordskog (1959), Bulmer (1971) at full text -- not read; the limits are disclosed in the text; no change in this diff depends on them.
- The twenty-draw replication of 11c -- not rerun; 02-D13 rests on what 11c's text and code compare, not on its numbers.

## Open IDs by owner

- Writer (02): 02-D13, `book/02-subdivided.qmd:1529-1530` (then `downloads/02-subdivided.R`).
- Writer (02b): 02b-M19, `book/02b-response.qmd:1065-1079` (non-blocking).
- Programmer: none.

## Owed (unchanged from it3 where not listed as settled above)

`05b`, `04c`, `11c`, `90`, `08`, `09` and the THREAD entry for 02b, as listed in `it3-verdict.md`; 02b-E16 to E18 to the notation appendix.
