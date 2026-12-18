# 02-subdivided -- references check, round 2, iteration 1

Scope: `book/02-subdivided.qmd` (1118 lines), `book/references.bib`. Fresh pass; round-1 reports not read.
THREAD.md: no open `Owed` item targets 02 (the 02 entry's Owed items point to 08, 05, 90, index; the 08 and 05 ones are settled).
No open `part-*-r2.md` finding names a reference in 02.

Sources used:
- Caballero & Toro 2002: local PDF `reference/papers/Analysis_of_genetic_diversity_for_the_management_o.pdf`, read in full with `pdftotext -layout`.
- Toro & Caballero 2005: full text in the PMC HTML, https://pmc.ncbi.nlm.nih.gov/articles/PMC1569508/. The PMC PDF is behind a bot challenge, but the HTML has the whole body, Tables 4 and 5 and the footnotes. PubMed/Europe PMC XML return no body.
- PubMed metadata: Laval 2000 (PMID 14736401), Cockerham 1967 (6035597), Nei 1973 (4519626), Meuwissen 1997 (9110204), Toro 2005 (16048780).
- Crossref/doi.org for the remaining DOIs. FAO AGRIS (https://agris.fao.org/search/zh/records/64722bab77fd37171a736c80) for Lindgren 1997.

## Check 1-2: keys and metadata

All 11 keys cited in 02 resolve in `references.bib`: caballero2002, toro2005, cockerham1967, cockerham1969, nei1973, wright1969, laval2000, lindgren1997, falconer1996, meuwissen1997, plus `[-@wright1969]`.
The metadata of all 11 is correct.
- Each DOI resolves to the paper it names: 10.1023/A:1019956205473, 10.1098/rstb.2005.1680, 10.1093/genetics/56.1.89, 10.1111/j.1558-5646.1969.tb03496.x, 10.1073/pnas.70.12.3321, 10.1186/1297-9686-32-2-187, 10.2527/1997.754934x.
- Lindgren, Gea & Jefferson 1997, Forest Genetics 4(2):69-76: confirmed by AGRIS. The entry has no DOI, and the journal issues none.
- The two books match the reference lists of C&T 2002 and Toro 2005: Wright 1969 vol. 2 (Univ. Chicago Press) and Falconer & Mackay 1996, 4th ed.
- No retraction found.
- One published correction touches a value the chapter quotes. Toro 2005 Table 4, footnote a, corrects the DESH entry of C&T 2002 Table 5: "-1.80 - 1.14 = -2.94" became "-1.80 - 0.14 = -1.94". The chapter already reports this (02:1002-1008). The FRBA value it quotes (+0.67) is the same in both tables.
- C&T 2002 mis-titles Laval 2000 in its own reference list; it gives the title of Reynolds et al. 1983. `references.bib` has the correct title.

## Findings

### 02-B1 -- 02:298-301 -- WRONG (partial attribution) -- Medium
"Nei's minimum distance between subpopulations [@toro2005, §3a] is $D_{ij} = (f_{ii}+f_{jj})/2 - f_{ij} = \sum_k \tfrac12(\tilde p_{k,i}-\tilde p_{k,j})^2$."
- Toro 2005 §3a only names the quantity: "D ij is Nei's minimum distance between populations i and j" (FULL TEXT, PMC HTML). The only equations in §3a are $\bar f = \tilde f - \bar D$, its double-sum form, and $(1-\bar f) = (1-\tilde f) + \bar D$. Neither form of $D_{ij}$ appears there.
- Both forms are in C&T 2002:
  - Eq. 3, p. 290: "Dij = Dij − [(Dii + Djj)/2] = [(fii + fjj)/2] − fij".
  - The frequency form, p. 291: "Nei's minimum distance between subpopulations i and j is Dij = Σ_k ½ (p̃k,i − p̃k,j)²".
- Fix: `[@caballero2002, Eq. 3; @toro2005, §3a]`. Eq. 3 also states the identity of the callout at 02:322-324, which the chapter currently derives without a source.

### 02-B2 -- 02:995-997 -- WRONG (partial attribution) -- Medium
"Weighting between-group variation more heavily is arbitrary. A more defensible fix is to optimise $\mathbf c$ with per-accession minimum constraints, as @toro2005 [§3e, Table 5] do for five Iberian pig strains."
- Toro 2005 §3e does not reject the weighting; it proposes it: "the simplest way to act is to carry out the analysis of gene diversity considering a weighted combination ... λ(1 − f̃) + D̄".
- Toro's Table 5 minimum-contribution solution uses the weighting as well. The column λ* = 2 is "λ = 2" plus "minimum contribution equal to 0.02" (FULL TEXT). So the source applies both together; it does not offer minimum constraints as an alternative to weighting.
- "Arbitrary" and the minimum-contribution recommendation both come from C&T 2002, p. 298:
  - Chaiwong & Kinghorn "gave five times more weight to the variation between breeds ... Although this was arbitrary";
  - "additional constraints, such as the minimum levels of contributions of each breed, should be included".
- Fix: attribute "arbitrary" and the constraint recommendation to `[@caballero2002, p. 298]`. Describe Toro 2005 Table 5 as a weighting λ combined with a minimum contribution of 0.02 per strain.

### 02-B3 -- 02:983-985 -- MISSING SOURCE -- Low
"Allelic richness (which @caballero2002 [p. 297] call allelic diversity) is, they write, more sensitive to bottlenecks than average heterozygosity, and is often the more relevant criterion for pre-breeding."
- The first clause is correct (FULL TEXT, p. 297): "As this latter is more sensitive to bottlenecks than average heterozygosity, it can be considered a better criterion to ascertain past fluctuations in the population size."
- The second clause, "often the more relevant criterion for pre-breeding", reads as part of "they write", but the paper does not say it.
- The nearest sourced statement is in Toro 2005 §2 (FULL TEXT), which is already in the bib: "some authors (Petit et al. 1998; Barker 2001) consider that this parameter is the most relevant in conservation programmes ... the limit of selection response is determined by the initial number of alleles (Hill & Rasbash 1986)".
- Fix: either mark "pre-breeding" as the book's judgement, or cite `@toro2005 [§2]` for the conservation and selection-limit argument.
- Primary sources, if wanted (metadata verified on Crossref; content not read, known only through Toro 2005):
  - Petit, El Mousadik & Pons 1998, Conserv. Biol. 12:844-855, doi:10.1046/j.1523-1739.1998.96489.x;
  - Hill & Rasbash 1986, Genet. Res. 48:41-50, doi:10.1017/S0016672300024642.

### 02-B4 -- 02:94-97 -- WRONG (condition incomplete) -- Low
"$f_{ij}$ ... equals the pedigree coancestry only if the base population has all its alleles different [@caballero2002, p. 292]."
- The condition on p. 292 has two parts (FULL TEXT): "exactly the same results as the coancestry from pedigrees ... if there is an infinite number of loci in the base population with all the alleles in each locus being different".
- The chapter's wording matches p. 297 instead: "in a model where all the alleles in the base or reference population are assumed to be different".
- Fix: add "an infinite number of loci" or cite p. 297. Either way, the chapter's argument (a biallelic panel cannot meet the condition) stands.
- Related, already owed to 90: 90:179.

### 02-B5 -- 02:75-76, 02:204-205 -- MISSING SOURCE -- Low
"the small-sample correction $2N_i/(2N_i - 1)$" and "the unbiased gene diversity".
- The chapter derives the bias itself (@eq-alpha-baseline, asserted in-chunk), but names an established estimator without a source.
- C&T 2002 p. 292 refers finite-sample corrections to "Nei and Chesser 1983; Pons and Chaouche 1995".
- Proposed primary sources (Crossref metadata verified; full texts not read):
  - Nei 1978, Genetics 89:583-590, doi:10.1093/genetics/89.3.583;
  - Nei & Chesser 1983, Ann. Hum. Genet. 47:253-259, doi:10.1111/j.1469-1809.1983.tb00993.x.

### 02-B6 -- 02:947-949 (and code comment 02:874 "Falconer & Mackay, ch. 4") -- UNVERIFIED -- Low
$N_e = 4N/(2+V_k)$ [@falconer1996] with $V_W = V_k/2$.
- Where I looked: no local copy in `reference/`, no PMC entry (it is a book), no open full text on the web. The chapter declares the book unread (02:1025). The chapter number "ch. 4" and the formula stay UNVERIFIED at the source.
- The step $V_W = V_k/2$ can be sourced on a paper that was read. C&T 2002 p. 296 (FULL TEXT) gives $\bar V_{WS(0,\infty)} = S^2_W(1+3F_{IS})/[2(1-F_{IS})]$, which is $S^2_W/2$ at $F_{IS}=0$, with $S^2_W$ the variance of offspring number.
- Toro 2005 §5a (FULL TEXT) gives "contributions ... random (V W = 1)".
- Fix: cite `[@caballero2002, p. 296]` for $V_W = V_k/2$.
- Optional reachable primary for the single-population formula: Caballero 1994, Heredity 73:657-679, doi:10.1038/hdy.1994.174. C&T 2002 p. 296 states that its Eq. 15 at $F_{ST}=0$ "gives Equation (18) of Caballero (1994)". Metadata verified; content not read.

### 02-B7 -- 02:619 -- WRONG (locator) -- Low
"[@caballero2002, p. 292, Tables 1 and 2]".
- The example and the quoted sentence are on p. 292, but Tables 1 and 2 are printed on p. 293 (FULL TEXT, page headers of the PDF).
- Fix: "pp. 292-293".

### 02-B8 -- 02:752-753 -- WRONG (hedge dropped) -- Low
"the authors argue that weighting by size is desirable [@caballero2002, p. 295]".
- The source, p. 295, is hedged: "Clearly, a weighting by the population size (or effective size in this case) might be desirable."
- Fix: "might be desirable".

### 02-B9 -- 02:585-587 -- WRONG (characterisation of the source) -- Low
"not results of @caballero2002, whose examples are livestock breeds and a diploid, randomly mating setting".
- The imaginary example is not random-mating: Table 2b has $\alpha_i$ from -0.3532 to +0.2059, and $F_{IS} = -0.0775$.
- Eq. 15 carries $F_{IS}$ explicitly.
- p. 296 says: "The model we have in mind is one involving breeds in any domestic species, although the tools could also be applied to strains of plants, forest trees or even wild species."
- The disclaimer that the three bullets are the book's own still holds. Only the description of the paper's setting is inexact.
- Fix: "livestock breeds and an imaginary allozyme-like metapopulation; the authors note the tools could also be applied to plant strains (p. 296)".

## Notes (no finding)

- **The provenance sentence at 02:1021-1022 can be updated.** It says the 2005 review was consulted in excerpts, but its full text is open at PMC (HTML). Every passage of it that 02 cites was checked there at FULL TEXT and agrees, except B1 and B2:
  - §2: effective number of alleles = inverse of mean coancestry;
  - §3a: "$F_{ST} = (\tilde f - \bar f)/(1 - \bar f) = \bar D/(1 - \bar f)$ (Cockerham 1969)";
  - §3d: the Weitzman approach;
  - §3e: "favour the largest breeds, of current commercial value, and therefore the less endangered ones";
  - Table 4 and footnote a;
  - Table 5: five Iberian strains;
  - §5a: "assuming random mating within populations", $N_e \approx 2Nn/[(V_W+V_B+1)(1-F_{ST})]$ "(Caballero & Toro 2002)", "V W =0 ... gives a doubling of effective size".
- **The open item at 02:1017-1021 (equal-weights column) is not settled, but narrowed.** I recomputed the paper's two-term split from the typed $\mathbf f$:
  - Equal weights, within + between: sub 1 -9.13 + 2.21 = -6.92; sub 2 18.64 - 12.17 = 6.47; sub 3 -2.00 - 4.94 = -6.94; sub 4 -7.51 + 3.94 = -3.56.
  - The paper prints -9.1 + 2.3, +18.7 - 12.2, -1.9 - 5.1 and -7.7 + 4.1.
  - So the paper's components differ by up to 0.19 points even for sub 4, whose total agrees. The difference is in how the paper computed the column, not a rounding of the totals. The cause is still not established.
  - The census column agrees term by term, except a sign typo in the paper: sub 3 is printed "-1.2 - 5.1 = -3.9", but the within term is +1.25. The chapter does not quote the components, so this is no finding.
- **C&T 2002 text against its own Table 5.** The text (p. 294) says removing FRBA gives "the largest increase", but Table 5 has FRLI +0.68 against FRBA +0.67. Toro 2005 rewords this to "one of the largest increases". 02 makes no "largest" claim, so it is consistent.
- **Statements checked at FULL TEXT and correct:**
  - Eq. 4 (02:49), Eq. 6 and the Wright (1969) label (02:357-361), Eq. 7, Eq. 8 and Eq. 14 with $(1-F_{IT})$ (02:853).
  - "any constant degree of migration", discrete generations (02:856-858).
  - The quotation "an imaginary example based on allele frequencies of neutral genetic markers that could resemble allozyme data" (p. 292).
  - All ten entries of Table 2a; $\tilde s$ 0.7056 and the seven published global values; Table 3 columns 3, 4 and 5 (-65.5, -63.3); "Nei's minimum and standard distances ... very similar and are not shown".
  - $\mathbf c = (0.522, 0, 0.270, 0.208)$.
  - Table 5 columns 2, 3 and 6 (FRBA -15.2, +0.67, -0.0); breed codes in the footnote of Table 4.
  - "allelic diversity" (p. 297); Cockerham 1967 as the source of the all-pairs convention (p. 290).
- **ABSTRACT level, correct as reported:**
  - nei1973 (gene diversity of subdivided populations);
  - meuwissen1997 ("maximizes the genetic level of selected animals while constraining their average coancestry", EBV);
  - lindgren1997 (status number = half the inverse of average coancestry, AGRIS abstract);
  - laval2000 (11 breeds, 18 microsatellites, French Basque the most "unique").
- **Primaries the chapter declares unread and reports only through a secondary source:** wright1969, cockerham1967, cockerham1969, falconer1996. Each secondary attribution was verified at FULL TEXT, except falconer1996 (B6). The primaries themselves were not read here either.

## Counts

Attributing citations checked: 41.
- FULL TEXT: 33 (C&T 2002: 22; Toro 2005: 11).
- ABSTRACT: 4 (nei1973, meuwissen1997, lindgren1997, laval2000).
- Secondary only, attribution verified at FULL TEXT in the citing paper: 3 (wright1969, cockerham1967, cockerham1969).
- UNVERIFIED: 1 (falconer1996).

Findings: 9 (WRONG 6, MISSING SOURCE 2, UNVERIFIED 1). None is High; B1 and B2 are Medium.
