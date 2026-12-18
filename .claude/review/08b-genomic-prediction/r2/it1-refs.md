# 08b-genomic-prediction -- reference check, round 2, iteration 1

Chapter: book/08b-genomic-prediction.qmd. Bib: book/references.bib. Date of check: 2026-12-15.
Places looked: local reference/ (5 PDFs, none cited by 08b), Crossref (all DOIs), PubMed/PMC (efetch XML), PLOS
printable PDF (Daetwyler), installed bWGR 2.2.18 in R, web search/fetch. PMC pages, OUP, Europe PMC REST and
ResearchGate blocked or errored for Technow 2014 (no full text reachable).

## Keys and metadata
- 10 keys cited in 08b, all resolve in references.bib: henderson1975, technow2014, burgueno2012, habier2007,
  daetwyler2008, meuwissen2001, delcampos2013, xavier2019bwgr, gianola2009, habier2011.
- All 10 DOIs resolve (Crossref) to the right paper; first author, year, journal, volume and pages match the bib.
  No retraction or correction (no update-to / is-corrected-by) in Crossref.
- Round-1 finding B1 (bWGR author "Craig") is FIXED: bib now has Xavier, Muir, Rainey, year 2020 (vol 36(6)).
  Only cosmetic: the key says "2019" (online date 2019-10-24); harmless.
- comstock1949 is NOT cited in 08b (it is cited in 00-hybrid-programme.qmd:260). Nothing UNCITED to report for this
  chapter; every key used in 08b is in the bib.
- Round-1 findings B2 (Burgueno "named the schemes"), B4 (BayesCpi source) and B3 (Daetwyler Eq. 1 hedge) were
  addressed in the text; status below.

## Findings

### 08b-B1 -- line 478-484 -- burgueno2012 / technow2014 -- OK (ABSTRACT for Burgueno; round-1 B2 resolved)
- Text: partition by parents seen is @technow2014's (T2/T1/T0); CV2/CV1/CV0 labels borrowed from the G x E
  literature, "@burgueno2012 define CV1 and CV2 for untested genotypes and for genotypes tested in some environments
  but not others".
- Evidence: Crossref abstract of Burgueno et al. 2012 (doi 10.2135/cropsci2011.06.0299): "(CV1) predicting the
  performance of untested genotypes ('newly' developed lines), and (CV2) predicting the performance of genotypes
  that have been evaluated in some environments but not in others." Matches. ABSTRACT level (full text not
  reachable). The statement "the meaning here is therefore this book's, not theirs" is correct. The abstract
  has no CV0, which the chapter does not claim for Burgueno.
- Technow T2/T1/T0 labels: PMC abstract confirms the ordering (accuracy highest if both parents are in the
  training set, lowest if none). The labels "T2, T1, T0" themselves: round 1 read them in the PMC full text; this
  round the full text was not reachable, so they rest on round-1 evidence. NOT VERIFIED again this round.

### 08b-B2 -- line 1198-1199 -- technow2014 -- NOT VERIFIED (specific numbers)
- Text: "grain-yield accuracies of 0.91, 0.85 and 0.77 for T2, T1 and T0 [@technow2014]" (relayed from 04e:1048,
  which is where the numbers first appear).
- Evidence: abstract only (PMID 24850820): "cross-validation prediction accuracy ranged from 0.75 to 0.92 for
  grain yield ... highest, if both parents were parents of other hybrids in the training set, and lowest, if none".
  0.91 and 0.77 fall inside 0.75-0.92 and the ordering is right, but the three values, and the "300 training
  hybrids" of 04e, need a table (full text). Not reachable: PMC (bot check), Europe PMC REST (HTTP 500), OUP (403),
  ResearchGate (403), TUM mediaTUM (access denied), efetch returns the front matter only (publisher restricts
  XML). A numeric result needs FULL TEXT, so it stays NOT VERIFIED. Which method (GBLUP vs BayesB) and which
  scenario the three numbers belong to is also unconfirmed; the chapter should say so if the table gives several.
  Action for the author: check the table in the Genetics PDF (doi 10.1534/genetics.114.165860).

### 08b-B3 -- line 579-587 -- daetwyler2008 -- VERIFIED (round-1 B3 resolved), one wording nit
- FULL TEXT (PLOS printable PDF, p. 2; Eq. (1) read from the image e020): 
  r_{g,ghat} = sqrt( lambda h2_o / (lambda h2_o + 1) ), with lambda = n_P/n_G ("substituting l = nP/nG gives"),
  and the sentence "accuracy is seen to be a function of the product of the observed heritability h2_o and the
  ratio of the number of phenotypes recorded to the number of loci involved, l." Substituting lambda = n/M_e gives
  the chapter's r = sqrt(n h2 / (n h2 + M_e)): algebraically identical. So "it is the paper's Eq. 1" is
  TRUE (in the lambda form); the chapter's own hedge "were not seen in the printed equation" can now be removed
  and replaced by "Eq. 1, with lambda = n/M_e".
- Nit: the chapter says "the paper writes n_G for the number of independent chromosome segments". The paper
  defines n_G as "the number of potential loci" (Methods, p. 2) and only says in the Discussion "One could apply
  our formulae by interpreting n_G as the number of independent chromosome segments (i.e. haplotype blocks)".
  Say "n_G for the number of loci, which the Discussion reinterprets as independent segments". M_e itself is
  the later notation of Daetwyler et al. (2010, Genetics 185:1021) and is not in the 2008 paper (that paper not
  read this round).
- Other: the paper is about disease-risk (liability) with Eq. 1 for continuous traits and Eq. 6 for dichotomous
  ones; fine for the use made here (assumes independent loci, additive, which the simulation satisfies).

### 08b-B4 -- line 1097-1105 -- habier2011 / xavier2019bwgr -- WRONG (imprecise: "keeps BayesB's spike-and-slab prior")
- Text: "BayesC pi [@habier2011] keeps BayesB's spike-and-slab prior but treats pi as unknown and estimates it from
  the data".
- FULL TEXT (PMC3144464, Methods): BayesCpi is defined with "a single effect variance that is common to all SNPs
  ... instead of locus-specific variances" ("In BayesC pi, the priors of all SNP effects have a common variance,
  which has a scaled inverse chi-square prior"). BayesB uses locus-specific variances (the chapter's own formula
  at line ~700 writes N(0, sigma2_k)). So BayesCpi keeps the point mass at zero but NOT BayesB's slab. Also true
  and supported: "treat the prior probability pi that a SNP has zero effect as unknown" (abstract).
- Suggested fix: "BayesC pi [@habier2011] keeps the point mass at zero but gives every marker one common
  variance, and treats pi as unknown and estimates it".
- Round-1 B4 (BayesCpi source) is resolved: the habier2011 citation is now present and supports "pi unknown".
- bWGR sentence (line 1100-1103): "lists Metropolis-Hastings among the samplers ... without saying which parameter"
  is a modest claim, consistent with round 1 (publisher page text, FULL TEXT): "Metropolis-Hasting for BayesCpi
  and BayesDpi". Not re-read this round.
- Software facts, checked on installed bWGR 2.2.18: args(BayesB) = (y, X, it=1500, bi=500, pi=0.95, df=5, R2=0.5);
  BayesCpi and BayesA have no `pi` argument. Matches the text (lines 716-717, 1099). Note: the chapter lists the
  BayesB arguments "y, X, it, bi, pi, df, R2": correct for this version.

### 08b-B5 -- line 219-221 -- henderson1975 -- UNVERIFIED, and an in-text hedge leaks into the prose
- Text: "(@henderson1975 is this book's reference for best linear unbiased prediction, BLUP; that the joint-density
  derivation is in that paper was not verified)". This is a reviewer's note inside reader-facing prose; the
  disclaimer is honest but should be moved out of the book (or the claim made verifiable).
- Evidence: metadata correct (Biometrics 31(2):423-447, 1975; Crossref lists page 423, no abstract). The paper is
  about BLUP under a selection model; JSTOR full text not reachable and not in PMC. The joint-density derivation of
  the mixed model equations is Henderson's earlier work (1950, 1963, 1973 are the usual attributions; I did not
  verify any). I found one verified alternative that states the derivation as a review: Robinson (1991), "That BLUP
  is a good thing: the estimation of random effects", Statistical Science 6(1):15-32,
  doi 10.1214/ss/1177011926 (Crossref resolves; content NOT read). Suggest either citing Robinson 1991 for the
  derivation and keeping henderson1975 only for "BLUP", or reading Henderson 1975 and confirming.

### 08b-B6 -- line 552-554 -- habier2007 -- OK at ABSTRACT level
- Text: "show that the accuracy of marker-based predictions can come from relationships among individuals captured
  by the markers, as well as from marker effects estimated in their own right."
- PubMed abstract (PMID 18073436, doi 10.1534/genetics.107.081190): "markers can capture genetic relationships
  among genotyped animals, thereby affecting accuracies of GEBVs"; "accuracies ... are nonzero even without LD";
  "The accuracy of GEBVs can result entirely from genetic relationships captured by markers". Supports the
  sentence. Full text (PMC2219482) not retrievable through efetch (front matter only). The inference "so CV rows
  differ in relationship available" is the chapter's own, not attributed.

### 08b-B7 -- line 663 -- meuwissen2001, delcampos2013 -- OK (general) with one uncited oversimplification
- "The Bayesian alphabet [@meuwissen2001; @delcampos2013] relaxes that one assumption": metadata right; Meuwissen
  2001 introduced BayesA/BayesB, de los Campos 2013 is the standard review. ABSTRACT only (not re-read in full).
- Line 668-669 (uncited): "Both [BayesA, BayesB] reduce to GBLUP's ridge-regression solution as a special case".
  Only true in a limit (BayesA with nu -> infinity gives the normal ridge prior; BayesB with pi = 0 and
  nu -> infinity). Not stated in the cited sources as read. Suggest "in the limit nu -> infinity (and pi = 0)" or
  drop. Low priority, UNVERIFIED.

### 08b-B8 -- line 848-849 -- gianola2009 -- OK (round 1, FULL TEXT)
- FULL TEXT (PMC2746159, section "A critique"): the prior variance is not updated far from the prior however many
  markers or individuals ("irrespective of whether data on millions of markers or of individuals become
  available" for nu = 5). Supports "central objection". Not re-read this round. The chapter's phrase "learning
  about the genetic architecture" is not in quotation marks in this version, so the round-1 quotation nit is gone.

### 08b-B9 -- line 715 -- xavier2019bwgr -- OK
- bWGR is listed with BayesA/BayesB functions (round 1, publisher page; this round, the installed package
  confirms the function signatures). Metadata correct after the author fix.

## Unsupported / uncited claims
- No uncited quantitative or historical claim found in prose (numbers are the chapter's own R output or relayed
  from technow2014, see B2). Lines 668-669 (ridge as a special case) noted in B7.
- Literature numbers outside the cited sources: none. VanRaden's G is attributed in 01-coancestry.qmd:100
  (@vanraden2008), not in 08b; acceptable.

## Summary of evidence levels
Citations checked: 10 keys (13 citation instances).
- FULL TEXT: 2 (daetwyler2008 Eq. 1, habier2011 common-variance statement) plus gianola2009 and xavier2019bwgr
  confirmed in round 1 (not re-read).
- ABSTRACT: 4 (burgueno2012, habier2007, meuwissen2001/delcampos2013 by general attribution, technow2014 ordering).
- NOT VERIFIED: 2 (henderson1975 derivation; technow2014 numbers 0.91/0.85/0.77).
- Metadata (Crossref): 10 of 10 DOIs correct, 0 errors. Findings: 1 WRONG (B4 imprecise description),
  2 NOT VERIFIED (B2, B5), 1 nit (B3), 1 minor uncited claim (B7).
