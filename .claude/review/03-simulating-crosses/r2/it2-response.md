# 03-simulating-crosses -- response, round 2, iteration 2

Chapter md5 after the pass `50a20cbe36b610b606215a5eb7322d23` (judged text `8622bd3d`).
Checks: scratch knit of the whole chapter with `book/_common.R` against the installed
`hybdiv` (0 functions differ from the working-tree `R/`), no error; the regenerated download
script run in an empty directory, exit 0. No `R/` change. Quarto render, `docs/` and freeze
not run.

| ID | Status | What changed / evidence |
|---|---|---|
| 03-D20 | fixed | @sec-sim-divergence: the general-$d$ excess is now $\sum_k d_k(\tilde p_{Ak}-\tilde p_{Bk})^2$ ($d_k\in\mathbb R$), $\tilde p_{Ak},\tilde p_{Bk}\in[0,1]$ declared as the reference-allele frequencies over the $n_A$, $n_B$ sampled lines (the $\tilde p$ of 90 with equal line usage), set apart from the Beta draws of @eq-balding-nichols; 05b's $p_{Ak}$ identified with them. The rise in expectation is given by $E[(\tilde p_{Ak}-\tilde p_{Bk})^2\mid p^*_k]=2p^*_kq^*_k[F_{BN}+(1-F_{BN})/n_A]$ ($n_A=n_B$), for $d_k>0$ fixed independently of the draw. Chunk `divergence-trade` asserts, marker by marker over the crosses counted on `L`, excess = $(\tilde p_{Ak}-\tilde p_{Bk})^2$ (dev. 1.1e-16) and its mean = $2GD_{BS}$ (2.8e-17). The expectation, scratch Monte Carlo ($p^*$ = 0.3, n = 25, 1e6 draws, seed 10): 0.024836 vs 0.024864 at $F_{BN}$ 0.02, 0.17790 vs 0.17808 at 0.40 (both within 1 s.e.); not asserted in the chapter. |
| 03-M28 | fixed | @sec-sim-lines: $p_{Ak},p_{Bk}$ in $(0,1)$ with probability one in the model, in $[0,1]$ as computed (`rbeta()` returns exactly 1 for some draws). Chunk `divergence-conditional` asserts `any(... == 1)` for pool A at seed 1, largest grid $F_{BN}$ (3 draws; its own `set.seed()`, after the `identical()` check; later draws seed themselves). |
| 03-M29 | fixed | New requirement *Pool columns* in @sec-sim-contract; chunk `stage1-unchecked-inputs` exchanges `a` and `b` in every second row, with `fL`: no error or warning, $GD_{BS}$ below 1 % of its value (9.8e-6 vs 0.0336), $\theta_{AB}$ differs. No number cited in prose beyond the asserted 1 % bound. |
