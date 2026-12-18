# Reference check, chapter 10b-advanced-selection (round 2, iteration 1)

Chapter: book/10b-advanced-selection.qmd (1980 lines). Bib: book/references.bib (working tree, uncommitted edits).
Read-only on the book. Numbering continues round 1 (B1-B10, in .claude/review/10b-advanced-selection/it1-refs.md).

Where I looked: local copy (reference/papers/Core Hunter 3 ... .pdf, pdftotext); Europe PMC full-text XML (Ahadi PMC11286873,
Yadav PMC12414015); arXiv PDFs (Cevallos 1511.07077); Crossref API for every DOI of the 17 cited keys; NeurIPS proceedings
metadata (Chen); Springer pages for Fisher/Minoux/Duran (blocked: 303 redirect to idp.springer.com, no text); web search
(secondary descriptions only); local R test of the `highs` package.

Check 2: the chapter cites 17 keys (ahadi2024, akdemir2021, borodin2017, cevallos2016, chen2018, cockerham1967, deb2002,
debeukelaer2018, duran1986, fernandezgonzalez2026, fisher1978, kulesza2012, minoux1978, nemhauser1978, waldmann2025,
yadav2025, younis2024). All resolve in references.bib; `@minoux1978:` (line 281) is key plus punctuation and renders (docs
html shows "Minoux (", "Minoux, M. 1978."; 0 `citation-missing`). comstock1949 is not cited here. No `@key` is unresolved.

## Status of round-1 items

| Round-1 item | Status now |
|---|---|
| B1 ahadi2024 pages | FIXED: bib now `number = {2}, pages = {113--125}`; Crossref confirms Heredity 133(2):113-125, 2024. |
| B2 chen2018 / 1 - 1/e | FIXED: line 1817-1828 now says Chen state submodularity of the DPP log-probability (FULL TEXT, it2: "log-probability of set in DPP is submodular"), calls monotone/non-negative "the book's own argument", and attributes 1 - 1/e to @nemhauser1978. The derivation in the text (eigenvalues of I + beta f at least 1, Schur complement) is sound. |
| B3 debeukelaer2018 | MOSTLY FIXED; one residual wording, see 10b-B11. |
| B4 yadav2025 | FIXED and now VERIFIED at FULL TEXT (Europe PMC XML): AUC GA 0.879, DE 0.860, PSO 0.820, SA 0.769 "confirmed visual observations for OPV (Fig. 7)"; "DE performed comparably in final fitness but took longer to run due to higher computational cost per iteration"; 583 wheat lines. The chapter text (lines 739-742) matches; the unsupported "two to three times" is gone. Previously UNVERIFIED part is resolved by deletion. |
| B5 younis2024 | FIXED: lines 1801-1804 now say only MDP, number of crosses per generation as action, delayed reward, "BREEDING GYM" (all FULL TEXT in round 1). "when to recycle" and "successors" are gone. |
| B6 fisher1978 (1/(p+1)) | STILL UNVERIFIED, see 10b-B12. |
| B7 nemhauser1978 | STILL ABSTRACT only (hypotheses match), see 10b-B12. |
| B8 minoux1978 | DOI now in the bib (10.1007/BFb0006528, Crossref confirms title, author, pp. 234-243). Full text STILL UNVERIFIED, see 10b-B12. |
| B9 duran1986 | STILL UNVERIFIED at full text, see 10b-B12. |
| B10 NSGA-II / DPP uncited | FIXED: deb2002 and kulesza2012 added, both match Crossref (deb2002 6(2):182-197; kulesza2012 5(2-3):123-286). The epsilon-constraint paragraph no longer exists (grep finds no "epsilon"); Bayesian optimisation is argued from cost and flagged "I did not run" (line 1814). |

## New findings

### 10b-B11  debeukelaer2018, lines 728-731 -- LOW, wording ambiguous
Chapter: "report that a basic stochastic hill-climber (random descent) already yields high-quality cores and that their genetic
algorithm gave no further advantage over it as a global optimiser; the genetic algorithm did outperform random descent, but 'is
not as effective as parallel tempering'".
FULL TEXT (local PDF, BMC Bioinformatics 19:203, Discussion, p. 10): "We thus conclude that parallel tempering is preferred, and
that more complex algorithms are not needed to optimize E-NE, since a basic stochastic hill-climber (random descent) already
yields high-quality cores and a global optimization engine (genetic algorithm) did not provide any further advantage." and, in
the same paragraph, "Although the genetic algorithm outperformed random descent, it showed to be slower and produced cores with
slightly lower E-NE values as compared to parallel tempering"; Results p. 6: "Although the genetic algorithm also outperforms
random descent, it is not as effective as parallel tempering". The quotation "is not as effective as parallel tempering" is
verbatim (Results). The residual problem: "no further advantage over it" (it = random descent) sits beside "did outperform random
descent" in the next clause, so the two clauses contradict each other as written. The authors' "no further advantage" is
relative to the conclusion that parallel tempering is enough (the GA is slower and not better than PT), not relative to random
descent. Fix: "...and that the genetic algorithm, although it beat random descent, was slower and slightly worse than parallel
tempering, so a global engine gave no advantage".
Also (R/12_search.R lines 126-129, roxygen of sel_local_search, outside the book): "parallel tempering to win ... not by being
individually cleverer but by combining many simple local searches". The paper says "multiple cooperating local searches" and
that "the intelligent exploitation of parallel tempering is more effective ... than the more global exploration of the evaluated
genetic algorithm"; "not by being individually cleverer" is the book's gloss. LOW.

### 10b-B12  fisher1978, nemhauser1978, minoux1978, duran1986 -- UNVERIFIED (full text), nothing disproved
- fisher1978 (lines 181 [table 272], 301): "1/(p+1) under p matroids", "proved for monotone, non-negative submodular functions".
  Looked in: Springer (blocked), Crossref (metadata correct: Fisher, Nemhauser, Wolsey; Math Programming Studies 8:73-87, 1978;
  no abstract), web search. Only secondary sources attribute the 1/(1+p) result for the intersection of p matroids to
  Fisher et al. 1978. NOT VERIFIED at FULL TEXT or ABSTRACT; plausible and consistent with the literature.
  Note on use (lines 292-296): cardinality + one partition matroid per pool is p = 3, so 1/4; the chapter does not state the
  number, and rightly treats it as a statement about the constraint class (line 304-308).
- nemhauser1978 (line 272, 285, 301, 1826): ABSTRACT only (round 1, UCLouvain DIAL): greedy attains 1 - [(K-1)/K]^K for
  nondecreasing z with z(0) = 0. Crossref metadata correct (14(1):265-294, 1978). The chapter's hypotheses agree.
- minoux1978 (lines 281-286): metadata verified; full text not reachable. The stale-gain-as-upper-bound mechanism and
  "returns the same set as plain greedy" are confirmed only from secondary descriptions (web search: lazy greedy keeps upper
  bounds on marginal gains in decreasing order and re-evaluates only the top). Crossref gives no year for this LNCIS 7
  chapter; 1978 in the bib is the volume year and correct. NOT VERIFIED at FULL TEXT.
- duran1986 (lines 1342-1346): Crossref confirms Math Programming 36(3):307-339, Oct 1986. NOT VERIFIED at FULL TEXT. Secondary
  descriptions (Fletcher and Leyffer) say the original method alternates NLP subproblems and a MILP master and converges in a
  finite number of steps; the chapter's variant (cut at the violating 0/1 point, no NLP) is the book's own specialisation.
  "each cut strictly removes the infeasible point that generated it" is correct by inspection (the cut at x-bar evaluated at
  x-bar gives f(x-bar) <= b, false when x-bar is infeasible) and finite termination follows from the finite number of 0/1 points,
  so the claim stands on its own derivation; only the attribution "This is outer approximation [@duran1986]" is unverified in
  detail. Optional primary source for cuts from convex tangents: Kelley (1960), J SIAM 8(4):703-712, DOI 10.1137/0108053
  (Crossref-verified metadata, text not read).

### 10b-B13  MISSING SOURCE -- simulated annealing, Metropolis acceptance, parallel tempering (lines 384-445, 711, 726-745)
The chapter documents and benchmarks three modes ("hill", "anneal", "tempering"), step 6 states the acceptance rule
exp(Delta/t_k), and the callout discusses annealing and tempering, but no primary source for simulated annealing or parallel
tempering is cited (De Beukelaer is cited for results, and himself cites Kirkpatrick as ref 25 and Thachuk et al. 2009 as ref 18
for the tempering design). Holland-style genetic algorithm: also named (GA, lines 726-745) without a source. Sources found
(Crossref-verified metadata, texts not read, so used only as pointers):
 - Kirkpatrick, Gelatt, Vecchi (1983), "Optimization by simulated annealing", Science 220:671-680, DOI 10.1126/science.220.4598.671.
 - Metropolis, Rosenbluth, Rosenbluth, Teller, Teller (1953), J Chem Phys 21:1087-1092, DOI 10.1063/1.1699114 (acceptance rule).
 - Parallel tempering / replica exchange: Hukushima and Nemoto (1996), J Phys Soc Jpn 65:1604-1608, DOI 10.1143/JPSJ.65.1604;
   Earl and Deem (2005), Phys Chem Chem Phys 7:3910, DOI 10.1039/B509983H (review); Swendsen and Wang (1986), Phys Rev Lett
   57:2607-2609, DOI 10.1103/PhysRevLett.57.2607.
 - Core Hunter's own tempering reference (Thachuk et al. 2009, BMC Bioinformatics 10:1) is in the De Beukelaer bibliography; not
   checked by me.
Severity: LOW (standard methods, named plainly); a one-line citation at line 384 and at line 711 would close it.

### 10b-B14  MISSING SOURCE -- HiGHS and the "no mixed-integer quadratic" claim (lines 97, 1330-1332)
"HiGHS -- like most open solvers -- does not accept a quadratic term together with integer variables at all." No citation for
HiGHS, and no source for the capability statement. Evidence: HiGHS is a published solver, Huangfu and Hall (2018), "Parallelizing
the dual revised simplex method", Math Prog Comp 10:119-142, DOI 10.1007/s12532-017-0130-5 (Crossref-verified; this paper is
about the simplex code, not the MIP capability, so it supports the name of the solver only). Capability: a local test with the
installed R package `highs` 1.14.0.2 (convex objective, two integer variables, one equality row) returned status "Not Set" and
primal (0, 0), i.e. no valid solve; web sources (Rust wrapper, repository README of a fork) say integer plus quadratic is an
error or ignored; the R package's own manual lists only LP, MILP and QP as model types. No official HiGHS statement found,
therefore UNVERIFIED against the vendor's documentation (highs.dev not read in full). Precision: the chapter's own model has a
quadratic CONSTRAINT (x'fx <= b, line 1330 "mixed-integer quadratically constrained programme"); HiGHS has no quadratic
constraints at all, continuous or not, so "a quadratic term" understates, not overstates; fine, but worth citing the version
tested (this is version-dependent). LOW.

### 10b-B15  MISSING SOURCE -- Lagrangian bound, weak duality (lines 308, 993-1000, 1356)
Chapter 10b leans on the Lagrangian bound min_lambda [V(lambda) + lambda theta_max] ("@sec-bound is a correction") and on weak
duality, deferring the statement to @sec-relaxation. No external source for Lagrangian relaxation anywhere in 10b (grep of bib:
no Geoffrion, Fisher 1981). The result is textbook and the chapter proves the invalidity of the competing construction by
experiment, so this is not an error. Sources found (Crossref-verified metadata): Geoffrion (1974), "Lagrangean relaxation for
integer programming", Math Programming Study 2:82-114, DOI 10.1007/BFb0120690 (Crossref lists pp. 82-114; volume not returned);
Fisher (1981), "The Lagrangian relaxation method for solving integer programming problems", Management Science 27(1):1-18,
DOI 10.1287/mnsc.27.1.1. LOW; check whether chapter 10 (sec-relaxation) already carries a citation before adding one here.

### 10b-B16  borodin2017 and cevallos2016 -- scope of what is borrowed (lines 108-111, 215-221, 272) -- LOW
FULL TEXT/ABSTRACT: Borodin et al. (Crossref abstract): "We study a broad class of problems where the distances are a metric,
where the constraint is given by independence in a matroid, where quality is determined by a monotone submodular function and
diversity is defined as the sum of distances". The chapter's psi_ij is a squared Euclidean distance, which the chapter itself says
is NOT the metric 1 - f_ij; squared Euclidean distance violates the triangle inequality, so "identifies it as the max-sum
diversification problem of @borodin2017" is true of the objective form only; Borodin's constant-factor ratios (greedy for
cardinality, local search for a matroid) need a metric and do not transfer. The chapter makes no guarantee claim from Borodin
and cites Cevallos for the negative-type case, which is the right pairing. Cevallos et al. (arXiv 1511.07077, FULL TEXT, abstract
and Sec. 1.1): PTAS for max-sum diversification "under a matroid constraint for distances of negative type"; distances of
negative type "are in general not metric" (p. 4-5); the objective there is the sum of pairwise distances, with no additional
modular term, and ONE matroid. The book's constraint is cardinality + two partition matroids (p = 3), so the PTAS does not cover
the capped problem, and the index term is an extra modular piece (at fixed n it can be folded into the distance, since adding
a_i + a_j preserves negative type, but that is the book's argument, not theirs). The table row (line 272) lists the PTAS as a
property of the "submodular plus modular objective" with "under a matroid", which is accurate as worded; a clause "single
matroid, so not the capped problem" would remove any chance of misreading. LOW.

### 10b-B17  yadav2025 bib entry, author list -- LOW
`author = {Yadav, S. and others}`. Crossref: Yadav, Dillon, McNeil, Dinglasan, Mago, Dodds, Hickey, Hayes. Acceptable with
BibTeX "and others", but it renders as a literal "others" in some styles; full list available. Carried from round 1, unchanged.

## Confirmed again (no finding)
- ahadi2024 (lines 1446-1451), FULL TEXT (Europe PMC XML of PMC11286873, Discussion): "integer linear programming is NP-hard in
  general ... massive datasets could make obtaining optimal solutions unrealistic for practical applications. In such
  circumstances, we may consider modifying our approach ... by employing decomposition techniques ... and likely settle for
  sub-optimal (but good quality) feasible solutions"; solver Gurobi (commercial). The chapter's paraphrase and the quoted phrase
  match.
- waldmann2025 (lines 1198-1201): round-1 FULL TEXT, two-stage OCS then mate allocation, "<0.01 seconds" for the MA stage.
  Crossref issued date is 2024-12-26 online, volume 5 (2025) in print; bib year 2025 acceptable.
- akdemir2021 / fernandezgonzalez2026 (lines 743-745): round-1 FULL TEXT, unchanged sentence.
- cockerham1967 (line 185): metadata matches Crossref (Genetics 56(1):89-104, DOI 10.1093/genetics/56.1.89). The attribution
  "theta_S = (1/n^2) sum f_ij (@eq-catalogue-theta; @cockerham1967)" is the definition of group coancestry, the standard source;
  the paper itself was not re-read this round, so ABSTRACT/metadata level only.
- chen2018 metadata: NeurIPS 31, pp. 5622-5633, 2018 confirmed (NeurIPS metadata); third author is listed as "Hanning Zhou"
  (NeurIPS poster page uses "Eric Zhou"), bib `Zhou, H.` is consistent with the paper.
- debeukelaer2018 clause "runs several cooperating local searches in parallel": FULL TEXT p. 4 "multiple cooperating local searches
  that are executed in parallel"; Table 1 and Holm-adjusted differences as in round 1.

## Claims lacking a source -- list for the author
- Simulated annealing / parallel tempering / Metropolis rule: B13. HiGHS and its MIQP limit: B14. Lagrangian bound: B15.
- "I have not found it named that way in the plant-breeding literature" (line 217): a negative literature statement, explicitly
  disclaimed ("no such screen was run"). Not a finding.
- Core Hunter: cited via De Beukelaer 2018 only (the 3.0 paper); the earlier Core Hunter (Thachuk et al. 2009) and Core Hunter II
  are not cited in 10b; the chapter makes no claim needing them.
- Holland/Kirkpatrick-style GA and SA primary sources: not cited in 10b; Yadav et al. cite Holland (1975) and Kirkpatrick (1983)
  as GA/SA sources (seen in the Yadav full text).
- Not run / not measured and flagged as such in the text: NSGA-II, Bayesian optimisation, "consecutive budgets have nearly
  identical solutions -- an expectation, not measured here". No finding.

## Evidence summary
Cited keys checked: 17 (plus metadata check of every DOI via Crossref; deb2002, kulesza2012, cockerham1967 new since round 1).
- FULL TEXT: 9 (ahadi2024, waldmann2025 [r1], yadav2025, debeukelaer2018, akdemir2021 [r1], fernandezgonzalez2026 [r1],
  cevallos2016, chen2018 [r1/it2], younis2024 [r1]); 4 of these re-read this round (ahadi2024, yadav2025, debeukelaer2018,
  cevallos2016).
- ABSTRACT or metadata only: 4 (nemhauser1978, borodin2017, cockerham1967, kulesza2012 and deb2002 at metadata level: 6
  counting these two).
- UNVERIFIED (full text unreachable: Springer 303 redirect, no open copy): 3 (fisher1978, minoux1978, duran1986), none disproved.
Previously NOT VERIFIED and now verified: yadav2025 (B4, by deletion of the unsupported factor and FULL TEXT of the rest),
younis2024 (B5, by deletion), minoux1978 DOI (B8, bib only). Still NOT VERIFIED: fisher1978, minoux1978 (full text),
duran1986 (full text), HiGHS vendor documentation (B14).
Findings: 0 WRONG; 1 wording (B11); 1 unverified group (B12); 3 MISSING SOURCE (B13-B15); 2 scope notes (B16-B17).
