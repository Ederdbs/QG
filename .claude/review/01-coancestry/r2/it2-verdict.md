# 01-coancestry -- round 2, iteration 2 -- verdict

Text judged: `book/01-coancestry.qmd` (746 lines, uncommitted, md5 7ebee09b6d1e99ebccc6dbab8a28501a; not rendered, so the freeze is stale by design until part close).
Also judged, as dependants of the changed text: `book/index.qmd:28-34`, `book/00-hybrid-programme.qmd:13` (one word), the roxygen/comments of `R/00_data.R:89-96`, `R/01_metrics.R:1-6,199-207`, `R/11_stage2.R:148-153`, `tests/testthat/test-metrics.R:27-53`, `book/scripts/make_downloads.R` and the header of `book/downloads/01-coancestry.R`.
Inputs: it1-verdict, it1-response (writer and programmer), THREAD.md (read only). 11c-D16 (index list item 7) is under user arbitration and was not judged; the other index and 00 changes belong to their own reviews.
Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch01/it2` (`01.Rmd`/`01.md` knit, `pstar.R`, `tshift.R`, `labs.R`).

```
VERDICT: APPROVED
```

## PREVIOUS IDS

- 01-D1 -- CLOSED -- heading, opening (01:17-29), the sample centring declared the book's construction (01:100-104), new @eq-g-subset-drift (01:190-214) asserted in the chunk on 200 subsets, callout rewritten (01:270-287: drift lens, convention not incapacity), Meuwissen's drift/VanRaden sentence and Gomez-Romano's "keep the gene frequency unchanged" reported (01:664-665, 01:677-678), tbl-matrix-roles caption and `Use` column changed, index:28-34 reworded. The four-point scope of the it1 ruling is now what the text says. Propagation still open outside 01: `08b:272` ("the reason G cannot measure diversity", owner 08b, Owed) and THREAD.md:174/:181 (owner orchestrator).
- 01-D2 -- CLOSED -- the p. 12 "in practice ... non-positive definite / inverse may not exist" is reported (01:564-568); rank(f) <= L by @eq-era-rank, f singular on the book data, and the rank(G) = rank(f) - 1 measurement is sent to @tbl-era-centering-vs-structure, which asserts it on the same `simulate_data(book_cfg)` (05:6, 05:1885).
- 01-D3 -- CLOSED -- 01:681-689 states that theta_S fixes the unweighted panel mean, not F_hom (1/(p0 q0) weights), not F_drift, nothing off the panel; the managed-panel restriction is quoted. Programmer propagation done (R/01_metrics.R roxygen, R/11_stage2.R comment and printed line). Wording residue -> new 01-M19.
- 01-D4 -- CLOSED -- (a) realised value "a property of the pools actually drawn", only the expectation free of F_BN (01:477-487); (b) "in expectation ... in a single draw the two changes need not cancel" (01:493-495); (c) single draw cannot separate flat from trend, replicate means and expectation carry it (01:496-499), matching 03:245, 03:313-324; (d) H_o named in prose and caption, H_o = GD_T + GD_BS cited to @sec-hp-popgen (00:541).
- 01-D5 -- CLOSED -- p. 291 for the definition, "if" (sufficient), necessity inference removed (01:291-326); checked against the local PDF.
- 01-D6 -- CLOSED -- markers = loci carrying d_k declared as its own assumption, outside A5, with its two uses named (01:53-58, 01:447-449).
- 01-M1 -- CLOSED -- pointers attributed to their locations (01:8-15, all resolve: eq-x-freq at 00:30 in A5, eq-hybrid-dosage at 00:107 in sec-hp-cycle, eq-f-molecular at 00:560 in sec-hp-ibd); F_i credited to @sec-hp-inbreeding, the chunk "repeats the check".
- 01-M2 -- CLOSED -- p_k = p_{0,k} = `ctx[["p0"]]` stated (01:88-91) and asserted; Meuwissen's p_{0,k} related to the frozen base (01:586-588); the 0.5 of @eq-g05 is the p_{b,k} of @eq-hp-ibs-ibd (01:612-617); p_b = p* between pools stated as expectation and checked by the new chunk (01:502-534).
- 01-M3 -- CLOSED -- "a mean, not a lower bound" with min f inline (01:432-433); vacuous clause removed; the G_0.5 sentence now rests on the base floor (01:623-626).
- 01-M4 -- CLOSED -- "the constant ... is one half"; 1'G_0.5 1 = (2N^2/m) sum (2p_k - 1)^2 with its vanishing condition (01:612-622).
- 01-M5 -- CLOSED -- realised subset sum has its own closed form; the `E100_exact` comment moved (01:239-240); "cannot fall below 0.5"; "every entry ... is positive".
- 01-M6 -- CLOSED -- independence withdrawn, shared authorship stated (verified: Woolliams on both PDFs' author lines; Villanueva and Fernandez on gomezromano2016 PDF and toro2014 bib entry), "proportional" reconciled for f - J/2, both `GVR0.5` (p. 3) and `G0.5` named.
- 01-M7 -- CLOSED -- no `R/` function reads `ctx[["G"]]` (grep: only `build_ctx` stores it); 08b:80, 03:497, 05:1878 read it as stated; `gst()` added; `p0`/`maf_pop` readers correct against R/01_metrics.R:62-65, 76-79, 190-193, 230-231, 296-302.
- 01-M8 -- CLOSED -- bound N^2 eps sum|G| (2.4e-6 at book N), residue 4.2e-11, a 1e-6 centring shift asserted to fail; prose and test match.
- 01-M9 -- CLOSED -- marker counts inline (771, 611), selection on the same hybrids declared, per-marker bounds 0.58/0.745 correct, no claim for an independent panel.
- 01-M10 -- CLOSED -- r, r'; O(N^2 m); 1_N 1_m' and J = 1_N 1_N'; M^L_{ak}.
- 01-M11 -- CLOSED -- N_s interval to @sec-hp-drift (00:832-838) and @sec-ns; F_hom/F_drift to @sec-hp-inbreeding (00:682-693); "measured in @sec-genomic-era".
- 01-M12 -- CLOSED -- d_k pointed to @sec-hp-cycle.
- 01-M13 -- CLOSED -- "in state" at 01:9 and 00:13.
- 01-M14 -- CLOSED -- "Its signature:" before `args()`; G asserted against @eq-vanraden-g.
- 01-M15 -- CLOSED -- "GBLUP of additive effects; it does not represent the dominance of @sec-heterosis".
- 01-M16 -- CLOSED -- Meuwissen's IBD result and setting (GOC, 20 generations, target rate) quoted; magnitudes not transferred.
- 01-M17 -- CLOSED -- the C&T p. 292 relation, the credit to @caballero2000 and "not without problems" given (01:326-339), verified in the PDF.
- 01-M18 -- CLOSED (contest accepted) -- the script header now carries "It also calls 'knitr': install.packages(c('knitr'))" (`book/downloads/01-coancestry.R:11`), so the requirement is declared in the artefact the user runs. The footer wording is left for the next full regeneration because editing it changes every chapter's md5 and forces re-execution of the MaCS chapters, whose founders are not reproducible (CLAUDE.md); that cost is real and the defect's consequence is already removed. Recorded, not a condition.
- 01-R6 -- CLOSED -- remains dismissed (it1 ruling); the programmer's "contested" records non-action consistent with the dismissal.
- 01-B4 -- CLOSED as a failure; residual moved to NOT VERIFIED, non-decisive (see there). The centring is no longer attributed to VanRaden, and the abstract sentence the text now cites was verified.

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- **01-M19** `01:681-684`, with propagation to `R/01_metrics.R:203-204` (owner programmer). "A constraint on theta_S ... fixes m^{-1} sum_k (p_{S,k}^2 + q_{S,k}^2), that is GD_S of @eq-hp-gd, the unweighted mean ... of the expected heterozygosity". The apposition equates the formula with GD_S; the formula is theta_S = 1 - GD_S, the expected homozygosity. The roxygen repeats it: "fixes `mean(p^2 + q^2)` ..., i.e. the unweighted `He`" (He = 1 - mean(p^2 + q^2), as `he_nei()` at R/01_metrics.R:76-79 computes). Read as "fixes X, i.e. fixes GD_S" the statement is true, since fixing one fixes the other, and @eq-hp-gd plus 01:11 define GD_S = 1 - theta_S, so no number or conclusion is wrong; read as an identity it is false. Recorded as a clarity defect, not a criterion-1 failure.

One non-disqualifying observation open: below the accumulation threshold.

## WHAT WAS VERIFIED

- **Whole chapter, executed.** `knitr::knit` of a scratch copy of the current qmd with the book's `_common.R` (installed `hybdiv` 0.1.0): every `stopifnot` passes, including the three new ones (G = @eq-vanraden-g on p0, @eq-g-subset-drift on 200 subsets with the derived tolerance, the 1e-6 shift failing the sum bound) and the p* chunk (`identical(L_re, L_b)` TRUE). Outputs: sum_G -4.179e-11, Ns_on_G -9.349e15, min_G -0.1389; N_s 0.7442 / 0.6943 / 0.7445; MC 75.7129 vs 75.5192, s.e. 0.1065; f 0.6448 / 0.8318 / 0.8192 / 0.6717; floor 0.6719, MAF classes 0.5271 / 0.8710 on 771 / 611 markers; 0.3617 three ways; G_0.5 0.579-1.327; inline: f_AB 0.6383 vs floor at p* 0.6384, -0.04 s.e.; 50 lines vs 625 hybrids; tol_sum_G 2.4e-6; shift 1e-6.
- **@eq-g-subset-drift, by hand.** (Z'1_S)_k = sum_{i in S}(M_ik - 2p_k) = 2n(p_{S,k} - p_k); ||Z'1_S||^2 / (2 sum pq) / (2n^2) = sum (p_S - p)^2 / sum pq. Correct. With sum c = 1 the same algebra gives (1/2) c'Gc = sum (p_c - p0)^2 / sum p0 q0, so the callout's "constraining (1/2)c'Gc constrains drift" holds.
- **1'G_0.5 1** = 4 N^2 floor - 2 N^2 = (2N^2/m) sum (2p - 1)^2, since 2(p^2+q^2) - 1 = (2p-1)^2 (by hand; 268605 both ways in it1).
- **p_b = p* check, replicated** (`pstar.R`, seeds 1-20, book scale): `identical()` holds on 20/20; z mean -0.19, s.d. 1.23, max |z| 3.32 (seed 10); s.e. ~0.0030; the same s.e. puts f_AB at -10.4 to -11.8 s.e. from the panel floor on every seed, so the check discriminates between the two floors.
- **Test bound** (`tshift.R`, test `ctx` N = 144, m = 800): residue -3.2e-12, bound 1.27e-8, threshold shift 2.25e-7; a 5e-7 shift fails, as the test comment says. `devtools::test(filter = "metrics")`: all expectations pass, including the new subset-drift test.
- **Cross-references.** All 40 `@sec/@eq/@tbl` labels of the chapter resolve (`labs.R`). Content checked at the targets: 00:30 (A5), 00:107, 00:541, 00:546-640, 00:643-693, 00:832-838; 03:245-246, 03:313-324; 05:1842-1936 (@eq-era-rank, the rank table on `simulate_data(book_cfg)` asserting rkG == rkf - 1); 05b:186-200 (@eq-het-value), 05b:267, 05b:602.
- **Sources, local PDFs (pdftotext per page).**
  - Gomez-Romano et al. 2016: allelic-similarity formula on p. 3; "in practice ... non-positive definite", "may not exist", "natural", "range from -1 to x", "within the valid range", "Intuitively ... keep the gene frequency unchanged", "uniqueness of the population" all on p. 12. The writer's page correction stands; it1's "p. 13" was mine and wrong.
  - Meuwissen et al. 2020: abstract (molecular kinship classified homozygosity-based; the three quoted sentences verbatim); `GVR0.5` "proportional to homozygosity and molecular coancestry (Toro et al., 2014)" p. 3; "pressure to move allele-frequencies toward 0.5" and cov < 0 with Supplementary Information 1 in Materials and Methods; 20 generations of selection; author list includes Woolliams.
  - Caballero & Toro 2002 p. 292: "if" (sufficient), 1 - f_m = (1 - sum p_k^2)(1 - f), credit to Caballero and Toro 2000, "not without problems".
  - VanRaden 2008 abstract (PubMed efetch, PMID 18946147): "Estimation of genomic inbreeding coefficients required accurate estimates of allele frequencies in the base population." Matches 01:102-104.
- **Package claims.** `ctx[["G"]]` stored only by `build_ctx` (R/00_data.R:140), read by no `R/` function; `p0 = p_pop`, `maf_pop = pmin(p_pop, 1 - p_pop)` (R/00_data.R:178-179); F_hom/F_drift formulas at R/01_metrics.R:230-231; `gst()` uses the complement. Roxygen of `vanraden_G()`, header of R/01_metrics.R and the R/11_stage2.R message read and consistent with the chapter (except 01-M19).
- **index.qmd:28-34** read: "a choice of what the diversity budget measures", zero and divergent over the population, drift from the candidate set on a subset, not a coancestry. Consistent with 01; closes 01-C9.
- **Remaining wording sites** (grep "cannot measure diversity", "moves with the set"): only `08b:272` and THREAD.md:174/:181.

## NOT VERIFIED

- 01:100 "the form of VanRaden's first parametrisation [@vanraden2008]". Full text still unavailable (publisher 403, Elsevier API 400, no PMC). Now non-decisive: the centring on which the chapter's argument rests is declared the book's construction, the abstract sentence cited beside it was verified, and no conclusion depends on whether the paper numbers this form first. The full text would settle the label.
- @falconer1996 ch. 14 content (01-B5), Malecot gloss (01-B6), Lindgren 1997, Eding & Meuwissen 2001 (abstract level, as declared), Nejati-Javaremi 1997 (via Gomez-Romano, as declared), Toro et al. 2014 (via Meuwissen and its bib author line only): all non-decisive, unchanged from it1.
- Rendered HTML/Typst of 01 not produced (render deferred to part close); `devtools::test()` was run for the metrics filter only.

## OPEN IDS BY OWNER

- **Writer, `book/01-coancestry.qmd`:** 01-M19 (non-disqualifying, 01:681-684).
- **Programmer:** 01-M19 propagation, roxygen of `freq_metrics()` (R/01_metrics.R:203-204), then `devtools::document()`. 01-M18 footer wording at the next full regeneration (recorded, not open against 01).
- **Owed to later chapters:** 08b `08b:272` (01-D1 propagation, now contradicts 01); 05b `05b:35` (01-C5); 07 `07:88-89` (01-C10); 90 (p_{b,k}/q_{b,k} rows, `90:725` IBS wording).
- **Orchestrator:** THREAD.md:174 and :181 still record "cannot measure diversity" and "the reference moves with the set"; the 01 entry must follow the fixed text (the `Establishes` bullet on the limit at THREAD "pins the homozygosity lens only" likewise).
- **User arbitration:** none for 01. 11c-D16 (index list item 7) not judged here.
