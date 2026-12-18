# Part metrics-and-prediction, round 2 -- response (part-close fix)

Prose only; no number, data frame name or chunk code changed; no render, no commit.

| ID | Status | File:line | Old | New |
|---|---|---|---|---|
| part-metrics-C1 | fixed | 08-pipeline-stages.qmd:885-888 | "... the `Ne` column of the ledger of @sec-stages-ledger, read as this quantity)." | "... read as this quantity: a count of parental contributions, not the rate-based $N_e = 1/(2\Delta F)$ of @eq-era-rate, so the managed-arm figures reported below are not a rate-based $N_e$ under active management)." |
| part-metrics-C1 | fixed | 08-pipeline-stages.qmd:1031 | "merit, $N_e$ and marker alleles retained" | "merit, $N_{e,\text{par}}$ and marker alleles retained" |
| part-metrics-C1 | fixed | 08-pipeline-stages.qmd:1041 (table row label, `ep` data frame `Outcome`) | `` "`Ne` (set unrecorded)" `` | `` "`Ne` ($N_{e,\\text{par}}$, set unrecorded)" `` (the `Outcome` column values; `endp`, `names(ep)` and all numbers untouched) |
| part-metrics-C1 | fixed | 08-pipeline-stages.qmd:1056 | "$N_e$ differs by" | "$N_{e,\text{par}}$ differs by" |
| part-metrics-C1 | fixed | 08-pipeline-stages.qmd:1068 | "For $N_e$ and for alleles retained" | "For $N_{e,\text{par}}$ and for alleles retained" |
| part-metrics-C2 | fixed | 08b-genomic-prediction.qmd:1459 | "... $\theta_A$, $\theta_B$, $\theta_{AB}$ are not available. The predictor ..." | same, plus: "For the same reason the `fL` field of the object built here is `NULL`, and the line route and `sel_de_fast()` of @sec-choosing, which need it, cannot run on it; a reader who holds the line-level coancestry (an $L \times L$ matrix indexed by the same line ids as `ped$a` and `ped$b`, here `ctx[["fL"]]`) supplies it by adding `fL = ctx[["fL"]]` to the `stage1_build()` call below." The chunk itself is unchanged. |
| part-metrics-C4 | fixed | 05b-heterosis-dominance.qmd:1166 | `## Reading the S1 panel` | `## Reading the S1 panel {#sec-heterosis-s1-panel}` (id absent elsewhere in `book/*.qmd`, checked by grep) |
| part-metrics-C4 | fixed | 08-pipeline-stages.qmd:288 | `(@sec-heterosis, "Reading the S1 panel": half of it` | `(@sec-heterosis-s1-panel: half of it` |

Notes. The `ctx[["fL"]]` of 08b is `molecular_coancestry(L / 2)` of `simulate_data()` (R/00_data.R:143), an L x L matrix over all lines, so it is indexed by the line ids that `stage1_build()` keeps; the statement was checked in the source, not by a run. The `fL` pass-through in `stage1_build()` is R/10_stage1.R:79. The edit to 05b adds an anchor, so the 05b freeze and 08/08b freeze entries will re-execute at the next render; the `make_downloads.R` regeneration was not run (no render requested).
