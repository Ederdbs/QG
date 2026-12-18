# 04e-mating-design -- reference check, round 2, iteration 1

Chapter: `book/04e-mating-design.qmd` (1653 lines); bib: `book/references.bib`. Checked 2026-12-17. Read-only on the book.
Where I looked: local `reference/` (only five diversity PDFs and the sparsex scripts; no source of this chapter is there), Crossref
(all 51 records compared on author, year, title, volume, pages), PubMed abstracts and PMC full text (NCBI efetch / Europe PMC) for
PMC10397156, PMC6505161, PMC12170565, PMC5100843, PMC8128411, PMC8281958, PMC3583455, PMC5669627, PMC11341662, PMC6096640, and the PMC
page of Technow 2014 (PMC4125404, fetched with WebFetch). Springer pages (Riedelsheimer 2013) redirected to a login; the OUP/PMC scan of
Stuber & Cockerham 1966 returned HTML, not a PDF.

Check 2: all 51 citation keys of the chapter resolve in `references.bib` (R chunks and inline code stripped). None unresolved.
Check 5 for this chapter: the 45 entries of the `% Chapter 4e` bib block are all cited in the chapter; no 04e-only entry is uncited.
Metadata: 51/51 match Crossref on year, first author, title, volume, pages. The round-1 typo (`Fristche-Neto`) is fixed; volumes and pages
that round 1 listed as missing (04e-B12) are now present. No retraction or corrigendum found that touches a cited result.

## Round-1 findings: status in the current text

| Round 1 | Status now |
|---|---|
| B1 Fritsche-Neto typo | fixed in bib (author, vol 131, pp 1153--1162) |
| B2 Melchinger 2023, direction of c | fixed (04e:725-740); re-read at FULL TEXT, now faithful (see below) |
| B3 table row "c = 2 to 4" | fixed (04e:1240); the row now states what the paper reports |
| B4 Fritsche-Neto 2021 trait mix-up | fixed (04e:1203-1205: 85-95 ear height, 75-85 grain yield, 70-80 plant height); FULL TEXT confirms |
| B5 Chaingeni 2025 | fixed (04e:597-602: 8.2 % / 7.4 % for the 2-2-1 plan, 43.1 % / 28.5 % for the bundle); FULL TEXT confirms |
| B6 Comstock 1949 | fixed (title and existence only, 04e:226-228) |
| B7 Kinghorn 2011 | fixed (04e:1215-1219, conjecture assigned to the chapter) |
| B8 Massman 2012 | fixed (04e:1029-1031 states only what the abstract says: 479 single crosses, BLUP vs RR-BLUP) |
| B9 Stuber, Hallauer, Jenkins | wording now declares "checked here, not taken from that paper" (04e:276) and "not checked at page level"; sources still unread, see 04e-B9 below |
| B10 Comstock 1948 | declared unverified in the text (04e:224-226); still unread |
| B11 Technow 2019 | fixed (F1 vs F1:2 training sets, T3, constant residual variation); FULL TEXT confirms |

## Findings

### 04e-B1  `04e-mating-design.qmd:1489-1490`  (@weeks1964; @fernando1983)  -- WRONG
"The tools are seventy years old [@weeks1964; @fernando1983]". Crossref/PubMed dates: Weeks & Williams 1964 (Technometrics 6:319--324) is 62
years before 2026; Fernando, Gianola & Grossman 1983 (J Dairy Sci 66:1399--1402) is 43. Neither is seventy. Suggested: "six decades old
(@weeks1964) and four (@fernando1983)" or "over sixty years old". (Same pairing at 04e:414-416 "settled long ago" is fine.)

### 04e-B2  `04e:1493-1494`  -- MISSING SOURCE
"Tropical maize. Under-represented relative to its share of breeding effort". A quantitative-comparative claim with no citation; the two
papers cited next to it (@fritscheneto2021, @chaingeni2025) are cited as exceptions, not as evidence of the under-representation. I found no
primary source in this round that counts it. Either drop "relative to its share of breeding effort" or cite a count; I did not
find one, so none is proposed.

### 04e-B3  `04e:1403-1405`  (@riedelsheimer2013)  -- UNVERIFIED (overreach beyond the abstract)
Chapter: "selection gain levels off quickly with budget, so additional money is better spent on more populations than on deeper testing".
ABSTRACT (PubMed 23982591, doi:10.1007/s00122-013-2175-9): "With increasing budget, flexibility in resource allocation increases greatly
but selection gain leveled off quickly requiring balancing the number of populations with the budget spent for each population." The
abstract says "balance", not "more populations rather than deeper testing"; and the model is one cycle of genomic selection in a
biparental DH population (testcross grain yield), not a hybrid mating design. Full text not reachable (Springer login redirect). Soften to
"requires balancing the number of populations with the budget per population", or read the paper.

### 04e-B4  `04e:1049, 1186-1187, 1242`  (@technow2014)  -- minor imprecision; THREAD item closed
FULL TEXT (PMC4125404, Table 2, grain yield, N_H = 300): BayesB T2/T1/T0 = 0.91 (0.03) / 0.85 (0.02) / 0.77 (0.08); GBLUP 0.91 / 0.85 /
0.78 (0.08). Abstract range "0.75 to 0.92 for grain yield". So 0.91/0.85/0.77 and the gap 0.14 are right, and are the BayesB row; under
GBLUP T0 is 0.78 and the gap 0.13. The owed 08b-M32 / part-close C7 verification is therefore done: numbers correct. Add "(BayesB)" or
give both. In the same sentence @gonzalezdieguez2021 Table 5 (GCA:A) T2/T1/T0 = 0.92 (0.03) / 0.88 (0.02) / 0.80 (0.08): correct, gap 0.12 correct.

### 04e-B5  `04e:1050-1051`  (@kadam2016b)  -- minor imprecision
FULL TEXT (PMC5100843): "ranged from 0.28 to 0.77 for grain yield ... depending on the number of tested parents of the single cross and
genomic prediction method used", over all four methods and the CV scenarios (the abstract's range includes the novel-family scenario);
"Prediction accuracies were highest for T2, followed by T1F, T1M, and T0" is verbatim true. The chapter pairs the range with the ordering
as if the range were the T-hierarchy only. Say "range over models and scenarios".

### 04e-B6  `04e:578-580`  (@giraud2017; @lorenzi2024)  -- minor imprecision
"SCA is 20 to 30 % of the genetic variance". FULL TEXT giraud2017 (PMC5669627): "~20% for the different traits", and the denominator is the
within-population genetic variance (11.7 % to 17.4 % of hybrid genetic variance when population structure is ignored). lorenzi2024
(PMC11341662): "ranged from 0% (DMC) to 30% (MFU) for the G0S and from 0% (DMY) to 10% (DMC) for the G1". So 30 % is the maximum of one
trait in one cycle, and "20 to 30 %" is the chapter's reading of two papers with different denominators. Suggested: "about 20 % (@giraud2017)
and up to 30 % for some traits (@lorenzi2024)". The chapter's later sentence at 04e:1228-1230 ("up to 30 % ... up to 10 %") is exact.

### 04e-B7  `04e:1402-1404`  (@lorenz2013)  -- minor, conditions omitted
FULL TEXT (PMC3583455): "n = 500: r = 1 resource allocation strategy produced a model only 4% more accurate than a n = 125: r = 4 ...
(C = 0 ... RR-BLUP)"; "increasing r = 1 to r = 2 increased r_A by 0.09 for n = 100 (RR-BLUP, h2_plot = 0.20), by 0.09 for n = 200, and by 0.08
for n = 300". Both numbers are right but hold for RR-BLUP at that heritability, and the 0.09 for n of 100 to 200. The chapter gives them unconditionally.

### 04e-B8  `references.bib` kempthorne1961  -- NOT VERIFIED (pages)
`pages = {229}` (Crossref start page only; the paper, Biometrics 17(2), runs further). I did not confirm the end page. Cosmetic.

### 04e-B9  sources not reached at full text  -- NOT VERIFIED (declared in the chapter)
- @stuber1966 (04e:276): metadata correct; OUP/PMC scan not retrievable. The chapter says the equation "is checked here, not taken from that paper": consistent.
- @hallauer2010 (04e:507-508, "the modern treatment of tester choice"): book, no copy locally or online. Give chapter/pages if it is kept.
- @sprague1942 (04e:219, 336, 507), @hull1945 (04e:507), @griffing1956 (04e:221), @comstock1948 (04e:224, 701): metadata correct (Crossref); content not read, and the chapter says so. The Design II assignment to @comstock1948 (04e:224-226) stays unresolved.
- @comstock1949: existence and title only, as the chapter says.
- @jenkins1932 (04e:505): bib carries both authors now (Jenkins & Brunson); the text says only "compared methods for it", which the title supports.
- @weeks1964, @kempthorne1961, @fernando1983: topic matches the abstract/title; no equation or number is attributed.
- @endelman2014, @mi2014 "assume BLUP" (04e:1012-1014): the chapter says it did not check; abstract not re-read.

## Verified this round, no finding (evidence level)

FULL TEXT (sentence or table seen):
- @melchinger2023 (PMC10397156): DS1, N_TS = 96, H0: "r_a was maximum for c = 1, exceeding r_a values for c = 2 and c = 4 by ~ 1-3% and ~ 5-10%, respectively, with largest differences for high h2"; H1/H2 "always smallest for c = 1"; DS2 "essentially the same picture ... with some trends being amplified", "larger difference between c = 1 and c = 4 than for DS1", "0.50 and 0.65 ... 0.70 and 0.85", "r_a values of H1 hybrids hardly differed between c = 1, 2, 4"; abstract "depends on the size and resources". All of 04e:725-740 and the crosscheck row (04e:1240) are faithful.
- @chaingeni2025 (PMC12170565): 2-2-1 alone, "gain per dollar by 8.2%, ... cost of one unit of genetic gain by 7.4%" (Table 7); DH + 2-2-1 + selection intensity, 43.1 % and 28.5 % (Table 9, DH row 143.1 / 71.5); "cannot be extrapolated to other breeding programs"; deterministic model.
- @fritscheneto2021 (PMC8281958): "85-95, 70-80, and 75-85 ... for ear height, plant height, and GY"; "30%", "5% higher hybrids".
- @technow2019 (PMC6505161): "from 0.15 points for T3 hybrids to 0.06 points for T0 hybrids", divergent structure, constant residual variation; T3 = tested hybrids.
- @technow2014 Table 2; @gonzalezdieguez2021 Table 5; @kadam2016b; @lorenz2013; @giraud2017; @lorenzi2024; @gorjanc2018 ("With four cycles per year optimal cross selection had 15-78% higher genetic gain", PMC6096640; the abstract adds "long-term" and that 78 % is against a small number of parents, 15 % against a large one).
ABSTRACT (PubMed/Crossref): @lehermeier2017 ("0.14 genetic standard deviation" at 1 % selected per cross), @lian2015 ("-28 to -60%" bias, genomewide selection model; correlations 0.18-0.52 support "usable for ranking"), @massman2012 (479 single crosses, BLUP vs RR-BLUP), @technow2012 (population-specific and dominance marker effects), @guo2019 ("training set 2%-13%", clustering/network/mating-scheme designs beat random sampling, PEVmean and CDmean), @burdo2021 (48 %, 11 %, 56 %; the paper's group is "Iodent", the chapter's "Iowa Dent" is the same group by name), @riedelsheimer2013 (see B3).
Carried from round 1 (FULL TEXT there, not re-read now): @thomsen2026, @gonzalezdieguez2026, @allier2019, @kinghorn2011, @rincent2012, @atanda2021. Carried at ABSTRACT: @lorenzi2022, @seye2020, @fritscheneto2018, @bernardo1994, @bernardo1996, @smith1986, @jarquin2020, @atanda2022, @montesinoslopez2023, @longin2006b, @longin2006c, @longin2015, @marulanda2016, @mi2014, @endelman2014.

## Summary line
51 keys checked; metadata 51/51 against Crossref (clean). Attribution this round: FULL TEXT 11 keys (melchinger2023, chaingeni2025, fritscheneto2021, technow2019, technow2014, gonzalezdieguez2021, kadam2016b, lorenz2013, giraud2017, lorenzi2024, gorjanc2018); ABSTRACT 7 keys re-read (lehermeier2017, lian2015, massman2012, technow2012, guo2019, burdo2021, riedelsheimer2013); 6 more at FULL TEXT and 15 at ABSTRACT carried from round 1; NOT VERIFIED 8 (hallauer2010, stuber1966, sprague1942, hull1945, griffing1956 content, comstock1948, comstock1949 beyond title, jenkins1932/weeks1964 content). Findings: 1 WRONG (B1), 1 MISSING SOURCE (B2), 1 UNVERIFIED overreach (B3), 4 minor imprecisions (B4-B7), 1 cosmetic (B8), B9 list of unread sources. All round-1 WRONG items (B1-B5) are repaired.
