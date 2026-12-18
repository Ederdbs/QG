# 00-hybrid-programme -- round 2 -- writer response to it2-verdict (00-M12, 00-M13) and editor (00-E2)

Scope: exactly 00-M12, 00-M13, 00-E2. 00-E1 (chunk code, programmer) and 00-E3 (owner 90) not touched.
No chunk code changed. `Rscript book/scripts/make_downloads.R` re-run from the repo root (all ok).
Nothing committed, no render.

| ID | Status | Change |
|---|---|---|
| 00-M12 | fixed | SS $H_e$ now read as endpoints plus range: "was 0.278 in the earliest era and 0.281 in the latest, and between 0.272 and 0.290 over the five eras" (Table 2 of @kadoumi2025, SS row: 0.278, 0.284, 0.272, 0.290, 0.281, re-read from `kad.xml`). The MAF tail is now "reached 22.3 % of markers in the latest era", and the ambiguity is stated, not copied: "The authors give that rise as "20.76 %" without saying whether it is relative (a start near 18.5 %) or in percentage points (a start near 1.5 %)." (22.3/1.2076 = 18.47; 22.3 - 20.76 = 1.54; source sentence `kadoumi.txt` l. 89.) |
| 00-M13 | fixed | The relative clause moved onto $s_i$: "$s_i = (1 + F_i)/2$, so $s_i$ is 1 for an inbred line and 0.5 for an individual heterozygous at every marker (@sec-f-molecular), with $F_i$ the *molecular* inbreeding coefficient of @sec-hp-inbreeding (the fraction of markers at which $i$ is homozygous)." |
| 00-E2 | fixed | Local symbols renamed in 00 only; 90 untouched. $h_i \to g^{\text{add}}_i$ (additive part of the GCA; same $g$ family as $g^A_i$ at 00:121 and $g^{(1)}, g^{(2)}$, no clash with 90's $h_i$, heterozygous fraction). $\kappa_\pm \to C_\pm$ (no clash with 90's panel $\kappa$). $\eta \to \zeta$ (epistatic coefficient; no clash with 90's $\eta_{ij} = 1 - f_{ij}$). Freeness checked by grep over `book/*.qmd`: `\zeta`, `C_\pm`/`C_+`/`C_-` and `g^{\text{add}}` occur nowhere else. $g^{a}_i$ (the editor's example) was not used: it differs from 00's own $g^A_i$ (whole GCA of a pool-A line, 00:121; 90's GCA symbol) by case only. The D3 identity with the new names was re-verified numerically (random vectors, seed 1: both sides 0.3833538, `all.equal` TRUE). |

## Programmer response (quant-Rwrite): 00-E1

| ID | Status | Change |
|---|---|---|
| 00-E1 | fixed | `fig-hp-cycle`, `book/00-hybrid-programme.qmd:324`: `loss(13, 58.5); loss(13, 5.5)` -> `loss(80, 61); loss(80, 3)`, the editor's proposal. Both triangles now sit on the horizontal dashed recycling segments, away from the S1 boxes. Chunk body drawn in the scratchpad at 6.5 x 4.4 in (PNG at 150 dpi, the HTML `fig-dpi`; PNG at 300 dpi; PDF). Label extents from `strwidth()`: the recycling labels span x 19.4-62.6, triangles at x = 80 +/- 1.3, so the gap is about 16 x-units; no overlap with S4, the trial box or the commercial-F1 label (visual check). The alt text "Red triangles mark S2, S3, S4 and the two recycling paths; S1 and the trial box carry none" is true for the drawing; caption unchanged. `make_downloads.R` re-run from the repo root (all ok); the set of modified files is unchanged, and only `book/downloads/00-hybrid-programme.R` picks up the line. Nothing rendered or committed; `fig-hp-cycle-1.png` in `_freeze`/`docs` stays stale until the close re-render (label unchanged, no orphans). |
