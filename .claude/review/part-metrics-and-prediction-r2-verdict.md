# Part verdict, round 2: "Metrics and prediction" (05, 06, 07, 08, 08b)

VERDICT: APPROVED

Read: `part-metrics-and-prediction-r2.md` (C1 to C13), `part-metrics-and-prediction-r2-response.md` (C1, C2, C4 fixed), and the current text of 08, 08b, 05b, with 05, 06, 07, 90 at the lines cited. The book was not edited. The only thing written besides this file is a scratch script outside the repository.

## Previous IDs

- part-metrics-C1 -- CLOSED. The H finding. Checked in the current text, not in the response table.
  - A grep of 08-pipeline-stages.qmd for `N_e`, `N_{e` and `Ne` finds plain `$N_e$` only at 886-888. These are the added sentence, where it is the rate-based $1/(2\Delta F)$ on purpose. Every other use is $N_{e,\text{par}}$: lines 34, 38, 872 (caption), 885, 1031, 1041 (table label), 1056, 1068. The code-column mentions of `Ne` (901, 904, 961, 1057-1059) are column names, not the symbol.
  - The added sentence says the ledger `Ne` is read as a count of parental contributions and not the rate-based $N_e = 1/(2\Delta F)$ of @eq-era-rate. It also says the managed-arm figures below are not a rate-based $N_e$ under active management. It is correct against each of the four anchors.
    - 07:1141: "Do not report a rate-based $N_e$ under active management."
    - 90:77: $N_{e,\text{par}}$ and $N_e$ are separate rows.
    - 05:221: `@eq-era-rate` exists and reads $N_e = 1/(2\Delta F)$.
    - 06:229-234: the rate between generations is separated from the static descriptor.
  - The `Ne` values in `book/data/pipeline_loss_ledger.csv` are non-integer (22.80 and 27.34 for seed 1, constant across the three stages of an arm). That fits an $(\sum k)^2/\sum k^2$ count and does not fit a rate-based $N_e$. It is consistent with the reading; it does not prove it (see C14).
  - The symbol now means one quantity per use, and the quantity has one symbol.
- part-metrics-C2 -- CLOSED. Checked against the source, and also run (scratch script, seed 1, 25+25 lines, 2000 markers, 625 hybrids, 250 candidates).
  - `stage1_build()` returns `fL = fL`, which is `NULL` when none is passed (R/10_stage1.R:79).
  - `ctx[["fL"]]` of `simulate_data()` is `molecular_coancestry(L/2)`, an L x L matrix (R/00_data.R:143). The run printed `dim fL 50 50`.
  - Line ids are global (`a_ids = 1..nA`, `b_ids = nA + 1..nA + nB`, R/00_data.R:124-126), so the claim "indexed by the same line ids as `ped$a` and `ped$b`" holds. The candidate set used all 50 lines (`max line in cand 50`).
  - The text says the line route and `sel_de_fast()` need `fL` and cannot run without it. Without `fL`, `fast_theta()` fails with "requires numeric/complex matrix/vector arguments". With `fL = ctx[["fL"]]` passed, `build_ctx_from_stage1()`, `fast_ctx()`, `fast_theta()` and `sel_de_fast()` all ran, with `n_lines` = 50.
  - Caveat inside the claim, not a failure. `build_ctx_from_stage1()` sets `n_lines = max(ped$a, ped$b)` (R/11_stage2.R:29). If a candidate set omits the highest-numbered line, `n_lines` falls below `nrow(fL)`. 08b's chapter run uses all 50 lines, so the statement holds for what the chapter builds. I did not test the other case.
  - The chunk is unchanged, as the response says.
- part-metrics-C4 -- CLOSED. `{#sec-heterosis-s1-panel}` is at 05b:1166, and it is the only occurrence of that id in `book/*.qmd`. The only `@sec-heterosis-s1-panel` use is 08:288, which resolves. No other chapter cites the heading by its title.
- part-metrics-C3, C5, C6, C7, C8, C9, C10, C11, C12, C13 -- OPEN, non-blocking, owned (see below).

## Disqualifying failures

None. No H finding is open.

Basis for the criteria, given the three fixes above:
- Criterion 1: the ledger's `Ne` is now named for the quantity it is, and the added sentence is true.
- Criterion 2: the 08b hand-off now carries the assumption that the line route needs `fL`.
- Criterion 5: no symbol is used for two quantities in 08. The remaining pointer inconsistencies (C9) concern which chapter names a symbol. No number or definition differs.

## Judgement of the remaining findings

Owed to another file with an owner. None changes a number of the part, and none makes a statement of the part false today.
- C5 (09:25-27 promises what 08b disclaims). Re-read: 09 still says @sec-genomic-prediction shows "what accuracy to expect". 08b hands over one trait and says its CV0 is not a forecast. This breaks 09's promise, not 08b's text. It blocks 09's close (H-class there), not this part. Owner 09.
- C6 (rows and notes in 90). Owner 90. This includes the `n_per` row.
- C7 (three Technow numbers in 04e, unverified). Owner 04e. 08b quotes only the abstract-level range, so it is not exposed. A decisive attribution is not in the part's text.
- C13 (genpred regeneration targets not in `CLAUDE.md` / 92). Owners: 92, and the user for `CLAUDE.md`.
- C11 (four versus three validation items, 07:33 and 11:90-93). Owner 07, decided at 11's review.

Non-blocking, on chapters of the part.
- C3 (unmarked forward dependencies in 05, 06, 08). Real but not an error. I re-read 05:1596-1602 and 05:2107-2112 against 11b:690-698 and 838-844, and they are true today. The exposure is to a future edit of 11b, because the reader cannot tell a result they have from one they will get. Owners 05, 06, 08. It is the one clarity failure of each of those chapters. It does not accumulate to three on any of them, because C8 (the one-use "benchmark scale" in 08), C10 and C12 are counted as observations (each use carries its numbers or its definition beside it).
- C9 (who names $F^{\text{btw}}_{ST}$). Confirmed: 05:2064 attributes the symbol to @sec-subdivided, 02:464 attributes it to @sec-stages, and 08 defines it. This is a wrong internal pointer. The definition and the numbers are the same everywhere. Owners 05, 02, 08.
- C8, C10, C12. Low. Naming of scale, traps cited by words, and a ledger alias stated in words but not in the symbol table. Owners 07, 08, 08b; 05, 05b, 11, 90, 92; and 08.

## New observation

- part-metrics-C14 (L) 08-pipeline-stages.qmd:886 and 90-notation.qmd:77. The `Ne` column comes from an external, non-regenerable study, and the file does not record its definition. 08 declares the reading with "read as this quantity", which is enough for 08. 90 records the "by inference only" identification for `alleles` (90:99), not for `Ne`. Owner 90. The 08b-M and 90 owed rows already cover this file.

## What was verified

- Plain $N_e$ in 08: grep of the whole chapter; five edits present at 885-888, 1031, 1041, 1056, 1068.
- Anchors for the added sentence: 07:1141, 90:77, 05:221 (`@eq-era-rate`), 06:227-236.
- `fL` pass-through and `NULL` default: R/10_stage1.R:79; R/00_data.R:124-143.
- Run of the scratch script `/private/tmp/claude-501/s/400852665412/scratchpad/c2.R` (package loaded from the working tree, no tracked file changed). Output: `fL null: TRUE`; with `fL` passed, `fast_theta(1:30)` = 0.69907 and `sel_de_fast()` returned a selection; without `fL`, `fast_theta()` errors.
- Id of C4: unique, resolves, no title-citation remains.
- C5 and C9 re-read in the current text of 09 and 02/05.

## Not verified

- Render: the freeze entries and `docs/` of 05b, 08 and 08b will re-execute at the render batch. That batch (plus `make_downloads.R`, `devtools::install()` before the render, and the sweep of duplicate files) is pending for the part as a whole. I did not render, and I make no statement about the rendered pages.
- That the external study's `Ne` is in fact $(\sum k)^2/\sum k^2$. The data are consistent with it and the text declares it a reading, but the study is not in the repository.
- C2 with a candidate set that omits the highest-numbered line (`n_lines` below `nrow(fL)`). Not run, and not what 08b builds.
- C7: the Technow numbers in 04e against the paper. Not checked, and not decisive for this part.

IDs still to fix: part-metrics-C3 (05, 06, 08), C5 (09), C6 (90), C7 (04e), C8 (07, 08, 08b), C9 (05, 02, 08), C10 (05, 05b, 11, 90, 92), C11 (07 / 11), C12 (08), C13 (92, user for CLAUDE.md), C14 (90). None blocks this part.

APPROVED
