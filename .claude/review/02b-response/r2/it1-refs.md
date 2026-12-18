# 02b-response -- references, round 2, iteration 1

Chapter: `book/02b-response.qmd` (932 lines). Bibliography: `book/references.bib`.
Fresh pass: round-1 reports not read. Context: THREAD.md `Owed` items naming 02b (lines 82-83),
`part-introduction-r2.md` (00-C1 / 00-C5 owners).

## Keys cited and resolution

9 keys, 13 citation instances, every one resolves in `references.bib`:
balding1995 (50), falconer1996 (97, 194), bulmer1971 (323), sprague1942 (533),
smith1936 (674), hazel1943 (674), kempthorne1959 (754, 896), meuwissen2020 (775, 897),
meuwissen1997 (782, 898). No `@` inside R code.

## Metadata (Crossref `api.crossref.org/works/<doi>`, 2026-11-26)

All 8 DOIs resolve to the paper the bib describes; authors, year, journal, volume, issue and
pages agree; no `updated-by` (no retraction or correction) on any of them.

- balding1995 10.1007/BF01441146: Genetica 96(1-2):3-12, 1995. OK (also PubMed 7607457).
- bulmer1971 10.1086/282718: Am Nat 105(943):201-211, 1971. OK.
- sprague1942 10.2134/agronj1942.00021962003400100008x: 34(10):923-932, 1942. Crossref lists the
  journal under its current title, Agronomy Journal; the bib's "Journal of the American Society
  of Agronomy" is the 1942 title. OK, not a finding.
- smith1936 10.1111/j.1469-1809.1936.tb02143.x: Ann Eugen 7(3):240-250, 1936. OK.
- hazel1943 10.1093/genetics/28.6.476: Genetics 28(6):476-490, 1943. OK (PMID 17247099, PMC1209225).
- kempthorne1959 10.2307/2527598: Biometrics 15(1), first page 10, 1959; 10-19 confirmed by the
  search record. OK.
- meuwissen2020 10.3389/fgene.2020.00880: Front Genet 11, article 880, 2020, four authors in bib
  order. OK.
- meuwissen1997 10.2527/1997.754934x: J Anim Sci 75(4):934-940, 1997. OK (PMID 9110204).
- falconer1996: a book, no DOI. 4th ed., Longman, Harlow, 1996. OK.

## Attributions verified (no finding)

- **meuwissen2020, 02b:774-787 and 02b:897-899.** FULL TEXT, local PDF.
  - Methods, p. 6: "In optimal contribution selection, the rate of inbreeding is constrained by
    constraining the increase of the group coancestry of the selected parents, K = 1/2 c'Gc,
    where G denotes the relationship matrix of interest for managing diversity". The optimisation
    is displayed as "maximize ḡ = c'ĝ by varying c". The text also has sex constraints
    (sum over males c = 1/2, sum over females c = 1/2, c >= 0), which the chapter leaves out but
    which are consistent with its "contributions summing to one".
  - p. 6 list (i)-(viii) and Table 1, p. 7: A, GVR1, GVR2 (VanRaden 2008), G0.5, GLA, Gi(p),
    GROH. So "compares several, among them molecular ones (G0.5 and VanRaden's)" is true.
  - Introduction, p. 2: "Optimal management of inbreeding in breeding schemes is achieved by
    optimal contribution (OC) selection (Meuwissen, 1997; Woolliams et al., 2015) that, by
    construction, maximizes the genetic gain made for a given rate of inbreeding." True. The
    paper also credits Woolliams et al. 2015; the chapter is not wrong to name only 1997.
  - "The paper gives no formula for G0.5" (02b:784): true of the main text, which has no
    displayed formula. See note N1.
- **meuwissen1997, 02b:782-783 and 02b:898-899.** Reported through the 2020 Introduction, as the
  chapter says. The PubMed abstract (PMID 9110204) agrees: "A method was derived that maximizes
  the genetic level of selected animals while constraining their average coancestry to a
  predefined value." See note N2.
- **balding1995, 02b:50.** ABSTRACT (PubMed 7607457): "Probabilities ... are expressed in terms
  of a single parameter". The chapter names the model and its parameter and claims no equation
  from the paper. The generator's draw, `rbeta(p(1-fst)/fst, (1-p)(1-fst)/fst)` (R/00_data.R:42),
  is the standard Balding-Nichols parameterisation. OK at ABSTRACT level.
- **sprague1942, 02b:533.** Only the concepts are attributed ("the concepts are those of"), and
  the orthogonal split is explicitly claimed as the book's own. The title, "General vs. specific
  combining ability in single crosses of corn", carries the attribution. Full text not reached
  (ACSESS/Wiley 403). No specific result is attributed, so no finding.

## Findings

### 02b-B1 -- UNVERIFIED -- falconer1996, 02b:93-99 and 02b:191-194
@eq-response-breeders ($R = i\,r\,\sigma_A$, accuracy form) and $i = \varphi(z)/(n/N)$ for an
infinite normal population are attributed to Falconer & Mackay (1996). No copy in `reference/`,
none in PMC, and no lawful full text on the web. These are standard textbook results, so the
attribution is very probably right, but it is unverified at FULL TEXT, as an equation
attribution needs to be. The footnote at 02b:97-98 discloses the missing locator for the first
citation. The second citation (02b:194) carries no such disclosure. Low: either let the
footnote cover both citations or add a chapter locator once the book is to hand.

### 02b-B2 -- UNVERIFIED (primary) -- bulmer1971, 02b:323-326
Claim: Bulmer (1971) is "the reference for the mechanism by which *selection* makes this term
negative (negative gametic-phase disequilibrium ...)". The chapter says the primary was not
read. The primary was not reached here either (UChicago/JSTOR). Secondary evidence, FULL TEXT,
from Bulmer (1974), Genet. Res. 23:281-289, doi 10.1017/S0016672300014920, p. 281:
"It has been shown in a previous paper (Bulmer, 1971) that ... selection cannot cause any
permanent change in the genetic variance but will cause a temporary change which is rapidly
reversed when selection ceases. This effect must be due to genetic disequilibrium". Same page:
"The effect of selection will usually be to decrease the phenotypic variance so that ΔV will
be negative."
This supports the mechanism and also qualifies it: the sign follows from selection that reduces
phenotypic variance ("usually"). That includes truncation, the case of this book, but not
selection in general. Low wording suggestion: "the mechanism by which directional (truncation)
selection makes this term negative". Optionally cite Bulmer 1974 beside 1971 as the readable
statement of the result.

### 02b-B3 -- UNVERIFIED -- smith1936, hazel1943, 02b:671-679
@eq-response-smith-hazel ($\mathbf b = \boldsymbol\Sigma_P^{-1}\boldsymbol\Sigma_G\mathbf a$) is
attributed by name to Smith (1936) and Hazel (1943). The chapter already says neither was read,
that the matrix notation is modern, and that the expression is checked by algebra and by the
BLUP chunk. Full text not reached:
- Hazel: PMC1209225 returned no XML (`get_full_text_article`); europepmc.org returned 403
  (page and `?pdf=render`); academic.oup.com is PDF-only, subscription.
- Smith: onlinelibrary.wiley.com returned 403.
No action needed beyond what the chapter discloses. An equation attribution stays UNVERIFIED
without full text.

### 02b-B4 -- UNVERIFIED (primary) -- kempthorne1959, 02b:754-772 and 02b:896
Claim: Kempthorne & Nordskog (1959) is "the reference the book cites for the index that
maximises aggregate gain subject to zero expected change in specified traits". The chapter
discloses that the paper was not read and claims neither its notation nor its derivation.
Primary not reached (JSTOR page did not load; the only full-text copy found is a third-party
scan, not used).
Secondary, FULL TEXT, from Satoh (2019), Anim. Sci. J. 90:462-466, doi 10.1111/asj.13174 (PMC6590131):
- Introduction: "The concept of imposing restrictions on the conventional selection index was
  originally proposed by Kempthorne and Nordskog (1959)."
- Discussion: "Kempthorne and Nordskog (1959) gave the basic derivation of restricted selection
  indices."
That supports the attribution as worded.
Algebra check, mine and not a source: with $\mathbf C = \boldsymbol\Sigma_G\mathbf R$,
@eq-response-restricted equals the form usually quoted for K&N,
$\mathbf b = [\mathbf I - \boldsymbol\Sigma_P^{-1}\mathbf C(\mathbf C'\boldsymbol\Sigma_P^{-1}\mathbf C)^{-1}\mathbf C']\boldsymbol\Sigma_P^{-1}\boldsymbol\Sigma_G\mathbf a$
(factor out $\boldsymbol\Sigma_P^{-1}$). No action needed; the chapter's caution is right.

### 02b-B5 -- MISSING SOURCE (Low) -- 02b:662-666
"$\operatorname{Cov}(\hat{\mathbf g}, \mathbf g') = \operatorname{Var}(\hat{\mathbf g})$ (a
standard property of BLUP, used here without a citation and verified for the example below)".
The lack of a citation is disclosed, and the chunk `response-sh-proportional` checks the
property for the example (dev_blup1). This is the one load-bearing general claim the chapter
leaves uncited: the conclusion $\mathbf b = \mathbf a$ for multi-trait BLUP rests on it.
Candidate primary source: Henderson, C. R. (1975), "Best linear unbiased estimation and
prediction under a selection model", Biometrics 31(2):423-447, doi 10.2307/2529430 (Crossref
resolved). Its content was not read here (JSTOR), so it is proposed as a candidate, not a
verified locator.

### 02b-B6 -- MISSING SOURCE (Low, optional) -- 02b:195-196
"At this finite $N$ the expected standardised mean of the top $n$ of $N$ independent normal
draws is smaller." The chapter demonstrates this by its own Monte Carlo (1.771 against 1.774),
so the claim is supported in-chapter. A classical source for the finite-$N$ correction, if one
is wanted: Burrows, P. M. (1972), "Expected selection differentials for directional selection",
Biometrics 28(4):1091-1100, doi 10.2307/2528642 (Crossref resolved; content not read here).

## Notes (no status)

- **N1 (02b:784).** The Meuwissen et al. (2020) Introduction, p. 2, defines the matrix in words:
  "When using 0.5 as the base frequency for all loci ... the relationship matrix GVR0.5 is
  proportional to homozygosity and molecular coancestry (Toro et al., 2014)". That is VanRaden's
  G with $p = 0.5$. With $z = 2x - 1$ this is $2\mathbf Z\mathbf Z'/m = 4\mathbf f - 2\mathbf J$,
  exactly @eq-g05, so the chapter's step from G0.5 to $\mathbf f$ agrees with the paper's own
  definition. Optional wording: "gives no displayed formula; it defines G0.5 in words as
  VanRaden's matrix at base frequency 0.5 (p. 2), which @eq-g05 writes out". This is stronger
  than "no formula".
- **N2 (02b:782-783, 898-899).** The 1997 abstract (PubMed 9110204) states the method directly.
  If wanted, "the 1997 paper itself was not read" can become "read in abstract only".
- **Owed, THREAD.md:82 (00-C1), open.** 02b:583-586 still says the dominance part of GCA is
  evaluated "at the **opposite** pool's allele frequencies (@sec-hybrid-programme)". 00:146-154
  now says it is evaluated at the **testers'** frequencies, which equal $p_{Bk}$ only when the
  testers are all of pool B. Here they are: the chunk uses the complete 25 x 25 factorial, so
  the 02b example is right, but the general sentence attributed to @sec-hybrid-programme is not
  what 00 says. This is an internal cross-reference, so it is the continuity reviewer's item;
  recorded here because it is owed to 02b.
- **Owed, THREAD.md:83 (00-C5), confirmed true.** 02b:541-543 cites @sec-hybrid-programme for
  homozygotes worth $\pm a_k$. 00:142-145 now fixes that scale ("on a scale with its origin at
  the midpoint of the two homozygotes, these are worth $\pm a_k$"), and
  $2a_k = \beta_k$ follows from 00's $a_k(u_{ik} + v_{jk} - 1)$ with $x_k = (u_k + v_k)/2$.
  The citation is true; nothing to change.

## Evidence count

13 citation instances (9 keys):
- FULL TEXT: 2 (meuwissen2020 x2).
- ABSTRACT or title only: 4 (balding1995, sprague1942, meuwissen1997 x2). Verified to the level
  the claim needs.
- UNVERIFIED, primary unreached but secondary full text supports: 3 (bulmer1971, kempthorne1959 x2).
- UNVERIFIED, nothing reached: 4 (falconer1996 x2, smith1936, hazel1943).
0 WRONG, 0 unresolved keys, 2 MISSING SOURCE (both Low).

Where I looked for UNVERIFIED items:
- `reference/` (pdftotext; only Meuwissen 2020 present).
- PubMed / PMC: `convert_article_ids`, `get_full_text_article` PMC1209225 (empty),
  PMC6590131 (Satoh 2019, used).
- Europe PMC REST and site (403).
- Publisher pages: OUP (PDF-only), Wiley (403), Springer (auth redirect), ACSESS (403),
  JSTOR (did not load), Project Euclid (no PDF).
- Cambridge Core (Bulmer 1974 PDF, used).
- Crossref API for all DOIs.
