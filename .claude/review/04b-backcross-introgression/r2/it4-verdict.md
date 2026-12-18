# 04b-backcross-introgression -- round 2, iteration 4, verdict

Chapter: `book/04b-backcross-introgression.qmd` (1585 lines, uncommitted, not re-rendered). Scope: the diff since my it3 approval (editor.md form pass and editor-response.md E1-E8), taken as the difference between the it3 knit copy (`v5/ch.Rmd`, 1579 lines) and the current file, plus whatever depends on it. No new audit, refcheck or continuity report was supplied; the it1-refs report stands for criterion 7 (no citation text changed). Scratch: `/private/tmp/claude-501/-Users-ederdbs-Documents-SB-quanti-gen/0bf55c9d-254f-4dee-a05e-40260f907d07/scratchpad/ch04b/v6/`. `run_mabc.R` not run. R never run with `book/` as working directory.

VERDICT: APPROVED

## PREVIOUS IDS (re-review only)

- 04b-M18 -- OPEN (non-disqualifying, unchanged) -- 04b:775-777 sentence "the one `rec_drag` fails slowly" untouched in this pass; circumscribed by the paragraph that follows. Alone it does not reject.
- R6 -- OPEN for the programmer (unchanged) -- `git ls-files` still lists 288 tracked ` N` duplicates; 04b has 13 of them (9 `.claude/review/04b-backcross-introgression/* 2.md`, `book/_freeze/04b-backcross-introgression/execute-results/typ 2.json`, `figure-html/fig-bc-f2-1 2.png`, `figure-typst/fig-bc-flow-1 2.svg`, `docs/04b-backcross-introgression_files/figure-html/fig-bc-f2-1 2.png`). Removal needs state-changing git in the render batch. Not a content failure.
- 04b-D1 to D6, M1 to M17 -- stay CLOSED as in it3; nothing they rest on changed (no number, equation, assumption or citation was touched).

## DISQUALIFYING FAILURES

None.

## NON-DISQUALIFYING OBSERVATIONS

- **04b-M19** 04b:49 (`cap_pol`) -- the clause added to the caption of fig-bc-policies says "the image labels the x axis 'balanced schedule': balanced = uniform". In `mabc_policies.png` only the left panel's x axis reads "Plants per generation (balanced schedule)"; the right panel's reads "Plants per generation". The clause is true of the left panel and the equivalence is right, but "the x axis" overstates it. Minor. Also minor: the header of `tbl-bc-traj` is now "drag (cM)" while its caption defines the column as "drag:"; the meaning is unambiguous.

Accumulation: two non-disqualifying observations (M18, M19); below the threshold of three.

## WHAT WAS VERIFIED

- Fresh knit of the current file (`v6/ch.Rmd` = copy of the file as of this review, installed `hybdiv`, `book/data` and `book/figs` symlinked, `knitr::knit`, 104 s): no error; every `stopifnot` of the chapter passes (including the interval-overlap assertion for the (rec_drag, 400, s = 0) cell and the tbl-bc-s0-index / tbl-bc-alpha guards).
- No number changed: `diff v5/ch.md v6/ch.md` (rendered output of it3 against now). Every table body is identical cell for cell (tbl-bc-ibd 0.982 ... 0.961; tbl-bc-s0 0.532 / 0.782 / 0.822 with limits 0.576 / 0.817 / 0.855; tbl-bc-index, tbl-bc-pergene 0.987 / 1.000 and 0.500 / 0.847; tbl-bc-s0-index 0.867 / 0.880 / 0.937 / 0.940, rec_bg 0.737 / 0.887 / 0.953 / 0.997; tbl-bc-recheck; tbl-bc-traj; the 70/45 cM drag comparison). The only differences are the header strings, captions, alt texts, the moved chunk, and the prose pointers listed below. The 0.047 and 0.117 now typed-out-by-inline-code in the "second qualification" equal 2D(1-D)(1-s) and 2D(1-D) for D = 1/16, s = 0.60 (0.0469, 0.1172), and are the same objects `exp_s`, `exp_0` quoted earlier in the section.
- Renamed headers against the prose that defines them: every caption that defines a column was updated with its header (tbl-bc-s0 "P(IBD) lo, P(IBD) hi: Clopper-Pearson 95% interval of P(IBD)"; tbl-bc-index "P(both) lo: its Clopper-Pearson 95% lower bound"; tbl-bc-recheck "[P(both) lo, P(both) hi]"; tbl-bc-pergene "P, pooled drag" / "P, per-gene drag" defined in the caption, with `check.names = FALSE` so the headers print as written; tbl-bc-s0-index and tbl-bc-pergene "N (plants/gen)" against "N plants per generation"; tbl-bc-ibd "IBD, N = 20 ..." against a caption that says "Mean IBD ... N plants per generation"). The callout "Select on the interval" says the lower bound is "tabulated in @tbl-bc-index": header "P(both) lo" agrees. No prose sentence refers to the old header strings (grep for "lo", "hi", "pooled", "per gene", "drag cM", "N = 20": none outside code).
- Cross-references: the targets exist (`sec-bc-index`, `sec-bc-criteria`, `sec-bc-assumptions` heading "Assumptions, and what is not modelled" for the flow-diagram note "(see Assumptions)", `sec-ocs` in 09-optimal-contributions.qmd:1, `sec-combinatorial` in 10-combinatorial-selection.qmd:1, `eq-bc-psame`, `tbl-bc-traj`, `tbl-bc-s0`, `tbl-bc-sizing-live`, `tbl-bc-foreground`, `tbl-bc-fixation`, `tbl-bc-conversion-cost`). "@tbl-bc-s0 is rec_drag only" is the table the preceding paragraph discusses (04b:480-486); "the proportions lost at 40 and 60 plants quoted for four genes in this section" points to 04b:341-344 in the same section; "see the second qualification of this section" is the "Second, D = ..." paragraph of "Where this connects". No claim was altered by the substitution of a positional pointer.
- Caption clauses on the static PNGs against the images (read both): `mabc_sizing.png` shows the red group as "BCnF2 selfing: 3 homozygotes", the groups as "1 gene(s)" to "4 gene(s)", counts 5/125/23/11, 11/251/99/23, 23/503/401/49, 47/1006/1610/99; the clause "red group labelled 'BCnF2 selfing' (here n = 3, BC3F2) and the groups '1 gene(s)' to '4 gene(s)' (k = 1 to 4)" is true. `mabc_policies.png`: left panel y "Total linkage drag in BC3 (cM)", right "P( drag <= ceiling )", legend bg / rec12 / rec_bg / rec_drag, solid 1 gene, dashed 3 genes, dotted line at 0.95: the caption and the new alt-text sentence (one gene solid, three genes dashed, four policies) are true; the x-axis clause is imprecise, see M19.
- fig-alt of fig-bc-index and fig-bc-alloc against their chunk code: panels k = 3 and 4, red = script (background-priority) and green = drag, `arrows` for the Clopper-Pearson bounds, dotted line at 0.95; panels k = 1 and 3 genes, faint `adjustcolor(., 0.35)` points per schedule, four bin-mean lines, dotted line at 0.95. The alt says bins "below 150 ... above 500"; the code's `cut` closes bins on the right (150 falls in the first bin), a boundary nuance with no consequence.
- Chunk swap (E1): fig-bc-sizing now sits between tbl-bc-fixation and fig-bc-f2; chunk text identical (label, fig-cap, fig-alt, include_graphics); the knit shows the sizing figure before f2, and the text cites @fig-bc-sizing (04b:1001) before @fig-bc-f2 (04b:1010). The prose between them has no positional pointer to either figure.
- Callout split (E4): "Select on the interval, not the point estimate" (callout-warning) and "Never type a number into the prose" (callout-important); body text identical to the it3 paragraphs apart from removal of the bold lead-ins; the first callout's numbers (320 and 400 plants) come from the same inline code.
- Callout type of "If the alleles come from different donors": important -> warning, no text change.
- Cached data and figures byte-identical: md5 of `book/data/mabc_{allocation,allocation_recheck,analytical_sizing,bcnf2,index_comparison,uniform}.csv` and `book/figs/mabc_{policies,sizing}.png` equal the it3 record (`md5-before.txt`, `md5_before.txt`, 8 of 8); `git status` shows no modification under `book/data` or `book/figs`.
- Downloads: a fresh `knitr::purl` of the current chapter has every line present in `book/downloads/04b-backcross-introgression.R` except the five prelude and footer lines the downloads script adds; the download contains the moved chunk order, "136000" and the split callout titles.
- "136 000" -> "136000": same convention as 1000, 4000, 777000 in the chapter; no value changed.

## NOT VERIFIED

- Rendered HTML and Typst, `_freeze/` and `docs/` consistency: the chapter has not been rendered; `book/_freeze/04b-backcross-introgression/` is stale and `docs/04b-backcross-introgression.html` is modified (origin not examined). Render batch, not this verdict. The editor's report states the scratch HTML and Typst renders succeeded and that `@` cross-references in `tbl-cap:` render; I did not repeat the Quarto render, only the knitr execution.
- `devtools::test(filter = "mabc")`: not rerun (no change to `R/`, `tests/` or `inst/scripts/`); rely on the it2 run (PASS 55, FAIL 0). Non-decisive.
- Citation attributions (Haldane, Hospital 2001, Falque 2009, Holding 2008, Lu 2002): as in it1/it2/it3 from the it1-refs report; no citation text changed; non-decisive and hedged by the chapter.
- Editor finding 04b-E7 (symbols n_rep, z, p-hat, theta_S, GD_S, "SA3, SA4, SA7" and "A1-A8" codes absent from 90-notation): belongs to chapter 90, not re-examined; not a content failure of this chapter.

## OWNERS

- 04b (writer): nothing disqualifying; M18 and M19 are wording residues at the author's discretion.
- Programmer: R6 (`git rm` of the tracked ` N` duplicates, 04b among them), re-execution, full render and post-render sweep at part close.
- Chapter 90 owner: editor E7 (notation entries).
- Needs the user's permission: nothing.
