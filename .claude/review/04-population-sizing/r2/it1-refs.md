# Chapter 04 (book/04-population-sizing.qmd) - reference check, round 2, iteration 1

Scope: single-chapter mode. 9 distinct citation keys (caballero2002, lee2002, winkler2003, haldane1919,
falque2009, zhang2018, lu2002, fisher1954, sedcole1977), all resolve in book/references.bib. The 1 cross-reference
owed to 04 in THREAD.md (00-C2) was re-checked. Round-1 reports were not read.

Source-access note (honest disclosure). Two early `curl -L` downloads (Zhang 2018 and Fisher 1954, from nature.com)
followed a redirect that ended in `?error=cookies_not_supported`, i.e. the cookie-based redirect the brief rules out.
Both files were deleted unread. Zhang was then read from PMC (open access, `get_full_text_article`); Fisher from the
open Adelaide institutional repository (hdl 2440/15155). The Springer and nature.com `idp` authorize redirects offered by
WebFetch were not followed. PMC and Europe PMC pages that returned a reCAPTCHA or 403 were not circumvented.

## Metadata (check 1)

All eight DOIs resolve (doi.org 302 to the publisher; Crossref title, authors, year, volume, pages match the bib):
caballero2002, lee2002, winkler2003, falque2009, zhang2018, lu2002, fisher1954, sedcole1977. No retraction or
corrigendum found (Crossref `update-to` empty; PubMed CommentsCorrections empty for Lee, Lu, Winkler, Falque, Zhang;
OpenAlex `is_retracted` false for the ones queried). haldane1919 has no DOI in the bib; see 04-B7.

## Findings

### 04-B1  04-population-sizing.qmd:123-124  WRONG (minor)  FULL TEXT
Text: "*gametophytic* (of the Ga1 type, a unilateral cross-incompatibility system whose Ga1 gene acts through male
function [@zhang2018])". Zhang et al. (PMC6131150, https://doi.org/10.1038/s41467-018-06139-8): "maize UCI is governed
by male-expressed and female-expressed components within the Ga1 locus"; "the Ga1-S haplotype possesses both male and
female determinants, the Ga1-M haplotype only harbors the male determinant"; the paper clones ZmGa1P, "a pollen/male
determinant of the Ga1 locus". Ga1 is a locus with a male and a female component, not "a gene" acting through male
function. Suggested: "...a unilateral cross-incompatibility system with a male (pollen) and a female (silk) component
at the Ga1 locus, the pollen component cloned by @zhang2018". "Acting only on the male gamete" is a correct description of
what the simulator does.

### 04-B2  04-population-sizing.qmd:77-90 (and 180-183)  MISSING SOURCE / attribution  FULL TEXT
Text: "The junction recursion of SA7, which is this chapter's own, gives ... $(2 + g/2)L$ ... $4L$ at $g = 4$ ... $2L$ for
selfing to fixation"; "the formula $(2 + g/2)L$ is not taken from them [@winkler2003]". The recursion and its results are
published, so "this chapter's own" is too strong.
- Teuscher & Broman 2007, Genetics 175:1267-1274, https://doi.org/10.1534/genetics.106.064063 (open copy,
  kbroman.org/pdfs/teuscher2007.pdf), p. 1272, Table 1: map expansion of a 2^n-way RIL by selfing is $n+1$ (so 2 for two-way,
  the chapter's $2L$ at fixation) and of 2^n-way IRIP(s) by selfing is $n + (s+1)(1 - 2^{-n})$; with $n = 1$ and $s = g+1$
  (s counts the intermating generations from the F1, so $s = 1$ is the plain F2) this is $(g+4)/2 = 2 + g/2$, the chapter's
  expression. The same page states the "unlimited population" assumption. p. 1268 also says Winkler et al. (2003)
  "calculated the two-point haplotype probabilities for the case of two-way IRIP".
- Broman 2012, Genetics 190:403-412, https://doi.org/10.1534/genetics.111.132647 (PMC3276635), Table 5: map expansion at
  F_k of a two-way RIL by selfing is $2 - (1/2)^{k-2}$. For k = 2, 3, 4 this is 1, 1.5, 1.75, exactly the chapter's recursion
  $A_2 = L$, $A_{t+1} = A_t + L h_t$ (F4 coefficient 1.75 in @tbl-sizing-f4-identities).
- Fisher 1954 (Heredity 8:187-197, https://doi.org/10.1038/hdy.1954.17), journal p. 189, section 2: "A new junction is formed
  whenever a crossover occurs in a region for which the parent organism is heterozygous." That is the rule behind
  $A_{t+1} = A_t + L h_t$; the chapter already cites Fisher at line 180 for counting junctions but calls the recursion its own at 78.
Suggested: say the recursion is the standard junction count (@fisher1954) and that its values agree with the published map
expansions of @teuscher2007 (Table 1) and @broman2012 (Table 5); keep the chapter's own computation as a check, not a derivation.
Both entries need adding to references.bib (DOIs above, verified in Crossref).
Winkler et al. 2003 itself: only the abstract is reachable (see 04-B3). A web-search snippet attributed "(t + 4)/2" to
Genetics 164:741; I could not confirm it in the text, so it is not asserted here.

### 04-B3  04-population-sizing.qmd:76-77, 84-88  UNVERIFIED (quotation, evidence ABSTRACT)
Quotation "nearly a four-fold increase in the genetic map distance" [@lee2002, abstract]: matches the PubMed abstract word
for word (PMID 11999829): "Intermating resulted in nearly a four-fold increase in the genetic map distance", progeny "before
and after five generations of intermating", 190 RFLP loci. The chapter labels it an abstract quotation, so it is faithful as
labelled. The full text (Plant Mol Biol 48:453, closed; no repository copy found via OpenAlex, Europe PMC, PubMed) was not
reachable, so the chapter's own UNVERIFIED about the baseline (L or 2L) and about counting the generation that made the F2
stays UNVERIFIED. @winkler2003 "treat the expected recombination fraction and the map expansion in IRI populations": supported
by the abstract (PMID 12807793: "expected recombination fraction ... crossover rate per meiosis ... implications ... on the
expansion of genetic maps in IRI populations"); full text not reachable (PMC reCAPTCHA, Europe PMC 403, OUP paywall).

### 04-B4  04-population-sizing.qmd:127-129  UNVERIFIED (evidence ABSTRACT), source inconsistency to flag
Text: "17% of 1,820 markers across four populations, and 36% in B73/Mo17, with three known gametophytic factors as possible
causes [@lu2002]". PubMed abstract (PMID 12582513) agrees: "Among 1,820 codominant markers across the four mapping
populations, 301 (17%) showed segregation distortion ... ranged from 19% in the Tx303/CO159 mapping population to 36% in the
B73/Mo17 mapping population ... Three known gametophytic factors are possible genetic causes of these SDRs." But the pooled
17% (301/1820 = 16.5%) lies below the lowest per-population value, 19%, which a pooled proportion of the four populations
cannot do. So one of the abstract's figures is off (typo or a different denominator). The chapter reproduces both; full text
not reachable (Springer paywall, idp redirect not followed). Suggested: cite the 36% for B73/Mo17 and the "range 19% to 36%"
and drop the pooled 17%, or mark it "as reported in the abstract".

### 04-B5  04-population-sizing.qmd:108-110  UNVERIFIED (evidence ABSTRACT)
"about 15% of crossovers (6% to 23% depending on the chromosome) come from a non-interfering pathway and the rest from an
interfering one [@falque2009]": the abstract (PMID 20040539) says "proportion of crossovers coming from the noninterfering
pathway to range from 6 to 23% depending on the chromosome, with a cell average of approximately 15%". Numbers match the
abstract; full text not reachable (PMC/Europe PMC bot check and 403; HAL file link 404; plantcell.org 302). Not false;
numeric result stays UNVERIFIED by the full-text rule. Data are late recombination nodules, estimates under two interference models.

### 04-B6  04-population-sizing.qmd:712-718  UNVERIFIED (equation, evidence ABSTRACT)
@eq-sizing-n95 introduced as "the classical number of plants needed to recover a genotype [@sedcole1977]". Abstract only
(OpenAlex): "Four methods are presented for calculating the number of plants needed, with a specified high probability, to
recover a given number of plants possessing a trait, given that the trait occurs with a known probability." The paper is
closed access; I could not read it, so whether Sedcole prints this exact form (one plant, $P = 0.95$, per-line probability
$((1-H)/2)^k$) is not checked. The formula itself is elementary ($N = \ln 0.05/\ln(1 - q)$, $q$ the per-line probability) and the
chapter checks it by simulation. Suggested: "the classical formula for the number of plants needed to recover a trait (cf.
@sedcole1977)", not "is".

### 04-B7  04-population-sizing.qmd:102-103  UNVERIFIED (primary source not reachable)
Haldane 1919, J Genet 8:299-309: no DOI in the bib (correct to leave blank: Crossref's `10.1007/BF02983270` is a different
Haldane paper of the same year, pp. 291-297, "The probable errors of calculated linkage values ...", and must not be added).
The paper text was not reachable (no open copy found; ias.ac.in returned 403). The stated mapping function
$r = 0.5(1 - e^{-2d/100})$, $d$ in cM, is the standard Haldane function; the equation is not checked against the page.

### 04-B8  04-population-sizing.qmd:71-73  MISSING SOURCE (minor)
"The lengths are a model input chosen to approximate a composite maize map built without intermating" names no map.
`maize_chr_len` (R/06_f2size.R:33) sums to 1670 cM. I found no verified source for a non-intermated composite maize map of
about that length (Lee 2002 is closed). Suggested: drop "chosen to approximate a composite maize map built without
intermating", or name the map and give its length; "a model input, not taken from a single published map" is already enough.

### 04-B9  04-population-sizing.qmd:1061  WRONG internal target (carried from THREAD, 00-C2)
"$F$ ... in the convention of @sec-hp-inbreeding: $F^{(t)}$ after $t$ selfings, so an F3 plant has $F^{(2)} = 1 - (1/2)^2$".
The convention ($1 - F^{(t)} = (1/2)^t$, "selfings, not filial generations", F1 as base) is at 00-hybrid-programme.qmd:89-98,
inside @sec-hp-cycle (heading at 00:67); @sec-hp-inbreeding (00:643) does not define it. Retarget to @sec-hp-cycle. Still open.

## Attribution checked and found faithful

- 04:1141, "$\theta$ the mean of the molecular coancestry over all pairs of lines, self included [@caballero2002]":
  FULL TEXT (local PDF, reference/papers/Analysis_of_genetic_diversity_for_the_management_o.pdf, pp. 291-292): molecular
  coancestry is Malecot's definition "referring to identity in state"; $\bar f = \sum_{ij} f_{ij}N_iN_j/N_T^2$ (Eq. 5) with $f_{ii}$ the
  average over all pairs including self; with $p_{k,l,i}$ = 1, 0.5, 0 and $1 - \bar f = 1 - \sum_k \bar p_k^2 = \sum_k \bar p_k(1 - \bar p_k)$
  (p. 292). Equals the chapter's $p^2 + (1-p)^2$ averaged over markers.
- 04:15 quotation "inbred by fiat": 03-simulating-crosses.qmd:206 ("*Unrelated lines, inbred by fiat.*"). Present.
- 04:180 "junctions in the sense of @fisher1954": Fisher p. 189 defines junction formation as above (FULL TEXT).

## Unsupported claims (check 4)

No other specific quantitative or historical claim lacks a citation. The numeric results (D, N90, recovery) are the chapter's own
computations; Haldane's function and the F^(t) convention are textbook. The only uncited specific claim is 04-B8.

## Tally

9 citation keys: FULL TEXT 3 (caballero2002, fisher1954, zhang2018); ABSTRACT 5 (lee2002, winkler2003, falque2009,
lu2002, sedcole1977); not reached 1 (haldane1919). Extra sources read at FULL TEXT for 04-B2: Teuscher & Broman 2007, Broman 2012.
Findings: 1 WRONG (B1), 1 WRONG internal target (B9), 2 MISSING SOURCE (B2, B8), 5 UNVERIFIED (B3-B7).
Bib entries to add if B2 is accepted: teuscher2007 (10.1534/genetics.106.064063), broman2012 (10.1534/genetics.111.132647).
