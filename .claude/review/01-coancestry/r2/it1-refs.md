# 01-coancestry -- round 2, iteration 1 -- reference check

Scope: `book/01-coancestry.qmd` (545 lines) against `book/references.bib`. Fresh pass; round-1 reports not read.
Context read: THREAD.md 01 entry (Owed), `part-introduction-r2*.md`.
Local full texts used (pdftotext -layout): Caballero & Toro 2002, Meuwissen et al. 2020, Gomez-Romano et al. 2016 (`reference/papers/`).

## Keys

All 10 keys resolve (14 citations): caballero2002 (2), eding2001 (1), falconer1996 (1), gomezromano2016 (3),
lindgren1997 (1), malecot1948 (1), meuwissen2020 (2), nejatijavaremi1997 (1), toro2014 (1), vanraden2008 (1).
No `@` inside R code needs ignoring.

## Metadata (Crossref, https://api.crossref.org/works/<doi>)

All correct: authors, year, title, journal, volume, issue, pages.
- vanraden2008 10.3168/jds.2007-0980; caballero2002 10.1023/A:1019956205473; eding2001 10.1046/j.1439-0388.2001.00290.x;
  nejatijavaremi1997 10.2527/1997.7571738x; gomezromano2016 10.1186/s12711-015-0172-y; meuwissen2020 10.3389/fgene.2020.00880;
  toro2014 10.1016/j.livsci.2014.04.020. Crossref lists no `update-to` (retraction or correction) for any of them.
- lindgren1997 (no DOI): Forest Genetics 4(2):69-76, 1997, confirmed by the AGRIS record (https://agris.fao.org/search/zh/records/64722bab77fd37171a736c80).
- falconer1996, malecot1948: book metadata is plausible; no DOI.

## Findings

**01-B1 -- WRONG (Low) -- 01:219, `[@caballero2002, p. 292]` for the definition of molecular coancestry.**
The definition is on p. 291, not 292. pdftotext of PDF page 3 (printed header "291"):
"The molecular coancestry between all pairs of individuals can be simply obtained by applying Malécot's (1948)
definition but referring to identity in state instead of identity by descent". The p. 292 locator at 01:244 is right (see B2).
Fix: `p. 291` at 01:219.

**01-B2 -- WRONG (Low, attribution precision) -- 01:243-246, "state that molecular and pedigree coancestry give the same result only if ...".**
FULL TEXT, p. 292: "The results from molecular coancestry will gave exactly the same results as the coancestry from
pedigrees (previous section) if there is an infinite number of loci in the base population with all the alleles in
each locus being different. In other cases it could be possible in principle to infer (relate) genealogical coancestry ...".
The source gives a sufficient condition ("if"). "Only if" is the book's strengthening. The quoted fragment itself is
accurate; the ellipsis drops "in the base population". Fix: "give exactly the same result if the base population has ...".

**01-B3 -- MISSING SOURCE (Low) -- 01:248-252, $\mathbb E[f_{ij}] = A_{ij}/2 + (1 - A_{ij}/2)\,m^{-1}\sum_k(p_{b,k}^2+q_{b,k}^2)$.**
In 01 this rests only on @sec-hp-ibd, where 00 derives and checks it (00:569-584) and links it to @eding2001 at abstract level only (00 footnote hp-eding).
A published statement of the same relation is already on the page 01 cites. Caballero & Toro 2002, p. 292 (FULL TEXT):
"... using the relationship 1 − f̄m = (1 – Σ_k p²_k)(1 − f̄), where p_k is the allele k frequency in the base population
(Caballero and Toro 2000). However, the use of this transformation is not without problems, as it has been shown by
Lynch and Ritland (1999) and Toro et al. ...". With f̄ = A/2 this rearranges to @eq-hp-ibs-ibd.
Proposed sources, both already in `references.bib`:
- @caballero2002 [p. 292], DOI 10.1023/A:1019956205473. Read at full text.
- @caballero2000, DOI 10.1017/S0016672399004449. Crossref metadata verified, content not read. No `book/*.qmd` cites it at present.
The same sentence also supports, at full text, 01's caution that $\mathbf f$ is not an unbiased IBD estimate.
The same fix would serve 00:569-584.

**01-B4 -- UNVERIFIED -- 01:85, "This is VanRaden's first parametrisation [@vanraden2008]".**
This attributes a formula, so it needs FULL TEXT, and the full text could not be reached:
- the publisher page https://www.journalofdairyscience.org/article/S0022-0302(08)70990-1/fulltext returned HTTP 403;
- the USDA copy https://aipl.arsusda.gov/publish/jds/2008/91_4414.pdf failed with a connection reset (tried with and without www);
- there is no PMC copy (PMID 18946147, Europe PMC: no PMCID).
Evidence level is ABSTRACT. The abstract says: "Estimation of genomic inbreeding coefficients required accurate estimates of allele
frequencies in the base population." That bears on the attribution. 01:76 correctly declares $p_k$ as the frequency in the
*hybrid population*, and the property $\mathbf 1'\mathbf G\mathbf 1 = 0$ belongs to that centring choice. VanRaden's own
recommendation for inbreeding is base-population frequencies, and with fixed base frequencies the zero total does not
occur. $\mathbf G_{0.5}$ at 01:424-447 is that case, at a fixed $p = 0.5$. The callout (01:201-211) already states the general condition.
Suggestion: after 01:85, add one clause: "with $p_k$ estimated from the population at hand, as is usual in practice;
VanRaden recommends base-population frequencies where they are known (abstract)". It stops a reader from taking the
section title as a claim about $\mathbf G$ under every choice of $\mathbf p$. Severity: Low.
The parametrisation itself is not in doubt; it is only not read here.

**01-B5 -- UNVERIFIED (content); locator now supported -- 01:45-46, `[@falconer1996, ch. 14]` for F1 heterosis = sum of $d_k$ over loci where the inbred parents differ.**
Chapter locator. The 4th-edition table of contents in https://zjuwhw.github.io/notebook-qg numbers the Preface as 1. Its
"15. Inbreeding and crossbreeding: I Changes of mean value (15.1 Inbreeding depression, 15.2 Heterosis)" is therefore
book ch. 14. Selection occupies chs. 11-13 (response, experiments, relatives).
The Pearson listing (https://www.pearson.com/uk/educators/higher-education-educators/program/Falconer-Introduction-to-Quantitative-Genetics-4th-Edition/PGM432132.html)
gives that chapter as 13. That listing drops "Selection: I The response and its prediction": it lists "Selection: I The Results of
Experiments" and then "Selection: III", so its numbering after ch. 10 is one short.
ch. 14 is therefore consistent. This partly retires THREAD's "Falconer & Mackay chapter numbers" UNVERIFIED for this locator.
The content (heterosis $= \sum d y^2$, $y = \pm 1$ at differing loci of inbred lines) was not read in the book, so it stays UNVERIFIED at full text.
It is the standard result and 05b derives it (@eq-het-value). Non-decisive.

**01-B6 -- UNVERIFIED (non-decisive) -- 01:215, [@malecot1948].**
This is a 1948 book with no full text reachable. Indirect support at FULL TEXT: Caballero & Toro 2002 p. 291 bases molecular
coancestry on "Malécot's (1948) definition". The gloss "relative to a base population" is the standard modern reading, not checked against the original.

**01-B7 -- MISSING SOURCE (Low, optional) -- 01:375-376, "the Balding-Nichols model".**
The model is named without a citation in 01. The pointer to @eq-balding-nichols carries @balding1995 (03:78-84), so a reader can find the source in one step.
Optional fix: add `[@balding1995]` at 01:376. The independence of the expected F1 heterozygosity $2p^*_k(1-p^*_k)$ from $F_{BN}$
(01:381-382) is algebra ($E[p_A + p_B - 2p_Ap_B] = 2p^* - 2p^{*2}$ with independent pools). It needs no source.

## Attributions checked and faithful (not findings)

- 01:244-246 C&T 2002 p. 292: the quoted fragment is verbatim (see B2 for "only if"). FULL TEXT.
- 01:247-248 @eding2001 "report in their abstract a bias from alleles alike in state in the founder population". Abstract (Crossref):
  "a bias will occur from alleles that are alike in state in the founder population". ABSTRACT, and the chapter says "abstract".
- 01:395-400 @nejatijavaremi1997 as the originator of allelic similarity, and the formula "as reproduced by @gomezromano2016, p. 3".
  - Gomez-Romano p. 3 (before the "Page 4 of 17" header): "the allelic similarity method proposed by Nejati-Javaremi et al. [3].
    For a given SNP, the allelic relationship between two individuals is (0.25) Σ_{i=1}^2 Σ_{j=1}^2 δij". FULL TEXT.
  - Gomez-Romano's ref. 3 is the bib entry (J Anim Sci 1997;75:1738-45).
  - The NJ abstract (Europe PMC, PMID 9222829) defines "total allelic relationship ... the actual allelic identity between individuals".
    It is consistent, at ABSTRACT level.
- 01:402-415 @gomezromano2016, all in the Discussion, pp. 12-13. FULL TEXT, verbatim:
  - "range from −1 to x, where x can be substantially larger than 1";
  - "estimates of the average coancestry across the whole genome tend to be within the valid range but this may not be the case when considering a smaller region with few genotyped SNPs";
  - minor-allele pair "having a higher relationship value ... carrying rare alleles would be penalised";
  - "centering the genotype score makes the matrix non-invertible";
  - "has a 'natural' interpretation in relation to the definition of the coefficient of coancestry";
  - "Such property [positive definite] should hold when ... Nejati-Javaremi".
  The chapter correctly marks the $[0,1]$ guarantee for $\mathbf f$ as its own inference.
- 01:490-492 @gomezromano2016 "by intuition": "Intuitively, it appears that optimisation with the 'allelic-similarity' matrices
  would favour solutions that tend to drive the gene frequency towards 0.5"; the choice "may depend on which of these two objectives is more important" (p. 13). FULL TEXT.
- 01:425-429 @meuwissen2020 (p. 3) citing @toro2014. Background, p. 3: "When using 0.5 as the base frequency for all loci, as sometimes proposed,
  the relationship matrix GVR0.5 is proportional to homozygosity and molecular coancestry (Toro et al., 2014)". FULL TEXT.
  "No formula or normalisation" holds: Methods item (iv) defines G0.5 only in words ("elements (i,j) are proportional to the
  expected homozygosity of progeny"), while GVR1 gets an explicit Z and divisor. FULL TEXT.
- 01:482-490 @meuwissen2020:
  - Abstract classification "(i) homozygosity/heterozygosity based (e.g., molecular kinship matrix)" and the quoted abstract sentence: verbatim.
  - The Methods quotation "Conversely if G0.5 is used in GOC then there will be pressure to move allele-frequencies toward 0.5 ...
    Supplementary Information 1 shows that this results in cov(δp_t,k; p_0,k) < 0". This is p. 4, subsection "Measures for Management
    of Inbreeding", under MATERIALS AND METHODS, which begins on p. 3. FULL TEXT.
- 01:115 @lindgren1997: status number = half the inverse of the average coancestry. AGRIS abstract. ABSTRACT. The concept first
  appeared in Lindgren, Gea & Jefferson 1996, Silvae Genetica 45:52-59; citing the 1997 paper is acceptable.
- 01:161-166 and 01:195-198: the subset-sum expectation is the textbook finite-population variance of a total. The chunk checks it by Monte Carlo and by exact identity, so it is not an unsupported claim.

## Owed items naming 01 (not reference matters, listed for the caller)

- THREAD "-> `01`": $p_{b,k}$ / $p_{0,k}$ / $p^*_k$ relation unstated (foundations-C8; part-M3). Still open in the text (01:250, 01:379, 01:426). Not a citation issue.
- part-introduction-r2 00-C10 (owner 01, 01:233-236): continuity, not checked here.

## Evidence count

14 citations checked: FULL TEXT 8 (caballero2002 x2, gomezromano2016 x3, meuwissen2020 x2, toro2014 x1 via Meuwissen's full text);
ABSTRACT 4 (eding2001, lindgren1997, nejatijavaremi1997, vanraden2008 -- the last still UNVERIFIED for the formula attribution);
TOC only / not read 2 (falconer1996 locator via TOC, content UNVERIFIED; malecot1948 UNVERIFIED).
