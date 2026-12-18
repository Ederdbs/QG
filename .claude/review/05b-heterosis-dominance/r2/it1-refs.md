# 05b-heterosis-dominance, round 2, iteration 1: reference check

Chapter: `book/05b-heterosis-dominance.qmd` (2193 lines). Bibliography: `book/references.bib`. 2026-11-27.
PubMed was used for records and abstracts; DOIs are linked below.

## Summary

- Keys: 13 of 13 used in the chapter resolve in `references.bib`.
- Metadata: the 12 DOIs resolve at doi.org and match Crossref (authors, title, volume, issue, pages, year); `comstock1948` pages 254-266 confirmed by PubMed 18108899. `mackay2020` year 2021 is correct (19(1), online 2020). `fisher1918`: Crossref prints 1919, 1918 is the usual citation year; no change. `falconer1996` has no DOI; Open Library (ISBN 0582243025) agrees on authors, Harlow, 1996. No Crossref correction or retraction link on any of the 12.
- No equation number or quotation is wrong: Caballero & Toro Eq. 8 is correct (p. 291) and the Comstock 1949 title quotation matches.
- Findings: 11. WRONG on external sources: B2, B5. WRONG on internal attributions: B6, B7, B8. MISSING SOURCE: B3, B4. UNVERIFIED: B1, B9, B10, B11.

## Findings

### 05b-B1 | UNVERIFIED (rewrite advised) | `05b:2166-2172` | `white2020`
Text: heterotic pattern "is not recoverable from how far apart the pools have drifted ... @white2020 describe both the diversity structure and the heterotic patterns ...; this chapter's reading is that the two cannot be recovered from one another."
Source, abstract only: "Admixture analysis supported eight subgroups (B14, B37, B73, Oh43, Iodent, Iodent-Lancaster, Lancaster, and Flint), reflecting heterotic patterns and company of origin. Five diallel-cross experiments identified primary yield heterotic patterns within early-, intermediate-, and late-maturity groups."
The abstract says the marker structure *reflects* heterotic patterns, which runs against the sentence it is attached to. Full text not reached (Wiley returned 403; OpenAlex lists it closed; not in `reference/`), so it is not marked false. The chapter's algebra (@tbl-het-alignment: one pool pair, d re-placed over loci) shows that frequency statistics do not fix the *size* of expected heterosis; it says nothing about recovering group membership from structure.
Fix: report what White et al. state, and drop "the two cannot be recovered from one another"; if the book's own point is kept, limit it to "divergence alone does not fix the expected heterosis of a pair" without the citation.
Checked: https://doi.org/10.1002/csc2.20050 (abstract via Crossref and OpenAlex), https://experts.illinois.edu/en/publications/diversity-and-heterotic-patterns-in-north-american-proprietary-de/

### 05b-B2 | WRONG (comparison incomplete) | `05b:1361-1375` | `reif2007`
FULL TEXT read (PMC1931541 HTML, equation images included; the page gives no page numbers).
- Eqs. 1-2, hybrid of populations 1 x 2: sigma2_A = p1(1-p1)[a-(2p2-1)d]^2 + p2(1-p2)[a-(2p1-1)d]^2; sigma2_D = 4 d^2 p1 p2 (1-p1)(1-p2), "(Griffing 1962; Schnell 1965)".
- "we assume a one-locus model". What is proved: sigma2_D*/sigma2_A* >= sigma2_D/sigma2_A "for arbitrary parameter values", where * is two samples of an infinite synthetic of populations 1 and 2 (both at the mean frequency).
- Discussion: with inbred parents and no epistasis, sigma2_A is the GCA variance and sigma2_D the SCA variance.
So at a = 0 their sigma2_A is exactly sigma2_GCA_A + sigma2_GCA_B of @eq-het-var-components at a locus, sigma2_D is sigma2_SCA, and their ratio r gives `frac_SCA` = r/(1+r). The chapter says "the quantity is not the same one" and gives as reason only the parental additive variance in the denominator, which holds for a != 0. The real differences at a = 0 are share against ratio (a monotone transform) and a sum over loci with Balding-Nichols draws against one locus. The scope of the proof (one locus, fixed mean frequency) is also not stated. "Falls as the populations diverge" is the abstract's wording and is fine (a numerical check of mine at fixed mean frequency, 10^5 draws with a, d >= 0, found no counterexample).
Fix: "Their theorem is for one biallelic locus and compares a divergent pair with two samples of a synthetic of both. At a = 0 their two variances are the per-locus terms of @eq-het-var-components, so the share here is a monotone function of their ratio; this section sums over loci and averages over drift draws, and with a != 0 their denominator also carries the additive effect."
DOI: https://doi.org/10.1534/genetics.107.074146 ; https://pmc.ncbi.nlm.nih.gov/articles/PMC1931541/

### 05b-B3 | MISSING SOURCE | `05b:1141-1152` (@eq-het-var-components), optional also `05b:1043-1055`
The closed forms are presented with no citation. They are @reif2007 Eqs. 1-2 with a = 0 (see B2), attributed there to Griffing 1962 and Schnell 1965 (neither read here). One clause after the equation suffices: "(per locus, Eqs. 1-2 of @reif2007 with a = 0)". The multi-locus sum under linkage equilibrium stays the chapter's own statement.
Optional for "GCA is an average effect in the other pool's background": `stuber1966`, already in the bib and used by 04e (https://doi.org/10.1093/genetics/54.6.1279 resolves; paper not read). @labroo2021 (FULL TEXT) cites it for breeding values depending on allele frequencies in both heterotic pools.

### 05b-B4 | MISSING SOURCE | `05b:267-320` (@eq-het-split and the two mid-parents)
The split and the comparison of inbred and random-mating mid-parents are published; the chapter cites only Falconer for the random-mating half.
Lamkey, K. R. & Edwards, J. W. (1999), Quantitative genetics of heterosis, in Coors & Pandey (eds.), *The Genetics and Exploitation of Heterosis in Crops*, ASA-CSSA-SSSA, Madison, pp. 31-48. https://doi.org/10.2134/1999.geneticsandexploitation.c4
FULL TEXT, p. 34 (page image read), with Delta half the allele-frequency difference between the populations: "Panmictic-midparent heterosis = 4 Delta^2 d"; "Inbred-midparent heterosis = 2 p1bar p2bar d + 2 Delta^2 d, and baseline heterosis = 2 p1bar p2bar d - 2 Delta^2 d". These are d y^2, d[2 pbar qbar + y^2/2] and d(pA qA + pB qB). Baseline heterosis is defined there as the average inbreeding depression of the two parent populations, which also supports `05b:429-431`. @labroo2021, already cited, reports these partitions citing this chapter.
Fix: cite at @eq-het-split ("the split is that of Lamkey and Edwards"). Copy at https://dr.lib.iastate.edu/server/api/core/bitstreams/9ee83383-1ca6-4794-b4b6-433ca03e34a1/content
Proposed entry:
```
@incollection{lamkey1999,
  author    = {Lamkey, K. R. and Edwards, J. W.},
  title     = {Quantitative genetics of heterosis},
  booktitle = {The Genetics and Exploitation of Heterosis in Crops},
  editor    = {Coors, J. G. and Pandey, S.},
  publisher = {ASA-CSSA-SSSA}, address = {Madison, WI},
  pages     = {31--48}, year = {1999},
  doi       = {10.2134/1999.geneticsandexploitation.c4}
}
```
(Editors taken from the Reif 2007 reference list, entry Melchinger 1999, same volume.)

### 05b-B5 | WRONG (overstated, low) | `05b:429-434` | `mackay2020`
Text: the identity (depression at F = 1 = heterosis of a within-pool cross) is "one quantity seen from two sides. @mackay2020 treat heterosis and inbreeding depression together on that basis".
FULL TEXT (PMC7769232): "Heterosis and inbreeding depression are, to a considerable extent, opposite sides of the same coin." Their basis is dispersion of favourable alleles with directional dominance, with overdominance and epistasis named as complications; I found no within-pool-cross identity in the text.
Fix: "@mackay2020 describe the two as, to a considerable extent, opposite sides of the same coin, and treat them with transgressive segregation ..."; attach the exact identity to Lamkey and Edwards (B4) if a source is wanted.
DOI: https://doi.org/10.1111/pbi.13481

### Internal attributions (owed items of THREAD.md, still open in the current text)

### 05b-B6 | WRONG | `05b:26-29` (02-C14)
"Since @sec-subdivided this book has repeated a claim ... is therefore to be maintained rather than minimised." The book now says otherwise: `index.qmd:63-64` "to be *monitored*, not held as a target"; `00:855-856` and `02:1411` "monitored, not minimised ... and not a target either". The index and 00 also make the claim before 02.

### 05b-B7 | WRONG | `05b:35-36` (01-C5)
"@sec-coancestry introduces the dominance effects d_k and the heterosis H_i of @eq-het-value". `01:48-53` uses "the dominance effects d_k of @sec-hp-cycle" and says @sec-heterosis develops the model. d_k comes from @sec-hp-cycle (00); 01 only uses it.

### 05b-B8 | WRONG (condition omitted, low) | `05b:40-41` and `05b:975-977` (00-C1)
Line 975-977 quotes sum_k [a_k + d_k(1 - 2 p_Bk)] du_ik from @sec-mating-estimation. @eq-mating-gca (`04e:263-273`) has vbar_k, the frequency among the testers, and du centred "over the candidate lines of the factorial, not over the pool". Lines 40-41 report @sec-response as "evaluated at the other pool's frequencies"; `02b:841-845` now says the testers' frequencies, equal to p_Bk only when the testers are all the lines of pool B.
Fix: add "(here the testers are all the lines of pool B, so vbar_k = p_Bk)".

### 05b-B9 | UNVERIFIED (non-decisive) | `05b:122, 157, 313, 425, 1047` | `falconer1996`, Ch. 7 and Ch. 14
Book text not read: not in `reference/`, not on PMC; publisher page, Open Library and web search give no text. An archive.org copy of the 4th edition is a private "community" upload; not used.
Partial corroboration: Ch. 14 for inbreeding depression: Charlesworth & Charlesworth (1999, Genet. Res., PDF read) cite "Falconer & Mackay, 1996, chap. 14". The formula sum d y^2 (`05b:313`): Lamkey & Edwards p. 34 give 4 Delta^2 d (they do not give a Falconer chapter for that line). Ch. 7: only student notes (https://zjuwhw.github.io/notebook-qg, numbering shifted by one) list population mean, average effect and dominance deviation under "Values and Means"; not a source. The algebra itself is asserted in the chunks (@tbl-het-falconer-ch14, @tbl-het-id-mc). Closing it needs a library copy.

### 05b-B10 | UNVERIFIED (non-decisive) | `05b:613-621` | `balding1995`
According to PubMed 7607457, the abstract supports a forensic method with "a single parameter" for population differentiation; it does not show the Beta draw or the variance definition given for F_BN. Full text not reached (not in `reference/`, no PMC, no open copy at OpenAlex). Name-level use; the definition is the code's. https://doi.org/10.1007/BF01441146

### 05b-B11 | UNVERIFIED (declared in the text, no change needed) | `05b:973-975` | `comstock1948`
Original not read (PubMed 18108899 has no abstract; JSTOR). An open article (PMC7278714) attributes North Carolina Design II to Comstock and Robinson 1948, which supports the attribution at second hand. The chapter already says it is not verified. https://doi.org/10.2307/3001412

## Checked and faithful

| line | key | evidence | result |
|---|---|---|---|
| 96-98, 172-178 | `labroo2021` | FULL TEXT (PMC7943638) | dominance, overdominance, pseudo-overdominance and epistasis discussed as bases of heterosis. The wording "too close for any marker to separate" (170-171) is the book's gloss, not Labroo's ("linked in repulsion ... appear as one overdominant locus"); the sentence does not attribute it |
| 157-160 | `fisher1918` | FULL TEXT (pp. 403-404, scan https://zenodo.org/records/1428666) | additive part fitted in a population with frequencies P, 2Q, R; residue is the dominance part |
| 279, 622 | `caballero2002` | FULL TEXT (local PDF) | GD_T = 1 - fbar and GD_BS = ftilde - fbar (Eq. 7); GD_BS/GD_T = F_ST (Eq. 8, p. 291) |
| 960 | `sprague1942`, `griffing1956` | ABSTRACT (Griffing: OpenAlex; Sprague and Tatum: AGRIS record as summarised by web search) | combining-ability concept |
| 1036-1039, 1072 | `comstock1949` | TITLE (Crossref) | quotation matches the title; nothing else attributed |
| 1397-1405 | `technow2014` | FULL TEXT (PMC4125404) | "the contribution of SCA variance to total genetic variance was comparatively small in our data" (Discussion; Table 1: 12.17 % grain yield, 7.15 % moisture); GBLUP model with GCA and SCA, BayesB with additive and dominance effects; Dent x Flint |

## Unsupported claims and notes
- `05b:82-86`: heterotic-group system declared a modelling choice without source. Not a finding. If one is wanted: Melchinger & Gumber 1998, https://doi.org/10.2135/cssaspecpub25.c3 (metadata checked, not read).
- "Hold F_ST in a band" (`05b:790, 1427, 2153`) reports `08` Trap 3 faithfully; its tension with 02 "not a target either" is a continuity item.
- Other internal attributions spot-checked and true: SA9 in `04:227-228`; ID at F = 1 in `04c:587-611`; the formula in `05:419-421`.
- Not checked: the other internal cross-references (continuity's scope).

## Count
21 citation instances (13 keys): FULL TEXT 9 (`labroo2021` x3, `fisher1918`, `caballero2002` x2, `mackay2020`, `reif2007`, `technow2014`); ABSTRACT 4 (`sprague1942`, `griffing1956`, `balding1995`, `white2020`); TITLE only 2 (`comstock1949` x2); not read / UNVERIFIED 6 (`falconer1996` x5, `comstock1948`).
