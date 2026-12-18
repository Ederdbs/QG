# STATUS, round 2 (full pass with nature-reviewer and academic-paper-reviewer added)

Branch `review-round2` (main checkout, uncommitted). Reports for this round live in `.claude/review/<ch>/r2/`.

| ch | status | iterations | commit | date |
|---|---|---|---|---|
| 00-hybrid-programme | APPROVED | 3 | - | 2026-11-26 |
| 01-coancestry | APPROVED | 3 | - | 2026-11-26 |
| 02-subdivided | APPROVED | 4 | - | 2026-11-26 |
| 02b-response | APPROVED | 5 | - | 2026-11-26 |
| 05b-heterosis-dominance | APPROVED | 4 | - | 2026-11-27 |
| 03-simulating-crosses | APPROVED | 4 | - | 2026-11-30 |
| 04-population-sizing | APPROVED | 4 | - | 2026-12-01 |
| 04b-backcross-introgression | APPROVED (open non-blocking 04b-M18, M19) | 4 | - | 2026-12-02 |
| 04c-alphasimr-pipeline | APPROVED (open non-blocking 04c-M13, M17) | 3 | - | 2026-12-03 |
| 05-genomic-era | APPROVED (it3 after form; render pending; Owed O1-O4, M10a->90/05b/02b, non-blocking M16, E1/E3 check at render) | 3 | - | 2026-12-04 |
| 06-metric-catalogue | APPROVED (it4 after form; render pending; non-blocking M18, E1->90, E6 make_downloads; Owed 07:995-999, 07:1024, 90 rows, alleles_retained test) | 4 | - | 2026-12-04 |
| 07-choosing-metrics | APPROVED (it5 after form; render pending; non-blocking M15; Owed M12->10, 10b-D6, 11:90-93, 09:749-752, 90/92 wording, 07-E1..E7 form items) | 5 | - | 2026-12-05 |
| 08-pipeline-stages | APPROVED (it3 after form; render pending; non-blocking M3, M22; NOT VERIFIED Schnell and Utz 1975; stale band pointers 05:2085, 05b, 11:709 fixed it3; Owed 12:611, 05b id for "Reading the S1 panel" (M14), 90 rows) | 3 | - | 2026-12-15 |
| 08b-genomic-prediction | APPROVED (it3 after form; render pending; non-blocking M33, M34=E1; NOT VERIFIED Technow, Henderson, Habier/bWGR, Typst widths E2; Owed 09:25-27, 90 rows, 92 genpred target; " 2" dups removed in book/ and docs/) | 3 | - | 2026-12-15 |
| 09-optimal-contributions | APPROVED (it3 after form; render pending; non-blocking M25 R-vs-Q and M12d CLAUDE.md to user, M29; NOT VERIFIED Typst eq-ocs-gap, N=10,000, Meuwissen 1997; fixed in 07:1230 and 02b:1194, 04c:2376; Owed 90 symbols, 05:2345, 02:1137, 08b-C31, 10) | 3 | - | 2026-12-15 |
| 10-combinatorial-selection | APPROVED (it3 content, it4 form; render pending; non-blocking M36, M37, editor E13-E15; NOT VERIFIED de_constraints.csv external, production half of search_benchmark.csv, DE above 600,000 evals, Haimes 1971; sel_de() comment+roxygen scoped (man/sel_de.Rd regenerated, install pending); Owed 05 w_cross, 07, 10b, 11b, 12, 90, 04d, 11:306, CLAUDE.md:109 to user; downloads regenerated for 10 and 10b) | 4 | - | 2026-12-15 |
| 10b-advanced-selection | APPROVED (it4 content after the 3-iteration cap, repair authorised by the user's "continue"; D19 closed by quant-advice on its own rules, no explicit user arbitration; it5 form; render pending; non-blocking M42, M43, editor E14-E19; NOT VERIFIED production dense sweeps, de_constraints.csv external, Fisher/Minoux/Duran/Nemhauser full text, HiGHS MIQP vendor statement, Typst/PDF; Owed 12:584-585, 07, 11b, 90, CLAUDE.md:313-320 and :109, example-list hazard 04f:238/913/1592 and 04g:108, typst-style.typ E18) | 4 | - | 2026-12-16 |
| 04e-mating-design | APPROVED (it2 content, it3-it4 form/diff checks; render pending; non-blocking M13 render batch, M43 delete or store the 'eleven further seeds' sentence at 04e:1915-1916; NOT VERIFIED Riedelsheimer full text, classical sources (Hallauer, Stuber-Cockerham, Sprague-Tatum, Hull, Griffing, Comstock-Robinson), sparsex cached numbers, regenerate.R mating_offsets end to end, Quarto/Typst render; code: design_circulant(span=), ref_fit_gca_blup, ref_design_components, mating_core_sweep.csv 16 circulant rows regenerated, new book/data/mating_offsets_seeds.csv untracked; Owed 90 (symbols, c two meanings), 91 (new oracles, span), 04f (sigma_g), 04g (default span at n=20, :600 wording), render batch (Typst widths E5/E7, ' 2' duplicates, Rplots.pdf)) | 4 | - | 2026-12-17 |
| 04f-sparse-testing | in progress | 0 | - | - |
| 04g-joint-allocation | pending | 0 | - | - |
| 11-plant-literature | pending | 0 | - | - |
| 04d-breeding-programme | pending | 0 | - | - |
| 11b-diversity-across-cycles | pending | 0 | - | - |
| 11c-limits | pending | 0 | - | - |
| 12-case-study | pending | 0 | - | - |
| 90-notation | pending | 0 | - | - |
| 91-package | pending | 0 | - | - |
| 92-verification | pending | 0 | - | - |
| 93-corpora | pending | 0 | - | - |
| part-introduction | APPROVED (open non-blocking introduction-M1, index:139; 11c-D16 still awaits arbitration) | 2 | - | 2026-11-26 |
| part-foundations | APPROVED (Owed, not blocking: foundations-C1 H 04c, C2 H 90, C3 M 03; open non-blocking foundations-M1 index:64-72) | 1 | - | 2026-11-27 |
| part-simulation | APPROVED (Owed, not blocking: 03-C2 H 08, 03-C3 H 12, 04c-C7 M 05, C10 M 04d/11c/index/CLAUDE.md; open non-blocking simulation-M1, M2, 04c-M13, M17, 04b-M18, M19) | 1 | - | 2026-12-04 |
| part-metrics-and-prediction | APPROVED (it1 part close; C1 H fixed in 08, C2 in 08b, C4 in 05b/08; Owed, not blocking: C3 05/06/08 unmarked forward pointers, C5 09:25-27, C6+C14 90, C7 04e Technow, C9 05/02/08 F_ST^btw pointer, C11 07/11, C13 92+CLAUDE.md; low C8, C10, C12; render pending for 05, 05b, 06, 07, 08, 08b, 11) | 1 | - | 2026-12-15 |
| part-optimisation | APPROVED (it1 part close; no finding in 09/10/10b blocks; H Owed outside the part: C1 90+91 "the floor on diversity" vs 10:264-288, C2 12:584-585 "gap large, keep going"; M for 10b to close before its render: C3 (one sentence: 09's 16-value lambda grid fails at 1%/8,000 it., 10b's 12-value grid is valid), C4 (one clause: same nominal budgets, NP 100 vs 10's 120, 3 seeds vs 10); Owed 90 (C6, C7), 07, 11b (C5), 08b/05/02/04d; low C9-C16; user: C8 R vs Q, six CLAUDE.md items; render pending for 09, 10, 10b, and the 05, 05b, 06, 07, 08, 08b, 11 batch, plus 02b and 04c one pointer each) | 1 | - | 2026-12-16 |
