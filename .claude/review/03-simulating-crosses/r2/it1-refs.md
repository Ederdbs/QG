# Chapter 03, review round 2, iteration 1: references

File: `book/03-simulating-crosses.qmd`. Bibliography: `book/references.bib`. Date: 2026-11-30.
Bibliographic records and abstracts below are according to PubMed (DOIs linked).

## Entries and keys

- Two `@key` citations in the chapter, `@balding1995` and `@vanraden2008`; both resolve, one entry each.
- `balding1995`: authors, year, title, Genetica 96(1-2):3-12, DOI [10.1007/BF01441146](https://doi.org/10.1007/BF01441146) match Crossref and PubMed 7607457. Not flagged retracted (OpenAlex). It has a published erratum (see 03-B4).
- `vanraden2008`: authors, year, title, J Dairy Sci 91(11):4414-4423, DOI [10.3168/jds.2007-0980](https://doi.org/10.3168/jds.2007-0980) match Crossref and PubMed 18946147. No erratum or retraction found in Crossref, Europe PMC or OpenAlex.
- All 52 distinct `@sec-`/`@tbl-`/`@eq-`/`@fig-` references of the chapter have a label in `book/*.qmd` (source check, no render).

## Findings

### 03-B1 -- WRONG -- `book/03-simulating-crosses.qmd:377-379`

"Whether $GD_{BS}$ is to be preserved is not a consequence of the flat line: @tbl-keystone in @sec-subdivided states it for those conditions and defers the argument to @sec-heterosis."

The table states no such thing. FULL TEXT, `book/02-subdivided.qmd:1411`, $GD_{BS}$ row: "monitored, not minimised as a symptom of drift, and not a target either. [...] The heterozygosity depends on $\theta_{AB}$ alone, which holding $GD_{BS}$ neither secures nor is needed for (end of @sec-keystone)". Also `02:1510`: "$GD_{BS}$ is thus neither necessary nor sufficient for holding it". The argument is given at the end of @sec-keystone, not deferred to @sec-heterosis. Open `Owed` item of THREAD (02 and 05b entries).

Suggested: "... is not a consequence of the flat line: @tbl-keystone in @sec-subdivided has it monitored, neither minimised nor a target, and @sec-keystone gives the reason." The same framing is at `03:21-22` ("the heterosis that pool divergence is maintained for"; 05b-C3 follower in THREAD).

### 03-B2 -- WRONG -- `book/03-simulating-crosses.qmd:379-382`

"@sec-heterosis-alignment treats what has to be true of the divergence, namely its alignment with the dominance effects, for the divergence to be worth anything."

FULL TEXT, `book/05b-heterosis-dominance.qmd:943-947`: between-pool crosses are ahead of within-pool crosses by $\sum_k d_k y_k^2$, "which neutral drift raises in expectation for $d_k > 0$: no association between $d$ and the divergence is needed for that comparison". Alignment bears only on the second comparison (between-pool cross over its own inbred mid-parent, `05b:947-950`). Open `Owed` item (foundations-C3, rated M there).

Suggested: "@sec-heterosis-alignment shows how the placement of $d_k$ relative to the divergence changes the heterosis of a between-pool cross over its inbred mid-parent."

### 03-B3 -- MISSING SOURCE -- `book/03-simulating-crosses.qmd:79-84`

"the Beta densities of @eq-balding-nichols and the reading of $F_{BN}$ given with it are this book's own specification [...] the book attributes to @balding1995 no particular parameterisation."

Declining to attribute the form to an unread paper is correct; calling it the book's own is not supported, because this exact parameterisation is published under the Balding-Nichols name. FULL TEXT (secondary), O'Brien, Amenga-Etego & Li 2016, Malar J 15:473, [10.1186/s12936-016-1531-z](https://doi.org/10.1186/s12936-016-1531-z) (PMC5025560), section "Likelihood and priors", Eq. 7: "the Balding-Nichols model gives the allele frequency $p_{ij}$ as a Beta distribution", $p_{ij} \sim \mathcal B\big(\frac{1-f_i}{f_i}p_j, \frac{1-f_i}{f_i}(1-p_j)\big)$. There $f_i$ is a within-sample inbreeding coefficient, so it supports the density form, not this chapter's pool-divergence reading of $F_{BN}$ or the uniform ancestral draw.

Suggested: "The Beta form of @eq-balding-nichols is the one in common use under this name [new key for O'Brien et al. 2016]; the 1995 paper was not read for it, and the uniform ancestral draw is this book's choice." Same "book's own specification" wording at `book/11b-diversity-across-cycles.qmd:123-124` (outside this chapter; keep the two equal). Only one source is proposed, a secondary one; no primary text showing the formula was read.

### 03-B4 -- UNVERIFIED -- `book/03-simulating-crosses.qmd:79-81`, key `balding1995`

"From @balding1995 this chapter takes the name of the model and the idea of expressing the divergence of a population from a common ancestral one in a single parameter."

ABSTRACT only. It supports allowing for "population differentiation" with probabilities "expressed in terms of a single parameter whose values can be chosen to reflect the specific circumstances". It does not mention divergence from a common ancestral population. Not shown false.

Erratum: Genetica 133(1):107, [10.1007/s10709-007-9181-2](https://doi.org/10.1007/s10709-007-9181-2), listed by Europe PMC as "Erratum in" for PMID 7607457; Crossref confirms the record. Its content was not read, so whether it touches anything is unknown (the chapter cites no formula, table or number from the paper). The bib entry does not mention it.

Looked: `reference/` (no copy; PDF text searched in `reference/papers` and `reference/AlphaSimR_Course`); PubMed (no PMCID); Europe PMC (not open access); OpenAlex (closed; the UCL repository record returned 403); Springer PDF URL (HTML page, no PDF); web search. A fetch of the Springer erratum page through its sign-in redirect was denied by the harness permission classifier ("Unauthorized Access") and was not retried.

Suggested if the wording is to rest on the abstract alone: "the name of the model and the idea of summarising population differentiation in a single parameter".

### 03-B5 -- UNVERIFIED (primary text), non-decisive -- `book/03-simulating-crosses.qmd:537-538`, key `vanraden2008`

"`G` here is the matrix of @eq-vanraden-g [@vanraden2008]". No equation number, quotation or number of the paper is cited.

ABSTRACT of the primary (supports a genomic relationship matrix and stresses base-population frequencies). FULL TEXT, secondary: Meuwissen et al. 2020, [10.3389/fgene.2020.00880](https://doi.org/10.3389/fgene.2020.00880), local PDF p. 6: "GVR1 = ZZ'/Sum_k H_0,k (VanRaden, 2008; Model 1)", Z coded $-2p_{0j}$, $1-2p_{0j}$, $2-2p_{0j}$, which agrees with the form of @eq-vanraden-g. The sample-frequency centring is declared as the book's construction at `book/01-coancestry.qmd:100-104`. No change needed.

Looked: `reference/` (secondary only); PubMed (no PMCID); publisher (403); USDA copy `aipl.arsusda.gov/publish/jds/2008/91_4414.pdf` (connection failed with curl, WebFetch timed out); web search.

## Other attributions checked, no finding

- `@balding1995` for the name (`03:79`): name-level use, consistent with `book/05b-heterosis-dominance.qmd:694`.
- Drift ratios 1 and 2 attributed to @sec-subdivided (`03:332-333`): agrees with `02:1497-1507`.
- Finite-pool offset attributed to @sec-heterosis-flat, seed 5 (`03:364-367`): formula and seed agree with `05b:718` and `05b:813-848`.
- No uncited external quantitative or historical claim found: the Beta variance, $F_{BN}/(2-F_{BN})$, $E[GD_{BS}]$ and $\sum G = 0$ are derived or cross-referenced, and the numbers are computed in chunks.

## Evidence levels

External citations (2 keys): 0 at primary FULL TEXT, 2 at primary ABSTRACT (with 2 secondary FULL TEXT checks: O'Brien 2016 for 03-B3, Meuwissen 2020 for 03-B5). Internal cross-chapter attributions: 4 checked at FULL TEXT (2 wrong: 03-B1, 03-B2).
