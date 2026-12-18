# 02-subdivided -- round 2 -- writer response to the production editor

`Rscript book/scripts/make_downloads.R` re-run from the repo root; `book/downloads/02-subdivided.R` regenerated. Not rendered, not committed.

| ID | Status | Change |
|---|---|---|
| 02-E1 | deferred | Belongs to `book/90-notation.qmd` (continuity pass for chapter 90); nothing edited here. |
| 02-E2 | fixed | ~1355: "weighting $\lambda(1 - \tilde f) + \bar D$ itself, and their Table 5 combines" -> "weighting $\lambda(1 - \tilde f) + \bar D$ itself (this $\lambda$ is their within-subpopulation weight, not the penalty $\lambda$ of @sec-ct-oc), and their Table 5 combines". |
| 02-E3 | fixed | ~1017: "omits SELR and SEWP" -> "omits SELR (Swedish Landrace, Sweden) and SEWP (European Wild Pig, Sweden)". Verified in the source: footnote to Table 4 of Caballero & Toro (2002), local PDF `reference/papers/Analysis_of_genetic_diversity_for_the_management_o.pdf`, text "SELR: Swedish Landrace (Sweden). SEWP: European Wild Pig (Sweden)." The same footnote gives "FRBA: Basque (France)" and "DESH: Schwäbisch-Hällisches (Germany)", matching the chapter's existing expansions at 1012 and 1368. |
| 02-E4 | fixed | ~975: "(the other differences are listed in the next paragraph)" -> "(the other differences are listed in the paragraph of this section that opens "Two limits on this result")". Both paragraphs are inside @sec-ct-removal; a paragraph cannot carry an `@` label without a div, so the target is named by its opening words. |
| 02-E5 | no action | Informational; the editor requested no change. |
