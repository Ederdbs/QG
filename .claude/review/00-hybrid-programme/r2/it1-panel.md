# 00-hybrid-programme -- advisory external panel, round 2, iteration 1

Skill: academic-paper-reviewer 1.11.1, mode `methodology-focus` (field analyst, Journal-Fit Reviewer `EIC`, methodology reviewer). Advisory only; no editorial decision is issued in this mode.

## Assessment boundary

- Object: `book/00-hybrid-programme.qmd` (765 lines). This is a bounded review of one chapter of a scientific book, not a journal paper. Journal fit, abstract, novelty for a venue and venue length are not applied as criteria. The "Journal-Fit" seat is read as chapter-level coherence and positioning.
- `criteria_binding_unavailable`: no confirmed review target; no venue-alignment claim. Calibration status: `NOT_CALIBRATED`.
- Card confirmation pause: skipped, on the user's own answer for the whole of round 2, as relayed by the dispatching session. Coverage and cards are recorded below.
- All roles ran inline in one context of one model. Role separation here is not independence; the two seats are not separate observations.
- Did not run: the installed copy has no `shared/`, `scripts/` or sprint-contract files, so the two-phase sprint contract, `check_phase_conformance.py`, `check_panel_synthesis.py`, the acronym, suggested-reference and claim checks, panel provenance and the routing-core references did not run. Output follows the standard (non-contract) format, condensed.
- No external lookup was made. No cited source was opened, so every attribution to the literature is unchecked here.
- Read as record only: `.claude/review/THREAD.md` (entry for 00 and its forward items). No other file under `.claude/review/` was read.

## Coverage

| Part | Status |
|------|--------|
| Opening and assumption list (00:1-63) | read |
| The programme, end to end (00:65-362) | read |
| The population genetics the book assumes (00:364-710) | read |
| Animal-breeding setting, reading map, reproduce note (00:712-765) | read |
| Chunks hp-data, hp-gca-tester, hp-subset-gd, hp-heterozygosity, hp-ibs-ibd, hp-f-hybrid, hp-drift, fig-hp-cycle | read and re-run |
| tbl-hp-stages, tbl-hp-reading-map | read |
| fig-hp-cycle (frozen HTML PNG) | read (viewed) |
| Embedded images | none |
| Appendices | none |
| Cited publications | not read (outside the chapter, not supplied for this panel); no card or finding says what they contain |

## Field analysis (condensed)

| Dimension | Result |
|---|---|
| Primary discipline | Quantitative and population genetics |
| Secondary | Hybrid plant breeding; scientific computing |
| Paradigm | Theoretical exposition with simulation checks |
| Methodology type | Algebraic identities, Monte Carlo verification, one cached external table |
| Target | `criteria_binding_unavailable`; field-general: book chapter in a revision round |
| Maturity | Revised draft (structure complete, assertions in place) |

## Reviewer Configuration Cards

### Card #1 -- Journal-Fit Reviewer (`EIC`)
Identity: senior quantitative-genetics scholar with book-editing experience.
Focus: (1) whether the chapter does what its opening announces [00:8-16]; (2) whether stage, assumption and scope statements agree with each other and with the chapters they cite [00:18-49, 00:173-197, 00:306-333]; (3) whether forward pointers resolve [00:742-753].
Cares about: a foundational chapter that later chapters can cite without correcting it. Blind spots: derivations.

### Card #2 -- Peer Reviewer 1, methodology (dispatched)
Identity: statistical and population geneticist, specialist in Monte Carlo verification of identities.
Focus: (1) conditions under which each stated identity and general claim holds [00:108-171, 00:269-285, 00:394-450, 00:475-525, 00:599-625]; (2) whether each check discriminates the claim it supports and carries its dispersion [00:134-151, 00:286-304, 00:486-509, 00:635-686]; (3) whether verbal definitions match the code later chapters use [00:566-588].
Cares about: interpretations no wider than the computation. Blind spots: literature coverage.

### Card #3 -- Peer Reviewer 2, domain (not dispatched in this mode)
Identity: maize hybrid-breeding geneticist. Focus: programme description [00:65-222]; reports of germplasm studies [00:345-362]; attributions [00:98-107, 00:208-213].

### Card #4 -- Peer Reviewer 3, cross-disciplinary (not dispatched in this mode)
Identity: animal breeder working on managed inbreeding. Focus: the transfer argument [00:712-735]; who bears the cost of applying it to other programme types [00:20-35, 00:712-735].

## Stakeholder Coverage

Seat: Card #4, focus 2 (not dispatched in `methodology-focus`).
Check: who is assumed to benefit from the chapter's scope (two-pool, inbred-parent, F1 programmes) and which programme types fall outside it [00:20-35].
Competence basis: cross-species breeding practice. Gap: the seat did not run.

---

# Journal-Fit Review Card (`EIC`)

Recommendation signal (advisory): Minor Revision. Confidence 4.

The chapter does what its opening announces: one cycle with four named stages, then definitions with live checks. The order is clear, the 57 distinct `@sec`/`@eq`/`@tbl`/`@fig` labels it uses all have a target in `book/*.qmd`, and limits are stated next to results. The defects found at this level are two places where a short summary sentence drops a qualifier that another passage carries (00-P5, 00-P11).

Strengths
- S1. Scope of examples is declared, including where neutrality fails. `text: 00:37-42 "Neutrality holds in the diversity examples of this chapter because nothing in them selects on a trait."` Checked: `sel_greedy(w = 0)` returns the same set when the index is reversed.
- S2. The three senses of "stage" are separated. `text: 00:176-178 "They are not the package's stage 1 and stage 2"`
- S3. Results are bounded to their conditions. `text: 00:321-322 "The numbers belong to one pair of pools, one subset size and one seed."`

---

# Methodology Review Report (Peer Reviewer 1)

Recommendation signal (advisory): Minor Revision. Confidence 5 for the algebra and the code, 1 for the literature reports (not opened).

The quantitative core holds. Every printed number I re-ran reproduces, the identities are correct under the conditions they need, and the Monte Carlo checks report dispersion against an expected value. I verified independently: the random-subset bias formula (00:276-279); the per-locus form behind $H_o = GD_T + GD_{BS}$ on the complete factorial; the recursion for the no-selfing block, including the `c_{t+1}` index (00:665-672); the three $N_e$ statements; $N_s \in [1/2, 1]$. No Critical or Major defect was found. The weaknesses are conditions or definitions stated more loosely than the code supports, and one explanation that is wrong as a mechanism.

Strengths
- S4. The GCA identity is checked against a second computation, the factorial row effect. `text: 00:142 "GCA is the row effect of the complete factorial against those testers"` Deviation re-obtained: 3.7e-13.
- S5. The drift check takes the pedigree as the replicate and derives the no-selfing expectation separately. `text: 00:629-630 "Loci of one pedigree share its parents, so the pedigree is the replicate"`
- S6. The IBS-IBD check discriminates: expected 0.7264 and 0.6352 with s.e. 0.0004, far from the naive $A_{ij}/2$. `text: 00:519-520 "plus the pedigree coancestry $A_{ij}/2$ scaled by one minus that floor"`
- S7. Computational reproducibility. `absence: 00 chunks — expected a mismatch between re-run and frozen output; checked re-run of all chunks, freeze hash against file md5, download script in a fresh directory`

Weaknesses (numbered with the whole panel; order is by importance)

### 00-P1: The reason given for how an additive part can lower the correlation is not the mechanism
- **Severity**: Minor | **Confidence**: 5 (algebra and counterexample run)
- **Evidence Anchor**: `text: 00:168-170 "realised additive part is not orthogonal to the difference between the two dominance parts"`
- Non-orthogonality is neither necessary nor sufficient. With $g_1, g_2$ the two dominance parts and $a$ the additive part, the correlation of $a+g_1$ and $a+g_2$ depends on $\mathrm{Var}(a)$, $\mathrm{Cov}(a,g_1)$, $\mathrm{Cov}(a,g_2)$ and both dominance variances. When the two variances are equal and exceed $\mathrm{Cov}(g_1,g_2)$, it falls if $\mathrm{Var}(a) + \mathrm{Cov}(a,g_1) + \mathrm{Cov}(a,g_2) < 0$, which can hold with $a$ exactly orthogonal to $g_1 - g_2$. Counterexample on the chapter's objects: $a = -0.2 \times$ (the part of $g_1+g_2$ orthogonal to $g_1-g_2$) gives $\mathrm{Cov}(a, g_1-g_2) = -7 \times 10^{-17}$ and correlation 0.652 against 0.859. Conversely a random $a$ is almost surely non-orthogonal and mostly raises it.
- The companion claim "tends over draws of the $a_k$ to raise the correlation" (00:167-168) has no computation in the chapter. My check (2,000 draws, $a_k$ normal, realised additive variance rescaled to a multiple of the mean dominance-part variance): multiple 0.25, mean 0.885, 9.8% of draws below 0.859; multiple 1, mean 0.928, 0.3% below; multiple 4, mean 0.972, none below. The direction holds in these settings.
- Minimum remedy: delete the "because" clause and keep "on a single draw it can lower it, so the value shown is not a lower bound". Stronger: add the draws to the chunk, or give the covariance condition.

### 00-P2: "No epistasis" is not stated where the combining-ability claims need it
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 00:127-128 "($d_k \equiv 0$) the GCA of a line is the same against every tester set"`
- $d_k \equiv 0$ is not enough. A term $e\,u_{ik} v_{jl}$ between a pool-A allele at locus $k$ and a pool-B allele at locus $l$ gives line $i$ the row effect $e\,(u_{ik}-\bar u_k)\,\bar v_l$, which moves with the testers with no dominance anywhere. The same condition underlies 00:72-74 and 00:159-161. None of A1-A8 as restated (00:22-35) excludes epistasis. 01:42, 01:346 and 05b (05b:93, 05b:976) state it; this chapter comes first.
- Minimum remedy: one clause, "with no epistasis", at 00:119-128 (or one line in the assumption paragraph).

### 00-P3: $F_{hom}$ is described as a different estimator from the one the book computes
- **Severity**: Minor | **Confidence**: 5 (code, 05 equation and numbers compared)
- **Evidence Anchor**: `text: 00:572-573 "is the proportional loss of expected heterozygosity against the same base and can be negative"`
- With 00:575 ("reads the $H_e$ of that pool") and the chapter's definition of $H_e$ as a locus average (00:397-399), a reader computes $1 - \bar H_S / \bar H_0$. The code is the mean of per-locus ratios, $1 - m^{-1}\sum_k H_{S,k}/H_{0,k}$ (`R/01_metrics.R:226`; @eq-era-fhom, 05:230; markers polymorphic in the base). On the teaching data, 20 hybrids: diversity greedy -0.0070 (code) against -0.0047 (ratio of means); greedy `w = 1` 0.1273 against 0.1286. This section exists to keep the $F$ quantities apart, and 02 insists on the ratio-of-means form for its own ratios.
- Minimum remedy: "the mean over markers polymorphic in the base of the per-marker proportional loss", and say the same restriction for $F_{drift}$ (00:569-571).

### 00-P4: "Near twice" holds only at low divergence
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 00:583 "The two are different quantities, the second near twice the first"`
- For two pools of equal weight $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST}$ exactly, so the ratio tends to 1 as divergence approaches its maximum. 08 asserts this identity and reports 1.96 to 1.59 (08:200). On this chapter's data: $F_{ST}$ 0.1024, $F^{\text{btw}}_{ST}$ 0.1858, ratio 1.81.
- Minimum remedy: "their ratio is $2 - F^{\text{btw}}_{ST}$ (@sec-stages-trap2), near 2 only when divergence is small".

### 00-P5: The loss-ledger sentence drops the two qualifiers that 08 attaches to it
- **Severity**: Minor | **Confidence**: 5 (csv re-aggregated)
- **Evidence Anchor**: `text: 00:327-329 "In the end-to-end simulation of @sec-stages, whose ledger covers S2, S3 and S4 and not recycling, where the largest share of the loss falls"`
- 08 says the ledger is a cached external study whose code is not in the repository (08:742-746) and that each share is a share of a sum of re-based proportional losses, "not of an end-to-end loss" (08:849-853). Here it reads as an end-to-end simulation of that chapter and a share of "the loss"; "cached table" (00:332) does not say it cannot be regenerated. The direction is right: mean S2 share 77.5% under `UC only`; 35.5, 29.0 and 35.5% under `UC + div`.
- Minimum remedy: "In a cached external ledger reported in @sec-stages-ledger (not reproducible here), the largest share of the summed stage losses ...".

### 00-P6: The between-pool rise is quoted without saying which set it is measured on
- **Severity**: Minor | **Confidence**: 5 (four cycle csv files recounted)
- **Evidence Anchor**: `text: 00:340-342 "the between-pool term of gene diversity ($GD_{BS}$, defined in @sec-hp-popgen) rises in every run of @sec-cycles"`
- The paragraph is about movement between the pools, but the logged $GD_{BS}$ is that of the 60 selected hybrids at unequal line usage (11b C10, 11b:194-199), not of the pools. "Rises" is true end against start (trajectory 15/15, injection 10/10, maximum-use 15/15, selector 4/4) but not monotone (14/15, 5/10, 15/15, 3/4).
- Minimum remedy: "$GD_{BS}$ of the selected hybrids ends above its cycle-0 value in every run".

### 00-P7: The Hardy-Weinberg statement about the two sets is too strong
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 00:380-381 "Neither of the two sets a hybrid programme measures is in those proportions."`
- In the complete factorial the heterozygote excess at a locus is $(p_{Ak}-p_{Bk})^2/2$ (verified to 1.4e-16), so it is zero wherever the pool frequencies are equal: 185 of the 2,000 teaching markers. A pool of lines at a fixed locus is likewise trivially in those proportions. The failure is general, not universal.
- Minimum remedy: "Neither set is in general in those proportions", giving the excess.

### 00-P8: The restated A5 is not 05's A5
- **Severity**: Minor | **Confidence**: 4 (both texts read)
- **Evidence Anchor**: `text: 00:29-31 "markers neutral and biallelic, coded $0/0.5/1$ as the within-individual frequency"`
- 05's A5 declares biallelic coding and says that "markers are neutral" is not asserted without naming the simulator (05:109-113); its linkage equilibrium holds in the founding draw only (05:135-137). The restatement presented as A5 (00:19-20 "restated here") asserts both without those limits. 00:37-42 repairs neutrality afterwards; the founding-draw limit is not given.
- Minimum remedy: drop "neutral" from the bullet, add "in the founding draw", keep 00:37-42.

### 00-P9: $F_i$ switches from identity by descent to identity in state without a mark
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: 00:532 "$s_i = (1 + F_i)/2$ ($F_i$ the inbreeding coefficient of @sec-hp-inbreeding)"`
- That section first defines $F_i$ as an identity-by-descent probability (00:540-541), then names a molecular counterpart (00:543-544). $s_i = f_{ii}$ is molecular, so the equality holds for the molecular $F_i$ only; only 00:544 says "molecular".
- Minimum remedy: "the molecular inbreeding coefficient" at 00:532.

### 00-P10: One chunk says the text reports its output, and it does not
- **Severity**: Minor | **Confidence**: 5
- **Evidence Anchor**: `text: 00:560 "# verification echo: the text reports these values; not a results table"`
- The prose after `hp-f-hybrid` (00:564-567) reports no deviation, and never mentions that the chunk also asserts $\theta_S = \mathbf w'\mathbf f^L\mathbf w$ in line usage (00:557-559), which the chapter states in words only later (00:729-731).
- Minimum remedy: one sentence giving the two asserted identities and the maximum deviation, or correct the comment.

(00-P11 below comes from the Journal-Fit seat.)

### 00-P11 (`EIC`): S4 is described as truncation after being defined as constrained selection
- **Severity**: Minor | **Confidence**: 4
- **Evidence Anchor**: `text: 00:325-326 "at S3 and S4 lines and hybrids are truncated on merit"`
- 00:189-190 defines S4 as the preface's problem, selection under $\alpha_{\max}$, and 00:216-218 relies on that budget acting at S4. A reader cannot tell whether line 325 describes the unconstrained baseline, the ledger's procedure (08 does not record it) or the programme.
- Minimum remedy: "selected on merit (truncation when unconstrained)", or name the setting.

## Detailed comments (observations, not defects)

- Sensitivity of the tester illustration, which the chapter correctly calls one draw: over 500 draws of $d_k$ and random 12/13 tester splits the correlation has median 0.861, 2.5-97.5% 0.73-0.93, and the top-five overlap runs from 1 to 5 (mostly 3 or 4). The printed 0.859 and 3 are typical.
- `stopifnot` Monte Carlo bounds use 3 s.e. at fixed seeds; adequate for a render guard, not a test over seeds, and the chapter does not claim one.
- No multiplicity, power or sampling-design criteria apply: there is no empirical inference in the chapter.

## Fallacy checklist

No overgeneralisation beyond 00-P4 and 00-P7; one unsupported causal explanation (00-P1). Confounding, selective reporting, overfitting: not applicable or not found.

## Questions for the author

1. Is "no epistasis" meant as a book-wide assumption? If so, should it join A1-A8 (05 as well as 00)?
2. How was S4 selection done in the cached ledger, if known?

## Verification log

- Chunks re-run from `knitr::purl` output with the installed `hybdiv`; `deparse` identical to `R/` for the ten functions used.
- Re-obtained: correlation 0.8587, 3 shared; GD 0.3281 / 0.3209 (expected 0.3210) / 0.3296; $H_o$ 0.3617 = 0.3281 + 0.0336; drift 0.5971 / 0.6116 / 0.3458 against 0.5987 / 0.6131 / 0.3487.
- Freeze hashes (html, typ) equal the md5 of the current qmd. Download script exits 0 in a fresh directory.
- Not run: a book render. Not checked: literature attributions, Falconer and Mackay chapter locators, PDF output.
- Working tree note, not a chapter finding: `book/Rplots.pdf` (tracked) shows as modified, mtime 18:16:53 on the review day. None of this panel's commands that wrote graphics ran in `book/` (its plots went to the session scratchpad, later than that time). Cause not established; left untouched; check before committing.

## Counts

Critical 0, Major 0, Minor 11 (00-P1 to 00-P11).
