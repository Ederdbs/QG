# External advisory panel, round 2, iteration 1: 04b-backcross-introgression

Mode: `methodology-focus` (field_analyst, eic, methodology_reviewer) of the installed `academic-paper-reviewer` skill.
Material: `book/04b-backcross-introgression.qmd` (1215 lines). Concern ids: 04b-P1 ... 04b-P17.
Role separation here is one agent playing three seats in sequence. It is not independent review.

## Assessment boundary

This is a bounded review of one chapter of a scientific book, not a journal paper. Journal-fit, novelty and venue criteria are not applied as defects. The question asked is whether the chapter's methods support its claims, and whether the claims are stated at the scope the evidence reaches. `.claude/review/THREAD.md` was searched only as the record of what earlier chapters establish. No other file under `.claude/review/` was read. No external lookup was made.

Checks that did not run: the installed copy has no `shared/`, `scripts/` or sprint-contract files. So the contract-based, two-call Phase 1 and Phase 2 flow did not run. `check_phase_conformance.py`, `check_panel_synthesis.py`, the acronym check, the suggested-reference check, the reviewer claim check, the author letter and the panel-provenance artifact did not run. There are no dimension scores. The panel is review prose only, with no mechanical decision. The Devil's Advocate seat is outside `methodology-focus` and was not run. Where a claim rests on my own arithmetic from the cached CSVs, it is labelled so.

## Coverage

| Part | Status |
|---|---|
| Prose, equations, callouts, 12 sections (lines 1-1215) | read |
| R chunks (tbl-bc-psame, -foreground, -ibd, -s0, -index, -recheck, -fixation, -traj, -dragcmp, -sizing-live, -conversion-cost) | read |
| Cached CSVs `mabc_uniform`, `mabc_index_comparison`, `mabc_allocation_recheck`, `mabc_analytical_sizing`, `mabc_allocation` (header and selected rows) | read; several quoted numbers re-derived by me |
| `R/08_mabc.R` lines 40-60, 560-580 and `inst/scripts/run_mabc.R:151-162` (only to resolve the drag criterion) | read, partial |
| Live chunks tbl-bc-s0 and tbl-bc-conversion-cost | not re-run. Read as code, and the expectation formula re-derived by hand. |
| Static figures `mabc_policies.png`, `mabc_sizing.png`; rendered fig-bc-flow | not read (images not opened; code and captions read) |
| Appendices | none (the chapter has only the closing "Reproduce" section) |

## Reviewer Configuration Cards (confirmation skipped for the whole round, per the user's own turn)

`criteria_binding_unavailable`: no author-confirmed target venue. This is a book chapter, so no journal is named. Paper maturity: revised, post-review, pre-publication chapter that has already been through three iterations on record.

**Card 1, Journal-Fit Reviewer (EIC), field-general.** Senior breeding-methods editor. Check whether the chapter's headline claims (criterion that binds, certified plant numbers, conversion cost) are stated at the scope of the evidence [lines 276-441, 536-555, 1162-1184]. Check whether the opening promises are kept [lines 53-80].

**Card 2, Peer Reviewer 1, Methodology.** Simulation-study design and statistics in plant breeding.
- Check how the success criteria are defined and implemented, and whether they are jointly consistent [lines 15-16, 208, 276-441].
- Check the paired and unpaired inference: Clopper-Pearson use, z-comparisons, multiplicity [lines 536-555, 692-737].
- Check the stage at which each criterion is evaluated against the product the chapter claims to size [lines 740-818].
- Check the Haldane/no-interference direction claim [lines 963-981].
- Stakeholder coverage: this chapter has no human subjects or beneficiaries. Seat: none. The check that substitutes is whether the one real "who bears the cost" question is covered: field area and genotyping cost for plants (line 961) [lines 740-818].

Cards 3 and 4 (Domain, Perspective) are not part of `methodology-focus` and were not configured.

## Overall assessment (EIC seat)

The chapter is unusually self-disciplined for a simulation chapter. Computed prose, asserted identities, Clopper-Pearson intervals, a retraction of its own earlier wrong conclusion, and explicit "not run" lists are real strengths [04b:1-51, 536-555, 432-441]. The core analytical results hold up. Checked by me: the P_same formula, the foreground and cumulative-binomial sizing, and the ratio expectation 2D(1-D)(1-s).

The weaknesses are not arithmetic. They are about what the criteria mean and at what scope the headline claims are stated. The statement "only linkage drag binds" is largely a consequence of how IBD is defined and of the lenient 0.90 target. The "IBD binds at s = 0" statement is an artefact of an index that does not select on background, and it is arithmetically coupled to the drag ceiling. The drag criterion is defined in the text differently from how it is coded. The criteria are measured at BC3, but the product the chapter sizes is the converted line after a further fixation meiosis. The conversion-cost ratio builds its s-dependence into the comparator. Chapter-level recommendation: **revise (major, but bounded)**. No Critical item: no single defect invalidates the chapter's core, which is the plant-number arithmetic and the index correction.

Counts: Critical 0, Major 5, Moderate 4, Minor 8.

## Methodology review

### Major

**04b-P1 (Major). "Recovering the elite is free by BC3" rests on IBD with s = 0.60 and a lenient target, while the realised recurrent-parent genome is never shown.**
- Anchor: text: 04b:331 "Recovering the elite is free by BC3, at s = 0.60."; 04b:351-352 "the mean is above a 90% target before a single background marker is scored"; 04b:15 `ibd_target = 0.90`.
- By eq. @eq-bc-ibd (04b:222), IBD >= 0.90 at s = 0.60 only needs donor dosage D <= 0.25. The unselected BC3 expectation is D = 0.0625 (04b:334-339). The criterion therefore cannot fail unless genes are lost. This is close to a restatement of the identity, not an empirical finding.
- The cached table carries the realised recurrent-parent genome (`rpg`, written at `R/08_mabc.R:575`). It is never reported. My reading of `mabc_uniform.csv` (rec_drag, s = 0.60, BC3, k = 4): rpg is 0.908 at N = 80 and 0.928 at N = 400, i.e. 7-9% donor genome. At k = 3 it is 0.93. Many conversion programmes would call this unfinished, though I cite no source for any customary target. The chapter gives none for 0.90 either.
- Effect: the headline "one criterion binds" is a statement about IBD-with-sharing, not about recurrent-parent recovery. The one-value-of-criterion caveat (04b:983-991) is present, but the section title and the figure note in fig-bc-flow (04b:168-170) state the result flatly.
- Needed: report `rpg` beside IBD. Show the result at a stricter IBD or RPG target (e.g. 0.95 and above). Say in the section opener that "free" means IBD under s = 0.60.

**04b-P2 (Major). "The IBD criterion binds at s = 0" is conditional on an index that does not select on background, and the two criteria are arithmetically coupled by the chosen ceiling and target.**
- Anchor: text: 04b:433-435 "at s = 0 the IBD criterion binds in this range of N"; 04b:1080-1081 "at s = 0 (@tbl-bc-s0) it is not satisfied, so the IBD criterion binds as well."
- Scope of the experiment: `rec_drag` only, in which background is a tie-break (04b:463). The chapter itself says a background-priority stage at s = 0 "was not run" (04b:437-439). It also teaches that the earlier "wall" was "a property of the index, not of the cross" (04b:552-553). The same lesson applies here and is not applied. At 04b:1079-1085 the shortfall is stated as a property of the problem.
- Coupling, from my own arithmetic (`sum(maize_chr_len)` = 1670 cM; a ceiling of 30 cM per gene at k = 4 is 120 cM, i.e. 7.2% of the genome): a plant exactly at the drag ceiling carries about 7% donor genome from drag alone. Add the unselected BC3 dosage of 6.25% and s = 0 IBD is about 0.87, below 0.90, before any background effect. The cached k = 4 drag at N = 400 (77 cM, `mabc_index_comparison.csv`) already consumes about 4.6%. So at s = 0 the drag ceiling and the IBD target cannot both be met at the ceiling. The taxonomy "which of three criteria binds" treats them as separable, and they are not.
- Needed: state the coupling. Qualify "binds" as "under rec_drag, as specified". Say that the s = 0 result is not a statement about what a background-selecting programme could reach.

**04b-P3 (Major). The drag criterion is described as per gene but implemented as a pooled total.**
- Anchor: text: 04b:16 `drag_per_gene = 30`; 04b:42 "drag <= 30 cM per gene AND IBD >= 0.90"; 04b:208 "the ceiling of 30 cM per gene is 6 cells". Contrast `R/08_mabc.R:570` `dmax <- opt$drag_per_gene * k` and `inst/scripts/run_mabc.R:151` `drag <= opt$drag_per_gene * k`.
- The success test is total drag <= 30k. A plant with 100 cM at one target and 5 cM at three others passes at k = 4. The text, captions and fig-bc-index axis label read as a per-gene ceiling for each gene. At k = 1 the two coincide, which hides the difference.
- This affects every P(both), the certified N = 400, and the allocation comparison.
- Needed: define the criterion as a pooled ceiling of 30k cM in the chapter, or change the code to a per-gene maximum and re-run the paired tables. State that the 1-gene row hits the 5 cM lattice floor (drag 5.0 in `mabc_uniform.csv`), so the criterion is trivially met there.

**04b-P4 (Major). The criteria are evaluated on the BC3 plant, but the product sized is the converted line after a fixation meiosis. No end-to-end plant budget and no final-line drag or IBD are given.**
- Anchor: text: 04b:48 "The success criterion involves the targets only"; 04b:740-751 fixation sizing; 04b:158 "Converted elite line: k targets fixed".
- Selfing the BC3F1 or taking a DH gamete is one more meiosis. Drag and background at the final line are not those of the BC3 plant: the donor flank can be trimmed again, or both homologs can carry it. The fixation counts (1610 BC3F2 plants, 99 DH lines at k = 4, 04b:807) size only the target genotype.
- So the chapter's two halves are never combined. The BC3 drag and IBD certification (400 plants per generation) and the fixation counts are separate numbers about different objects. The chapter does not say how many plants a converted line meeting the drag ceiling needs, and it does not say in what direction the final meiosis shifts drag.
- Needed: state the stage mismatch. Either measure drag and IBD in the simulated BC3F2 or DH product, or label 1610/99 as a lower bound that ignores the drag and IBD criteria at the end of the programme. A one-line total budget (BC1-BC3 plus fixation) would make the field-area claim of 04b:960-961 usable.

**04b-P5 (Major). The conversion-cost ratio builds its dependence on s into the comparator, and the sentence "smaller the larger s" is an inference from that asymmetry.**
- Anchor: text: 04b:1179-1180 "a small fraction of it, smaller the larger s"; 04b:1107-1114 (donor-recurrent share s) and 04b:1183-1184 "the unrelated panel is drawn at allele frequency 1/2 with no sharing among its lines".
- The expectation 2D(1-D)(1-s) was re-derived by me and is correct for this model. But the model gives the donor 60% descent-sharing with the recurrent parent and gives the 8 comparator lines 0% sharing with each other. If the comparator lines shared by descent at the same s, the ratio would be 2D(1-D) = 0.117 for every s, with no dependence on s. The headline 0.047 (and the "factor 2.5" gap between s = 0.60 and s = 0) is produced by the comparator definition, not by conversion.
- The limit is declared at 04b:1183-1184, so honesty is not at issue. The earlier thread record treats this as "no change owed" (04b-M10). The panel disagrees on one point: the declared limit does not license the inferential sentence at 04b:1179-1180, which presents the s-dependence as a result. The ratio is also quoted outside this chapter (the preface item 5, per the thread).
- Needed: either redraw the comparator with the same sharing structure, or strike "smaller the larger s" and say the 0.047 / 0.117 pair measures two different comparators.

### Moderate

**04b-P6 (Moderate). The interference "lower bound" claim is argued at 5 cM same-meiosis scale but applied to the 30 cM, three-meiosis criterion.**
- Anchor: text: 04b:968-976 "every population size quoted for close-in trimming is expected to be a lower bound".
- The argument concerns a double recombinant in the two 5 cM flanks in one meiosis. The operative success test is total drag <= 30k cM, reachable by trimming one flank per generation across three meioses. Sequential trimming across generations is not affected by interference between adjacent intervals in one meiosis. "Close-in trimming" is not defined and does not obviously cover the quoted sizes. The direction of the bias for the sizes actually reported (04b:536-541) is therefore not established. The chapter says "by how much was not computed" but asserts the direction.
- Needed: restrict the claim to what the argument reaches, or run the gamma-renewal sampler the paragraph describes.

**04b-P7 (Moderate). Post hoc pairwise z-comparisons among five schedules, and a mechanism read from them.**
- Anchor: text: 04b:692-709 "Two schedules are called separated here when |z| >= 2"; 04b:724-731 "The two extreme schedules fail for different reasons".
- The pairs tested (top two; the third against the second of the 20-plant group) are chosen after seeing the ordering, with no multiplicity control. The |z| >= 2 rule is ad hoc. The "different reasons" explanation uses conditioning on kept targets (P(both | kept)) and a plausible story about 20 BC3 plants. No test separates the two stories; the text says "consistent with", but the sentence opens "The inference is".
- Needed: report all ten pairwise contrasts (or an interval for each schedule against the best), and mark the mechanism as a conjecture.

**04b-P8 (Moderate). s = 0.60 is the value of the whole chapter, and it is neither motivated nor estimable from what the chapter gives.**
- Anchor: text: 04b:216-218 "they are both maize, and often both from the same heterotic group"; 04b:953-956 "the parameter worth measuring rather than assumed".
- No source or estimate backs 0.60. The chapter says s is the parameter that matters most, since "it scales the whole cost", yet gives no way to estimate it (e.g. a marker-based IBS or IBD proportion between donor and elite). All "binds" and "free" statements are at s = 0.60 or at the s = 0 contrast. A donor from outside the pool (the chapter's own premise, 04b:73-75) would plausibly sit far from 0.60.
- Needed: one paragraph on how to estimate s from the user's markers, and a justification (or sensitivity grid) for the working value.

**04b-P9 (Moderate). Selfing versus DH compares plants with lines and omits DH efficiency and cost.**
- Anchor: text: 04b:806-810 "At four genes that is 1610 BC3F2 plants against 99 DH lines, a factor of 16.3."
- The unit differs: plants genotyped (seedling-level, no field to maturity) against DH lines delivered. Producing 99 DH lines needs many more gametes or seeds through induction, haploid identification and doubling steps. None of this is in the model. "The BC3F2 number is not the bottleneck" holds only under an unstated DH efficiency. The sizing figure bars invite a plant-for-plant reading.
- Needed: state the unit difference and a condition on DH efficiency, or give plants-per-DH-line as a parameter.

### Minor

**04b-P10 (Minor). fig-bc-alloc keeps a figure from the superseded index, and its provenance check is weak.**
- Anchor: text: 04b:599-605; 04b:618-624. The chapter says the figure "is shown as a description" and is "not evidence under the drag-priority index" (04b:43). The provenance test is a sum of absolute drag differences with no tolerance, comparing a scan of 40 replicates with uniform-scan cells of 90-300. A figure the chapter calls non-evidence takes space that the paired recheck table already fills.

**04b-P11 (Minor). "Certified at N = 400" has a coarse grid and a single seed scheme.**
- Anchor: text: 04b:536-541; 04b:1043-1050. The tested sizes are 80, 150, 250, 400 (my reading of `mabc_index_comparison.csv`); 250 gives lower bound 0.901. The chapter says the smallest certifying N is not located. The operational figure should be read as "somewhere in (250, 400]". The independent uniform-scan estimate at 400 (0.967, lower 0.906) does not certify (04b:545-548). This is disclosed, but the figure is the chapter's headline.

**04b-P12 (Minor). "Single-lineage ... understates achievable progress" is directional and untested.**
- Anchor: text: 04b:992-996. With a fixed plant budget, advancing several plants per generation divides the plants per lineage. Whether progress is understated depends on the budget rule, which is not modelled.

**04b-P13 (Minor). "Lower the GD of the set and of that reference alike" is imprecise.**
- Anchor: text: 04b:1189-1191. The random-subset reference contains conversions in proportion to their share. The selected set contains them only if the optimiser picks them. If it avoids them, the absolute GD floor `gd_ref(1-alpha)` falls while the selected set does not, so the constraint loosens in absolute terms. This is a deduction from definitions, yet the paragraph is headed "limited to what was measured".

**04b-P14 (Minor). P_same is a single-meiosis result and is used by no reported number.**
- Anchor: text: 04b:239-248. BC3 has three meioses; the equation is stated as the probability that targets sit in one continuous donor segment without saying it is per meiosis. The chapter admits that no reported number uses it. Either scope it per meiosis or move it to a note.

**04b-P15 (Minor). Wording at 04b:351-352.** "before a single background marker is scored" sits beside a mean obtained under `rec_drag`, which uses background as a tie-break and is conditional on kept targets (04b:348-351). The 0.975 figure is the unselected expectation. The two should not share the sentence.

**04b-P16 (Minor). "Both changes are free in plants" (04b:593-594) follows a paragraph that says the first step "is not resolved by these data" (04b:590-592).** Free of plants is true; the sentence reads as if both steps pay off. Flanking markers also add genotyping data points per plant; the chapter measures cost in plants only (04b:49).

**04b-P17 (Minor). Revision history inside the published text.**
- Anchor: text: 04b:443-452; 04b:1039-1067. The "reframing" callout and "Two statistical habits this chapter had to be repaired for" narrate the chapter's own correction. The "Never type a number into the prose" paragraph is authoring policy. This is not a validity defect. The content serves a reader as a methods lesson, but the audit-trail register and the book's own workflow advice belong in an appendix or the repository documentation.

## What held on re-check (so the next iteration need not repeat it)

- Eq. @eq-bc-psame is the correct conditional of zero crossovers given an even count under Haldane.
- The foreground and cumulative-binomial sizing identities, and `mabc_analytical_sizing.csv` values (47, 1610, 99 at k = 4).
- The claim that the lowest p_ibd at k = 4 equals 1 - p_lost (index comparison N = 80, both 0.976 / 0.024).
- The expectation 2D(1-D)(1-s) and the factor 7/8 on the diagonal cancel in the ratio.
- Seeds in tbl-bc-s0 do not collide across cells.
- The chapter's own "not run" list (04b:432-441) is accurate and complete for what it names. P2 above adds the coupling it does not name.

## Items for the coordinator

Settled elsewhere in the thread and not re-argued: the index correction (rec_drag), the ratio assertion at 4 s.e., the UNVERIFIED sources. P5 re-opens 04b-M10 on the inference sentence only. P3 may require a re-run of the paired tables if the per-gene definition is chosen. P1, P2 and P4 can be closed in prose plus one extra column (`rpg`) already in the cached CSVs.
