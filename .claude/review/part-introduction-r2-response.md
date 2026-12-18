# Response to the part review, round 2: Introduction

All edits are in `book/index.qmd` only. `make_downloads.R` was re-run; `index` has no download script, so no download changed. Not rendered.

| ID | Status | Change |
|---|---|---|
| introduction-C1 (H) | fixed | Item 7 (`index:128-133`) now states the recycling rule under which the later-cycle reason holds: the parents of the selected hybrids found the next pools, as in `run_cycles()`. It also states what happens under testcross-merit recycling: no choice among the hybrids founds a later pool, and the budget bounds the diversity of the hybrid set alone (@sec-hp-cycle, i.e. 00:267-280). The trajectory check (@sec-cycles) is scoped to the first rule. The Robertson / five-draw clause (`index:136-139`, the text 11c-D16 is about) is unchanged word for word. |
| introduction-C2 (L) | fixed | Item 2 (`index:97-98`): "under drift alone in two closed pools of equal weight the first rises while the second falls". These are the conditions of 00:399-402 and 02:605-616. The phrase "an argument that does not cover selection" is kept. |
| introduction-C3 (L) | fixed | `index:37-41`: the "half a percent" figure, which the book computes nowhere, is removed. The sampling effect is now said to register as a loss in expectation, whose size depends on the panel. The text points to where the book measures it (@sec-hp-cycle, 20 of 625 hybrids, chunk `hp-subset-gd`). No new number was typed. |
| introduction-C4 (M) | not in scope | Owner 11, already Owed. Not edited. |
| introduction-C5 (L) | not in scope | Owners 08b, 11b, 12, already Owed. Not edited. |

## Overlap with 11c-D16 (user arbitration pending)

The C1 edit sits directly before the D16 text and does not change it. Before the edit, D16's location `index:131-134` held the end of item 7: "-- and then forecast with Robertson's formula, whose 15-cycle gain agrees with the five-draw mean at the tightest budget only, in sample and not along the trajectory (@sec-limits)". That text is unchanged and is now at `index:136-139`, because the C1 edit added five lines. The STATUS entry for D16 should be read with that line shift.

## Second fix (answering the round-2 verdict)

| ID | Status | Change |
|---|---|---|
| introduction-D1 (criteria 2, 5) | fixed | Item 7 (`index:128-142`). The parenthesis governed by "Under the first rule" now holds @sec-cycles alone. The clause "with @sec-programme pointing the same AlphaSimR primitives at an inbred-line programme, where the diversity cost of running faster is measured directly" is removed. After "(@sec-limits)." a new sentence says that @sec-programme is not a check of the claim. It gives the reasons from the source: no hybrids, no $\alpha$ budget, and parents recycled on their own phenotype or genomic prediction (04d:78, 04d:112, 04d:357, 04d:1015-1025). It says that the chapter measures the diversity cost of running faster as a stock (04d:10-13). It says that its results and those of the hybrid chapters do not transfer to each other (04d:1064-1065, @sec-programme-assumptions). The antecedent of "the same AlphaSimR primitives" is now explicit, "the AlphaSimR primitives of @sec-alphasimr" (04d:16-19), because `run_cycles()` (R/14_cycles.R) does not use AlphaSimR. The 11c-D16 text, "-- and then forecast with Robertson's formula, whose 15-cycle gain agrees with the five-draw mean at the tightest budget only, in sample and not along the trajectory (@sec-limits)", is unchanged word for word and now sits at `index:134-137`. `make_downloads.R` was re-run, and `index` has no download script. Not rendered. |
