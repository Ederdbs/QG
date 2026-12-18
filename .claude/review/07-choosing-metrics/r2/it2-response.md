# 07-choosing-metrics -- round 2, iteration 2, writer's response

Scratch knit of the edited qmd (`.../scratchpad/it2fix/ch.Rmd`, `knitr::knit`, no Quarto): exit 0, every `stopifnot()` passes, including the two added (N_e,par <= n_lines_used on the cached file; the two drop-in seeds return the same N_e,par to 1e-3). `make_downloads.R` run.

| ID | Status | What changed |
|---|---|---|
| 07-D8 | fixed | Paragraph after `tbl-choosing-dropin-live`: the run of @sec-defast-restrictions is now described as the same teaching scale, same floor 30, same itermax 300, differing in budget (1 % vs 0.5 %), cap (ceiling(4n/L) = 5 vs 6), NP (100 vs 500), pool_tol (0.05 vs none) and seed (7 vs 1, 2) -- read from `10b:6-10` and `10b:850-935`; "agreement in direction between two settings of one dataset, not across scales". States that the two seeds return the same N_e,par (asserted `< 1e-3` in the chunk; the realised loss differs), so the floor is tested against one value. Chunk caption ends "two seeds that return the same N_e,par". The sentence "floor of 50 cannot be met ... under a cap of 6 uses" replaced: 120 slots over 50 lines give N_e,par <= 48 (computed inline from `n_sel`, `ctx$n_lines`) for any plan, the cap plays no part. |
| 07-M13 | fixed | Caption of `tbl-choosing-recommendation` names the number of lines used as a third exception (neither redundant nor expensive) with the reason it is not listed: N_e,par never exceeds it (equality only for even use). Body (Finding 3, after the N_e,par / MAF sentence) gives the same reason, Cauchy-Schwarz, checked on the cached column (`stopifnot(all(red$Ne_parents <= red$n_lines_used + 1e-8))`), and states that whether the count adds anything at fixed N_e,par is not tested. The reason is mine, not a finding of the cached analysis; it relies on the cached column being the count of distinct lines (the file does not document it; the inequality holds on all rows). |
| 07-M14 | fixed | Introduction now counts what the section "At validation" lists: two inside the optimiser, four at validation (two computed on the plan, status number, monitoring item), A-NE separately. |

## Owed to other chapters (recorded, not edited)

- `09:749-752` says the line route "is slower per call at N = 2,500, n = 50"; 07 reads the cached 6.9 against 10.0 us at n = 50 as "not an ordering". 09 owner to reconcile.
- `11:90-93` "three at validation, marker alleles retained, the within/between-pool decomposition and N_s" no longer matches 07's grouping (four at validation: alleles, decomposition, N_s, monitoring item; A-NE separate).
