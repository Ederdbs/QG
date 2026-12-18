# 04c-alphasimr-pipeline -- reference check, round 2, iteration 1

Chapter: book/04c-alphasimr-pipeline.qmd. Bibliography: book/references.bib. Fresh pass; round-1 reports not read.
Local copies used: reference/AlphaSimR_Course (Rmd vignettes, Mackay 2020 PDF, Michel 2019 PDF), reference/papers (Caballero & Toro 2002, Meuwissen et al. 2020).
Checked the web only through open pages: Crossref API, PubMed/PMC tools, Pearson catalogue page, library catalogues, a gwern.net-hosted copy of Kempthorne & Nordskog (1959). Springer's page redirected to a sign-in/cookie URL and was NOT followed. PMC's PDF endpoint for Hazel (1943) returned a bot-check page and was not pursued.

## 1. Keys

All 14 `@key` citations in the chapter resolve in references.bib: gaynor2021, chen2009, gorjanc2022, falconer1996, sprague1942, comstock1949, mackay2020, hallauer2010, caballero2002, smith1936, hazel1943, kempthorne1959, meuwissen2020, michel2019. Other `@` tokens (`@nInd`, `@geno`, `@id`, `@mother`, `@father`, `@pheno`, `@addEff`, `@domEff`, `@intercept`) are AlphaSimR slots in code. Every `@sec-/@tbl-/@fig-/@eq-` target is defined; `@tbl-alphasimr-split-1..5` and `-paired-1/2` are sub-tables of the labels `tbl-alphasimr-split` and `tbl-alphasimr-paired`, and they exist in docs/04c-alphasimr-pipeline.html.

## 2. Metadata (Crossref / PubMed)

No error found in any of the 14 entries.
- gaynor2021: G3 11(2), jkaa017, Feb 2021, DOI resolves (PubMed 33704430). The Crossref online date is Dec 2020; the print year 2021 is correct.
- chen2009: Genome Res 19(1):136-142. OK.
- sprague1942: Agron J 34(10):923-932. OK.
- comstock1949: Agron J 41(8):360-367, title as in the bib. OK.
- smith1936: Ann Eugen 7(3):240-250. OK.
- hazel1943: Genetics 28(6):476-490 (PubMed 17247099). OK.
- kempthorne1959: Biometrics 15(1):10-19 (pages confirmed on the copy: 10-19; Crossref gives "10" only). OK.
- mackay2020: PBJ 19(1):26-34, DOI pbi.13481. The key says 2020 and the year field says 2021 (online Oct 2020, print Jan 2021); the entry is correct, the key only differs.
- michel2019, meuwissen2020 (Front Genet 11:880, 13 Aug 2020), caballero2002 (Conserv Genet 3(3):289-299): OK.
- hallauer2010: Springer 2010, Handbook of Plant Breeding vol. 6, third edition, authors Hallauer, Carena, Miranda Filho (library catalogues). Crossref lists the authors as Carena, Hallauer, Miranda Filho; the bib order follows the Springer product listing. OK.
- gorjanc2022: the authors in the bib match the author lines of the Rmd headers (Gorjanc, Pocrnic, Obsteter, Ehsani, Lara, Lubanga); the Rmd dates are 2022-06-22 and 2022-07-18; the weeks are 2-5. OK.

## Findings

### 04c-B1 -- WRONG (cross-reference attribution, still in the file) -- 04c:2182-2186
"@sec-heterosis infers, and says it has not shown, that selection on cross performance is the only process considered there that can move frequencies according to where the dominance is". book/05b-heterosis-dominance.qmd:2862-2884 no longer says this. It says that per-line selection also moves frequencies in a way that depends on d when d is not independent of the additive effects, genotypes and noise, a condition that "does not hold in the generating model of the loop that @sec-alphasimr runs, where d_k = delta_k |a_k|". Selection on cross performance "responds to d directly". The sentence also feeds the next clause (alignment built or eroded cycle by cycle), which 05b keeps as an untested inference. The same item is open in part-foundations-r2 (foundations-C1). Evidence: FULL TEXT of 05b, lines above.

### 04c-B2 -- WRONG target (cross-reference) -- 04c:799-800
"the halving of heterozygosity per selfing of @sec-hp-inbreeding". Section sec-hp-inbreeding (00:643-708) contains no statement about selfing, and grep finds none. The statement that selfing halves the probability of non-identity by descent is in sec-hp-cycle (00:88-91, with [@falconer1996, ch. 5]). Same as part-introduction-r2 00-C2, which names 04c:800. Retarget to @sec-hp-cycle. Keep the pointer to @sec-sizing-verify.

### 04c-B3 -- WRONG (minor, wording) -- 04c:767-770
"transgressive segregation, which @mackay2020 treat, with heterosis and inbreeding depression, as consequences of one mechanism: favourable alleles dispersed between the parents, plus directional dominance".
Mackay et al. (FULL TEXT, PDF p.3 = journal p.28): "3. Transgressive segregation results from the dispersion of favorable alleles between parents. 4. With directional dominance, heterosis is likely to occur." Conclusions (PDF p.7): both phenomena are "most simply explained by dispersion of favorable alleles, which in the case of heterosis must also show directional dominance". So transgressive segregation needs dispersion only. Directional dominance is added for heterosis and for inbreeding depression. Suggested rewording: "...as consequences of dispersed favourable alleles, with directional dominance added for heterosis and inbreeding depression".

### 04c-B4 -- UNVERIFIED -- falconer1996 locators and results (04c:400, 580, 591-592, 732-736, 803-805)
Chapter locators: Ch. 7 (a, d scale; mean; alpha), Ch. 8 (2pq alpha^2), Ch. 14 (H_F1 = sum d y^2; F2 retains half the F1 heterosis). The chapter itself says the locators are not checked against a copy (04c:400-401) and that no equation numbers are attributed. Evidence found: contents of the 4th ed. from the Pearson catalogue page (https://www.pearson.com/uk/educators/higher-education-educators/program/Falconer-Introduction-to-Quantitative-Genetics-4th-Edition/PGM432132.html) and a TOC page (https://zjuwhw.github.io/notebook-qg). They give: 7 Values and Means; 8 Variance; Inbreeding and Crossbreeding I: Changes of Mean Value (numbered 14 once the Pearson list's missing Selection chapter is restored; the second page lists a Preface as item 1, and with it removed the numbering is the same). So the TOC supports Ch. 7, 8 and 14 as the right chapters for the topics. The formulas themselves are the standard ones but were not read in a copy of the book: TOC level only, content UNVERIFIED. The 04c Ch. 14 locator is also consistent with the heterosis-chapter practice elsewhere in the book. A web search summary gave a different numbering (Ch. 13 = Inbreeding I) but that came from a summary of an unseen page, and the two TOC pages above agree with each other.

### 04c-B5 -- UNVERIFIED -- hallauer2010 (04c:428-430, 1269-1271)
Claims: maize grain yield shows large inbreeding depression; the book is "the maize reference on the choice of tester". The chapter says no page is cited because the book was not available (honest). Metadata and edition are confirmed (see 2). Content could not be read: Springer's page redirected to a sign-in cookie flow and was not followed. Partial independent support for the first claim, from a source in the repo: Mackay et al. 2020 (PDF p.3) says yield "often shows inbreeding depression" and that the outcrossing cereal rye does while wheat and barley do not; maize is not named in that passage. So the maize statement is not covered by Mackay. UNVERIFIED.

### 04c-B6 -- UNVERIFIED (existence verified, content not read) -- comstock1949, sprague1942, smith1936, hazel1943
- comstock1949: existence and title verified (Crossref). The chapter cites it for the name only and says it reports nothing else (04c:61-63, 1014-1022). Faithful to that. THREAD: PENDING by the user's declaration, not a ground.
- sprague1942 (04c:89, 1014-1015): "the concept is that of @sprague1942" for GCA/SCA. Metadata verified, paper paywalled and not read (no abstract in Crossref or Semantic Scholar). The chapter says the paper is not quoted and the wording is its own. The attribution is standard and plausible; UNVERIFIED as to content.
- smith1936, hazel1943 (04c:1373-1374): the chapter says its papers were not read (here or in @sec-response) and attributes the index b = P^-1 G a "there" to them. Secondary FULL TEXT support: Kempthorne & Nordskog (1959), p.11: "As shown by Smith and Hazel, the equations determining the b's are Pb = Ga" (P phenotypic, G genotypic covariance matrices, a the economic weights). Hazel's own text could not be read (PMC page-scan only, no text via the PMC tool, PDF endpoint behind a bot check).

### 04c-B7 -- Information for the owner (not a defect of 04c): kempthorne1959 is now readable, and the matrix form matches
04c:1399-1402 and 02b:1050-1069 say the paper was not read and that the matrix form of the restricted index is "the book's own". An open copy (https://gwern.net/doc/genetics/selection/artificial/index-selection/1959-kempthorne.pdf, a JSTOR scan; third-party host, no login) gives FULL TEXT: problem statement (p.12: maximise progress in H = sum a_i G_i with "no change in r quantities V_i", i.e. Cov(I, V_i) = 0) and the solution (p.14):
b = [I - P^-1 G C (C' G P^-1 G C)^-1 C' G] P^-1 G a, with C the m x r matrix of restriction coefficients; "We verify that the conditions C'Gb = 0 ... are satisfied" (p.14-15); the unrestricted index is b = P^-1 G a. Setting Q = C_KN and C_book = Sigma_G Q, the book's @eq-response-restricted b = Sigma_P^-1[Sigma_G a - C (C' Sigma_P^-1 C)^-1 C' Sigma_P^-1 Sigma_G a] is algebraically identical to it. The Lagrange derivation is on p.13-14. So the statements in 04c and 02b ("a paper that chapter did not read", "not verified") are conservative and true as written; nothing in 04c is false. If the owner wants to upgrade them it is a 02b decision (02b:1050-1069, 1218); 04c:1399-1402 would follow. The poultry example (p.12: keep mean egg size constant while maximising an index) is the source of the "restriction on one trait" setting. The change in G_i per index change on p.15 is consistent with 04c:1397 (G b / sqrt(b' P b)).

### 04c-B8 -- MISSING SOURCE (minor) -- 04c:328
"linkage and the Bulmer effect of @sec-limits still operate" names the Bulmer effect with no citation. bulmer1971 is already in references.bib (Am Nat 105:201-211, DOI 10.1086/282718, resolves on Crossref; entry correct) and is cited for it in 02b:426 and 11b:150. Propose adding [@bulmer1971] (or a pointer to @sec-response).

### 04c-B9 -- MISSING SOURCE (minor) -- 04c:867-869
"This is why hybrid seed is remade from the two inbred parents every season and why a maize F2 crop yields visibly less than the F1 it was saved from." A qualitative agronomic claim with no citation. The nearest support is the halving result of 04c:801-805 [@falconer1996] (itself B4) and hallauer2010 (B5, unread). No source found and read for the yield-loss statement itself. Either cite the two above or mark it as the chapter's own reading.

### 04c-B10 -- Entry incomplete -- gorjanc2022
The @misc entry has no URL or location, so a reader cannot find the course material. The text attributions to the course were all checked and are faithful (FULL TEXT, local Rmd): "did not match perfectly" (04c:965) is the sentence in Week_4_A_Selection_single_trait.Rmd:241 ("The expected and observed change in mean genetic value due to selection did not match perfectly, but the difference isn't too large"); the vignette list (04c:98-101: simulating DNA, simulating traits, DNA lottery, single- and multi-trait selection, plant breeding programme) matches Weeks 2-5; "the course has no hybrid programme" holds (no "hybrid", "heterotic" or "testcross" in any Rmd; Week 5 C is the wheat programme after Gaynor et al. 2017); `addTraitA` is the course's trait (Week_2_C); Week 3 crosses founders from `runMacs` (outbred) and examines full sibs within a cross (Week_3_A:93, 264). Suggest adding `url` of the course page: https://vet.ed.ac.uk/roslin/research/divisions/quantitative-biology/highlander-lab/teaching/alphasimr-mooc (found by search, opened as a catalogue hit only, not read) and the access date.

### 04c-B11 -- Optional addition -- AlphaSimR citation
`citation("AlphaSimR")` (v2.1.0 installed) lists, besides Gaynor et al. 2021, Bancic, Greenspoon, Gaynor & Gorjanc (2025), "Plant breeding simulations with AlphaSimR", Crop Science 65, e21312, DOI 10.1002/csc2.21312 (Crossref confirms authors and journal; Crossref issued date shows online Aug 2024). A plant-programme chapter could cite it next to gaynor2021 (04c:65). Not an error; the title and content were not read.

## Attributions verified FULL TEXT with no finding

- caballero2002 (04c:27, 1489): partition of total gene diversity into three components GD_WI, GD_BI, GD_BS, with F_ST and GD_T (local PDF p.3: "...into three components"; the worked example gives GD_T = 0.6744, GD_WI = 0.2944, GD_BI = 0.2521, GD_BS = 0.1279).
- mackay2020 (04c:428): "Evidence for directional dominance is easy to find; it is the presence of inbreeding depression" (PDF p.3 = journal p.28).
- michel2019 (04c:1421): title and abstract: simultaneous genomic selection for grain yield, protein content and dough rheological (protein quality) traits in 480 wheat lines. The chapter's description holds. "Standing plant example" is a judgement.
- meuwissen2020 (04c:1404-1405): GOC maximises c'g under a constraint K = c'Gc on group coancestry (local PDF p.6, "maximize ... with constraints"). The 02b statement that restricting group coancestry while maximising gain is its lineage holds; the primary OCS source is Meuwissen (1997, J Anim Sci 75:934-940), which 02b already names as unread.
- chen2009 (04c:155): the AlphaSimR help for `runMacs` says "Uses the MaCS software ... (Chen et al. 2009)". ABSTRACT level only for the paper itself.
- gaynor2021 (04c:65): PubMed abstract describes an R package for stochastic simulation of plant and animal breeding programmes. ABSTRACT level.
- AlphaSimR parameter claims (04c:420-423): `meanDD`/`varDD` are "mean/variance dominance degree" in the SimParam help of the installed version 2.1.0. The chapter checks eq-alphasimr-gv in code.

## Counts

14 citation keys checked. FULL TEXT attributions: gorjanc2022, mackay2020, michel2019, meuwissen2020, caballero2002, kempthorne1959 (via a third-party scan) = 6 keys. ABSTRACT or package-help level only: gaynor2021, chen2009 = 2. TOC/metadata only, content unread: falconer1996 (TOC of the 4th edition found), hallauer2010, sprague1942, comstock1949 (title only, as the chapter says), smith1936, hazel1943 = 6 (UNVERIFIED as to content; secondary support for Smith-Hazel from K&N p.11). Cross-reference attributions checked against 00 and 05b: 2 WRONG (B1, B2). Metadata errors: 0.
