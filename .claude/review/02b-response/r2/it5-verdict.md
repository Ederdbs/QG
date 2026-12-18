# 02b-response -- round 2, iteration 5 -- verdict (narrow confirmation of the post-it4 fixes)

Text judged (uncommitted tree of `review-round2`): the replaced clause of `book/02-subdivided.qmd`
(1529-1531) and the block moved in `book/02b-response.qmd` (now 1024-1042), with what depends on
them. `diff` of every `book/*.qmd`, `R/*.R`, `_common.R` and `references.bib` against the it4
snapshot (`scratchpad/ch02b/verdict4/tree.pMG8JF`) reports differences in these two files only.
Checks run in `scratchpad/ch02b/it5v.hrwLiT/`. 11c-D16 not judged (user arbitration).

```
VERDICT: APPROVED
```

PREVIOUS IDS (re-review only)

- 02-D13 -- CLOSED -- the claim that @sec-limits pushes the proxy until it breaks is gone. The new clause (`02:1529-1531`) says that @sec-limits measures, against a random-selection control, the covariance between loci that selection builds. 11c holds that measurement (`11c:34-37`, `465-476`, callout `687-697`) and the clause agrees with `02b:747-750` and `02b:1234-1235`. It states no sign, size or scale, and no response.
- 02b-M19 -- CLOSED -- the paragraph "Constraining a group coancestry while maximising gain" stands directly under the section lead-in (`02b:1018-1042`), before the head "Restricted selection indices" (`1044`). The restricted-index equation, the expected-gain formula, the table, the check and "Four differences" now follow under their own head.
- 02b-D1 to D9, M1 to M18 -- remain CLOSED -- the only change in 02b is the position of one prose block; no line was edited.

DISQUALIFYING FAILURES

None.

NON-DISQUALIFYING OBSERVATIONS

None.

WHAT WAS VERIFIED

- Pure move in 02b -- `diff <(sort it4) <(sort tree)`: the same lines, order only.
- Chunk code and inline R, 02 and 02b -- `chk.R`: `knitr::purl` output identical to the it4 snapshot in both chapters; multiset of inline `r` expressions identical; no duplicate anchor. The it4 execution results therefore apply; chunks were not rerun.
- Definitions and first uses -- `grep`: the moved block uses `\hat{\mathbf{g}}` (first at 869) and `\theta_S` (first at 702), both earlier; `\bar g`, `\mathbf{c}`, `K` and `\boldsymbol\Gamma` are defined in the block. Nothing in it relies on `Q`, `C` or `\Sigma_G` of the restricted paragraph. `@eq-response-expected-gain` is defined at 1071 and cited only after it (1125, 1161). `@eq-response-restricted` has the same in-paragraph forward citation at 1048 as before the move, defined at 1058.
- Seam under the restricted head -- read 1044-1080: "In the example of @tbl-response-smith-hazel" follows the substitution statement, and "The chunk below" still points to the first chunk after it.
- Sentences that depend on paragraph order -- read the lead-in ("two earlier lineages", names neither first), the callout (`02b:1211-1218`), `09:127-161`, `index.qmd:116-121`, `04c:1397-1403`. In the callout, "closest to the second" takes its antecedent from the two items listed in the sentence before it (restricted index, then optimum contribution selection), so it still denotes optimum contribution selection although the body now presents that lineage first. None of the other passages refers to the order.
- Stale pointer -- `grep -rn 'pushed until'` over the `.qmd` and `.R` files under `book/`: no match.
- 11c quantity -- `limits_variance.csv`: max |var_g - var_genic - gap| = 6.6e-15, so the gap that 11c contrasts with the random arm is realised minus genic variance.
- Download scripts -- `make_downloads.R` on a scratch copy of the tree: exit 0; `02-subdivided.R` and `02b-response.R` byte-identical to the tracked ones, both parse; the new clause is at `downloads/02-subdivided.R:1594-1595`.

NOT VERIFIED

- Quarto HTML and Typst render, `_freeze`, `docs/` -- not rendered (part close); not decisive for the two changes.
- Items listed as not verified in `it4-verdict.md` (textbooks at full text, twenty-draw replication of 11c) -- unchanged, not rerun; neither change rests on them.

## Open IDs by owner

- Writer, programmer: none for 02b or for the 02 passages judged here.

## Owed

Unchanged from `it4-verdict.md`.
