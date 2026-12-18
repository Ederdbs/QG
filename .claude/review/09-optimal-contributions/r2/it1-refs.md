# 09-optimal-contributions -- reference check, ROUND 2, iteration 1

Chapter: book/09-optimal-contributions.qmd (current text, ~770 lines; round 1 checked a 393-line version). Bib: book/references.bib.
Read-only on the book. Scratch files in the session scratchpad only.

## Where I looked
1. Local: reference/papers/ (Gomez-Romano 2016 PDF, Meuwissen 2020 PDF; pdftotext -layout).
2. PubMed/PMC: Gorjanc 2018 full text (PMC6096640), Meuwissen 1997 record (PMID 9110204, abstract only; no PMC).
3. Web: Crossref (DOIs of all five journal items), gwern.net copy of Kempthorne & Nordskog (JSTOR scan, pdftotext), Boyd & Vandenberghe from web.stanford.edu/~boyd/cvxbook (full PDF), OUP page for Meuwissen 1997 (abstract only).

## Keys cited in the chapter (non-@sec/@fig/@tbl/@eq)
kempthorne1959 (l.127), gomezromano2016 (l.165, l.651), meuwissen2020 (l.177), meuwissen1997 (l.177), gorjanc2018 (l.199), boyd2004 (l.256). All six resolve in references.bib. All @sec-/@fig-/@tbl-/@eq- targets (38 distinct) resolve to a label somewhere in book/*.qmd.

## Metadata (Crossref / PubMed, DOI resolved) -- all OK
- kempthorne1959: Kempthorne & Nordskog, Biometrics 15(1):10-19, 1959, 10.2307/2527598. OK (end page 19 seen in the scan).
- gomezromano2016: Gomez-Romano, Villanueva, Fernandez, Woolliams, Pong-Wong, Genet Sel Evol 48:2, 2016, 10.1186/s12711-015-0172-y. OK. No update-to/retraction in Crossref.
- meuwissen2020: Meuwissen, Sonesson, Gebregiwergis, Woolliams, Front Genet 11:880, 2020, 10.3389/fgene.2020.00880. OK.
- meuwissen1997: Meuwissen, J Anim Sci 75(4):934-940, 1997, 10.2527/1997.754934x. OK (PubMed pages 934-40).
- gorjanc2018: Gorjanc, Gaynor, Hickey, Theor Appl Genet 131(9):1953-1966, 2018, 10.1007/s00122-018-3125-3. OK; the `pages` field that round 1 found missing is now present.
- boyd2004: Boyd & Vandenberghe, Convex Optimization, Cambridge University Press, 2004 (Crossref 10.1017/CBO9780511804441, 8 Mar 2004). OK. Optional: add the DOI.
No retraction or corrigendum found for any of them.

## Round-1 items: status now
- 09-B1 (factor of two): CLOSED. Chapter l.651-690 rewritten and now matches the source (see below, FULL TEXT).
- 09-B2 ("bias arises because" stronger than source): CLOSED. l.678-680 now says "that is the authors' suggestion, not a derivation".
- 09-B3, B4: remain OK (faithful).
- 09-B5 (callout without source / gorjanc2018 unread): CLOSED. The callout (l.189-205) was rewritten: gorjanc2018 is "cited here for the name only ... nothing in this chapter rests on its content". I have now read the full text; it supports the name (see 09-B9).
- 09-B6: not a citation issue; unchanged.
- Round-1 NOT VERIFIED "Kempthorne closed form": now read, see 09-B10. "Meuwissen 1997 and Gorjanc content": Gorjanc now verified at full text; Meuwissen 1997 still abstract only (09-B8).

## Findings (continue round-1 numbering)

### 09-B7  qmd:165-166 (gomezromano2016)  LOW  wording, [FULL TEXT]
"@gomezromano2016 write the general optimal-contribution problem ... (their eq. 1a-1d), as minimise c'fc subject to c's = 0.5, c'd = 0.5, c_i >= 0."
Equations match p.3: "Minimise c'Gc (1a), subject to c's = 0.5 (1b), c'd = 0.5 (1c), c_i >= 0 (1d)", G coancestry matrix, "Note that this differs from the formulations of Meuwissen [1], Grundy et al. [2] ... who used the numerator relationship matrix A which is twice G (i.e., G = 1/2 A)". The paper introduces it as "When the main breeding objective is to minimise the loss of genetic diversity ... the OC problem can be formulated as" (Optimisation problem 1); problem 2 (eq. 2) adds regional constraints. So it is the minimum-coancestry OC problem, not "the general" one (the gain-maximising form is the one the chapter then credits to Meuwissen). Suggest "the minimum-coancestry optimal-contribution problem". Also: in the paper c_i lies in [0, 0.5] (each sex half of the gene pool); the chapter's later c_i in {0, 1/n} is its own restriction, as it says.

### 09-B8  qmd:176-179 (meuwissen2020, meuwissen1997)  OK / UNVERIFIED (1997 at full text)
"The form that maximises gain subject to a bound on c'fc is the one @sec-response reports from the Methods of @meuwissen2020 (@meuwissen1997 reported through it and not read for this book), up to the constant 1/2 in their group coancestry."
- Meuwissen 2020, FULL TEXT (Methods, "Optimum Contribution Selection", p.6): "the rate of inbreeding is constrained by constraining the increase of the group coancestry of the selected parents, G = 1/2 c'Gc"; "maximize g = c'g^ by varying c, with constraints: K = 1/2 c'Gc; sum over males c_j = 1/2; sum over females c_j = 1/2". Faithful, including the 1/2. Introduction p.2 credits Meuwissen (1997) and Woolliams et al. (2015) with OC selection that "maximizes the genetic gain made for a given rate of inbreeding".
- Meuwissen 1997, ABSTRACT only (PubMed 9110204): "maximizes the genetic level of selected animals while constraining their average coancestry to a predefined value". Consistent with the chapter's use. The formula itself is not in the abstract and the full text (OUP/JAS) is not reachable here: UNVERIFIED at full text. The chapter already discloses that it was not read and rests nothing on it.
- The matching 02b statement (02b-response.qmd l.1031-1040) says the same; consistent.

### 09-B9  qmd:197-204 (gorjanc2018)  OK, [FULL TEXT]
"the problem named optimal cross selection in the title of @gorjanc2018, cited here for the name only". Title and authors correct. Full text (PMC6096640): "The optimal cross selection is a combination of optimal contribution selection and cross allocation", constraints listed as loss of diversity, number of parents, min/max crosses per parent; crosses between male and female pools of one outbred population-improvement component; implemented in AlphaMate. So the name does denote contribution-to-crosses assignment, as the callout says. The chapter's characterisation "within-pool crosses that make the next generation of lines" is the chapter's own gloss; the paper's crosses are among parents of a (non-heterotic) population-improvement population with male/female pools, not "within-pool" in the heterotic-pool sense of this book. Minor: could say "within-population". The callout makes no other claim.

### 09-B10  qmd:127-131 (kempthorne1959)  OK, [FULL TEXT]
"pose, for selection indices, the problem of maximising progress in an aggregate genotype subject to no expected change in specified linear functions of the genetic values". Scan, "The Mathematical Solution", p.12: "We shall suppose that the breeder wishes to maximize progress in H given by H = a1G1 + ... + amGm, but he wishes no change in r (< m) quantities V_i = sum_j c_ij G_j". Faithful. ("expected" is the chapter's reading: restriction enforced as zero covariance of the index with V_i.) The chapter says their solution was not read; I have now read it: p.14 index "b = [I - P^-1 G C (C'GP^-1GC)^-1 C'G] P^-1 G a", with the check "C'Gb = 0". Closed form confirmed; the chapter makes no claim that needs it. The 1959 text also notes the restricted index relative to the unrestricted b = P^-1 G a ("multiply this unrestricted index by a matrix"), so the "zero to rounding" numerical check at l.142-156 is the paper's own identity C'Gb = 0, not a new result.

### 09-B11  qmd:651-690 (gomezromano2016, Fig. 1, Fig. 2, discussion)  OK, [FULL TEXT]
Checked against the PDF, page numbers by the journal's "Page n of 17" header:
- Eq. E(Delta f_{t+1}) = (c_t' G_x,t c_t - f_t)/(1 - f_t), "G_x the coancestry matrix of the candidates for the region in question and f_t the average coancestry in the candidates' generation ... f_t and G_x were computed from marker genotypes" (p.7). Matches l.655-663.
- "CHR_ove ... whole genome except chromosome 1 ... restriction of 0.1 %, three population sizes" (Fig. 1 caption, p.7); N = 20, 100, 200. Matches.
- p.7: "the expected rate always met the requirement ... the realised value was always higher than the restriction (... restriction was set at 0.1 %, but the realised rate across generations was approximately 1.4, 0.3 and 0.2 % for N = 20, 100 and 200) ... differences between expected and realised ... tended to increase when N decreased". Matches the chapter's Fig. 1 bullet.
- p.8: Fig. 2, three sets of parents, 1000 offspring generations from the same contributions, N = 20, CHR_ove, restriction 0.1 %; "the realised average coancestry ... always higher than the expected value ... approximately double the intended rate". Matches the chapter's Fig. 2 bullet, including "(at N = 20)", which is in the caption.
- p.11 (Discussion): "the expected value predicted with the equation was consistently biased downward and the magnitude of this bias depended on the population size (the smaller is N, the greater is the bias) suggests that some additional terms are arising from the Mendelian inheritance variance"; equation "derived based on the infinitesimal model and assuming that the coancestry matrix is calculated using pedigree information". Matches l.675-680 (quote "was consistently biased downward" is verbatim).
- Chapter's derived arithmetic "about 14, 3 and 2" = 1.4/0.1, 0.3/0.1, 0.2/0.1 against the 0.1 % restriction: correct, and honestly labelled as ratios against the restriction, not a bias factor. Consistent with 07-choosing-metrics.qmd l.1226-1230.
- l.688-690 "Whether the same bias holds for the whole-genome c'fc ... is not shown by that paper": correct; the paper's G_x is regional and its fm_ove-chr is the rest of the genome.
- l.700ff "direction of the bias is that c'fc underestimates the realised coancestry": supported by p.11 ("biased downward").

### 09-B12  qmd:253-257 (boyd2004)  OK, [FULL TEXT]
"By Lagrangian duality for a convex programme (linear objective, f positive semi-definite, Slater's condition holding when a feasible c has c'fc < theta_max; @boyd2004, section 5.2.3)". Section 5.2.3 is "Strong duality and Slater's constraint qualification" (PDF text, pp.226-227): Slater: strictly feasible x for the inequality constraints; refined form (5.27): affine inequalities need not be strict. Here the box and sum constraints are affine and only c'fc <= theta_max is non-affine, so "a feasible c with c'fc < theta_max" is exactly the refined condition. Section number and statement correct. Strong duality gives min over lambda >= 0 of g(lambda) = V(lambda) + lambda theta_max equal to the optimum, as the chapter says. (The PSD claim for f is the book's identity f = tcrossprod(cbind(X, 1-X))/m, not a citation.)

### 09-B13  qmd:186-187  LOW  MISSING SOURCE (practice claim)
"It is not arbitrary: a commercial hybrid programme plants a whole plot of a hybrid or does not plant it." A claim about practice with no source. It is an operational justification, plausible, and the chapter's own restriction is explicit. If kept as a factual claim, either cite a hybrid-programme source (the book's 11-plant-literature chapter may hold one) or phrase it as the book's modelling choice. I did not search for a source: not worth a citation, LOW.

### 09-B14  bib hygiene  LOW
boyd2004: no DOI/ISBN; add `doi = {10.1017/CBO9780511804441}`. Not required.

## NOT VERIFIED
- Meuwissen (1997) full text: only the abstract was reached (PubMed, OUP page). The constraint formula and the claim that the contributions solution is given there are not checked. The chapter states it was not read and rests nothing on it.
- Cross-chapter: I did not re-read @sec-response (02b) beyond l.1025-1045, so "four differences" (l.132-135) and the Kempthorne/Meuwissen "reports" in 02b are not checked here.
- Quarto render/PDF not inspected (outside a reference check).
- Uncited bib entries: not in scope (chapter mode).

## Counts
Citation keys checked: 6 (kempthorne1959, gomezromano2016, meuwissen2020, meuwissen1997, gorjanc2018, boyd2004); metadata checked for all 6 (Crossref/PubMed). Attributing statements: 8. FULL TEXT: 7 (Kempthorne, Gomez-Romano x3 groups, Meuwissen 2020, Gorjanc, Boyd). ABSTRACT only: 1 (Meuwissen 1997, UNVERIFIED at full text). UNVERIFIED: 1 (plus none newly raised). New findings: 09-B7 (wording), B9 (minor gloss), B13 (unsourced practice claim), B14 (optional DOI); no WRONG items.
