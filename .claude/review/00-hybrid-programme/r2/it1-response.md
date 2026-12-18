# 00-hybrid-programme -- round 2, iteration 1 -- response

## Writer

Prose only; no chunk code changed. Checked by a knit of the edited chapter in the scratchpad (`writer/ch00.md`, every inline value renders) and by `writer/w.R`.

| ID | Status | Note |
|---|---|---|
| 00-D1 | fixed | Quotes @eq-mating-gca as 04e prints it: $\bar v_k$ = tester frequency (pool-B lines in the factorial, not pool B), $\delta u_{ik} = u_{ik} - \bar u_k$ with the mean named; $p_{Bk}$ only for testers = all of pool B (05b's case); the chunk's halves "each with its own $\bar v_k$". With $a_k$ added, the 04e form reproduces the factorial row effects to 4.4e-13 (`w.R`). |
| 00-D2 | fixed | Model declared where $a_k, d_k$ first appear: @eq-het-genotypic-value, additive + dominance within locus, no epistasis; per-locus value $a_k(u+v-1) + d_k(u+v-2uv)$, homozygotes $\pm a_k$, heterozygote $d_k$ (also fixes the scale 02b cites). The epistasis counterexample (row effect $\eta\,\delta u_{ik}\bar v_l$) is stated; "and no epistasis" added at the result; 00:72-74 now names the model. |
| 00-D3 | fixed | Wrong mechanism replaced by the exact expression $\mathrm{cor}(h+g^{(1)},h+g^{(2)}) = (\sigma_{12}+\mathrm{var}h+\kappa_+)/\sqrt{(\sigma_1^2+\mathrm{var}h+\kappa_++\kappa_-)(\sigma_2^2+\mathrm{var}h+\kappa_+-\kappa_-)}$; with equal variances $\kappa_- \neq 0$ raises it and, at $\kappa_-=0$, it falls iff $\mathrm{var}h+\kappa_+<0$. Identity checked on the chapter's g1, g2 with a random additive draw (seed 99): both sides 0.9822258. |
| 00-D4 | fixed | DH has no heterozygous locus; selfing reaches $F=1$ only in the limit, $(1-(1/2)^6)^{100}$ = 0.207 computed inline; A2 named as the idealisation behind $GD_{WI}=0$, $F_{(ab)}=f^L_{ab}$, approximate for selfed lines. |
| 00-D5 | fixed | Recycling rule stated as the assumption of the S4-to-next-cycle link (`run_cycles()`); testcross-merit recycling (00's own description, the tester-based scheme, @sec-alphasimr's loop with commercial set from the last cycle only) named as the alternative under which S4 founds no later pool. Caption states the rule. |
| 00-D6 | fixed | 00:325-326 no longer says S3/S4 truncate on merit: S3 per-se selection, S4 selection on predicted merit "with or without the budget $\alpha_{\max}$". |
| 00-D7 | fixed | Ledger now described as 08 does: external, cached, not regenerable here; each stage re-based on its own same-size baseline, shares of a sum of re-based losses that do not add, not end-to-end (@sec-stages-ledger). |
| 00-D8 | fixed | (a) survivor-sample limit and that the start values are era-0; (b) "Weir and Cockerham fixation index ... as computed by PLINK", declared not the book's $F_{ST}=GD_{BS}/GD_T$ and not read on its scale; later "did not rise with the fixation index"; (c) SS $H_e$ 0.278 to 0.281 with the extreme-tail share +20.76 % to 22.3 % (Kadoumi Results, scratchpad `kadoumi.txt` l. 89). |
| 00-D9 | fixed | "cite @comstock1949, with three later papers, for its outcome: a distinct heterotic structure and increased differentiation" (refcheck wording); the title-only disclosure moved to a footnote. |
| 00-D10 | fixed | A5 bullet no longer asserts neutrality (points to the next paragraph) and limits linkage equilibrium to the founding draw, not after A3 recycling. |
| 00-D11 | fixed | $s_i$ = probability "identical in state", $F_i$ declared the *molecular* $F_i$; the IBD reading is shown false with expected $s_i = (1+\overline{p_b^2+q_b^2})/2$ = 0.818 (inline, from `ibs_base`). @sec-hp-inbreeding names "the molecular $F_i$" (IBS, no base). |
| 00-D12 | fixed | $F_{hom}$ described as one minus the mean over base-polymorphic markers of $p_kq_k/(p_{0,k}q_{0,k})$ (@eq-era-fhom), "not the ratio of the mean heterozygosities"; "reads the per-marker expected heterozygosities". |
| 00-D13 | fixed | "near twice" replaced by the exact $F^{\text{btw}}_{ST}/F_{ST} = 2 - F^{\text{btw}}_{ST} \in [1,2]$ for equal pool weights (every A x B set), near 2 only at weak divergence (@eq-stages-fst-ratio). Recomputed on 00's hybrids: ratio 1.8142230 = 2 - 0.1857770. |
| 00-D14 | fixed | Caption: "grey: the two steps that act on A x B crosses, testing in cross (not one of the four stages) and S4". Triangles/alt text left to quant-editor as ruled. |
| 00-M1 | fixed | 00:72-74 rewritten: divergence can raise expected heterosis (defined) only through dominance loci; under neutral divergence it does not, the between-pool term gaining what the shared term loses (@sec-heterosis); alignment pointer @sec-heterosis-alignment. |
| 00-M2 | fixed | Complete-factorial heterozygosity $p_{Ak}q_{Bk}+p_{Bk}q_{Ak}$ exceeds $2\bar p_k\bar q_k$ by $(p_{Ak}-p_{Bk})^2/2$: departure at every marker with differing frequencies and at no other; "in general" added. Identity residual 1.7e-16 (`w.R`). |
| 00-M3 | fixed | Now "the $GD_{BS}$ of the selected hybrids, over their parent lines weighted by use, is higher at the last cycle than at cycle 0 in every run ..., though not in every cycle of every run". Recounted from the four `cycles_*.csv`: end > start 15/15, 10/10, 15/15, 4/4; monotone 14, 5, 15, 3. |
| 00-M4 | fixed (prose part) | After `hp-f-hybrid`: the deviation is reported inline ("exactly 0", computed) and $\theta_S = \mathbf w^\top\mathbf f^L\mathbf w$ (@eq-collapse-theta, $w_a$ = slots / $2n_{sel}$) is stated. The no-selfing recursion is now in the prose with its symbols defined ($c_t$, $c_{t-1}$ within plant, $c_0=0$, $c_{-1}=-1$, $\mathbb E[H_t]/H_0 = 1-c_{t+1}$), derivation checked by hand. The chunk-comment part is the programmer's. |
| 00-M5 | fixed | Provenance disclosures (comstock1948/griffing1956, comstock1949, eding2001) moved to footnotes, which the style checklist reserves for provenance; the 11-corpus window remark removed. |
| 00-M6 | fixed | Pointers at first use: inbreeding coefficient (@sec-hp-inbreeding), IBD (@sec-hp-ibd), drift (@sec-hp-drift), $H_e$ (@sec-hp-popgen); the fixation index of Kadoumi points to @sec-hp-inbreeding. Heterosis defined at first use (F1 minus mid-parent, @eq-het-value); dominance effect defined with the model. $H_t$ is now "the Hardy-Weinberg heterozygosity (the $H_e$ of @eq-hp-gd) ..., random under drift", $\mathbb E$ over replicate histories. $\bar p_k$ defined once as the frequency in a set $S$, consistent with 00:398. |
| 00-M8 | fixed | S2 row: @sec-sizing, @sec-mating, @sec-stages. 05b not added: its S2 mention (05b:1433-1434) is a pointer to the criterion set out in @sec-stages, not a treatment. |
| 00-M9 | fixed | `### Drift and effective size {#sec-hp-drift}`. 11b's retarget stays with 11b. |
| 00-M10 | fixed | Prose now cites @tbl-catalogue-bias for the Monte Carlo check of the formula and says the random subsets here serve only as the reference for the selected subset. Chunk unchanged (not a D fix; its random mean is the reference the selected subset is read against). |
| 00-M11 | fixed | "Most theory ..." replaced by "The theory ... that this book draws on". |
| 00-B1 | fixed | = 00-D9. |
| 00-B2 | fixed (hedged) | Now "the same correction, for alleles alike in state in the founders, that @eding2001 make", with a footnote: taken from their abstract, full text not read, exact form unverified; the equation is derived and checked by the chunk. |
| 00-B3 | fixed (hedged) | Footnote: notation attributed to @griffing1956, paper not read, attribution unverified. |
| 00-B4 | fixed (hedged) | Same footnote for @comstock1948 (already declared; moved out of the running text). |
| 00-C1 (00 part) | fixed | Through 00-D1: 00 now prints 04e's $\bar v_k$, $\bar u_k$. 04e and 05b parts not edited (owed). |
| 00-C2 (00 part) | fixed | Through 00-M9. 04, 04c, 11b parts owed. |
| 00-C3 | fixed | Through 00-D13. |
| 00-C5 (00 part) | fixed | Through 00-D2: 00 fixes the $\pm a_k$ scale where $a_k$ first appears, so 02b:540-543's citation is now true; 02b may still prefer to cite 04e/05b. |
| 00-C6 | fixed | Through 00-D10. |
| 00-C7 (00 part) | fixed | Through 00-M8. 04e's S3 label owed to 04e. |
| 00-C9 (00 part) | fixed | Through 00-M10. |

Not done by the writer: `Rscript book/scripts/make_downloads.R` was not run (it must run from the repo root, and this session runs R only from the scratchpad); `book/downloads/00-hybrid-programme.R` is therefore stale against the prose and must be re-purled with the programmer's chunk changes (00-M7, the M4 comment), followed by a re-render of 00 (html + typst).

## Programmer

Chunk code changed in `hp-gca-tester`, `hp-heterozygosity` and `hp-drift` (comment only). No chunk added, removed or relabelled; no figure touched, nothing orphaned. Prose unchanged. Checked in scratchpad `prog00/`: `knitr::knit` of the edited chapter (0 `## Error`, every inline value renders) and `purl` + `source` (all `stopifnot()` pass, echoes unchanged: correlation 0.859, `gca_err` 3.7e-13, drift expected no-selfing 0.6131). `make_downloads.R` rerun from the root: `git status` shows only `book/00-hybrid-programme.qmd` and `book/downloads/00-hybrid-programme.R` changed (plus the pre-existing `.claude/` edits). Re-render of 00 (html + typst) still owed.

| ID | Status | Note |
|---|---|---|
| 00-R1 | fixed (writer, 00-D8) | Survivor-sample limit and era-0 start values at 00:423-428; SS $H_e$ 0.278-0.281 with the MAF < 0.05 share +20.76 % at 00:421-423. Matches the finding. |
| 00-R2 | fixed (writer, 00-D12) | 00:682-686 now defines $F_{hom}$ as one minus the mean over base-polymorphic markers of $p_kq_k/(p_{0,k}q_{0,k})$, @eq-era-fhom, "not the ratio of the mean heterozygosities" -- what `freq_metrics()` computes. |
| 00-R3 | fixed (writer, 00-D10) | A5 bullet 00:29-34: neutrality deferred to the next paragraph, linkage equilibrium limited to the founding draw. Matches 05's A5. |
| 00-R4 | fixed | `hp-heterozygosity` now asserts `gp[["F_ST"]] == theta_decompose(GL, pool, fL)[["Gst_Nei"]]` (independent route, not the tautological `GD_BS/GD_T` of the same function) and `Fst_Wright / Gst_Nei == 2 - Fst_Wright` (@eq-stages-fst-ratio), both at `tol_id`. Values: $F_{ST}$ 0.1024003 on both routes, $F^{\text{btw}}_{ST}$ 0.185777, ratio 1.814223. The prose already states the identity (writer, 00-D13); no inline number added. |
| 00-R5 | fixed | Dismissed by the verdict as not a defect; the one-line assertion `GD_T == GD_WI + GD_BI + GD_BS` (tol_id) was added anyway because the text states the identity (00:482). Residual 0. |
| 00-R6 | fixed (assertion only) | `Ns <- status_number()` on all 625 hybrids and on `S_div`, asserted in [1/2, 1]: 0.7442, 0.7458. This fails if `f` is ever centred. No inline value: the verdict dismissed the finding and the prose derives the bound. |
| 00-R7 / 00-M7 | fixed | `stopifnot(gca_err < 1e-10)` -> `isTRUE(all.equal(g1, row_eff, tolerance = tol_id))`. `gca_err` stays as the printed deviation. Mean relative difference 3.2e-14 vs `tol_id` 8.9e-13; a 1e-6 perturbation of `g1` fails the check. |
| 00-R8 | fixed (writer, 00-D8b) | 00:412-416: "Weir and Cockerham fixation index ... as computed by PLINK", declared not the book's $GD_{BS}/GD_T$ and not read on that scale. |
| 00-R9 | fixed (writer, 00-M1); part withdrawn | 00:76-82 gives the missing step (the between-pool term gains what the shared term loses) and the alignment pointer. The second bullet of R9 (the condition "$d_k$ independent of the frequencies") is withdrawn. For a fixed $d_k$ and independent neutral drift of both pools from $p_{0k}$, $\mathbb E[p_{Ak}q_{Bk} + p_{Bk}q_{Ak}] = 2p_{0k} - 2p_{0k}^2$ locus by locus, so expected heterosis is invariant for any fixed $d_k$. The condition is not needed for the sentence as written. |
| 00-R10 | contested (not changed) | Dismissed by the verdict: the single draw is declared at 00:194-196, and the 20-draw range (0.747-0.941) was optional. Adding it would add prose beyond what a code change forces. |
| 00-R11 | fixed (writer, 00-D1) | 00:145-154 quotes @eq-mating-gca with $\bar v_k$ = testers' frequency and $\delta u_{ik} = u_{ik} - \bar u_k$, as 04e prints it. |
| 00-R12 | contested (not changed) | Dismissed by the verdict (the values match the source). A shared `book/data` file would touch 11 and 04f, outside this chapter. As an external quotation it would also need a provenance label under criterion 9. The values stay typed and quoted from @kadoumi2025. |
| 00-M4 (code comment) | fixed | The `hp-drift` comment now uses the prose symbols only: $c_{t+1} = (1 - 1/n)c_t + (1 + c_{t-1})/(2n)$, $c_{-1} = -1$, $c_0 = 0$, `c_t` holding $(c_{t-1}, c_t)$, $\mathbb E[H_t]/H_0 = 1 - c_{t+1}$. `within_t` is gone. The `hp-f-hybrid` echo comment is now true: the prose reports the deviation ("exactly 0") and $\theta_S = \mathbf w^\top\mathbf f^L\mathbf w$. |
