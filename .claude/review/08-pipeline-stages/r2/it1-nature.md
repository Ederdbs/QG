# 08-pipeline-stages, round 2, it1: nature-reviewer (advisory)

Advisory only. Another agent rules on these findings. The book was not edited.

## Review setup

- **Input scope** One chapter, `book/08-pipeline-stages.qmd` (976 lines). Line numbers below are chapter lines.
- **Assessment boundary** Bounded review of one chapter, not a manuscript. Cached artefacts (`fst_definitions.csv`, `dist_vs_variance.csv`, `pipeline_loss_ledger.csv`, `metric_pitfalls.png`, `pipeline_loss.png`) are external with no generating code (08:53-60). `.claude/review/THREAD.md` was used only as the record of what earlier chapters establish; the reviewers did not see it.
- **Shared claim summary** The chapter places the book's metric set at stages S1 to S4, names five traps, asserts identities with `stopifnot()`, and re-analyses a cached ledger of per-stage diversity loss for two cross-selection arms over 8 founder pools.
- **Checks that did not run** The installed `nature-reviewer` copy lacks `nature-shared/` and `scripts/`. The shared journal-criteria files and the forensic-audit scripts did not run. The forensic pass below is a manual reading, not the scripted audit.
- **Mutual blindness** Three reviewers ran as separate sonnet subagents with no shared context, each given only the chapter path, the boundary and its emphasis brief. Reviewer 1 was launched twice because the first run was lost to a usage limit; only the second run is used. Natural overlap was kept. Reviewer emphasis, assigned in advance: R1 technical validity, R2 significance and originality, R3 readability for non-specialists.
- **Missing materials** Generating code and scale for the five cached artefacts; QTL number and effect distribution of the cached Trap 4 study.

## Synthesis (post-review)

Overall posture. No reviewer found a blocking concern. All three treat the algebra and the provenance disclosure as strengths. Reviewer 1 recomputed the identities and the chapter's numbers from the csv files and they matched (Bonferroni statement, 20 of 20 repairs). The concerns are about claims running ahead of evidence in Traps 3 and 4 and the ledger, and about density.

Consensus (at least two reviewers independently raised it):

- **08-X1 Trap 3 title and advice exceed the sweep.** R1-M2, R2-M3, R3-m4.
- **08-X2 Trap 4 rule is stated more strongly than one cached, unrecorded dataset supports.** R1-M1, R2-M4, R3-M3.
- **08-X3 Ledger readings over-reach (the "moved, not removed" mechanism, headline share, e2e number).** R1-M3, R2-M2, R3-M2.
- **08-X4 The five-trap framing is not graded by evidential basis or by novelty.** R2-M1, R3-M3.
- **08-X5 S2 usage formula is the most useful result and its check is circular or thin.** R1-m3, R2-M5.
- **08-X6 Notation load and mixed naming.** R3-M1, R1-m4.

Single-reviewer items follow in the Minor list. Where emphasis differs, R1 presses the statistical reading (confounding by re-basing, sparse effect architecture), R2 presses what is new, R3 presses the reader's ability to extract the finding.

### Major concerns (all Blocking: No)

**08-X1 Trap 3 sweep verifies an identity, not the title claim** (08:211-281; R1-M2, R2-M3, R3-m4)
- Claim pointer. "F_ST is the wrong target to maximise" (08:211) and "Hold F_ST in a band" (08:277).
- Evidence pointer. The chunk at 08:225-245 and the assertion at 08:237-239; the chapter's own statement that the frequency-side statistics do not decouple from F_ST (08:259-264) and that the decoupling lives in another chapter (08:264-265); the admission that the band width is not established (08:279-281).
- Concern. `mean_sq_delta_p = 2 F_ST GD_T` is exact for equal pool sizes, so 80 draws, the sd columns and `sw_cor` (08:243, 08:250) carry no inferential content. The fall of `GD_WS` with F_BN is built into the generating model (drift per pool is the parameter varied), so it does not measure the cost of targeting F_ST. The "wrong target" claim rests on a cross-reference, and the band has no width.
- Why it matters. A reader takes away a rule that this chapter's computation cannot establish.
- Resolution test. Retitle to what is shown (two frequency-side summaries are redundant in neutral pools), or add a selection-driven scenario reporting `GD_WS` and a heterosis proxy; label `sw_cor` as illustrating the identity; state the guidance first and say plainly that no numerical band is offered.

**08-X2 Trap 4 rule rests on one cached dataset under a sparse, unrecorded effect architecture** (08:456-498, 08:952-953; R1-M1, R2-M4, R3-M3)
- Claim pointer. "Rank crosses on `sigma_dh_crosses()` computed from marker effects, not on distance" (08:497-498), echoed in checklist item 3.
- Evidence pointer. tbl-trap4 (08:466-475) and the reading at 08:486-495; the unchecked attribution at 08:428-429; the "not computed" admission at 08:494-495. R1 recomputed within-stratum R2 from the csv as 0.011 (A x B) and 0.048 (A x A), and `cor(MRD, n_seg)` as 0.99998; `simulate_pools()` uses 300 QTL with zero effect elsewhere.
- Concern. With dense exchangeable effects, sigma_DH would scale with sqrt(n_seg) and so with MRD, giving high R2. A very low R2 therefore reflects sparse effects, a variable the cached study does not record. sigma_DH uses true beta (oracle), with no test under estimated effects, marker-QTL LD or linkage (08:419 concedes free recombination). That the progeny variance is not a function of distance is also in the cited literature, and the chapter does not say what it adds. The decisive consequence (overlap of top crosses on UC against distance) was not computed.
- Why it matters. A bolded rule reads as a finding; the evidence is one correlation table.
- Resolution test. State the study's QTL number and effect distribution, or run a live chunk varying the QTL-to-marker ratio; compute the top-k overlap of UC against distance in the live world (cheap); restrict the claim to "few causal loci, effects known" unless estimated effects are tried; add one sentence on the distinction from the cited work.

**08-X3 Ledger readings exceed what re-based percentages carry** (08:742-861, 08:901-911, 08:967-969; R1-M3, R2-M2, R3-M2)
- Claim pointer. S2 carries the largest share without a diversity term; the term "moved loss from S2 to S3 and S4 rather than removing it" (08:860); checklist item 8 and the heading "Where the diversity actually goes" (08:740).
- Evidence pointer. The non-additivity statement (08:764-767, 08:851-853); the e2e computation (08:789-795, 08:839-844); tbl-ledger (08:816); the S2 baseline and scale unrecorded (08:752-756).
- Concern. The chapter says re-based stage losses do not add, then treats them as conserved ("moved rather than removed"). R1 reports from the csv that the summed mean stage loss is 12.2 % (UC only) against 9.9 % (UC + div) and that final GD is higher under the term in 7 of 8 pools, which points away from "not removed". S3 and S4 loss rises are confounded by re-basing (S3 `GD_before` differs by arm; S2's is identical). The e2e figure is conceded not to be a loss yet is printed to one decimal. Shares are computed over a denominator containing two negative S3 losses (08:816, 08:788). The study is one cached run of 8 pools varying no design parameter, so the section title promises more than it shows. The qualifiers are stacked without ordering by weight (R3).
- Why it matters. The ledger is the chapter's only programme-level empirical result, and it will be quoted without its qualifiers.
- Resolution test. Remove or support "moved rather than removed" with a conserved quantity (founder-set GD); show absolute GD retained per stage and arm as the primary display; drop or re-reference the e2e number; retitle the section as an illustration of one cached run and flag checklist item 8 as a single-study note; add a three-row summary (supported, suggestive, untested) with the key numbers visible.

**08-X4 The five traps are not graded by basis or novelty** (08:22-23, 08:945-969; R2-M1, R3-M3)
- Claim pointer. "Five traps, each one a thing that looks correct, returns a number, and is wrong" (08:22-23).
- Evidence pointer. Trap 1 is a definitional identity (08:93, 08:98-101); Trap 2 states it does not establish that any published value used the between-referenced form (08:166-171); Trap 5's "natural implementation" is a loop written in the chapter (08:550-551); Traps 2 and 5 are verified live, Traps 3 and 4 and the ledger rest on cached or identity-only evidence.
- Concern. No citation or observed instance shows that practitioners fall into Traps 1, 2 or 5, and the checklist gives verified and unverified items equal standing. The chapter has no statement of what it adds over the chapters it draws on (R2-m3).
- Why it matters. "Trap" implies a field-wide problem and invites equal weight for unequal evidence.
- Resolution test. Cite an instance for each trap or recast it as a convention note or a guard on this package; mark each checklist item with its basis (algebraic and asserted, live simulation, cached external); add two sentences at the chapter head naming what is the chapter's own contribution.

**08-X5 S2 usage formula is under-credited and its check is partly circular** (08:326-406; R2-M5, R1-m3)
- Claim pointer. "You can evaluate a crossing plan before making a single cross" (08:399-406); "exactly" (08:318-320).
- Evidence pointer. The oracle (08:362-369) is built from the same pair expectations (a) and (b) as @eq-stages-dh-theta; gene dropping covers one family and one cross pair (08:377-381); the cached S2 loss is not compared with the prediction.
- Concern. Agreement shows algebraic collapse, not agreement with a realised finite DH pool, and the statement is about an expectation whose finite-pool fluctuation is not given. Relation to the usage-weighted logic of OCS and of @sec-collapse is not stated.
- Why it matters. This is the chapter's most reusable result.
- Resolution test. Write "expected" in the prose; add a gene-dropping check of the whole 20 x 40 pool (realised theta against the formula over replicates, with spread); state the relation to existing usage-based formulations.

**08-X6 Notation load and naming mismatches** (08:31-48, 08:71-82, 08:122-139, 08:150-170; R3-M1, R1-m4)
- Concern. Roughly fifteen symbols are needed before the first example, several by pointer to other chapters. `GD_within` is "GD_WS" and also "GD_BI for inbred lines" (08:132); `theta_B` means two things (08:133-134); no one-table glossary maps symbol, plain meaning and code column (08:293-296 does it for the S1 panel only after the table).
- Why it matters. The mismatch between text and code invites the confusion Trap 2 warns about; a reader cannot say which `s1_monitor()` column is within-pool diversity.
- Resolution test. A short notation box (symbol, meaning, code column) covering the checklist symbols; fix GD_WS, GD_BI and GD_WI once.

### Minor comments

- **08-X7** (R2-m1) Trap 2 title "differ by up to a factor of two" (08:150): the ratio is `2 - F_btw`, between 1 and 2, tabulated 1.59 to 1.96 (08:200); state the range.
- **08-X8** (R1-m1) Plug-in F_ST values on 25-30 lines per pool carry upward finite-sample bias; the text never says which statistic tracks F_BN (about F_BN/2 for G_ST in a two-pool Balding-Nichols design, about F_BN for the between-referenced form) or why they differ by about two (08:150-206). State the relation or use an unbiased estimator. Not verified by the other reviewers; the figures 0.091 and 0.168 at F_BN 0.15 are R1's reading of the csv.
- **08-X9** (R1-m2) "The same analysis in two coordinate systems" (08:106-109) is stronger than a deterministic monotone map guarantees for tree topologies and linear correlations; say "a deterministic, rank-preserving function".
- **08-X10** (R1-m4) The loop variable `sd` (08:226 `function(sd)`, 08:623 `function(sd)` with a call to `sd(mr)`) shadows the function name; works in R, fragile. Rename to `seed`.
- **08-X11** (R2-m2) "The merit cost is clear" and "8 of 8 pools" (08:901, 08:907-908): tie the wording to the interval or soften; give a sign-test level.
- **08-X12** (R3-m1) "Heterotic group", "dent versus flint" and "pool" are not glossed for a reader outside maize breeding (08:113-120, 08:272).
- **08-X13** (R3-m2) Identities (a) to (c) have the derivation compressed to two sentences (08:349-351) and "gene dropping" is not glossed at first use (08:371); add a one-line intuition each.
- **08-X14** (R3-m3) Captions carry the variable dictionary and the method before the finding (for example 08:620); lead with one sentence saying what the table shows.
- **08-X15** (R3-m5) The reproduce footer (08:975-976) says cached results are fetched on first use but does not list the five artefacts or say they are not regenerated.

## Forensic consistency (manual; scripted audit did not run)

- Arithmetic and identities. R1 re-derived `F_btw / F_ST = 2 - F_btw`, `mean_sq_delta_p = 2 GD_BS`, identities (a) to (c) with the diagonal correction, and the equality of merged-frequency He with `1 - theta_S`; all held. R1 recomputed the Bonferroni statement (GD_final p = 0.0147 against 0.0125) and 10 of 20 worlds violating with 20 of 20 repairs meeting the ceiling; matches the text. I did not rerun these.
- Aggregation ambiguity. Ledger shares are shares of a sum of re-based losses (08:765-767); this is disclosed and is the root of 08-X3.
- Provenance gap. Ledger scale, S2 baseline, the set on which `Ne` and `alleles` were computed, and the Trap 2 and Trap 4 scales are unrecorded (08:59-60, 08:752-756); disclosed, not resolvable here. The `Ne` column is read as N_e,par although its set is unrecorded (08:737-738, 08:754).
- Passed. No contradiction found between prose and tables in the parts the reviewers checked.

## Risk and unsupported claims

- Not established by what is shown. The Trap 3 title claim, the Trap 4 rule outside a sparse-effect, known-effect setting, "moved loss rather than removed", and the printed e2e percentages.
- Not assessable. The external study design, QTL architecture, and S2 baseline composition.
- Reviewer 1's statement that sparse effects explain the low within-stratum R2, and the 12.2 against 9.9 per cent loss sums, come from one reviewer reading the csv; the ruling agent should confirm them before acting.

## Reviewer reports, condensed

R1 (technical validity). Strengths: algebra, assertions, provenance. Concerns R1-M1 (Trap 4), R1-M2 (Trap 3), R1-M3 (ledger), minors on F_ST bias, Trap 1 wording, DH "expected", symbol and `sd` shadowing. Posture: supportive if claims are narrowed.

R2 (significance and originality). Strengths: assertions, withdrawal of figure subtitles, S2 formula. Concerns R2-M1 (traps as field-wide), R2-M2 (ledger is one case), R2-M3 (Trap 3 title), R2-M4 (Trap 4 rule), R2-M5 (S2 check), minors on the factor-of-two title, "clear", missing contribution statement. Posture: supportive, framing to be moderated.

R3 (readability). Strengths: provenance at point of use, Traps 2 and 5. Concerns R3-M1 (notation), R3-M2 (hedge density in the ledger), R3-M3 (traps not graded), minors R3-m1 to R3-m5. Posture: minor to moderate revision for readability, no science change.
