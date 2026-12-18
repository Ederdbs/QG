#' # Advanced selection: structure, bounds and scale {#sec-advanced}
#' 
# 10b-advanced-selection -- standalone script of the chapter 10b-advanced-selection.qmd
# Book: https://ederdbs.github.io/QG/10b-advanced-selection.html
#
# Reproduces every analysis of the chapter, in order; the chapter text is kept
# as comments (#') so the script reads as the chapter does.
#
# Requirements: R >= 4.1 and the 'hybdiv' package (this repository's root):
#   install.packages('remotes'); remotes::install_github('Ederdbs/QG')
# It also calls 'highs', 'knitr', 'quadprog': install.packages(c('highs', 'knitr', 'quadprog'))
# Run it top to bottom in an empty working directory.

library(hybdiv)
set.seed(2026)

# The teaching scale, the default of the live examples: small enough that a
# full render takes minutes, large enough that none of the identities hold by
# accident. Chapters that need another scale set it in their own chunks. The
# production scale is n_pool_A = n_pool_B = 71 and m = 25000; see the note in
# each chapter where the difference matters.
book_cfg <- utils::modifyList(
  hybdiv::sim_config,
  list(n_pool_A = 25, n_pool_B = 25, m = 2000, seed = 1)
)

# Paths to the cached artefacts, so chapters never guess.

# Rounded table helper, used wherever a metric panel is printed.
fmt <- function(x, digits = 4) {
  # A matrix must become a data frame first: `x[num] <- lapply(...)` on a
  # matrix recycles the logical over the flattened array and assigns a list
  # back, silently turning the matrix into a list.
  if (is.matrix(x)) x <- as.data.frame(x)
  if (is.data.frame(x)) {
    num <- vapply(x, is.numeric, logical(1))
    x[num] <- lapply(x[num], round, digits)
    x
  } else round(x, digits)
}

# A value in scientific notation for inline prose, as a complete math span. A
# numeric inline value that small or large leaves knitr as bare TeX,
# `4\times 10^{-13}`, from which Pandoc drops `\times 10` (the book printed
# 4^{-13}); a string passes through untouched. Not for use inside $...$.
fmt_sci <- function(x, digits = 2) {
  s <- sprintf("%.*e", digits - 1, x)
  sprintf("$%s \\times 10^{%d}$", sub("e.*", "", s), as.integer(sub(".*e", "", s)))
}
stopifnot(identical(fmt_sci(c(3.7e-13, 9.96e-5)),
                    c("$3.7 \\times 10^{-13}$", "$1.0 \\times 10^{-4}$")))

# One palette for every live figure: the two heterotic pools get fixed colours
# (A blue, B amber, a colour-blind-safe pair); red marks the constraint or the
# loss; greys carry everything else. Chapters pass these instead of hex codes.
book_pal <- c(A = "#1f5f8b", B = "#d98e04", loss = "#b2182b",
              ink = "#14202b", mid = "grey45", light = "grey85")

# Cached artefacts (expensive sweeps) are fetched from the repository on first use.
.book_get <- function(dir, ...) {
  f <- file.path(dir, ...)
  if (!file.exists(f)) {
    dir.create(dirname(f), showWarnings = FALSE, recursive = TRUE)
    utils::download.file(paste0('https://raw.githubusercontent.com/Ederdbs/QG/main/book/', f), f, quiet = TRUE, mode = 'wb')
  }
  f
}
book_data <- function(...) .book_get('data', ...)
book_fig  <- function(...) .book_get('figs', ...)
ctx   <- fast_ctx(simulate_data(book_cfg))
n_sel <- 60
null  <- null_distribution(ctx, n_sel, B = 400, B_full = 60)
gd    <- null$gd_ref
am    <- 0.01
bench <- read.csv(book_data("search_benchmark.csv"))
scal  <- read.csv(book_data("search_scaling.csv"))
exg   <- read.csv(book_data("search_exact_gap.csv"))
anyt  <- read.csv(book_data("search_anytime.csv"))
bs    <- unique(bench[, c("scale", "N", "L", "n_sel", "cap")])
rownames(bs) <- bs$scale
modes <- c("hill", "anneal", "tempering")   # the three local-search modes
gd_se <- null$gd_sd / sqrt(400)       # Monte Carlo s.e. of the live gd_ref (B = 400)
# Rows of the cached benchmark whose own alpha exceeds the 1% budget (no tolerance).
over  <- bench[bench$alpha > am, c("scale", "method", "seed", "alpha")]
stopifnot(nrow(over) == 3, all(over$scale == "production"))   # the rows named in the text
# One column of one method at one scale, ordered by seed, so that two methods can
# be differenced seed by seed. The unit of replication in the file is the
# optimiser seed (1 to 3) on ONE simulated dataset per scale.
bv <- function(scale, method, col = "index") {
  x <- bench[bench$scale == scale & bench$method == method, ]
  x[[col]][order(x$seed)]
}
# Mean of the seed-wise differences of two methods and its s.e. over seeds. The seed
# number labels runs of different algorithms and couples no random numbers, so this is
# the difference of two means with the s.e. of two independent means, not a paired design.
bpair <- function(scale, m1, m2) {
  d <- bv(scale, m1) - bv(scale, m2)
  c(d = mean(d), se = sd(d) / sqrt(length(d)))
}
bmean <- function(scale, method)
  mean(bench$index[bench$scale == scale & bench$method == method])
bsec <- function(scale, method)
  mean(bench$secs[bench$scale == scale & bench$method == method])
# Rank by mean index WITHIN its own group. Capped rows solve a strictly harder
# problem and are never ranked against uncapped ones.
# A named vector as a two-column table: integer-valued entries without decimals,
# the others at a common number of decimals.
kv <- function(x, digits = 4)
  data.frame(quantity = names(x),
             value = ifelse(x == round(x), sprintf("%d", as.integer(round(x))),
                            formatC(x, format = "f", digits = digits)),
             row.names = NULL)
brank <- function(scale, method) {
  grp <- unique(bench$method[bench$scale == scale])
  grp <- grp[grepl("_cap$", grp) == grepl("_cap$", method)]
  v <- vapply(grp, bmean, numeric(1), scale = scale)
  c(rank = unname(which(names(sort(v, decreasing = TRUE)) == method)),
    n = length(grp))
}

#' 
#' @sec-combinatorial measures a warm-started differential evolution (DE) against
#' greedy sweeps of increasing density (@sec-combinatorial-grid) and ends with a
#' strategy table that sends the reader to a swap-based local search before the DE
#' (@sec-combinatorial-strategy); the local-search indices it quotes are read from
#' this chapter's cached benchmark, and the search itself is run here. The problem
#' is not a black box. This chapter names its structure and spends it: on cheaper
#' moves, on a Lagrangian bound that is a bound where a grid construction was not
#' (@sec-bound), on the approximation guarantees that do and do not apply, and on
#' an oracle that measures, at one small size, how far a heuristic is from the
#' optimum.
#' 
#' The target throughout is the scale the method has to survive: **200 hybrids
#' chosen from 10,000**, a full factorial of 100 by 100 lines: two heterotic pools
#' of a hundred inbred or doubled-haploid lines each, every cross between them a
#' candidate. That size is a benchmark choice, made so that a cost curve spans a
#' range of $N$; it is not a survey of programme sizes.
#' 
#' That is a different -- and deliberately larger -- "production scale" from the
#' "package production scale" @sec-combinatorial uses to count dimensions: the
#' real dataset this package was written for, 71 + 71 lines and $N = 5041$
#' candidates. (@sec-combinatorial also quotes this chapter's two benchmark scales,
#' by name, and the cached run at $N = 3{,}600$ from 120 lines, which is where its
#' encoding measurement was made.) Here it is the 100 + 100 factorial the
#' scaling study and the head-to-head benchmark are run at, because a cost curve
#' needs a span of $N$ wider than one point provides. They are not
#' interchangeable: every per-evaluation cost and every memory figure in
#' this chapter is at $N = 10{,}000$.
#' 
#' In order, the chapter finds the following, each with its limits where it is
#' presented. The structure (@sec-advanced-facts) gives convexity and an $O(L)$ swap, and
#' the approximation guarantees it suggests apply to none of the runs. A swap-based local
#' search is ahead of a warm-started DE at equal wall-clock, and its margin over a greedy
#' sweep depends on how many values of the index weight the sweep has (@sec-advanced-lsvsde);
#' under a per-line cap the search routes mostly return their starting plan. The Lagrangian bound replaces an
#' invalid construction (@sec-bound); a large converged gap is not unspent search, and the
#' oracle proves optimality only at $N = 36$ (@sec-oa). At $N = 10{,}000$ the $f$-free subset
#' of the package is what runs, nothing is certified, and the capped problem has an exact
#' solution (@sec-scaling, @sec-advanced-headtohead). A route table and a protocol close the
#' chapter. The scales, the replication, the two draws of the reference and the evaluation
#' budgets that the numbers below depend on are fixed in @sec-advanced-conventions, placed
#' before the first benchmark number is quoted.
#' 
#' **What has to be in hand**, beyond @sec-combinatorial's three objects, is the
#' line-level route: `fast_ctx()` adds `ctx$parents`, the $N \times 2$ matrix of
#' parent indices, to a context that already carries `ctx$fL`, the $L \times L$
#' coancestry *between lines*. Everything in this chapter that scales is a
#' function of those two and of nothing else.
#' 
## -----------------------------------------------------------------------------
#| label: contract
c(candidates_N = ctx$N,
  lines_L      = ctx$n_lines,
  hybrids_kept = n_sel,
  budget_pct   = 100 * am,
  gd_ref       = gd,
  f_MiB        = as.numeric(object.size(ctx[["f"]])) / 2^20,
  fL_MiB       = as.numeric(object.size(ctx$fL)) / 2^20)

#' 
#' The assumptions are @sec-combinatorial's, unchanged and worth restating because
#' two of them are load-bearing here: parent lines are homozygous, which is what
#' makes $f_{ij}$ a function of the four parental coancestries and hence collapses
#' the problem to $L$ dimensions (@sec-collapse); and `f` is molecular coancestry
#' in $[0, 1]$, not a centred relationship matrix, which is what makes it a Gram
#' matrix with the properties @sec-advanced-facts needs.
#' 
#' ## Three facts about this problem {#sec-advanced-facts}
#' 
#' Everything below follows from three properties of the problem, each of which takes
#' three lines to check. The first, the Gram form of `f`, is stated in
#' @sec-sim-assumptions and checked there numerically (and @sec-era-step7 asserts the
#' related form $\mathbf{f} = \tfrac12 + 2\mathbf{Z}\mathbf{Z}^\top/m$, $\mathbf{Z} = \mathbf{X} - \tfrac12$); here it is
#' used for convexity. The second and third, the submatrix sum and the matroid, are
#' stated here for the first time.
#' 
#' ### `f` is a Gram matrix {#sec-advanced-gram}
#' 
#' Molecular coancestry is
#' $f_{ij} = \frac{1}{m}\sum_k [x_{ik}x_{jk} + (1-x_{ik})(1-x_{jk})]$, which is an
#' inner product of the stacked vectors $[\mathbf{x}_i;\, \mathbf{1}-\mathbf{x}_i]$.
#' So `f` is not merely symmetric, it is a **Gram matrix**, exactly:
#' 
## -----------------------------------------------------------------------------
#| label: gram-check
V  <- cbind(ctx[["X"]], 1 - ctx[["X"]])
ev <- eigen(ctx[["f"]], symmetric = TRUE, only.values = TRUE)$values
# negative type: a' psi a = -2 a' f a <= 0 for any a summing to zero (psi = f_ii + f_jj - 2 f_ij)
set.seed(1)
a0  <- rnorm(ctx$N); a0 <- a0 - mean(a0)
psi_all <- outer(diag(ctx[["f"]]), diag(ctx[["f"]]), "+") - 2 * ctx[["f"]]
qa  <- drop(crossprod(a0, psi_all %*% a0))
stopifnot(isTRUE(all.equal(ctx[["f"]], tcrossprod(V) / ctx$m, tolerance = 1e-12)),
          min(ev) > -1e-10 * max(ev),     # positive semi-definite up to rounding
          isTRUE(all.equal(qa, -2 * drop(crossprod(a0, ctx[["f"]] %*% a0)))), qa < 0)
c(max_abs_difference = max(abs(ctx[["f"]] - tcrossprod(V) / ctx$m)),
  min_eigenvalue     = min(ev),
  min_over_max_eig   = min(ev) / max(ev))

#' 
#' The check is the whole argument, and the chunk asserts it: the difference is
#' zero to rounding, and the smallest eigenvalue is zero to the eigensolver's own
#' rounding -- its sign is arbitrary, `r round(-log10(abs(min(ev) / max(ev))))`
#' orders of magnitude below the largest eigenvalue. A negative eigenvalue large enough to see on that scale
#' would mean `f` had been centred, rescaled, or built on the wrong marker
#' coding -- and every method in this chapter would silently lose its
#' justification.
#' 
#' Two consequences carry the rest of the chapter. First, $\mathbf{c}'\mathbf{f}\mathbf{c}$
#' is a **convex** quadratic, so the diversity budget is a convex constraint --
#' which is what makes the exact method of @sec-oa possible at all. Second,
#' $\psi_{ij} = f_{ii} + f_{jj} - 2f_{ij}$ (not the distance $1 - f_{ij}$ of E-NE (entry-to-nearest-entry) and A-NE
#' (accession-to-nearest-entry), @sec-notation) is a squared Euclidean distance, hence a
#' distance of **negative type**: $\sum_{i,j} a_i a_j \psi_{ij} \le 0$ for every real
#' vector $\mathbf{a}$ with $\sum_i a_i = 0$. Here the sum equals
#' $-2\mathbf{a}'\mathbf{f}\mathbf{a}$, which is non-positive because $\mathbf{f}$ is
#' positive semi-definite (asserted in chunk `gram-check` for one random $\mathbf{a}$,
#' `set.seed(1)`). It is not a metric (it can violate the triangle
#' inequality), so results that need a metric do not transfer. Negative type is the
#' hypothesis under which @cevallos2016 give a polynomial-time approximation scheme
#' (PTAS) for the sum of pairwise distances under a *single* matroid constraint (a
#' matroid is defined in @sec-advanced-matroid); the
#' constraint set here is larger (an intersection of three matroids, @sec-advanced-matroid), and the index enters as an extra modular
#' term, so that result is not shown to cover this problem.
#' 
#' ### Maximising diversity is minimising the submatrix sum {#sec-advanced-maxsum}
#' 
#' $\theta_S = \frac{1}{n^2}\sum_{i,j \in S} f_{ij}$ (@eq-catalogue-theta;
#' @cockerham1967), and at fixed $n$ the normaliser is a constant:
#' 
## -----------------------------------------------------------------------------
#| label: submatrix-sum
s <- sel_greedy(ctx, n_sel, w = 1)
stopifnot(isTRUE(all.equal(theta_group(s, ctx) * n_sel^2, sum(ctx[["f"]][s, s]),
                           tolerance = 1e-12)))
# the max-sum identity of @eq-advanced-maxsum, below
fS  <- ctx[["f"]][s, s]
psi <- outer(diag(fS), diag(fS), "+") - 2 * fS
stopifnot(isTRUE(all.equal(sum(psi[upper.tri(psi)]),
                           n_sel * sum(diag(fS)) - n_sel^2 * theta_group(s, ctx),
                           tolerance = 1e-12)))
c(theta_times_n2 = theta_group(s, ctx) * n_sel^2,
  submatrix_sum  = sum(ctx[["f"]][s, s]),
  difference     = theta_group(s, ctx) * n_sel^2 - sum(ctx[["f"]][s, s]))

#' 
#' So the objective of the greedy score of @sec-combinatorial, $\omega\,\bar u_S - \theta_S$,
#' is, up to the positive constant $n^{-2}$, $n\omega \sum_{i \in S} u_i -
#' \sum_{i,j \in S} f_{ij}$. Here $u_i$ is the index of hybrid $i$ (index
#' standard deviations), $S$ a set of $n$ hybrids, $\bar u_S$ its mean, and
#' $\omega \ge 0$ the index weight of @sec-notation, in units of group coancestry
#' per index standard deviation. The first term is **modular**; the second is
#' **submodular**, because $f_{ij} \ge 0$ makes the marginal cost of adding a
#' hybrid, $f_{ii} + 2\sum_{j \in S} f_{ij}$, grow with the set. Writing the same thing through $\psi_{ij}$,
#' 
#' $$\sum_{i<j \in S} \psi_{ij} \;=\; n\,\mathrm{tr}(\mathbf{f}_S) - n^2\theta_S,$$ {#eq-advanced-maxsum}
#' 
#' with $\mathbf{f}_S$ the $n \times n$ submatrix of $\mathbf{f}$ on $S$ and
#' $\mathrm{tr}(\mathbf{f}_S) = \sum_{i \in S} f_{ii}$ (an identity of the definitions,
#' asserted in chunk `submatrix-sum`), identifies the pair sum $\sum_{i<j \in S}\psi_{ij}$ as the
#' **max-sum diversification** objective of @borodin2017. The objective of the greedy score is that
#' problem plus a second modular term: since $n^2\theta_S = \sum_{i,j \in S} f_{ij}$, @eq-advanced-maxsum
#' gives $-\sum_{i,j \in S} f_{ij} = \sum_{i<j \in S}\psi_{ij} - n\,\mathrm{tr}(\mathbf{f}_S)$, so besides the
#' index the objective carries $-n\,\mathrm{tr}(\mathbf{f}_S)$. The trace is not constant over
#' selections: the diagonal $f_{ii}$ over the $N$ candidates of the live instance ranges over
#' `r fmt(min(diag(ctx[["f"]])), 3)` to `r fmt(max(diag(ctx[["f"]])), 3)`. The structure (modular terms
#' plus a pair sum of negative type) is unchanged, and the problem is the max-sum problem
#' of @borodin2017 only up to that term. I have not found it named
#' that way in the plant-breeding literature, and this book makes no claim about
#' what a systematic screen would find -- no such screen was run. The structural
#' identity is the load-bearing part, and it holds whether or not anyone has
#' written it down before.
#' 
#' The practical content of "fixed $n$" is worth spelling out: it is *only* at a
#' fixed set size that maximising gene diversity and minimising the submatrix sum
#' are the same instruction. Comparing $\theta$ across selections of different
#' sizes compares two different things, which is the same reason `gd_ref` has to
#' be resampled at the size actually being used (@sec-baseline).
#' 
#' ### The per-line cap is a partition matroid {#sec-advanced-matroid}
#' 
#' A **matroid** on a ground set $E$ (here the $N$ candidate hybrids) is a family of
#' "independent" subsets of $E$ that contains the empty set, is closed under taking
#' subsets, and satisfies an exchange property: if $I$ and $J$ are independent and
#' $|I| < |J|$, some element of $J \setminus I$ can be added to $I$ without leaving the
#' family. A *uniform* matroid calls independent every subset of at most $n$ elements; a
#' *partition* matroid splits $E$ into blocks and calls a subset independent when it has at
#' most $k_b$ elements in block $b$.
#' 
#' "No line may parent more than `max_use` of the selected hybrids" is one
#' partition matroid per heterotic pool (the blocks are the hybrids sharing a given line of
#' that pool). Together with the cardinality constraint (a uniform matroid) that is an
#' intersection of $p = 3$ matroids. An intersection of matroids is not itself a
#' matroid, so results stated for one matroid do not carry over to it.
#' 
#' The structure comes from the mating design, not from the mathematics. Every
#' candidate is a cross between one pool-A line and one pool-B line, so each
#' selected hybrid contributes exactly one use to a pool-A line and one to a
#' pool-B line, and the counts within each pool sum to $n$ by construction:
#' 
## -----------------------------------------------------------------------------
#| label: matroid-check
cnt <- line_counts(s, ctx)
stopifnot(sum(cnt[ctx$pool == "A"]) == n_sel, sum(cnt[ctx$pool == "B"]) == n_sel)
c(uses_pool_A     = sum(cnt[ctx$pool == "A"]),
  uses_pool_B     = sum(cnt[ctx$pool == "B"]),
  n_sel           = n_sel,
  distinct_A_used = sum(cnt[ctx$pool == "A"] > 0),
  distinct_B_used = sum(cnt[ctx$pool == "B"] > 0))

#' 
#' That is exactly the ground-set partition a partition matroid needs. It also
#' gives the feasibility condition for any cap $k_{\max}$ (the per-line cap of
#' @sec-combinatorial, `max_use` in the code) directly: a plan of $n$ crosses
#' exists under the cap only if $n \le L_A k_{\max}$ and $n \le L_B k_{\max}$, with $L_A$
#' and $L_B$ the numbers of lines in the two pools. In a programme the
#' cap is rarely chosen for theoretical reasons -- it is set by how many
#' seed-production fields a female line can support -- and the point of naming the
#' structure is that a constraint arriving from the field has a name, and the name
#' says which published results apply to it and which do not.
#' 
#' ::: {.callout-note}
#' ## Why naming the structure is worth a section
#' 
#' Three named properties buy three concrete things (@tbl-advanced-structure), and it is
#' worth being blunt about which is which.
#' 
#' | Property | What it buys | Worth in practice |
#' |---|---|---|
#' | `f` positive semi-definite | a convex constraint, hence valid gradient cuts and a Lagrangian bound that is valid when its relaxation is solved to convergence (@sec-bound) | **large** -- @sec-bound is a correction, not an ornament |
#' | submodular plus modular objective | $1 - 1/e$ under cardinality [@nemhauser1978], $1/(p+1)$ under $p$ matroids [@fisher1978]; a polynomial-time approximation scheme (PTAS) for negative-type distances under a single matroid [@cevallos2016], which is not the constraint set here | **small** -- worst-case bounds, and the measured gap to the bound is `r fmt(mean(bench$gap_pct[bench$scale == "book" & bench$method %in% c("hill", "anneal")]), 1)`% for the hill climber and the annealing at the benchmark book scale (@sec-advanced-conventions; `r fmt(mean(bench$gap_pct[bench$scale == "book" & bench$method == "tempering"]), 1)`% for tempering) |
#' | line collapse $\theta = \mathbf{w}'\mathbf{f}^L\mathbf{w}$ | memory $O(N^2) \to O(L^2)$, an $O(L)$ swap, and an $L$-dimensional contributions programme in place of an $N$-dimensional one | **large** -- `r fmt(scal$f_GB[scal$N == 10000], 3)` GiB against `r fmt(8 * bs["production", "L"]^2 / 2^20, 1)` MiB, and the swap is what makes local search affordable |
#' 
#' : What each named property of the problem buys and what it is worth in practice. {#tbl-advanced-structure}
#' :::
#' 
#' ## Conventions: scales, replication, budgets and provenance {#sec-advanced-conventions}
#' 
#' The names are those of @sec-combinatorial.
#' "Book scale" is the live instance of this chapter: 25 + 25 lines, 2000 markers,
#' simulation seed 1, $N =$ `r ctx$N`, $n =$ `r n_sel` (the teaching scale of
#' @sec-ocs). The rows `book` and `production` of `search_benchmark.csv` are the
#' *benchmark book scale* -- the same $N$, $L$, $n$ and dataset, with the reference
#' `gd_ref` resampled $B = 500$ times against $B = 400$ here, and a per-line cap of
#' `r bs["book", "cap"]` -- and the *benchmark production scale*: $N =$
#' `r format(bs["production", "N"], big.mark = ",")`, $L =$ `r bs["production", "L"]`,
#' $n =$ `r bs["production", "n_sel"]`, cap `r bs["production", "cap"]`. The unit of
#' replication in that file is the optimiser seed (1 to 3) on **one** simulated
#' dataset per scale: the deterministic methods (`greedy`, `greedy_cap`,
#' `ocs_round`, `ocs_round_cap`) return three identical rows, and every capped row
#' has a seed standard deviation of 0 at the benchmark production scale. "Mean of 3
#' seeds" below means that, and a standard error over three seeds is a statement
#' about the optimiser, not about the dataset.
#' 
#' Two draws of the random-subset reference are in play. Every number computed live
#' in this chapter uses the live `gd_ref`, resampled $B = 400$ times (Monte Carlo
#' standard error `r fmt_sci(gd_se)`, `gd_sd / sqrt(400)`); every number read
#' from `search_benchmark.csv` uses $B = 500$, and the oracle file uses $B = 2000$ at
#' its tiny instance and $B = 500$ at the book scale. A sentence that sets a live
#' number beside a cached one says so. The benchmark declares no tolerance on the
#' budget: `r nrow(over)` of its production rows have an own $\alpha$ above 1%
#' (`r paste(sprintf("%s, seed %d, %.5f%%", over$method, over$seed, 100 * over$alpha), collapse = "; ")`),
#' and the means of @tbl-advanced-benchmark-book and @tbl-advanced-benchmark-production include them as they stand.
#' 
#' The files read here -- `search_benchmark.csv`, `search_scaling.csv`,
#' `search_anytime.csv`, `search_exact_gap.csv`, `search_anytime.png` and
#' `search_scaling.png` -- are written by `book/scripts/regenerate.R search` (about
#' 15 minutes; the exact oracle by `search_exact`), which `quarto render` never
#' calls. They are reproducible in this repository, unlike the cached external
#' files of @sec-mating; the indices of the deterministic methods reproduce to the
#' digits printed, the timings (`secs`, `us_*`) come from one machine and do not.
#' `sel_exact()` needs the `highs` package and `ocs_quadprog()` the `quadprog`
#' package, both `Suggests` of `hybdiv`.
#' 
#' **The evaluation budget of the differential evolutions.** In the benchmark
#' `sel_de()` and `sel_de_fast()` run with population size `NP` = 100 and `itermax` = 300
#' generations, that is
#' `r format(unique(bench$evals[bench$method %in% c("de_hybrid", "de_lines")]), big.mark = ",")`
#' nominal evaluations (the `evals` column), against
#' `r format(unique(bench$evals[bench$method == "hill"]), big.mark = ",")` proposed
#' moves for each local search; the anytime curve of @sec-localsearch runs the DE
#' from `r format(min(anyt$evals[anyt$method == "de_hybrid"]), big.mark = ",")` to
#' `r format(max(anyt$evals[anyt$method == "de_hybrid"]), big.mark = ",")`
#' evaluations. Every statement about the DE in this chapter is about those budgets,
#' with two exceptions. @tbl-advanced-dense runs `sel_de()` live at 30,000, 120,000 and
#' the printed default of
#' `r format(eval(formals(sel_de)[["NP"]]) * eval(formals(sel_de)[["itermax"]]), big.mark = ",", scientific = FALSE)`
#' evaluations, as @sec-combinatorial-budget does; and @tbl-advanced-de-fast-four runs
#' `sel_de_fast()` at 30,000 and at 150,000 evaluations. Every comparison with "greedy"
#' below names the number of values of the sweep that produced the greedy plan, because
#' the comparison depends on it (@sec-advanced-lsvsde).
#' 
#' ## What lazy greedy would not buy {#sec-advanced-lazy}
#' 
#' The obvious first move on a submodular objective is the accelerated, or "lazy",
#' greedy of @minoux1978: keep stale marginal gains in a priority queue and
#' re-evaluate only the top one, which is valid precisely because submodularity
#' makes a stale gain an upper bound on the current one. Two distinct results are
#' easy to conflate here, so name them apart: the acceleration is Minoux's, while
#' the worst-case guarantee for the plain greedy it accelerates is @nemhauser1978's
#' and is quoted separately below. It is the standard accelerator for this
#' objective class. Here I expect it to buy little, for a reason that can be read
#' off the code, and I did not time a lazy variant.
#' 
#' `sel_greedy()` already carries the running vector `s` of coancestry sums
#' against the chosen set, so every candidate's marginal gain is $O(1)$ and the
#' whole step is one vectorised pass. Lazy evaluation optimises precisely the cost
#' that is already cheap. One plan costs
#' `r fmt(1000 * bsec("book", "greedy") / 20, 2)` ms at the benchmark book scale and
#' `r fmt(1000 * bsec("production", "greedy") / 20, 1)` ms at the benchmark production
#' scale (the mean time of the 20-value sweep of the cached benchmark, divided by 20).
#' At book scale that leaves a heap with little to save. At production scale a sweep
#' of 5,000 values (the density of @tbl-advanced-dense) would take about
#' `r round(5000 * bsec("production", "greedy") / 20)` s at that per-plan cost (an
#' extrapolation, not run), and whether a lazy variant would shorten it was not
#' measured.
#' 
#' The guarantee is worth stating even so, because it settles a question rather
#' than improving a number: for a monotone, non-negative submodular objective
#' (hypotheses below), greedy under an intersection of $p$ matroids attains at least
#' $1/(p+1)$ of the optimum [@fisher1978]; here $p = 3$ (the cardinality constraint
#' plus one partition matroid per pool), so $1/4$. Against a measured gap to the
#' bound of
#' `r fmt(mean(bench$gap_pct[bench$scale == "book" & bench$method %in% c("hill", "anneal")]), 1)`%
#' for the local searches at the benchmark book scale (@tbl-advanced-benchmark-book),
#' a worst-case ratio of $1/4$ says nothing about the plans actually found.
#' 
#' State it with its hypotheses, though, because they are not all met. The
#' $1 - 1/e$ and $1/(p+1)$ results of @nemhauser1978 and @fisher1978 are proved
#' for **monotone, non-negative** submodular functions. Our objective is neither
#' in general: the index is standardised to mean zero over the candidate pool, so
#' $\bar u_S$ can be negative, and adding a hybrid increases the coancestry term,
#' so the objective is monotone only where the merit term dominates. The guarantee
#' therefore belongs in this chapter as a statement about what the constraint class
#' is (an intersection of three matroids) and about the worst case for a different
#' objective, and not as a guarantee for any particular run. The bound this chapter actually uses is the Lagrangian
#' bound of @sec-bound, and @sec-oa measures what the local search does in fact achieve.
#' 
#' ## The move that was already paid for {#sec-localsearch}
#' 
#' @sec-collapse established $\theta_S = \mathbf{w}'\mathbf{f}^L\mathbf{w}$ (@eq-collapse-theta), and
#' `theta_state()`/`theta_swap()` maintain group coancestry in $O(L)$ per swap.
#' @sec-combinatorial recommends local search in a callout citing @debeukelaer2018 and
#' quotes the indices of this chapter's cached benchmark for it (@sec-combinatorial-strategy);
#' the search is built and run here.
#' 
## -----------------------------------------------------------------------------
#| label: show-theta-swap
cat(deparse(theta_swap), sep = "\n")

#' 
#' Four rank-one column updates. No `N x N` matrix is touched, and the cost
#' depends on neither $N$ nor $m$. The state it maintains is three objects: the
#' line-count vector `cnt`, the product `v = fL %*% cnt`, and their inner product
#' divided by $s^2$, which is $\theta$. Removing a hybrid subtracts the two
#' columns of `fL` belonging to its parents; adding one adds the two columns of
#' the entrant's parents. Because a swap keeps the set size fixed, the normaliser
#' $s = 2n$ never changes.
#' 
#' It is an exact update, not an approximation, and that is checkable in three
#' lines:
#' 
## -----------------------------------------------------------------------------
#| label: swap-identity
st    <- theta_state(s, ctx)
out_h <- s[1]
in_h  <- setdiff(seq_len(ctx$N), s)[1]
st2   <- theta_swap(st, out_h, in_h, ctx)
after <- c(setdiff(s, out_h), in_h)
# the O(1) update of sum(cnt^2) behind N_e,par: only the lines of the two hybrids change
dcnt <- integer(ctx$n_lines)
dcnt[ctx$parents[out_h, ]] <- dcnt[ctx$parents[out_h, ]] - 1L
dcnt[ctx$parents[in_h, ]]  <- dcnt[ctx$parents[in_h, ]] + 1L
ch   <- which(dcnt != 0)                                   # at most four lines
ss_inc <- sum(st$cnt^2) + sum(2 * st$cnt[ch] * dcnt[ch] + dcnt[ch]^2)
stopifnot(isTRUE(all.equal(st2$theta, theta_group(after, ctx))),
          isTRUE(all.equal((2 * n_sel)^2 / sum(st2$cnt^2), ne_parents(after, ctx))),
          length(ch) <= 4, ss_inc == sum(st2$cnt^2),
          isTRUE(all.equal((2 * n_sel)^2 / ss_inc, ne_parents(after, ctx))))
c(incremental = st2$theta, recomputed = theta_group(after, ctx))

#' 
#' If that identity ever fails, the state and the selection have drifted apart --
#' the usual cause being a move that was accepted in the selection vector but not
#' applied to the state, or the reverse.
#' 
#' That last property is the one that matters, and it is worth being precise about
#' where the saving actually comes from, because the obvious answer is wrong. The
#' line *encoding* does not make an evaluation cheaper. Taking two rows of
#' @tbl-advanced-scaling, in @tbl-advanced-eval-cost:
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-eval-cost
#| echo: false
#| tbl-cap: "Cost of one objective evaluation, in microseconds, by route at two sizes of the candidate set (rows of @tbl-advanced-scaling; one timing per route and size, one machine, no dispersion; N and n_sel change together)."
cols_ec <- c("us_hybrid", "us_lines", "us_decode", "us_swap")
ec <- rbind(`N = 3,600` = unlist(scal[scal$N == 3600, cols_ec]),
            `N = 10,000` = unlist(scal[scal$N == 10000, cols_ec]))
# the values the prose of this section and of the closing summary quote
stopifnot(identical(unname(round(ec[1, ])), c(40, 83, 77, 3)),
          identical(unname(round(ec[2, ])), c(132, 169, 159, 4)),
          round(ec[1, "us_swap"], 1) == 3.3, round(ec[2, "us_swap"], 1) == 4.2)
knitr::kable(fmt(data.frame(
  route = c("hybrid encoding, `make_fitness()`, full penalised fitness", "line encoding, full fitness",
            "of which `decode_lines()`, which sorts all $N$ candidates",
            "incremental swap, no decode at all"),
  `N = 3,600` = unname(ec[1, ]), `N = 10,000` = unname(ec[2, ]),
  check.names = FALSE), 1), row.names = FALSE)

#' 
#' The line encoding is *slower* per evaluation, because decoding a weight vector
#' into a selection has to rank every candidate. What it buys is a smaller search
#' space, not a cheaper objective. The order-of-magnitude saving belongs to the
#' swap -- and the swap is available only to a method that moves in the space of
#' selections rather than decoding one from scratch each time.
#' 
## -----------------------------------------------------------------------------
args(sel_local_search)

#' 
#' Three modes, one driver, differing only in the temperature schedule. The driver
#' does the following, and each step is a decision a breeder can inspect:
#' 
#' 1. **Start from a plan, never from noise.** `start = NULL` builds a warm start:
#'    capped truncation (cap `max_use`, or `ceiling(2n/L) + 1` when none is passed),
#'    plus, whenever an $N \times N$ `f` is present (the test is that `ctx[["f"]]` is a
#'    matrix with $N$ rows), the greedy plans at the eight index weights
#'    $\omega \in \{0, 0.25, 0.5, 1, 2, 4, 8, 16\}$. Among the candidates it takes
#'    the highest-index one that *meets the budget*, and if none does, the one with
#'    the smallest loss. As in `sel_de()`, `NULL` never means "start cold". Which
#'    candidate it returns is measured below (@tbl-advanced-warm-start), not assumed:
#'    the benchmark production scale forms the `r fmt(scal$f_GB[scal$N == 10000], 3)` GiB
#'    matrix, so the greedy branch was *available* to those rows, but the code path
#'    says nothing about which candidate won.
#' 
#'    The greedy branch is guarded, but the ranking that follows it is not: the
#'    warm start scores every candidate with `alpha_loss()`, which reads
#'    `ctx[["f"]]`. So `start = NULL` needs the $N \times N$ matrix whichever branch
#'    it takes, and on a context built without one it stops with the message
#'    `ctx[["f"]] (hybrid coancestry) is missing`, as @tbl-advanced-ffree
#'    shows. Supplying an explicit `start =` skips the whole
#'    function, and from there the search is `fL`-only; that is the call to make
#'    if `f` does not fit in memory, and @sec-ffree is where the two are run side
#'    by side.
#' 2. **Build the state.** `theta_state()` on the starting selection, plus the
#'    running index sum and a logical membership vector, so that every later
#'    question is $O(1)$ or $O(L)$.
#' 3. **Calibrate the temperature.** With `t0 = NULL` and a stochastic mode, the
#'    driver proposes up to 200 random swaps, records the median absolute change
#'    in the objective, and uses that as the starting temperature. Nothing about
#'    the scale of the index is assumed, so the same call transfers between
#'    datasets. `mode = "hill"` skips this entirely, since it never accepts a
#'    worsening move.
#' 4. **Propose a feasible move.** Pick one of the $n$ selected crosses at random
#'    to leave; draw entrants at random until one is found whose parents stay
#'    under `max_use` once the leaving cross is removed, giving up after 20
#'    attempts. The cap is tested, never punished.
#' 5. **Score it in $O(L)$.** `theta_swap()` for the new $\theta$, one addition
#'    and one subtraction for the new index sum, and the objective is
#'    $\bar u_S$ minus `penalty` times the budget violation *expressed in units of
#'    the budget itself* -- the violation is divided by `alpha_max`, so a 5
#'    becomes an effective slope of 500 index standard deviations per unit of
#'    relative loss at a 1% budget, and 5000 at 0.1%. The tighter the budget, the
#'    harder a violation is punished, which is the behaviour you want and is not
#'    what `make_fitness()`'s fixed multiplier of 1000 on the *absolute* violation
#'    does.
#' 6. **Accept or reject.** Improving moves are always accepted; worsening ones
#'    with probability $\exp(\Delta / t_k)$ at the current temperature, the Metropolis
#'    rule [@metropolis1953]. The
#'    best-ever selection is tracked separately from the current one and is what
#'    is returned -- so a chain that wanders away at high temperature loses
#'    nothing.
#' 
#' What the warm start is, at the live book scale. @tbl-advanced-warm-start
#' rebuilds the candidates of step 1 for three values of `max_use` and prints the
#' plan `sel_local_search()` starts from (called with `iters = 0`, which returns it
#' unchanged).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-warm-start
#| tbl-colwidths: [10, 6, 10, 10, 11, 11, 11, 10, 10, 11]
#| tbl-cap: "The warm start of sel_local_search(start = NULL) on the live book-scale instance, 1% budget, for max_use not passed (the truncation then uses the cap of 4), 4 and 5 (the cap of the benchmark). cap: cap of the truncation candidate; trunc. index and trunc. loss %: its index (standard deviations of the pool) and its diversity loss in percent; greedy in budget: how many of the eight greedy plans meet the budget; best greedy index and best greedy loss %: the best of those; start index and start loss %: the plan returned; start is trunc.: whether it is the truncation candidate. With max_use not passed the greedy plans are uncapped, as in the function."
w8 <- c(0, 0.25, 0.5, 1, 2, 4, 8, 16)            # the weights of the warm start
ws_row <- function(mu) {
  cap <- if (is.null(mu)) ceiling(2 * n_sel / ctx$n_lines) + 1 else mu
  tr  <- sel_truncation_cap(ctx, n_sel, cap = cap)
  gp  <- lapply(w8, function(w) sel_greedy(ctx, n_sel, w = w, max_use = mu))
  ga  <- vapply(gp, alpha_loss, numeric(1), ctx = ctx, gd_ref = gd)
  gi  <- vapply(gp, mean_index, numeric(1), ctx = ctx)
  st  <- sel_local_search(ctx, n_sel, am, gd, mode = "hill", iters = 0,
                          max_use = mu, seed = 1)
  stopifnot(alpha_loss(tr, ctx, gd) <= am, any(ga <= am),
            # the rule of step 1, recomputed: best-index candidate within the budget
            isTRUE(all.equal(mean_index(st, ctx),
                             max(mean_index(tr, ctx), gi[ga <= am]))))
  data.frame(max_use = if (is.null(mu)) "not passed" else as.character(mu), cap = cap,
             trunc_index = mean_index(tr, ctx), trunc_alpha_pct = 100 * alpha_loss(tr, ctx, gd),
             greedy_in_budget = sum(ga <= am),
             best_greedy_index = max(gi[ga <= am]),
             best_greedy_alpha_pct = 100 * ga[ga <= am][which.max(gi[ga <= am])],
             start_index = mean_index(st, ctx), start_alpha_pct = 100 * alpha_loss(st, ctx, gd),
             start_is_truncation = setequal(st, tr),
             greedy_all_one_plan = length(unique(round(gi[ga > am], 8))) == 1)
}
ws_tab <- do.call(rbind, lapply(list(NULL, 4, 5), ws_row))
# the benchmark's capped book rows, to six digits, against the plans above
cap_b <- bs["book", "cap"]
tr_b  <- sel_truncation_cap(ctx, n_sel, cap = cap_b)
stopifnot(cap_b == 5, identical(ws_tab$start_is_truncation, c(TRUE, FALSE, FALSE)),
          abs(ws_tab$start_index[3] - bmean("book", "tempering_cap")) < 1e-6,
          abs(mean_index(tr_b, ctx) - bmean("book", "de_lines_cap")) < 1e-6)
knitr::kable(fmt(ws_tab[, setdiff(names(ws_tab), "greedy_all_one_plan")], 4), row.names = FALSE,
             col.names = c("max_use", "cap", "trunc. index", "trunc. loss %", "greedy in budget",
                           "best greedy index", "best greedy loss %", "start index",
                           "start loss %", "start is trunc."))

#' 
#' Result. With `max_use` not passed, the eight greedy plans are uncapped and
#' `r ws_tab$greedy_in_budget[1]` of them meets the budget (the plan of
#' $\omega = 0$, index `r fmt(ws_tab$best_greedy_index[1], 3)`, below the mean of the candidate
#' pool); the other seven are over it, and are one plan (index
#' `r fmt(mean_index(sel_greedy(ctx, n_sel, w = 1), ctx), 3)`,
#' $\alpha =$ `r fmt(100 * alpha_loss(sel_greedy(ctx, n_sel, w = 1), ctx, gd), 2)`%). The warm start is
#' capped truncation, index `r fmt(ws_tab$start_index[1], 4)`. With `max_use` = 4
#' all eight greedy plans meet the budget and the best of them is above truncation
#' by `r sprintf("%.4f", ws_tab$best_greedy_index[2] - ws_tab$trunc_index[2])`; with `max_use` = 5 the
#' best greedy plan (`r fmt(ws_tab$best_greedy_index[3], 4)`, $\alpha =$
#' `r fmt(ws_tab$best_greedy_alpha_pct[3], 3)`%) is above truncation
#' (`r fmt(ws_tab$trunc_index[3], 4)`) by `r fmt(ws_tab$best_greedy_index[3] - ws_tab$trunc_index[3], 4)`
#' and is the plan returned. At `max_use` = 5 the returned plan has the index of
#' the benchmark's `tempering_cap` and the truncation plan that of `de_lines_cap`,
#' to six digits (asserted; the benchmark's $\alpha$ differs from the live one only
#' through $B$). Interpretation, and what limits it: at this instance the greedy
#' branch of the warm start never wins when no cap is passed -- the weights lie at
#' or above the weight from which the greedy returns the infeasible truncation plan
#' (@tbl-combinatorial-seeds), and $\omega = 0$ is a pure-diversity plan -- so
#' `start = NULL` is capped truncation; under an explicit cap the greedy branch wins by
#' `r sprintf("%.4f", ws_tab$best_greedy_index[2] - ws_tab$trunc_index[2])` at `max_use` = 4 and by
#' `r sprintf("%.4f", ws_tab$best_greedy_index[3] - ws_tab$trunc_index[3])` at `max_use` = 5. This is one dataset at the book scale. Which candidate the
#' benchmark's *production* rows started from was not measured here, because the
#' greedy candidates and the budget test need the $N \times N$ matrix
#' (`r fmt(scal$f_GB[scal$N == 10000], 3)` GiB), which this chapter does not form; I do not
#' state it.
#' 
#' Whether that start matters under the cap is measured in @tbl-advanced-warm-effect:
#' the three modes at `max_use` = 5, 30,000 moves, 20 seeds, from the default start and
#' from capped truncation.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-warm-effect
#| tbl-colwidths: [12, 9, 9, 8, 8, 9, 9, 9, 9, 9, 9]
#| tbl-cap: "The three local-search modes at max_use = 5 on the live book-scale instance, 1% budget, 30,000 proposed moves, seeds 1 to 20, started from the default warm start (start = NULL) and from capped truncation. Columns: start NULL and start trunc.: mean index (standard deviations of the pool) from each start; diff.: their mean difference (NULL minus truncation, by seed) with its standard error s.e. over the 20 seeds; seeds above and seeds below: the seeds in which the default start ends above and below; runs at start and runs at trunc.: runs of the default arm, and of the truncation arm, whose returned plan is its own starting plan (as a set); best run NULL: the best single run of the default arm; greedy cap live: best feasible plan of the 20-value capped greedy sweep on the live gd_ref."
start5 <- sel_local_search(ctx, n_sel, am, gd, mode = "hill", iters = 0, max_use = cap_b, seed = 1)
we <- do.call(rbind, lapply(modes, function(m) {
  r <- t(vapply(1:20, function(sd_) {
    a <- sel_local_search(ctx, n_sel, am, gd, mode = m, iters = 30000,
                          max_use = cap_b, seed = sd_)
    b <- sel_local_search(ctx, n_sel, am, gd, mode = m, iters = 30000,
                          max_use = cap_b, seed = sd_, start = tr_b)
    c(mean_index(a, ctx), mean_index(b, ctx), setequal(a, start5), setequal(b, tr_b))
  }, numeric(4)))
  d <- r[, 1] - r[, 2]
  data.frame(mode = m, start_NULL = mean(r[, 1]), start_truncation = mean(r[, 2]),
             difference = mean(d), se = sd(d) / sqrt(20),
             seeds_above = sum(d > 1e-9), seeds_below = sum(d < -1e-9),
             runs_at_start = sum(r[, 3]), runs_at_truncation = sum(r[, 4]),
             best_run_NULL = max(r[, 1]))
}))
gcap_plans <- lapply(c(0, 10^seq(-5, 1, length.out = 19)),
                     function(w) sel_greedy(ctx, n_sel, w = w, max_use = cap_b))
gcap_ok <- vapply(gcap_plans, alpha_loss, numeric(1), ctx = ctx, gd_ref = gd) <= am
g_cap_live <- max(vapply(gcap_plans[gcap_ok], mean_index, numeric(1), ctx = ctx))
we[["greedy_cap_live"]] <- g_cap_live
stopifnot(abs(g_cap_live - bmean("book", "greedy_cap")) < 1e-6)   # live and cached sweep agree
knitr::kable(fmt(we, 4), row.names = FALSE, format.args = list(scientific = FALSE),
             col.names = c("mode", "start NULL", "start trunc.", "diff.", "s.e.", "seeds above",
                           "seeds below", "runs at start", "runs at trunc.", "best run NULL",
                           "greedy cap live"))

#' 
#' Result. Under the cap, `"hill"` returns its starting plan in
#' `r we$runs_at_start[we$mode == "hill"]` of 20 runs from the default start
#' (mean index `r fmt(we$start_NULL[we$mode == "hill"], 4)`) and in
#' `r we$runs_at_truncation[we$mode == "hill"]` of 20 from capped truncation
#' (`r fmt(we$start_truncation[we$mode == "hill"], 4)`): in 30,000 proposed moves it
#' did not improve on either start in any seed. `"anneal"` left the default start in
#' `r 20 - we$runs_at_start[we$mode == "anneal"]` of 20 runs and `"tempering"` in
#' `r 20 - we$runs_at_start[we$mode == "tempering"]`. The default start ends above the truncation
#' start in `r we$seeds_above[we$mode == "hill"]`, `r we$seeds_above[we$mode == "anneal"]` and
#' `r we$seeds_above[we$mode == "tempering"]` of 20 seeds (hill, anneal, tempering) and below it in
#' `r we$seeds_below[we$mode == "hill"]`, `r we$seeds_below[we$mode == "anneal"]` and
#' `r we$seeds_below[we$mode == "tempering"]`. The best feasible plan of the capped greedy sweep on the
#' same `gd_ref` is `r fmt(g_cap_live, 4)`, above the mean of all three modes from either
#' start (best mode mean `r fmt(max(we$start_NULL), 4)`) and below the best single run of
#' `"anneal"` (`r fmt(we$best_run_NULL[we$mode == "anneal"], 4)`). Interpretation, and what limits
#' it: at this instance and cap the default start is worth
#' up to `r fmt(max(we$difference), 3)` index units over capped truncation, which is the
#' greedy branch's whole contribution, and the local search does not improve on a capped
#' greedy sweep in mean. Two candidate causes were not tested: the cap on a swap
#' neighbourhood (a swap is not proposed when the entrant's lines are full, and the driver
#' gives up after 20 draws), and a budget that already binds at the start
#' (`r fmt(ws_tab$start_alpha_pct[3], 2)`% against 1%); one dataset, one cap, one move budget.
#' This is a result against the chapter's thesis that the swap neighbourhood is the
#' better engine, and it holds under a cap at book scale; the uncapped comparison of
#' @sec-advanced-lsvsde is not affected by it.
#' 
#' Two design points are worth stopping on.
#' 
#' **The cap is tested, not punished.** Whether a swap keeps every line under
#' `max_use` is an $O(1)$ question given the count vector, so infeasible moves are
#' never proposed. Penalising them instead spends the evaluation budget on being
#' rejected, which is the design argument; I did not measure the alternative, and
#' @tbl-advanced-warm-effect shows that a search that tests the cap can still return
#' its starting plan.
#' 
#' **The temperature calibrates itself.** A constant would not transfer between
#' datasets, so `t0 = NULL` samples the median absolute objective change over a
#' short burn-in and uses that.
#' 
#' One run of each is not a comparison. Twenty seeds (1 to 20) of each mode, at
#' 20,000 and at 30,000 proposed moves -- 30,000 is the budget of the benchmark of @tbl-advanced-benchmark-book.
#' The seeds are the same at both budgets but the draws are not, because the number
#' of moves differs; `sel_local_search()` sets the seed itself, immediately before its
#' own draws. @tbl-advanced-ls-modes gives the indices and the seed-wise differences (the seed number
#' labels two different algorithms and couples no random numbers, so the standard error
#' below is that of a difference of two means), and
#' @tbl-advanced-ls-realised the realised loss, $N_{e,\text{par}}$ (effective number of parents, @eq-catalogue-ne-par) and largest line use
#' of each mode at 20,000 moves.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-ls-modes
#| tbl-cap: "Twenty seeds (1 to 20) of each local-search mode on the live book-scale instance of this chapter, 1% budget, at 20,000 and 30,000 proposed moves. Rows hill, anneal, tempering: mean index (standard deviations of the candidate pool); sd_hill, sd_anneal, sd_tempering: their seed standard deviations; hill_minus_anneal_e3 and se_e3: mean and standard error of the seed-wise difference hill minus anneal (not a paired design: the seed couples nothing), in thousandths of an index unit; hill_ahead: seeds out of 20 in which hill exceeds anneal; tempering_below_both: seeds out of 20 in which tempering is below both other modes; first3_hill_minus_anneal_e3: the same difference over seeds 1 to 3 only."
modes <- c("hill", "anneal", "tempering")
ls_run <- function(iters)
  do.call(rbind, lapply(1:20, function(sd_) do.call(rbind, lapply(modes, function(m) {
    s <- sel_local_search(ctx, n_sel, am, gd, mode = m, iters = iters, seed = sd_)
    data.frame(seed = sd_, mode = m, index = mean_index(s, ctx),
               alpha_pct = 100 * alpha_loss(s, ctx, gd),
               Ne_par = ne_parents(s, ctx), max_line = max_line_use(s, ctx))
  }))))
ls_raw <- lapply(c(`20000` = 20000, `30000` = 30000), ls_run)
ix <- function(d, m) d[["index"]][d[["mode"]] == m]          # ordered by seed
ls_tab <- do.call(rbind, lapply(names(ls_raw), function(k) {
  d  <- ls_raw[[k]]
  dh <- ix(d, "hill") - ix(d, "anneal")                      # seed-wise
  data.frame(moves = as.integer(k),
             hill = mean(ix(d, "hill")), anneal = mean(ix(d, "anneal")),
             tempering = mean(ix(d, "tempering")),
             sd_hill = sd(ix(d, "hill")), sd_anneal = sd(ix(d, "anneal")),
             sd_tempering = sd(ix(d, "tempering")),
             hill_minus_anneal_e3 = 1000 * mean(dh),
             se_e3 = 1000 * sd(dh) / sqrt(length(dh)),
             hill_ahead = sum(dh > 0),
             tempering_below_both =
               sum(ix(d, "tempering") < pmin(ix(d, "hill"), ix(d, "anneal"))),
             first3_hill_minus_anneal_e3 = 1000 * mean(dh[1:3]))
}))
lt <- t(ls_tab[-1])                       # quantities in rows, budgets in columns
lt <- data.frame(quantity = rownames(lt), apply(lt, 2, function(v) kv(v)[["value"]]),
                 check.names = FALSE)
names(lt)[-1] <- paste(ls_tab[["moves"]], "moves")
knitr::kable(lt, row.names = FALSE, align = "lrr")

#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-ls-realised
#| tbl-cap: "Realised diversity loss (alpha_pct, percent; the budget is 1%), N_e,par and largest line use by local-search mode at 20,000 proposed moves: mean over seeds 1 to 20 for the first two, maximum over the seeds for max_line."
d20 <- ls_raw[["20000"]]
knitr::kable(fmt(do.call(rbind, lapply(modes, function(m) {
  d <- d20[d20[["mode"]] == m, ]
  data.frame(mode = m, alpha_pct = mean(d[["alpha_pct"]]),
             Ne_par = mean(d[["Ne_par"]]), max_line = max(d[["max_line"]]))
})), 3), row.names = FALSE)

#' 
#' Note that `iters` is the total number of proposed moves *summed over chains*, so
#' the three modes cost about the same wall-clock at equal `iters`: at the benchmark
#' book scale their mean times are
#' `r fmt(min(tapply(bench$secs[bench$scale == "book" & bench$method %in% modes], bench$method[bench$scale == "book" & bench$method %in% modes], mean)), 3)`
#' to
#' `r fmt(max(tapply(bench$secs[bench$scale == "book" & bench$method %in% modes], bench$method[bench$scale == "book" & bench$method %in% modes], mean)), 3)`
#' seconds for 30,000 moves. In tempering mode those moves are split across
#' `n_chains` replicas on a geometric temperature ladder spanning three decades,
#' exchanging adjacent rungs every `swap_every` moves.
#' 
#' The realised `alpha` of @tbl-advanced-ls-realised sits against the 1% budget in every
#' mode: the constraint is binding, and the search is spending the diversity it was
#' allowed.
#' 
#' Three checks before a plan from this function is used, in this order: realised
#' $\alpha$ against the budget (a plan far inside it means the search never
#' reached the boundary, or the penalty was too steep); `max_line` against the cap
#' you set; and $N_{e,\text{par}}$, which is free and catches the case where
#' $\theta$ is satisfied by a handful of lines used many times each.
#' 
#' Result. At 20,000 moves the mean indices are
#' `r fmt(ls_tab[["hill"]][1], 4)` (hill), `r fmt(ls_tab[["anneal"]][1], 4)` (anneal)
#' and `r fmt(ls_tab[["tempering"]][1], 4)` (tempering), with seed standard
#' deviations of `r fmt(ls_tab[["sd_hill"]][1], 4)`, `r fmt(ls_tab[["sd_anneal"]][1], 4)`
#' and `r fmt(ls_tab[["sd_tempering"]][1], 4)`; at 30,000 moves
#' `r fmt(ls_tab[["hill"]][2], 4)`, `r fmt(ls_tab[["anneal"]][2], 4)` and
#' `r fmt(ls_tab[["tempering"]][2], 4)`. Hill minus anneal, seed-wise over the 20 seeds,
#' is `r fmt(ls_tab[["hill_minus_anneal_e3"]][1], 2)` thousandths of an index unit
#' (standard error, s.e. `r fmt(ls_tab[["se_e3"]][1], 2)`; hill ahead in `r ls_tab[["hill_ahead"]][1]` of 20
#' seeds) at 20,000 moves and `r fmt(ls_tab[["hill_minus_anneal_e3"]][2], 2)`
#' (s.e. `r fmt(ls_tab[["se_e3"]][2], 2)`; hill ahead in `r ls_tab[["hill_ahead"]][2]` of 20) at 30,000.
#' Tempering is below both in `r ls_tab[["tempering_below_both"]][1]` of 20 seeds at
#' 20,000 moves and in `r ls_tab[["tempering_below_both"]][2]` of 20 at 30,000. Seeds 1 to 3 alone,
#' the subset a three-seed benchmark would use, give
#' `r fmt(ls_tab[["first3_hill_minus_anneal_e3"]][1], 1)` thousandths at 20,000 moves; the other
#' seeds do not repeat it.
#' 
#' Interpretation, and what limits it. Neither difference between hill and
#' anneal is as large as two standard errors, and the two have opposite signs, so
#' this run does not separate the two schedules at either budget; it also does not
#' show that they are equal -- a standard error of about one thousandth bounds what
#' 20 seeds on one dataset can resolve. A change of sign between the budgets is
#' therefore not evidence of an ordering that depends on the budget. Tempering's
#' shortfall is resolved at both budgets (below both in every seed). A candidate
#' cause is the splitting of a fixed move budget across the replicas; that was not
#' tested (no run at a larger budget, and `n_chains` and the ladder were not varied),
#' so the shortfall is a measurement of this implementation at its default settings, on
#' `r ctx$N` candidates, and not of parallel tempering. What this panel supports is
#' that at a fixed move budget the schedule is a second-order choice (the three modes
#' differ by at most
#' `r fmt(100 * max(apply(ls_tab[, c("hill", "anneal", "tempering")], 1, function(v) diff(range(v))) / apply(ls_tab[, c("hill", "anneal", "tempering")], 1, max)), 1)`%
#' of the index, and the spread is tempering's). One dataset, one simulation seed:
#' a different dataset is not measured.
#' 
#' ### Against the differential evolution, at equal wall-clock {#sec-advanced-lsvsde}
#' 
## -----------------------------------------------------------------------------
#| label: cost-per-move
#| include: false
us_de <- 1e6 * mean(bench$secs[bench$scale == "book" & bench$method == "de_hybrid"] /
                    bench$evals[bench$scale == "book" & bench$method == "de_hybrid"])
us_ls <- 1e6 * mean(bench$secs[bench$scale == "book" & bench$method == "hill"] /
                    bench$evals[bench$scale == "book" & bench$method == "hill"])

#' 
#' Equal *evaluations* is the wrong comparison when one evaluation costs several
#' times what another does. At the benchmark book scale a nominal DE evaluation costs
#' `r fmt(us_de, 0)` microseconds (seconds divided by evaluations, `de_hybrid`, which
#' includes `DEoptim`'s own overhead) and a local-search move `r fmt(us_ls, 1)`
#' (`hill`, which includes the driver's), a ratio of `r fmt(us_de / us_ls, 1)`; and
#' the hybrid-encoding fitness costs
#' `r fmt(scal$us_hybrid[scal$N == 3600] / scal$us_swap[scal$N == 3600], 0)` and
#' `r fmt(scal$us_hybrid[scal$N == 10000] / scal$us_swap[scal$N == 10000], 0)` times the
#' swap at $N = 3{,}600$ and $10{,}000$ (@sec-scaling). The honest axis is seconds (@fig-advanced-anytime).
#' 
## -----------------------------------------------------------------------------
#| label: fig-advanced-anytime
#| echo: false
#| fig-cap: "Best value reached (in standard deviations of the candidate pool) against wall-clock seconds on a log axis, at the benchmark book scale (N = 625, n = 60) under a 1% diversity budget. Coloured curves: the best-so-far value along one run of each local-search mode (seed 1, 60,000 moves); that value is the search's own objective, the mean index minus a penalty on the budget violation, which equals the mean index once the best plan is feasible and is the lower of the two before that, so the bias of this quantity runs against the local searches. Grey circles: the mean index of the best plan of independent differential-evolution runs of 100 members and 20 to 800 generations (2,000 to 80,000 evaluations), one per budget and joined by a line; they are drawn as the running maximum over increasing budgets, so a run that ended below a cheaper one is drawn at the cheaper run's value. Dashed line: the Lagrangian bound of @sec-bound. One run per arm: no dispersion is shown. The vertical axis of the image is labelled 'mean index (s.d.)': it is the index in standard deviations of the candidate pool, not a dispersion."
#| fig-alt: "Line chart, log time axis from 0.002 to 2 seconds, index from 0.9 to 1.55. Three local-search curves (hill, anneal, tempering) rise steeply and flatten near 1.52 within half a second; hill starts highest, near 1.32. Six grey differential-evolution points run from about 1.14 at 0.07 seconds to about 1.45 at 2 seconds, below the local-search curves at the same times. A dashed horizontal line, the Lagrangian bound, lies near 1.55 above everything."
knitr::include_graphics(book_fig("search_anytime.png"))

#' 
## -----------------------------------------------------------------------------
#| label: anytime-numbers
#| include: false
first_at <- function(m, thr = 1.52) min(anyt$secs[anyt$method == m & anyt$best >= thr])
de_any <- anyt[anyt$method == "de_hybrid", ]
de_last <- de_any[which.max(de_any$evals), ]
# Best index of a local-search mode by the time of each DE point (the claim below).
ls_at <- function(m, s) max(anyt$best[anyt$method == m & anyt$secs <= s])
stopifnot(all(vapply(modes, function(m)
  all(vapply(de_any$secs, function(s) ls_at(m, s), numeric(1)) > de_any$best),
  logical(1))))

#' 
#' Result. In that single run per mode the local searches first reach a best value of
#' 1.52 (the penalised objective, which is the index once the plan is feasible) after `r fmt(first_at("hill"), 2)` s (hill), `r fmt(first_at("anneal"), 2)` s
#' (anneal) and `r fmt(first_at("tempering"), 2)` s (tempering); the best DE point
#' is `r fmt(max(de_any$best), 3)` after `r fmt(de_last$secs, 1)` s and
#' `r format(de_last$evals, big.mark = ",")` evaluations. Interpretation, and what limits
#' it: at the evaluation budgets of the figure each local-search mode is ahead of the DE
#' at the wall-clock time of each of the six DE points (asserted in the chunk). The figure has one run per arm, so
#' it carries no dispersion; the dispersion is in @tbl-advanced-benchmark-book.
#' 
## -----------------------------------------------------------------------------
#| label: greedy-grids-here
#| include: false
# The best feasible greedy plan of a sweep over omega, against this chapter's gd_ref
# (B = 400): the benchmark grid (20 values, the greedy row of the table below), and
# the 60, 500 and 5,000 log-spaced values of @sec-combinatorial-grid. `secs` times
# the sweep itself (the plans), not the evaluation of their alpha.
best_greedy <- function(ws) {
  t0 <- proc.time()[["elapsed"]]
  pl <- lapply(ws, function(w) sel_greedy(ctx, n_sel, w = w))
  secs <- proc.time()[["elapsed"]] - t0
  a  <- vapply(pl, alpha_loss, numeric(1), ctx = ctx, gd_ref = gd)
  u  <- vapply(pl, mean_index, numeric(1), ctx = ctx)
  j  <- which.max(ifelse(a <= am, u, -Inf))
  c(index = u[j], alpha = a[j], secs = secs)
}
sweeps <- list(`20` = c(0, 10^seq(-5, 1, length.out = 19)),
               `60` = 10^seq(-6, -1, length.out = 60),
               `500` = 10^seq(-6, -1, length.out = 500),
               `5000` = 10^seq(-6, -1, length.out = 5000))
gs <- t(vapply(sweeps, best_greedy, numeric(3)))
g_bench <- gs[["20", "index"]]; g_fine <- gs[["60", "index"]]
g_500 <- gs[["500", "index"]]; g_5000 <- gs[["5000", "index"]]
stopifnot(isTRUE(all.equal(g_bench, bmean("book", "greedy"))),
          # the values 10 reports for the same sweeps (@sec-combinatorial-grid), to 4 decimals
          sprintf("%.4f", c(g_fine, g_500, g_5000)) == c("1.4226", "1.4814", "1.5177"))

#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-benchmark-book
#| echo: false
#| tbl-cap: "Benchmark book scale, 1% diversity budget: mean over the optimiser seeds 1 to 3 on one simulated dataset (`index sd` is their standard deviation; the deterministic rows greedy, greedy_cap, ocs_round and ocs_round_cap are three identical runs, so their standard deviation is 0 by construction). The gap is against the Lagrangian bound of @sec-bound, which converged by its stalling criterion at this scale; for the capped rows the bound carries no cap, so their gap includes the price of the cap."
b <- bench[bench$scale == "book", ]
agg <- aggregate(cbind(index, alpha, Ne_parents, max_line, secs, gap_pct) ~ method,
                 b, mean)
agg$index_sd <- aggregate(index ~ method, b, sd)[["index"]][
  match(agg$method, aggregate(index ~ method, b, sd)[["method"]])]
agg$alpha <- 100 * agg$alpha
agg <- agg[, c("method", "index", "index_sd", "alpha", "Ne_parents", "max_line",
               "secs", "gap_pct")]
names(agg) <- c("method", "index", "index sd", "loss %", "Ne parents", "max uses",
                "seconds", "gap to bound %")
g_row   <- agg[agg[["method"]] == "greedy", ]
top_row <- agg[which.max(agg[["index"]]), ]
knitr::kable(agg[order(-agg$index), ], digits = 3, row.names = FALSE)

#' 
#' Read @tbl-advanced-benchmark-book by columns rather than by rank. `index` orders the methods;
#' `loss %` says which of them actually spent the budget; `max uses` says which
#' were capped, since the capped variants are solving a strictly harder problem
#' and must not be compared with the uncapped ones on index alone; `seconds` is
#' the axis the ranking is conditional on; and, among the uncapped rows, `gap to
#' bound %` is the only column that says whether the leader is near optimal or merely
#' ahead of the others. The greedy row is the one to keep in view, and the number of
#' values of the index weight $\omega$ at which it is evaluated is part of what the row
#' measures. On the benchmark grid of 20 values (`c(0, 10^seq(-5, 1, length.out = 19))`)
#' it reaches index `r fmt(g_row[["index"]], 3)` in `r round(1000 * g_row[["seconds"]])` ms,
#' which is `r fmt(100 * (1 - g_row[["index"]] / top_row[["index"]]), 1)`% below the
#' leading method (`r top_row[["method"]]`, same file, $B = 500$) at about
#' `r round(top_row[["seconds"]] / g_row[["seconds"]])`x less wall-clock, and its best
#' feasible plan has an own loss of `r fmt(g_row[["loss %"]], 2)`% against the budget of 1%
#' (`loss %`): a grid of 20 values steps over most of the budget. Denser sweeps are cheap, and
#' @tbl-advanced-dense sets them, on the live instance and its own `gd_ref`
#' ($B = 400$ for every row of that table), against the local searches and the
#' differential evolution.
#' 
## -----------------------------------------------------------------------------
#| label: de-dense
#| include: false
# sel_de() at three evaluation budgets, seeds 1 to 3, set.seed() immediately before
# each run (NP, itermax): 30,000 (this chapter's benchmark), 120,000 and the printed default.
de_cfg <- data.frame(NP = c(100, 100, eval(formals(sel_de)[["NP"]])),
                     itermax = c(300, 1200, eval(formals(sel_de)[["itermax"]])))
de_cfg$evals <- de_cfg$NP * de_cfg$itermax
stopifnot(de_cfg$evals == c(30000, 120000, 600000))
de_dense <- do.call(rbind, lapply(seq_len(nrow(de_cfg)), function(i)
  do.call(rbind, lapply(1:3, function(sd_) {
    set.seed(sd_)
    t0 <- proc.time()[["elapsed"]]
    r <- suppressWarnings(sel_de(ctx, n_sel, am, gd, NP = de_cfg$NP[i], itermax = de_cfg$itermax[i]))
    data.frame(evals = de_cfg$evals[i], seed = sd_, index = mean_index(r, ctx),
               alpha = alpha_loss(r, ctx, gd), secs = proc.time()[["elapsed"]] - t0)
  }))))
de_m <- aggregate(cbind(index, alpha, secs) ~ evals, de_dense, mean)
# a local-search run timed once (seed 1, 30,000 moves), for the seconds column
ls_secs <- vapply(c("hill", "anneal"), function(m)
  system.time(sel_local_search(ctx, n_sel, am, gd, mode = m, iters = 30000, seed = 1))[["elapsed"]],
  numeric(1))
ls_30 <- ls_raw[["30000"]]
dense_tab <- data.frame(
  comparator = c(paste("greedy sweep,", names(sweeps), "values"),
                 "hill, 30,000 moves, mean of 20 seeds", "anneal, 30,000 moves, mean of 20 seeds",
                 paste0("sel_de(), ", format(de_cfg$evals, big.mark = ","), " evaluations, mean of 3 seeds")),
  index = c(gs[, "index"], ls_tab[["hill"]][2], ls_tab[["anneal"]][2], de_m$index),
  `loss %` = c(100 * gs[, "alpha"],
               mean(ls_30$alpha_pct[ls_30$mode == "hill"]),
               mean(ls_30$alpha_pct[ls_30$mode == "anneal"]),
               100 * de_m$alpha),
  `plans over budget` = c(rep(0L, 4),
                          sum(ls_30$alpha_pct[ls_30$mode == "hill"] > 100 * am),
                          sum(ls_30$alpha_pct[ls_30$mode == "anneal"] > 100 * am),
                          vapply(de_cfg$evals, function(e) sum(de_dense$alpha[de_dense$evals == e] > am), 1L)),
  seconds = c(gs[, "secs"], ls_secs, de_m$secs),
  check.names = FALSE)
de_gap <- function(i, g) de_m$index[i] - g
# the signs the text below uses (a flip breaks the render rather than the prose)
stopifnot(mean(ls_30$index[ls_30$mode == "hill" & ls_30$alpha_pct <= 100 * am]) > g_5000,
          de_gap(1, g_fine) < 0, de_gap(2, g_fine) > 0, de_gap(3, g_fine) > 0,
          de_gap(1, g_500) < 0, de_gap(2, g_500) < 0, abs(de_gap(3, g_500)) < 0.005,
          all(vapply(1:3, de_gap, numeric(1), g = g_5000) < 0),
          ls_tab[["hill"]][2] > g_5000, ls_tab[["anneal"]][2] > g_5000)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-dense
#| echo: false
#| tbl-cap: "The live book-scale instance, 1% budget, live gd_ref (B = 400) in every row: best feasible plan of a greedy sweep over 20 (the benchmark grid), 60, 500 and 5,000 values of omega (the last three log-spaced between 1e-6 and 1e-1, as in @sec-combinatorial-grid); hill and annealing at 30,000 proposed moves (means of the 20 seeds of @tbl-advanced-ls-modes); sel_de() at three evaluation budgets (NP and itermax of 100 x 300, 100 x 1,200 and the printed default), seeds 1 to 3. loss %: the plan's own alpha (mean for the stochastic rows); plans over budget: how many of the plans exceed 1% (counted as they stand); seconds: the sweep itself for the greedy rows, one run (seed 1) for the local searches, the mean run for sel_de(), on one machine."
knitr::kable(fmt(dense_tab, 4), row.names = FALSE)

#' 
#' Result. The best feasible greedy plan has index
#' `r fmt(gs[["20", "index"]], 4)`, `r fmt(g_fine, 4)`, `r fmt(g_500, 4)` and
#' `r fmt(g_5000, 4)` for 20, 60, 500 and 5,000 values of $\omega$, taking
#' `r fmt(gs[["20", "secs"]], 3)`, `r fmt(gs[["60", "secs"]], 3)`,
#' `r fmt(gs[["500", "secs"]], 2)` and `r fmt(gs[["5000", "secs"]], 2)` s, with an own loss $\alpha$ of
#' `r sprintf("%.2f", 100 * gs[["20", "alpha"]])`, `r sprintf("%.2f", 100 * gs[["60", "alpha"]])`,
#' `r sprintf("%.2f", 100 * gs[["500", "alpha"]])` and `r sprintf("%.2f", 100 * gs[["5000", "alpha"]])`% against the
#' budget of 1%. These are the values @sec-combinatorial-grid reports for 60, 500 and
#' 5,000 values on the same dataset. The 20-seed local-search means at 30,000 moves are
#' `r fmt(ls_tab[["hill"]][2], 4)` (hill) and `r fmt(ls_tab[["anneal"]][2], 4)` (anneal), in
#' about `r fmt(mean(ls_secs), 2)` s: ahead of the 60-value plan by
#' `r fmt(ls_tab[["hill"]][2] - g_fine, 3)` and `r fmt(ls_tab[["anneal"]][2] - g_fine, 3)`
#' (`r fmt(100 * (ls_tab[["hill"]][2] / g_fine - 1), 1)`% and
#' `r fmt(100 * (ls_tab[["anneal"]][2] / g_fine - 1), 1)`%), and ahead of the 5,000-value plan by
#' `r fmt(ls_tab[["hill"]][2] - g_5000, 3)` and `r fmt(ls_tab[["anneal"]][2] - g_5000, 3)`
#' (`r fmt(100 * (ls_tab[["hill"]][2] / g_5000 - 1), 1)`% and
#' `r fmt(100 * (ls_tab[["anneal"]][2] / g_5000 - 1), 1)`%), against a seed standard deviation of
#' `r fmt(ls_tab[["sd_hill"]][2], 4)` and `r fmt(ls_tab[["sd_anneal"]][2], 4)`. The local searches
#' penalise a violation of the budget instead of forbidding it, and
#' `r dense_tab[["plans over budget"]][5]` of the 20 hill plans and `r dense_tab[["plans over budget"]][6]` of the 20 annealed
#' plans exceed it, by at most
#' `r sprintf("%.4f", max(ls_30$alpha_pct[ls_30$mode %in% c("hill", "anneal")]) - 100 * am)` percentage points; the hill mean over the
#' within-budget plans only is `r fmt(mean(ls_30$index[ls_30$mode == "hill" & ls_30$alpha_pct <= 100 * am]), 4)`,
#' still above the 5,000-value plan. `sel_de()` averages
#' `r fmt(de_m$index[1], 4)`, `r fmt(de_m$index[2], 4)` and `r fmt(de_m$index[3], 4)` at 30,000, 120,000 and
#' 600,000 evaluations (`r fmt(de_m$secs[1], 1)`, `r fmt(de_m$secs[2], 1)` and
#' `r fmt(de_m$secs[3], 1)` s): below the 60-value plan at the first budget and above it at the other
#' two; below the 500-value plan at the first two and
#' `r fmt(abs(de_gap(3, g_500)), 4)` below it at the printed default (`r sum(de_dense$index[de_dense$evals == 600000] > g_500)`
#' of the 3 seeds above that plan); and below the 5,000-value plan at all three, by
#' `r fmt(-de_gap(3, g_5000), 3)` at the default. Plans over budget among the nine DE runs:
#' `r sum(dense_tab[["plans over budget"]][7:9])`.
#' 
#' Interpretation, and what limits it. "`sel_de()` passes the greedy plan" is a
#' statement about a 60-value comparator: against 500 values the DE at its printed
#' default is level with the sweep, and against 5,000 values it is below at every budget
#' run, which is what @sec-combinatorial-grid finds with seeds 1 to 10. The margin by
#' which the local search leads also depends on the comparator: about
#' `r fmt(ls_tab[["hill"]][2] - g_fine, 2)` index units (`r fmt(100 * (ls_tab[["hill"]][2] / g_fine - 1), 0)`%) against the 60-value plan and
#' `r fmt(ls_tab[["hill"]][2] - g_5000, 3)` (`r fmt(100 * (ls_tab[["hill"]][2] / g_5000 - 1), 1)`%) against the
#' 5,000-value plan, which takes about
#' `r fmt(gs[["5000", "secs"]] / mean(ls_secs), 0)` times the wall-clock of one local-search run on
#' this machine. So the local search is ahead of the densest sweep by a small margin
#' at a fraction of its time on this dataset; it is not ahead of greedy by the
#' `r fmt(100 * (ls_tab[["hill"]][2] / gs[["20", "index"]] - 1), 1)`% or
#' `r fmt(100 * (ls_tab[["hill"]][2] / g_fine - 1), 1)`% that a 20- or 60-value sweep suggests
#' (hill mean against each). Limits: one simulated dataset, a live $B = 400$
#' reference (standard error `r fmt_sci(gd_se)`), a sweep range read off this
#' dataset ($10^{-6}$ to $10^{-1}$), 20 seeds for the local searches and 3 for the DE
#' (a DE seed standard deviation near
#' `r fmt(max(aggregate(index ~ evals, de_dense, sd)$index), 3)` at most), and `NP` of
#' 100 and 300, below the ten times the length of the parameter vector that the `DEoptim`
#' documentation advises (600 at $n = 60$; `DEoptim` warns, and the chunks suppress the warning). The eight seeds of `sel_de()` are, at this
#' scale, plans over the budget or of near-zero index (@tbl-combinatorial-seeds), so its
#' warm start supplies no competitive plan; why the DE sits below the denser sweeps is
#' therefore not diagnosed here. At the benchmark production scale the cached file holds
#' only the 20-value sweep and its capped version, so none of this was run there.
#' The mean times are
#' `r fmt(bsec("production", "greedy"), 3)` s for the 20-value sweep and
#' `r fmt(bsec("production", "hill"), 3)` s for `hill`, a ratio of
#' `r fmt(bsec("production", "hill") / bsec("production", "greedy"), 1)` (`r fmt(bsec("book", "hill") / bsec("book", "greedy"), 0)` at the book scale); the greedy index is
#' `r fmt(100 * (1 - bmean("production", "greedy") / bmean("production", "hill")), 0)`%
#' below `hill`'s (`r fmt(bmean("production", "greedy"), 3)` against
#' `r fmt(bmean("production", "hill"), 3)`). That shortfall is the 20-value sweep's: its
#' best feasible plan has an own loss of `r fmt(100 * mean(bench$alpha[bench$scale == "production" & bench$method == "greedy"]), 2)`% against the budget of 1%
#' (`loss %` of @tbl-advanced-benchmark-production), as at book scale, and a denser sweep at
#' production scale was not run in this chapter, so the shortfall of a sweep that spends the
#' budget, and the time such a sweep takes, are not measured here. What the file supports is
#' the time ratio only: the advantage of a 20-value sweep in wall-clock over a local search
#' is much smaller at production than at book scale, and the time of a sweep grows with
#' its number of values (@tbl-advanced-dense).
#' 
#' The same file lets the local searches be set against the two differential
#' evolutions, with the replication it has: three optimiser seeds on one dataset per
#' scale, so a standard error below is over seeds and says nothing about the dataset
#' (@tbl-advanced-ls-vs-de).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-ls-vs-de
#| tbl-cap: "Local searches against the two differential evolutions, at the two benchmark scales, from the cached benchmark (optimiser seeds 1 to 3, one dataset per scale). schedule_spread: range of the mean index over the three local-search schedules; max_seed_sd: largest within-schedule seed standard deviation; hill_minus_de_hybrid and hill_minus_de_lines: mean seed-wise difference in index (standard deviations of the pool) between hill and sel_de() or sel_de_fast() (the seed couples no random numbers across algorithms), with standard errors se_* over the three seeds."
sp <- do.call(rbind, lapply(c("book", "production"), function(sc) {
  d  <- bench[bench$scale == sc & bench$method %in% modes, ]
  pa <- bpair(sc, "hill", "de_hybrid"); pb <- bpair(sc, "hill", "de_lines")
  data.frame(scale = sc,
             schedule_spread = diff(range(tapply(d$index, d$method, mean))),
             max_seed_sd = max(tapply(d$index, d$method, sd)),
             hill_minus_de_hybrid = pa[["d"]], se_hybrid = pa[["se"]],
             hill_minus_de_lines = pb[["d"]], se_lines = pb[["se"]])
}))
stopifnot(all(vapply(c("book", "production"), function(sc)         # the wall-clock claim
  max(vapply(modes, bsec, numeric(1), scale = sc)) <
    min(vapply(c("de_hybrid", "de_lines"), bsec, numeric(1), scale = sc)), logical(1))))
knitr::kable(fmt(sp, 4), row.names = FALSE)

#' 
#' Result. Both differential evolutions are run at
#' `r format(unique(bench$evals[bench$method == "de_hybrid"]), big.mark = ",")`
#' nominal evaluations (`NP` = 100, `itermax` = 300), the local searches at the same
#' number of proposed moves. `hill` is ahead of `sel_de()` by
#' `r fmt(sp[["hill_minus_de_hybrid"]][1], 3)` index units (s.e.
#' `r fmt(sp[["se_hybrid"]][1], 3)`) at the benchmark book scale and by
#' `r fmt(sp[["hill_minus_de_hybrid"]][2], 3)` (s.e. `r fmt(sp[["se_hybrid"]][2], 3)`) at the
#' benchmark production scale, and ahead of the line-encoded `sel_de_fast()` by
#' `r fmt(sp[["hill_minus_de_lines"]][1], 3)` and `r fmt(sp[["hill_minus_de_lines"]][2], 3)`.
#' The three local-search schedules span `r fmt(sp[["schedule_spread"]][1], 3)` and
#' `r fmt(sp[["schedule_spread"]][2], 3)` at the two scales, with a within-mode seed
#' standard deviation of at most `r fmt(max(sp[["max_seed_sd"]]), 4)`. Each local
#' search also takes less wall-clock than either DE at both scales (asserted in the
#' chunk; the `seconds` columns of @tbl-advanced-benchmark-book and
#' @tbl-advanced-benchmark-production give the seconds).
#' 
#' Interpretation, and what limits it. At these budgets the swap-based local search
#' reaches a higher index than both DE in less time, by a margin larger than the
#' spread among its own schedules. That is a comparison of whole algorithms: a swap
#' neighbourhood with an annealing or hill-climbing acceptance rule, started (at the
#' book scale, @tbl-advanced-warm-start) from capped truncation, against `DEoptim`'s
#' operators on a decoded vector, started from the eight greedy plans of `sel_de()`.
#' No arm runs the same search on the other neighbourhood, so
#' the comparison does not isolate the neighbourhood from the rest of the algorithm;
#' what the cost argument of @tbl-advanced-eval-cost supports is the mechanism for *time* (a swap is
#' $O(L)$, a decode sorts $N$ candidates), not for index. Three further limits. First,
#' the DE arms of the benchmark are at 30,000 evaluations with `NP` = 100, below the ten
#' times the length of the parameter vector that the `DEoptim` documentation advises
#' (600 at $n_{sel} = 60$, 2,000 at 200): they are not results about `sel_de()` at its
#' printed default. Second, @tbl-advanced-dense runs the comparison the benchmark file
#' does not, at the book scale: `sel_de()` at its printed default reaches
#' `r fmt(de_m$index[3], 4)` in `r fmt(de_m$secs[3], 1)` s (three seeds), against
#' `r fmt(ls_tab[["hill"]][2], 4)` for the hill climber in `r fmt(ls_secs[["hill"]], 2)` s (20 seeds),
#' so on this instance the order of the figure persists at that budget; it was not run at
#' the production scale. Third, against a greedy sweep the margin depends on the number of values of the
#' sweep (@sec-advanced-lsvsde, @tbl-advanced-dense).
#' 
#' ::: {.callout-note}
#' ## What the literature says about picking a metaheuristic
#' 
#' @debeukelaer2018, on core-collection subsets (the objective E-NE, the average
#' distance from each selected entry to its nearest other selected entry; four crops;
#' the callout of @sec-combinatorial that reads the paper gives the fuller account), rank parallel tempering
#' first, a genetic algorithm second and random descent third, with every pairwise
#' comparison significant under a Holm-adjusted Wilcoxon test; the genetic algorithm
#' "is not as effective as parallel tempering", although it outperforms random descent.
#' Their conclusion is that parallel tempering, which runs several cooperating local
#' searches in parallel, is preferred, and that a basic stochastic hill-climber
#' (random descent) already yields high-quality cores, so that a global optimisation
#' engine (the genetic algorithm) gave no further advantage. The
#' twenty-seed run of @tbl-advanced-ls-modes does not reproduce the placing of tempering: it is below both
#' simpler modes. It is not a test of their result, because the move budget is split
#' across the replicas and `n_chains` and the ladder are left at the package's
#' defaults, untuned.
#' 
#' The three modes of `sel_local_search()` are simulated annealing
#' [@kirkpatrick1983], whose acceptance probability $\exp(\Delta/t)$ is the Metropolis
#' rule [@metropolis1953], random descent (`"hill"`, zero temperature), and parallel
#' tempering (`"tempering"`), the replica-exchange Monte Carlo of @hukushima1996.
#' 
#' @yadav2025 compared a genetic algorithm (GA), DE, particle swarm optimisation (PSO) and simulated
#' annealing (SA) on parent selection in wheat and, for the
#' selection function the source names OPV (its acronym, not expanded here), ranked them by convergence area under the curve (AUC) at 0.879, 0.860, 0.820 and
#' 0.769; DE took longer to run than GA and performed comparably in final fitness.
#' TrainSel [@akdemir2021] uses a genetic algorithm in conjunction with
#' simulated-annealing steps, and MateR [@fernandezgonzalez2026] is optimised with
#' it.
#' 
#' None of these compares a swap-based local search with a differential evolution
#' on this objective, so they do not decide the question of
#' @sec-advanced-lsvsde. They are consistent with its result, that a simple local search is a
#' serious competitor of the population methods; the warm start and the cheap move
#' are this chapter's explanation, not theirs.
#' :::
#' 
#' ### The line encoding in a differential evolution {#sec-advanced-defast}
#' 
#' @sec-combinatorial measures the line encoding against a fully $N$-dimensional
#' one -- one random key per hybrid -- and finds the line
#' encoding far ahead at an equal budget, with the diversity and $N_{e,\text{par}}$
#' restrictions slack in the $N$-key arm and its cap reached in some seeds. That is a verdict
#' on the $N$-key encoding at that budget, not a verdict on `sel_de()`, whose search
#' space is $n_{sel}$ coordinates wide. The comparison of the two encodings the package
#' ships, `sel_de()` and the line-encoded `sel_de_fast()`, is given in
#' @tbl-advanced-de-pair from this chapter's benchmark (and per seed in
#' @tbl-combinatorial-de-lines); uncapped, `sel_de()` is ahead. The line route is
#' driven by `sel_de_fast()`, which uses `decode_lines()` and `make_fitness_fast()`:
#' 
## -----------------------------------------------------------------------------
#| label: show-sel-de-fast
cat(deparse(sel_de_fast), sep = "\n")

#' 
#' What the call does, in order:
#' 
#' 1. Builds the fast fitness: decode the line weights into a selection, tabulate
#'    the parent counts, evaluate $\theta = \mathbf{w}'\mathbf{f}^L\mathbf{w}$ on
#'    the used lines only, and add one proportional penalty per active
#'    restriction -- diversity budget, minimum $N_{e,\text{par}}$, per-line cap,
#'    pool balance. No $N \times N$ matrix is formed or indexed anywhere.
#' 2. Builds the seeds. They sweep a **line-diversity direction**, not a merit
#'    weight: `p` proportional to the negated mean coancestry of each line, at
#'    eight increasing strengths from zero to one.
#' 3. Searches the box $[0, 1]^L$ with `DEoptim`, and decodes the best member.
#' 
#' The zero-strength seed is worth isolating, because it is the natural origin of
#' the encoding: with every line weight at zero the decoder ranks on index alone
#' and takes crosses greedily under the cap, which is capped truncation exactly. The
#' cap in this chunk is the package default, $\lceil 2n/L \rceil + 1$ = 4; the benchmark and the
#' runs of @tbl-advanced-de-fast-four use $\lceil 4n/L \rceil$ = 5, and the identity is
#' asserted at that cap in the chunk of the table.
#' 
## -----------------------------------------------------------------------------
#| label: zero-weight-decode
cap <- ceiling(2 * n_sel / ctx$n_lines) + 1
zero_w <- decode_lines(rep(0, ctx$n_lines), ctx, n_sel, max_use = cap)
stopifnot(identical(as.integer(zero_w),
                    as.integer(sel_truncation_cap(ctx, n_sel, cap = cap))))
c(cap = cap, index = mean_index(zero_w, ctx),
  alpha_pct = 100 * alpha_loss(zero_w, ctx, gd),
  max_line = max_line_use(zero_w, ctx))

#' 
#' The seeds sweep a line-diversity direction rather than a merit weight, but the
#' principle is @sec-combinatorial's unchanged: `seeds = NULL` builds the sweep and
#' never means "start cold". The practical consequence of the identity of chunk `zero-weight-decode` is
#' that the population always contains at least one plan that respects the cap by
#' construction, whatever the diversity penalty later does.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-de-pair
#| tbl-cap: "Difference in mean index, sel_de() minus sel_de_fast(), as the mean of the seed-wise differences over optimiser seeds 1 to 3 on one dataset per scale, both at 30,000 nominal evaluations; se is over the three seeds and is 0 where the three per-seed differences are equal. cap is the per-line cap (NA where there is none)."
dp <- do.call(rbind, lapply(
  list(c("book", "de_hybrid", "de_lines"), c("production", "de_hybrid", "de_lines"),
       c("book", "de_hybrid_cap", "de_lines_cap"),
       c("production", "de_hybrid_cap", "de_lines_cap")),
  function(a) {
    p <- bpair(a[[1]], a[[2]], a[[3]])
    data.frame(scale = a[[1]], cap = if (grepl("_cap$", a[[2]])) bs[a[[1]], "cap"] else NA,
               difference = p[["d"]], se = p[["se"]])
  }))
d_prod <- bv("production", "de_hybrid") - bv("production", "de_lines")  # seed-wise, uncapped
knitr::kable(fmt(dp, 4), row.names = FALSE)

#' 
#' Result. The difference `sel_de()` minus `sel_de_fast()` in mean index,
#' over the optimiser seeds 1 to 3, both at 30,000 nominal evaluations, is
#' `r fmt(dp[["difference"]][1], 3)` (s.e. `r fmt(dp[["se"]][1], 3)`) uncapped at the
#' benchmark book scale and `r fmt(dp[["difference"]][2], 3)`
#' (s.e. `r fmt(dp[["se"]][2], 3)`; the three seed-wise differences run from
#' `r fmt(min(d_prod), 3)` to `r fmt(max(d_prod), 3)`) at the
#' benchmark production scale; capped it is `r fmt(dp[["difference"]][3], 4)`
#' (s.e. `r fmt(dp[["se"]][3], 4)`) at the book scale and
#' `r fmt(dp[["difference"]][4], 4)` (s.e. `r fmt(dp[["se"]][4], 4)`) at the production
#' scale. A standard error of 0 means that the three per-seed differences are equal,
#' not that the difference is known. Interpretation, and what limits it: without a cap
#' `sel_de()` is ahead of the line-encoded DE at both scales, by more at the book
#' scale than the gap between local search and the better DE
#' (`r fmt(sp[["hill_minus_de_hybrid"]][1], 3)`) that @sec-advanced-lsvsde reads as
#' large; the production difference is not resolved by three seeds. With a cap the
#' two have the same mean index at the production scale and differ by a few thousandths
#' at the book scale, where the decoder satisfies the cap by construction, so the capped
#' rows are not a test of the search. This is one dataset per scale, three seeds and
#' one evaluation budget; and it is the encoding as `sel_de_fast()` implements it
#' (eight seeds along a line-diversity direction, decoder ranking on index), not
#' the line encoding in general.
#' 
#' #### What it is actually for {#sec-defast-restrictions}
#' 
#' `sel_de_fast()` is the only route in this package that accepts more than a
#' budget and a cap: it also takes an $N_{e,\text{par}}$ floor and a pool-balance
#' tolerance. The case for it therefore has to be made where those extra
#' restrictions are active. The first of them cannot be:
#' 
## -----------------------------------------------------------------------------
#| label: pool-balance
pool_share <- function(s) mean(ctx$pool[as.vector(ctx$parents[s, ])] == "A")
# Every candidate is one A x B cross, so any n-subset uses n slots in each pool.
stopifnot(all(ctx$pool[ctx$parents[, 1]] == "A"), all(ctx$pool[ctx$parents[, 2]] == "B"))
set.seed(3)
pool_random <- vapply(1:5, function(i) pool_share(sample.int(ctx$N, n_sel)), numeric(1))
stopifnot(all(pool_random == 0.5))
pool_random

#' 
#' **Pool balance cannot bind.** `make_fitness_fast()` measures the share of line uses
#' that fall in pool A, and every candidate hybrid has one pool-A and one pool-B parent
#' (asserted above), so the share is 0.5 for *any* set of $A \times B$ crosses, a
#' complete factorial or not: five random subsets of the $n$ = `r n_sel` crosses give
#' `r paste(pool_random, collapse = ", ")`. `pool_tol` is vacuous for every
#' candidate set this package builds. The other three restrictions are the budget, the
#' cap and the floor, run next, all four set at once (@tbl-advanced-de-fast-four),
#' followed by an annealed local search at the same cap and no floor
#' (@tbl-advanced-de-fast-vs-local):
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-de-fast-four
#| tbl-cap: "sel_de_fast() with the budget, the per-line cap, a floor on N_e,par and pool balance all set, one run per row (seed 7, NP = 100; the floor and itermax are those of the row). alpha_pct: realised diversity loss in percent; Ne_par: realised N_e,par; max_line: largest line use; pool_A: share of parent slots in pool A."
# the benchmark's cap, ceiling(4 n/L), not the default (defined in tbl-advanced-warm-start)
stopifnot(cap_b == ceiling(4 * n_sel / ctx$n_lines))
runs4 <- list(c(20, 300), c(25, 300), c(30, 300), c(30, 1500))   # (floor, itermax)
de_plans <- lapply(runs4, function(a) {
  set.seed(7)
  suppressWarnings(
    sel_de_fast(ctx, n_sel, gd, am, ne_par_min = a[[1]], max_use = cap_b,
                pool_tol = 0.05, NP = 100, itermax = a[[2]]))
})
de_fast <- do.call(rbind, Map(function(a, s)
  data.frame(Ne_floor = a[[1]], itermax = a[[2]], index = mean_index(s, ctx),
             alpha_pct = 100 * alpha_loss(s, ctx, gd),
             Ne_par = ne_parents(s, ctx), max_line = max_line_use(s, ctx),
             pool_A = pool_share(s)), runs4, de_plans))
same_usage <- all(vapply(de_plans[-1], function(s)
  identical(line_counts(s, ctx), line_counts(de_plans[[1]], ctx)), logical(1)))
# the prose below: one index and one line usage in all four runs, and that usage is
# capped truncation's: the zero-weight seed of sel_de_fast() returned unchanged
tr_cap <- sel_truncation_cap(ctx, n_sel, cap = cap_b)
stopifnot(length(unique(round(de_fast[["index"]], 12))) == 1, same_usage,
          identical(line_counts(de_plans[[1]], ctx), line_counts(tr_cap, ctx)),
          isTRUE(all.equal(de_fast[["index"]][1], mean_index(tr_cap, ctx))))
knitr::kable(fmt(de_fast, 4), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-de-fast-vs-local
#| tbl-cap: "Annealed local search at the cap of the runs of @tbl-advanced-de-fast-four, no floor argument (seed 7, 20,000 proposed moves), against the sel_de_fast() run with a floor of 25. Index in standard deviations of the candidate pool; local_search_alpha_pct in percent."
set.seed(7)
ls_capped <- sel_local_search(ctx, n_sel, am, gd, mode = "anneal",
                              iters = 20000, max_use = cap_b, seed = 7)
dl <- fmt(c(de_fast_index          = de_fast[["index"]][de_fast[["Ne_floor"]] == 25],
            local_search_index     = mean_index(ls_capped, ctx),
            local_search_alpha_pct = 100 * alpha_loss(ls_capped, ctx, gd),
            local_search_Ne        = ne_parents(ls_capped, ctx),
            local_search_max_line  = max_line_use(ls_capped, ctx)), 4)
knitr::kable(kv(dl, 4), row.names = FALSE, align = "lr")

#' 
#' Four runs, seed 7 before each, `NP` = 100: the three floors at `itermax` = 300
#' (30,000 evaluations) and the floor of 30 again at `itermax` = 1,500.
#' 
#' Three readings.
#' 
#' **The cap is satisfied by construction.** `max_line` equals the cap in every row,
#' because the decoder never proposes a plan that breaks it, and `pool_A` is 0.5 in
#' every row because pool balance cannot bind (@sec-defast-restrictions). The restriction that is deciding the plan is the
#' cap: `r 2 * n_sel` parent slots over `r ctx$n_lines` lines is a mean usage of
#' `r fmt(2 * n_sel / ctx$n_lines, 2)`, against a cap of `r cap_b`. That is the
#' diagnosis of @sec-scaling arriving early: compare $2n/L$ with the cap before
#' crediting any other restriction with the shape of a plan.
#' 
#' **The floor of 30 binds, and the plan returned is the zero-weight seed.** All four runs
#' return one index, `r fmt(de_fast[["index"]][1], 4)`, with the same line usage
#' (`r same_usage`) and $N_{e,\text{par}} =$ `r fmt(de_fast[["Ne_par"]][1], 2)`. That is
#' the index and the line usage of capped truncation at the cap of the runs (asserted in
#' the chunk), the seed of strength zero of `sel_de_fast()`
#' (chunk `zero-weight-decode`), returned unchanged after 30,000 and after 150,000
#' evaluations; @sec-combinatorial-cached documents the same mechanism for the capped DE
#' rows of the benchmark. The plan meets the floors of 20 and 25 and misses the floor of
#' 30 by `r fmt(30 - de_fast[["Ne_par"]][3], 2)`: the penalty did not move the search off a
#' plan that violates it. Whether any member of the population ever scored above that
#' seed was not recorded (@tbl-advanced-ne-floor-greedy compares the seed with the greedy
#' sweep).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-ne-floor-greedy
#| tbl-cap: "The capped greedy sweep over the 20-value grid of the index weight against the sel_de_fast() plan of floor 30 (third row of @tbl-advanced-de-fast-four), on the penalised objective of make_fitness_fast() (penalty 5, floor 30). greedy_plans_meeting_budget_and_floor: number of the 20 plans with alpha at most 1% and N_e,par at least 30; best_index_among_them: their best index; penalised_best_greedy and penalised_de_plan: the penalised objective of the best greedy plan and of the DE plan (which is its zero-weight seed); de_index_minus_greedy: index of the DE plan minus best_index_among_them, a difference between two routes and not the cost of the floor."
# The penalised index of make_fitness_fast() for a plan that meets the cap and
# has pool share 0.5 (the cap and pool terms are then 0), checked against the
# function itself on a random weight vector.
pen <- function(s, fl, penalty = 5)
  mean_index(s, ctx) - penalty * (max(0, (alpha_loss(s, ctx, gd) - am) / am) +
                                   max(0, (fl - ne_parents(s, ctx)) / fl))
ff <- make_fitness_fast(ctx, n_sel, gd, am, ne_par_min = 30, max_use = cap_b)
set.seed(11); p_test <- runif(ctx$n_lines)
stopifnot(isTRUE(all.equal(-ff(p_test), pen(decode_lines(p_test, ctx, n_sel, cap_b), 30))))
ws <- c(0, 10^seq(-5, 1, length.out = 19))            # the benchmark grid of omega
gp <- lapply(ws, function(w) sel_greedy(ctx, n_sel, w = w, max_use = cap_b))
gt <- data.frame(index = vapply(gp, mean_index, numeric(1), ctx = ctx),
                 alpha = vapply(gp, alpha_loss, numeric(1), ctx = ctx, gd_ref = gd),
                 Ne = vapply(gp, ne_parents, numeric(1), ctx = ctx))
meets <- gt$alpha <= am & gt$Ne >= 30
fl <- fmt(c(greedy_plans_meeting_budget_and_floor = sum(meets),
            best_index_among_them = max(gt$index[meets]),
            penalised_best_greedy = max(vapply(gp, pen, numeric(1), fl = 30)),
            penalised_de_plan = pen(de_plans[[3]], 30),
            de_index_minus_greedy = de_fast[["index"]][3] - max(gt$index[meets])), 4)
knitr::kable(kv(fl, 4), row.names = FALSE, align = "lr")

#' 
#' A plan that meets the floor exists and is cheap to find. The capped greedy sweep
#' over the 20-value benchmark grid of $\omega$ contains `r sum(meets)` plans with
#' $\alpha \le 1$% and $N_{e,\text{par}} \ge 30$; the best has index
#' `r fmt(max(gt$index[meets]), 3)`, and on `make_fitness_fast()`'s own penalised
#' objective (penalty 5, floor 30, asserted against the function in the chunk of @tbl-advanced-ne-floor-greedy) it scores
#' `r fmt(max(vapply(gp, pen, numeric(1), fl = 30)), 3)` against
#' `r fmt(pen(de_plans[[3]], 30), 3)` for the DE plan. The plan the DE returned, its own
#' seed, is worse on its objective than a one-line greedy plan: in this run the route
#' *accepted* a floor argument and did not *satisfy* one. The greedy plan that meets the
#' floor has an index `r fmt(de_fast[["index"]][3] - max(gt$index[meets]), 3)` below the seed
#' that violates it; that is a difference between two routes, not the cost of the floor
#' (which is read from two plans that differ only by the floor, @tbl-combinatorial-floor), and
#' how much better a search that honoured the floor could do than that greedy plan is
#' not measured.
#' 
#' **The annealed local search is above that seed where the floor is slack.** Under the
#' same budget and cap, with no floor argument, a plain annealed local search reaches
#' `r fmt(mean_index(ls_capped, ctx), 3)` at $N_{e,\text{par}} =$
#' `r fmt(ne_parents(ls_capped, ctx), 1)`, against `r fmt(de_fast[["index"]][de_fast[["Ne_floor"]] == 25], 3)`
#' for `sel_de_fast()` at the floor of 25, which is the seed again: the comparison is of
#' the local search with a starting plan, not with a DE that searched.
#' 
#' The recommendation therefore narrows. `sel_de_fast()` is the one route whose
#' signature accepts an $N_{e,\text{par}}$ floor; in the single instance run here it
#' returned its seed, which does not satisfy a floor that binds, and a capped greedy
#' sweep filtered on $N_{e,\text{par}}$ did. Check `ne_parents()` on whatever it returns. That the
#' swap neighbourhood "cannot test" a floor is not a structural limit. With $k_a$ the
#' number of times line $a$ is used as a parent in the selection ($\sum_a k_a = 2n$; the
#' count vector `cnt` of `theta_state()`), so that the parent share of line $a$ in @eq-catalogue-ne-par is $k_a/2n$,
#' 
#' $$N_{e,\text{par}} = \frac{(2n)^2}{\sum_a k_a^2}$$ {#eq-advanced-ne-par-counts}
#' 
#' is a function of `cnt`, which `theta_state()` already carries, and it can be updated
#' in $O(1)$ per swap because at most four counts change (the `swap-identity` chunk of @sec-localsearch
#' asserts @eq-advanced-ne-par-counts against `ne_parents()` and the incremental update of
#' $\sum_a k_a^2$ against the recomputed sum). What `sel_local_search()` lacks is an `ne_par_min` argument -- an
#' implementation gap, not a property of the move. This is one instance, one seed per
#' floor, 30,000 and 150,000 evaluations; it is a measurement of this run, not of the
#' route in general.
#' 
#' ## A grid construction that is not a bound {#sec-bound}
#' 
#' @sec-relaxation introduces the continuous relaxation and its two statements,
#' @eq-ocs-weak (weak duality) and @eq-ocs-bound (the Lagrangian bound). A tempting
#' upper bound for a convergence check is the best relaxation point whose own $\alpha$
#' falls inside the budget. That construction is **not valid** in general, by the argument below; the
#' experiment that follows illustrates it at three iteration counts of the relaxation,
#' and this section says which of its rows show it and which do not.
#' 
#' The relaxation at a given $\lambda$ maximises
#' $\mathbf{c}'\mathbf{u} - \lambda\,\mathbf{c}'\mathbf{f}\mathbf{c}$ (@eq-ocs-V),
#' a penalised objective, not the index. By @eq-ocs-weak a relaxation point bounds
#' every plan *at least as diverse as itself*, and at exactly equal diversity a plan
#' cannot beat it. What @eq-ocs-weak does not give is a bound for a plan that spends the
#' whole budget when the point lies strictly inside it: that plan is less diverse than
#' the point, and the bound it satisfies is the tangent of slope $\lambda$ at the point,
#' which lies above the point's height (@sec-relaxation, statement 3). A grid of $\lambda$
#' values makes "strictly inside" the rule: the last grid point inside the budget is
#' the one the construction uses. @tbl-advanced-old-construction gives the experiment.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-old-construction
#| tbl-colwidths: [9, 8, 11, 9, 11, 12, 10, 12, 9, 9]
#| tbl-cap: "The old construction against the best of eight feasible plans, at four budgets, on a 12-value grid of the multiplier lambda, at 2,000, 8,000 (the count ocs_bound() reaches with converged TRUE) and 32,000 projected-gradient iterations. alpha max: budget (a fraction); iters: iterations of the relaxation; feasible plan: best index among the eight plans of the chunk (the same at every count); old bound: index of the last relaxation point inside the budget; point lambda and point alpha %: its multiplier and its realised loss in percent; old valid and lagr. valid: whether the old bound and the Lagrangian form are at least the feasible plan; robust: old valid is FALSE at every count tried for that budget; lagrangian: the Lagrangian form on the same grid and count (V rises with the count, so the 2,000 rows are under-converged)."
lam   <- 10^seq(-1, 3, length.out = 12)
iters_try <- c(2000, 8000, 32000)
budgets   <- c(0.0025, 0.005, 0.01, 0.02)

# The eight plans of every row: one annealed local search and seven greedy weights.
# They do not depend on the iteration count of the relaxation.
best_plan <- vapply(budgets, function(a) {
  max(vapply(
    Filter(function(s) alpha_loss(s, ctx, gd) <= a + 1e-12,
           c(list(sel_local_search(ctx, n_sel, a, gd, mode = "anneal",
                                   iters = 8000, seed = 1)),
             lapply(c(0, .5, 1, 2, 4, 8, 16), function(w) sel_greedy(ctx, n_sel, w = w)))),
    mean_index, numeric(1), ctx = ctx))
}, numeric(1))

# The relaxation is run one multiplier at a time (the multipliers are independent, each
# from the same start), so the 12 x 3 runs can be forked: 12 x 42,000 projected-gradient
# steps is minutes serially. Forking changes the wall-clock only, not a number.
jobs  <- expand.grid(k = seq_along(lam), it = iters_try)   # k varies fastest
n_core <- if (.Platform[["OS.type"]] == "windows") 1L else min(nrow(jobs), parallel::detectCores())
runs  <- parallel::mclapply(seq_len(nrow(jobs)), function(i)
  ocs_relaxation(ctx, n_sel, lam[jobs[["k"]][i]], iters = jobs[["it"]][i]),
  mc.cores = n_core, mc.preschedule = FALSE)
stopifnot(all(vapply(runs, is.matrix, logical(1))))
rel_by_iters <- lapply(iters_try, function(it) do.call(rbind, runs[jobs[["it"]] == it]))
names(rel_by_iters) <- iters_try

cmp_all <- do.call(rbind, lapply(iters_try, function(it) {
  rel_it <- rel_by_iters[[as.character(it)]]
  a_it   <- (gd - rel_it[, "GD"]) / gd
  V_it   <- rel_it[, "index"] - lam * rel_it[, "theta"]    # the relaxation's dual value
  do.call(rbind, lapply(seq_along(budgets), function(i) {
    a    <- budgets[i]
    ok   <- a_it <= a
    j    <- if (any(ok)) which(ok)[which.max(rel_it[ok, "index"])] else NA_integer_
    old  <- if (is.na(j)) NA_real_ else rel_it[j, "index"]
    new  <- min(V_it + lam * (1 - gd * (1 - a)))  # the Lagrangian form on this grid and count
    data.frame(alpha_max = a, iters = it, feasible_plan = best_plan[i], old_bound = old,
               point_lambda = lam[j], point_alpha_pct = 100 * a_it[j],
               old_valid = old >= best_plan[i] - 1e-9, lagrangian = new,
               lagrangian_valid = new >= best_plan[i] - 1e-9)
  }))
}))
# robust = the construction fails at EVERY count tried for that budget.
fails_everywhere <- tapply(!cmp_all[["old_valid"]], cmp_all[["alpha_max"]], all)
cmp_all[["robust"]] <- unname(fails_everywhere[as.character(cmp_all[["alpha_max"]])])
# The 0.25%, 0.5% and 2% rows are FALSE at every count; the 1% row depends on the count
# and is reported, not asserted.
rob_budgets <- setdiff(budgets, am)
stopifnot(!any(cmp_all[["old_valid"]][cmp_all[["alpha_max"]] %in% rob_budgets]),
          all(cmp_all[["robust"]][cmp_all[["alpha_max"]] %in% rob_budgets]))

# The 2,000-iteration objects the rest of the chapter reads (cmp, rel, V).
cmp   <- cmp_all[cmp_all[["iters"]] == 2000, ]
names(cmp)[names(cmp) == "lagrangian"] <- "lagrangian_2000"
rownames(cmp) <- NULL
rel   <- rel_by_iters[["2000"]]
V     <- rel[, "index"] - lam * rel[, "theta"]
knitr::kable(fmt(cmp_all[order(cmp_all[["alpha_max"]], cmp_all[["iters"]]), ], 4), row.names = FALSE,
             col.names = c("alpha max", "iters", "feasible plan", "old bound", "point lambda",
                           "point alpha %", "old valid", "lagrangian", "lagr. valid", "robust"))

#' 
## -----------------------------------------------------------------------------
#| label: bound-experiment-numbers
#| include: false
cmp_row  <- function(a, it) cmp_all[cmp_all[["alpha_max"]] == a & cmp_all[["iters"]] == it, ]
robust_a <- sort(unique(cmp_all[["alpha_max"]][cmp_all[["robust"]]]))
open_a   <- setdiff(budgets, robust_a)
r1_2k <- cmp_row(am, 2000); r1_8k <- cmp_row(am, 8000); r1_32k <- cmp_row(am, 32000)
n_pts <- tapply(cmp_all[["point_lambda"]], cmp_all[["iters"]], function(x) length(unique(x)))
# the verdicts the prose below states (the render breaks if one of them changes)
stopifnot(identical(open_a, am),
          !any(cmp_all[["old_valid"]][cmp_all[["iters"]] == 2000]),
          r1_8k[["old_valid"]],
          !any(cmp_all[["old_valid"]][cmp_all[["iters"]] == 8000 & cmp_all[["alpha_max"]] != am]),
          !r1_32k[["old_valid"]], r1_32k[["point_lambda"]] != r1_8k[["point_lambda"]],
          r1_32k[["point_alpha_pct"]] < 0, all(n_pts == 2),
          all(cmp_all[["lagrangian_valid"]]))
pc <- function(a) paste0(fmt(100 * a, 2), "%")

#' 
#' Result. At 2,000 iterations (under-converged: the argument made for `ocs_bound()` in this section gives
#' the relaxation value too small at this count, which is the direction of the refutation)
#' *old bound* is below *feasible plan* at all four budgets (*old valid* is FALSE in the
#' four rows). At 8,000 iterations, the count at which `ocs_bound()` stalls on this
#' instance, the 1% row is **valid**: *old bound* is `r fmt(r1_8k[["old_bound"]], 4)`
#' against a *feasible plan* of `r fmt(r1_8k[["feasible_plan"]], 4)`, the point lying
#' at $\alpha =$ `r fmt(r1_8k[["point_alpha_pct"]], 3)`%, and only the
#' `r paste(pc(setdiff(budgets, am)), collapse = ", ")` rows remain FALSE. At 32,000
#' iterations the 1% row is FALSE again, by another mechanism: the multiplier that gave
#' the 1% point at 8,000 iterations (`r fmt(r1_8k[["point_lambda"]], 2)`) now lies outside
#' the budget (@tbl-advanced-point-at-budget), so the construction falls back to
#' $\lambda =$ `r fmt(r1_32k[["point_lambda"]], 2)`, at $\alpha =$
#' `r fmt(r1_32k[["point_alpha_pct"]], 3)`% and index `r fmt(r1_32k[["old_bound"]], 4)`.
#' The column *robust* is TRUE for the budgets
#' `r paste(pc(robust_a), collapse = ", ")`, where *old valid* is FALSE at every count
#' tried, and FALSE for the `r pc(open_a)` budget, whose verdict is FALSE, TRUE, FALSE at
#' 2,000, 8,000 and 32,000 iterations. The four rows are not four independent
#' refutations: at every count they use two distinct relaxation points (asserted). Each
#' *Feasible plan* is the best of the eight plans of the chunk, not the best plan any method could
#' find, so a FALSE row refutes the construction as a bound (a feasible plan above it)
#' whatever the quality of the plan, while a TRUE row says only that the point is above
#' these eight plans. @tbl-advanced-point-at-budget moves the relaxation point onto the
#' 1% budget and follows the grid point of the 1% row across the three counts.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-point-at-budget
#| tbl-cap: "The relaxation point on the 1% budget (lambda bisected, 10 steps, 4,000 iterations) against the grid point the old construction uses at 2,000 iterations, re-run at the same multiplier with 8,000 and 32,000 iterations, and the feasible plan of the 1% row of @tbl-advanced-old-construction. lambda: multiplier; iters: iterations of the relaxation; alpha_pct: realised loss in percent; index: index of the relaxation point (all rows but the last) or of the plan (last row)."
# Move the relaxation point onto the budget: bisect lambda so that alpha(lambda) is
# at the 1% budget (alpha falls as lambda rises), 4000 iterations per point.
at_lambda <- function(l) {
  r <- rbind(ocs_relaxation(ctx, n_sel, l, iters = 4000))
  c(lambda = l, iters = 4000, alpha_pct = unname(100 * (gd - r[1, "GD"]) / gd),
    index = unname(r[1, "index"]))
}
lo <- 10; hi <- 158
for (i in 1:10) {
  mid <- sqrt(lo * hi)
  if (at_lambda(mid)[["alpha_pct"]] > 100 * am) lo <- mid else hi <- mid
}
pt_budget <- at_lambda(hi)
plan_1pct <- cmp[["feasible_plan"]][cmp[["alpha_max"]] == am]
# The grid point of the 1% row at 2,000 iterations, one multiplier, three counts (the
# same runs as the table above).
lam_grid <- cmp[["point_lambda"]][cmp[["alpha_max"]] == am]
grid_pts <- t(vapply(iters_try, function(it) {
  r <- rel_by_iters[[as.character(it)]][which(lam == lam_grid), ]
  c(lambda = lam_grid, iters = it, alpha_pct = 100 * (gd - r[["GD"]]) / gd, index = r[["index"]])
}, numeric(4)))
stopifnot(isTRUE(all.equal(unname(grid_pts[1, "index"]), cmp[["old_bound"]][cmp[["alpha_max"]] == am])))
rownames(grid_pts) <- paste0("grid_point_", iters_try)
pb <- fmt(rbind(grid_pts,
                point_on_the_budget = pt_budget,
                feasible_plan       = c(NA, NA, NA, plan_1pct)), 4)
stopifnot(pt_budget[["alpha_pct"]] <= 100 * am, pt_budget[["alpha_pct"]] > 0.99,
          pt_budget[["index"]] >= plan_1pct)       # @eq-ocs-weak at equal diversity
knitr::kable(cbind(point = rownames(pb), pb), row.names = FALSE)

#' 
## -----------------------------------------------------------------------------
#| label: bound-point-numbers
#| include: false
g_a <- grid_pts[, "alpha_pct"]; g_i <- grid_pts[, "index"]
stopifnot(g_a[1] < g_a[2], g_a[2] < g_a[3], g_a[2] <= 100 * am, g_a[3] > 100 * am,
          g_i[1] < g_i[2], g_i[2] > plan_1pct,
          cmp_row(robust_a[1], 8000)[["point_alpha_pct"]] == cmp_row(robust_a[2], 8000)[["point_alpha_pct"]])

#' 
#' Result. At the single multiplier $\lambda =$ `r fmt(lam_grid, 2)` (the 1% grid point at
#' 2,000 iterations) the realised loss is `r fmt(g_a[1], 3)`%, `r fmt(g_a[2], 3)`% and
#' `r fmt(g_a[3], 3)`% at 2,000, 8,000 and 32,000 iterations, and the index
#' `r fmt(g_i[1], 4)`, `r fmt(g_i[2], 4)` and `r fmt(g_i[3], 4)`: at 32,000 iterations the
#' point is outside the 1% budget. The bisected point ($\lambda =$ `r fmt(pt_budget[["lambda"]], 2)`,
#' 4,000 iterations, $\alpha =$ `r fmt(pt_budget[["alpha_pct"]], 3)`%) has index
#' `r fmt(pt_budget[["index"]], 4)`, above the feasible plan (`r fmt(plan_1pct, 4)`).
#' 
#' Interpretation, and what limits it. The `r fmt(100 * am - g_a[1], 3)` percentage points by
#' which the 1% grid point lies inside the budget at 2,000 iterations are a property of
#' the iteration count, not of the grid: the same multiplier is
#' `r fmt(100 * am - g_a[2], 3)` points inside at 8,000 and outside at 32,000. The 1% row of
#' @tbl-advanced-old-construction therefore does not show that the construction fails
#' there: at 8,000 iterations it does not fail, and the stalling criterion of `ocs_bound()`
#' (a relative 0.001 on the value) does not hold $\alpha$ to the precision at which that
#' row is decided, since $\alpha$ at this multiplier crosses the budget between 8,000 and
#' 32,000 iterations. What the experiment supports is the three robust rows: at
#' `r paste(pc(robust_a), collapse = ", ")` the construction lies below a feasible plan at
#' every count, because the 12-value grid has no point near the budget (at 8,000 iterations
#' the point lies at $\alpha =$ `r fmt(cmp_row(robust_a[1], 8000)[["point_alpha_pct"]], 2)`% for the
#' `r pc(robust_a[1])` and `r pc(robust_a[2])` budgets and at
#' `r fmt(cmp_row(robust_a[3], 8000)[["point_alpha_pct"]], 3)`% for the `r pc(robust_a[3])` one).
#' That is a statement about finite grids, on one dataset, one 12-multiplier grid, eight plans
#' per row and one set of four budgets. The bisected row differs from the 2,000-iteration
#' grid row in the multiplier (`r fmt(pt_budget[["lambda"]], 2)` against
#' `r fmt(lam_grid, 2)`) and in the iterations (4,000 against 2,000), so the contrast between them
#' is not attributable to the position of the point alone; the three one-multiplier rows are
#' the comparison that isolates the count.
#' The bisected row is consistent with @eq-ocs-weak: a point on the budget to within the
#' `r fmt(100 * am - pt_budget[["alpha_pct"]], 3)` percentage points by which it lies inside
#' is above the plan, but that is one point against one plan, from a 4,000-iteration
#' relaxation that is not tested for convergence here, and it does not show that a point at
#' the budget bounds every plan.
#' 
#' What the theory supports does not rest on this experiment. By @eq-ocs-weak a relaxation point
#' bounds every plan at least as diverse as itself, and a plan that spends more of the budget than the
#' point is bounded only by the tangent of slope $\lambda$ (@sec-relaxation, statement 3), which lies above the
#' point. The construction is therefore a bound only if the grid puts a point at the budget
#' and the relaxation at that point is converged -- a property nobody checked, which the
#' experiment shows to fail on three budgets of four at every count and not to fail at one budget at
#' one count (`r pc(open_a)` at 8,000 iterations) -- and that is why the Lagrangian form, which does not ask where a point lies,
#' replaces it.
#' 
#' The column *lagrangian* is the Lagrangian form evaluated on the same 12-multiplier grid at each
#' count (`r fmt(cmp_row(am, 2000)[["lagrangian"]], 4)` at 2,000 iterations,
#' `r fmt(cmp_row(am, 8000)[["lagrangian"]], 4)` at 8,000 and
#' `r fmt(cmp_row(am, 32000)[["lagrangian"]], 4)` at 32,000, at the 1% budget; it is at least
#' *feasible plan* in all twelve rows, asserted). Its validity needs $V(\lambda)$ to be computed to
#' convergence, which the 2,000-iteration rows do not guarantee, so **nothing downstream of this
#' chunk quotes it as a bound**; the value quoted as the bound comes from `ocs_bound()` (@tbl-advanced-bound-grids).
#' 
#' The correct statement is @eq-ocs-bound, derived from @eq-ocs-weak in
#' @sec-relaxation and not re-derived here: for every $\lambda \ge 0$ and every plan
#' $S$ of $n$ hybrids with $\theta_S \le \theta_{\max}$,
#' $\bar u_S \le V(\lambda) + \lambda\,\theta_{\max}$, with $V(\lambda)$ the optimum of the
#' relaxation. The tightest such statement is the minimum over $\lambda$, and a coarse
#' grid costs tightness, not validity -- unlike the old construction, where a coarse
#' grid could silently produce a "bound" below the achievable.
#' 
## -----------------------------------------------------------------------------
#| label: show-ocs-bound
cat(deparse(ocs_bound), sep = "\n")

#' 
#' To use it: translate the budget into
#' $\theta_{\max} = 1 - \text{gd\_ref}(1 - \alpha_{\max})$ (@eq-ocs-theta-max); solve the relaxation
#' at each $\lambda$ to get $V(\lambda)$; take the minimum of
#' $V(\lambda) + \lambda\,\theta_{\max}$; and **read the `converged` attribute
#' before quoting anything**. The function doubles its iteration count until the
#' value stops moving by more than a relative `tol` = 0.001, because the value rises
#' monotonically with iterations, so an under-converged run reports the bound too
#' small -- the one failure mode that turns a bound into a wrong number rather than a
#' loose one. `converged` is a stalling criterion of that doubling, as in
#' @sec-relaxation, and not a certificate by itself: a value that has stopped moving by 0.1%
#' on doubling has not thereby been proved to be at its limit. For the live instance of
#' this chapter the book holds a check that does bound the shortfall: @sec-relaxation
#' computes the Frank-Wolfe duality gap of the relaxation at the minimising multiplier
#' and reports it there. That certificate covers one multiplier, one budget and one draw
#' of the reference at $N = 625$; it does not cover the other multipliers of the grid, other
#' budgets, or $N = 10{,}000$ (@sec-advanced-headtohead). Its default grid is
#' `r length(eval(formals(ocs_bound)[["lambdas"]]))` multipliers, log-spaced from
#' `r fmt(min(eval(formals(ocs_bound)[["lambdas"]])), 1)` to
#' `r fmt(max(eval(formals(ocs_bound)[["lambdas"]])), 0)`, and every bound quoted in
#' this chapter is on that grid unless stated. @tbl-advanced-bound-grids compares it with
#' the cheap setting of @tbl-advanced-old-construction.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-bound-grids
#| tbl-cap: "The Lagrangian bound, min over lambda of V(lambda) + lambda theta_max, at the 1% budget of the live book-scale instance, for two grids of the multiplier (12 and 25 values) and two iteration counts (2,000 and the count ocs_bound() reached by doubling). value: the bound; lambda: the minimising multiplier. Only the fourth row is ocs_bound() itself."
bound  <- ocs_bound(ctx, n_sel, am, gd)
th_max <- 1 - gd * (1 - am)
lam25  <- eval(formals(ocs_bound)[["lambdas"]])
hand   <- function(lams, it) {                 # the same formula, a chosen grid and count
  r <- ocs_relaxation(ctx, n_sel, lams, iters = it)
  b <- r[, "index"] - lams * r[, "theta"] + lams * th_max
  c(value = min(b), lambda = lams[which.min(b)])
}
h12_2000 <- hand(lam, 2000); h12_8000 <- hand(lam, attr(bound, "iters"))
h25_2000 <- hand(lam25, 2000)
stopifnot(isTRUE(all.equal(h12_2000[["value"]], min(V + lam * th_max))))
bg <- fmt(rbind(`12 multipliers, 2000 iterations`   = h12_2000,
                `12 multipliers, ocs_bound iterations` = h12_8000,
                `25 multipliers, 2000 iterations`   = h25_2000,
                `25 multipliers = ocs_bound()`      = c(as.numeric(bound), attr(bound, "lambda"))), 4)
knitr::kable(cbind(grid_and_iterations = rownames(bg), bg), row.names = FALSE)

#' 
#' Result. At $\theta_{\max} =$ `r fmt(th_max, 4)`, the first row of @tbl-advanced-bound-grids is the cheap sweep of
#' @tbl-advanced-old-construction (`r fmt(h12_2000[["value"]], 4)`); the fourth is `bound`, `r fmt(as.numeric(bound), 4)`,
#' `r fmt(100 * (as.numeric(bound) / h12_2000[["value"]] - 1), 2)`% higher, with
#' `converged` `r attr(bound, "converged")` after `r attr(bound, "iters")` iterations. The two
#' differ in the grid (12 against 25 multipliers) and in the iteration count (2,000
#' against `r attr(bound, "iters")`), and the second and third rows separate them: raising the
#' iterations on the 12-multiplier grid moves the value by
#' `r fmt(100 * (h12_8000[["value"]] / h12_2000[["value"]] - 1), 2)`%, changing the grid at
#' 2,000 iterations by `r fmt(100 * (h25_2000[["value"]] / h12_2000[["value"]] - 1), 2)`%.
#' Interpretation, and what limits it. Under-convergence does lower the value, in the
#' direction given with `ocs_bound()` (the value rises with the iteration count), but it is the smaller part of the difference
#' here; the larger part is the grid, and its effect is not a one-way correction: the
#' 12-multiplier grid contains a multiplier near the minimiser
#' (`r fmt(h12_8000[["lambda"]], 1)`) that the 25-multiplier grid skips
#' (`r fmt(attr(bound, "lambda"), 1)`), so at equal iterations the 25-point bound is the
#' looser one by `r fmt(100 * (as.numeric(bound) / h12_8000[["value"]] - 1), 2)`%. Both are
#' valid bounds if their relaxations are converged; the second is looser. One
#' dataset and one budget: how the two effects trade at other budgets is not measured.
#' Everything this chapter quotes as a bound from here on is `bound`, the converged
#' object of the fourth row of @tbl-advanced-bound-grids; its gaps are therefore measured
#' against the looser of the two grids (by up to
#' `r fmt(100 * (as.numeric(bound) / h12_8000[["value"]] - 1), 2)`%), and would be smaller against
#' the 12-multiplier value.
#' 
#' Two practical consequences. Every $\lambda$ gives a valid bound, so a coarse grid
#' costs tightness and never validity. And the bound can be used as a stopping rule
#' within what it supports: when the converged bound exceeds the best plan found by
#' a small margin, the margin is the most that further search can gain on this
#' dataset and budget -- an upper limit, conditional on the stalling criterion having
#' signalled convergence. In the terms of @tbl-ocs-gap, the distance from the best
#' feasible plan of the 60-value sweep to the bound is
#' `r fmt(as.numeric(bound) - g_fine, 3)` index units on this instance; the 20-seed hill
#' climber at 30,000 moves closes `r fmt(100 * (ls_tab[["hill"]][2] - g_fine) / (as.numeric(bound) - g_fine), 0)`%
#' of it and the 5,000-value sweep `r fmt(100 * (g_5000 - g_fine) / (as.numeric(bound) - g_fine), 0)`%
#' (@tbl-advanced-dense; $B = 400$ throughout), leaving
#' `r fmt(as.numeric(bound) - ls_tab[["hill"]][2], 3)` between the hill climber and the bound,
#' which is search headroom or relaxation looseness and not separated here
#' (@sec-oa: at $N = 36$ the heuristic is proven optimal, so there the whole gap is looseness of the relaxation).
#' 
#' ::: {.callout-note}
#' ## Where the bound enters the book
#' 
#' @sec-combinatorial-bound sets the DE and the greedy sweep against `ocs_bound()`, the
#' Lagrangian bound of this section, and @sec-relaxation states the relaxation as a
#' penalised optimum at each $\lambda$ and takes its bound from the same function. There
#' the bound lies above the best feasible greedy plan and above the warm-started DE at the
#' budgets of that chapter. The lesson that generalises: a quantity is only a bound if a
#' feasible solution can never exceed it, and that is a property to test, not to assume.
#' :::
#' 
#' ## Rounding the relaxation into a plan {#sec-advanced-rounding}
#' 
#' With a bound in hand, the relaxation stops being only a diagnostic. Solve the
#' optimal-contribution programme in **line** space, where `quadprog` returns
#' instantly because the dimension is $L$, round the contributions to integer line
#' usage, and assign concrete crosses under both pools' caps. That two-stage shape
#' -- contributions first, mate allocation second -- is exactly @waldmann2025's,
#' whose mate-allocation stage solves in under 0.01 seconds.
#' 
#' The five steps inside `ocs_round()`, in the order they run:
#' 
#' 1. **Line merit.** Each line is scored by the mean index of the hybrids it
#'    parents in the candidate set, the `line_merit` of @sec-ocs. That quantity is a general combining ability:
#'    a property of the line *against the opposite pool as represented in this
#'    factorial*, never a property of the line alone (@sec-heterosis-gca-sca).
#'    Change the tester pool and the score changes.
#' 2. **Contributions.** `ocs_quadprog()` on `ctx$fL` with those merits, at a
#'    given $\lambda$, with each line's contribution capped at
#'    $\texttt{max\_use} / 2n$ -- the cap expressed as a share of the $2n$ parent
#'    slots, as in @sec-ocs. As there, the quadratic programme has a single margin
#'    (the contributions of all $L$ lines sum to one) and no per-pool sum; the two
#'    pools' totals are equalised only in step 4, because every cross spends one slot
#'    of each pool.
#' 3. **Rounding.** Contributions times $2n$, floored, and the shortfall handed to
#'    the largest remainders; then clipped at `max_use` again.
#' 4. **Mate allocation.** Walk the candidates in decreasing index and take each
#'    cross whose two parents still have quota and are under the cap -- a greedy
#'    b-matching. If quota runs out before $n$ crosses are found, top up on the
#'    cap alone, because the quota is a rounding artefact and the cap is the real
#'    restriction.
#' 5. **Choose $\lambda$ by budget, not by preference.** The whole sweep is
#'    evaluated and the plan returned is the best-index one whose realised
#'    $\alpha$ respects `alpha_max`. The exchange rate stays an internal detail;
#'    the budget remains the interface.
#' 
#' @tbl-advanced-round-plan gives the plan returned on the live instance, and
#' @tbl-advanced-round-reconcile sets it against the cached benchmark row of the same
#' method.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-round-plan
#| tbl-cap: "ocs_round() on the live book-scale instance at the 1% budget, with the converged bound of @sec-bound as `bound`. index: mean index of the plan (standard deviations of the pool); alpha_pct: realised loss in percent; lambda: the multiplier returned; bound and gap_pct: the bound and the plan's gap to it in percent."
r <- ocs_round(ctx, n_sel, am, gd, bound = as.numeric(bound))
rp <- fmt(c(index = r[["index"]], alpha_pct = 100 * r[["alpha"]],
            lambda = r[["lambda"]], bound = r[["bound"]],
            gap_pct = 100 * r[["gap"]]), 4)
knitr::kable(kv(rp, 4), row.names = FALSE, align = "lr")

#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-round-reconcile
#| echo: false
#| tbl-cap: "The live ocs_round() plan against the cached benchmark row of the same method at the benchmark book scale. The gd_ref differs (B = 400 resamples here, 500 in the benchmark), hence the bound and the gap; the plan is the same."
br <- bench[bench$scale == "book" & bench$method == "ocs_round", ][1, ]
rr <- fmt(c(here_index     = r[["index"]],
            benchmark_index = br[["index"]],
            here_gd_ref    = gd,
            here_bound     = as.numeric(bound),
            benchmark_bound = br[["bound"]],
            here_gap_pct   = 100 * r[["gap"]],
            benchmark_gap_pct = br[["gap_pct"]]), 5)
knitr::kable(kv(rr, 5), row.names = FALSE, align = "lr")

#' 
#' @tbl-advanced-round-reconcile exists because @tbl-advanced-benchmark-book
#' reports this same method and does not report exactly this gap. The plan is
#' identical -- both reach index `r fmt(r[["index"]], 6)` -- and the whole
#' difference is in `gd_ref`: this chapter resamples the random reference at
#' $B = 400$ and the cached benchmark at $B = 500$, so
#' $\theta_{\max} = 1 - \text{gd\_ref}(1 - \alpha_{\max})$ differs and the bound with it,
#' in the third decimal: `r fmt(as.numeric(bound), 4)` here and
#' `r fmt(br[["bound"]], 4)` in the benchmark. Two draws of the same reference, not
#' two results. A gap computed against
#' a bound that has not converged is a different matter: the cheap sweep of
#' @sec-bound would have reported
#' `r fmt(100 * (min(V + lam * (1 - gd * (1 - am))) - r[["index"]]) / min(V + lam * (1 - gd * (1 - am))), 2)`%
#' here, against `r fmt(100 * r[["gap"]], 2)`% for `bound`, because the quantity it
#' divides by is a different, lower number (the two differ in grid and in iterations,
#' as the rows of @tbl-advanced-bound-grids show).
#' 
#' @tbl-advanced-round-frontier is the step-5 diagnostic: at small $\lambda$ the programme
#' puts everything on the best lines and the realised loss exceeds the budget; at
#' large $\lambda$ it spreads contributions and the loss goes negative -- more
#' diverse than a random subset. The plan returned is the highest-index row that
#' respects the budget, which because index falls monotonically with $\lambda$ is
#' the smallest feasible $\lambda$ on the grid. If *no* row is feasible the
#' function falls back to the least-loss one, which is a result to notice rather
#' than to use -- the returned `alpha` is then above `alpha_max` and nothing in
#' the call will say so.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-round-frontier
#| tbl-cap: "The frontier of ocs_round() on the live book-scale instance at the 1% budget: one row per multiplier of the sweep, with the plan the rounding returns for it (frontier element of the returned list; columns as the function names them; alpha is the relative diversity loss as a fraction, 0.01 being 1%)."
knitr::kable(fmt(r[["frontier"]], 4), row.names = FALSE)

#' 
#' The rounding is visible in the plan itself. Line usage should track combining
#' ability, and it does:
#' 
## -----------------------------------------------------------------------------
#| label: merit-vs-usage
merit <- tapply(rep(ctx$index, 2),
                factor(c(ctx$parents[, 1], ctx$parents[, 2]),
                       levels = seq_len(ctx$n_lines)), mean)
used  <- line_counts(r[["idx"]], ctx)
isA   <- ctx$pool == "A"
c(cor_merit_usage_A = cor(merit[isA], used[isA]),
  cor_merit_usage_B = cor(merit[!isA], used[!isA]),
  lines_used_A      = sum(used[isA] > 0),
  lines_used_B      = sum(used[!isA] > 0),
  max_line          = max(used))

#' 
#' Result: usage correlates with line merit at `r fmt(cor(merit[isA], used[isA]), 2)`
#' in pool A and `r fmt(cor(merit[!isA], used[!isA]), 2)` in pool B, over
#' `r sum(used > 0)` lines of `r ctx$n_lines` actually used.
#' Interpretation: the quadratic programme is doing what an
#' optimal-contribution scheme is supposed to do -- allocate more crosses to
#' better general combiners and stop where relatedness makes the next cross
#' expensive. Note that this call passes no `max_use`, so the plan's
#' `max_line` is whatever the coancestry term alone permits; with a cap set, the
#' bound stays valid but goes loose, because the relaxation it comes from carries
#' no cap and therefore bounds an easier problem.
#' 
#' It is not the best method here, and it is not meant to be. What it gives is a
#' plan and a bound in one call, at a cost that does not grow with $N$ in
#' the part that matters -- and a sanity check on everything else.
#' 
#' ## Exact, and how far the heuristics really are {#sec-oa}
#' 
#' Everything so far is a heuristic with a bound. The remaining question is what
#' the true optimum is, and the honest answer requires solving the problem exactly
#' at a scale where that is possible.
#' 
#' The obvious route is closed to this package's solver. Maximising a linear index subject
#' to a **quadratic** diversity constraint over binary variables is a mixed-integer
#' quadratically constrained programme. The HiGHS solver [@huangfu2018], through the
#' R package `highs` used here, takes a quadratic *objective* but no quadratic
#' constraint, and in the local test of chunk `highs-miqp` it returns no solution when a quadratic
#' objective is combined with integer variables. This is a statement about that package
#' version, tested by the chunk; I did not find a vendor statement of the capability, and
#' other solvers may accept the combination.
#' 
## -----------------------------------------------------------------------------
#| label: highs-miqp
# A two-variable convex quadratic objective, one linear row; continuous, then integer.
Qm <- diag(2); A1 <- matrix(1, 1, 2)
qp  <- highs::highs_solve(Q = Qm, L = c(-1, -1), lower = c(0, 0), upper = c(5, 5),
                          A = A1, lhs = 1, rhs = 3)
miq <- highs::highs_solve(Q = Qm, L = c(-1, -1), lower = c(0, 0), upper = c(5, 5),
                          A = A1, lhs = 1, rhs = 3, types = c("I", "I"))
stopifnot(qp[["status_message"]] == "Optimal", miq[["status_message"]] != "Optimal")
c(highs_version = as.character(packageVersion("highs")),
  continuous_status = qp[["status_message"]], integer_status = miq[["status_message"]])

#' 
#' Convexity opens a different one. Because `f` is positive semi-definite,
#' $\mathbf{x}'\mathbf{f}\mathbf{x}$ is convex, so its tangent at any point is a
#' valid linear *under*-estimate. Write $\mathbf{x}$ for the 0/1 indicator vector of the
#' selection ($N$ binary variables) and $b = n^2\,\theta_{\max}$ for the budget in
#' submatrix-sum units (step 1 of the loop that follows @eq-advanced-oa-cut); at any point $\bar{\mathbf{x}}$ the tangent gives the cut
#' 
#' $$\bar{\mathbf{x}}'\mathbf{f}\bar{\mathbf{x}} + 2(\mathbf{f}\bar{\mathbf{x}})'(\mathbf{x} - \bar{\mathbf{x}}) \;\le\; b$$ {#eq-advanced-oa-cut}
#' 
#' and @eq-advanced-oa-cut is a linear relaxation of $\mathbf{x}'\mathbf{f}\mathbf{x} \le b$. Solve the
#' resulting mixed-integer **linear** programme (MILP), add a cut wherever the solution
#' violates the true constraint, re-solve. This is outer approximation
#' [@duran1986]: the convex constraint is replaced by finitely many of its tangent
#' half-spaces, each of which contains the whole feasible set, so every MILP solved is a
#' relaxation of the true problem and its optimum is an upper bound. It needs only a MILP solver, and it terminates: each cut strictly
#' removes the infeasible point that generated it.
#' 
## -----------------------------------------------------------------------------
args(sel_exact)

#' 
#' The loop, step by step:
#' 
#' 1. **Translate the budget.** The diversity constraint becomes
#'    $\mathbf{x}'\mathbf{f}\mathbf{x} \le n^2\,\theta_{\max}$ with
#'    $\theta_{\max} = 1 - \text{gd\_ref}(1 - \alpha_{\max})$ -- the same quantity
#'    as in the Lagrangian bound, expressed in submatrix-sum units because that is
#'    what the solver sees.
#' 2. **Write the structural rows.** One cardinality row summing to $n$, and one
#'    row per line for the partition matroid when `max_use` is set. Those are
#'    linear and exact; only the quadratic needs approximating.
#' 3. **Carry an incumbent from the start.** The warm start is the same
#'    `sel_local_search()` warm start; if it satisfies the budget it becomes the
#'    incumbent and is handed to the solver as a starting point, so that a run
#'    stopped by the clock still reports a real interval.
#' 4. **Solve, cut, repeat.** If the MILP solution satisfies the true quadratic
#'    constraint, it is optimal for the current relaxation and the loop can stop;
#'    otherwise a gradient cut at that point is added and the MILP re-solved.
#' 5. **Read the dual bound from the right field.** `objective_value` is an upper
#'    bound only for a MILP solved to optimality; the moment the solver hits its
#'    own time limit the bound must come from `mip_dual_bound`. Cuts only tighten
#'    the relaxation, so the running minimum over iterations stays valid.
#' 
## -----------------------------------------------------------------------------
#| label: exact-budget
# The model at the benchmark book scale (N = 625), with and without a per-line cap.
# The runs of the table below carry no max_use: one structural row.
c(theta_max                    = 1 - gd * (1 - am),
  budget_xfx                   = n_sel^2 * (1 - gd * (1 - am)),
  binary_vars                  = ctx$N,
  structural_rows_no_cap       = 1,
  structural_rows_with_max_use = 1 + ctx$n_lines)

#' 
#' It also returns more than a black-box call would. Every MILP of the loop is a
#' relaxation of the problem (it keeps a subset of the tangent cuts), so its optimum,
#' or the dual bound the solver reports for it (`mip_dual_bound`) if it stops on the
#' clock, is an upper bound on the true optimum at every iteration, valid by
#' construction and conditional on the solver's own bookkeeping. The warm start supplies
#' a feasible incumbent, so a run stopped by the clock still hands back an interval,
#' from the incumbent to the dual bound, that contains the true optimum
#' (@tbl-advanced-oracle).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-oracle
#| echo: false
#| tbl-cap: "The oracle, seeded with the local-search solution so that a timed-out run still reports a real interval. `tiny` is one instance of 6 + 6 lines and 800 markers (simulation seed 5; local search: one tempering run of 20,000 moves, seed 1); `book` is the benchmark book scale (N = 625; one annealing run of 60,000 moves, seed 1; time limit 300 s). No run carries a per-line cap. `gd_ref` is resampled $B = 2000$ times for `tiny` and $B = 500$ for `book`. `status` is optimal only where the loop proved it. `gap %` is (dual bound - local search) / dual bound."
e <- exg
e$alpha_pct <- 100 * e$alpha_max
knitr::kable(e[, c("scale", "N", "n_sel", "alpha_pct", "heuristic", "incumbent",
                   "dual", "status", "cuts", "secs", "gap_pct")],
  digits = 4, row.names = FALSE,
  col.names = c("scale", "N", "n", "budget %", "local search", "incumbent",
                "dual bound", "status", "cuts", "seconds", "gap %"))

#' 
## -----------------------------------------------------------------------------
#| label: oracle-numbers
#| include: false
tiny <- exg[exg$scale == "tiny", ]
bk   <- exg[exg$scale == "book" & abs(exg$alpha_max - am) < 1e-12, ]
lag_bound <- unique(bench$bound[bench$scale == "book"])       # Lagrangian, B = 500
stopifnot(length(lag_bound) == 1, all(tiny$status == "optimal"),
          all(exg$status[exg$scale == "book"] == "time limit"),
          # numbers quoted in the text and in the caption of the oracle table
          min(tiny$cuts) == 20, max(tiny$cuts) == 73, unique(tiny$N) == 36,
          all(exg$cuts[exg$scale == "book"] == 4),
          all(abs(exg$secs[exg$scale == "book"] - 300) < 1))   # the 300 s limit, overrun by < 1 s

#' 
#' Result. On the tiny instance ($N =$ `r unique(tiny$N)`, $n =$ `r unique(tiny$n_sel)`) the
#' loop proved optimality at all three budgets, in
#' `r min(tiny$cuts)` to `r max(tiny$cuts)` cuts, and the local search equals the proven
#' optimum to the largest gap in @tbl-advanced-oracle (`r fmt_sci(max(tiny$gap_pct), 1)`%).
#' At the benchmark book scale ($N =$ `r unique(bk$N)`, $n =$ `r unique(bk$n_sel)`) the loop
#' stopped at the time limit after `r paste(unique(exg$cuts[exg$scale == "book"]), collapse = " and ")`
#' cuts at both budgets. At the 1% budget the interval is
#' [`r fmt(bk$incumbent, 4)`, `r fmt(bk$dual, 4)`], a gap of `r fmt(bk$gap_pct, 1)`% for
#' the local-search plan. Two upper bounds are therefore on the table for the same
#' budget and scale. The oracle's dual bound, `r fmt(bk$dual, 4)`, is valid by
#' construction and, after four cuts, loose. The Lagrangian bound of @sec-bound,
#' `r fmt(lag_bound, 4)` (the benchmark's, $B = 500$), is valid when its relaxation is
#' converged: by the stalling criterion of the benchmark, and, for the live $B = 400$
#' draw at one multiplier, by the duality gap of @sec-relaxation. The same plan
#' has a gap of `r fmt(100 * (lag_bound - bk$heuristic) / lag_bound, 1)`% against the second.
#' The heuristic of the oracle file is a 60,000-move annealing run (seed 1), not the
#' 30,000-move runs of @tbl-advanced-benchmark-book.
#' 
#' @tbl-advanced-tiny asks what the tiny instance can tell. It re-runs that instance (simulation
#' seed 5, as `regenerate.R` does), computes the Lagrangian bound exactly -- $V(\lambda)$
#' by `ocs_quadprog()`, a convex quadratic programme because `f` is positive
#' semi-definite, on a grid of 200 multipliers, so that no convergence question arises --
#' and runs the two cheaper methods on the same instance.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-tiny
#| tbl-colwidths: [12, 12, 14, 12, 12, 14, 14, 10]
#| tbl-cap: "The tiny instance (N = 36, n = 8, 6 + 6 lines, 800 markers, simulation seed 5, B = 2000), three budgets, no cap. optimum: the incumbent the oracle proved optimal (status optimal in every row); local search: the cached tempering run of 20,000 moves; greedy: best feasible plan of the 20-value benchmark grid; sel_de: sel_de() at 100 x 300 evaluations, seed 1, and sel_de loss %: its realised diversity loss in percent; Lagrangian: the Lagrangian bound with V(lambda) solved exactly by ocs_quadprog() on 200 multipliers; gap %: (Lagrangian - optimum) / Lagrangian, in percent. Index values in standard deviations of the candidate pool."
set.seed(5)
cx_t  <- fast_ctx(simulate_data(modifyList(sim_config, list(n_pool_A = 6, n_pool_B = 6, m = 800))))
gd_t  <- null_distribution(cx_t, 8, B = 2000, B_full = 50)$gd_ref     # as in regenerate.R
lam_t <- 10^seq(-1, 3, length.out = 200)
V_t   <- vapply(lam_t, function(l) {                  # exact V(lambda), cap 1/n as in ocs_relaxation()
  q <- ocs_quadprog(cx_t[["f"]], cx_t$index, lambda = l, upper = 1 / 8)
  q$merit - l * q$coancestry }, numeric(1))
tiny_tab <- do.call(rbind, lapply(seq_len(nrow(tiny)), function(i) {
  a  <- tiny$alpha_max[i]
  b  <- V_t + lam_t * (1 - gd_t * (1 - a)); j <- which.min(b)
  pg <- rbind(ocs_relaxation(cx_t, 8, lam_t[j], iters = 8000))   # the package's own V at the minimiser
  stopifnot(abs(pg[1, "index"] - lam_t[j] * pg[1, "theta"] - V_t[j]) < 1e-6 * abs(V_t[j]))
  pl <- lapply(c(0, 10^seq(-5, 1, length.out = 19)), function(w) sel_greedy(cx_t, 8, w = w))
  gr <- max(vapply(pl[vapply(pl, alpha_loss, numeric(1), ctx = cx_t, gd_ref = gd_t) <= a],
                   mean_index, numeric(1), ctx = cx_t))
  set.seed(1)
  de <- suppressWarnings(sel_de(cx_t, 8, a, gd_t, NP = 100, itermax = 300))
  data.frame(budget_pct = 100 * a, optimum = tiny$incumbent[i], local_search = tiny$heuristic[i],
             greedy = gr, sel_de = mean_index(de, cx_t),
             sel_de_alpha_pct = 100 * alpha_loss(de, cx_t, gd_t),
             lagrangian = min(b), gap_pct = 100 * (min(b) - tiny$incumbent[i]) / min(b))
}))
stopifnot(all(tiny$status == "optimal"), all(tiny_tab$lagrangian > tiny_tab$optimum),
          all(abs(tiny_tab$local_search - tiny_tab$optimum) < 1e-9),
          all(abs(tiny_tab$sel_de - tiny_tab$optimum) < 1e-6),
          all(tiny_tab$sel_de_alpha_pct <= tiny_tab$budget_pct + 1e-9),
          all(tiny_tab$greedy < tiny_tab$optimum - 0.05),
          length(unique(round(tiny_tab$greedy, 6))) == 1)   # one greedy plan serves all three budgets
knitr::kable(fmt(tiny_tab, 4), row.names = FALSE,
             col.names = c("budget %", "optimum", "local search", "greedy", "sel_de",
                           "sel_de loss %", "Lagrangian", "gap %"))

#' 
#' Result. At the three budgets the Lagrangian bound sits
#' `r fmt(min(tiny_tab$gap_pct), 1)` to `r fmt(max(tiny_tab$gap_pct), 1)`% above an optimum
#' that the oracle proved and that the local search, and `sel_de()` at 30,000 evaluations,
#' reached (asserted); the 20-value greedy sweep reaches `r fmt(unique(round(tiny_tab$greedy, 4)), 3)`,
#' `r fmt(100 * (1 - tiny_tab$greedy[2] / tiny_tab$optimum[2]), 0)`% below the optimum at the
#' 1% budget. There are `r format(choose(36, 8), big.mark = ",")` subsets of 8 of 36.
#' 
#' Interpretation, and what limits it. A converged Lagrangian bound can sit
#' `r fmt(min(tiny_tab$gap_pct), 1)` to `r fmt(max(tiny_tab$gap_pct), 1)`% above a plan that is proven
#' optimal: on this instance the whole gap is the integrality gap of the relaxation (the
#' bound is that of a problem with fractional contributions), and none of it is unspent
#' search. A gap of that size at a converged bound is therefore not, by itself, a reason
#' to search longer. On this one tiny instance, at three budgets and with no cap, the
#' local search is not leaving anything on the table, which is evidence that the move and
#' the objective can find an optimum of a problem of that size. The instance does not
#' discriminate the local search from the DE (both reach the optimum) and discriminates
#' neither from a harder one: it is not evidence about another instance, about a plan
#' under a cap (no oracle run carries `max_use`), or about 625 or 10,000 candidates,
#' where the true optimum is unknown. At 625 the tighter upper bound is the Lagrangian
#' one, and the `r fmt(bk$gap_pct, 1)`% against the oracle's dual reads as the looseness
#' of a four-cut relaxation, not as the heuristic's distance from optimal; the part of the
#' Lagrangian gap at 625 that is integrality gap and the part that is search headroom are not
#' separated, and the tiny instance says only that the first can be as large as the whole. Why the loop
#' stalls at 625 was not diagnosed: `r min(tiny$cuts)` to `r max(tiny$cuts)` cuts were enough at
#' $N =$ `r unique(tiny$N)` and `r unique(exg$cuts[exg$scale == "book"])` fit in
#' 300 s at $N =$ `r unique(bk$N)`, which does not say how the number of cuts needed grows; and the
#' oracle was not run at $N = 10{,}000$, where the matrix alone is
#' `r fmt(scal$f_GB[scal$N == 10000], 3)` GiB, so nothing here says what it does there. At
#' that scale the Lagrangian bound did not converge in this file (@sec-scaling), and the oracle was
#' not run, so no interval is reportable. @ahadi2024, solving an integer programme for mate selection with a
#' commercial solver, write that massive datasets could make optimal solutions
#' unrealistic, that they may consider decomposition techniques, and that they would
#' likely settle for "sub-optimal (but good quality) feasible solutions"; that is a
#' statement of the same kind, about another problem, not a measurement of this one.
#' 
#' ::: {.callout-important}
#' ## What the oracle is for
#' 
#' Not production. `sel_exact()` forms the `N x N` matrix and scales like the
#' mixed-integer programme it is. It belongs with the `ref_*` functions of
#' @sec-verification: deliberately slow, deliberately literal, and the only way to
#' know whether the fast route is right. Run it once, small, when the data
#' changes; do not put it in a pipeline.
#' :::
#' 
#' ## Scaling to 200 of 10,000 {#sec-scaling}
#' 
#' @tbl-advanced-scaling and @fig-advanced-scaling give the cost of one objective
#' evaluation, by route and by $N$.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-scaling
#| echo: false
#| tbl-cap: "Cost of one objective evaluation, by route. n_sel is 2 percent of N by construction in this sweep, so the hybrid route's column mixes growth in N with growth in the size of the selection; the line route's is dominated by the decode, which sorts all N candidates; the swap never decodes. The matrix-size column is GiB (bytes / 2^30) throughout, despite being named f_GB in the cached CSV."
knitr::kable(scal, digits = c(0, 0, 0, 3, 1, 1, 1, 1), row.names = FALSE,
  col.names = c("N", "L", "n_sel", "f size (GiB)", "hybrid (µs)", "line (µs)",
                "of which decode (µs)", "swap (µs)"))

#' 
## -----------------------------------------------------------------------------
#| label: scaling-growth
#| echo: false
sc <- scal[is.finite(scal$us_hybrid), ]
gr <- function(v) v[nrow(sc)] / v[1]
# the numbers typed in the caption and the alt text of @fig-advanced-scaling
stopifnot(round(gr(sc$us_lines), 1) == 9.4, round(gr(sc$us_hybrid)) == 20,
          sc$n_sel[1] == 20, sc$n_sel[nrow(sc)] == 200,
          sc$N[1] == 400, sc$N[nrow(sc)] == 10000,
          round(sc$us_lines[1]) == 18, round(sc$us_lines[nrow(sc)]) == 169,
          round(sc$us_hybrid[1]) == 7, round(sc$us_hybrid[nrow(sc)]) == 132,
          round(sc$us_swap[1], 1) == 2.7, round(sc$us_swap[nrow(sc)], 1) == 4.2,
          sc$us_hybrid[sc$N == 3600] / sc$us_hybrid[sc$N == 1600] > 4)  # the jump
fmt(c(N_from = sc$N[1], N_to = sc$N[nrow(sc)],
      n_sel_from = sc$n_sel[1], n_sel_to = sc$n_sel[nrow(sc)],
      growth_hybrid = gr(sc$us_hybrid), growth_lines = gr(sc$us_lines),
      growth_decode = gr(sc$us_decode), growth_swap = gr(sc$us_swap)), 2)

#' 
## -----------------------------------------------------------------------------
#| label: fig-advanced-scaling
#| echo: false
#| fig-cap: "Cost per objective evaluation (microseconds, log-log axes) against the number of candidate hybrids, one timing per N on one machine; N = 22,500 has no timing because the matrix is not formed there. Only the incremental swap is flat. Both encodings grow: the line route by 9.4x, dominated by decode_lines()'s O(N log N) sort over all candidates, and the hybrid route by 20x -- but that arm is confounded, because the sweep sets n_sel to 2 percent of N (20 crosses at N = 400, 200 at N = 10,000) and mean(f[idx, idx]) is quadratic in the selection, not in N."
#| fig-alt: "Log-log line chart of microseconds per objective evaluation against the number of candidate hybrids, 400 to 10,000. The line-encoded full fitness rises from about 18 to about 169 microseconds, with its decode_lines() component just below it. The hybrid-encoding fitness rises from about 7 to about 132 microseconds, with a jump between 1,600 and 3,600 candidates. The incremental swap stays nearly flat, from about 2.7 to about 4.2 microseconds."
knitr::include_graphics(book_fig("search_scaling.png"))

#' 
#' Three things scale badly, and they are worth separating because only one of the
#' three is fixed by the line encoding.
#' 
#' **Memory.** `f` is $8N^2$ bytes: `r fmt(scal$f_GB[scal$N == 10000], 3)` GiB at
#' $N = 10{,}000$ and `r fmt(scal$f_GB[scal$N == 22500], 1)` GiB at
#' $N = 22{,}500$, which is why @sec-choosing's benchmark refuses to form it there.
#' $\mathbf{f}^L$ is $200 \times 200$, or `r fmt(8 * bs["production", "L"]^2 / 2^20, 1)` MiB. **Fixed by the line route.**
#' 
#' **Search dimension.** Not what the line encoding fixes -- not for the two
#' differential evolutions, at any rate. `sel_de()` searches $n_{sel}$ continuous
#' coordinates and `sel_de_fast()` searches $L$; at this chapter's target both are
#' **200**, which is also the figure @sec-notreach quotes. The 10,000-dimensional
#' alternative is one key per hybrid, the encoding @sec-combinatorial measures at a
#' single budget and no route in this package uses. What the collapse genuinely moves to $L$ is the
#' *contributions* space: `ocs_quadprog()` inside `ocs_round()` solves a
#' 200-variable quadratic programme where `ocs_relaxation()` works on a
#' 10,000-variable contribution vector, which is why `ocs_round()` (uncapped, no
#' `max_use`) sweeps its ten $\lambda$ values and returns a *plan* in
#' `r round(1000 * bsec("production", "ocs_round"))`
#' ms at the benchmark production scale. That number includes the ten per-$\lambda$
#' quadratic programmes, the rounding, the mate allocation and the ten
#' `alpha_loss()` evaluations of the frontier against the
#' `r fmt(scal$f_GB[scal$N == 10000], 3)` GiB matrix; which of them dominates was not
#' measured. The benchmark passes `bound =` a value computed once, outside the timed
#' block, and at $N = 10{,}000$ that value did not converge, so the plan is what is
#' fast here and there is no converged bound at this scale to be fast about. @sec-advanced-headtohead is where that is measured.
#' **Fixed for the quadratic programme; already true for the DE.**
#' 
#' **Cost per evaluation.** `mean(f[idx, idx])` is $O(n^2)$ in the *selection*, so
#' it degrades exactly as the problem gets interesting -- but `decode_lines()` is
#' $O(N \log N)$, so the line encoding does not fix this and at these sizes is
#' slightly worse. **Fixed only by not decoding**, which is what the swap
#' neighbourhood does. Each cell is one timing on one machine, with no repeat
#' dispersion, and $N$ and $n_{sel}$ move together; the hybrid column jumps by a factor
#' of `r fmt(scal$us_hybrid[scal$N == 3600] / scal$us_hybrid[scal$N == 1600], 1)` between
#' $N = 1{,}600$ ($n_{sel} =$ `r scal$n_sel[scal$N == 1600]`) and $N = 3{,}600$
#' ($n_{sel} =$ `r scal$n_sel[scal$N == 3600]`), which I did not diagnose. The conclusion that
#' rests on the table is the ordering of the swap (3 to 4 µs) against a full evaluation
#' (tens to hundreds of µs), which these differences do not threaten; the shape of the
#' growth with $N$ is not established by it.
#' 
#' Scaling up is therefore not a matter of buying time. It is a matter of not
#' forming `f` at all: build `ctx$fL` and `ctx$parents`, and use the routes that
#' read only those. That last clause is a real restriction and not a formality,
#' because most of this package still reaches for the $N \times N$ matrix, and
#' `fast_ctx()` does not change that -- it *adds* `parents` to whatever context it
#' is handed and neither builds `f` nor drops it. The constructor with the switch
#' is `ctx_from_pools(sim, with_f = FALSE)`, and @sec-ffree is what actually
#' happens on the context it returns.
#' 
#' ### Which routes actually run without `f` {#sec-ffree}
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-ffree
#| tbl-cap: "Every route in this chapter, run on a context carrying fL and parents but no N x N f. The second column is the message the package returns today."
sim <- simulate_pools(n_A = 10, n_B = 10, m = 400, seed = 1)
cxF <- ctx_from_pools(sim, with_f = FALSE)   # fL + parents, no N x N matrix
cxT <- ctx_from_pools(sim, with_f = TRUE)    # the same data, f as well
k   <- 12
gdk <- null_distribution(cxT, k, B = 50, B_full = 10)$gd_ref
st  <- sel_truncation_cap(cxF, k, cap = 3)   # a valid starting selection
set.seed(1); wts <- runif(cxF$n_lines)
# Line merit as ocs_round() defines it: mean index of the hybrids a line parents.
merit <- vapply(seq_len(cxF$n_lines), function(l)
  mean(cxF$index[cxF$parents[, 1] == l | cxF$parents[, 2] == l]), numeric(1))

runs <- function(e) tryCatch({ force(e); "runs" },
                             error = function(err) paste0("ERROR: ", conditionMessage(err)))
tab_ffree_df <- data.frame(
  Route = c("`theta_state()` / `theta_swap()`", "`fast_theta()`",
            "`sel_truncation_cap()`", "`decode_lines()`", "`sel_de_fast()`",
            "`ocs_quadprog()`", "`ocs_bound()`",
            "`sel_local_search(start = st)`", "`sel_local_search(start = NULL)`",
            "`theta_group()` / `alpha_loss()`", "`null_distribution()`",
            "`sel_greedy()`", "`ocs_round()`"),
  `On a ctx with no f` = c(
    runs(theta_swap(theta_state(st, cxF), st[1], setdiff(seq_len(cxF$N), st)[1], cxF)),
    runs(fast_theta(st, cxF)),
    runs(sel_truncation_cap(cxF, k, cap = 3)),
    runs(decode_lines(wts, cxF, k)),
    runs(suppressWarnings(sel_de_fast(cxF, k, gdk, am, NP = 20, itermax = 10))),
    runs(ocs_quadprog(cxF$fL, merit, lambda = 1, upper = 1)),
    runs(suppressWarnings(ocs_bound(cxF, k, am, gdk, iters = 200, max_doublings = 1L))),
    runs(sel_local_search(cxF, k, am, gdk, start = st, iters = 500, seed = 1)),
    runs(sel_local_search(cxF, k, am, gdk, iters = 500, seed = 1)),
    runs(theta_group(st, cxF)),
    runs(null_distribution(cxF, k, B = 20, B_full = 5)),
    runs(sel_greedy(cxF, k, w = 1)),
    runs(ocs_round(cxF, k, am, gdk, bound = NA_real_))),
  check.names = FALSE)
knitr::kable(tab_ffree_df, row.names = FALSE)

# The f-free replacement for null_distribution(): the same resampling, scored
# with fast_theta() instead of theta_group(). Same seed, same draws, same gd_ref.
set.seed(7)
gd_free <- mean(replicate(50, 1 - fast_theta(sample.int(cxF$N, k), cxF)))
stopifnot(all.equal(gd_free, gdk))

# What `start = NULL` builds on this instance (called with iters = 0, which returns the
# start): `st` itself, so a run from `start = NULL` and a run from `start = st` are the
# same run and their objectives are equal by construction.
ws_ffree <- sel_local_search(cxT, k, am, gdk, iters = 0, seed = 1)
stopifnot(setequal(ws_ffree, st))
objs <- c(
  with_f_start_NULL = attr(sel_local_search(cxT, k, am, gdk, iters = 500, seed = 1),
                           "objective"),
  no_f_start_given  = attr(sel_local_search(cxF, k, am, gdk, start = st, iters = 500,
                                            seed = 1), "objective"))
stopifnot(isTRUE(all.equal(objs[["with_f_start_NULL"]], objs[["no_f_start_given"]])))

#' 
#' Read the second column of @tbl-advanced-ffree before designing a pipeline around the
#' scaling recipe of @sec-scaling. The incremental swap, the line decoder, the line-space quadratic programme
#' and the Lagrangian bound are genuinely `f`-free, and so is `sel_local_search()`
#' **once it is given an explicit `start =`**. On this instance the two calls give the
#' same objective, `r fmt(objs[["no_f_start_given"]], 4)`, and that is not a result: the
#' default warm start with `f` present *is* `st` here (asserted in the chunk), so the
#' two runs are one run. What the matrix can buy the local search is the greedy branch of
#' its warm start, and @tbl-advanced-warm-start and @tbl-advanced-warm-effect measure that
#' at the book scale: nothing when no cap is passed, a few thousandths of an index unit
#' under a cap of 5. The advice to leave `start = NULL` when `f` exists is therefore not
#' supported by a measurement of benefit; passing `start = sel_truncation_cap(...)` is
#' the whole recipe at the cases measured, with or without `f`.
#' 
## -----------------------------------------------------------------------------
#| label: f-free-assert
#| include: false
# The prose below states what the table prints; the render breaks if it stops being true.
tab_ffree <- tab_ffree_df
msg <- setNames(tab_ffree[["On a ctx with no f"]], tab_ffree[["Route"]])
named <- c("`theta_group()` / `alpha_loss()`", "`null_distribution()`",
           "`sel_local_search(start = NULL)`", "`ocs_round()`")
stopifnot(all(grepl("ctx[[\"f\"]] (hybrid coancestry) is missing", msg[named], fixed = TRUE)),
          startsWith(msg[["`sel_greedy()`"]], "ERROR: "),
          !grepl("(hybrid coancestry) is missing", msg[["`sel_greedy()`"]], fixed = TRUE))

#' 
#' `sel_greedy()` is the one failure that is not a named message: it opens with
#' `f <- ctx[["f"]]` and dies on a `NULL`, with R's own error (`argument is of length
#' zero` at the time of writing; a chunk of this section asserts only that it is an error,
#' not the named one). The four others -- `theta_group()` and through it
#' `gene_diversity()` and `alpha_loss()`, which reach `null_distribution()`,
#' `ocs_round()`'s per-$\lambda$ frontier and `sel_local_search()` at its documented
#' default of `start = NULL` -- stop with `ctx[["f"]] (hybrid coancestry) is missing`,
#' a guard in `theta_group()` (`R/01_metrics.R`). `ls_warm_start()` guards the greedy
#' branch with a test that `ctx[["f"]]` is a matrix of $N$ rows, but the ranking that
#' follows scores every candidate with `alpha_loss()`, and that call stops. So the
#' table says what the package does today: a loud failure, with a name, wherever `f`
#' is needed. The package reads the matrix as `ctx[["f"]]` and not `ctx$f` for the
#' reason @sec-choosing gives in its callout on two implementation traps: R's `$` partial-matches, so `ctx$f` on a
#' context without `f` would have returned `ctx$fL`, an $L \times L$ matrix. That is
#' history, not a measurement of the current code, and it is the reason the guard
#' exists.
#' 
#' So the honest scaling recipe has two branches. If `f` fits, form it: the
#' benchmark of @sec-advanced-headtohead does, on purpose, and the whole chapter's numbers come from
#' that branch. If it does not fit, the `f`-free subset is the *whole* pipeline
#' you get -- `sel_truncation_cap()` for a starting plan, `fast_theta()` over
#' random subsets for `gd_ref` in place of `null_distribution()` (same seed, same
#' draws, the same `gd_ref` to machine precision, which the chunk of @tbl-advanced-ffree asserts),
#' `sel_local_search(start = ...)` and `sel_de_fast()` for the search,
#' `ocs_quadprog()` and `ocs_bound()` for the contributions and the bound -- and
#' the greedy sweep, the resampled null and the rounding route are simply not
#' available.
#' 
#' ### The head-to-head at production scale {#sec-advanced-headtohead}
#' 
#' Nothing broke at 10,000 and nothing here claims it did: the
#' benchmark of @tbl-advanced-benchmark-production forms the `r fmt(scal$f_GB[scal$N == 10000], 3)` GiB matrix on purpose, and the hybrid route
#' still evaluates in
#' `r fmt(scal$us_hybrid[scal$N == 10000], 0)` µs. The wall is further out, and
#' it is documented rather than predicted -- at $N = 22{,}500$ the matrix is
#' `r fmt(scal$f_GB[scal$N == 22500], 1)` GiB and @sec-choosing's cost benchmark
#' declines to form it at all, so every metric that needs it has no timing entry
#' at that scale. The line route has one.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-benchmark-production
#| echo: false
#| tbl-cap: "Benchmark production scale: N = 10,000 from 100 + 100 lines, n_sel = 200, 1% budget, mean over the optimiser seeds 1 to 3 on one simulated dataset; deterministic rows (greedy, greedy_cap, ocs_round, ocs_round_cap) are identical runs and every capped row has a seed standard deviation of 0. Three of the runs averaged here have an own alpha above 1% (tempering seeds 1 and 3, de_lines seed 2, listed in @sec-advanced-conventions), and are included as they stand; the loss % column is printed to three decimals."
p <- bench[bench$scale == "production", ]
pa <- aggregate(cbind(index, alpha, Ne_parents, max_line, secs) ~ method, p, mean)
pa$alpha <- 100 * pa$alpha
names(pa) <- c("method", "index", "loss %", "Ne parents", "max uses", "seconds")
knitr::kable(pa[order(-pa$index), ], digits = 3, row.names = FALSE)

#' 
#' Two things in @tbl-advanced-benchmark-production are worth more than the ranking.
#' 
#' **The cap binds, the budget does not.** At the benchmark production scale every
#' capped method reaches essentially the same index (the spread is given below), at a
#' diversity loss far inside the 1% allowed. With
#' $n = 200$ over $L = 200$ lines the mean usage is already 2, so a cap of 4 leaves
#' very little to choose; the restriction that is actually deciding the plan is the
#' one nobody wrote a budget for. Check `max_line` and realised `alpha` together
#' before concluding that a diversity constraint is doing any work.
#' 
## -----------------------------------------------------------------------------
#| label: capped-tie
#| include: false
caps_m <- c("greedy_cap", "tempering_cap", "de_hybrid_cap", "de_lines_cap", "ocs_round_cap")
cp <- vapply(caps_m, bmean, numeric(1), scale = "production")
cb <- vapply(caps_m, bmean, numeric(1), scale = "book")
sd_cap <- vapply(caps_m, function(m) sd(bv("production", m)), numeric(1))
stopifnot(all(sd_cap == 0))     # no seed dispersion in any capped production row
sd_cap_b <- vapply(caps_m, function(m) sd(bv("book", m)), numeric(1))
stopifnot(all(sd_cap_b < 1e-12))   # nor in any capped book-scale row
# the margin that the word 'tie' means in the text below (a convention, not a test)
tie_margin <- 0.001
stopifnot(max(cp) - min(cp) < tie_margin,                  # production: within it
          cb[["greedy_cap"]] - cb[["tempering_cap"]] > tie_margin,  # book: not
          sprintf("%.4f", max(cp) - min(cp)) == "0.0002")  # the figure quoted at the end of the section
# the order printed in the text: greedy_cap > both capped DE-hybrid and tempering
# > line-encoded DE and ocs_round (the last two equal)
stopifnot(cb[["greedy_cap"]] > cb[["de_hybrid_cap"]],
          cb[["de_hybrid_cap"]] > cb[["de_lines_cap"]],
          isTRUE(all.equal(cb[["de_lines_cap"]], cb[["ocs_round_cap"]])),
          isTRUE(all.equal(cb[["de_hybrid_cap"]], cb[["tempering_cap"]])))

#' 
#' Read down the capped rows only, as the rule given for @tbl-advanced-benchmark-book requires.
#' At the benchmark production scale the five capped routes span
#' `r sprintf("%.4f", max(cp) - min(cp))` index units
#' (`greedy_cap` `r sprintf("%.4f", cp[["greedy_cap"]])`, the other four
#' `r sprintf("%.4f", min(cp))`), each with a seed standard deviation of 0
#' (asserted above), on one dataset. With no seed dispersion that difference is
#' deterministic on this dataset, `greedy_cap` ahead by
#' `r sprintf("%.4f", cp[["greedy_cap"]] - min(cp))`, exactly as the book-scale differences
#' below are. "Tie" in this chapter is therefore a statement about a margin and not about
#' dispersion: routes are called tied when their mean indices lie within
#' `r tie_margin` index units, about `r fmt(100 * tie_margin / cp[["greedy_cap"]], 2)`% of the
#' index of these rows. The margin is a convention named here, not derived from any
#' sampling distribution (there is none to derive it from), and the five production rows
#' satisfy it (asserted above) while the book-scale rows do not. They differ in cost, `greedy_cap` taking
#' `r fmt(bsec("production", "greedy_cap"), 3)` s and `tempering_cap`
#' `r fmt(bsec("production", "tempering_cap"), 3)` s. At the benchmark book scale the same five rows do not tie. They span
#' `r fmt(1000 * (max(cb) - min(cb)), 1)` thousandths: `greedy_cap`
#' `r sprintf("%.4f", cb[["greedy_cap"]])` in `r fmt(bsec("book", "greedy_cap"), 3)` s,
#' `de_hybrid_cap` `r sprintf("%.4f", cb[["de_hybrid_cap"]])` and `tempering_cap`
#' `r sprintf("%.4f", cb[["tempering_cap"]])` (`r fmt(bsec("book", "tempering_cap"), 3)` s for
#' the latter), and `de_lines_cap` `r sprintf("%.4f", cb[["de_lines_cap"]])` and
#' `ocs_round_cap` `r sprintf("%.4f", cb[["ocs_round_cap"]])`, the two lowest. Every
#' one of these rows has a seed standard deviation of 0 (asserted above), so the
#' differences are not seed noise; they are differences between routes on one
#' dataset. At the production scale no capped route is distinguished from the others on
#' index at that margin; at the book scale the capped greedy sweep is highest, by
#' `r fmt(1000 * (cb[["greedy_cap"]] - cb[["tempering_cap"]]), 1)` thousandths over the
#' capped hybrid DE and the capped tempering and by
#' `r fmt(1000 * (cb[["greedy_cap"]] - cb[["ocs_round_cap"]]), 1)` over `ocs_round(max_use)`
#' and the line-encoded capped DE. A seed standard deviation of 0 measures nothing
#' about the dataset. It is also what a search that never leaves its starting plan
#' returns, and the next paragraphs ask which of the two the capped rows are
#' (@tbl-combinatorial-capped reads the same cached rows with their dispersion).
#' 
#' At the book scale the answer is in @tbl-advanced-warm-start: the index of
#' `tempering_cap` and `de_hybrid_cap` is that of the warm start of
#' `sel_local_search(max_use = 5)` (the greedy branch, `r fmt(ws_tab$start_index[3], 4)`), and the
#' index of `de_lines_cap` and `ocs_round_cap` is that of capped truncation
#' (`r fmt(mean_index(tr_b, ctx), 4)`), in each case to six digits (asserted there). The
#' order of the book-scale capped rows is therefore the order of three starting plans, the
#' capped greedy sweep, the greedy-branch warm start and capped truncation, and not of
#' four searches; and under the cap the live local searches mostly return their start
#' (@tbl-advanced-warm-effect). @sec-combinatorial-cached documents the same mechanism for
#' the two capped DE rows.
#' 
#' At the production scale the capped problem has an exact solution. The diversity budget is
#' slack there (the capped plans lose `r fmt(100 * mean(bench$alpha[bench$scale == "production" & bench$method == "tempering_cap"]), 2)`%
#' against 1%), so the problem is to choose $n = 200$ crosses of maximum index with every line used at
#' most `r bs["production", "cap"]` times: a degree-constrained bipartite subgraph with a
#' cardinality row, that is a flow problem (source, pool-A lines, pool-B lines, sink, a flow of
#' value $n$), whose linear-programming (LP) relaxation has integral vertices. Its optimum, if it
#' meets the budget, is the optimum of the budgeted problem, because dropping a constraint
#' cannot lower the optimum and the optimum found satisfies it. @tbl-advanced-capped-exact
#' solves it with `highs` (a Suggests of the package, needed by `sel_exact()` too).
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-capped-exact
#| tbl-cap: "The capped problem at the benchmark production scale (N = 10,000, n = 200, every line at most 4 times, 1% budget): the exact optimum from the b-matching linear programme (LP; HiGHS), capped truncation, and the five capped routes of the cached benchmark (mean of seeds 1 to 3). index: mean index; alpha_pct: own diversity loss in percent against gd_ref of B = 500 (the benchmark's); below_optimum: optimum minus index; pct_below: that, as a percentage of the optimum. The data are rebuilt at line level, so the N x N matrix is never formed (see the text)."
# The production dataset at line level. simulate_data() forms X (N x m) and the N x N
# matrices f and G, too large for a chapter; the index is a function of the line genotypes only, because the
# traits are linear in the hybrid markers and the pool means cancel in scale(). The
# construction is checked against simulate_data() at the live book scale below, and against
# the cached production rows (index and alpha of capped truncation) after it.
index_from_lines <- function(cfg) {
  L <- simulate_lines(cfg)
  set.seed(cfg$seed + 99)                          # the stream simulate_data() uses for the effects
  R <- matrix(c(1, 0.3, -0.3, 0.3, 1, 0.1, -0.3, 0.1, 1), 3, 3)[seq_len(cfg$n_traits), seq_len(cfg$n_traits)]
  LB <- L %*% (matrix(rnorm(cfg$m * cfg$n_traits), cfg$m) %*% chol(R))
  ped <- expand.grid(a = seq_len(cfg$n_pool_A), b = cfg$n_pool_A + seq_len(cfg$n_pool_B))
  tr <- (LB[ped$a, , drop = FALSE] + LB[ped$b, , drop = FALSE]) / 2
  list(index = as.numeric(scale(scale(tr) %*% rep(1, ncol(tr)))), ped = ped, L = L)
}
stopifnot(isTRUE(all.equal(index_from_lines(book_cfg)[["index"]], ctx$index)))
cfg_p <- modifyList(sim_config, list(n_pool_A = 100, n_pool_B = 100, m = 5000))
ip    <- index_from_lines(cfg_p)
n_p   <- bs["production", "n_sel"]; cap_p <- bs["production", "cap"]
cxp   <- list(index = ip$index, ped = ip$ped, parents = cbind(ip$ped$a, ip$ped$b),
              N = nrow(ip$ped), n_lines = nrow(ip$L), fL = molecular_coancestry(ip$L / 2))
stopifnot(cxp$N == bs["production", "N"], cxp$n_lines == bs["production", "L"])
set.seed(7)                                        # null_distribution()'s own seed and draws
gd_p    <- mean(replicate(500, 1 - fast_theta(sample.int(cxp$N, n_p), cxp)))
alpha_p <- function(s) (gd_p - (1 - fast_theta(s, cxp))) / gd_p
tr_p    <- sel_truncation_cap(cxp, n_p, cap = cap_p)
a_cached <- function(m) mean(bench$alpha[bench$scale == "production" & bench$method == m])
# anchors: the rebuilt data reproduce the cached capped rows (index and own alpha)
stopifnot(abs(mean_index(tr_p, cxp) - bmean("production", "tempering_cap")) < 1e-6,
          abs(alpha_p(tr_p) - a_cached("tempering_cap")) < 1e-7)
A_lp <- matrix(0, cxp$n_lines + 1, cxp$N)          # a use of line l by hybrid h, and the cardinality row
A_lp[cbind(cxp$parents[, 1], seq_len(cxp$N))] <- 1
A_lp[cbind(cxp$parents[, 2], seq_len(cxp$N))] <- 1
A_lp[cxp$n_lines + 1, ] <- 1
t_lp <- system.time(sol <- highs::highs_solve(
  L = cxp$index, lower = rep(0, cxp$N), upper = rep(1, cxp$N), A = A_lp,
  lhs = c(rep(-Inf, cxp$n_lines), n_p), rhs = c(rep(cap_p, cxp$n_lines), n_p),
  maximum = TRUE))[["elapsed"]]
x_lp <- sol[["primal_solution"]]; s_lp <- which(x_lp > 0.5)
stopifnot(sol[["status_message"]] == "Optimal", max(pmin(x_lp, 1 - x_lp)) < 1e-9,
          length(s_lp) == n_p, max_line_use(s_lp, cxp) <= cap_p, alpha_p(s_lp) <= am)
opt_p <- mean_index(s_lp, cxp)
# the four rows that equal capped truncation, and the one that does not
stopifnot(all(abs(cp[c("tempering_cap", "de_hybrid_cap", "de_lines_cap", "ocs_round_cap")] -
                  mean_index(tr_p, cxp)) < 1e-6),
          cp[["greedy_cap"]] < opt_p, cp[["greedy_cap"]] > mean_index(tr_p, cxp))
cap_exact <- data.frame(
  route = c("exact optimum (LP)", "capped truncation", caps_m),
  index = c(opt_p, mean_index(tr_p, cxp), cp),
  alpha_pct = 100 * c(alpha_p(s_lp), alpha_p(tr_p), vapply(caps_m, a_cached, numeric(1))))
cap_exact$below_optimum <- opt_p - cap_exact$index
cap_exact$pct_below <- 100 * cap_exact$below_optimum / opt_p
knitr::kable(fmt(cap_exact, 6), row.names = FALSE)

#' 
#' Result. The linear programme (`r nrow(A_lp) - 1` line rows and one cardinality row, `r format(cxp$N, big.mark = ",")` variables) was
#' solved in `r fmt(t_lp, 1)` s with status Optimal and an integral solution (asserted). The
#' optimum has index `r fmt(opt_p, 6)` and loses `r fmt(100 * alpha_p(s_lp), 2)`% of gene diversity.
#' `greedy_cap` is `r sprintf("%.6f", opt_p - cp[["greedy_cap"]])` below it
#' (`r fmt(100 * (opt_p - cp[["greedy_cap"]]) / opt_p, 3)`%); `tempering_cap`, `de_hybrid_cap`,
#' `de_lines_cap` and `ocs_round_cap` are `r sprintf("%.6f", opt_p - min(cp))` below it
#' (`r fmt(100 * (opt_p - min(cp)) / opt_p, 3)`%) and have the index of capped truncation to
#' six digits (asserted) and, in the table, its loss. The cached rows are anchored by the rebuilt data: the index and the
#' loss of capped truncation equal those of the cached rows (asserted).
#' 
#' Interpretation, and what limits it. At the production scale the capped rows are within
#' `r fmt(100 * (opt_p - min(cp)) / opt_p, 2)`% of a proven optimum; they are not four
#' independent methods agreeing but, on the evidence of equal index and equal loss, one
#' plan, capped truncation or one indistinguishable from it (the file stores no plans, so
#' set equality was not checked), returned by four routes, and a fifth plan, `greedy_cap`,
#' a little above it. The agreement within the
#' `r tie_margin` margin is therefore not evidence about search: four of the five routes did not
#' search beyond their start, or did so without improving it, and the benchmark did not record
#' which. What the exact value adds is the statement the file could not make, that
#' all five are within `r fmt(100 * (opt_p - min(cp)) / opt_p, 2)`% of the optimum of this problem. Limits: the exact optimum
#' exists because the budget is slack and the cap is the binding constraint; where the
#' budget binds (the book scale, $\alpha$ near 1%), the same linear programme without the
#' budget is an upper bound and not the optimum; the dataset is rebuilt from the package's
#' own line simulation and checked against the cached rows, not read from them; one
#' dataset; `hill`, `anneal` and the other uncapped modes were not benchmarked under a cap at
#' this scale.
#' 
#' The arithmetic of the cap takes a minute: $2n/L$ is the mean number of uses per line, and
#' the cap is a multiple of it. In the two instances of this chapter that multiple is nearly the
#' same, `r fmt(cap_b / (2 * n_sel / ctx$n_lines), 2)` at the benchmark book scale (cap
#' `r cap_b`, mean `r fmt(2 * n_sel / ctx$n_lines, 1)`) and `r fmt(cap_p / (2 * n_p / cxp$n_lines), 2)`
#' at the benchmark production scale (cap `r cap_p`, mean `r fmt(2 * n_p / cxp$n_lines, 1)`), and
#' the diversity budget behaves differently: capped truncation loses
#' `r fmt(ws_tab$trunc_alpha_pct[3], 3)`% of gene diversity against the 1% budget at the book scale
#' (live $B = 400$; the best capped greedy plan spends `r fmt(ws_tab$best_greedy_alpha_pct[3], 2)`%
#' for `r fmt(ws_tab$best_greedy_index[3] - ws_tab$trunc_index[3], 4)` of index) and
#' `r fmt(100 * alpha_p(tr_p), 2)`% at the production scale. The ratio of the cap to the mean usage
#' therefore predicts nothing about the size of the loss; what says whether the budget is slack is the
#' realised $\alpha$ of the capped plan, which has to be computed. This rests on one simulator
#' (two drifted pools, no family structure) and these two instances, and is not a rule for
#' other designs. Where the capped plan does not spend the budget, raising the cap, or enlarging
#' the candidate pool, changes the plan and tightening the budget does not, until it starts to bind.
#' 
#' **The bound does not converge at this scale, and no gap is reported.**
#' `ocs_bound()` doubles its iteration count until the value stops moving by more than
#' a relative 0.001 (the stalling criterion of @sec-bound). At the benchmark book scale
#' it stops; at $N = 10{,}000$ it did not within the one doubling the benchmark allowed
#' (4,000 and 8,000 iterations, 9 multipliers; @tbl-advanced-bound-converged). The reason offered is the step size,
#' $1/(2\lambda \max_i \sum_j f_{ij})$, whose denominator grows with $N$, so that the same
#' iteration count that converges on 625 candidates is not enough on 10,000; this was
#' not tested by running more doublings at this scale. An under-converged relaxation
#' reports $V(\lambda)$ *too small*, which makes the "bound" too small, and it stops
#' bounding anything.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-bound-converged
#| echo: false
#| tbl-cap: "Where `ocs_bound()` converged by its stalling criterion (the file's column `bound_certified`). Where it is FALSE the benchmark writes NA for every gap against it."
cert <- unique(bench[, c("scale", "N", "bound", "bound_certified")])
knitr::kable(cert, digits = 4, row.names = FALSE,
  col.names = c("scale", "N", "bound", "converged"))

#' 
#' That is a finding, not a defect, and it is why the function warns and why the
#' benchmark records no gap at this scale. Nothing is certified at $N = 10{,}000$: the
#' Frank-Wolfe check of @sec-relaxation was not run there, `ocs_bound()` returns no
#' duality gap, and the stalling criterion did not fire. So for the *uncapped* rows there is no
#' statement of how close any plan is to the optimum at this scale, which is the honest
#' position and a better one than a gap column computed from a quantity that is not a
#' bound. For the *capped* rows there is one, and it is exact: all five are within
#' `r fmt(100 * (opt_p - min(cp)) / opt_p, 2)`% of the optimum of the b-matching problem
#' (@tbl-advanced-capped-exact), on this dataset. Agreement between routes is not the
#' evidence for that statement, because four of the five rows are one starting plan.
#' 
#' ## Multi-objective, and why not NSGA-II {#sec-advanced-multiobjective}
#' 
#' `stage2_select()` traces the frontier by sweeping `alpha_max` and running a
#' full optimisation at each point: the budget is a constraint, not a weight
#' (@sec-ocs), so each point is a plan a committee can approve, expressed in a budget
#' rather than in an exchange rate.
#' 
#' A saving is available that is not a Pareto algorithm. Consecutive budgets have
#' nearly identical solutions -- an expectation, not measured here -- so the plan
#' found at $\alpha_k$ is the obvious warm start for $\alpha_{k+1}$, and
#' `stage2_select()` does not pass one: its call to `sel_de()` carries no `start`
#' argument (`R/11_stage2.R`). `sel_local_search()` already has a `start =` argument.
#' 
#' NSGA-II (non-dominated sorting genetic algorithm II) [@deb2002] returns an approximation of the whole front in one run. I have
#' not run it on this problem, so nothing in this book says it would give worse plans
#' per point than the sweep. The reason not to reach for it is narrower: it is built for
#' trade-offs with no interpretable scale for one objective, and here the trade-off is
#' already parameterised by a budget the breeder chooses, so a front is not what is
#' being asked for. That is a design argument, not a measurement.
#' 
#' ## What not to reach for {#sec-notreach}
#' 
#' **Reinforcement learning.** @younis2024 cast a breeding programme as a Markov
#' decision process, with the number of crosses made in each generation as the action
#' and a delayed reward, in an environment they name BREEDING GYM. Those are sequential
#' decisions with delayed reward. Choosing 200 hybrids from a fixed candidate pool,
#' once, with a closed-form objective, is not. The tool is aimed at a different
#' question.
#' 
#' **Bayesian optimisation.** Built for expensive black-box objectives with a handful
#' of continuous inputs. The swap that `sel_local_search()` uses costs
#' `r fmt(scal$us_swap[scal$N == 10000], 1)` microseconds at $N = 10{,}000$ (a
#' state update, not the objective); the fitness a surrogate-based method would call
#' costs `r fmt(scal$us_hybrid[scal$N == 10000], 0)` to
#' `r fmt(scal$us_lines[scal$N == 10000], 0)` microseconds (@tbl-advanced-eval-cost); and the problem has 200 integer dimensions at the target scale.
#' I did not run a Bayesian optimiser; this is an argument from cost and dimension.
#' 
#' **Sampling from a determinantal point process.** Determinantal point processes (DPPs)
#' [@kulesza2012] are the natural probabilistic model of a diverse subset, and
#' $\log\det(\mathbf{I} + \beta\mathbf{f}_S)$, with $\beta \ge 0$ a free scale, is submodular, as
#' @chen2018 state for the DPP log-probability. That it is also monotone and
#' non-negative is the book's own argument, not theirs: $\mathbf{f}$ is positive
#' semi-definite (the Gram form of @sec-advanced-gram), so every eigenvalue of
#' $\mathbf{I} + \beta\mathbf{f}$ is at least 1, and so is that of each of its
#' principal submatrices; the Schur complement of an added element is the reciprocal
#' of a diagonal entry of an inverse whose eigenvalues are at most 1, hence at least 1,
#' and each added element adds at least $\log 1 = 0$. Monotone, non-negative and
#' submodular, the greedy then carries the $1 - 1/e$ guarantee of @nemhauser1978 under
#' a cardinality constraint -- a guarantee for that objective, which is not the one the
#' programme constrains. *Sampling* from a DPP gives diversity in distribution when
#' what is wanted is a single best plan, and the log-determinant lens is not $\theta$:
#' adopting it would change the quantity the programme is constraining. The
#' assumption that the constraint pins one lens, $\theta$, chosen deliberately
#' (@sec-ocs, assumption 5; @sec-combinatorial, assumption 3), applies.
#' 
## -----------------------------------------------------------------------------
#| label: dpp-eigenvalues
# The eigenvalue half of the argument on this instance: I + beta f has all
# eigenvalues >= 1 (f is positive semi-definite), here for beta = 1.
ev_dpp <- eigen(diag(ctx$N) + ctx[["f"]], symmetric = TRUE, only.values = TRUE)$values
stopifnot(min(ev_dpp) >= 1 - 1e-10)
c(min_eigenvalue = min(ev_dpp))

#' 
#' ## Which method to use {#sec-advanced-which}
#' 
#' @tbl-advanced-which gives the route for each situation; the protocol after it gives the
#' order in which to run them.
#' 
## -----------------------------------------------------------------------------
#| label: tbl-advanced-which
#| echo: false
#| tbl-colwidths: [24, 76]
#| tbl-cap: "Which route to use in each situation, with the figures of this chapter's benchmarks behind each recommendation (one simulated dataset per scale; benchmark means over the optimiser seeds 1 to 3, live results at the book scale)."
knitr::kable(data.frame(
  Situation = c("Any scale, first thing to run",
                "A budget and a per-line cap, benchmark production scale",
                "A budget a sparse $\\omega$ grid steps over (no cap)",
                "An $N_{e,\\text{par}}$ floor that binds",
                "You need to know whether to keep optimising",
                "You need to know the true optimum",
                "Contributions are genuinely continuous"),
  Use = c(paste("`sel_truncation_cap()`, then `sel_greedy()` swept over $\\omega$ on a grid that starts well below",
                        "the crossover and is dense (the best feasible plan depends on the number of",
                        "values, @tbl-advanced-dense and @sec-combinatorial-grid)"),
          sprintf(paste("If the budget is slack and a cap binds, name the structure: the capped problem is a",
                        "bipartite b-matching, solved exactly by a linear programme (@tbl-advanced-capped-exact: %s s at",
                        "the benchmark production scale, optimum %s). The capped routes of the benchmark are within %s%%",
                        "of it there (`greedy_cap` %s s, `ocs_round_cap` %s s), but four of the five rows are capped",
                        "truncation, their common starting plan, so their agreement is not evidence about search; at the",
                        "benchmark book scale, where the budget binds, the rows span %s thousandths and are three starting",
                        "plans (@tbl-advanced-warm-start). No search route is shown here to improve on a capped greedy",
                        "sweep under a cap (@tbl-advanced-warm-effect); one dataset per scale"),
                  fmt(t_lp, 1), fmt(opt_p, 4), fmt(100 * (opt_p - min(cp)) / opt_p, 2),
                  fmt(bsec("production", "greedy_cap"), 3),
                  fmt(bsec("production", "ocs_round_cap"), 3),
                  fmt(1000 * (max(cb) - min(cb)), 1)),
          sprintf(paste("A dense `sel_greedy()` sweep first (5,000 values: %s in %s s), then `sel_local_search()`:",
                        "at 30,000 moves the hill climber and the annealing average %s and %s over 20 seeds (live, one",
                        "dataset), ahead of the 5,000-value plan by %s and %s (%s%% and %s%%) in %s of its",
                        "wall-clock; the margin, and the position of `sel_de()` against greedy, depend on the number",
                        "of values of the sweep (@tbl-advanced-dense, @sec-advanced-lsvsde)"),
                  fmt(g_5000, 3), fmt(gs[["5000", "secs"]], 1),
                  fmt(ls_tab[["hill"]][2], 3), fmt(ls_tab[["anneal"]][2], 3),
                  fmt(ls_tab[["hill"]][2] - g_5000, 3), fmt(ls_tab[["anneal"]][2] - g_5000, 3),
                  fmt(100 * (ls_tab[["hill"]][2] / g_5000 - 1), 1), fmt(100 * (ls_tab[["anneal"]][2] / g_5000 - 1), 1),
                  fmt(mean(ls_secs) / gs[["5000", "secs"]], 2)),
          sprintf(paste("`sel_de_fast()` is the only route that accepts an `ne_par_min` argument, but in the run",
                        "above it returned its zero-weight seed, which did not meet a floor of 30 (N_e,par %s), while a capped greedy sweep",
                        "filtered on `ne_parents()` did (index %s). `sel_local_search()` has no such argument",
                        "-- an implementation gap, not a limit of the swap. Pool balance cannot bind"),
                  fmt(de_fast[["Ne_par"]][3], 1), fmt(max(gt$index[meets]), 3)),
          paste0("`ocs_bound()` -- an upper limit if `converged` (its stalling criterion) is TRUE; a small gap says little more can be gained on this dataset and budget; a large gap does not say that search is unspent (the tiny instance: ", fmt(min(tiny_tab$gap_pct), 1), " to ", fmt(max(tiny_tab$gap_pct), 1), "% above a proven optimum, @tbl-advanced-tiny)"),
          "`sel_exact()` on a small subsample -- an oracle, not a pipeline",
          "`ocs_quadprog()` -- @sec-ocs"),
  check.names = FALSE), escape = FALSE)

#' 
#' As a protocol at production scale:
#' 
#' 1. Build `ctx` through `fast_ctx()`, and decide up front whether the
#'    $N \times N$ matrix is going to exist, because that decision selects the
#'    rest of the protocol (@sec-ffree). `ctx$fL` and `ctx$parents` are required
#'    by every fast route; `f` is required by `null_distribution()`,
#'    `sel_greedy()`, `ocs_round()` and `sel_local_search()`'s automatic warm
#'    start. At $8N^2$ bytes it fits at $N = 10{,}000$ and the benchmark of
#'    @sec-advanced-headtohead forms it. If it does not fit, steps 2-4 change as noted, and the `f`-free
#'    subset is what you have.
#' 2. Get `gd_ref` from a resampling at the target `n_sel`, and set
#'    $\alpha_{\max}$ below the attainable ceiling (@sec-ocs). With no `f`,
#'    `null_distribution()` is unavailable and the resampling has to be
#'    `mean(replicate(B, 1 - fast_theta(sample.int(ctx$N, n_sel), ctx)))`, which
#'    is `fL`-only and returns the same `gd_ref` at the same seed (@sec-ffree).
#' 3. Run the cheap sweeps -- `sel_truncation_cap()` and, when `f` exists,
#'    `sel_greedy()` over an $\omega$ grid that spans your data's crossover and is dense,
#'    passing `max_use` if a cap applies -- and record what they achieve and how many values
#'    of $\omega$ they used: the number of values moves the best feasible plan
#'    (@tbl-advanced-dense), and a comparison that does not name it is not a comparison. The time
#'    of a dense sweep at the production scale was not measured here.
#'    These are the baseline every later number is judged against. If the budget is slack and a
#'    cap binds, solve the capped problem exactly (a b-matching linear programme, @tbl-advanced-capped-exact)
#'    before running anything stochastic.
#' 4. Run `sel_local_search()` for as many seconds as you are willing to spend,
#'    with the cap passed as `max_use` rather than enforced afterwards. When `f` does not
#'    fit, pass `start = sel_truncation_cap(...)` explicitly, which is the only
#'    configuration of this route that runs without the matrix. When `f` is present,
#'    `start = NULL` builds capped truncation unless a cap is passed, and under a cap a greedy
#'    plan that was better at the book scale by
#'    `r sprintf("%.4f", ws_tab$best_greedy_index[2] - ws_tab$trunc_index[2])` (`max_use` = 4) and
#'    `r sprintf("%.4f", ws_tab$best_greedy_index[3] - ws_tab$trunc_index[3])` (`max_use` = 5;
#'    @tbl-advanced-warm-start); no
#'    benefit of leaving `start = NULL` was measured beyond that, and none at the production
#'    scale. Under a cap, check whether the search left its start: at a cap of 5 on the
#'    book-scale instance `"hill"` did not in any of 20 runs, `"anneal"` in
#'    `r 20 - we$runs_at_start[we$mode == "anneal"]` and `"tempering"` in
#'    `r 20 - we$runs_at_start[we$mode == "tempering"]` (@tbl-advanced-warm-effect). The mode is
#'    otherwise the least consequential choice in this list: over 20 uncapped seeds `"hill"` and
#'    `"anneal"` are `r fmt(abs(ls_tab[["hill_minus_anneal_e3"]][1]), 1)` and
#'    `r fmt(abs(ls_tab[["hill_minus_anneal_e3"]][2]), 1)` thousandths of an index unit
#'    apart at 20,000 and 30,000 moves, with a standard error of about one thousandth
#'    and no resolved sign, while `"tempering"` is below both in every seed. Take the
#'    simplest one unless your own data says otherwise; the only mode benchmarked under a cap
#'    at both scales is `"tempering"`.
#' 5. Compute `ocs_bound()` and check its `converged` attribute. Converged and the
#'    gap small: the gap is the most further search can gain on this dataset and
#'    budget, if the stalling criterion is to be trusted; stopping is a decision for
#'    the programme. Converged and the gap large: the gap is the search headroom plus the
#'    integrality gap of the relaxation, and the bound cannot tell them apart. On the tiny
#'    instance the whole gap, `r fmt(min(tiny_tab$gap_pct), 1)` to `r fmt(max(tiny_tab$gap_pct), 1)`%,
#'    was the second (@tbl-advanced-tiny), so a large gap is not by itself a reason to search
#'    longer; the oracle on a small subsample, or the exact solution of a special case (the capped
#'    b-matching), says how much of it is looseness. Not converged: report no gap at all
#'    (nothing is certified at $N = 10{,}000$). Do not take agreement between routes as
#'    evidence of closeness: routes that share a starting plan agree without having searched
#'    (@tbl-advanced-capped-exact); an exact solution, where one exists, is the evidence.
#' 6. Validate the returned plan on the lens the constraint does not pin --
#'    `F_drift` and allelic richness -- and on the pool decomposition, before it
#'    is used (@sec-case-study).
#' 
#' What the chapter measured, and what it did not. The problem is $L$-dimensional
#' in its *state*: $\theta$ is a function of the line-usage vector and of nothing
#' else. What was measured to follow from that is cost: an $O(L)$ swap
#' (`r fmt(scal$us_swap[scal$N == 10000], 1)` µs at $N = 10{,}000$ against
#' `r fmt(scal$us_hybrid[scal$N == 10000], 0)` to `r fmt(scal$us_lines[scal$N == 10000], 0)` µs
#' for a full fitness evaluation, @tbl-advanced-eval-cost), a
#' `r fmt(8 * bs["production", "L"]^2 / 2^20, 1)` MiB matrix and a 200-variable
#' contributions programme. What was not measured is how much of any difference in
#' index between routes is due to the state: the swap-based local search differs from
#' `sel_de()` in neighbourhood, acceptance rule and warm start together, so that
#' comparison is of whole algorithms (@sec-localsearch), and no experiment here ranks
#' the state collapse against the other changes. The comparison closest to isolating
#' the encoding, `sel_de()` at $n_{sel} = 200$ against `sel_de_fast()` at $L = 200$, at
#' 30,000 evaluations on boxes of the same width, still differs in the seeding and the
#' decoder of `sel_de_fast()` (@sec-defast-restrictions); it favours `sel_de()` uncapped, by
#' `r fmt(dp[["difference"]][1], 2)` (s.e. `r fmt(dp[["se"]][1], 3)`) at the benchmark book scale and
#' `r fmt(dp[["difference"]][2], 2)` (s.e. `r fmt(dp[["se"]][2], 3)`) at the benchmark production
#' scale (the production difference is not resolved by three seeds), on one dataset per scale (capped: `r fmt(dp[["difference"]][3], 3)` and
#' `r fmt(dp[["difference"]][4], 3)`). The Lagrangian bound (converged at the benchmark
#' book scale by the stalling criterion of the benchmark, $B = 500$; for the live $B = 400$
#' draw, at one multiplier, certified by the duality gap of @sec-relaxation; not converged at
#' production), the oracle (proved at $N = 36$ only) and the exact solution of the capped
#' b-matching (one dataset, slack budget) bound how far a plan can be from the optimum
#' where they apply, and no further; the approximation guarantees apply to none of the runs.
#' 
#' > Name the structure before choosing the algorithm: it changes what a move costs
#' > (`r fmt(scal$us_swap[scal$N == 10000], 1)` µs for the swap, against
#' > `r fmt(scal$us_hybrid[scal$N == 10000], 0)` µs for a hybrid-encoding evaluation at
#' > $N = 10{,}000$) and, in the line encoding, what an evaluation costs
#' > (`r fmt(scal$us_lines[scal$N == 10000], 0)` µs: more, not less). Whether it also
#' > changes the index a method reaches is a separate claim that this chapter does not
#' > settle. The one comparison near it, `sel_de()` against `sel_de_fast()`, still differs
#' > in seeding and decoder as well as in encoding: uncapped, `sel_de()` is ahead by
#' > `r fmt(dp[["difference"]][1], 2)` (s.e. `r fmt(dp[["se"]][1], 3)`) at the benchmark book
#' > scale, which three seeds resolve, and by `r fmt(dp[["difference"]][2], 2)`
#' > (s.e. `r fmt(dp[["se"]][2], 3)`) at the benchmark production scale, which they do not;
#' > capped, the differences are `r fmt(dp[["difference"]][3], 3)` and
#' > `r fmt(dp[["difference"]][4], 3)`, and a standard error of 0 does not mean the
#' > difference is known. One dataset per scale throughout.
