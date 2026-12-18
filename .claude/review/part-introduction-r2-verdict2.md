# Verdict, part review round 2, second pass: Introduction (item 7 of `book/index.qmd`)

VERDICT: APPROVED

PREVIOUS IDS (re-review only)
- introduction-D1 -- CLOSED -- the scope problem is fixed. "Under the first rule" (index:132-133) now governs the parenthesis "(@sec-cycles)" and nothing else. @sec-programme has moved out of the evidence for item 7's claim into its own sentence (index:137-141), which says it is "not a check of it". Each reason that sentence gives agrees with its source:
  - "no hybrids": the product is a line (04d:19-21; A1 is left at 04d:1060-1061).
  - "no $\alpha$ budget": 04d:1015-1025 calls the budget "a proposal" and says it is "not tested". 11b:46-50 says the same.
  - "parents recycled on their own phenotype or genomic prediction": recycling is from EYT+AYT, and from the PYT under lever 2, on phenotype or on the `gs_boost` surrogate (04d:78, 04d:112, 04d:357, 04d:479-484).
  - "as a stock": 04d:10-14.
  - "do not transfer to each other": 04d:1064-1065.
  The dangling antecedent is also gone. "The AlphaSimR primitives of @sec-alphasimr" (index:138) is now explicit, and it matches 04d:16-19. Item 7 no longer implies that `run_cycles()` uses AlphaSimR.
- introduction-C1 -- CLOSED (round 2, first pass) -- unchanged since then.
- introduction-C2 -- CLOSED (round 2, first pass) -- unchanged since then.
- introduction-C3 -- CLOSED (round 2, first pass) -- unchanged since then.
- introduction-C4 -- not re-judged -- Owed to 11. Not H.
- introduction-C5 -- not re-judged -- Owed to 08b/11b/12. Not H.
- 11c-D16 -- not re-judged -- awaiting the user's arbitration. Its text ("-- and then forecast with Robertson's formula ... (@sec-limits)") is unchanged word for word and now sits at index:134-137.

DISQUALIFYING FAILURES
- None.

NON-DISQUALIFYING OBSERVATIONS
- introduction-M1 index:139 -- "parents recycled on their own phenotype or genomic prediction". @sec-programme fits no genomic prediction. Its `ebv` is a phenotype simulated at `gs_boost` times the replication, a stand-in whose accuracy is assumed and not earned (04d:479-484, 04d:1037-1039). The clause still classifies the recycling rule correctly as own-merit, which is all the sentence needs to rule the chapter out as a check of item 7. It is a looseness of description, not a wrong conclusion.

WHAT WAS VERIFIED
- The changed text -- `git diff -- book/index.qmd`, and a read of index:25-50 and index:80-142. The only change since the first round-2 verdict is item 7. The 11c-D16 clause is byte-identical.
- The claims of the new @sec-programme sentence against 04d -- read 04d:1-30, 04d:70-80, 04d:108-114, 04d:352-360, 04d:440-447, 04d:474-484, 04d:1000-1075. Greps for `recycl`, `genomic prediction|GEBV|proxy|mimick` and `gs_boost` in 04d. Each clause is supported at the lines cited above.
- 11b agrees with the new sentence -- read 11b:40-52. @sec-programme "has no $\alpha$ budget" and is "a proposal".
- Labels -- `grep '{#sec-...}'`. `sec-programme-assumptions` (04d:1026), `sec-programme` (04d:1), `sec-alphasimr` (04c:1), `sec-cycles` (11b:1), `sec-limits` (11c:1) and `sec-hp-cycle` (00:67) all exist.
- Dependents -- grep for the removed phrase ("pointing the same" / "same AlphaSimR primitives") in book/*.qmd and README.md: no hits. No other text restates the old clause.

NOT VERIFIED
- The rendered `docs/index.html` -- the response states that the second fix was not rendered. This is about publication, not content, and it does not bear on the verdict.
