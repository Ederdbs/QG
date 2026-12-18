# Chapter 10 (book/10-combinatorial-selection.qmd, 1610 lines) -- references, ROUND 2, iteration 1

Keys cited in the chapter (non-cross-reference): `caballero2002` (l.88), `mullen2011` (l.883), `debeukelaer2018` (l.1336), `haimes1971` (l.1364). All four resolve in references.bib. The 34 distinct `@sec-/@fig-/@tbl-/@eq-` targets all resolve to a label in book/*.qmd. No `@` key is unresolved.
Round-1 line numbers (l.40, l.734) are stale; the chapter grew. Round-1 report: it1-refs.md (B1-B5).

## Round-1 items: status now

- 10-B1 (debeukelaer2018 objective mischaracterised as allele coverage) -- CLOSED. l.1336-1362 now says E-NE only, "the average distance from each selected entry to its nearest other selected entry ... a distance-based diversity measure, not allele coverage", "the authors state they ran these experiments only for E-NE", and l.1356 "on a distance-based objective without an index or a coancestry budget". FULL TEXT (Core Hunter 3 PDF): E-NE defined "the average distance between each selected accession and the closest other core entry"; Results heading "Optimizing E-NE and A-NE with local searches"; "configured to maximize E-NE"; "We performed these experiments only for the E-NE measure". Matches.
- 10-B2 (caballero2002 molecular coancestry) -- still OK, FULL TEXT, p.291: "The molecular coancestry between all pairs of individuals can be simply obtained by applying Malecot's (1948) definition but referring to identity in state instead of identity by descent". l.88 claim ("molecular coancestry of @caballero2002, values in [0,1]") consistent.
- 10-B3 (debeukelaer2018 details) -- still OK, FULL TEXT, re-read: four datasets rice/coconut/maize/pea; ranking PT > GA > RD ("parallel tempering yields the highest E-NE values ... the genetic algorithm also outperforms random descent, it is not as effective as parallel tempering"); "The twelve resulting p-values were adjusted ... Holm's method. All differences were statistically significant at alpha = 0.05" (Wilcoxon rank-sum); "random descent" described in the paper as "hill-climber (random descent)" in the Discussion; PT = parallel replicas each running the random-descent procedure.
- 10-B4 (comstock1949) -- chapter 10 does not cite it (grep: no `@comstock1949`). Bib metadata correct (Crossref, round 1). Nothing to do for chapter mode.
- 10-B5 (epsilon-constraint, Haimes) -- the chapter now cites `@haimes1971` (l.1364). See 10-B8 below: metadata checked, attribution of the NAME still not verifiable from full text.

## New findings (round 2)

### 10-B6 -- l.1356-1358 (callout "If the DE ever looks unconvincing on real data") -- WRONG (minor attribution wording)
Text: "extra sophistication inside a *single-solution* algorithm bought a rank there and not the win".
Source (Core Hunter 3, FULL TEXT, "Genetic algorithm" subsection and Algorithm 3): the GA is population-based ("a population of initially randomly generated solutions", population size p = 25, selection, crossover, roulette survival), with random descent as its mutation operator. The "more elaborate" method that beat the hill-climber but lost to parallel tempering is therefore the GA, which is not a single-solution algorithm; parallel tempering is the multi-replica one. The factual ranking in l.1342-1348 is right; only the "single-solution" label for the elaborate method is wrong.
Fix: "extra sophistication in the update rule (a population with crossover) bought a rank there and not the win", or drop "single-solution".

### 10-B7 -- l.964 (section "Differential evolution") and l.48 -- MISSING SOURCE (low)
DE is introduced as the chapter's main optimiser with no citation of the algorithm. Storn & Price (1997), J. Global Optim. 11(4):341-359, doi:10.1023/A:1008202821328, is already in references.bib as `storn1997` and its metadata is correct (DOI resolved at Crossref: Storn, Price; title; vol 11; pp 341-359; Dec 1997). `storn1997` is not cited in any book/*.qmd (grep). Propose citing it at first mention of DE (l.48 or l.964), and `mullen2011` stays for the R package. (Full text of Storn & Price not read; used only as the algorithm's primary source, no specific result attributed.)

### 10-B8 -- l.1364 -- `haimes1971`: metadata OK, attribution of the NAME "epsilon-constraint method" UNVERIFIED
Bib: author "Haimes, Y. Y. and others", title "On a bicriterion formulation of the problems of integrated system identification and system optimization", IEEE Trans. Syst. Man Cybern. SMC-1(3):296-297, 1971, doi:10.1109/TSMC.1971.4308298. Crossref resolves the DOI to that title, journal, volume/issue, pp. 296-297, July 1971 (the Crossref record has no author field). A Springer reference list found by web search gives the authors as Haimes, Lasdon and Wismer (title spelt differently) -- consistent with round-1's from-memory third-author note; the bib's "and others" is therefore accurate as far as it goes. Looked in: local reference/ (not there), Crossref, web search (IEEE page is paywalled; no open full text; PubMed/PMC not applicable, engineering journal). The two-page paper was NOT read, so that the paper itself introduces/uses the epsilon-constraint formulation "maximise one objective subject to a bound on the other" stays UNVERIFIED. This is the standard attribution in the multiobjective literature, but I did not see it in the source. Not decisive: no number depends on it.

### 10-B9 -- l.882-884 -- "NP at least ten times the number of parameters, the guidance of the DEoptim.control help page" -- OK (FULL TEXT of the help page)
Installed DEoptim: "NP: number of population members. Defaults to NA; ... reset ... as 10*length(lower). For many problems it is best to set NP to be at least 10 times the length of the parameter vector." The sentence is faithful. `mullen2011` metadata checked: authors Mullen, Ardia, Gil, Windover, Cline; JSS 40(6); 2011; DOI resolves to "DEoptim: An R Package for Global Optimization by Differential Evolution"; the bib page range "1--26" matches the journal article (page not in the Crossref record; JSS articles are pp. 1-26, not independently checked).

### bib-side defect found while checking (relevant to the DE section, uncited book-wide)
### 10-B10 -- references.bib `carvalheiro2010` -- WRONG (DOI) and UNCITED
Bib DOI `10.1590/S1516-35982010000700004` resolves to a different paper (Stabile et al., Rev. Bras. Zootec. 39:1418-1428, a forage-grass paper). The paper "Optimum contribution selection using differential evolution" (Carvalheiro, Queiroz, Kinghorn; Rev. Bras. Zootec. 39:1429-1436, July 2010) has DOI `10.1590/s1516-35982010000700005` (Crossref query by title: authors, journal, volume, pages match the bib otherwise). Fix: change `...004` to `...005`. No book/*.qmd, R/ or README cites it. It is the natural prior-work citation for the DE-on-OCS approach of this chapter (l.964 onward); I did not read the paper, so I propose it only as an existence-checked candidate, no result attributed.

## Unsupported claims
None new that are literature claims. The remaining numbers in the chapter are in-repo computed results (`fmt()` inline, chunks) or cached CSV files stated as such. NOT checked here: the "4.5e5 evaluations" statement of CLAUDE.md (not in the chapter text, no run in repo; round-3 verdict already notes it).

## NOT VERIFIED (explicit)
- 10-B8: that Haimes et al. (1971) itself states the epsilon-constraint formulation (full text unreachable; looked in reference/, Crossref, web search).
- Storn & Price 1997 and Carvalheiro et al. 2010 content: existence and metadata only, no result attributed in the chapter.
- mullen2011 page range 1-26: not independently confirmed (Crossref record has no page field).

## Summary
Citation attributions checked: caballero2002 x1, mullen2011 x1 (+ help page), debeukelaer2018 x1 (callout, 6 sub-claims), haimes1971 x1. FULL TEXT: 3 sources (Caballero & Toro 2002 PDF, Core Hunter 3 PDF, DEoptim.control help page). ABSTRACT-only: 0. UNVERIFIED: 1 (Haimes full text). Bib metadata verified by DOI: caballero2002, debeukelaer2018, mullen2011, haimes1971, storn1997 correct; carvalheiro2010 DOI WRONG. Open findings: B6 (wording, WRONG minor), B7 (MISSING SOURCE low), B8 (UNVERIFIED), B10 (bib DOI, UNCITED). Round-1 B1-B3 closed/OK.
